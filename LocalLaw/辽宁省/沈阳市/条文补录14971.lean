import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《沈阳市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5911e5a93ea6
原文节选
第一条（节选）　为了减少和防止烟草烟雾的危害，保障公众健康，创造良好的工作环境和生活环境，提高城市文明水平，根据《中华人民共和国基本医疗卫生与健康促进法》、国务院《公共场所卫生管理条例》和《辽宁省爱国卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_2b3a1814a6e5_1 : Rule :=
  ⟨["减少和防止烟草烟雾的危害，保障公众健康，创造良好的工作环境和生活环境，提高城市文明水平"], some "根据《中华人民共和国基本医疗卫生与健康促进法》、国务院《公共场所卫生管理条例》和《辽宁省爱国卫生管理条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_2b3a1814a6e5_1 (e : Review) :
    linked check_2b3a1814a6e5_1 e = true ↔ e.sameVersion = true ∧ check_2b3a1814a6e5_1.goals ≠ [] ∧
      (∀ g ∈ check_2b3a1814a6e5_1.goals, e.supported g = true) ∧
      (∀ s, check_2b3a1814a6e5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2b3a1814a6e5_1.background = some s → e.identified s = true) :=
  linked_iff check_2b3a1814a6e5_1 e
set_option maxRecDepth 4096 in
example : tests check_2b3a1814a6e5_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《沈阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943f6489db60c7
原文节选
第一条（节选）　为了加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会发展，根据《中华人民共和国气象法》、国务院《气象灾害防御条例》和《辽宁省气象灾害防御条例》等法律、法规的规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_2fdd046dfc54_1 : Rule :=
  ⟨["加强气象灾害防御，避免、减轻气象灾害造成的损失，保障人民生命财产安全，促进经济社会发展"], some "根据《中华人民共和国气象法》、国务院《气象灾害防御条例》和《辽宁省气象灾害防御条例》等法律、法规的规定", some "结合本市实际"⟩
theorem rule_2fdd046dfc54_1 (e : Review) :
    linked check_2fdd046dfc54_1 e = true ↔ e.sameVersion = true ∧ check_2fdd046dfc54_1.goals ≠ [] ∧
      (∀ g ∈ check_2fdd046dfc54_1.goals, e.supported g = true) ∧
      (∀ s, check_2fdd046dfc54_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2fdd046dfc54_1.background = some s → e.identified s = true) :=
  linked_iff check_2fdd046dfc54_1 e
set_option maxRecDepth 4096 in
example : tests check_2fdd046dfc54_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《沈阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094e4aea10a11
原文节选
第一条（节选）　为了加强城乡生活垃圾管理，改善城乡生态环境，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》和国务院《城市市容和环境卫生管理条例》等法律，法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_06c0477e609c_1 : Rule :=
  ⟨["加强城乡生活垃圾管理，改善城乡生态环境，促进经济社会可持续发展"], some "根据《中华人民共和国生态环境法典》和国务院《城市市容和环境卫生管理条例》等法律，法规", some "结合本市实际"⟩
theorem rule_06c0477e609c_1 (e : Review) :
    linked check_06c0477e609c_1 e = true ↔ e.sameVersion = true ∧ check_06c0477e609c_1.goals ≠ [] ∧
      (∀ g ∈ check_06c0477e609c_1.goals, e.supported g = true) ∧
      (∀ s, check_06c0477e609c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_06c0477e609c_1.background = some s → e.identified s = true) :=
  linked_iff check_06c0477e609c_1 e
set_option maxRecDepth 4096 in
example : tests check_06c0477e609c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《沈阳市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a69e68a875745
原文节选
第一条（节选）　为了完善院前医疗急救体系，规范院前医疗急救行为，提高院前医疗急救服务水平，保障公民生命安全和身体健康，根据《中华人民共和国基本医疗卫生与健康促进法》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_12142d42b192_1 : Rule :=
  ⟨["完善院前医疗急救体系，规范院前医疗急救行为，提高院前医疗急救服务水平，保障公民生命安全和身体健康"], some "根据《中华人民共和国基本医疗卫生与健康促进法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_12142d42b192_1 (e : Review) :
    linked check_12142d42b192_1 e = true ↔ e.sameVersion = true ∧ check_12142d42b192_1.goals ≠ [] ∧
      (∀ g ∈ check_12142d42b192_1.goals, e.supported g = true) ∧
      (∀ s, check_12142d42b192_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_12142d42b192_1.background = some s → e.identified s = true) :=
  linked_iff check_12142d42b192_1 e
set_option maxRecDepth 4096 in
example : tests check_12142d42b192_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
