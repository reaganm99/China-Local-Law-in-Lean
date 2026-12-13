import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文节选
第一条（节选）　为了传承发展中医药事业，弘扬中医药文化，发挥中医药在卫生与健康事业中的作用，保护人民健康，根据《中华人民共和国中医药法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_d4b8ae194634_1 : Rule :=
  ⟨["传承发展中医药事业，弘扬中医药文化，发挥中医药在卫生与健康事业中的作用，保护人民健康"], some "根据《中华人民共和国中医药法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_d4b8ae194634_1 (e : Review) :
    linked check_d4b8ae194634_1 e = true ↔ e.sameVersion = true ∧ check_d4b8ae194634_1.goals ≠ [] ∧
      (∀ g ∈ check_d4b8ae194634_1.goals, e.supported g = true) ∧
      (∀ s, check_d4b8ae194634_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d4b8ae194634_1.background = some s → e.identified s = true) :=
  linked_iff check_d4b8ae194634_1 e
set_option maxRecDepth 4096 in
example : tests check_d4b8ae194634_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，弘扬和践行社会主义核心价值观，根据《中华人民共和国反家庭暴力法》等法律，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_5afa12e380ba_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，弘扬和践行社会主义核心价值观"], some "根据《中华人民共和国反家庭暴力法》等法律", some "结合本省实际"⟩
theorem rule_5afa12e380ba_1 (e : Review) :
    linked check_5afa12e380ba_1 e = true ↔ e.sameVersion = true ∧ check_5afa12e380ba_1.goals ≠ [] ∧
      (∀ g ∈ check_5afa12e380ba_1.goals, e.supported g = true) ∧
      (∀ s, check_5afa12e380ba_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5afa12e380ba_1.background = some s → e.identified s = true) :=
  linked_iff check_5afa12e380ba_1 e
set_option maxRecDepth 4096 in
example : tests check_5afa12e380ba_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b
原文节选
第一条（节选）　为加强对地震安全性评价的管理，防御和减轻地震灾害，保护人民生命和财产安全，根据《中华人民共和国防震减灾法》、《地震安全性评价管理条例》等法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_55fbc00c655a_1 : Rule :=
  ⟨["加强对地震安全性评价的管理，防御和减轻地震灾害，保护人民生命和财产安全"], some "根据《中华人民共和国防震减灾法》、《地震安全性评价管理条例》等法律、法规", some "结合本省实际"⟩
theorem rule_55fbc00c655a_1 (e : Review) :
    linked check_55fbc00c655a_1 e = true ↔ e.sameVersion = true ∧ check_55fbc00c655a_1.goals ≠ [] ∧
      (∀ g ∈ check_55fbc00c655a_1.goals, e.supported g = true) ∧
      (∀ s, check_55fbc00c655a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_55fbc00c655a_1.background = some s → e.identified s = true) :=
  linked_iff check_55fbc00c655a_1 e
set_option maxRecDepth 4096 in
example : tests check_55fbc00c655a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f9c95f5147
原文节选
第一条（节选）　为发展本省气象事业，规范气象工作，为经济建设、国防建设、社会发展和人民生活提供气象服务，根据《中华人民共和国气象法》，结合本省实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_39d6bb55eb58_1 : Rule :=
  ⟨["发展本省气象事业，规范气象工作，为经济建设、国防建设、社会发展和人民生活提供气象服务"], some "根据《中华人民共和国气象法》", some "结合本省实际"⟩
theorem rule_39d6bb55eb58_1 (e : Review) :
    linked check_39d6bb55eb58_1 e = true ↔ e.sameVersion = true ∧ check_39d6bb55eb58_1.goals ≠ [] ∧
      (∀ g ∈ check_39d6bb55eb58_1.goals, e.supported g = true) ∧
      (∀ s, check_39d6bb55eb58_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_39d6bb55eb58_1.background = some s → e.identified s = true) :=
  linked_iff check_39d6bb55eb58_1 e
set_option maxRecDepth 4096 in
example : tests check_39d6bb55eb58_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第一条（节选）　为了规范和加强征兵工作，根据《中华人民共和国兵役法》、《征兵工作条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_e6db9c955604_1 : Rule :=
  ⟨["规范和加强征兵工作"], some "根据《中华人民共和国兵役法》、《征兵工作条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_e6db9c955604_1 (e : Review) :
    linked check_e6db9c955604_1 e = true ↔ e.sameVersion = true ∧ check_e6db9c955604_1.goals ≠ [] ∧
      (∀ g ∈ check_e6db9c955604_1.goals, e.supported g = true) ∧
      (∀ s, check_e6db9c955604_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e6db9c955604_1.background = some s → e.identified s = true) :=
  linked_iff check_e6db9c955604_1 e
set_option maxRecDepth 4096 in
example : tests check_e6db9c955604_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第一条（节选）　为加强水文管理，发展水文事业，充分发挥水文事业在防汛抗旱、水资源管理和环境保护等项工作中的重要作用，根据《中华人民共和国水法》、《中华人民共和国防洪法》等有关法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_27b0267123e0_1 : Rule :=
  ⟨["加强水文管理，发展水文事业，充分发挥水文事业在防汛抗旱、水资源管理和环境保护等项工作中的重要作用"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》等有关法律、法规", some "结合本省实际"⟩
theorem rule_27b0267123e0_1 (e : Review) :
    linked check_27b0267123e0_1 e = true ↔ e.sameVersion = true ∧ check_27b0267123e0_1.goals ≠ [] ∧
      (∀ g ∈ check_27b0267123e0_1.goals, e.supported g = true) ∧
      (∀ s, check_27b0267123e0_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_27b0267123e0_1.background = some s → e.identified s = true) :=
  linked_iff check_27b0267123e0_1 e
set_option maxRecDepth 4096 in
example : tests check_27b0267123e0_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第一条（节选）　为了加强测绘地理信息管理，服务全省经济建设和社会发展、国防建设和生态保护，维护国家地理信息安全，根据《中华人民共和国测绘法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_cd176c1254da_1 : Rule :=
  ⟨["加强测绘地理信息管理，服务全省经济建设和社会发展、国防建设和生态保护，维护国家地理信息安全"], some "根据《中华人民共和国测绘法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_cd176c1254da_1 (e : Review) :
    linked check_cd176c1254da_1 e = true ↔ e.sameVersion = true ∧ check_cd176c1254da_1.goals ≠ [] ∧
      (∀ g ∈ check_cd176c1254da_1.goals, e.supported g = true) ∧
      (∀ s, check_cd176c1254da_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cd176c1254da_1.background = some s → e.identified s = true) :=
  linked_iff check_cd176c1254da_1 e
set_option maxRecDepth 4096 in
example : tests check_cd176c1254da_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0197069392362
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能及生物多样性，促进湿地资源可持续发展与利用，保障生态安全，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_a1e3bca57542_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能及生物多样性，促进湿地资源可持续发展与利用，保障生态安全，实现人与自然和谐共生"], some "根据《中华人民共和国湿地保护法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_a1e3bca57542_1 (e : Review) :
    linked check_a1e3bca57542_1 e = true ↔ e.sameVersion = true ∧ check_a1e3bca57542_1.goals ≠ [] ∧
      (∀ g ∈ check_a1e3bca57542_1.goals, e.supported g = true) ∧
      (∀ s, check_a1e3bca57542_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a1e3bca57542_1.background = some s → e.identified s = true) :=
  linked_iff check_a1e3bca57542_1 e
set_option maxRecDepth 4096 in
example : tests check_a1e3bca57542_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第一条（节选）　为了规范和推动献血工作，保证医疗临床用血需要和安全，保障献血者和用血者身体健康，弘扬社会主义核心价值观和人道主义精神，根据《中华人民共和国献血法》等法律法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_f605177db084_1 : Rule :=
  ⟨["规范和推动献血工作，保证医疗临床用血需要和安全，保障献血者和用血者身体健康，弘扬社会主义核心价值观和人道主义精神"], some "根据《中华人民共和国献血法》等法律法规", some "结合本省实际"⟩
theorem rule_f605177db084_1 (e : Review) :
    linked check_f605177db084_1 e = true ↔ e.sameVersion = true ∧ check_f605177db084_1.goals ≠ [] ∧
      (∀ g ∈ check_f605177db084_1.goals, e.supported g = true) ∧
      (∀ s, check_f605177db084_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f605177db084_1.background = some s → e.identified s = true) :=
  linked_iff check_f605177db084_1 e
set_option maxRecDepth 4096 in
example : tests check_f605177db084_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省网络虚假信息治理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1
原文节选
第一条（节选）　为了加强网络虚假信息治理，规范网络传播秩序，营造良好网络生态，保障公民、法人和其他组织的合法权益，维护国家安全和社会公共利益，根据《中华人民共和国网络安全法》、《互联网信息服务管理办法》等有关法律、行政法规，结合本省实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_995bdd4c388d_1 : Rule :=
  ⟨["加强网络虚假信息治理，规范网络传播秩序，营造良好网络生态，保障公民、法人和其他组织的合法权益，维护国家安全和社会公共利益"], some "根据《中华人民共和国网络安全法》、《互联网信息服务管理办法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_995bdd4c388d_1 (e : Review) :
    linked check_995bdd4c388d_1 e = true ↔ e.sameVersion = true ∧ check_995bdd4c388d_1.goals ≠ [] ∧
      (∀ g ∈ check_995bdd4c388d_1.goals, e.supported g = true) ∧
      (∀ s, check_995bdd4c388d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_995bdd4c388d_1.background = some s → e.identified s = true) :=
  linked_iff check_995bdd4c388d_1 e
set_option maxRecDepth 4096 in
example : tests check_995bdd4c388d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第一条（节选）　为了加强退役军人保障工作，维护退役军人合法权益，让军人成为全社会尊崇的职业，根据《中华人民共和国退役军人保障法》等法律、行政法规的规定，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_9542cafb405c_1 : Rule :=
  ⟨["加强退役军人保障工作，维护退役军人合法权益，让军人成为全社会尊崇的职业"], some "根据《中华人民共和国退役军人保障法》等法律、行政法规的规定", some "结合本省实际"⟩
theorem rule_9542cafb405c_1 (e : Review) :
    linked check_9542cafb405c_1 e = true ↔ e.sameVersion = true ∧ check_9542cafb405c_1.goals ≠ [] ∧
      (∀ g ∈ check_9542cafb405c_1.goals, e.supported g = true) ∧
      (∀ s, check_9542cafb405c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9542cafb405c_1.background = some s → e.identified s = true) :=
  linked_iff check_9542cafb405c_1 e
set_option maxRecDepth 4096 in
example : tests check_9542cafb405c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第一条（节选）　为了规范防汛避险人员转移工作，保护人民群众生命安全，根据《中华人民共和国防洪法》、《中华人民共和国突发事件应对法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_959df57371de_1 : Rule :=
  ⟨["规范防汛避险人员转移工作，保护人民群众生命安全"], some "根据《中华人民共和国防洪法》、《中华人民共和国突发事件应对法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_959df57371de_1 (e : Review) :
    linked check_959df57371de_1 e = true ↔ e.sameVersion = true ∧ check_959df57371de_1.goals ≠ [] ∧
      (∀ g ∈ check_959df57371de_1.goals, e.supported g = true) ∧
      (∀ s, check_959df57371de_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_959df57371de_1.background = some s → e.identified s = true) :=
  linked_iff check_959df57371de_1 e
set_option maxRecDepth 4096 in
example : tests check_959df57371de_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第一条（节选）　为了加强衡水湖的保护和治理，维护衡水湖生态系统功能和生物多样性，保障生态安全，促进可持续发展，实现人与自然和谐共生，根据《中华人民共和国生态环境法典》、《中华人民共和国自然保护区条例》等法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_98953e5f8e97_1 : Rule :=
  ⟨["加强衡水湖的保护和治理，维护衡水湖生态系统功能和生物多样性，保障生态安全，促进可持续发展，实现人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国自然保护区条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_98953e5f8e97_1 (e : Review) :
    linked check_98953e5f8e97_1 e = true ↔ e.sameVersion = true ∧ check_98953e5f8e97_1.goals ≠ [] ∧
      (∀ g ∈ check_98953e5f8e97_1.goals, e.supported g = true) ∧
      (∀ s, check_98953e5f8e97_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_98953e5f8e97_1.background = some s → e.identified s = true) :=
  linked_iff check_98953e5f8e97_1 e
set_option maxRecDepth 4096 in
example : tests check_98953e5f8e97_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
