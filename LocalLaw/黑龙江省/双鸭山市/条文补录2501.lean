import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第九条（节选）　公共停车设施建设应当充分利用地上地下空间。
办理程度核对
-/
def check_f8e95ad0b481_9 : Rule := ⟨"公共停车设施建设", .quality, "充分", "利用地上地下空间"⟩
theorem rule_f8e95ad0b481_9 (e : Evidence) :
    review check_f8e95ad0b481_9 e = .met ↔ fulfilled check_f8e95ad0b481_9 e :=
  met_iff check_f8e95ad0b481_9 e
example : tests check_f8e95ad0b481_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《双鸭山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
原文节选
第六条（节选）　国家机关、企业事业单位、其他组织和个人，应当积极参与文明行为促进工作。
办理程度核对
-/
def check_bfd708fa97c9_6 : Rule := ⟨"国家机关、企业事业单位、其他组织和个人，", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_bfd708fa97c9_6 (e : Evidence) :
    review check_bfd708fa97c9_6 e = .met ↔ fulfilled check_bfd708fa97c9_6 e :=
  met_iff check_bfd708fa97c9_6 e
example : tests check_bfd708fa97c9_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《双鸭山市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be9bce5a25a76
原文节选
第十八条（节选）　市、县（区）人民政府发展和改革等有关部门应当科学编制煤矸石综合利用产业发展规划，
办理程度核对
-/
def check_b9de4df9ca9e_18 : Rule := ⟨"市、县（区）人民政府发展和改革等有关部门", .quality, "科学", "编制煤矸石综合利用产业发展规划"⟩
theorem rule_b9de4df9ca9e_18 (e : Evidence) :
    review check_b9de4df9ca9e_18 e = .met ↔ fulfilled check_b9de4df9ca9e_18 e :=
  met_iff check_b9de4df9ca9e_18 e
example : tests check_b9de4df9ca9e_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《双鸭山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185852b664116a5
原文节选
第七条（节选）　餐厨垃圾产生单位应当按照国家、省有关规定交纳生活垃圾处理费。
行动与明示依据核对
-/
def check_0a4ac5aa7591_7 : Rule := ⟨"餐厨垃圾产生单位", .reference, "按照国家、省有关规定", "交纳生活垃圾处理费"⟩
theorem rule_0a4ac5aa7591_7 (e : Evidence) :
    review check_0a4ac5aa7591_7 e = .met ↔ fulfilled check_0a4ac5aa7591_7 e :=
  met_iff check_0a4ac5aa7591_7 e
example : tests check_0a4ac5aa7591_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
