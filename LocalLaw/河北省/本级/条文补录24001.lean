import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第五十六条（节选）　（四）执业兽医，是指通过全国统一考试，具备执业所必需的知识及技能，获得相应行政许可的人员，包括执业兽医师和执业助理兽医师；
地方文件明列术语与完整释义
-/
def check_91cccdceef71_56 : Rule :=
  ⟨"执业兽医", "通过全国统一考试，具备执业所必需的知识及技能，获得相应行政许可的人员，包括执业兽医师和执业助理兽医师"⟩
theorem rule_91cccdceef71_56 (e : Review) :
    assess check_91cccdceef71_56 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_91cccdceef71_56.term = .yes ∧
      ((e.description check_91cccdceef71_56.meaning = .yes ∧ e.usage check_91cccdceef71_56.term = .no) ∨
       (e.description check_91cccdceef71_56.meaning = .no ∧ e.usage check_91cccdceef71_56.term = .yes)) :=
  conflict_iff check_91cccdceef71_56 e
example : tests check_91cccdceef71_56 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第二条（节选）　本条例所称退役军人，是指从中国人民解放军依法退出现役的军官、军士和义务兵等人员。
地方文件明列术语与完整释义
-/
def check_9542cafb405c_2 : Rule :=
  ⟨"退役军人", "从中国人民解放军依法退出现役的军官、军士和义务兵等人员"⟩
theorem rule_9542cafb405c_2 (e : Review) :
    assess check_9542cafb405c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9542cafb405c_2.term = .yes ∧
      ((e.description check_9542cafb405c_2.meaning = .yes ∧ e.usage check_9542cafb405c_2.term = .no) ∨
       (e.description check_9542cafb405c_2.meaning = .no ∧ e.usage check_9542cafb405c_2.term = .yes)) :=
  conflict_iff check_9542cafb405c_2 e
example : tests check_9542cafb405c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
