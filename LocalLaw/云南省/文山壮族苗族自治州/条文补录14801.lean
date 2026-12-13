import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第三十九条（节选）　依托职业院校和养老服务机构加强养老护理人员专业培训，通过参加技能培训评价取得养老服务类职业资格或者技能等级证书的，按规定给予一定补贴。
完整前件与适用依据分支
-/
def check_c051385cd0d4_39 : Rule :=
  ⟨"依托职业院校和养老服务机构加强养老护理人员专业培训，通过参加技能培训评价取得养老服务类职业资格或者技能等级证书的", "按规定给予一定补贴", .referral⟩
theorem rule_c051385cd0d4_39 (e : Evidence) :
    applyRule check_c051385cd0d4_39 e = result check_c051385cd0d4_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c051385cd0d4_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c051385cd0d4_39.response = .yes :=
  triggered_iff check_c051385cd0d4_39 e
example : tests check_c051385cd0d4_39 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
