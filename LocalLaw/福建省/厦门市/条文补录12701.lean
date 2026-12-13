import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第五十八条（节选）　本条例所称城镇地区，是指本市市区、建制镇所在地街道、风景旅游区、工业集中区以及其他城市建成区。
本法规术语与完整定义的双向比对
-/
def check_d60bbb56fa37_58 : Rule :=
  ⟨"城镇地区", "本市市区、建制镇所在地街道、风景旅游区、工业集中区以及其他城市建成区"⟩
theorem rule_d60bbb56fa37_58 (e : Review) :
    assess check_d60bbb56fa37_58 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_d60bbb56fa37_58.term = .yes ∧
      ((e.description check_d60bbb56fa37_58.meaning = .yes ∧ e.usage check_d60bbb56fa37_58.term = .no) ∨
       (e.description check_d60bbb56fa37_58.meaning = .no ∧ e.usage check_d60bbb56fa37_58.term = .yes)) :=
  conflict_iff check_d60bbb56fa37_58 e
example : tests check_d60bbb56fa37_58 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
原文节选
第二条（节选）　本条例所称的教育督导是指市、区人民政府依法对所管辖的教育工作进行监督、检查、评估、指导。
本法规术语与完整定义的双向比对
-/
def check_1a50c49f72fd_2 : Rule :=
  ⟨"教育督导", "市、区人民政府依法对所管辖的教育工作进行监督、检查、评估、指导"⟩
theorem rule_1a50c49f72fd_2 (e : Review) :
    assess check_1a50c49f72fd_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1a50c49f72fd_2.term = .yes ∧
      ((e.description check_1a50c49f72fd_2.meaning = .yes ∧ e.usage check_1a50c49f72fd_2.term = .no) ∨
       (e.description check_1a50c49f72fd_2.meaning = .no ∧ e.usage check_1a50c49f72fd_2.term = .yes)) :=
  conflict_iff check_1a50c49f72fd_2 e
example : tests check_1a50c49f72fd_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
