import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第十一条（节选）　有关委员会应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_9585e9b28bbf_11 : Rule := ⟨"有关委员会", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_9585e9b28bbf_11 (e : Evidence) :
    review check_9585e9b28bbf_11 e = .met ↔ fulfilled check_9585e9b28bbf_11 e :=
  met_iff check_9585e9b28bbf_11 e
example : tests check_9585e9b28bbf_11 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第三十条（节选）　县（市、区）人民政府农业农村主管部门应当依法指导农业投入品生产者、经营者依法规范设置废旧农膜和农业投入品包装废弃物回收点，
行动合法性核对
-/
def check_2d4b794c1475_30 : Rule := ⟨"县（市、区）人民政府农业农村主管部门", .lawful, "依法", "指导农业投入品生产者、经营者依法规范设置废旧农膜和农业投入品包装废弃物回收点"⟩
theorem rule_2d4b794c1475_30 (e : Evidence) :
    review check_2d4b794c1475_30 e = .met ↔ fulfilled check_2d4b794c1475_30 e :=
  met_iff check_2d4b794c1475_30 e
example : tests check_2d4b794c1475_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第七条（节选）　市、县（市、区）人民政府应当充分运用信息化、数字化、智能化等新技术服务城市更新工作。
办理程度核对
-/
def check_bf961083adc0_7 : Rule := ⟨"市、县（市、区）人民政府", .quality, "充分", "运用信息化、数字化、智能化等新技术服务城市更新工作"⟩
theorem rule_bf961083adc0_7 (e : Evidence) :
    review check_bf961083adc0_7 e = .met ↔ fulfilled check_bf961083adc0_7 e :=
  met_iff check_bf961083adc0_7 e
example : tests check_bf961083adc0_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第十三条（节选）　市、县（市、区）人民政府应当合理安排、布局农村饮用水水源，
办理程度核对
-/
def check_db6e3f0fe175_13 : Rule := ⟨"市、县（市、区）人民政府", .quality, "合理", "安排、布局农村饮用水水源"⟩
theorem rule_db6e3f0fe175_13 (e : Evidence) :
    review check_db6e3f0fe175_13 e = .met ↔ fulfilled check_db6e3f0fe175_13 e :=
  met_iff check_db6e3f0fe175_13 e
example : tests check_db6e3f0fe175_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
