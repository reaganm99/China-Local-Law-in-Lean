import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第三十七条（节选）　（五）优良林分是指在同等立地下，在生长量、品质、抗性等方面优于同龄林分，通过自然稀疏或疏伐，优良木可占林内绝对优势的林分。
地方文件明列术语与完整释义
-/
def check_72699bfb0296_37 : Rule :=
  ⟨"优良林分", "在同等立地下，在生长量、品质、抗性等方面优于同龄林分，通过自然稀疏或疏伐，优良木可占林内绝对优势的林分"⟩
theorem rule_72699bfb0296_37 (e : Review) :
    assess check_72699bfb0296_37 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_72699bfb0296_37.term = .yes ∧
      ((e.description check_72699bfb0296_37.meaning = .yes ∧ e.usage check_72699bfb0296_37.term = .no) ∨
       (e.description check_72699bfb0296_37.meaning = .no ∧ e.usage check_72699bfb0296_37.term = .yes)) :=
  conflict_iff check_72699bfb0296_37 e
example : tests check_72699bfb0296_37 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第四十四条（节选）　（二）二次供水，是指将输配水管网的生活饮用水经贮存、加压或者再处理后输送给用户的供水方式。
地方文件明列术语与完整释义
-/
def check_793aa82f8cb6_44 : Rule :=
  ⟨"二次供水", "将输配水管网的生活饮用水经贮存、加压或者再处理后输送给用户的供水方式"⟩
theorem rule_793aa82f8cb6_44 (e : Review) :
    assess check_793aa82f8cb6_44 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_793aa82f8cb6_44.term = .yes ∧
      ((e.description check_793aa82f8cb6_44.meaning = .yes ∧ e.usage check_793aa82f8cb6_44.term = .no) ∨
       (e.description check_793aa82f8cb6_44.meaning = .no ∧ e.usage check_793aa82f8cb6_44.term = .yes)) :=
  conflict_iff check_793aa82f8cb6_44 e
example : tests check_793aa82f8cb6_44 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
