import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第二十四条（节选）　养护单位应当按照养护标准实施养护管理。
行动与明示依据核对
-/
def check_118ab32d3244_24 : Rule := ⟨"养护单位", .reference, "按照养护标准", "实施养护管理"⟩
theorem rule_118ab32d3244_24 (e : Evidence) :
    review check_118ab32d3244_24 e = .met ↔ fulfilled check_118ab32d3244_24 e :=
  met_iff check_118ab32d3244_24 e
example : tests check_118ab32d3244_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铜陵市既有多层住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966174160b1ad3
原文节选
第四条（节选）　居民委员会应当依法协助做好既有多层住宅加装电梯相关工作。
行动合法性核对
-/
def check_39a349172ede_4 : Rule := ⟨"居民委员会", .lawful, "依法", "协助做好既有多层住宅加装电梯相关工作"⟩
theorem rule_39a349172ede_4 (e : Evidence) :
    review check_39a349172ede_4 e = .met ↔ fulfilled check_39a349172ede_4 e :=
  met_iff check_39a349172ede_4 e
example : tests check_39a349172ede_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铜陵市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a419045379a
原文节选
第十六条（节选）　现有的农产品批发市场、农贸市场应当逐步建设厨余垃圾就地处置设施。
办理程度核对
-/
def check_31ab88d00845_16 : Rule := ⟨"现有的农产品批发市场、农贸市场", .quality, "逐步", "建设厨余垃圾就地处置设施"⟩
theorem rule_31ab88d00845_16 (e : Evidence) :
    review check_31ab88d00845_16 e = .met ↔ fulfilled check_31ab88d00845_16 e :=
  met_iff check_31ab88d00845_16 e
example : tests check_31ab88d00845_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
