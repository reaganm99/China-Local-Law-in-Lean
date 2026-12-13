import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第三十五条（节选）　违反本条例第七条第一款规定，规划编制单位未依法取得资质证书或者以欺骗手段取得资质证书承揽村寨规划编制工作的，由所编制规划的村寨所在地县级以上人民政府城乡规划主管部门责令其停止违法行为，依法进行处理。
同版引款前件
-/
def check_772b33a82ed0_35 : Rule :=
  ⟨⟨"772b33a82ed0", 7, 1, 0⟩, "规划编制单位未依法取得资质证书或者以欺骗手段取得资质证书承揽村寨规划编制工作的，由所编制规划的村寨所在地县级以上人民政府城乡规划主管部门责令其停止违法行为，依法进行处理"⟩
theorem rule_772b33a82ed0_35 (e : Evidence) :
    review check_772b33a82ed0_35 e = .triggerMatched ↔
      e.basis = check_772b33a82ed0_35.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_772b33a82ed0_35.remainder = .yes :=
  trigger_iff check_772b33a82ed0_35 e
example : tests check_772b33a82ed0_35 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第三十七条（节选）　违反本条例第十条规定，村寨规划的编制不符合国家、省有关编制办法、技术标准和规范的，由所编制规划的村寨所在地县级以上人民政府城乡规划主管部门依法进行处理。
同版引条前件
-/
def check_772b33a82ed0_37 : Rule :=
  ⟨⟨"772b33a82ed0", 10, 0, 0⟩, "村寨规划的编制不符合国家、省有关编制办法、技术标准和规范的，由所编制规划的村寨所在地县级以上人民政府城乡规划主管部门依法进行处理"⟩
theorem rule_772b33a82ed0_37 (e : Evidence) :
    review check_772b33a82ed0_37 e = .triggerMatched ↔
      e.basis = check_772b33a82ed0_37.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_772b33a82ed0_37.remainder = .yes :=
  trigger_iff check_772b33a82ed0_37 e
example : tests check_772b33a82ed0_37 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第四十一条（节选）　违反本条例第十九条第一款规定，拒不退出旧宅基地的，由村集体经济组织或者村民委员会报经原批准用地的人民政府批准，可以收回土地使用权。
同版引款前件
-/
def check_772b33a82ed0_41 : Rule :=
  ⟨⟨"772b33a82ed0", 19, 1, 0⟩, "拒不退出旧宅基地的，由村集体经济组织或者村民委员会报经原批准用地的人民政府批准，可以收回土地使用权"⟩
theorem rule_772b33a82ed0_41 (e : Evidence) :
    review check_772b33a82ed0_41 e = .triggerMatched ↔
      e.basis = check_772b33a82ed0_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_772b33a82ed0_41.remainder = .yes :=
  trigger_iff check_772b33a82ed0_41 e
example : tests check_772b33a82ed0_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
