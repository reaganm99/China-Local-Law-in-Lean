import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第十一条（节选）　法工委应当认真研究代表议案和建议广泛征集意见，
办理程度核对
-/
def check_637dda4ef60e_11 : Rule := ⟨"法工委", .quality, "认真", "研究代表议案和建议广泛征集意见"⟩
theorem rule_637dda4ef60e_11 (e : Evidence) :
    review check_637dda4ef60e_11 e = .met ↔ fulfilled check_637dda4ef60e_11 e :=
  met_iff check_637dda4ef60e_11 e
example : tests check_637dda4ef60e_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第十四条（节选）　市人民代表大会有关专门委员会、法工委应当提前参与有关单位组织的法规草案调研、论证、征求意见等工作。
行动时效性核对
-/
def check_637dda4ef60e_14 : Rule := ⟨"市人民代表大会有关专门委员会、法工委", .timing, "提前", "参与有关单位组织的法规草案调研、论证、征求意见等工作"⟩
theorem rule_637dda4ef60e_14 (e : Evidence) :
    review check_637dda4ef60e_14 e = .met ↔ fulfilled check_637dda4ef60e_14 e :=
  met_iff check_637dda4ef60e_14 e
example : tests check_637dda4ef60e_14 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文节选
第十二条（节选）　城市建设用地以外的镇、乡、村寨应当根据上位规划的要求编制镇、乡、村寨规划。
行动与明示依据核对
-/
def check_2022ca70e534_12 : Rule := ⟨"城市建设用地以外的镇、乡、村寨", .reference, "根据上位规划的要求", "编制镇、乡、村寨规划"⟩
theorem rule_2022ca70e534_12 (e : Evidence) :
    review check_2022ca70e534_12 e = .met ↔ fulfilled check_2022ca70e534_12 e :=
  met_iff check_2022ca70e534_12 e
example : tests check_2022ca70e534_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第二十八条（节选）　城市园林绿化用水应当优先使用再生水、雨水等非常规水源。
行动优先性核对
-/
def check_5ffff0f50957_28 : Rule := ⟨"城市园林绿化用水", .priority, "优先", "使用再生水、雨水等非常规水源"⟩
theorem rule_5ffff0f50957_28 (e : Evidence) :
    review check_5ffff0f50957_28 e = .met ↔ fulfilled check_5ffff0f50957_28 e :=
  met_iff check_5ffff0f50957_28 e
example : tests check_5ffff0f50957_28 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第三十一条（节选）　管委会应当逐步建立健全风景名胜区大数据旅游信息平台，
办理程度核对
-/
def check_8682d7e20e7c_31 : Rule := ⟨"管委会", .quality, "逐步", "建立健全风景名胜区大数据旅游信息平台"⟩
theorem rule_8682d7e20e7c_31 (e : Evidence) :
    review check_8682d7e20e7c_31 e = .met ↔ fulfilled check_8682d7e20e7c_31 e :=
  met_iff check_8682d7e20e7c_31 e
example : tests check_8682d7e20e7c_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第二十条（节选）　景区内的水体、植被、地形地貌等自然景观以及民族建筑等人文景观，应当依法予以保护。
行动合法性核对
-/
def check_cf28c853c3ef_20 : Rule := ⟨"景区内的水体、植被、地形地貌等自然景观以及民族建筑等人文景观，", .lawful, "依法", "予以保护"⟩
theorem rule_cf28c853c3ef_20 (e : Evidence) :
    review check_cf28c853c3ef_20 e = .met ↔ fulfilled check_cf28c853c3ef_20 e :=
  met_iff check_cf28c853c3ef_20 e
example : tests check_cf28c853c3ef_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
