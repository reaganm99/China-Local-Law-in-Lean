import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《周口市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cc1ed9334bb
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好辖区内中医药相关工作。
乡镇和街道职责
-/
def check_672dc4b1f792_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好辖区内中医药相关工作", false⟩
theorem rule_672dc4b1f792_4 (xs : List Entry) :
    review check_672dc4b1f792_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_672dc4b1f792_4 x :=
  witness _ _
example : tests check_672dc4b1f792_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第二十八条（节选）　任何单位和个人不得损坏或者擅自移动、拆除灯光设施。
普遍禁止
-/
def check_36b59f62c8a6_28 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自移动、拆除灯光设施", true⟩
theorem rule_36b59f62c8a6_28 (xs : List Entry) :
    review check_36b59f62c8a6_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_36b59f62c8a6_28 x :=
  witness _ _
example : tests check_36b59f62c8a6_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第七条（节选）　任何单位和个人都应当增强大气环境保护意识，自觉履行大气环境保护的义务。
普遍义务
-/
def check_d287388a737c_7 : Rule := ⟨.publicActors, "任何单位和个人都", "增强大气环境保护意识，自觉履行大气环境保护的义务", false⟩
theorem rule_d287388a737c_7 (xs : List Entry) :
    review check_d287388a737c_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d287388a737c_7 x :=
  witness _ _
example : tests check_d287388a737c_7 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第三十三条（节选）　各级人民政府及其发展改革、农业农村等部门应当制定鼓励政策，推进秸秆肥料化、饲料化、基料化、燃料化和原料化的综合利用。
各级职责
-/
def check_d287388a737c_33 : Rule := ⟨.localLevels, "各级人民政府及其发展改革、农业农村等部门", "制定鼓励政策，推进秸秆肥料化、饲料化、基料化、燃料化和原料化的综合利用", false⟩
theorem rule_d287388a737c_33 (xs : List Entry) :
    review check_d287388a737c_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d287388a737c_33 x :=
  witness _ _
example : tests check_d287388a737c_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第三十七条（节选）　任何单位和个人不得擅自向社会发布重污染天气预报预警信息。
普遍禁止
-/
def check_d287388a737c_37 : Rule := ⟨.publicActors, "任何单位和个人", "擅自向社会发布重污染天气预报预警信息", true⟩
theorem rule_d287388a737c_37 (xs : List Entry) :
    review check_d287388a737c_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d287388a737c_37 x :=
  witness _ _
example : tests check_d287388a737c_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《周口市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945ec6510749ea
原文节选
第三条（节选）　任何组织和个人不得强制老年人接受养老服务。
普遍禁止
-/
def check_c46b76b7736f_3 : Rule := ⟨.publicActors, "任何组织和个人", "强制老年人接受养老服务", true⟩
theorem rule_c46b76b7736f_3 (xs : List Entry) :
    review check_c46b76b7736f_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c46b76b7736f_3 x :=
  witness _ _
example : tests check_c46b76b7736f_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《周口市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818841090b5a
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助有关部门做好水资源管理工作。
乡镇和街道职责
-/
def check_15da487a9699_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助有关部门做好水资源管理工作", false⟩
theorem rule_15da487a9699_4 (xs : List Entry) :
    review check_15da487a9699_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_15da487a9699_4 x :=
  witness _ _
example : tests check_15da487a9699_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第四十条（节选）　乡（镇）人民政府、街道办事处应当按照职责，加强监督检查，依法做好所在地港口和航道的安全生产、污染防治等相关工作。
乡镇和街道职责
-/
def check_d8893af754f2_40 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照职责，加强监督检查，依法做好所在地港口和航道的安全生产、污染防治等相关工作", false⟩
theorem rule_d8893af754f2_40 (xs : List Entry) :
    review check_d8893af754f2_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8893af754f2_40 x :=
  witness _ _
example : tests check_d8893af754f2_40 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《周口市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018383649d460764
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当协助、配合有关部门做好电梯安全监督管理相关工作。
乡镇和街道职责
-/
def check_088736a29cc9_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助、配合有关部门做好电梯安全监督管理相关工作", false⟩
theorem rule_088736a29cc9_5 (xs : List Entry) :
    review check_088736a29cc9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_088736a29cc9_5 x :=
  witness _ _
example : tests check_088736a29cc9_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
