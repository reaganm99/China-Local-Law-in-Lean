import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《无锡市社会医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d551a2d25be2
原文节选
第一条（节选）　为了加强对社会医疗机构的管理，规范医疗行为，促进社会医疗机构发展，保障人民健康，依据《中华人民共和国基本医疗卫生与健康促进法》《中华人民共和国执业医师法》和国务院《医疗机构管理条例》等法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_ae5cdf40cfd9_1 : Rule :=
  ⟨["加强对社会医疗机构的管理，规范医疗行为，促进社会医疗机构发展，保障人民健康"], some "依据《中华人民共和国基本医疗卫生与健康促进法》《中华人民共和国执业医师法》和国务院《医疗机构管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_ae5cdf40cfd9_1 (e : Review) :
    linked check_ae5cdf40cfd9_1 e = true ↔ e.sameVersion = true ∧ check_ae5cdf40cfd9_1.goals ≠ [] ∧
      (∀ g ∈ check_ae5cdf40cfd9_1.goals, e.supported g = true) ∧
      (∀ s, check_ae5cdf40cfd9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ae5cdf40cfd9_1.background = some s → e.identified s = true) :=
  linked_iff check_ae5cdf40cfd9_1 e
set_option maxRecDepth 4096 in
example : tests check_ae5cdf40cfd9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第一条（节选）　为了加强和规范预防职务犯罪工作，有效地预防职务犯罪，推进廉政建设，根据宪法和有关法律、法规的规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_5aa3f0165e47_1 : Rule :=
  ⟨["加强和规范预防职务犯罪工作，有效地预防职务犯罪，推进廉政建设"], some "根据宪法和有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_5aa3f0165e47_1 (e : Review) :
    linked check_5aa3f0165e47_1 e = true ↔ e.sameVersion = true ∧ check_5aa3f0165e47_1.goals ≠ [] ∧
      (∀ g ∈ check_5aa3f0165e47_1.goals, e.supported g = true) ∧
      (∀ s, check_5aa3f0165e47_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_5aa3f0165e47_1.background = some s → e.identified s = true) :=
  linked_iff check_5aa3f0165e47_1 e
set_option maxRecDepth 4096 in
example : tests check_5aa3f0165e47_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
