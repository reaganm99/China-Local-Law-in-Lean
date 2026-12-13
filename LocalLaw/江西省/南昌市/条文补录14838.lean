import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第七十二条（节选）　需要报经批准、备案的，应当依法办理。
条件与行为同案核对
-/
def check_f9422a839238_72 : Rule :=
  ⟨"需要报经批准、备案", .condition, .duty, "依法办理"⟩
theorem rule_f9422a839238_72 (e : Evidence) :
    review check_f9422a839238_72 e = present check_f9422a839238_72.mode ↔ matched check_f9422a839238_72 e :=
  present_iff check_f9422a839238_72 e
example : tests check_f9422a839238_72 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南昌市城市绿化管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d07612b66
原文节选
第三十一条（节选）　新建、扩建、改建的，应当报经市城乡规划主管部门会同市城市绿化主管部门审批，
条件与行为同案核对
-/
def check_a6ecceefda9d_31 : Rule :=
  ⟨"新建、扩建、改建", .condition, .duty, "报经市城乡规划主管部门会同市城市绿化主管部门审批"⟩
theorem rule_a6ecceefda9d_31 (e : Evidence) :
    review check_a6ecceefda9d_31 e = present check_a6ecceefda9d_31.mode ↔ matched check_a6ecceefda9d_31 e :=
  present_iff check_a6ecceefda9d_31 e
example : tests check_a6ecceefda9d_31 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第十条（节选）　生产经营单位实行承包经营或者出租生产经营场所的，应当明确安全生产责任，
条件与行为同案核对
-/
def check_4731334622b0_10 : Rule :=
  ⟨"生产经营单位实行承包经营或者出租生产经营场所", .condition, .duty, "明确安全生产责任"⟩
theorem rule_4731334622b0_10 (e : Evidence) :
    review check_4731334622b0_10 e = present check_4731334622b0_10.mode ↔ matched check_4731334622b0_10 e :=
  present_iff check_4731334622b0_10 e
example : tests check_4731334622b0_10 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第三十一条（节选）　丧主或者有关单位在骨灰堂存放骨灰的，应当按照规定向管理单位办理手续；
条件与行为同案核对
-/
def check_0929beb286f5_31 : Rule :=
  ⟨"丧主或者有关单位在骨灰堂存放骨灰", .condition, .duty, "按照规定向管理单位办理手续"⟩
theorem rule_0929beb286f5_31 (e : Evidence) :
    review check_0929beb286f5_31 e = present check_0929beb286f5_31.mode ↔ matched check_0929beb286f5_31 e :=
  present_iff check_0929beb286f5_31 e
example : tests check_0929beb286f5_31 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南昌市水资源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818db53599f
原文节选
第三十条（节选）　确需建设的，应当配套建设污水、垃圾等污染物、废弃物收集处理设施，
条件与行为同案核对
-/
def check_05eb593f5e0d_30 : Rule :=
  ⟨"确需建设", .condition, .duty, "配套建设污水、垃圾等污染物、废弃物收集处理设施"⟩
theorem rule_05eb593f5e0d_30 (e : Evidence) :
    review check_05eb593f5e0d_30 e = present check_05eb593f5e0d_30.mode ↔ matched check_05eb593f5e0d_30 e :=
  present_iff check_05eb593f5e0d_30 e
example : tests check_05eb593f5e0d_30 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第十六条（节选）　事迹特别突出的，应当及时奖励。
条件与行为同案核对
-/
def check_9d688e19a9fb_16 : Rule :=
  ⟨"事迹特别突出", .condition, .duty, "及时奖励"⟩
theorem rule_9d688e19a9fb_16 (e : Evidence) :
    review check_9d688e19a9fb_16 e = present check_9d688e19a9fb_16.mode ↔ matched check_9d688e19a9fb_16 e :=
  present_iff check_9d688e19a9fb_16 e
example : tests check_9d688e19a9fb_16 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
