import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第三十四条（节选）　服务业的经营者将违反本条例规定的产品用于经营性服务的，建设单位或者施工单位采购使用违反本条例规定的产品，责令停止使用，拒不提供或者不如实提供其生产者、销售者的，按照本条例对销售者的处罚规定处罚。
按条内指引核对完整前件与适用依据分支
-/
def check_6c9af649edd1_34 : Rule :=
  ⟨"服务业的经营者将违反本条例规定的产品用于经营性服务的，建设单位或者施工单位采购使用违反本条例规定的产品，责令停止使用，拒不提供或者不如实提供其生产者、销售者的", "按照本条例对销售者的处罚规定处罚", .referral⟩
theorem rule_6c9af649edd1_34 (e : Evidence) :
    applyRule check_6c9af649edd1_34 e = result check_6c9af649edd1_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6c9af649edd1_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6c9af649edd1_34.response = .yes :=
  triggered_iff check_6c9af649edd1_34 e
example : tests check_6c9af649edd1_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第四十七条（节选）　违反本条例第二十三条第一款规定的，由市或者区（市）县卫生健康主管部门给予警告或者责令停止从事急救医疗工作六个月以上一年以下。
按条内指引核对完整前件与指定办理分支
-/
def check_584a32c36a02_47 : Rule :=
  ⟨"违反本条例第二十三条第一款规定的", "由市或者区（市）县卫生健康主管部门给予警告或者责令停止从事急救医疗工作六个月以上一年以下", .assignment⟩
theorem rule_584a32c36a02_47 (e : Evidence) :
    applyRule check_584a32c36a02_47 e = result check_584a32c36a02_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_584a32c36a02_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_584a32c36a02_47.response = .yes :=
  triggered_iff check_584a32c36a02_47 e
example : tests check_584a32c36a02_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
