import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第三十三条（节选）　本条例所称城镇，是指城市、县城的建成区和县级以上人民政府划定的其他区域。
本法规术语与完整定义的双向比对
-/
def check_b9067eec8956_33 : Rule :=
  ⟨"城镇", "城市、县城的建成区和县级以上人民政府划定的其他区域"⟩
theorem rule_b9067eec8956_33 (e : Review) :
    assess check_b9067eec8956_33 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b9067eec8956_33.term = .yes ∧
      ((e.description check_b9067eec8956_33.meaning = .yes ∧ e.usage check_b9067eec8956_33.term = .no) ∨
       (e.description check_b9067eec8956_33.meaning = .no ∧ e.usage check_b9067eec8956_33.term = .yes)) :=
  conflict_iff check_b9067eec8956_33 e
example : tests check_b9067eec8956_33 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
