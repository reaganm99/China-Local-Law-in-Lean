import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第三十四条（节选）　本条例所称绿地率，是指规划建设用地范围内的绿地面积与规划建设用地面积之比。
本法规术语与完整定义的双向比对
-/
def check_20e99a3c1324_34 : Rule :=
  ⟨"绿地率", "规划建设用地范围内的绿地面积与规划建设用地面积之比"⟩
theorem rule_20e99a3c1324_34 (e : Review) :
    assess check_20e99a3c1324_34 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_20e99a3c1324_34.term = .yes ∧
      ((e.description check_20e99a3c1324_34.meaning = .yes ∧ e.usage check_20e99a3c1324_34.term = .no) ∨
       (e.description check_20e99a3c1324_34.meaning = .no ∧ e.usage check_20e99a3c1324_34.term = .yes)) :=
  conflict_iff check_20e99a3c1324_34 e
example : tests check_20e99a3c1324_34 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
