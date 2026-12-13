import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《克孜勒苏柯尔克孜自治州阿图什无花果产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd7d03c602904
原文节选
第三条（节选）　本条例所称阿图什无花果，是指在阿图什市幸福街道、光明街道、新城街道、上阿图什镇、松他克镇、阿扎克镇、阿湖乡、格达良乡、哈拉峻乡、吐古买提乡区域内种植的新疆早黄无花果。
本法规术语与完整定义的双向比对
-/
def check_db9752601df9_3 : Rule :=
  ⟨"阿图什无花果", "在阿图什市幸福街道、光明街道、新城街道、上阿图什镇、松他克镇、阿扎克镇、阿湖乡、格达良乡、哈拉峻乡、吐古买提乡区域内种植的新疆早黄无花果"⟩
theorem rule_db9752601df9_3 (e : Review) :
    assess check_db9752601df9_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_db9752601df9_3.term = .yes ∧
      ((e.description check_db9752601df9_3.meaning = .yes ∧ e.usage check_db9752601df9_3.term = .no) ∨
       (e.description check_db9752601df9_3.meaning = .no ∧ e.usage check_db9752601df9_3.term = .yes)) :=
  conflict_iff check_db9752601df9_3 e
example : tests check_db9752601df9_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
