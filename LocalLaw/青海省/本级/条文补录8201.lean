import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《青海省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128930bd749a4
原文节选
第十一条（节选）　省人民政府、省高级人民法院、省人民检察院在执行省人大常委会关于重大事项的决议、决定过程中，认为需要调整有关事项的，应当报省人大常委会讨论决定。
条件与行为同案核对
-/
def check_cd7700c51e5c_11 : Rule :=
  ⟨"省人民政府、省高级人民法院、省人民检察院在执行省人大常委会关于重大事项的决议、决定过程中，认为需要调整有关事项", .condition, .duty, "报省人大常委会讨论决定"⟩
theorem rule_cd7700c51e5c_11 (e : Evidence) :
    review check_cd7700c51e5c_11 e = present check_cd7700c51e5c_11.mode ↔ matched check_cd7700c51e5c_11 e :=
  present_iff check_cd7700c51e5c_11 e
example : tests check_cd7700c51e5c_11 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第五十四条（节选）　提质询案的代表对答复质询不满意的，可以提出要求，
条件与行为同案核对
-/
def check_b84ce2eb02a2_54 : Rule :=
  ⟨"提质询案的代表对答复质询不满意", .condition, .option, "提出要求"⟩
theorem rule_b84ce2eb02a2_54 (e : Evidence) :
    review check_b84ce2eb02a2_54 e = present check_b84ce2eb02a2_54.mode ↔ matched check_b84ce2eb02a2_54 e :=
  present_iff check_b84ce2eb02a2_54 e
example : tests check_b84ce2eb02a2_54 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第八条（节选）　选举委员会的组成人员为代表候选人的，应当辞去选举委员会的职务，
条件与行为同案核对
-/
def check_3f133be2ef77_8 : Rule :=
  ⟨"选举委员会的组成人员为代表候选人", .condition, .duty, "辞去选举委员会的职务"⟩
theorem rule_3f133be2ef77_8 (e : Evidence) :
    review check_3f133be2ef77_8 e = present check_3f133be2ef77_8.mode ↔ matched check_3f133be2ef77_8 e :=
  present_iff check_3f133be2ef77_8 e
example : tests check_3f133be2ef77_8 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第四十二条（节选）　提出质询案的常务委员会组成人员的过半数对答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_29cdf146ee94_42 : Rule :=
  ⟨"提出质询案的常务委员会组成人员的过半数对答复不满意", .condition, .option, "提出要求"⟩
theorem rule_29cdf146ee94_42 (e : Evidence) :
    review check_29cdf146ee94_42 e = present check_29cdf146ee94_42.mode ↔ matched check_29cdf146ee94_42 e :=
  present_iff check_29cdf146ee94_42 e
example : tests check_29cdf146ee94_42 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第三十九条（节选）　在乡规划、村庄规划区内农（牧）民新建住宅的，应当持拟建房的用地证明、村民委员会意见、有效身份证件等资料，
条件与行为同案核对
-/
def check_06da40a84176_39 : Rule :=
  ⟨"在乡规划、村庄规划区内农（牧）民新建住宅", .condition, .duty, "持拟建房的用地证明、村民委员会意见、有效身份证件等资料"⟩
theorem rule_06da40a84176_39 (e : Evidence) :
    review check_06da40a84176_39 e = present check_06da40a84176_39.mode ↔ matched check_06da40a84176_39 e :=
  present_iff check_06da40a84176_39 e
example : tests check_06da40a84176_39 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第二十七条（节选）　投票结束后，应当封存票箱，
参照事件与行动次序核对
-/
def check_a93a589f7836_27 : Rule :=
  ⟨"投票结束", .after, .duty, "封存票箱"⟩
theorem rule_a93a589f7836_27 (e : Evidence) :
    review check_a93a589f7836_27 e = present check_a93a589f7836_27.mode ↔ matched check_a93a589f7836_27 e :=
  present_iff check_a93a589f7836_27 e
example : tests check_a93a589f7836_27 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .wrongOccasion, .fulfilled] := by rfl

end LocalLaw.Supplement
