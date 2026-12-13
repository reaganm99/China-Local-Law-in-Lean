import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第十六条（节选）　建设项目所需重点污染物排放总量，通过采取有效减排措施、企业内部调剂等方式仍不能满足该项目需要的，不足部分可以通过排污权交易取得。
完整前件与可选分支
-/
def check_cb6296618fdc_16 : Rule :=
  ⟨"建设项目所需重点污染物排放总量，通过采取有效减排措施、企业内部调剂等方式仍不能满足该项目需要的", "不足部分可以通过排污权交易取得", .option⟩
theorem rule_cb6296618fdc_16 (e : Evidence) :
    applyRule check_cb6296618fdc_16 e = result check_cb6296618fdc_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cb6296618fdc_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cb6296618fdc_16.response = .yes :=
  triggered_iff check_cb6296618fdc_16 e
example : tests check_cb6296618fdc_16 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第四十三条（节选）　建设单位对新建住宅统一装饰装修的，适用公共建筑装饰装修的规定。
完整前件与适用依据分支
-/
def check_f4013dba9c85_43 : Rule :=
  ⟨"建设单位对新建住宅统一装饰装修的", "适用公共建筑装饰装修的规定", .referral⟩
theorem rule_f4013dba9c85_43 (e : Evidence) :
    applyRule check_f4013dba9c85_43 e = result check_f4013dba9c85_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f4013dba9c85_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f4013dba9c85_43.response = .yes :=
  triggered_iff check_f4013dba9c85_43 e
example : tests check_f4013dba9c85_43 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第十八条（节选）　对经复核不符合高新技术企业条件的，由批准部门收回高新技术企业证书。
完整前件与指定办理分支
-/
def check_55d766e71e23_18 : Rule :=
  ⟨"对经复核不符合高新技术企业条件的", "由批准部门收回高新技术企业证书", .assignment⟩
theorem rule_55d766e71e23_18 (e : Evidence) :
    applyRule check_55d766e71e23_18 e = result check_55d766e71e23_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_55d766e71e23_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_55d766e71e23_18.response = .yes :=
  triggered_iff check_55d766e71e23_18 e
example : tests check_55d766e71e23_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
