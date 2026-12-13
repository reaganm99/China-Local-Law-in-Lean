import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第三十九条（节选）　县级以上地方总工会发现企业有下列侵犯职工民主管理权利情形之一的，可以发出整改意见书，要求企业限期改正；
按条内指引核对完整前件与可选分支
-/
def check_3d9a3046d31d_39 : Rule :=
  ⟨"县级以上地方总工会发现企业有下列侵犯职工民主管理权利情形之一的", "可以发出整改意见书，要求企业限期改正", .option⟩
theorem rule_3d9a3046d31d_39 (e : Evidence) :
    applyRule check_3d9a3046d31d_39 e = result check_3d9a3046d31d_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3d9a3046d31d_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3d9a3046d31d_39.response = .yes :=
  triggered_iff check_3d9a3046d31d_39 e
example : tests check_3d9a3046d31d_39 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省南渡江生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccc10a1385ff4
原文节选
第三十八条（节选）　省人民政府生态环境、水务、林业、农业农村、自然资源和规划、住房和城乡建设主管部门和流域内市、县、自治县人民政府及其有关部门的主要负责人和分管负责人，不依法履行职责，致使本辖区内发生重大事故的，由其上级机关、主管部门或者监察机关予以通报批评，并依法给予处分，情节严重的，由有关机关责令其辞去领导职务或者依法免去其领导职务。
按条内指引核对完整前件与指定办理分支
-/
def check_85a1932dad39_38 : Rule :=
  ⟨"省人民政府生态环境、水务、林业、农业农村、自然资源和规划、住房和城乡建设主管部门和流域内市、县、自治县人民政府及其有关部门的主要负责人和分管负责人，不依法履行职责，致使本辖区内发生重大事故的，由其上级机关、主管部门或者监察机关予以通报批评，并依法给予处分，情节严重的", "由有关机关责令其辞去领导职务或者依法免去其领导职务", .assignment⟩
theorem rule_85a1932dad39_38 (e : Evidence) :
    applyRule check_85a1932dad39_38 e = result check_85a1932dad39_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_85a1932dad39_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_85a1932dad39_38.response = .yes :=
  triggered_iff check_85a1932dad39_38 e
example : tests check_85a1932dad39_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第二十条（节选）　有关国家机关发现规范性文件可能存在本章第二节所列情形之一，移送本级人大常委会进行处理的，或者其他备案审查机关移送应当由人大常委会审查处理的审查要求、审查建议的，由法制工作机构接收处理。
按条内指引核对完整前件与指定办理分支
-/
def check_df5c3177541b_20 : Rule :=
  ⟨"有关国家机关发现规范性文件可能存在本章第二节所列情形之一，移送本级人大常委会进行处理的，或者其他备案审查机关移送应当由人大常委会审查处理的审查要求、审查建议的", "由法制工作机构接收处理", .assignment⟩
theorem rule_df5c3177541b_20 (e : Evidence) :
    applyRule check_df5c3177541b_20 e = result check_df5c3177541b_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_df5c3177541b_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_df5c3177541b_20.response = .yes :=
  triggered_iff check_df5c3177541b_20 e
example : tests check_df5c3177541b_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省城镇园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e7ef3c73b34a4
原文节选
第四十七条（节选）　违反本条例规定，应当给予治安处罚的，由公安机关依法处理；
按条内指引核对完整前件与指定办理分支
-/
def check_aeadc4615c3a_47 : Rule :=
  ⟨"违反本条例规定，应当给予治安处罚的", "由公安机关依法处理", .assignment⟩
theorem rule_aeadc4615c3a_47 (e : Evidence) :
    applyRule check_aeadc4615c3a_47 e = result check_aeadc4615c3a_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aeadc4615c3a_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aeadc4615c3a_47.response = .yes :=
  triggered_iff check_aeadc4615c3a_47 e
example : tests check_aeadc4615c3a_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第二十七条（节选）　监理单位应当根据监理合同做好扬尘污染防治监理工作，对未按照扬尘污染防治措施施工的，应当要求施工单位立即改正，并及时报告建设单位和政府有关主管部门。
按条内指引核对完整前件与应办分支
-/
def check_2d7c3fc23df0_27 : Rule :=
  ⟨"监理单位应当根据监理合同做好扬尘污染防治监理工作，对未按照扬尘污染防治措施施工的", "应当要求施工单位立即改正，并及时报告建设单位和政府有关主管部门", .duty⟩
theorem rule_2d7c3fc23df0_27 (e : Evidence) :
    applyRule check_2d7c3fc23df0_27 e = result check_2d7c3fc23df0_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2d7c3fc23df0_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2d7c3fc23df0_27.response = .yes :=
  triggered_iff check_2d7c3fc23df0_27 e
example : tests check_2d7c3fc23df0_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第十五条（节选）　过半数的村民代表认为村民委员会提交讨论的事项应当由村民会议决定的，村民代表会议应当提请村民会议讨论决定。
按条内指引核对完整前件与应办分支
-/
def check_c0a2890281fb_15 : Rule :=
  ⟨"过半数的村民代表认为村民委员会提交讨论的事项应当由村民会议决定的", "村民代表会议应当提请村民会议讨论决定", .duty⟩
theorem rule_c0a2890281fb_15 (e : Evidence) :
    applyRule check_c0a2890281fb_15 e = result check_c0a2890281fb_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c0a2890281fb_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c0a2890281fb_15.response = .yes :=
  triggered_iff check_c0a2890281fb_15 e
example : tests check_c0a2890281fb_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第二十八条（节选）　本办法规定的行政处罚，已经实施相对集中行政处罚权，由综合行政执法部门实施的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_f3c812443516_28 : Rule :=
  ⟨"本办法规定的行政处罚，已经实施相对集中行政处罚权，由综合行政执法部门实施的", "从其规定", .referral⟩
theorem rule_f3c812443516_28 (e : Evidence) :
    applyRule check_f3c812443516_28 e = result check_f3c812443516_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f3c812443516_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f3c812443516_28.response = .yes :=
  triggered_iff check_f3c812443516_28 e
example : tests check_f3c812443516_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第二十三条（节选）　没有可以递补候选人的，应当补充推选候选人。
按条内指引核对完整前件与应办分支
-/
def check_95be9d924bec_23 : Rule :=
  ⟨"没有可以递补候选人的", "应当补充推选候选人", .duty⟩
theorem rule_95be9d924bec_23 (e : Evidence) :
    applyRule check_95be9d924bec_23 e = result check_95be9d924bec_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_95be9d924bec_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_95be9d924bec_23.response = .yes :=
  triggered_iff check_95be9d924bec_23 e
example : tests check_95be9d924bec_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第三十五条（节选）　有下列行为之一的，依照《中华人民共和国治安管理处罚法》的规定给予处罚；
按条内指引核对完整前件与适用依据分支
-/
def check_9cae984094d0_35 : Rule :=
  ⟨"有下列行为之一的", "依照《中华人民共和国治安管理处罚法》的规定给予处罚", .referral⟩
theorem rule_9cae984094d0_35 (e : Evidence) :
    applyRule check_9cae984094d0_35 e = result check_9cae984094d0_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9cae984094d0_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9cae984094d0_35.response = .yes :=
  triggered_iff check_9cae984094d0_35 e
example : tests check_9cae984094d0_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第四十六条（节选）　对治安积极分子、证人和检举揭发违法犯罪的公民打击报复的，由有关部门给予行政处分或者行政处罚，构成犯罪的，由司法机关依法追究刑事责任。
按条内指引核对完整前件与指定办理分支
-/
def check_87004d71769d_46 : Rule :=
  ⟨"对治安积极分子、证人和检举揭发违法犯罪的公民打击报复的，由有关部门给予行政处分或者行政处罚，构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_87004d71769d_46 (e : Evidence) :
    applyRule check_87004d71769d_46 e = result check_87004d71769d_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87004d71769d_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87004d71769d_46.response = .yes :=
  triggered_iff check_87004d71769d_46 e
example : tests check_87004d71769d_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
