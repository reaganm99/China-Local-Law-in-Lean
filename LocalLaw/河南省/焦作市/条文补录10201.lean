import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第三十七条（节选）　违反本条例第三十一条规定，开发建设单位未在规定期限内，按照协议约定将校舍、场地和相关建设资料无偿移交给教育主管部门的，由政府及有关部门依法追究其责任。
同版引条前件
-/
def check_ac034c418a84_37 : Rule :=
  ⟨⟨"ac034c418a84", 31, 0, 0⟩, "开发建设单位未在规定期限内，按照协议约定将校舍、场地和相关建设资料无偿移交给教育主管部门的，由政府及有关部门依法追究其责任"⟩
theorem rule_ac034c418a84_37 (e : Evidence) :
    review check_ac034c418a84_37 e = .triggerMatched ↔
      e.basis = check_ac034c418a84_37.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ac034c418a84_37.remainder = .yes :=
  trigger_iff check_ac034c418a84_37 e
example : tests check_ac034c418a84_37 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第五十一条（节选）　违反本条例第十二条第二款规定，建设单位未按照标准配套建设生活垃圾分类设施的，由自然资源和规划部门按照城乡规划法律、法规对未按照建设工程规划许可证规定建设的违法行为进行处罚。
同版引款前件
-/
def check_a155eacb85eb_51 : Rule :=
  ⟨⟨"a155eacb85eb", 12, 2, 0⟩, "建设单位未按照标准配套建设生活垃圾分类设施的，由自然资源和规划部门按照城乡规划法律、法规对未按照建设工程规划许可证规定建设的违法行为进行处罚"⟩
theorem rule_a155eacb85eb_51 (e : Evidence) :
    review check_a155eacb85eb_51 e = .triggerMatched ↔
      e.basis = check_a155eacb85eb_51.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_a155eacb85eb_51.remainder = .yes :=
  trigger_iff check_a155eacb85eb_51 e
example : tests check_a155eacb85eb_51 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
