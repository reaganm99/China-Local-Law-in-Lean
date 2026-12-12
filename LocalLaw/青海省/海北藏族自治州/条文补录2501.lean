import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第四十五条（节选）　州人民代表大会有关专门委员会、常务委员会工作机构应当提前参与自治条例、单行条例、地方性法规草案的起草工作。
行动时效性核对
-/
def check_8a2adb595eb6_45 : Rule := ⟨"州人民代表大会有关专门委员会、常务委员会工作机构", .timing, "提前", "参与自治条例、单行条例、地方性法规草案的起草工作"⟩
theorem rule_8a2adb595eb6_45 (e : Evidence) :
    review check_8a2adb595eb6_45 e = .met ↔ fulfilled check_8a2adb595eb6_45 e :=
  met_iff check_8a2adb595eb6_45 e
example : tests check_8a2adb595eb6_45 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《海北藏族自治州生态环境保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a833159fa6e91
原文节选
第六条（节选）　生态管护员应当按照制度要求做好草原、森林、河湖等日常巡查、保护、宣传工作，
行动与明示依据核对
-/
def check_5f7d6001e15f_6 : Rule := ⟨"生态管护员", .reference, "按照制度要求", "做好草原、森林、河湖等日常巡查、保护、宣传工作"⟩
theorem rule_5f7d6001e15f_6 (e : Evidence) :
    review check_5f7d6001e15f_6 e = .met ↔ fulfilled check_5f7d6001e15f_6 e :=
  met_iff check_5f7d6001e15f_6 e
example : tests check_5f7d6001e15f_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
