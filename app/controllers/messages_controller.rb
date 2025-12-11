class MessagesController < ApplicationController
	def send_whatsapp
     WhatsappSender.send_message(params[:phone], params[:message])
     render json: { status: "sent" }
  end
end
