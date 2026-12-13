import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第四十四条（节选）　违反本条例第九条规定，未办理登记手续的，由房地产所在地市、县（市）人民政府建设行政主管部门、土地行政主管部门责令其限期办理。
同版引条前件
-/
def check_f9c337ff9d6b_44 : Rule :=
  ⟨⟨"f9c337ff9d6b", 9, 0, 0⟩, "未办理登记手续的，由房地产所在地市、县（市）人民政府建设行政主管部门、土地行政主管部门责令其限期办理"⟩
theorem rule_f9c337ff9d6b_44 (e : Evidence) :
    review check_f9c337ff9d6b_44 e = .triggerMatched ↔
      e.basis = check_f9c337ff9d6b_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f9c337ff9d6b_44.remainder = .yes :=
  trigger_iff check_f9c337ff9d6b_44 e
example : tests check_f9c337ff9d6b_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第四十五条（节选）　违反本条例第十一条第一款规定，转让土地使用权的，由县级以上人民政府土地行政主管部门没收违法所得，可以并处违法所得5%以上50%以下的罚款。
同版引款前件
-/
def check_f9c337ff9d6b_45 : Rule :=
  ⟨⟨"f9c337ff9d6b", 11, 1, 0⟩, "转让土地使用权的，由县级以上人民政府土地行政主管部门没收违法所得，可以并处违法所得5%以上50%以下的罚款"⟩
theorem rule_f9c337ff9d6b_45 (e : Evidence) :
    review check_f9c337ff9d6b_45 e = .triggerMatched ↔
      e.basis = check_f9c337ff9d6b_45.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f9c337ff9d6b_45.remainder = .yes :=
  trigger_iff check_f9c337ff9d6b_45 e
example : tests check_f9c337ff9d6b_45 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第四十七条（节选）　违反本条例第十五条第一款规定，未取得商品房预售许可证擅自预售商品房的，由商品房所在地市、县（市）人民政府建设行政主管部门责令其停止违法行为，没收违法所得，可以并处已收取的预付款1%以下的罚款。
同版引款前件
-/
def check_f9c337ff9d6b_47 : Rule :=
  ⟨⟨"f9c337ff9d6b", 15, 1, 0⟩, "未取得商品房预售许可证擅自预售商品房的，由商品房所在地市、县（市）人民政府建设行政主管部门责令其停止违法行为，没收违法所得，可以并处已收取的预付款1%以下的罚款"⟩
theorem rule_f9c337ff9d6b_47 (e : Evidence) :
    review check_f9c337ff9d6b_47 e = .triggerMatched ↔
      e.basis = check_f9c337ff9d6b_47.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f9c337ff9d6b_47.remainder = .yes :=
  trigger_iff check_f9c337ff9d6b_47 e
example : tests check_f9c337ff9d6b_47 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《山西省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b0543a6e
原文节选
第四十八条（节选）　违反本条例第十八条第一款规定，未办理核准手续擅自现售商品房的，由商品房所在地市、县（市）人民政府建设行政主管部门责令其停止违法行为，没收违法所得，可以并处已收取的房价款1%以下的罚款。
同版引款前件
-/
def check_f9c337ff9d6b_48 : Rule :=
  ⟨⟨"f9c337ff9d6b", 18, 1, 0⟩, "未办理核准手续擅自现售商品房的，由商品房所在地市、县（市）人民政府建设行政主管部门责令其停止违法行为，没收违法所得，可以并处已收取的房价款1%以下的罚款"⟩
theorem rule_f9c337ff9d6b_48 (e : Evidence) :
    review check_f9c337ff9d6b_48 e = .triggerMatched ↔
      e.basis = check_f9c337ff9d6b_48.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f9c337ff9d6b_48.remainder = .yes :=
  trigger_iff check_f9c337ff9d6b_48 e
example : tests check_f9c337ff9d6b_48 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《山西省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ad771cb52d1
原文节选
第三十三条（节选）　违反本办法第十四条规定的，按照《环境保护法》的有关规定处理。
同版引条前件
-/
def check_d9f667b498b0_33 : Rule :=
  ⟨⟨"d9f667b498b0", 14, 0, 0⟩, "按照《环境保护法》的有关规定处理"⟩
theorem rule_d9f667b498b0_33 (e : Evidence) :
    review check_d9f667b498b0_33 e = .triggerMatched ↔
      e.basis = check_d9f667b498b0_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d9f667b498b0_33.remainder = .yes :=
  trigger_iff check_d9f667b498b0_33 e
example : tests check_d9f667b498b0_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
