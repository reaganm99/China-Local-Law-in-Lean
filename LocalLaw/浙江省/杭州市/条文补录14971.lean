import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第一条（节选）　为了贯彻实施健康中国战略，推进健康杭州建设，打造健康中国示范区，提升健康治理水平，全方位全生命周期保障全民健康，根据《中华人民共和国基本医疗卫生与健康促进法》、《浙江省爱国卫生促进条例》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_f7979d994ea1_1 : Rule :=
  ⟨["贯彻实施健康中国战略，推进健康杭州建设，打造健康中国示范区，提升健康治理水平，全方位全生命周期保障全民健康"], some "根据《中华人民共和国基本医疗卫生与健康促进法》、《浙江省爱国卫生促进条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_f7979d994ea1_1 (e : Review) :
    linked check_f7979d994ea1_1 e = true ↔ e.sameVersion = true ∧ check_f7979d994ea1_1.goals ≠ [] ∧
      (∀ g ∈ check_f7979d994ea1_1.goals, e.supported g = true) ∧
      (∀ s, check_f7979d994ea1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f7979d994ea1_1.background = some s → e.identified s = true) :=
  linked_iff check_f7979d994ea1_1 e
set_option maxRecDepth 4096 in
example : tests check_f7979d994ea1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第一条（节选）　为了规范公安机关警务辅助人员管理，保障警务辅助人员合法权益，充分发挥警务辅助人员在协助公安机关人民警察维护社会治安、打击违法犯罪和服务人民群众等方面的作用，根据国家有关规定，结合本市实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_b9024af08017_1 : Rule :=
  ⟨["规范公安机关警务辅助人员管理，保障警务辅助人员合法权益，充分发挥警务辅助人员在协助公安机关人民警察维护社会治安、打击违法犯罪和服务人民群众等方面的作用"], some "根据国家有关规定", some "结合本市实际"⟩
theorem rule_b9024af08017_1 (e : Review) :
    linked check_b9024af08017_1 e = true ↔ e.sameVersion = true ∧ check_b9024af08017_1.goals ≠ [] ∧
      (∀ g ∈ check_b9024af08017_1.goals, e.supported g = true) ∧
      (∀ s, check_b9024af08017_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b9024af08017_1.background = some s → e.identified s = true) :=
  linked_iff check_b9024af08017_1 e
set_option maxRecDepth 4096 in
example : tests check_b9024af08017_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文节选
第一条（节选）　为了加强大型群众性活动安全管理，保护人民群众生命和财产安全，维护社会治安秩序和公共安全，根据国务院《大型群众性活动安全管理条例》等有关法律、法规，结合本市实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_0c25d030c634_1 : Rule :=
  ⟨["加强大型群众性活动安全管理，保护人民群众生命和财产安全，维护社会治安秩序和公共安全"], some "根据国务院《大型群众性活动安全管理条例》等有关法律、法规", some "结合本市实际"⟩
theorem rule_0c25d030c634_1 (e : Review) :
    linked check_0c25d030c634_1 e = true ↔ e.sameVersion = true ∧ check_0c25d030c634_1.goals ≠ [] ∧
      (∀ g ∈ check_0c25d030c634_1.goals, e.supported g = true) ∧
      (∀ s, check_0c25d030c634_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0c25d030c634_1.background = some s → e.identified s = true) :=
  linked_iff check_0c25d030c634_1 e
set_option maxRecDepth 4096 in
example : tests check_0c25d030c634_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
