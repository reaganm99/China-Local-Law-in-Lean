import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第十七条（节选）　对固原古城遗址进行亮化展示的，应当严格控制照明亮度、范围，
办理程度核对
-/
def check_0f3af937d1a9_17 : Rule := ⟨"对固原古城遗址进行亮化展示的，", .quality, "严格", "控制照明亮度、范围"⟩
theorem rule_0f3af937d1a9_17 (e : Evidence) :
    review check_0f3af937d1a9_17 e = .met ↔ fulfilled check_0f3af937d1a9_17 e :=
  met_iff check_0f3af937d1a9_17 e
example : tests check_0f3af937d1a9_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
原文节选
第十四条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与法规草案起草工作；
行动时效性核对
-/
def check_c1a3abfdb4f8_14 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与法规草案起草工作"⟩
theorem rule_c1a3abfdb4f8_14 (e : Evidence) :
    review check_c1a3abfdb4f8_14 e = .met ↔ fulfilled check_c1a3abfdb4f8_14 e :=
  met_iff check_c1a3abfdb4f8_14 e
example : tests check_c1a3abfdb4f8_14 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
