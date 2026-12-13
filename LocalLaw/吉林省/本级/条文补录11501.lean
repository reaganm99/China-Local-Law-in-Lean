import LocalLaw.StatedExceptions

/- 先核对同一事项的一般前提，再查明文列出的例外。外部核实完整主体、时间、行为和援引依据。
例外成立时仅排除此处一般分支，其他规范的适用另核。例外未知时保留待核。
行为记录的分类只针对本句，不能据此判定其他路径、法律责任或整条履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedExceptions
open LocalLaw.Conditional (Fact)

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第二十四条（节选）　企业方应当提供由其保管或者掌握的上年度生产经营收入、工资总额、经营费用、财物状况和设备更新计划、社会保险费缴纳情况、职业培训经费使用情况等相关信息资料，涉及国家秘密的除外。
义务分支的明文例外
-/
def check_044effc70ce4_24 : Rule :=
  ⟨"企业方应当提供由其保管或者掌握的上年度生产经营收入、工资总额、经营费用、财物状况和设备更新计划、社会保险费缴纳情况、职业培训经费使用情况等相关信息资料，涉及国家秘密的除外。", "企业方应当提供由其保管或者掌握的上年度生产经营收入、工资总额、经营费用、财物状况和设备更新计划、社会保险费缴纳情况、职业培训经费使用情况等相关信息资料", "涉及国家秘密的", .duty⟩
theorem rule_044effc70ce4_24 (e : Evidence) :
    (review check_044effc70ce4_24 e = .setAside ↔ e.generalCase check_044effc70ce4_24.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_044effc70ce4_24.exception = .yes) ∧
    (e.generalCase check_044effc70ce4_24.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_044effc70ce4_24.exception = .no → review check_044effc70ce4_24 e = active check_044effc70ce4_24 e) :=
  ⟨exception_iff check_044effc70ce4_24 e, ordinary check_044effc70ce4_24 e⟩
example : tests check_044effc70ce4_24 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第三十四条（节选）　除法律、法规另有规定或者涉及国家秘密等情形外，政务服务事项应当按照国家有关规定，纳入一体化政务服务平台办理。
义务分支的明文例外
-/
def check_f3f86511181f_34 : Rule :=
  ⟨"除法律、法规另有规定或者涉及国家秘密等情形外，政务服务事项应当按照国家有关规定，纳入一体化政务服务平台办理。", "政务服务事项应当按照国家有关规定，纳入一体化政务服务平台办理", "法律、法规另有规定或者涉及国家秘密等情形", .duty⟩
theorem rule_f3f86511181f_34 (e : Evidence) :
    (review check_f3f86511181f_34 e = .setAside ↔ e.generalCase check_f3f86511181f_34.passage = .yes ∧
      e.sameCase = .yes ∧ e.exceptionApplies check_f3f86511181f_34.exception = .yes) ∧
    (e.generalCase check_f3f86511181f_34.passage = .yes → e.sameCase = .yes →
     e.exceptionApplies check_f3f86511181f_34.exception = .no → review check_f3f86511181f_34 e = active check_f3f86511181f_34 e) :=
  ⟨exception_iff check_f3f86511181f_34 e, ordinary check_f3f86511181f_34 e⟩
example : tests check_f3f86511181f_34 =
    [.outside, .pending, .unrelated, .pending, .setAside, .setAside, .setAside,
     .pending, .pending, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
