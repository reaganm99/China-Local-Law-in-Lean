import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《本溪市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdb0883ebc
原文节选
第十一条（节选）　市、自治县供水行政主管部门、环保部门、卫生监管部门应当按照各自职责定期对城市供水水源的水质进行监测，
明示办理依据核对
-/
def check_2e50890532d3_11 : Rule :=
  ⟨"市、自治县供水行政主管部门、环保部门、卫生监管部门应当", false, "按照各自职责", "定期对城市供水水源的水质进行监测", .division, false⟩
theorem rule_2e50890532d3_11 (e : Evidence) :
    review check_2e50890532d3_11 e = .met ↔ observed check_2e50890532d3_11 e :=
  met_iff check_2e50890532d3_11 e
example : tests check_2e50890532d3_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第十三条（节选）　位于森林公园、自然保护区、风景名胜区和水库、河流、公路等特殊区位范围内的森林资源进行流转，应当依照有关规定经相关行政主管部门批准。
明示办理依据核对
-/
def check_f68e13a011d1_13 : Rule :=
  ⟨"位于森林公园、自然保护区、风景名胜区和水库、河流、公路等特殊区位范围内的森林资源进行流转，应当", false, "依照有关规定", "经相关行政主管部门批准", .rules, false⟩
theorem rule_f68e13a011d1_13 (e : Evidence) :
    review check_f68e13a011d1_13 e = .met ↔ observed check_f68e13a011d1_13 e :=
  met_iff check_f68e13a011d1_13 e
example : tests check_f68e13a011d1_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
