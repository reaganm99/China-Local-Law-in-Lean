import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第十四条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_30daabc5cd8f_14 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_30daabc5cd8f_14 (e : Evidence) :
    review check_30daabc5cd8f_14 e = .met ↔ fulfilled check_30daabc5cd8f_14 e :=
  met_iff check_30daabc5cd8f_14 e
example : tests check_30daabc5cd8f_14 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第九条（节选）　城市新建区域应当优先保护自然生态本底，
行动优先性核对
-/
def check_0388459e1c40_9 : Rule := ⟨"城市新建区域", .priority, "优先", "保护自然生态本底"⟩
theorem rule_0388459e1c40_9 (e : Evidence) :
    review check_0388459e1c40_9 e = .met ↔ fulfilled check_0388459e1c40_9 e :=
  met_iff check_0388459e1c40_9 e
example : tests check_0388459e1c40_9 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第十条（节选）　建设项目应当严格遵守海绵城市建设专项规划，
办理程度核对
-/
def check_0388459e1c40_10 : Rule := ⟨"建设项目", .quality, "严格", "遵守海绵城市建设专项规划"⟩
theorem rule_0388459e1c40_10 (e : Evidence) :
    review check_0388459e1c40_10 e = .met ↔ fulfilled check_0388459e1c40_10 e :=
  met_iff check_0388459e1c40_10 e
example : tests check_0388459e1c40_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
