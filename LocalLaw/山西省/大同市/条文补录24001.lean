import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《大同市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281872db5928
原文节选
第二条（节选）　本条例所称家庭暴力，是指行为人以殴打、捆绑、残害、威胁、侮辱、强行限制人身自由或者其他手段，给其家庭成员的身体、精神等方面造成一定伤害后果的行为。
地方文件明列术语与完整释义
-/
def check_2efcf87bd8c9_2 : Rule :=
  ⟨"家庭暴力", "行为人以殴打、捆绑、残害、威胁、侮辱、强行限制人身自由或者其他手段，给其家庭成员的身体、精神等方面造成一定伤害后果的行为"⟩
theorem rule_2efcf87bd8c9_2 (e : Review) :
    assess check_2efcf87bd8c9_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2efcf87bd8c9_2.term = .yes ∧
      ((e.description check_2efcf87bd8c9_2.meaning = .yes ∧ e.usage check_2efcf87bd8c9_2.term = .no) ∨
       (e.description check_2efcf87bd8c9_2.meaning = .no ∧ e.usage check_2efcf87bd8c9_2.term = .yes)) :=
  conflict_iff check_2efcf87bd8c9_2 e
example : tests check_2efcf87bd8c9_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
