import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第二十六条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_8f14e4ea4198_26 : Rule := ⟨"市人民代表大会有关专门委员会、常务委员会有关工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_8f14e4ea4198_26 (e : Evidence) :
    review check_8f14e4ea4198_26 e = .met ↔ fulfilled check_8f14e4ea4198_26 e :=
  met_iff check_8f14e4ea4198_26 e
example : tests check_8f14e4ea4198_26 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第二十三条（节选）　各类商品的生产者和销售者应当严格执行国家、省、市对限制商品过度包装的强制性标准和要求，
办理程度核对
-/
def check_2c29fa8beeac_23 : Rule := ⟨"各类商品的生产者和销售者", .quality, "严格", "执行国家、省、市对限制商品过度包装的强制性标准和要求"⟩
theorem rule_2c29fa8beeac_23 (e : Evidence) :
    review check_2c29fa8beeac_23 e = .met ↔ fulfilled check_2c29fa8beeac_23 e :=
  met_iff check_2c29fa8beeac_23 e
example : tests check_2c29fa8beeac_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第二十四条（节选）　农业农村、商务、市场监督管理等主管部门应当按照职责加强对果蔬生产基地、集贸市场、标准化菜场、超市的管理，
行动与明示依据核对
-/
def check_2c29fa8beeac_24 : Rule := ⟨"农业农村、商务、市场监督管理等主管部门", .reference, "按照职责", "加强对果蔬生产基地、集贸市场、标准化菜场、超市的管理"⟩
theorem rule_2c29fa8beeac_24 (e : Evidence) :
    review check_2c29fa8beeac_24 e = .met ↔ fulfilled check_2c29fa8beeac_24 e :=
  met_iff check_2c29fa8beeac_24 e
example : tests check_2c29fa8beeac_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
