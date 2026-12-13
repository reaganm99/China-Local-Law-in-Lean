import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第二十八条（节选）　违反本条例第十七条规定的，由自然资源、住房和城乡建设、文化、文物行政主管部门依照有关法律、法规的规定追究法律责任。
同版引条前件
-/
def check_726544264685_28 : Rule :=
  ⟨⟨"726544264685", 17, 0, 0⟩, "由自然资源、住房和城乡建设、文化、文物行政主管部门依照有关法律、法规的规定追究法律责任"⟩
theorem rule_726544264685_28 (e : Evidence) :
    review check_726544264685_28 e = .triggerMatched ↔
      e.basis = check_726544264685_28.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_726544264685_28.remainder = .yes :=
  trigger_iff check_726544264685_28 e
example : tests check_726544264685_28 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第三十八条（节选）　违反本条例第十五条规定的，拒不退出旧宅基地的，村民委员会报经原批准用地机关批准，可以收回土地使用权。
同版引条前件
-/
def check_b75d8a82e50c_38 : Rule :=
  ⟨⟨"b75d8a82e50c", 15, 0, 0⟩, "拒不退出旧宅基地的，村民委员会报经原批准用地机关批准，可以收回土地使用权"⟩
theorem rule_b75d8a82e50c_38 (e : Evidence) :
    review check_b75d8a82e50c_38 e = .triggerMatched ↔
      e.basis = check_b75d8a82e50c_38.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b75d8a82e50c_38.remainder = .yes :=
  trigger_iff check_b75d8a82e50c_38 e
example : tests check_b75d8a82e50c_38 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第三十三条（节选）　违反本条例第二十三条第二款规定的，拒绝拆除影响防洪安全的建筑物及设施的单位和个人，由水行政主管部门责令限期拆除。
同版引款前件
-/
def check_f6f1d07f3e52_33 : Rule :=
  ⟨⟨"f6f1d07f3e52", 23, 2, 0⟩, "拒绝拆除影响防洪安全的建筑物及设施的单位和个人，由水行政主管部门责令限期拆除"⟩
theorem rule_f6f1d07f3e52_33 (e : Evidence) :
    review check_f6f1d07f3e52_33 e = .triggerMatched ↔
      e.basis = check_f6f1d07f3e52_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f6f1d07f3e52_33.remainder = .yes :=
  trigger_iff check_f6f1d07f3e52_33 e
example : tests check_f6f1d07f3e52_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
