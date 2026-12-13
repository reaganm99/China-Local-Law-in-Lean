import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第三十条（节选）　本条例所称的停车设施，是指供机动车停放的场所及附属设施，包括公共停车设施、建筑物配建停车设施、临时停车场和道路停车泊位。
本法规术语与完整定义的双向比对
-/
def check_29cafb5215a4_30 : Rule :=
  ⟨"停车设施", "供机动车停放的场所及附属设施，包括公共停车设施、建筑物配建停车设施、临时停车场和道路停车泊位"⟩
theorem rule_29cafb5215a4_30 (e : Review) :
    assess check_29cafb5215a4_30 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_29cafb5215a4_30.term = .yes ∧
      ((e.description check_29cafb5215a4_30.meaning = .yes ∧ e.usage check_29cafb5215a4_30.term = .no) ∨
       (e.description check_29cafb5215a4_30.meaning = .no ∧ e.usage check_29cafb5215a4_30.term = .yes)) :=
  conflict_iff check_29cafb5215a4_30 e
example : tests check_29cafb5215a4_30 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《丹东市草莓产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d710434620005
原文节选
第二条（节选）　本条例所称丹东草莓是指在丹东市行政区域内种植的草莓。
本法规术语与完整定义的双向比对
-/
def check_b7136f5f1f43_2 : Rule :=
  ⟨"丹东草莓", "在丹东市行政区域内种植的草莓"⟩
theorem rule_b7136f5f1f43_2 (e : Review) :
    assess check_b7136f5f1f43_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b7136f5f1f43_2.term = .yes ∧
      ((e.description check_b7136f5f1f43_2.meaning = .yes ∧ e.usage check_b7136f5f1f43_2.term = .no) ∨
       (e.description check_b7136f5f1f43_2.meaning = .no ∧ e.usage check_b7136f5f1f43_2.term = .yes)) :=
  conflict_iff check_b7136f5f1f43_2 e
example : tests check_b7136f5f1f43_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
