import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第十七条（节选）　燃气、电力、通信、供水、排水等单位应当按照各自职责对学校周边道路地下管网、井盖进行巡查和维护，
行动与明示依据核对
-/
def check_3b7ebb80b7b3_17 : Rule := ⟨"燃气、电力、通信、供水、排水等单位", .reference, "按照各自职责", "对学校周边道路地下管网、井盖进行巡查和维护"⟩
theorem rule_3b7ebb80b7b3_17 (e : Evidence) :
    review check_3b7ebb80b7b3_17 e = .met ↔ fulfilled check_3b7ebb80b7b3_17 e :=
  met_iff check_3b7ebb80b7b3_17 e
example : tests check_3b7ebb80b7b3_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第十九条（节选）　市人民代表大会专门委员会、常务委员会工作机构应当认真研究代表提出的立法议案和意见、建议，
办理程度核对
-/
def check_6afa2c987780_19 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构", .quality, "认真", "研究代表提出的立法议案和意见、建议"⟩
theorem rule_6afa2c987780_19 (e : Evidence) :
    review check_6afa2c987780_19 e = .met ↔ fulfilled check_6afa2c987780_19 e :=
  met_iff check_6afa2c987780_19 e
example : tests check_6afa2c987780_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第三十六条（节选）　城市公用事业用水应当优先使用非常规水，
行动优先性核对
-/
def check_d8e0969f6ada_36 : Rule := ⟨"城市公用事业用水", .priority, "优先", "使用非常规水"⟩
theorem rule_d8e0969f6ada_36 (e : Evidence) :
    review check_d8e0969f6ada_36 e = .met ↔ fulfilled check_d8e0969f6ada_36 e :=
  met_iff check_d8e0969f6ada_36 e
example : tests check_d8e0969f6ada_36 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第十三条（节选）　餐厨废弃物经营性收集、运输、处置实行有偿服务制度，餐厨废弃物产生单位应当按照规定缴纳餐厨废弃物处理费，
行动与明示依据核对
-/
def check_da97ba154304_13 : Rule := ⟨"餐厨废弃物经营性收集、运输、处置实行有偿服务制度，餐厨废弃物产生单位", .reference, "按照规定", "缴纳餐厨废弃物处理费"⟩
theorem rule_da97ba154304_13 (e : Evidence) :
    review check_da97ba154304_13 e = .met ↔ fulfilled check_da97ba154304_13 e :=
  met_iff check_da97ba154304_13 e
example : tests check_da97ba154304_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
