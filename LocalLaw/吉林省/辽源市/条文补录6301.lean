import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第七条（节选）　新建、扩建、改建的公园、广场、景观绿地等城市建设项目以及居民住宅建设项目，应当按照规定配套建设相应的室外公共体育设施。
明示办理依据核对
-/
def check_bb748823ec89_7 : Rule :=
  ⟨"新建、扩建、改建的公园、广场、景观绿地等城市建设项目以及居民住宅建设项目，应当", false, "按照规定", "配套建设相应的室外公共体育设施", .rules, false⟩
theorem rule_bb748823ec89_7 (e : Evidence) :
    review check_bb748823ec89_7 e = .met ↔ observed check_bb748823ec89_7 e :=
  met_iff check_bb748823ec89_7 e
example : tests check_bb748823ec89_7 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
