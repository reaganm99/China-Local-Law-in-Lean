import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《沈阳市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab8a83b90
原文节选
第十八条（节选）　再生资源回收经营者发现前款规定的禁止回收的物品时，应当立即向公安机关报告。
按条内指引核对完整前件与应办分支
-/
def check_66861cdfde92_18 : Rule :=
  ⟨"再生资源回收经营者发现前款规定的禁止回收的物品时", "应当立即向公安机关报告", .duty⟩
theorem rule_66861cdfde92_18 (e : Evidence) :
    applyRule check_66861cdfde92_18 e = result check_66861cdfde92_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_66861cdfde92_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_66861cdfde92_18.response = .yes :=
  triggered_iff check_66861cdfde92_18 e
example : tests check_66861cdfde92_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第十七条（节选）　城市道路规划红线外与建筑物外缘之间的业主共有的开放式场地，需要施划停车位的，由业主大会或者业主大会授权的业主委员会向有关主管部门提出申请，符合要求的，由有关主管部门统一施划。
按条内指引核对完整前件与指定办理分支
-/
def check_2429ea763ce3_17 : Rule :=
  ⟨"城市道路规划红线外与建筑物外缘之间的业主共有的开放式场地，需要施划停车位的，由业主大会或者业主大会授权的业主委员会向有关主管部门提出申请，符合要求的", "由有关主管部门统一施划", .assignment⟩
theorem rule_2429ea763ce3_17 (e : Evidence) :
    applyRule check_2429ea763ce3_17 e = result check_2429ea763ce3_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2429ea763ce3_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2429ea763ce3_17.response = .yes :=
  triggered_iff check_2429ea763ce3_17 e
example : tests check_2429ea763ce3_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1f98bd9663c7
原文节选
第四十六条（节选）　违反本条例第十六条规定，志愿服务组织泄露志愿者有关信息、侵害志愿服务对象个人隐私的，由市或者区、县（市）民政部门予以警告，责令限期改正；
按条内指引核对完整前件与指定办理分支
-/
def check_f4a13763b3db_46 : Rule :=
  ⟨"违反本条例第十六条规定，志愿服务组织泄露志愿者有关信息、侵害志愿服务对象个人隐私的", "由市或者区、县（市）民政部门予以警告，责令限期改正", .assignment⟩
theorem rule_f4a13763b3db_46 (e : Evidence) :
    applyRule check_f4a13763b3db_46 e = result check_f4a13763b3db_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f4a13763b3db_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f4a13763b3db_46.response = .yes :=
  triggered_iff check_f4a13763b3db_46 e
example : tests check_f4a13763b3db_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第二十三条（节选）　当事人对行政处罚决定不服的，可按《行政复议法》《行政诉讼法》的规定申请复议，提起诉讼，逾期不申请复议、不起诉又不履行处罚决定的，由作出行政处罚决定的机关申请人民法院强制执行。
按条内指引核对完整前件与指定办理分支
-/
def check_9eb3f11d76c3_23 : Rule :=
  ⟨"当事人对行政处罚决定不服的，可按《行政复议法》《行政诉讼法》的规定申请复议，提起诉讼，逾期不申请复议、不起诉又不履行处罚决定的", "由作出行政处罚决定的机关申请人民法院强制执行", .assignment⟩
theorem rule_9eb3f11d76c3_23 (e : Evidence) :
    applyRule check_9eb3f11d76c3_23 e = result check_9eb3f11d76c3_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9eb3f11d76c3_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9eb3f11d76c3_23.response = .yes :=
  triggered_iff check_9eb3f11d76c3_23 e
example : tests check_9eb3f11d76c3_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
