import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《唐山市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019375f595000605
原文节选
第十九条（节选）　修建农村公路需要使用国有荒山、荒地或者需要在国有荒山、荒地、河滩和滩涂上挖砂、采石、取土的，应当依法办理审批手续，
条件与行为同案核对
-/
def check_ac3e881e7463_19 : Rule :=
  ⟨"修建农村公路需要使用国有荒山、荒地或者需要在国有荒山、荒地、河滩和滩涂上挖砂、采石、取土", .condition, .duty, "依法办理审批手续"⟩
theorem rule_ac3e881e7463_19 (e : Evidence) :
    review check_ac3e881e7463_19 e = present check_ac3e881e7463_19.mode ↔ matched check_ac3e881e7463_19 e :=
  present_iff check_ac3e881e7463_19 e
example : tests check_ac3e881e7463_19 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第六十四条（节选）　在城市、镇规划区内因建设工程施工、堆料等需要临时使用土地的，应当先征求拟占用地权属单位或者个人的意见，
条件与行为同案核对
-/
def check_67ab0d795a1d_64 : Rule :=
  ⟨"在城市、镇规划区内因建设工程施工、堆料等需要临时使用土地", .condition, .duty, "先征求拟占用地权属单位或者个人的意见"⟩
theorem rule_67ab0d795a1d_64 (e : Evidence) :
    review check_67ab0d795a1d_64 e = present check_67ab0d795a1d_64.mode ↔ matched check_67ab0d795a1d_64 e :=
  present_iff check_67ab0d795a1d_64 e
example : tests check_67ab0d795a1d_64 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第三十二条（节选）　运输建筑垃圾时，应当随车携带建筑垃圾处置核准文件，
参照事件与行动次序核对
-/
def check_2c9bd2872cb0_32 : Rule :=
  ⟨"运输建筑垃圾", .during, .duty, "随车携带建筑垃圾处置核准文件"⟩
theorem rule_2c9bd2872cb0_32 (e : Evidence) :
    review check_2c9bd2872cb0_32 e = present check_2c9bd2872cb0_32.mode ↔ matched check_2c9bd2872cb0_32 e :=
  present_iff check_2c9bd2872cb0_32 e
example : tests check_2c9bd2872cb0_32 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

end LocalLaw.Supplement
