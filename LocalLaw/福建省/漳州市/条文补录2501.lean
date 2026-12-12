import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
原文节选
第十二条（节选）　专门委员会、常务委员会有关工作机构应当提前参与有关方面的法规草案起草工作，
行动时效性核对
-/
def check_a97c2fdcdf8b_12 : Rule := ⟨"专门委员会、常务委员会有关工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_a97c2fdcdf8b_12 (e : Evidence) :
    review check_a97c2fdcdf8b_12 e = .met ↔ fulfilled check_a97c2fdcdf8b_12 e :=
  met_iff check_a97c2fdcdf8b_12 e
example : tests check_a97c2fdcdf8b_12 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漳州市海域养殖污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047d6682e40f1
原文节选
第十三条（节选）　市、沿海县级人民政府应当科学确定限养区、养殖区内的养殖规模和养殖密度，
办理程度核对
-/
def check_d9b4be4ef8e4_13 : Rule := ⟨"市、沿海县级人民政府", .quality, "科学", "确定限养区、养殖区内的养殖规模和养殖密度"⟩
theorem rule_d9b4be4ef8e4_13 (e : Evidence) :
    review check_d9b4be4ef8e4_13 e = .met ↔ fulfilled check_d9b4be4ef8e4_13 e :=
  met_iff check_d9b4be4ef8e4_13 e
example : tests check_d9b4be4ef8e4_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漳州市生活垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047cfe8730f2b
原文节选
第二十一条（节选）　分类收集的生活垃圾应当按规定实行分类运输，
行动与明示依据核对
-/
def check_cbaa54626751_21 : Rule := ⟨"分类收集的生活垃圾", .reference, "按规定", "实行分类运输"⟩
theorem rule_cbaa54626751_21 (e : Evidence) :
    review check_cbaa54626751_21 e = .met ↔ fulfilled check_cbaa54626751_21 e :=
  met_iff check_cbaa54626751_21 e
example : tests check_cbaa54626751_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
