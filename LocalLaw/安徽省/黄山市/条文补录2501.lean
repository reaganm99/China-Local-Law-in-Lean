import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《黄山市传统名茶保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d7d6dec5d3f
原文节选
第七条（节选）　市、县（区）人民政府应当依法设立茶产业发展专项资金，
行动合法性核对
-/
def check_804c3d8efeb6_7 : Rule := ⟨"市、县（区）人民政府", .lawful, "依法", "设立茶产业发展专项资金"⟩
theorem rule_804c3d8efeb6_7 (e : Evidence) :
    review check_804c3d8efeb6_7 e = .met ↔ fulfilled check_804c3d8efeb6_7 e :=
  met_iff check_804c3d8efeb6_7 e
example : tests check_804c3d8efeb6_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄山市太平湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a6c6c3b5123
原文节选
第五条（节选）　市、区人民政府有关部门，风景区内的乡镇人民政府应当按照各自职责做好保护和管理工作。
行动与明示依据核对
-/
def check_11481a4da9fc_5 : Rule := ⟨"市、区人民政府有关部门，风景区内的乡镇人民政府", .reference, "按照各自职责", "做好保护和管理工作"⟩
theorem rule_11481a4da9fc_5 (e : Evidence) :
    review check_11481a4da9fc_5 e = .met ↔ fulfilled check_11481a4da9fc_5 e :=
  met_iff check_11481a4da9fc_5 e
example : tests check_11481a4da9fc_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第二十三条（节选）　教育行政部门、教育机构应当按照规定将文明行为教育纳入教育教学内容。
行动与明示依据核对
-/
def check_96bf4bd3dc1d_23 : Rule := ⟨"教育行政部门、教育机构", .reference, "按照规定", "将文明行为教育纳入教育教学内容"⟩
theorem rule_96bf4bd3dc1d_23 (e : Evidence) :
    review check_96bf4bd3dc1d_23 e = .met ↔ fulfilled check_96bf4bd3dc1d_23 e :=
  met_iff check_96bf4bd3dc1d_23 e
example : tests check_96bf4bd3dc1d_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301761ce0398f47d6
原文节选
第二十七条（节选）　广播、电视、报刊、网络等媒体应当积极开展文明行为宣传工作，
办理程度核对
-/
def check_96bf4bd3dc1d_27 : Rule := ⟨"广播、电视、报刊、网络等媒体", .quality, "积极", "开展文明行为宣传工作"⟩
theorem rule_96bf4bd3dc1d_27 (e : Evidence) :
    review check_96bf4bd3dc1d_27 e = .met ↔ fulfilled check_96bf4bd3dc1d_27 e :=
  met_iff check_96bf4bd3dc1d_27 e
example : tests check_96bf4bd3dc1d_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
