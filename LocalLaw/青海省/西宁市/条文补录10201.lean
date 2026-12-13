import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第四十四条（节选）　违反本条例第二十六条规定，生产单位超过单位产品能耗限额标准用能，情节严重，逾期不治理或者没有达到治理要求的，可以由节能主管部门提出意见，报请本级人民政府依法责令停业整顿或者关闭。
同版引条前件
-/
def check_1445905ad4fa_44 : Rule :=
  ⟨⟨"1445905ad4fa", 26, 0, 0⟩, "生产单位超过单位产品能耗限额标准用能，情节严重，逾期不治理或者没有达到治理要求的，可以由节能主管部门提出意见，报请本级人民政府依法责令停业整顿或者关闭"⟩
theorem rule_1445905ad4fa_44 (e : Evidence) :
    review check_1445905ad4fa_44 e = .triggerMatched ↔
      e.basis = check_1445905ad4fa_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1445905ad4fa_44.remainder = .yes :=
  trigger_iff check_1445905ad4fa_44 e
example : tests check_1445905ad4fa_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
