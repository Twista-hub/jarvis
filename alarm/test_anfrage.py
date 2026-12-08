import unittest

from alarm.anfrage_senden import NAME_CREWTENDER, aus_eingabe, lesen, nachricht


class Anfrage(unittest.TestCase):
    # The real requests live in the private project (Twista-hub/jarvis-intern, docs/anfragen/); the test uses a sample
    # in the same layout.
    MUSTER = """# Anfrage an ein Portal

> Entwurf.

**Warum:** Deutsche Zusammenfassung für Benjamin, wird nicht mitgeschickt.

**An:** daten@portal.example (Kontakt laut Portal).

**Betreff:** Solicitud de autorización

---

Estimados señores:

Le escribe Benjamin Schiffer (WP Digital Ranger).

Atentamente,
Benjamin Schiffer

---

Deutsch (nur für Benjamin): Bitte um Erlaubnis für den automatischen Abruf.
"""

    def test_entwuerfe(self):
        e, betreff, text = lesen(self.MUSTER)
        self.assertEqual(e, "daten@portal.example")
        self.assertEqual(betreff, "Solicitud de autorización")
        self.assertTrue(text.startswith("Estimados señores"))
        self.assertNotIn("Deutsch", text, "deutsche Zusammenfassung wird nicht mitgeschickt")
        self.assertIn("Benjamin Schiffer", text)
        m = nachricht(e, betreff, text)
        self.assertEqual(m["Bcc"], "kontakt@wpdigitalranger.com")
        self.assertIn("wpdigitalranger.com", m["From"])

    def test_eingabe(self):
        text = "Guten Tag,\r\n\r\nein Hinweis auf ein neues Angebot.\r\n\r\nViele Grüße\r\nBenjamin Schiffer"
        an, betreff, inhalt = aus_eingabe({"AN": " info@kammer.example ", "BETREFF": "Hinweis", "TEXT": text})
        self.assertEqual(an, "info@kammer.example")
        self.assertNotIn("\r", inhalt)
        m = nachricht(an, betreff, inhalt, NAME_CREWTENDER)
        self.assertIn("Crewtender", m["From"])
        self.assertIn("kontakt@wpdigitalranger.com", m["From"])
        for falsch in (
            {"AN": "a@b.example, c@d.example", "BETREFF": "x", "TEXT": text},
            {"AN": "a@b.example", "BETREFF": "x\nBcc: c@d.example", "TEXT": text},
            {"AN": "a@b.example", "BETREFF": "x", "TEXT": "zu kurz"},
            {"AN": "a@b.example", "BETREFF": "x", "TEXT": text.replace("Benjamin Schiffer", "")},
        ):
            with self.assertRaises(SystemExit):
                aus_eingabe(falsch)

if __name__ == "__main__":
    unittest.main()
