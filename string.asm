#Aluna: ANA CARLA DE FREITAS OLIVEIRA
#Matricula: 2025010162	
.text	
	
	strlen:#contar letras
		addi $v0,$zero,0 #contador de letras
		move $t1,$a0
		
		lacoStrlen:
			lb $t2, 0($t1) #load byte, 0($a0) pega o primeiro byte e carrega em $t2
			
			#verificando se é o fim da string
			beq $t2, $zero, fimlen # se o caracter de $t2 for nulo va para o fim
			beq $t2, 10, fimlen  #seo carcater $t2 for quebra de linha(10 significa \n) va para o fim	
			
			addi $v0, $v0, 1  #somou 1 ao contador
			addi $t1,$t1, 1 #proximo caracter
			
			j lacoStrlen #volta para o inicio do laco
		fimlen:
			jr $ra # retorna o valor do contador em $v0
		
	strcmp:#comparar se sao iguais, maior ou menor
		#$a0 primeira string, $a1 segunda string
		
		addi $sp, $sp, -8 #criei um pilha de 8 bytes, um word ocupa 4 de espaço
		sw $ra , 0($sp) # estou guardando(story word) o return address na pilha(primeiros 4 bytes)
		sw $t2, 4($sp) # estou guardando (story word) o registrador temporario  $t2,(segundos 4 bytes)
		
		move $t2,$a0 #salva o endereço da primeira string no registrador $t2(que esta na pilha)
						
		jal strlen #contando quantas letras tem na primeira string $a0
		move $t0,$v0   #quantidade da primeira guardada em $t0
			
		move $a0,$a1 #move a string de $a1 para $a0, que é com o que o strlen trabalha
			
		jal strlen #contando quantas letras tem na segunda string $a1
		move $t1,$v0 #quantidade da segunda string guardada em $t1
		
		move $a0, $t2 #restaura o endereço de $a0(devolde de $t2 para $a0)
			
		bgt $t0,$t1, AmaiorB #se o primeiro é maior que o segundo
		blt $t0,$t1, AmenorB#se o primeiro é menor que o segundo
		beq $t0,$t1, AigualB #se o primeiro igual ao segundo
		
			
			
	
		AmaiorB:
			addi $v0, $zero, 1 # se a primeira for maior que a segunda, registo de retorno = 1
			lw $ra, 0($sp)  #load word, carregou os dados da pilha de $ra(como se tivesse tirando da pilha)
			lw $t2, 4($sp) #load word, carregou $t2 para fora(carrega da memoria RAM para o registrador)
			addi $sp,$sp, 8 #descarreguei a minha pilha, (como se eu tivesse excluido a pilha)
			jr $ra
		AmenorB:
			addi $v0, $zero, -1 # se a primeira for menor que a segunda, registo de retorno = -1
			lw $ra, 0($sp)  #load word, carregou os dados da pilha de $ra(como se tivesse tirando da pilha)
			lw $t2, 4($sp) #load word, carregou $t2 para fora(carrega da memoria RAM para o registrador)
			addi $sp,$sp, 8 #descarreguei a minha pilha, (como se eu tivesse excluido a pilha)
			jr $ra
		AigualB:
			addi $v0, $zero, 0 # se a primeira for igual a segunda, registo de retorno = 0
			lw $ra, 0($sp)  #load word, carregou os dados da pilha de $ra(como se tivesse tirando da pilha)
			lw $t2, 4($sp) #load word, carregou $t2 para fora(carrega da memoria RAM para o registrador)
			addi $sp,$sp, 8 #descarreguei a minha pilha, (como se eu tivesse excluido a pilha)
			jr $ra
		
	
	strcat: #concatenar
		#$a0 primeira (destino), $a1 segunda(origem
		move $v0, $a0 # salva o endereço  original para retornar depois
		move $t0, $a0 #o $t1, vai sser o ponteiro que vai percorrer a string
		lacoStrcat:
			lb $t2, 0($t0) #load byte, 0($a0) pega o primeiro byte e carrega em $t2
			
			#verificar se ja esta no final da string
			beq $t2, $zero, concatenar # se é \0 va para o concatenar
			beq $t2, 10, concatenar # se é \n va para o concatenar
			
			add $t0, $t0, 1 #proximoo caractere(modifica o $t0, nao o $s0)
			
			j lacoStrcat # voltar ao inicio do lacoStrcat
		concatenar:
			#$a0 agora é \0
			#veirifcar se n é fim da segunda string
			lb $t1 , 0($a1)#load byte, 0($a1) pega o primeiro byte e carrega em $t1
			beq  $t1, $zero, fimcat # se é \0 va para o fim
			beq $t1, 10, fimcat # se é \n va para o fim
			
			#concatenar as duas string para o endereço da primeira string
			sb $t1, 0($t0) #armazenando o byte da segunda string no mesmo endereço que a primeira string
			addi $t0, $t0, 1 #proximo caracter de posição da primeira string
			addi $a1, $a1, 1 #proximo caracter da segunda string na prosição da primeira string
			j concatenar
		fimcat:
			sb $zero, 0($t0)
			jr $ra
			
	
	strncat:#concatenar com quantidade limitade carcteres
		#$a0 primeira (destino), $a1 segunda(origem
		move $v0, $a0 # salva o endereço  original para retornar depois
		move $t0, $a0 #o $t1, vai sser o ponteiro que vai percorrer a string
		lacoStrncat:
			lb $t2, 0($t0) #load byte, 0($a0) pega o primeiro byte e carrega em $t2
			
			#verificar se ja esta no final da string
			beq $t2, $zero, iniciarConc # se é \0 va para o concatenar
			beq $t2, 10, iniciarConc # se é \n va para o concatenar
			
			add $t0, $t0, 1 #proximoo caractere(modifica o $t0, nao o $s0)
			
			j lacoStrncat # voltar ao inicio do lacoStrcat
		iniciarConc:
			addi $t3,$zero, 0 # inincializei com 0 o contador
		nconcatenar:
			#$a0 agora é \0
			#verificar se ja bateu a quantidade de caracteres
			beq $t3, $a2, fimncat
			
			#veirifcar se n é fim da segunda string
			lb $t1 , 0($a1)#load byte, 0($a1) pega o primeiro byte e carrega em $t1
			beq  $t1, $zero, fimncat # se é \0 va para o fim
			beq $t1, 10, fimncat # se é \n va para o fim
			
			#concatenar as duas string para o endereço da primeira string
			sb $t1, 0($t0) #armazenando o byte da segunda string no mesmo endereço que a primeira string
			addi $t0, $t0, 1 #proximo caracter de posição da primeira string
			addi $a1, $a1, 1 #proximo caracter da segunda string na prosição da primeira string
			
			addi $t3,$t3,1 #omando 1 ao contador
			
			j nconcatenar
		fimncat:
			sb $zero, 0($t0)
			jr $ra
	
	strncpy:#copia da origem e passa para o destino
		#$a0 primeira (destino), $a1 segunda(origem), $a2 count(qunatidade caractere)
		move $v0, $a0 # salva o endereço  original para retornar depois
		move $t0, $a1 #o $t1, vai sser o ponteiro que vai percorrer a string
		addi $t3, $zero,0 #contador=0
		laconcpy:
			beq $t3, $a2, fimncpy #se chegou ao limite de caracter va para o fim
			
			lb $t2, 0($t0) #pegando o caracter
			beq $t2,$zero, fimncpy # se o caracter for nulo va para o fim
			beq $t2, 10, fimncpy #se for \n va para o fim
			
			sb $t2, 0($a0) # guardo cada caracter
			addi $a0, $a0, 1 # somo uma posicao a minha string destino
			addi $t0, $t0, 1 # somo uma posicao a minha string origem
			addi $t3, $t3, 1 # somo 1 ao contador de caratere
			
			j laconcpy
		fimncpy:
			sb $zero, 0($a0)
			jr $ra
		
		 
		
		
