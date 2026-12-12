import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第十四条（节选）　新建、改建、扩建建筑物应当按照规定配建停车设施。
明示办理依据核对
-/
def check_7ae6a03363fe_14 : Rule :=
  ⟨"新建、改建、扩建建筑物应当", false, "按照规定", "配建停车设施", .rules, false⟩
theorem rule_7ae6a03363fe_14 (e : Evidence) :
    review check_7ae6a03363fe_14 e = .met ↔ observed check_7ae6a03363fe_14 e :=
  met_iff check_7ae6a03363fe_14 e
example : tests check_7ae6a03363fe_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
