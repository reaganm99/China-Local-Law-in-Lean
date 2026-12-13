import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第三条（节选）　本条例所称天然优质饮用水资源是指未受污染并采取预防措施避免污染，水质符合或者优于国家标准，用于或者规划用于包装饮用水产业的地表水或地下水，包括天然矿泉水、天然泉水、天然水。
本法规术语与完整定义的双向比对
-/
def check_74554da5cc20_3 : Rule :=
  ⟨"天然优质饮用水资源", "未受污染并采取预防措施避免污染，水质符合或者优于国家标准，用于或者规划用于包装饮用水产业的地表水或地下水，包括天然矿泉水、天然泉水、天然水"⟩
theorem rule_74554da5cc20_3 (e : Review) :
    assess check_74554da5cc20_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_74554da5cc20_3.term = .yes ∧
      ((e.description check_74554da5cc20_3.meaning = .yes ∧ e.usage check_74554da5cc20_3.term = .no) ∨
       (e.description check_74554da5cc20_3.meaning = .no ∧ e.usage check_74554da5cc20_3.term = .yes)) :=
  conflict_iff check_74554da5cc20_3 e
example : tests check_74554da5cc20_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文节选
第三条（节选）　本条例所称机动车停车场，是指供机动车停放的场所，包括公共停车场、专用停车场和道路停车泊位。
本法规术语与完整定义的双向比对
-/
def check_73ed7a73f7ae_3 : Rule :=
  ⟨"机动车停车场", "供机动车停放的场所，包括公共停车场、专用停车场和道路停车泊位"⟩
theorem rule_73ed7a73f7ae_3 (e : Review) :
    assess check_73ed7a73f7ae_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_73ed7a73f7ae_3.term = .yes ∧
      ((e.description check_73ed7a73f7ae_3.meaning = .yes ∧ e.usage check_73ed7a73f7ae_3.term = .no) ∨
       (e.description check_73ed7a73f7ae_3.meaning = .no ∧ e.usage check_73ed7a73f7ae_3.term = .yes)) :=
  conflict_iff check_73ed7a73f7ae_3 e
example : tests check_73ed7a73f7ae_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第三条（节选）　本条例所称的民间传世铜鼓，是指1949年以前铸造并留存于民间世代传承的具有历史、艺术、科学等价值的铜鼓。
本法规术语与完整定义的双向比对
-/
def check_f16056c8603f_3 : Rule :=
  ⟨"民间传世铜鼓", "1949年以前铸造并留存于民间世代传承的具有历史、艺术、科学等价值的铜鼓"⟩
theorem rule_f16056c8603f_3 (e : Review) :
    assess check_f16056c8603f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_f16056c8603f_3.term = .yes ∧
      ((e.description check_f16056c8603f_3.meaning = .yes ∧ e.usage check_f16056c8603f_3.term = .no) ∨
       (e.description check_f16056c8603f_3.meaning = .no ∧ e.usage check_f16056c8603f_3.term = .yes)) :=
  conflict_iff check_f16056c8603f_3 e
example : tests check_f16056c8603f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
