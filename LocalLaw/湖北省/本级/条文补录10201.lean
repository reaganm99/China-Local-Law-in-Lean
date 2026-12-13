import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第二十二条（节选）　违反本办法第六条规定的，由本级人民政府责令有关部门改正，造成损失的，依法承担赔偿责任。
同版引条前件
-/
def check_cb57d4479c58_22 : Rule :=
  ⟨⟨"cb57d4479c58", 6, 0, 0⟩, "由本级人民政府责令有关部门改正，造成损失的，依法承担赔偿责任"⟩
theorem rule_cb57d4479c58_22 (e : Evidence) :
    review check_cb57d4479c58_22 e = .triggerMatched ↔
      e.basis = check_cb57d4479c58_22.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_cb57d4479c58_22.remainder = .yes :=
  trigger_iff check_cb57d4479c58_22 e
example : tests check_cb57d4479c58_22 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第三十四条（节选）　违反本办法第十八条规定，取得烟草专卖零售许可证的单位或者个人利用自动售货机或者其他自动售货形式销售或者变相销售烟草制品，或者通过信息网络销售烟草专卖品的，由烟草专卖行政主管部门没收违法所得，可以并处违法经营总额百分之二十以上百分之五十以下的罚款，责令持证人暂停烟草专卖业务、进行整顿，直至依法取消其从事烟草专卖业务的资格。
同版引条前件
-/
def check_2ebef7767791_34 : Rule :=
  ⟨⟨"2ebef7767791", 18, 0, 0⟩, "取得烟草专卖零售许可证的单位或者个人利用自动售货机或者其他自动售货形式销售或者变相销售烟草制品，或者通过信息网络销售烟草专卖品的，由烟草专卖行政主管部门没收违法所得，可以并处违法经营总额百分之二十以上百分之五十以下的罚款，责令持证人暂停烟草专卖业务、进行整顿，直至依法取消其从事烟草专卖业务的资格"⟩
theorem rule_2ebef7767791_34 (e : Evidence) :
    review check_2ebef7767791_34 e = .triggerMatched ↔
      e.basis = check_2ebef7767791_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_2ebef7767791_34.remainder = .yes :=
  trigger_iff check_2ebef7767791_34 e
example : tests check_2ebef7767791_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第三十六条（节选）　违反本办法第二十三条规定，以营利为目的储存烟草制品无合法有效证明的，由烟草专卖行政主管部门处以违法储存烟草制品货值百分之二十以上百分之五十以下的罚款。
同版引条前件
-/
def check_2ebef7767791_36 : Rule :=
  ⟨⟨"2ebef7767791", 23, 0, 0⟩, "以营利为目的储存烟草制品无合法有效证明的，由烟草专卖行政主管部门处以违法储存烟草制品货值百分之二十以上百分之五十以下的罚款"⟩
theorem rule_2ebef7767791_36 (e : Evidence) :
    review check_2ebef7767791_36 e = .triggerMatched ↔
      e.basis = check_2ebef7767791_36.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_2ebef7767791_36.remainder = .yes :=
  trigger_iff check_2ebef7767791_36 e
example : tests check_2ebef7767791_36 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第七十三条（节选）　违反本条例第三十三条第三款规定，在汉江水域利用船舶或者浮动设施提供除成品快餐之外的餐饮服务的，由市场监督管理部门责令停止违法行为，处5千元以上2万元以下罚款。
同版引款前件
-/
def check_c678db679fa1_73 : Rule :=
  ⟨⟨"c678db679fa1", 33, 3, 0⟩, "在汉江水域利用船舶或者浮动设施提供除成品快餐之外的餐饮服务的，由市场监督管理部门责令停止违法行为，处5千元以上2万元以下罚款"⟩
theorem rule_c678db679fa1_73 (e : Evidence) :
    review check_c678db679fa1_73 e = .triggerMatched ↔
      e.basis = check_c678db679fa1_73.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c678db679fa1_73.remainder = .yes :=
  trigger_iff check_c678db679fa1_73 e
example : tests check_c678db679fa1_73 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第五十八条（节选）　违反本条例第三十条第三款规定，在清江水域利用船舶或者浮动设施提供除成品快餐之外的餐饮服务的，由市场监督管理部门责令停止违法行为，处5千元以上2万元以下罚款。
同版引款前件
-/
def check_c29499afb362_58 : Rule :=
  ⟨⟨"c29499afb362", 30, 3, 0⟩, "在清江水域利用船舶或者浮动设施提供除成品快餐之外的餐饮服务的，由市场监督管理部门责令停止违法行为，处5千元以上2万元以下罚款"⟩
theorem rule_c29499afb362_58 (e : Evidence) :
    review check_c29499afb362_58 e = .triggerMatched ↔
      e.basis = check_c29499afb362_58.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c29499afb362_58.remainder = .yes :=
  trigger_iff check_c29499afb362_58 e
example : tests check_c29499afb362_58 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
