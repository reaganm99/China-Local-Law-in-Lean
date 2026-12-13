import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，弘扬中华传统美德，引导和规范公民行为，提升公民文明素养，促进社会文明进步，根据宪法和有关法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2de90f02b8fc_1 : Rule :=
  ⟨["培育和践行社会主义核心价值观", "弘扬中华传统美德", "引导和规范公民行为", "提升公民文明素养", "促进社会文明进步"], some "根据宪法和有关法律、法规", some "结合本市实际"⟩
theorem rule_2de90f02b8fc_1 (e : Review) :
    linked check_2de90f02b8fc_1 e = true ↔ e.sameVersion = true ∧ check_2de90f02b8fc_1.goals ≠ [] ∧
      (∀ g ∈ check_2de90f02b8fc_1.goals, e.supported g = true) ∧
      (∀ s, check_2de90f02b8fc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2de90f02b8fc_1.background = some s → e.identified s = true) :=
  linked_iff check_2de90f02b8fc_1 e
set_option maxRecDepth 4096 in
example : tests check_2de90f02b8fc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第一条（节选）　为了加强丹东鸭绿江口湿地国家级自然保护区（以下简称“自然保护区”）的建设、管理和保护，促进湿地资源可持续利用，维护区域生态安全，根据《中华人民共和国环境保护法》《中华人民共和国自然保护区条例》《辽宁省湿地保护条例》等有关法律、法规，结合自然保护区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_402e035083e1_1 : Rule :=
  ⟨["加强丹东鸭绿江口湿地国家级自然保护区（以下简称“自然保护区”）的建设、管理和保护", "促进湿地资源可持续利用", "维护区域生态安全"], some "根据《中华人民共和国环境保护法》《中华人民共和国自然保护区条例》《辽宁省湿地保护条例》等有关法律、法规", some "结合自然保护区实际"⟩
theorem rule_402e035083e1_1 (e : Review) :
    linked check_402e035083e1_1 e = true ↔ e.sameVersion = true ∧ check_402e035083e1_1.goals ≠ [] ∧
      (∀ g ∈ check_402e035083e1_1.goals, e.supported g = true) ∧
      (∀ s, check_402e035083e1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_402e035083e1_1.background = some s → e.identified s = true) :=
  linked_iff check_402e035083e1_1 e
set_option maxRecDepth 4096 in
example : tests check_402e035083e1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
