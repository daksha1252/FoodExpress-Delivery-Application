package com.tap.utility;
import java.util.Properties;

import jakarta.mail.*;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

public class EmailUtil {

	private static final String FROM_EMAIL = "bandadakshayini@gmail.com";
	private static final String APP_PASSWORD = "nxss wfdt iztg bzbz";

	public static void sendMail(String toEmail, String token) {

		String host = "smtp.gmail.com";

		Properties properties = new Properties();

		properties.put("mail.smtp.host", host);
		properties.put("mail.smtp.port", "587");
		properties.put("mail.smtp.auth", "true");
		properties.put("mail.smtp.starttls.enable", "true");

		Session session = Session.getInstance(properties,new Authenticator() {

			protected PasswordAuthentication getPasswordAuthentication() {

				return new PasswordAuthentication(FROM_EMAIL, APP_PASSWORD);

			}

		});

		try {

			Message message = new MimeMessage(session);

			message.setFrom(new InternetAddress(FROM_EMAIL));

			message.setRecipients(Message.RecipientType.TO,InternetAddress.parse(toEmail));

			message.setSubject("FoodExpress Password Reset");

			String link =
					"http://localhost:8080/Food_Application/resetPassword.jsp?token="
							+ token;

			String body =
					"Hello,\n\n"
							+ "Click the link below to reset your password:\n\n"
							+ link
							+ "\n\nThis link can only be used once.\n\n"
							+ "Regards,\nFoodExpress";

			message.setText(body);

			Transport.send(message);

			System.out.println("Email Sent Successfully.");

		}

		catch (Exception e) {

			e.printStackTrace();

		}

	}
}
