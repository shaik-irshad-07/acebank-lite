package com.acebank.lite.util;

import java.util.Properties;
import jakarta.mail.*;
import jakarta.mail.internet.*;

public class MailUtil {

    public static void sendMail(String to, String subject, String messageText) throws Exception {

        final String fromEmail = ConfigLoader.getProperty(ConfigKeys.MAIL_ADDR);
        final String password = ConfigLoader.getProperty(ConfigKeys.MAIL_PWD);

        if (fromEmail == null || password == null) {
            throw new IllegalStateException("Mail configuration is missing");
        }

        Properties props = new Properties();
        props.put("mail.smtp.host", ConfigLoader.getProperty(ConfigKeys.MAIL_SMTP_HOST));
        props.put("mail.smtp.port", ConfigLoader.getProperty(ConfigKeys.MAIL_SMTP_PORT));
        props.put("mail.smtp.auth", ConfigLoader.getProperty(ConfigKeys.MAIL_SMTP_AUTH));
        props.put("mail.smtp.starttls.enable", ConfigLoader.getProperty(ConfigKeys.MAIL_SMTP_STARTTLS));
        props.put("mail.smtp.connection-timeout", ConfigLoader.getProperty(ConfigKeys.MAIL_SMTP_CONN_TIMEOUT));
        props.put("mail.smtp.timeout", ConfigLoader.getProperty(ConfigKeys.MAIL_SMTP_TIMEOUT));

        Session session = Session.getInstance(props,
                new Authenticator() {
                    protected PasswordAuthentication getPasswordAuthentication() {
                        return new PasswordAuthentication(fromEmail, password);
                    }
                });

        Message message = new MimeMessage(session);
        message.setFrom(new InternetAddress(fromEmail));
        message.setRecipients(Message.RecipientType.TO,
                InternetAddress.parse(to));
        message.setSubject(subject);
        message.setText(messageText);

        Transport.send(message);
    }
}
