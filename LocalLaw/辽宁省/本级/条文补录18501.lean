import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《辽宁省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d3a4494f7e
原文节选
第四十一条（节选）　国家工作人员有前款所列行为的，还应当由监察机关给予政务处分或者由所在机关、单位给予处分。
按条内指引核对完整前件与应办分支
-/
def check_d2e74a1f21c2_41 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当由监察机关给予政务处分或者由所在机关、单位给予处分", .duty⟩
theorem rule_d2e74a1f21c2_41 (e : Evidence) :
    applyRule check_d2e74a1f21c2_41 e = result check_d2e74a1f21c2_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d2e74a1f21c2_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d2e74a1f21c2_41.response = .yes :=
  triggered_iff check_d2e74a1f21c2_41 e
example : tests check_d2e74a1f21c2_41 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第五十七条（节选）　违反本条例规定，有下列情形之一的，由生态环境主管部门责令限期改正，并按照下列规定予以罚款；
按条内指引核对完整前件与指定办理分支
-/
def check_c35d5f74b45e_57 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的", "由生态环境主管部门责令限期改正，并按照下列规定予以罚款", .assignment⟩
theorem rule_c35d5f74b45e_57 (e : Evidence) :
    applyRule check_c35d5f74b45e_57 e = result check_c35d5f74b45e_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c35d5f74b45e_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c35d5f74b45e_57.response = .yes :=
  triggered_iff check_c35d5f74b45e_57 e
example : tests check_c35d5f74b45e_57 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第三十六条（节选）　经村民会议表决，罢免要求未获过半数通过的，自表决之日起六个月内，村民以相同理由再次提出罢免要求的，由村民代表会议决定是否召开村民会议投票表决。
按条内指引核对完整前件与指定办理分支
-/
def check_444f7ceef8f3_36 : Rule :=
  ⟨"经村民会议表决，罢免要求未获过半数通过的，自表决之日起六个月内，村民以相同理由再次提出罢免要求的", "由村民代表会议决定是否召开村民会议投票表决", .assignment⟩
theorem rule_444f7ceef8f3_36 (e : Evidence) :
    applyRule check_444f7ceef8f3_36 e = result check_444f7ceef8f3_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_444f7ceef8f3_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_444f7ceef8f3_36.response = .yes :=
  triggered_iff check_444f7ceef8f3_36 e
example : tests check_444f7ceef8f3_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省水产苗种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853c711135b
原文节选
第十一条（节选）　从省外引进新的水产品种，人工杂交培育新个体，必须经一个养殖周期以上试养，经省水产原良种审定委员会审定适宜在我省养殖的，由省渔业行政主管部门公告后方可推广、经营。
按条内指引核对完整前件与指定办理分支
-/
def check_24cfc3f36006_11 : Rule :=
  ⟨"从省外引进新的水产品种，人工杂交培育新个体，必须经一个养殖周期以上试养，经省水产原良种审定委员会审定适宜在我省养殖的", "由省渔业行政主管部门公告后方可推广、经营", .assignment⟩
theorem rule_24cfc3f36006_11 (e : Evidence) :
    applyRule check_24cfc3f36006_11 e = result check_24cfc3f36006_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_24cfc3f36006_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_24cfc3f36006_11.response = .yes :=
  triggered_iff check_24cfc3f36006_11 e
example : tests check_24cfc3f36006_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f6f1c02f1f8b
原文节选
第四十一条（节选）　违反本条例规定，有下列行为之一的，由县以上水行政主管部门责令停止违法行为，限期补办手续；
按条内指引核对完整前件与指定办理分支
-/
def check_f7223c0aa50d_41 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的", "由县以上水行政主管部门责令停止违法行为，限期补办手续", .assignment⟩
theorem rule_f7223c0aa50d_41 (e : Evidence) :
    applyRule check_f7223c0aa50d_41 e = result check_f7223c0aa50d_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f7223c0aa50d_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f7223c0aa50d_41.response = .yes :=
  triggered_iff check_f7223c0aa50d_41 e
example : tests check_f7223c0aa50d_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第四十一条（节选）　违反本条例规定，旅馆等经营性住宿场所未在显著位置设立禁毒警示标志，或者未建立日常巡查制度的，由公安机关责令改正，予以警告。
按条内指引核对完整前件与指定办理分支
-/
def check_cb6b65fc9be5_41 : Rule :=
  ⟨"违反本条例规定，旅馆等经营性住宿场所未在显著位置设立禁毒警示标志，或者未建立日常巡查制度的", "由公安机关责令改正，予以警告", .assignment⟩
theorem rule_cb6b65fc9be5_41 (e : Evidence) :
    applyRule check_cb6b65fc9be5_41 e = result check_cb6b65fc9be5_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cb6b65fc9be5_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cb6b65fc9be5_41.response = .yes :=
  triggered_iff check_cb6b65fc9be5_41 e
example : tests check_cb6b65fc9be5_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
原文节选
第十八条（节选）　建设单位竣工验收中应当含有绿色建筑专项验收，未进行绿色建筑专项验收或者绿色建筑专项验收不合格的，不得出具竣工验收合格报告。
按条内指引核对完整前件与禁止分支
-/
def check_bed2fa4b6c06_18 : Rule :=
  ⟨"建设单位竣工验收中应当含有绿色建筑专项验收，未进行绿色建筑专项验收或者绿色建筑专项验收不合格的", "不得出具竣工验收合格报告", .ban⟩
theorem rule_bed2fa4b6c06_18 (e : Evidence) :
    applyRule check_bed2fa4b6c06_18 e = result check_bed2fa4b6c06_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bed2fa4b6c06_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bed2fa4b6c06_18.response = .yes :=
  triggered_iff check_bed2fa4b6c06_18 e
example : tests check_bed2fa4b6c06_18 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
