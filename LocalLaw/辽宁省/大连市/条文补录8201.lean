import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第二十一条（节选）　管道和瓶装燃气经营者为燃气用户提供供气服务的，应当依法与其签订书面供用气合同，
条件与行为同案核对
-/
def check_5f04f24adbbb_21 : Rule :=
  ⟨"管道和瓶装燃气经营者为燃气用户提供供气服务", .condition, .duty, "依法与其签订书面供用气合同"⟩
theorem rule_5f04f24adbbb_21 (e : Evidence) :
    review check_5f04f24adbbb_21 e = present check_5f04f24adbbb_21.mode ↔ matched check_5f04f24adbbb_21 e :=
  present_iff check_5f04f24adbbb_21 e
example : tests check_5f04f24adbbb_21 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第三十三条（节选）　乘客与客运出租汽车驾驶员因收费、服务等发生争议时，可以当即到客运出租汽车管理机构请求处理，
参照事件与行动次序核对
-/
def check_968474dd1085_33 : Rule :=
  ⟨"乘客与客运出租汽车驾驶员因收费、服务等发生争议", .during, .option, "当即到客运出租汽车管理机构请求处理"⟩
theorem rule_968474dd1085_33 (e : Evidence) :
    review check_968474dd1085_33 e = present check_968474dd1085_33.mode ↔ matched check_968474dd1085_33 e :=
  present_iff check_968474dd1085_33 e
example : tests check_968474dd1085_33 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .pending, .pending,
     .wrongOccasion, .exercised, .wrongOccasion] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第四十八条（节选）　有关国家机关以及法律法规授权的具有管理公共事务职能的组织等在政府采购、招标投标、行政审批、市场准入、资质审核等事项中，涉及重大资金、资源、项目的，应当依法查询公共信用信息，
条件与行为同案核对
-/
def check_d15e3820234d_48 : Rule :=
  ⟨"有关国家机关以及法律法规授权的具有管理公共事务职能的组织等在政府采购、招标投标、行政审批、市场准入、资质审核等事项中，涉及重大资金、资源、项目", .condition, .duty, "依法查询公共信用信息"⟩
theorem rule_d15e3820234d_48 (e : Evidence) :
    review check_d15e3820234d_48 e = present check_d15e3820234d_48.mode ↔ matched check_d15e3820234d_48 e :=
  present_iff check_d15e3820234d_48 e
example : tests check_d15e3820234d_48 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
