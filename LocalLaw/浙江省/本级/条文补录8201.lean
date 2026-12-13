import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第五十七条（节选）　提出质询案的代表对受质询机关的答复不满意的，可以继续提出质询，
条件与行为同案核对
-/
def check_c378060d1ceb_57 : Rule :=
  ⟨"提出质询案的代表对受质询机关的答复不满意", .condition, .option, "继续提出质询"⟩
theorem rule_c378060d1ceb_57 (e : Evidence) :
    review check_c378060d1ceb_57 e = present check_c378060d1ceb_57.mode ↔ matched check_c378060d1ceb_57 e :=
  present_iff check_c378060d1ceb_57 e
example : tests check_c378060d1ceb_57 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第二十一条（节选）　书写投诉文书有困难的，可以口头投诉，
条件与行为同案核对
-/
def check_6dd90267e2bc_21 : Rule :=
  ⟨"书写投诉文书有困难", .condition, .option, "口头投诉"⟩
theorem rule_6dd90267e2bc_21 (e : Evidence) :
    review check_6dd90267e2bc_21 e = present check_6dd90267e2bc_21.mode ↔ matched check_6dd90267e2bc_21 e :=
  present_iff check_6dd90267e2bc_21 e
example : tests check_6dd90267e2bc_21 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第十条（节选）　个人申请从事司法鉴定业务的，应当拥护宪法，
条件与行为同案核对
-/
def check_e4ea9ff0f7c0_10 : Rule :=
  ⟨"个人申请从事司法鉴定业务", .condition, .duty, "拥护宪法"⟩
theorem rule_e4ea9ff0f7c0_10 (e : Evidence) :
    review check_e4ea9ff0f7c0_10 e = present check_e4ea9ff0f7c0_10.mode ↔ matched check_e4ea9ff0f7c0_10 e :=
  present_iff check_e4ea9ff0f7c0_10 e
example : tests check_e4ea9ff0f7c0_10 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第四十五条（节选）　常务委员会组成人员在审议前，应当围绕监督议题，
参照事件与行动次序核对
-/
def check_7dd7269b174e_45 : Rule :=
  ⟨"常务委员会组成人员在审议", .before, .duty, "围绕监督议题"⟩
theorem rule_7dd7269b174e_45 (e : Evidence) :
    review check_7dd7269b174e_45 e = present check_7dd7269b174e_45.mode ↔ matched check_7dd7269b174e_45 e :=
  present_iff check_7dd7269b174e_45 e
example : tests check_7dd7269b174e_45 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .fulfilled, .wrongOccasion, .wrongOccasion] := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第十七条（节选）　人民政府、监察委员会、人民法院、人民检察院在执行本级人民代表大会常务委员会关于重大事项的决议、决定过程中，认为需要变更决议、决定有关事项的，应当提请常务委员会决定。
条件与行为同案核对
-/
def check_3c66e5e410a9_17 : Rule :=
  ⟨"人民政府、监察委员会、人民法院、人民检察院在执行本级人民代表大会常务委员会关于重大事项的决议、决定过程中，认为需要变更决议、决定有关事项", .condition, .duty, "提请常务委员会决定"⟩
theorem rule_3c66e5e410a9_17 (e : Evidence) :
    review check_3c66e5e410a9_17 e = present check_3c66e5e410a9_17.mode ↔ matched check_3c66e5e410a9_17 e :=
  present_iff check_3c66e5e410a9_17 e
example : tests check_3c66e5e410a9_17 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第二十四条（节选）　投票结束后，应当封存所有票箱，
参照事件与行动次序核对
-/
def check_0a37f9b61e1a_24 : Rule :=
  ⟨"投票结束", .after, .duty, "封存所有票箱"⟩
theorem rule_0a37f9b61e1a_24 (e : Evidence) :
    review check_0a37f9b61e1a_24 e = present check_0a37f9b61e1a_24.mode ↔ matched check_0a37f9b61e1a_24 e :=
  present_iff check_0a37f9b61e1a_24 e
example : tests check_0a37f9b61e1a_24 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .wrongOccasion, .fulfilled] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第二十九条（节选）　职务相同、票数相同的，应当继续组织投票，
条件与行为同案核对
-/
def check_0a37f9b61e1a_29 : Rule :=
  ⟨"职务相同、票数相同", .condition, .duty, "继续组织投票"⟩
theorem rule_0a37f9b61e1a_29 (e : Evidence) :
    review check_0a37f9b61e1a_29 e = present check_0a37f9b61e1a_29.mode ↔ matched check_0a37f9b61e1a_29 e :=
  present_iff check_0a37f9b61e1a_29 e
example : tests check_0a37f9b61e1a_29 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第四十九条（节选）　有争议的森林、林木和林地在纠纷解决前，应当维护现状，
参照事件与行动次序核对
-/
def check_1c112990b7c6_49 : Rule :=
  ⟨"有争议的森林、林木和林地在纠纷解决", .before, .duty, "维护现状"⟩
theorem rule_1c112990b7c6_49 (e : Evidence) :
    review check_1c112990b7c6_49 e = present check_1c112990b7c6_49.mode ↔ matched check_1c112990b7c6_49 e :=
  present_iff check_1c112990b7c6_49 e
example : tests check_1c112990b7c6_49 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .fulfilled, .wrongOccasion, .wrongOccasion] := by rfl

end LocalLaw.Supplement
