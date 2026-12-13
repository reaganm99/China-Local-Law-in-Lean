import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文节选
第二十条（节选）　违反本条例第十三条规定，建设单位未按规定对建设的无障碍设施进行验收的或者建设的无障碍设施验收不合格即交付使用的，责令改正，处工程合同价款百分之二以上百分之四以下的罚款。
同版引条前件
-/
def check_6d97ed1f1c34_20 : Rule :=
  ⟨⟨"6d97ed1f1c34", 13, 0, 0⟩, "建设单位未按规定对建设的无障碍设施进行验收的或者建设的无障碍设施验收不合格即交付使用的，责令改正，处工程合同价款百分之二以上百分之四以下的罚款"⟩
theorem rule_6d97ed1f1c34_20 (e : Evidence) :
    review check_6d97ed1f1c34_20 e = .triggerMatched ↔
      e.basis = check_6d97ed1f1c34_20.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6d97ed1f1c34_20.remainder = .yes :=
  trigger_iff check_6d97ed1f1c34_20 e
example : tests check_6d97ed1f1c34_20 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《张家口市无障碍设施建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa8eb5933104
原文节选
第二十一条（节选）　违反本条例第十四条规定，施工单位未按照审查合格的施工图设计文件和国家及本市有关施工规范、标准进行无障碍设施施工的，责令改正，处工程合同价款百分之二以上百分之四以下的罚款。
同版引条前件
-/
def check_6d97ed1f1c34_21 : Rule :=
  ⟨⟨"6d97ed1f1c34", 14, 0, 0⟩, "施工单位未按照审查合格的施工图设计文件和国家及本市有关施工规范、标准进行无障碍设施施工的，责令改正，处工程合同价款百分之二以上百分之四以下的罚款"⟩
theorem rule_6d97ed1f1c34_21 (e : Evidence) :
    review check_6d97ed1f1c34_21 e = .triggerMatched ↔
      e.basis = check_6d97ed1f1c34_21.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6d97ed1f1c34_21.remainder = .yes :=
  trigger_iff check_6d97ed1f1c34_21 e
example : tests check_6d97ed1f1c34_21 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
