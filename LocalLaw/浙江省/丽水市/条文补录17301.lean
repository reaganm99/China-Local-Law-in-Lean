import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第二条（节选）　本条例所称的革命遗址，是指见证新民主主义革命，特别是中国共产党领导人民开展革命斗争，反映革命历程和革命文化，并列入市人民政府革命遗址保护名录的旧址、遗迹及纪念设施。
地方用语在完整释义下的个案归类
-/
def check_73fbb7c1012e_2 : Rule :=
  ⟨"革命遗址", "见证新民主主义革命，特别是中国共产党领导人民开展革命斗争，反映革命历程和革命文化，并列入市人民政府革命遗址保护名录的旧址、遗迹及纪念设施"⟩
theorem rule_73fbb7c1012e_2 (e : Review) :
    assess check_73fbb7c1012e_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_73fbb7c1012e_2.term = .yes ∧
      ((e.description check_73fbb7c1012e_2.meaning = .yes ∧ e.usage check_73fbb7c1012e_2.term = .no) ∨
       (e.description check_73fbb7c1012e_2.meaning = .no ∧ e.usage check_73fbb7c1012e_2.term = .yes)) :=
  conflict_iff check_73fbb7c1012e_2 e
example : tests check_73fbb7c1012e_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
