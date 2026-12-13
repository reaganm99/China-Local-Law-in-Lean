import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《洛阳市洛阳三彩保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab2d89d5312a
原文节选
第三条（节选）　本条例所称洛阳三彩，是指以洛阳地区为中心，以陶土、釉料为主要原料，使用黄、蓝、绿、白、黑、赤等多种基本釉色烧制形成的多彩釉陶瓷器，包括三彩雕塑、三彩釉画、三彩环境艺术品等，以及相关的文化遗产和其他文化表现形式。
本法规术语与完整定义的双向比对
-/
def check_5bb76533898f_3 : Rule :=
  ⟨"洛阳三彩", "以洛阳地区为中心，以陶土、釉料为主要原料，使用黄、蓝、绿、白、黑、赤等多种基本釉色烧制形成的多彩釉陶瓷器，包括三彩雕塑、三彩釉画、三彩环境艺术品等，以及相关的文化遗产和其他文化表现形式"⟩
theorem rule_5bb76533898f_3 (e : Review) :
    assess check_5bb76533898f_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5bb76533898f_3.term = .yes ∧
      ((e.description check_5bb76533898f_3.meaning = .yes ∧ e.usage check_5bb76533898f_3.term = .no) ∨
       (e.description check_5bb76533898f_3.meaning = .no ∧ e.usage check_5bb76533898f_3.term = .yes)) :=
  conflict_iff check_5bb76533898f_3 e
example : tests check_5bb76533898f_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《洛阳市邙山陵墓群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d42e741346
原文节选
第二条（节选）　本条例所称邙山陵墓群，是指本市行政区域内位于邙山的东周、东汉、曹魏、西晋、北魏、后唐等朝代帝陵及其陪葬墓群。
本法规术语与完整定义的双向比对
-/
def check_662c775b5d3c_2 : Rule :=
  ⟨"邙山陵墓群", "本市行政区域内位于邙山的东周、东汉、曹魏、西晋、北魏、后唐等朝代帝陵及其陪葬墓群"⟩
theorem rule_662c775b5d3c_2 (e : Review) :
    assess check_662c775b5d3c_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_662c775b5d3c_2.term = .yes ∧
      ((e.description check_662c775b5d3c_2.meaning = .yes ∧ e.usage check_662c775b5d3c_2.term = .no) ∨
       (e.description check_662c775b5d3c_2.meaning = .no ∧ e.usage check_662c775b5d3c_2.term = .yes)) :=
  conflict_iff check_662c775b5d3c_2 e
example : tests check_662c775b5d3c_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
