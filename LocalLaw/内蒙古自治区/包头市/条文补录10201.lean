import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第十九条（节选）　违反本条例第十五条规定，南海子湿地保护区管理机构擅自引入建设和游乐项目的，由湿地保护区所在地人民政府林业草原主管部门予以撤销，督促其改正，并追究相关责任人的行政责任。
同版引条前件
-/
def check_f60b14a063bb_19 : Rule :=
  ⟨⟨"f60b14a063bb", 15, 0, 0⟩, "南海子湿地保护区管理机构擅自引入建设和游乐项目的，由湿地保护区所在地人民政府林业草原主管部门予以撤销，督促其改正，并追究相关责任人的行政责任"⟩
theorem rule_f60b14a063bb_19 (e : Evidence) :
    review check_f60b14a063bb_19 e = .triggerMatched ↔
      e.basis = check_f60b14a063bb_19.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f60b14a063bb_19.remainder = .yes :=
  trigger_iff check_f60b14a063bb_19 e
example : tests check_f60b14a063bb_19 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第三十四条（节选）　违反本条例第八条规定的，由工商行政管理部门予以处罚。
同版引条前件
-/
def check_8b7e46a3ca14_34 : Rule :=
  ⟨⟨"8b7e46a3ca14", 8, 0, 0⟩, "由工商行政管理部门予以处罚"⟩
theorem rule_8b7e46a3ca14_34 (e : Evidence) :
    review check_8b7e46a3ca14_34 e = .triggerMatched ↔
      e.basis = check_8b7e46a3ca14_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8b7e46a3ca14_34.remainder = .yes :=
  trigger_iff check_8b7e46a3ca14_34 e
example : tests check_8b7e46a3ca14_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第五十条（节选）　违反本条例第十条规定，父母或者其他法定监护人无正当理由未保障适龄未成年人依法入学接受并完成义务教育的，由当地苏木乡镇人民政府或者旗县区人民政府教育行政部门给予批评教育，责令其限期改正。
同版引条前件
-/
def check_99d6c6655cee_50 : Rule :=
  ⟨⟨"99d6c6655cee", 10, 0, 0⟩, "父母或者其他法定监护人无正当理由未保障适龄未成年人依法入学接受并完成义务教育的，由当地苏木乡镇人民政府或者旗县区人民政府教育行政部门给予批评教育，责令其限期改正"⟩
theorem rule_99d6c6655cee_50 (e : Evidence) :
    review check_99d6c6655cee_50 e = .triggerMatched ↔
      e.basis = check_99d6c6655cee_50.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_99d6c6655cee_50.remainder = .yes :=
  trigger_iff check_99d6c6655cee_50 e
example : tests check_99d6c6655cee_50 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第五十五条（节选）　违反本条例第三十条第一款规定，经营者向未成年人出售烟酒，或者未在经营场所显著位置设置禁售标志的，由烟草专卖、商务主管部门按照各自职责，责令改正，依法给予行政处罚。
同版引款前件
-/
def check_99d6c6655cee_55 : Rule :=
  ⟨⟨"99d6c6655cee", 30, 1, 0⟩, "经营者向未成年人出售烟酒，或者未在经营场所显著位置设置禁售标志的，由烟草专卖、商务主管部门按照各自职责，责令改正，依法给予行政处罚"⟩
theorem rule_99d6c6655cee_55 (e : Evidence) :
    review check_99d6c6655cee_55 e = .triggerMatched ↔
      e.basis = check_99d6c6655cee_55.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_99d6c6655cee_55.remainder = .yes :=
  trigger_iff check_99d6c6655cee_55 e
example : tests check_99d6c6655cee_55 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
