import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
原文节选
第四十一条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_c7b1e84ae1de_41 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_c7b1e84ae1de_41 (e : Evidence) :
    review check_c7b1e84ae1de_41 e = .met ↔ fulfilled check_c7b1e84ae1de_41 e :=
  met_iff check_c7b1e84ae1de_41 e
example : tests check_c7b1e84ae1de_41 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《娄底市仙女寨区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4a6e681a20bc
原文节选
第十七条（节选）　仙女寨区域管理机构应当严格控制仙女寨区域内的畜禽散养数量。
办理程度核对
-/
def check_4f09f67f024d_17 : Rule := ⟨"仙女寨区域管理机构", .quality, "严格", "控制仙女寨区域内的畜禽散养数量"⟩
theorem rule_4f09f67f024d_17 (e : Evidence) :
    review check_4f09f67f024d_17 e = .met ↔ fulfilled check_4f09f67f024d_17 e :=
  met_iff check_4f09f67f024d_17 e
example : tests check_4f09f67f024d_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《娄底市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30e26dab161f
原文节选
第六条（节选）　机关、人民团体、企业事业单位、其他社会组织和个人，应当积极参与文明行为促进工作。
办理程度核对
-/
def check_b0d5e4261d63_6 : Rule := ⟨"机关、人民团体、企业事业单位、其他社会组织和个人，", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_b0d5e4261d63_6 (e : Evidence) :
    review check_b0d5e4261d63_6 e = .met ↔ fulfilled check_b0d5e4261d63_6 e :=
  met_iff check_b0d5e4261d63_6 e
example : tests check_b0d5e4261d63_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《娄底市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33999eca0902
原文节选
第六条（节选）　资江流域各级河长应当依法履行河长职责,组织领导资江保护相关工作。
行动合法性核对
-/
def check_38abec50d712_6 : Rule := ⟨"资江流域各级河长", .lawful, "依法", "履行河长职责,组织领导资江保护相关工作"⟩
theorem rule_38abec50d712_6 (e : Evidence) :
    review check_38abec50d712_6 e = .met ↔ fulfilled check_38abec50d712_6 e :=
  met_iff check_38abec50d712_6 e
example : tests check_38abec50d712_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
