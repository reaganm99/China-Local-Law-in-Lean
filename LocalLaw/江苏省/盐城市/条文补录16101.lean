import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第十四条（节选）　城市道路规划红线与建筑物之间属于建设单位所有或者业主共有的开放式场地，确需施划停车泊位的，由建设单位或者业主大会、业主委员会向所在地的城市管理部门提出。
分句明示条件·完整前件与指定办理分支
-/
def check_03b784ddc9c4_14 : Rule :=
  ⟨"城市道路规划红线与建筑物之间属于建设单位所有或者业主共有的开放式场地，确需施划停车泊位的", "由建设单位或者业主大会、业主委员会向所在地的城市管理部门提出", .assignment⟩
theorem rule_03b784ddc9c4_14 (e : Evidence) :
    applyRule check_03b784ddc9c4_14 e = result check_03b784ddc9c4_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_03b784ddc9c4_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_03b784ddc9c4_14.response = .yes :=
  triggered_iff check_03b784ddc9c4_14 e
example : tests check_03b784ddc9c4_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《盐城市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f06c7550b81
原文节选
第四十五条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的规定由其他执法主体实施的，依照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_03b784ddc9c4_45 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的规定由其他执法主体实施的", "依照其规定执行", .referral⟩
theorem rule_03b784ddc9c4_45 (e : Evidence) :
    applyRule check_03b784ddc9c4_45 e = result check_03b784ddc9c4_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_03b784ddc9c4_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_03b784ddc9c4_45.response = .yes :=
  triggered_iff check_03b784ddc9c4_45 e
example : tests check_03b784ddc9c4_45 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第二条（节选）　有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_0919c8706069_2 : Rule :=
  ⟨"有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的", "适用其规定", .referral⟩
theorem rule_0919c8706069_2 (e : Evidence) :
    applyRule check_0919c8706069_2 e = result check_0919c8706069_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0919c8706069_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0919c8706069_2.response = .yes :=
  triggered_iff check_0919c8706069_2 e
example : tests check_0919c8706069_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第六十三条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的规定由其他执法主体实施的，依照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_f185a5f37f86_63 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的规定由其他执法主体实施的", "依照其规定执行", .referral⟩
theorem rule_f185a5f37f86_63 (e : Evidence) :
    applyRule check_f185a5f37f86_63 e = result check_f185a5f37f86_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f185a5f37f86_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f185a5f37f86_63.response = .yes :=
  triggered_iff check_f185a5f37f86_63 e
example : tests check_f185a5f37f86_63 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《盐城市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d934f50cf5
原文节选
第二十七条（节选）　因畜禽养殖业发展规划、国土空间规划调整，或者因畜禽养殖污染严重区域综合治理，搬迁或者关闭畜禽养殖场（小区），造成经济损失的，由市或者县（市、区）人民政府依法予以补偿。
分句明示条件·完整前件与指定办理分支
-/
def check_7429da386683_27 : Rule :=
  ⟨"因畜禽养殖业发展规划、国土空间规划调整，或者因畜禽养殖污染严重区域综合治理，搬迁或者关闭畜禽养殖场（小区），造成经济损失的", "由市或者县（市、区）人民政府依法予以补偿", .assignment⟩
theorem rule_7429da386683_27 (e : Evidence) :
    applyRule check_7429da386683_27 e = result check_7429da386683_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7429da386683_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7429da386683_27.response = .yes :=
  triggered_iff check_7429da386683_27 e
example : tests check_7429da386683_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
