import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第三十七条（节选）　劳动者与用人单位发生工资支付争议的，可以依法申请调解，
条件与行为同案核对
-/
def check_6a04c9e59538_37 : Rule :=
  ⟨"劳动者与用人单位发生工资支付争议", .condition, .option, "依法申请调解"⟩
theorem rule_6a04c9e59538_37 (e : Evidence) :
    review check_6a04c9e59538_37 e = present check_6a04c9e59538_37.mode ↔ matched check_6a04c9e59538_37 e :=
  present_iff check_6a04c9e59538_37 e
example : tests check_6a04c9e59538_37 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《厦门市无居民海岛保护与利用管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338
原文节选
第十七条（节选）　本办法施行前取得合法手续利用无居民海岛，符合无居民海岛保护与利用规划的，可以继续利用，
条件与行为同案核对
-/
def check_43da844c8fe7_17 : Rule :=
  ⟨"本办法施行前取得合法手续利用无居民海岛，符合无居民海岛保护与利用规划", .condition, .option, "继续利用"⟩
theorem rule_43da844c8fe7_17 (e : Evidence) :
    review check_43da844c8fe7_17 e = present check_43da844c8fe7_17.mode ↔ matched check_43da844c8fe7_17 e :=
  present_iff check_43da844c8fe7_17 e
example : tests check_43da844c8fe7_17 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
