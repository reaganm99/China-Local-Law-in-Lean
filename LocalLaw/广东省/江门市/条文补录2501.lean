import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第二十一条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_3fd52927ae36_21 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_3fd52927ae36_21 (e : Evidence) :
    review check_3fd52927ae36_21 e = .met ↔ fulfilled check_3fd52927ae36_21 e :=
  met_iff check_3fd52927ae36_21 e
example : tests check_3fd52927ae36_21 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江门市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f218214a1308
原文节选
第三十条（节选）　招牌设置人应当按照招牌设置规范设置招牌。
行动与明示依据核对
-/
def check_4b2525276af1_30 : Rule := ⟨"招牌设置人", .reference, "按照招牌设置规范", "设置招牌"⟩
theorem rule_4b2525276af1_30 (e : Evidence) :
    review check_4b2525276af1_30 e = .met ↔ fulfilled check_4b2525276af1_30 e :=
  met_iff check_4b2525276af1_30 e
example : tests check_4b2525276af1_30 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
