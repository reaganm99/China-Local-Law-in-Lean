import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第二十九条（节选）　因支付拖欠劳动报酬、工伤医疗费、经济补偿或者赔偿金事项达成调解协议，用人单位在协议约定期限内不履行的，劳动者可以持调解协议书依法向人民法院申请支付令。
分句明示条件·完整前件与可选分支
-/
def check_e4657d5ccd5d_29 : Rule :=
  ⟨"因支付拖欠劳动报酬、工伤医疗费、经济补偿或者赔偿金事项达成调解协议，用人单位在协议约定期限内不履行的", "劳动者可以持调解协议书依法向人民法院申请支付令", .option⟩
theorem rule_e4657d5ccd5d_29 (e : Evidence) :
    applyRule check_e4657d5ccd5d_29 e = result check_e4657d5ccd5d_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e4657d5ccd5d_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e4657d5ccd5d_29.response = .yes :=
  triggered_iff check_e4657d5ccd5d_29 e
example : tests check_e4657d5ccd5d_29 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128232a126534
原文节选
第三十二条（节选）　违反本条例规定，企业未成立调解组织，劳动争议或者群体性事件频发，影响劳动关系和谐，造成重大社会影响的，由市或者区、县（市）人力资源和社会保障行政部门予以通报；
分句明示条件·完整前件与指定办理分支
-/
def check_e4657d5ccd5d_32 : Rule :=
  ⟨"违反本条例规定，企业未成立调解组织，劳动争议或者群体性事件频发，影响劳动关系和谐，造成重大社会影响的", "由市或者区、县（市）人力资源和社会保障行政部门予以通报", .assignment⟩
theorem rule_e4657d5ccd5d_32 (e : Evidence) :
    applyRule check_e4657d5ccd5d_32 e = result check_e4657d5ccd5d_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e4657d5ccd5d_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e4657d5ccd5d_32.response = .yes :=
  triggered_iff check_e4657d5ccd5d_32 e
example : tests check_e4657d5ccd5d_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第五十条（节选）　违反本条例第三十三条规定，影响地铁环境卫生、运营秩序和运营安全的，地铁运营单位工作人员有权进行劝阻和制止；
分句明示条件·完整前件与行权分支
-/
def check_7cf88e5d32b3_50 : Rule :=
  ⟨"违反本条例第三十三条规定，影响地铁环境卫生、运营秩序和运营安全的", "地铁运营单位工作人员有权进行劝阻和制止", .right⟩
theorem rule_7cf88e5d32b3_50 (e : Evidence) :
    applyRule check_7cf88e5d32b3_50 e = result check_7cf88e5d32b3_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7cf88e5d32b3_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7cf88e5d32b3_50.response = .yes :=
  triggered_iff check_7cf88e5d32b3_50 e
example : tests check_7cf88e5d32b3_50 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c58442608cf
原文节选
第四十四条（节选）　违反本条例第三十五条关于机动车停放、临时停车规定的，公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离。
分句明示条件·完整前件与可选分支
-/
def check_2429ea763ce3_44 : Rule :=
  ⟨"违反本条例第三十五条关于机动车停放、临时停车规定的", "公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离", .option⟩
theorem rule_2429ea763ce3_44 (e : Evidence) :
    applyRule check_2429ea763ce3_44 e = result check_2429ea763ce3_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2429ea763ce3_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2429ea763ce3_44.response = .yes :=
  triggered_iff check_2429ea763ce3_44 e
example : tests check_2429ea763ce3_44 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《沈阳市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286473452363
原文节选
第十七条（节选）　科技人员个人在完成本职工作和不侵犯本单位经济、技术权益的前提下，从事业余技术贸易活动，依法纳税后，收入全部归己，其中使用单位资料、设备、材料的，由所在单位核收相应费用。
分句明示条件·完整前件与指定办理分支
-/
def check_9eb3f11d76c3_17 : Rule :=
  ⟨"科技人员个人在完成本职工作和不侵犯本单位经济、技术权益的前提下，从事业余技术贸易活动，依法纳税后，收入全部归己，其中使用单位资料、设备、材料的", "由所在单位核收相应费用", .assignment⟩
theorem rule_9eb3f11d76c3_17 (e : Evidence) :
    applyRule check_9eb3f11d76c3_17 e = result check_9eb3f11d76c3_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9eb3f11d76c3_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9eb3f11d76c3_17.response = .yes :=
  triggered_iff check_9eb3f11d76c3_17 e
example : tests check_9eb3f11d76c3_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
