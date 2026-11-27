from django.test import TestCase


class SmokeTests(TestCase):
    def test_health(self):
        response = self.client.get("/health")
        self.assertEqual(response.status_code, 200)
        self.assertEqual(response.content, b"ok")

    def test_racine_redirige_vers_admin(self):
        self.assertRedirects(self.client.get("/"), "/admin/", target_status_code=302)

    def test_page_de_connexion_admin(self):
        self.assertEqual(self.client.get("/admin/login/").status_code, 200)
