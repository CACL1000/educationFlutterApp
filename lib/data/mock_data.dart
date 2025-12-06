import '../models/course_model.dart';

// Datos estáticos para la aplicación (Mock Data)
class MockData {
  
  // Módulo 1: Introdução
  static final Module modulo1 = Module(
    title: 'Introdução às Finanças',
    description: 'Conceitos básicos sobre dinheiro, ativos e passivos.',
    lessons: [
      Lesson(
        title: 'O que é Educação Financeira?',
        content: 
          'Educação financeira é a capacidade de entender como o dinheiro funciona no mundo. '
          'Não é apenas sobre economizar, mas saber como ganhar, administrar e investir.\n\n'
          'O principal objetivo é alcançar a independência financeira, onde você não precisa trabalhar '
          'apenas para pagar contas, mas o seu dinheiro trabalha para você.',
      ),
      Lesson(
        title: 'Ativos vs Passivos',
        content: 
          'Este é o conceito mais importante!\n\n'
          '💰 ATIVOS: Colocam dinheiro no seu bolso (Ex: Ações, Imóveis alugados, Negócios).\n\n'
          '💸 PASSIVOS: Tiram dinheiro do seu bolso (Ex: Carro de luxo, Dívidas de cartão, Casa muito cara).\n\n'
          'O segredo dos ricos é acumular Ativos e reduzir Passivos.',
      ),
      Lesson(
        title: 'A Importância da Reserva',
        content: 
          'Antes de investir, você precisa de uma Reserva de Emergência.\n\n'
          'Ela deve cobrir de 3 a 6 meses do seu custo de vida. Isso evita que você faça dívidas '
          'quando imprevistos acontecem (como perder o emprego ou problemas de saúde).',
      ),
    ],
    quiz: [
      Question(
        questionText: 'O que é um Ativo?',
        options: [
          'Algo que tira dinheiro do meu bolso.',
          'Algo que coloca dinheiro no meu bolso.',
          'Um cartão de crédito com limite alto.',
          'O saldo devedor do banco.'
        ],
        correctOptionIndex: 1, // La segunda opción es la correcta
      ),
      Question(
        questionText: 'Qual o objetivo da Reserva de Emergência?',
        options: [
          'Comprar um carro novo.',
          'Viajar nas férias.',
          'Cobrir gastos imprevistos e evitar dívidas.',
          'Investir na bolsa de valores.'
        ],
        correctOptionIndex: 2,
      ),
      Question(
        questionText: 'Para ter liberdade financeira, devemos focar em:',
        options: [
          'Aumentar os Passivos.',
          'Acumular Ativos.',
          'Gastar todo o salário.',
          'Fazer empréstimos bancários.'
        ],
        correctOptionIndex: 1,
      ),
    ],
  );
}