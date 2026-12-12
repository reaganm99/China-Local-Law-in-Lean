import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第九条（节选）　居（村）民委员会和居（村）民应当积极参与环境卫生治理工作，
办理程度核对
-/
def check_82213b7c4ea9_9 : Rule := ⟨"居（村）民委员会和居（村）民", .quality, "积极", "参与环境卫生治理工作"⟩
theorem rule_82213b7c4ea9_9 (e : Evidence) :
    review check_82213b7c4ea9_9 e = .met ↔ fulfilled check_82213b7c4ea9_9 e :=
  met_iff check_82213b7c4ea9_9 e
example : tests check_82213b7c4ea9_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《三门峡市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d509beb270c7b
原文节选
第二十三条（节选）　对山体造成破坏的单位和个人应当按照经批准的修复治理方案对被破坏的山体进行修复治理。
行动与明示依据核对
-/
def check_1f33dbecf7bf_23 : Rule := ⟨"对山体造成破坏的单位和个人", .reference, "按照经批准的修复治理方案", "对被破坏的山体进行修复治理"⟩
theorem rule_1f33dbecf7bf_23 (e : Evidence) :
    review check_1f33dbecf7bf_23 e = .met ↔ fulfilled check_1f33dbecf7bf_23 e :=
  met_iff check_1f33dbecf7bf_23 e
example : tests check_1f33dbecf7bf_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《三门峡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804181b21a1a
原文节选
第三十一条（节选）　报纸杂志、广播电视、网络平台等大众传播媒介和门户网站应当积极宣传文明行为促进工作，
办理程度核对
-/
def check_dfe6c882ef56_31 : Rule := ⟨"报纸杂志、广播电视、网络平台等大众传播媒介和门户网站", .quality, "积极", "宣传文明行为促进工作"⟩
theorem rule_dfe6c882ef56_31 (e : Evidence) :
    review check_dfe6c882ef56_31 e = .met ↔ fulfilled check_dfe6c882ef56_31 e :=
  met_iff check_dfe6c882ef56_31 e
example : tests check_dfe6c882ef56_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
