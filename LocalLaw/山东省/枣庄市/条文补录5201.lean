import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第三十三条（节选）　中国传统村落、山东传统村落的警示和退出，按照国家、省有关规定执行。
两类引用要求核对
-/
def check_0d3a89d2005b_33 : Rule :=
  ⟨"中国传统村落、山东传统村落的警示和退出，", "按照国家、省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_0d3a89d2005b_33 (e : Evidence) :
    review check_0d3a89d2005b_33 e = .conforms ↔ aligned check_0d3a89d2005b_33 e :=
  aligned_iff check_0d3a89d2005b_33 e
example : tests check_0d3a89d2005b_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第二条（节选）　公共交通车辆、道路客货运输车辆等专用车辆停车设施的规划、建设、使用和管理，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_69a74300a38c_2 : Rule :=
  ⟨"公共交通车辆、道路客货运输车辆等专用车辆停车设施的规划、建设、使用和管理，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_69a74300a38c_2 (e : Evidence) :
    review check_69a74300a38c_2 e = .conforms ↔ aligned check_69a74300a38c_2 e :=
  aligned_iff check_69a74300a38c_2 e
example : tests check_69a74300a38c_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第十六条（节选）　在山体保护范围内，属于自然保护区、风景名胜区、森林公园等的，按照相关法律、法规的规定严格保护。
两类引用要求核对
-/
def check_0970d1bafc92_16 : Rule :=
  ⟨"在山体保护范围内，属于自然保护区、风景名胜区、森林公园等的，", "按照相关法律、法规的规定", .laws, (some .regulations), "严格保护"⟩
theorem rule_0970d1bafc92_16 (e : Evidence) :
    review check_0970d1bafc92_16 e = .conforms ↔ aligned check_0970d1bafc92_16 e :=
  aligned_iff check_0970d1bafc92_16 e
example : tests check_0970d1bafc92_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
