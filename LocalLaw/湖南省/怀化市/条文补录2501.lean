import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第三十六条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_11f709295a9f_36 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_11f709295a9f_36 (e : Evidence) :
    review check_11f709295a9f_36 e = .met ↔ fulfilled check_11f709295a9f_36 e :=
  met_iff check_11f709295a9f_36 e
example : tests check_11f709295a9f_36 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第十四条（节选）　城市公园设计应当充分利用原有地形地貌、水体植被等自然条件，
办理程度核对
-/
def check_946653ca0774_14 : Rule := ⟨"城市公园设计", .quality, "充分", "利用原有地形地貌、水体植被等自然条件"⟩
theorem rule_946653ca0774_14 (e : Evidence) :
    review check_946653ca0774_14 e = .met ↔ fulfilled check_946653ca0774_14 e :=
  met_iff check_946653ca0774_14 e
example : tests check_946653ca0774_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《怀化市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b20aa41d4ef6
原文节选
第五条（节选）　工会、共青团、妇联等群团组织、企事业单位、其他社会组织和公民应当积极参与文明行为促进工作。
办理程度核对
-/
def check_14cdf8b422bc_5 : Rule := ⟨"工会、共青团、妇联等群团组织、企事业单位、其他社会组织和公民", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_14cdf8b422bc_5 (e : Evidence) :
    review check_14cdf8b422bc_5 e = .met ↔ fulfilled check_14cdf8b422bc_5 e :=
  met_iff check_14cdf8b422bc_5 e
example : tests check_14cdf8b422bc_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
