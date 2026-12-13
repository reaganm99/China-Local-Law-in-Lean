import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《广西壮族自治区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e210f120fd
原文节选
第三条（节选）　本条例所称饮用水水源，是指用于或者规划用于城乡集中式供水的江河、湖泊、水库、山塘、地下井（泉）水等地表水水源和地下水水源，包括备用饮用水水源。
本法规术语与完整定义的双向比对
-/
def check_7196138b4e4e_3 : Rule :=
  ⟨"饮用水水源", "用于或者规划用于城乡集中式供水的江河、湖泊、水库、山塘、地下井（泉）水等地表水水源和地下水水源，包括备用饮用水水源"⟩
theorem rule_7196138b4e4e_3 (e : Review) :
    assess check_7196138b4e4e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7196138b4e4e_3.term = .yes ∧
      ((e.description check_7196138b4e4e_3.meaning = .yes ∧ e.usage check_7196138b4e4e_3.term = .no) ∨
       (e.description check_7196138b4e4e_3.meaning = .no ∧ e.usage check_7196138b4e4e_3.term = .yes)) :=
  conflict_iff check_7196138b4e4e_3 e
example : tests check_7196138b4e4e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
