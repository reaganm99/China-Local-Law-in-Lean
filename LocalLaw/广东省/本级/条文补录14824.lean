import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《广东省商事登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f22478da00380
原文节选
第三十六条（节选）　拒不改正的，可以直接在名称数据库中删除该商事主体名称，
条件与行为同案核对
-/
def check_9722add26f57_36 : Rule :=
  ⟨"拒不改正", .condition, .option, "直接在名称数据库中删除该商事主体名称"⟩
theorem rule_9722add26f57_36 (e : Evidence) :
    review check_9722add26f57_36 e = present check_9722add26f57_36.mode ↔ matched check_9722add26f57_36 e :=
  present_iff check_9722add26f57_36 e
example : tests check_9722add26f57_36 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《广东省社会保障卡居民服务一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019299c95acd5069
原文节选
第二十条（节选）　给持卡人或者其他利害关系人造成经济损失的，应当依法予以赔偿。
条件与行为同案核对
-/
def check_c0f52610da60_20 : Rule :=
  ⟨"给持卡人或者其他利害关系人造成经济损失", .condition, .duty, "依法予以赔偿"⟩
theorem rule_c0f52610da60_20 (e : Evidence) :
    review check_c0f52610da60_20 e = present check_c0f52610da60_20.mode ↔ matched check_c0f52610da60_20 e :=
  present_iff check_c0f52610da60_20 e
example : tests check_c0f52610da60_20 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第四十一条（节选）　信用主体提出不公开自身表彰奖励、志愿服务、慈善捐赠或者见义勇为信息的，应当尊重其意思表示，
条件与行为同案核对
-/
def check_f33edbcd2fa9_41 : Rule :=
  ⟨"信用主体提出不公开自身表彰奖励、志愿服务、慈善捐赠或者见义勇为信息", .condition, .duty, "尊重其意思表示"⟩
theorem rule_f33edbcd2fa9_41 (e : Evidence) :
    review check_f33edbcd2fa9_41 e = present check_f33edbcd2fa9_41.mode ↔ matched check_f33edbcd2fa9_41 e :=
  present_iff check_f33edbcd2fa9_41 e
example : tests check_f33edbcd2fa9_41 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
