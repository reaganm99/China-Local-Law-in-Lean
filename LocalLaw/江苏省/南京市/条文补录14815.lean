import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第十八条（节选）　新建十二层以下住宅以及新建、改建、扩建有热水需求的公共建筑，应当按照规定统一设计、安装太阳能热水系统。
明示办理依据核对
-/
def check_4ac63fd6c002_18 : Rule :=
  ⟨"新建十二层以下住宅以及新建、改建、扩建有热水需求的公共建筑，应当", false, "按照规定", "统一设计、安装太阳能热水系统", .rules, false⟩
theorem rule_4ac63fd6c002_18 (e : Evidence) :
    review check_4ac63fd6c002_18 e = .met ↔ observed check_4ac63fd6c002_18 e :=
  met_iff check_4ac63fd6c002_18 e
example : tests check_4ac63fd6c002_18 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
