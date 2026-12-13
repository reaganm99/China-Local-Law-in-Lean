import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第一条（节选）　为了预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定，根据《中华人民共和国反家庭暴力法》等法律法规，结合本省实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_e7f397a13336_1 : Rule :=
  ⟨["预防和制止家庭暴力，保护家庭成员的合法权益，维护平等、和睦、文明的家庭关系，促进家庭和谐、社会稳定"], some "根据《中华人民共和国反家庭暴力法》等法律法规", some "结合本省实际"⟩
theorem rule_e7f397a13336_1 (e : Review) :
    linked check_e7f397a13336_1 e = true ↔ e.sameVersion = true ∧ check_e7f397a13336_1.goals ≠ [] ∧
      (∀ g ∈ check_e7f397a13336_1.goals, e.supported g = true) ∧
      (∀ s, check_e7f397a13336_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e7f397a13336_1.background = some s → e.identified s = true) :=
  linked_iff check_e7f397a13336_1 e
set_option maxRecDepth 4096 in
example : tests check_e7f397a13336_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b64a4fb54af8
原文节选
第一条（节选）　为了保护、拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，实施《中华人民共和国野生动物保护法》，结合本省实际，制定本办法。
首条公共目的和立法依据分栏核对
-/
def check_a98e0f40762a_1 : Rule :=
  ⟨["保护、拯救珍贵、濒危野生动物，维护生物多样性和生态平衡，实施《中华人民共和国野生动物保护法》"], none, some "结合本省实际"⟩
theorem rule_a98e0f40762a_1 (e : Review) :
    linked check_a98e0f40762a_1 e = true ↔ e.sameVersion = true ∧ check_a98e0f40762a_1.goals ≠ [] ∧
      (∀ g ∈ check_a98e0f40762a_1.goals, e.supported g = true) ∧
      (∀ s, check_a98e0f40762a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a98e0f40762a_1.background = some s → e.identified s = true) :=
  linked_iff check_a98e0f40762a_1 e
set_option maxRecDepth 4096 in
example : tests check_a98e0f40762a_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《海南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83652a403ea2
原文节选
第一条（节选）　为了加强测绘地理信息管理，保障测绘地理信息事业为经济建设、国防建设、社会发展和生态保护服务，维护国家地理信息安全，根据《中华人民共和国测绘法》和有关法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_259d9aa9d1dc_1 : Rule :=
  ⟨["加强测绘地理信息管理，保障测绘地理信息事业为经济建设、国防建设、社会发展和生态保护服务，维护国家地理信息安全"], some "根据《中华人民共和国测绘法》和有关法律、法规", some "结合本省实际"⟩
theorem rule_259d9aa9d1dc_1 (e : Review) :
    linked check_259d9aa9d1dc_1 e = true ↔ e.sameVersion = true ∧ check_259d9aa9d1dc_1.goals ≠ [] ∧
      (∀ g ∈ check_259d9aa9d1dc_1.goals, e.supported g = true) ∧
      (∀ s, check_259d9aa9d1dc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_259d9aa9d1dc_1.background = some s → e.identified s = true) :=
  linked_iff check_259d9aa9d1dc_1 e
set_option maxRecDepth 4096 in
example : tests check_259d9aa9d1dc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第一条（节选）　为加强我省爱国卫生工作，促进城乡环境卫生和生态环境持续改善，预防控制疾病，提高公民健康水平和生活品质，推进健康海南、美丽海南建设，根据国家有关法律、法规，结合本省实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_1e8dbf9f5a46_1 : Rule :=
  ⟨["加强我省爱国卫生工作，促进城乡环境卫生和生态环境持续改善，预防控制疾病，提高公民健康水平和生活品质，推进健康海南、美丽海南建设"], some "根据国家有关法律、法规", some "结合本省实际"⟩
theorem rule_1e8dbf9f5a46_1 (e : Review) :
    linked check_1e8dbf9f5a46_1 e = true ↔ e.sameVersion = true ∧ check_1e8dbf9f5a46_1.goals ≠ [] ∧
      (∀ g ∈ check_1e8dbf9f5a46_1.goals, e.supported g = true) ∧
      (∀ s, check_1e8dbf9f5a46_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1e8dbf9f5a46_1.background = some s → e.identified s = true) :=
  linked_iff check_1e8dbf9f5a46_1 e
set_option maxRecDepth 4096 in
example : tests check_1e8dbf9f5a46_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《海南省红树林保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90aa306b7e74
原文节选
第一条（节选）　为了加强对红树林资源的保护管理，保护生物物种多样性，抵御海潮、风浪自然灾害，促进沿海生态环境改善，根据《中华人民共和国湿地保护法》《中华人民共和国森林法》《中华人民共和国海洋环境保护法》等有关法律、法规，结合本省实际，制定本规定。
首条公共目的和立法依据分栏核对
-/
def check_81c924884f23_1 : Rule :=
  ⟨["加强对红树林资源的保护管理，保护生物物种多样性，抵御海潮、风浪自然灾害，促进沿海生态环境改善"], some "根据《中华人民共和国湿地保护法》《中华人民共和国森林法》《中华人民共和国海洋环境保护法》等有关法律、法规", some "结合本省实际"⟩
theorem rule_81c924884f23_1 (e : Review) :
    linked check_81c924884f23_1 e = true ↔ e.sameVersion = true ∧ check_81c924884f23_1.goals ≠ [] ∧
      (∀ g ∈ check_81c924884f23_1.goals, e.supported g = true) ∧
      (∀ s, check_81c924884f23_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_81c924884f23_1.background = some s → e.identified s = true) :=
  linked_iff check_81c924884f23_1 e
set_option maxRecDepth 4096 in
example : tests check_81c924884f23_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
