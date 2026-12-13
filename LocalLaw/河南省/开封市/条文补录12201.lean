import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第一条（节选）　为了加强中小学校、幼儿园规划与建设，保障中小学校、幼儿园规划建设与经济社会发展、人口变化相适应，促进教育事业优先、均衡发展，根据有关法律法规，结合本市实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_07ae270b0e0c_1 : Rule :=
  ⟨["加强中小学校、幼儿园规划与建设", "保障中小学校、幼儿园规划建设与经济社会发展、人口变化相适应", "促进教育事业优先、均衡发展"], some "根据有关法律法规", some "结合本市实际"⟩
theorem rule_07ae270b0e0c_1 (e : Review) :
    linked check_07ae270b0e0c_1 e = true ↔ e.sameVersion = true ∧ check_07ae270b0e0c_1.goals ≠ [] ∧
      (∀ g ∈ check_07ae270b0e0c_1.goals, e.supported g = true) ∧
      (∀ s, check_07ae270b0e0c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_07ae270b0e0c_1.background = some s → e.identified s = true) :=
  linked_iff check_07ae270b0e0c_1 e
set_option maxRecDepth 4096 in
example : tests check_07ae270b0e0c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第一条（节选）　为了持续优化营商环境，维护经营主体合法权益，激发市场活力和社会创造力，融入服务全国统一大市场，推动经济社会高质量发展，根据《中华人民共和国民法典》、国务院《优化营商环境条例》、《河南省优化营商环境条例》等法律、法规，结合本市实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d65569935e14_1 : Rule :=
  ⟨["持续优化营商环境", "维护经营主体合法权益", "激发市场活力和社会创造力", "融入服务全国统一大市场", "推动经济社会高质量发展"], some "根据《中华人民共和国民法典》、国务院《优化营商环境条例》、《河南省优化营商环境条例》等法律、法规", some "结合本市实际"⟩
theorem rule_d65569935e14_1 (e : Review) :
    linked check_d65569935e14_1 e = true ↔ e.sameVersion = true ∧ check_d65569935e14_1.goals ≠ [] ∧
      (∀ g ∈ check_d65569935e14_1.goals, e.supported g = true) ∧
      (∀ s, check_d65569935e14_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d65569935e14_1.background = some s → e.identified s = true) :=
  linked_iff check_d65569935e14_1 e
set_option maxRecDepth 4096 in
example : tests check_d65569935e14_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement
