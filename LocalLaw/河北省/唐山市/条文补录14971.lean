import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《唐山市消防车通道管理规定》
https://flk.npc.gov.cn/detail?id=ff808181915044450191691f07ce304b
原文节选
第一条（节选）　为了加强消防车通道管理，提高火灾扑救和应急救援通行保障水平，维护公共安全，根据《中华人民共和国消防法》、《河北省消防条例》等法律、法规，结合本市实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_aabb976844c2_1 : Rule :=
  ⟨["加强消防车通道管理，提高火灾扑救和应急救援通行保障水平，维护公共安全"], some "根据《中华人民共和国消防法》、《河北省消防条例》等法律、法规", some "结合本市实际"⟩
theorem rule_aabb976844c2_1 (e : Review) :
    linked check_aabb976844c2_1 e = true ↔ e.sameVersion = true ∧ check_aabb976844c2_1.goals ≠ [] ∧
      (∀ g ∈ check_aabb976844c2_1.goals, e.supported g = true) ∧
      (∀ s, check_aabb976844c2_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_aabb976844c2_1.background = some s → e.identified s = true) :=
  linked_iff check_aabb976844c2_1 e
set_option maxRecDepth 4096 in
example : tests check_aabb976844c2_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第一条（节选）　为了加强爱国卫生与健康促进工作，满足人民群众对美好生活的需要，推进文明、健康唐山建设，根据《中华人民共和国基本医疗卫生与健康促进法》、《河北省爱国卫生条例》等法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_7a147b275d23_1 : Rule :=
  ⟨["加强爱国卫生与健康促进工作，满足人民群众对美好生活的需要，推进文明、健康唐山建设"], some "根据《中华人民共和国基本医疗卫生与健康促进法》、《河北省爱国卫生条例》等法律、法规", some "结合本市实际"⟩
theorem rule_7a147b275d23_1 (e : Review) :
    linked check_7a147b275d23_1 e = true ↔ e.sameVersion = true ∧ check_7a147b275d23_1.goals ≠ [] ∧
      (∀ g ∈ check_7a147b275d23_1.goals, e.supported g = true) ∧
      (∀ s, check_7a147b275d23_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7a147b275d23_1.background = some s → e.identified s = true) :=
  linked_iff check_7a147b275d23_1 e
set_option maxRecDepth 4096 in
example : tests check_7a147b275d23_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第一条（节选）　为了提高防灾减灾救灾工作法治化、规范化、现代化水平，预防和减少自然灾害的发生，提高防灾减灾救灾能力，减轻自然灾害损失，保障人民生命财产安全，维护公共安全、生态安全和社会秩序，根据《中华人民共和国突发事件应对法》《自然灾害救助条例》等法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_bd806be771ec_1 : Rule :=
  ⟨["提高防灾减灾救灾工作法治化、规范化、现代化水平，预防和减少自然灾害的发生，提高防灾减灾救灾能力，减轻自然灾害损失，保障人民生命财产安全，维护公共安全、生态安全和社会秩序"], some "根据《中华人民共和国突发事件应对法》《自然灾害救助条例》等法律、法规", some "结合本市实际"⟩
theorem rule_bd806be771ec_1 (e : Review) :
    linked check_bd806be771ec_1 e = true ↔ e.sameVersion = true ∧ check_bd806be771ec_1.goals ≠ [] ∧
      (∀ g ∈ check_bd806be771ec_1.goals, e.supported g = true) ∧
      (∀ s, check_bd806be771ec_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bd806be771ec_1.background = some s → e.identified s = true) :=
  linked_iff check_bd806be771ec_1 e
set_option maxRecDepth 4096 in
example : tests check_bd806be771ec_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第一条（节选）　为了保障未成年人身心健康，培养未成年人良好品行，规范预防未成年人犯罪工作，有效预防未成年人违法犯罪，根据《中华人民共和国预防未成年人犯罪法》《中华人民共和国未成年人保护法》等法律法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_81ba530044de_1 : Rule :=
  ⟨["保障未成年人身心健康，培养未成年人良好品行，规范预防未成年人犯罪工作，有效预防未成年人违法犯罪"], some "根据《中华人民共和国预防未成年人犯罪法》《中华人民共和国未成年人保护法》等法律法规", some "结合本市实际"⟩
theorem rule_81ba530044de_1 (e : Review) :
    linked check_81ba530044de_1 e = true ↔ e.sameVersion = true ∧ check_81ba530044de_1.goals ≠ [] ∧
      (∀ g ∈ check_81ba530044de_1.goals, e.supported g = true) ∧
      (∀ s, check_81ba530044de_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_81ba530044de_1.background = some s → e.identified s = true) :=
  linked_iff check_81ba530044de_1 e
set_option maxRecDepth 4096 in
example : tests check_81ba530044de_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
