import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第一条（节选）　为了加强建筑节能管理，降低能源消耗，提高能源利用效率，建设资源节约型和环境友好型社会，根据《中华人民共和国节约能源法》，国务院《民用建筑节能条例》、《公共机构节能条例》，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_7a9044e63150_1 : Rule :=
  ⟨["加强建筑节能管理，降低能源消耗，提高能源利用效率，建设资源节约型和环境友好型社会"], some "根据《中华人民共和国节约能源法》，国务院《民用建筑节能条例》、《公共机构节能条例》", some "结合本市实际"⟩
theorem rule_7a9044e63150_1 (e : Review) :
    linked check_7a9044e63150_1 e = true ↔ e.sameVersion = true ∧ check_7a9044e63150_1.goals ≠ [] ∧
      (∀ g ∈ check_7a9044e63150_1.goals, e.supported g = true) ∧
      (∀ s, check_7a9044e63150_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7a9044e63150_1.background = some s → e.identified s = true) :=
  linked_iff check_7a9044e63150_1 e
set_option maxRecDepth 4096 in
example : tests check_7a9044e63150_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《银川市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128568c2715e3
原文节选
第一条（节选）　为了规范房屋租赁行为，维护社会治安秩序，保护租赁当事人的合法权益，促进房屋租赁市场健康有序发展，依据《中华人民共和国城市房地产管理法》、《中华人民共和国治安管理处罚法》和有关法律、法规规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_a5bef903a226_1 : Rule :=
  ⟨["规范房屋租赁行为，维护社会治安秩序，保护租赁当事人的合法权益，促进房屋租赁市场健康有序发展"], some "依据《中华人民共和国城市房地产管理法》、《中华人民共和国治安管理处罚法》和有关法律、法规规定", some "结合本市实际"⟩
theorem rule_a5bef903a226_1 (e : Review) :
    linked check_a5bef903a226_1 e = true ↔ e.sameVersion = true ∧ check_a5bef903a226_1.goals ≠ [] ∧
      (∀ g ∈ check_a5bef903a226_1.goals, e.supported g = true) ∧
      (∀ s, check_a5bef903a226_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a5bef903a226_1.background = some s → e.identified s = true) :=
  linked_iff check_a5bef903a226_1 e
set_option maxRecDepth 4096 in
example : tests check_a5bef903a226_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《银川市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5ab01e0781
原文节选
第一条（节选）　为了加强燃气管理，规范燃气经营和使用行为，保障燃气供应，防范燃气安全事故发生，提高全社会燃气安全意识和应急处置能力，保障公民生命、财产安全和公共安全，维护燃气经营企业和用户的合法权益，促进燃气事业高质量发展，根据《中华人民共和国安全生产法》《城镇燃气管理条例》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_874ad26f884a_1 : Rule :=
  ⟨["加强燃气管理，规范燃气经营和使用行为，保障燃气供应，防范燃气安全事故发生，提高全社会燃气安全意识和应急处置能力，保障公民生命、财产安全和公共安全，维护燃气经营企业和用户的合法权益，促进燃气事业高质量发展"], some "根据《中华人民共和国安全生产法》《城镇燃气管理条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_874ad26f884a_1 (e : Review) :
    linked check_874ad26f884a_1 e = true ↔ e.sameVersion = true ∧ check_874ad26f884a_1.goals ≠ [] ∧
      (∀ g ∈ check_874ad26f884a_1.goals, e.supported g = true) ∧
      (∀ s, check_874ad26f884a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_874ad26f884a_1.background = some s → e.identified s = true) :=
  linked_iff check_874ad26f884a_1 e
set_option maxRecDepth 4096 in
example : tests check_874ad26f884a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《银川市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcf307371db6
原文节选
第一条（节选）　为了加强院前医疗急救服务体系建设，规范院前医疗急救服务行为，提高院前医疗急救服务水平，保障公民生命安全和身体健康，根据《中华人民共和国基本医疗卫生与健康促进法》等有关法律、行政法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_ce036b029e1f_1 : Rule :=
  ⟨["加强院前医疗急救服务体系建设，规范院前医疗急救服务行为，提高院前医疗急救服务水平，保障公民生命安全和身体健康"], some "根据《中华人民共和国基本医疗卫生与健康促进法》等有关法律、行政法规", some "结合本市实际"⟩
theorem rule_ce036b029e1f_1 (e : Review) :
    linked check_ce036b029e1f_1 e = true ↔ e.sameVersion = true ∧ check_ce036b029e1f_1.goals ≠ [] ∧
      (∀ g ∈ check_ce036b029e1f_1.goals, e.supported g = true) ∧
      (∀ s, check_ce036b029e1f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ce036b029e1f_1.background = some s → e.identified s = true) :=
  linked_iff check_ce036b029e1f_1 e
set_option maxRecDepth 4096 in
example : tests check_ce036b029e1f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
