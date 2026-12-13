import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第五十二条（节选）　违反本条例第三十六条第一款规定，已规划入廊的地下管线，在综合管廊以外的位置进行建设的，由县级以上人民政府自然资源和规划主管部门依照《中华人民共和国城乡规划法》相关规定予以处罚。
同版引款前件
-/
def check_cb9c55c4cc90_52 : Rule :=
  ⟨⟨"cb9c55c4cc90", 36, 1, 0⟩, "已规划入廊的地下管线，在综合管廊以外的位置进行建设的，由县级以上人民政府自然资源和规划主管部门依照《中华人民共和国城乡规划法》相关规定予以处罚"⟩
theorem rule_cb9c55c4cc90_52 (e : Evidence) :
    review check_cb9c55c4cc90_52 e = .triggerMatched ↔
      e.basis = check_cb9c55c4cc90_52.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_cb9c55c4cc90_52.remainder = .yes :=
  trigger_iff check_cb9c55c4cc90_52 e
example : tests check_cb9c55c4cc90_52 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
