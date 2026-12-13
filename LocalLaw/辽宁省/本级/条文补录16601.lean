import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《辽宁省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
原文节选
第一条（节选）　为加强医疗废物管理，防止疾病传播，保护生态环境，保障公众健康，根据《中华人民共和国固体废物污染环境防治法》和国务院《医疗废物管理条例》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_fe19e983ddc7_1 : Rule :=
  ⟨["加强医疗废物管理，防止疾病传播，保护生态环境，保障公众健康"], some "根据《中华人民共和国固体废物污染环境防治法》和国务院《医疗废物管理条例》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_fe19e983ddc7_1 (e : Review) :
    linked check_fe19e983ddc7_1 e = true ↔ e.sameVersion = true ∧ check_fe19e983ddc7_1.goals ≠ [] ∧
      (∀ g ∈ check_fe19e983ddc7_1.goals, e.supported g = true) ∧
      (∀ s, check_fe19e983ddc7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fe19e983ddc7_1.background = some s → e.identified s = true) :=
  linked_iff check_fe19e983ddc7_1 e
set_option maxRecDepth 4096 in
example : tests check_fe19e983ddc7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员的合法权益，促进家庭和谐、社会稳定，根据《中华人民共和国反家庭暴力法》等法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_d7cc887e46a1_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员的合法权益，促进家庭和谐、社会稳定"], some "根据《中华人民共和国反家庭暴力法》等法律、法规", some "结合本省实际"⟩
theorem rule_d7cc887e46a1_1 (e : Review) :
    linked check_d7cc887e46a1_1 e = true ↔ e.sameVersion = true ∧ check_d7cc887e46a1_1.goals ≠ [] ∧
      (∀ g ∈ check_d7cc887e46a1_1.goals, e.supported g = true) ∧
      (∀ s, check_d7cc887e46a1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d7cc887e46a1_1.background = some s → e.identified s = true) :=
  linked_iff check_d7cc887e46a1_1 e
set_option maxRecDepth 4096 in
example : tests check_d7cc887e46a1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文节选
第一条（节选）　为了加强对古生物化石的保护、利用和管理，根据有关法律、法规，结合我省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_936531c486b1_1 : Rule :=
  ⟨["加强对古生物化石的保护、利用和管理"], some "根据有关法律、法规", some "结合我省实际"⟩
theorem rule_936531c486b1_1 (e : Review) :
    linked check_936531c486b1_1 e = true ↔ e.sameVersion = true ∧ check_936531c486b1_1.goals ≠ [] ∧
      (∀ g ∈ check_936531c486b1_1.goals, e.supported g = true) ∧
      (∀ s, check_936531c486b1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_936531c486b1_1.background = some s → e.identified s = true) :=
  linked_iff check_936531c486b1_1 e
set_option maxRecDepth 4096 in
example : tests check_936531c486b1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省机关团体企业事业单位治安保卫工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128612cb2204b
原文节选
第一条（节选）　为加强机关、团体、企业、事业单位的治安保卫工作，维护治安秩序，保护国家、集体财产和职工的生命安全，保障社会主义经济建设和改革开放的顺利进行，根据国家有关法律、法规，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_6d71afaefa2a_1 : Rule :=
  ⟨["加强机关、团体、企业、事业单位的治安保卫工作，维护治安秩序，保护国家、集体财产和职工的生命安全，保障社会主义经济建设和改革开放的顺利进行"], some "根据国家有关法律、法规", none⟩
theorem rule_6d71afaefa2a_1 (e : Review) :
    linked check_6d71afaefa2a_1 e = true ↔ e.sameVersion = true ∧ check_6d71afaefa2a_1.goals ≠ [] ∧
      (∀ g ∈ check_6d71afaefa2a_1.goals, e.supported g = true) ∧
      (∀ s, check_6d71afaefa2a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6d71afaefa2a_1.background = some s → e.identified s = true) :=
  linked_iff check_6d71afaefa2a_1 e
set_option maxRecDepth 4096 in
example : tests check_6d71afaefa2a_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第一条（节选）　为了加强水文管理，促进水文工作，更好地为开发、利用、节约、保护水资源和防灾减灾提供服务，根据《中华人民共和国水法》、《中华人民共和国防洪法》和《中华人民共和国水文条例》，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_5448d1d67fce_1 : Rule :=
  ⟨["加强水文管理，促进水文工作，更好地为开发、利用、节约、保护水资源和防灾减灾提供服务"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》和《中华人民共和国水文条例》", some "结合本省实际"⟩
theorem rule_5448d1d67fce_1 (e : Review) :
    linked check_5448d1d67fce_1 e = true ↔ e.sameVersion = true ∧ check_5448d1d67fce_1.goals ≠ [] ∧
      (∀ g ∈ check_5448d1d67fce_1.goals, e.supported g = true) ∧
      (∀ s, check_5448d1d67fce_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5448d1d67fce_1.background = some s → e.identified s = true) :=
  linked_iff check_5448d1d67fce_1 e
set_option maxRecDepth 4096 in
example : tests check_5448d1d67fce_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第一条（节选）　为了加强河道管理，保障防洪安全和供水安全，保护河道生态环境，发挥河湖综合效益，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_5f86fcfe0080_1 : Rule :=
  ⟨["加强河道管理，保障防洪安全和供水安全，保护河道生态环境，发挥河湖综合效益"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》等法律、法规", some "结合本省实际"⟩
theorem rule_5f86fcfe0080_1 (e : Review) :
    linked check_5f86fcfe0080_1 e = true ↔ e.sameVersion = true ∧ check_5f86fcfe0080_1.goals ≠ [] ∧
      (∀ g ∈ check_5f86fcfe0080_1.goals, e.supported g = true) ∧
      (∀ s, check_5f86fcfe0080_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5f86fcfe0080_1.background = some s → e.identified s = true) :=
  linked_iff check_5f86fcfe0080_1 e
set_option maxRecDepth 4096 in
example : tests check_5f86fcfe0080_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第一条（节选）　为了加强测绘地理信息管理，促进测绘地理信息事业发展，保障测绘地理信息事业为经济建设、国防建设、社会发展和生态保护服务，维护国家地理信息安全，根据《中华人民共和国测绘法》等有关法律、行政法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_fa85c2912a87_1 : Rule :=
  ⟨["加强测绘地理信息管理，促进测绘地理信息事业发展，保障测绘地理信息事业为经济建设、国防建设、社会发展和生态保护服务，维护国家地理信息安全"], some "根据《中华人民共和国测绘法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_fa85c2912a87_1 (e : Review) :
    linked check_fa85c2912a87_1 e = true ↔ e.sameVersion = true ∧ check_fa85c2912a87_1.goals ≠ [] ∧
      (∀ g ∈ check_fa85c2912a87_1.goals, e.supported g = true) ∧
      (∀ s, check_fa85c2912a87_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fa85c2912a87_1.background = some s → e.identified s = true) :=
  linked_iff check_fa85c2912a87_1 e
set_option maxRecDepth 4096 in
example : tests check_fa85c2912a87_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能及生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生，根据《中华人民共和国湿地保护法》等法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_bf7631348d3d_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能及生物多样性，保障生态安全，促进生态文明建设，实现人与自然和谐共生"], some "根据《中华人民共和国湿地保护法》等法律、法规", some "结合本省实际"⟩
theorem rule_bf7631348d3d_1 (e : Review) :
    linked check_bf7631348d3d_1 e = true ↔ e.sameVersion = true ∧ check_bf7631348d3d_1.goals ≠ [] ∧
      (∀ g ∈ check_bf7631348d3d_1.goals, e.supported g = true) ∧
      (∀ s, check_bf7631348d3d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bf7631348d3d_1.background = some s → e.identified s = true) :=
  linked_iff check_bf7631348d3d_1 e
set_option maxRecDepth 4096 in
example : tests check_bf7631348d3d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第一条（节选）　为预防土地沙化，治理沙化土地，维护生态安全，促进经济和社会可持续发展，根据《中华人民共和国防沙治沙法》等法律法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_d260a09f575a_1 : Rule :=
  ⟨["预防土地沙化，治理沙化土地，维护生态安全，促进经济和社会可持续发展"], some "根据《中华人民共和国防沙治沙法》等法律法规", some "结合本省实际"⟩
theorem rule_d260a09f575a_1 (e : Review) :
    linked check_d260a09f575a_1 e = true ↔ e.sameVersion = true ∧ check_d260a09f575a_1.goals ≠ [] ∧
      (∀ g ∈ check_d260a09f575a_1.goals, e.supported g = true) ∧
      (∀ s, check_d260a09f575a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d260a09f575a_1.background = some s → e.identified s = true) :=
  linked_iff check_d260a09f575a_1 e
set_option maxRecDepth 4096 in
example : tests check_d260a09f575a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
