import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第十一条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_650a97aa7304_11 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_650a97aa7304_11 (e : Evidence) :
    review check_650a97aa7304_11 e = .met ↔ fulfilled check_650a97aa7304_11 e :=
  met_iff check_650a97aa7304_11 e
example : tests check_650a97aa7304_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第十四条（节选）　有关专门委员会和常务委员会有关工作机构应当提前参与法规草案起草工作，
行动时效性核对
-/
def check_650a97aa7304_14 : Rule := ⟨"有关专门委员会和常务委员会有关工作机构", .timing, "提前", "参与法规草案起草工作"⟩
theorem rule_650a97aa7304_14 (e : Evidence) :
    review check_650a97aa7304_14 e = .met ↔ fulfilled check_650a97aa7304_14 e :=
  met_iff check_650a97aa7304_14 e
example : tests check_650a97aa7304_14 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第十八条（节选）　对他人合法权益造成影响的应当依法予以补偿。
行动合法性核对
-/
def check_c885bab9d078_18 : Rule := ⟨"对他人合法权益造成影响的", .lawful, "依法", "予以补偿"⟩
theorem rule_c885bab9d078_18 (e : Evidence) :
    review check_c885bab9d078_18 e = .met ↔ fulfilled check_c885bab9d078_18 e :=
  met_iff check_c885bab9d078_18 e
example : tests check_c885bab9d078_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第二十三条（节选）　非政府投资建设的公共停车场，应当按照谁投资、谁经营、谁受益的原则确定经营管理主体。
行动与明示依据核对
-/
def check_c885bab9d078_23 : Rule := ⟨"非政府投资建设的公共停车场，", .reference, "按照谁投资、谁经营、谁受益的原则", "确定经营管理主体"⟩
theorem rule_c885bab9d078_23 (e : Evidence) :
    review check_c885bab9d078_23 e = .met ↔ fulfilled check_c885bab9d078_23 e :=
  met_iff check_c885bab9d078_23 e
example : tests check_c885bab9d078_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第十四条（节选）　对危害廊桥安全、污染廊桥及其周边环境的已建设施、建（构）筑物，县（市、区）人民政府应当依法予以治理。
行动合法性核对
-/
def check_9abaa1212eef_14 : Rule := ⟨"对危害廊桥安全、污染廊桥及其周边环境的已建设施、建（构）筑物，县（市、区）人民政府", .lawful, "依法", "予以治理"⟩
theorem rule_9abaa1212eef_14 (e : Evidence) :
    review check_9abaa1212eef_14 e = .met ↔ fulfilled check_9abaa1212eef_14 e :=
  met_iff check_9abaa1212eef_14 e
example : tests check_9abaa1212eef_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第二十二条（节选）　历史城区新建建筑高度应当根据保护规划要求实行分区控制。
行动与明示依据核对
-/
def check_9db674fea313_22 : Rule := ⟨"历史城区新建建筑高度", .reference, "根据保护规划要求", "实行分区控制"⟩
theorem rule_9db674fea313_22 (e : Evidence) :
    review check_9db674fea313_22 e = .met ↔ fulfilled check_9db674fea313_22 e :=
  met_iff check_9db674fea313_22 e
example : tests check_9db674fea313_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第二十三条（节选）　历史城区应当科学确定城市视廊，
办理程度核对
-/
def check_9db674fea313_23 : Rule := ⟨"历史城区", .quality, "科学", "确定城市视廊"⟩
theorem rule_9db674fea313_23 (e : Evidence) :
    review check_9db674fea313_23 e = .met ↔ fulfilled check_9db674fea313_23 e :=
  met_iff check_9db674fea313_23 e
example : tests check_9db674fea313_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《南平市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bccb6bd659e2
原文节选
第八条（节选）　市、县（市、区）住房和城乡建设行政主管部门应当依法组织编制海绵城市专项规划，
行动合法性核对
-/
def check_fe51e9f285c0_8 : Rule := ⟨"市、县（市、区）住房和城乡建设行政主管部门", .lawful, "依法", "组织编制海绵城市专项规划"⟩
theorem rule_fe51e9f285c0_8 (e : Evidence) :
    review check_fe51e9f285c0_8 e = .met ↔ fulfilled check_fe51e9f285c0_8 e :=
  met_iff check_fe51e9f285c0_8 e
example : tests check_fe51e9f285c0_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
