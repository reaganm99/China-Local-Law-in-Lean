import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文节选
第一条（节选）　为了维护公共场所治安秩序，保障公共安全，保护公民、法人和其他组织的合法权益，根据有关法律、行政法规，结合成都市实际，制定本规定。
首条整组目的和明示背景核对
-/
def check_bad9d2312979_1 : Rule :=
  ⟨["维护公共场所治安秩序，保障公共安全，保护公民、法人和其他组织的合法权益"], some "根据有关法律、行政法规", some "结合成都市实际"⟩
theorem rule_bad9d2312979_1 (e : Review) :
    linked check_bad9d2312979_1 e = true ↔ e.sameVersion = true ∧ check_bad9d2312979_1.goals ≠ [] ∧
      (∀ g ∈ check_bad9d2312979_1.goals, e.supported g = true) ∧
      (∀ s, check_bad9d2312979_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bad9d2312979_1.background = some s → e.identified s = true) :=
  linked_iff check_bad9d2312979_1 e
set_option maxRecDepth 4096 in
example : tests check_bad9d2312979_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第一条（节选）　为了规范城市管理综合行政执法行为，促进依法行政，维护城市管理秩序，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》《四川省城市管理综合行政执法条例》等法律、法规，结合成都市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_0828bd8d83dc_1 : Rule :=
  ⟨["规范城市管理综合行政执法行为，促进依法行政，维护城市管理秩序，保护公民、法人和其他组织的合法权益"], some "根据《中华人民共和国行政处罚法》《中华人民共和国行政强制法》《四川省城市管理综合行政执法条例》等法律、法规", some "结合成都市实际"⟩
theorem rule_0828bd8d83dc_1 (e : Review) :
    linked check_0828bd8d83dc_1 e = true ↔ e.sameVersion = true ∧ check_0828bd8d83dc_1.goals ≠ [] ∧
      (∀ g ∈ check_0828bd8d83dc_1.goals, e.supported g = true) ∧
      (∀ s, check_0828bd8d83dc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0828bd8d83dc_1.background = some s → e.identified s = true) :=
  linked_iff check_0828bd8d83dc_1 e
set_option maxRecDepth 4096 in
example : tests check_0828bd8d83dc_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第一条（节选）　为了提高社会急救医疗服务水平和能力，为急危重症患者提供及时、规范、有效的急救医疗服务，保障市民身体健康和生命安全，促进社会急救医疗事业发展，根据《中华人民共和国基本医疗卫生与健康促进法》等法律法规，结合成都市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_584a32c36a02_1 : Rule :=
  ⟨["提高社会急救医疗服务水平和能力，为急危重症患者提供及时、规范、有效的急救医疗服务，保障市民身体健康和生命安全，促进社会急救医疗事业发展"], some "根据《中华人民共和国基本医疗卫生与健康促进法》等法律法规", some "结合成都市实际"⟩
theorem rule_584a32c36a02_1 (e : Review) :
    linked check_584a32c36a02_1 e = true ↔ e.sameVersion = true ∧ check_584a32c36a02_1.goals ≠ [] ∧
      (∀ g ∈ check_584a32c36a02_1.goals, e.supported g = true) ∧
      (∀ s, check_584a32c36a02_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_584a32c36a02_1.background = some s → e.identified s = true) :=
  linked_iff check_584a32c36a02_1 e
set_option maxRecDepth 4096 in
example : tests check_584a32c36a02_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
