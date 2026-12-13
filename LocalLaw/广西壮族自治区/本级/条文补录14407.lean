import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第十七条（节选）　境外居民从本自治区边境口岸或者边境通道入境后，从边境地区前往非边境地区的，应当持有有效证件。
完整前件与应办分支
-/
def check_a3235f4120e7_17 : Rule :=
  ⟨"境外居民从本自治区边境口岸或者边境通道入境后，从边境地区前往非边境地区的", "应当持有有效证件", .duty⟩
theorem rule_a3235f4120e7_17 (e : Evidence) :
    applyRule check_a3235f4120e7_17 e = result check_a3235f4120e7_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3235f4120e7_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3235f4120e7_17.response = .yes :=
  triggered_iff check_a3235f4120e7_17 e
example : tests check_a3235f4120e7_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广西壮族自治区边防治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c803cabf073f8
原文节选
第二十三条（节选）　未编刷船名船号或者船名船号模糊不清的，禁止出海。
完整前件与禁止分支
-/
def check_a3235f4120e7_23 : Rule :=
  ⟨"未编刷船名船号或者船名船号模糊不清的", "禁止出海", .ban⟩
theorem rule_a3235f4120e7_23 (e : Evidence) :
    applyRule check_a3235f4120e7_23 e = result check_a3235f4120e7_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3235f4120e7_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3235f4120e7_23.response = .yes :=
  triggered_iff check_a3235f4120e7_23 e
example : tests check_a3235f4120e7_23 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第十条（节选）　台湾同胞从事种植业、养殖业、农产品及农副产品加工业、自产农产品零售业（不包括特许经营）、农产品和农业技术引进、农业科技交流和推广等生产经营活动，依法申请设立个体工商户的，由当地工商行政管理部门直接予以登记，不需办理外资审批手续。
完整前件与指定办理分支
-/
def check_f121466f2ac8_10 : Rule :=
  ⟨"台湾同胞从事种植业、养殖业、农产品及农副产品加工业、自产农产品零售业（不包括特许经营）、农产品和农业技术引进、农业科技交流和推广等生产经营活动，依法申请设立个体工商户的", "由当地工商行政管理部门直接予以登记，不需办理外资审批手续", .assignment⟩
theorem rule_f121466f2ac8_10 (e : Evidence) :
    applyRule check_f121466f2ac8_10 e = result check_f121466f2ac8_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f121466f2ac8_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f121466f2ac8_10.response = .yes :=
  triggered_iff check_f121466f2ac8_10 e
example : tests check_f121466f2ac8_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
