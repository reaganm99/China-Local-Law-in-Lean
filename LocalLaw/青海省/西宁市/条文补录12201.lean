import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第一条（节选）　为规范房地产开发经营行为，加强对城市房地产开发经营活动的监督管理，促进和保障房地产业的健康发展，根据《中华人民共和国城市房地产管理法》和国务院《城市房地产开发经营管理条例》等法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9fb75a0608cc_1 : Rule :=
  ⟨["规范房地产开发经营行为", "加强对城市房地产开发经营活动的监督管理", "促进和保障房地产业的健康发展"], some "根据《中华人民共和国城市房地产管理法》和国务院《城市房地产开发经营管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_9fb75a0608cc_1 (e : Review) :
    linked check_9fb75a0608cc_1 e = true ↔ e.sameVersion = true ∧ check_9fb75a0608cc_1.goals ≠ [] ∧
      (∀ g ∈ check_9fb75a0608cc_1.goals, e.supported g = true) ∧
      (∀ s, check_9fb75a0608cc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9fb75a0608cc_1.background = some s → e.identified s = true) :=
  linked_iff check_9fb75a0608cc_1 e
set_option maxRecDepth 4096 in
example : tests check_9fb75a0608cc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西宁市建设源网荷储一体化新型电力系统示范中心城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b267963a108e2
原文节选
第一条（节选）　为了规范建设西宁市源网荷储一体化新型电力系统示范中心城市，保障能源安全稳定可靠供应，推动能源利用绿色低碳转型，拓展零碳智慧应用场景，加快形成新质生产力，聚焦打造生态文明高地、建设产业“四地”中心城市定位，推进碳达峰碳中和目标，打造高原地区能源电力安全保障与绿色低碳转型发展的城市样板，根据《中华人民共和国能源法》、《中华人民共和国电力法》、《青海省清洁能源产业发展促进条例》等法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_97d706d20909_1 : Rule :=
  ⟨["规范建设西宁市源网荷储一体化新型电力系统示范中心城市", "保障能源安全稳定可靠供应", "推动能源利用绿色低碳转型", "拓展零碳智慧应用场景", "加快形成新质生产力", "聚焦打造生态文明高地、建设产业“四地”中心城市定位", "推进碳达峰碳中和目标", "打造高原地区能源电力安全保障与绿色低碳转型发展的城市样板"], some "根据《中华人民共和国能源法》、《中华人民共和国电力法》、《青海省清洁能源产业发展促进条例》等法律、法规", some "结合本市实际"⟩
theorem rule_97d706d20909_1 (e : Review) :
    linked check_97d706d20909_1 e = true ↔ e.sameVersion = true ∧ check_97d706d20909_1.goals ≠ [] ∧
      (∀ g ∈ check_97d706d20909_1.goals, e.supported g = true) ∧
      (∀ s, check_97d706d20909_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_97d706d20909_1.background = some s → e.identified s = true) :=
  linked_iff check_97d706d20909_1 e
set_option maxRecDepth 4096 in
example : tests check_97d706d20909_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
