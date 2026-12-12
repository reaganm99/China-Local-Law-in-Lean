import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第三十二条（节选）　运营企业应当严格执行价格主管部门制定的运营收费标准。
办理程度核对
-/
def check_3ef4a50c3a1c_32 : Rule := ⟨"运营企业", .quality, "严格", "执行价格主管部门制定的运营收费标准"⟩
theorem rule_3ef4a50c3a1c_32 (e : Evidence) :
    review check_3ef4a50c3a1c_32 e = .met ↔ fulfilled check_3ef4a50c3a1c_32 e :=
  met_iff check_3ef4a50c3a1c_32 e
example : tests check_3ef4a50c3a1c_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第十七条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构应当提前参与列入常务委员会立法计划的立法项目的调研、起草、论证等相关工作，
行动时效性核对
-/
def check_738e59bdae18_17 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会法制工作机构", .timing, "提前", "参与列入常务委员会立法计划的立法项目的调研、起草、论证等相关工作"⟩
theorem rule_738e59bdae18_17 (e : Evidence) :
    review check_738e59bdae18_17 e = .met ↔ fulfilled check_738e59bdae18_17 e :=
  met_iff check_738e59bdae18_17 e
example : tests check_738e59bdae18_17 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
