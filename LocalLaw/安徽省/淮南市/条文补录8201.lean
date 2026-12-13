import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第五十条（节选）　城市管理行政执法人员在执行职务时，应当宣传法律、法规，
参照事件与行动次序核对
-/
def check_46977e581c83_50 : Rule :=
  ⟨"城市管理行政执法人员在执行职务", .during, .duty, "宣传法律、法规"⟩
theorem rule_46977e581c83_50 (e : Evidence) :
    review check_46977e581c83_50 e = present check_46977e581c83_50.mode ↔ matched check_46977e581c83_50 e :=
  present_iff check_46977e581c83_50 e
example : tests check_46977e581c83_50 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第二十四条（节选）　供热企业工作人员需要入户进行检查、维修用热设施时，应当出示证件，
参照事件与行动次序核对
-/
def check_3915041743a0_24 : Rule :=
  ⟨"供热企业工作人员需要入户进行检查、维修用热设施", .during, .duty, "出示证件"⟩
theorem rule_3915041743a0_24 (e : Evidence) :
    review check_3915041743a0_24 e = present check_3915041743a0_24.mode ↔ matched check_3915041743a0_24 e :=
  present_iff check_3915041743a0_24 e
example : tests check_3915041743a0_24 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
