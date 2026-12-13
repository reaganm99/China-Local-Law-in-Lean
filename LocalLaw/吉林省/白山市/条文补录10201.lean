import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《白山市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163713866d42f3e
原文节选
第十七条（节选）　违反本条例第十四条规定，由城市市容和环境卫生行政主管部门依据《吉林省城市市容和环境卫生管理条例》的相关规定予以处罚。
同版引条前件
-/
def check_d2c355d8f302_17 : Rule :=
  ⟨⟨"d2c355d8f302", 14, 0, 0⟩, "由城市市容和环境卫生行政主管部门依据《吉林省城市市容和环境卫生管理条例》的相关规定予以处罚"⟩
theorem rule_d2c355d8f302_17 (e : Evidence) :
    review check_d2c355d8f302_17 e = .triggerMatched ↔
      e.basis = check_d2c355d8f302_17.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d2c355d8f302_17.remainder = .yes :=
  trigger_iff check_d2c355d8f302_17 e
example : tests check_d2c355d8f302_17 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第三十七条（节选）　违反本条例第二十二条规定，由相关行政主管部门按照有关法律法规的规定处理。
同版引条前件
-/
def check_d42ab9f75bbe_37 : Rule :=
  ⟨⟨"d42ab9f75bbe", 22, 0, 0⟩, "由相关行政主管部门按照有关法律法规的规定处理"⟩
theorem rule_d42ab9f75bbe_37 (e : Evidence) :
    review check_d42ab9f75bbe_37 e = .triggerMatched ↔
      e.basis = check_d42ab9f75bbe_37.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d42ab9f75bbe_37.remainder = .yes :=
  trigger_iff check_d42ab9f75bbe_37 e
example : tests check_d42ab9f75bbe_37 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第二十四条（节选）　违反本条例第十四条规定，由文物主管部门给予批评教育，责令改正。
同版引条前件
-/
def check_97fb5d52596e_24 : Rule :=
  ⟨⟨"97fb5d52596e", 14, 0, 0⟩, "由文物主管部门给予批评教育，责令改正"⟩
theorem rule_97fb5d52596e_24 (e : Evidence) :
    review check_97fb5d52596e_24 e = .triggerMatched ↔
      e.basis = check_97fb5d52596e_24.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_97fb5d52596e_24.remainder = .yes :=
  trigger_iff check_97fb5d52596e_24 e
example : tests check_97fb5d52596e_24 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
