import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第一条（节选）　为了加强对人工影响天气工作的管理，防御和减轻气象灾害，合理利用气候资源，根据《中华人民共和国气象法》、国务院《人工影响天气管理条例》等国家有关法律、法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_7472505594c4_1 : Rule :=
  ⟨["加强对人工影响天气工作的管理，防御和减轻气象灾害，合理利用气候资源"], some "根据《中华人民共和国气象法》、国务院《人工影响天气管理条例》等国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_7472505594c4_1 (e : Review) :
    linked check_7472505594c4_1 e = true ↔ e.sameVersion = true ∧ check_7472505594c4_1.goals ≠ [] ∧
      (∀ g ∈ check_7472505594c4_1.goals, e.supported g = true) ∧
      (∀ s, check_7472505594c4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7472505594c4_1.background = some s → e.identified s = true) :=
  linked_iff check_7472505594c4_1 e
set_option maxRecDepth 4096 in
example : tests check_7472505594c4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360c3e382e43
原文节选
第一条（节选）　为了规范和加强公安机关警务辅助人员管理，保障警务辅助人员依法履行职责，维护警务辅助人员的合法权益，根据国家有关法律、法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_44d81e1be872_1 : Rule :=
  ⟨["规范和加强公安机关警务辅助人员管理，保障警务辅助人员依法履行职责，维护警务辅助人员的合法权益"], some "根据国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_44d81e1be872_1 (e : Review) :
    linked check_44d81e1be872_1 e = true ↔ e.sameVersion = true ∧ check_44d81e1be872_1.goals ≠ [] ∧
      (∀ g ∈ check_44d81e1be872_1.goals, e.supported g = true) ∧
      (∀ s, check_44d81e1be872_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_44d81e1be872_1.background = some s → e.identified s = true) :=
  linked_iff check_44d81e1be872_1 e
set_option maxRecDepth 4096 in
example : tests check_44d81e1be872_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区城镇基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3f2eb22f8
原文节选
第一条（节选）　为了规范城镇基本医疗保险关系，完善城镇基本医疗保险制度，维护参保人员的合法权益，促进城镇基本医疗保险事业的健康发展，根据《中华人民共和国社会保险法》和国家有关法律法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_0900a18a86fb_1 : Rule :=
  ⟨["规范城镇基本医疗保险关系，完善城镇基本医疗保险制度，维护参保人员的合法权益，促进城镇基本医疗保险事业的健康发展"], some "根据《中华人民共和国社会保险法》和国家有关法律法规", some "结合自治区实际"⟩
theorem rule_0900a18a86fb_1 (e : Review) :
    linked check_0900a18a86fb_1 e = true ↔ e.sameVersion = true ∧ check_0900a18a86fb_1.goals ≠ [] ∧
      (∀ g ∈ check_0900a18a86fb_1.goals, e.supported g = true) ∧
      (∀ s, check_0900a18a86fb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0900a18a86fb_1.background = some s → e.identified s = true) :=
  linked_iff check_0900a18a86fb_1 e
set_option maxRecDepth 4096 in
example : tests check_0900a18a86fb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0cbed1fa7
原文节选
第一条（节选）　为了弘扬社会正气，加强社会主义精神文明建设，维护社会治安，奖励和保护见义勇为人员，根据国家有关法律、法规，结合自治区实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_3e34661575be_1 : Rule :=
  ⟨["弘扬社会正气，加强社会主义精神文明建设，维护社会治安，奖励和保护见义勇为人员"], some "根据国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_3e34661575be_1 (e : Review) :
    linked check_3e34661575be_1 e = true ↔ e.sameVersion = true ∧ check_3e34661575be_1.goals ≠ [] ∧
      (∀ g ∈ check_3e34661575be_1.goals, e.supported g = true) ∧
      (∀ s, check_3e34661575be_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3e34661575be_1.background = some s → e.identified s = true) :=
  linked_iff check_3e34661575be_1 e
set_option maxRecDepth 4096 in
example : tests check_3e34661575be_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
