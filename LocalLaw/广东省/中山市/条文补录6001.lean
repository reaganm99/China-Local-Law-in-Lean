import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第三条（节选）　排水应当遵循尊重自然、统筹规划、建管并重、保障安全、综合利用的原则，实行设施配套建设、雨污分流和精细管理。
并列行动分别核对
-/
def check_90f6773ccffc_3 : Rule :=
  ⟨"排水应当", "遵循尊重自然、统筹规划、建管并重、保障安全、综合利用的原则", "", "实行设施配套建设、雨污分流和精细管理", .must⟩
theorem rule_90f6773ccffc_3 (e : Evidence) :
    review check_90f6773ccffc_3 e = .met ↔ complete check_90f6773ccffc_3 e :=
  met_iff check_90f6773ccffc_3 e
example : tests check_90f6773ccffc_3 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《中山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967febe7a065c3
原文节选
第八条（节选）　编制或者修改城市道路、绿地、水系统、排水防涝等专项规划，应当将海绵城市建设要求、管控指标、建设内容等纳入其中，并与海绵城市专项规划相衔接。
同案两步履行核对
-/
def check_946b43d36635_8 : Rule :=
  ⟨"编制或者修改城市道路、绿地、水系统、排水防涝等专项规划，应当", "将海绵城市建设要求、管控指标、建设内容等纳入其中", "并", "与海绵城市专项规划相衔接", .must⟩
theorem rule_946b43d36635_8 (e : Evidence) :
    review check_946b43d36635_8 e = .met ↔ complete check_946b43d36635_8 e :=
  met_iff check_946b43d36635_8 e
example : tests check_946b43d36635_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
