import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《内蒙古自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018534c10c8c7f99
原文节选
第五十六条（节选）　（三）执业兽医，是指具备兽医相关技能，依照国家相关规定取得兽医执业资格，依法从事动物诊疗和动物保健等经营活动的兽医；
地方文件明列术语与完整释义
-/
def check_5ece0de69ede_56 : Rule :=
  ⟨"执业兽医", "具备兽医相关技能，依照国家相关规定取得兽医执业资格，依法从事动物诊疗和动物保健等经营活动的兽医"⟩
theorem rule_5ece0de69ede_56 (e : Review) :
    assess check_5ece0de69ede_56 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5ece0de69ede_56.term = .yes ∧
      ((e.description check_5ece0de69ede_56.meaning = .yes ∧ e.usage check_5ece0de69ede_56.term = .no) ∨
       (e.description check_5ece0de69ede_56.meaning = .no ∧ e.usage check_5ece0de69ede_56.term = .yes)) :=
  conflict_iff check_5ece0de69ede_56 e
example : tests check_5ece0de69ede_56 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《内蒙古自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019544cc789d02cf
原文节选
第五十八条（节选）　本条例所称办案机关，是指办理诉讼案件的侦查机关、审查起诉机关和审判机关。
地方文件明列术语与完整释义
-/
def check_0db48b5bed72_58 : Rule :=
  ⟨"办案机关", "办理诉讼案件的侦查机关、审查起诉机关和审判机关"⟩
theorem rule_0db48b5bed72_58 (e : Review) :
    assess check_0db48b5bed72_58 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0db48b5bed72_58.term = .yes ∧
      ((e.description check_0db48b5bed72_58.meaning = .yes ∧ e.usage check_0db48b5bed72_58.term = .no) ∨
       (e.description check_0db48b5bed72_58.meaning = .no ∧ e.usage check_0db48b5bed72_58.term = .yes)) :=
  conflict_iff check_0db48b5bed72_58 e
example : tests check_0db48b5bed72_58 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
