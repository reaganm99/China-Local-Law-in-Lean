import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第三十九条（节选）　城市公共场所应当按照城市环境卫生标准设置公共厕所、垃圾收集容器以及其他配套的公共环境卫生设施。
依规办理核对
-/
def check_51a243f639ad_39 : Rule := ⟨"城市公共场所", none, .applyRule, "城市环境卫生标准",
    "城市环境卫生标准", [], some "设置公共厕所、垃圾收集容器以及其他配套的公共环境卫生设施"⟩
theorem rule_51a243f639ad_39 (e : Evidence) :
    review check_51a243f639ad_39 e = .unmet ↔ gap check_51a243f639ad_39 e :=
  gap_iff check_51a243f639ad_39 e
example : tests check_51a243f639ad_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第三条（节选）　宝石加工环境污染防治应当遵循统一领导、分级负责、科学规划、综合治理、公众参与相结合的原则。
原则适用核对
-/
def check_eced47e0f1b6_3 : Rule := ⟨"宝石加工环境污染防治", none, .principle, "统一领导、分级负责、科学规划、综合治理、公众参与相结合的原则",
    "统一领导、分级负责、科学规划、综合治理、公众参与相结合的原则", [], none⟩
theorem rule_eced47e0f1b6_3 (e : Evidence) :
    review check_eced47e0f1b6_3 e = .unmet ↔ gap check_eced47e0f1b6_3 e :=
  gap_iff check_eced47e0f1b6_3 e
example : tests check_eced47e0f1b6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第三条（节选）　制定本市地方性法规应当遵循《中华人民共和国立法法》规定的原则。
原则适用核对
-/
def check_611093d40eb6_3 : Rule := ⟨"制定本市地方性法规", none, .principle, "《中华人民共和国立法法》规定的原则",
    "《中华人民共和国立法法》规定的原则", [], none⟩
theorem rule_611093d40eb6_3 (e : Evidence) :
    review check_611093d40eb6_3 e = .unmet ↔ gap check_611093d40eb6_3 e :=
  gap_iff check_611093d40eb6_3 e
example : tests check_611093d40eb6_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
