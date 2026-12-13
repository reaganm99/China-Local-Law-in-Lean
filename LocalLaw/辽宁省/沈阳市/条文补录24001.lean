import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第十九条（节选）　本条例所称公路附属设施是指为保护、养护公路和保障公路安全畅通所设置的公路防护、排水、养护、管理、服务、交通安全、渡运、监控、收费等设施、设备以及专用建筑物、构筑物等。
地方文件明列术语与完整释义
-/
def check_1dd93ce1ee1b_19 : Rule :=
  ⟨"公路附属设施", "为保护、养护公路和保障公路安全畅通所设置的公路防护、排水、养护、管理、服务、交通安全、渡运、监控、收费等设施、设备以及专用建筑物、构筑物等"⟩
theorem rule_1dd93ce1ee1b_19 (e : Review) :
    assess check_1dd93ce1ee1b_19 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1dd93ce1ee1b_19.term = .yes ∧
      ((e.description check_1dd93ce1ee1b_19.meaning = .yes ∧ e.usage check_1dd93ce1ee1b_19.term = .no) ∨
       (e.description check_1dd93ce1ee1b_19.meaning = .no ∧ e.usage check_1dd93ce1ee1b_19.term = .yes)) :=
  conflict_iff check_1dd93ce1ee1b_19 e
example : tests check_1dd93ce1ee1b_19 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《沈阳市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128927a104919
原文节选
第三十四条（节选）　本条例所称防雷装置，是指用于对建筑物进行雷电防护的整套装置，由外部防雷装置和内部防雷装置组成。
地方文件明列术语与完整释义
-/
def check_1a042d6476bf_34 : Rule :=
  ⟨"防雷装置", "用于对建筑物进行雷电防护的整套装置，由外部防雷装置和内部防雷装置组成"⟩
theorem rule_1a042d6476bf_34 (e : Review) :
    assess check_1a042d6476bf_34 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1a042d6476bf_34.term = .yes ∧
      ((e.description check_1a042d6476bf_34.meaning = .yes ∧ e.usage check_1a042d6476bf_34.term = .no) ∨
       (e.description check_1a042d6476bf_34.meaning = .no ∧ e.usage check_1a042d6476bf_34.term = .yes)) :=
  conflict_iff check_1a042d6476bf_34 e
example : tests check_1a042d6476bf_34 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
