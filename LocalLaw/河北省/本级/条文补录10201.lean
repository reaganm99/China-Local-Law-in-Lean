import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第三十条（节选）　违反本条例第十八条规定的，由生态环境主管部门依法给予处罚。
同版引条前件
-/
def check_110a8015eabd_30 : Rule :=
  ⟨⟨"110a8015eabd", 18, 0, 0⟩, "由生态环境主管部门依法给予处罚"⟩
theorem rule_110a8015eabd_30 (e : Evidence) :
    review check_110a8015eabd_30 e = .triggerMatched ↔
      e.basis = check_110a8015eabd_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_110a8015eabd_30.remainder = .yes :=
  trigger_iff check_110a8015eabd_30 e
example : tests check_110a8015eabd_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第五十八条（节选）　违反本条例第二十一条规定，由建设行政主管部门记入信用档案，并可以向社会公布。
同版引条前件
-/
def check_71241f330ea1_58 : Rule :=
  ⟨⟨"71241f330ea1", 21, 0, 0⟩, "由建设行政主管部门记入信用档案，并可以向社会公布"⟩
theorem rule_71241f330ea1_58 (e : Evidence) :
    review check_71241f330ea1_58 e = .triggerMatched ↔
      e.basis = check_71241f330ea1_58.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_71241f330ea1_58.remainder = .yes :=
  trigger_iff check_71241f330ea1_58 e
example : tests check_71241f330ea1_58 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第三十三条（节选）　违反本条例第二十条规定的，由有关部门依照《中华人民共和国邮政法》、《中华人民共和国无线电管理条例》等法律、法规给予处罚。
同版引条前件
-/
def check_27b0267123e0_33 : Rule :=
  ⟨⟨"27b0267123e0", 20, 0, 0⟩, "由有关部门依照《中华人民共和国邮政法》、《中华人民共和国无线电管理条例》等法律、法规给予处罚"⟩
theorem rule_27b0267123e0_33 (e : Evidence) :
    review check_27b0267123e0_33 e = .triggerMatched ↔
      e.basis = check_27b0267123e0_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_27b0267123e0_33.remainder = .yes :=
  trigger_iff check_27b0267123e0_33 e
example : tests check_27b0267123e0_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
