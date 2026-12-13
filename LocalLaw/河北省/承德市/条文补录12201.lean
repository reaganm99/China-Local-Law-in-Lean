import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第一条（节选）　为了加强城市供热用热管理,规范供热用热行为,维护供热用热双方的合法权益,提高供热质量,保障和改善民生,根据有关法律、法规,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_8bd86154a2e1_1 : Rule :=
  ⟨["加强城市供热用热管理", "规范供热用热行为", "维护供热用热双方的合法权益", "提高供热质量", "保障和改善民生"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_8bd86154a2e1_1 (e : Review) :
    linked check_8bd86154a2e1_1 e = true ↔ e.sameVersion = true ∧ check_8bd86154a2e1_1.goals ≠ [] ∧
      (∀ g ∈ check_8bd86154a2e1_1.goals, e.supported g = true) ∧
      (∀ s, check_8bd86154a2e1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8bd86154a2e1_1.background = some s → e.identified s = true) :=
  linked_iff check_8bd86154a2e1_1 e
set_option maxRecDepth 4096 in
example : tests check_8bd86154a2e1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第一条（节选）　为了规范城镇住宅物业管理活动,维护业主、物业使用人和物业服务人的合法权益,改善人民群众的生活和工作环境,根据《中华人民共和国民法典》国务院《物业管理条例》等法律法规,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_cde8c0d8a177_1 : Rule :=
  ⟨["规范城镇住宅物业管理活动", "维护业主、物业使用人和物业服务人的合法权益", "改善人民群众的生活和工作环境"], some "根据《中华人民共和国民法典》国务院《物业管理条例》等法律法规", some "结合本市实际"⟩
theorem rule_cde8c0d8a177_1 (e : Review) :
    linked check_cde8c0d8a177_1 e = true ↔ e.sameVersion = true ∧ check_cde8c0d8a177_1.goals ≠ [] ∧
      (∀ g ∈ check_cde8c0d8a177_1.goals, e.supported g = true) ∧
      (∀ s, check_cde8c0d8a177_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cde8c0d8a177_1.background = some s → e.identified s = true) :=
  linked_iff check_cde8c0d8a177_1 e
set_option maxRecDepth 4096 in
example : tests check_cde8c0d8a177_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第一条（节选）　为了引导和促进文明行为，培育和践行社会主义核心价值观，提升公民文明素质和城乡文明程度，建设新时代高质量发展的“生态强市、魅力承德”，根据《河北省文明行为促进条例》等有关法律法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_f63ef00251ed_1 : Rule :=
  ⟨["引导和促进文明行为", "培育和践行社会主义核心价值观", "提升公民文明素质和城乡文明程度", "建设新时代高质量发展的“生态强市、魅力承德”"], some "根据《河北省文明行为促进条例》等有关法律法规", some "结合本市实际"⟩
theorem rule_f63ef00251ed_1 (e : Review) :
    linked check_f63ef00251ed_1 e = true ↔ e.sameVersion = true ∧ check_f63ef00251ed_1.goals ≠ [] ∧
      (∀ g ∈ check_f63ef00251ed_1.goals, e.supported g = true) ∧
      (∀ s, check_f63ef00251ed_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f63ef00251ed_1.background = some s → e.identified s = true) :=
  linked_iff check_f63ef00251ed_1 e
set_option maxRecDepth 4096 in
example : tests check_f63ef00251ed_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第一条（节选）　为了加强我市农村村容村貌管理,改善农村人居环境,贯彻实施乡村振兴战略,促进农村生态文明建设,根据《中华人民共和国环境保护法》《中华人民共和国城乡规划法》《河北省生态环境保护条例》等相关法律法规,结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_463ffca66613_1 : Rule :=
  ⟨["加强我市农村村容村貌管理", "改善农村人居环境", "贯彻实施乡村振兴战略", "促进农村生态文明建设"], some "根据《中华人民共和国环境保护法》《中华人民共和国城乡规划法》《河北省生态环境保护条例》等相关法律法规", some "结合本市实际"⟩
theorem rule_463ffca66613_1 (e : Review) :
    linked check_463ffca66613_1 e = true ↔ e.sameVersion = true ∧ check_463ffca66613_1.goals ≠ [] ∧
      (∀ g ∈ check_463ffca66613_1.goals, e.supported g = true) ∧
      (∀ s, check_463ffca66613_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_463ffca66613_1.background = some s → e.identified s = true) :=
  linked_iff check_463ffca66613_1 e
set_option maxRecDepth 4096 in
example : tests check_463ffca66613_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
