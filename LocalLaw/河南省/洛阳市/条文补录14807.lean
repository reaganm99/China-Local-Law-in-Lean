import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《洛阳市企业职工民主权利保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e39f7922a9
原文节选
第二十一条（节选）　对阻挠、限制职工依法行使民主权利的，工会应当予以制止。
完整前件与应办分支
-/
def check_7cbb41a6faf5_21 : Rule :=
  ⟨"对阻挠、限制职工依法行使民主权利的", "工会应当予以制止", .duty⟩
theorem rule_7cbb41a6faf5_21 (e : Evidence) :
    applyRule check_7cbb41a6faf5_21 e = result check_7cbb41a6faf5_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cbb41a6faf5_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cbb41a6faf5_21.response = .yes :=
  triggered_iff check_7cbb41a6faf5_21 e
example : tests check_7cbb41a6faf5_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市保护和奖励维护社会治安见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d245cf11af
原文节选
第三条（节选）　在本市行政区域内见义勇为的，适用本条例。
完整前件与适用依据分支
-/
def check_2cb6c1df2582_3 : Rule :=
  ⟨"在本市行政区域内见义勇为的", "适用本条例", .referral⟩
theorem rule_2cb6c1df2582_3 (e : Evidence) :
    applyRule check_2cb6c1df2582_3 e = result check_2cb6c1df2582_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2cb6c1df2582_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2cb6c1df2582_3.response = .yes :=
  triggered_iff check_2cb6c1df2582_3 e
example : tests check_2cb6c1df2582_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第三条（节选）　在历史文化名城保护范围内涉及文物、古树名木、非物质文化遗产等保护的，执行有关法律、法规的规定。
完整前件与适用依据分支
-/
def check_1729a8f7a203_3 : Rule :=
  ⟨"在历史文化名城保护范围内涉及文物、古树名木、非物质文化遗产等保护的", "执行有关法律、法规的规定", .referral⟩
theorem rule_1729a8f7a203_3 (e : Evidence) :
    applyRule check_1729a8f7a203_3 e = result check_1729a8f7a203_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1729a8f7a203_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1729a8f7a203_3.response = .yes :=
  triggered_iff check_1729a8f7a203_3 e
example : tests check_1729a8f7a203_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第四十条（节选）　在历史文化街区内开展经营活动的，应当符合历史文化街区保护规划确定的业态布局要求。
完整前件与应办分支
-/
def check_1729a8f7a203_40 : Rule :=
  ⟨"在历史文化街区内开展经营活动的", "应当符合历史文化街区保护规划确定的业态布局要求", .duty⟩
theorem rule_1729a8f7a203_40 (e : Evidence) :
    applyRule check_1729a8f7a203_40 e = result check_1729a8f7a203_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1729a8f7a203_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1729a8f7a203_40.response = .yes :=
  triggered_iff check_1729a8f7a203_40 e
example : tests check_1729a8f7a203_40 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd7dde1c47
原文节选
第二十九条（节选）　对未取得采矿许可证擅自采矿或超越批准的矿区范围采矿的行为以及其它违反矿产资源法律、法规的行潍，当事人不如实或拒绝提供销售收入凭证的，由地质矿产行政主管部门依据有关法定机构或中介组织作出的评估、鉴定结论进行事实认定。
完整前件与指定办理分支
-/
def check_5a6081d19124_29 : Rule :=
  ⟨"对未取得采矿许可证擅自采矿或超越批准的矿区范围采矿的行为以及其它违反矿产资源法律、法规的行潍，当事人不如实或拒绝提供销售收入凭证的", "由地质矿产行政主管部门依据有关法定机构或中介组织作出的评估、鉴定结论进行事实认定", .assignment⟩
theorem rule_5a6081d19124_29 (e : Evidence) :
    applyRule check_5a6081d19124_29 e = result check_5a6081d19124_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5a6081d19124_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5a6081d19124_29.response = .yes :=
  triggered_iff check_5a6081d19124_29 e
example : tests check_5a6081d19124_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《洛阳市社会团体登记管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846bc6805d7
原文节选
第二十三条（节选）　社会团体被责令限期停止活动的，由登记管理机关封存《社会团体法人登记证书》、印章和财务凭证。
完整前件与指定办理分支
-/
def check_9c37f08165b3_23 : Rule :=
  ⟨"社会团体被责令限期停止活动的", "由登记管理机关封存《社会团体法人登记证书》、印章和财务凭证", .assignment⟩
theorem rule_9c37f08165b3_23 (e : Evidence) :
    applyRule check_9c37f08165b3_23 e = result check_9c37f08165b3_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9c37f08165b3_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9c37f08165b3_23.response = .yes :=
  triggered_iff check_9c37f08165b3_23 e
example : tests check_9c37f08165b3_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
