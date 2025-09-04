import os
from pyautogui import screenshot
from aiogram import Bot, Dispatcher, F
from aiogram.filters import CommandStart
from aiogram.types import Message, FSInputFile

# Вместо BOT TOKEN HERE нужно вставить токен вашего бота,
# полученный у @BotFather
BOT_TOKEN = '' # вставляем токен вашего бота
my_id=968743584 # ваш id для проверки ваше ли сообщение
document_path='C:\\Users\\danya\\Desktop\\copy\\bot\\screenshot.jpg' # ваш путь до файла с фото который вам нужен
# Создаем объекты бота и диспетчера
bot = Bot(BOT_TOKEN)
dp = Dispatcher()



# Этот хэндлер будет срабатывать на команду "/start"
@dp.message(CommandStart())
async def process_start_command(message: Message):
    await message.answer(
        'начинаем работу'
    )
# этот хэндлер срабатывает на остальные сообщения
@dp.message()
async def screeyn(message: Message):
    if message.from_user.id!=my_id:
        await message.answer(
            'что ты тут делаешь?\n'
            'сообщение владельцу уже отправлено'
        )
        await bot.send_message(my_id,f'в боте чужак:{message.from_user.username}')
    else:
        if message.text=='s':
            screen = screenshot()
            screen.save(f"{document_path}")
            photo = FSInputFile(document_path)
            await message.answer_photo(photo=photo)
        if message.text=='off':
            await message.answer(f'выключаем компьютер')
            os.system('shutdown -p')

if __name__ == '__main__':
    dp.run_polling(bot)
