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

/- 《漯河市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e288fd063ee
原文节选
第十八条（节选）　任何单位和个人不得擅自占用城市道路、地下通道及其他公共场所从事设摊经营、兜售物品等有碍市容的行为。
普遍禁止
-/
def check_b10c271d7b12_18 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用城市道路、地下通道及其他公共场所从事设摊经营、兜售物品等有碍市容的行为", true⟩
theorem rule_b10c271d7b12_18 (xs : List Entry) :
    review check_b10c271d7b12_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b10c271d7b12_18 x :=
  witness _ _
example : tests check_b10c271d7b12_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当将城市生活垃圾分类管理纳入基层社会治理体系，负责本辖区内城市生活垃圾分类日常管理工作。
乡镇和街道职责
-/
def check_7c1199979800_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将城市生活垃圾分类管理纳入基层社会治理体系，负责本辖区内城市生活垃圾分类日常管理工作", false⟩
theorem rule_7c1199979800_4 (xs : List Entry) :
    review check_7c1199979800_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c1199979800_4 x :=
  witness _ _
example : tests check_7c1199979800_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第十八条（节选）　任何单位和个人都应当在指定的地点，将生活垃圾分类投放到相应的垃圾收集容器内。
普遍义务
-/
def check_7c1199979800_18 : Rule := ⟨.publicActors, "任何单位和个人都", "在指定的地点，将生活垃圾分类投放到相应的垃圾收集容器内", false⟩
theorem rule_7c1199979800_18 (xs : List Entry) :
    review check_7c1199979800_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c1199979800_18 x :=
  witness _ _
example : tests check_7c1199979800_18 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当做好本辖区内河湖保护与管理的相关工作。
乡镇和街道职责
-/
def check_dca7a61bd553_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内河湖保护与管理的相关工作", false⟩
theorem rule_dca7a61bd553_3 (xs : List Entry) :
    review check_dca7a61bd553_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dca7a61bd553_3 x :=
  witness _ _
example : tests check_dca7a61bd553_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第三十六条（节选）　任何单位和个人不得擅自挪用、侵占。
普遍禁止
-/
def check_4a578a5cf8b0_36 : Rule := ⟨.publicActors, "任何单位和个人", "擅自挪用、侵占", true⟩
theorem rule_4a578a5cf8b0_36 (xs : List Entry) :
    review check_4a578a5cf8b0_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a578a5cf8b0_36 x :=
  witness _ _
example : tests check_4a578a5cf8b0_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《漯河市黑臭水体防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e25b8246f7f
原文节选
第十五条（节选）　乡（镇）人民政府、街道办事处应当定期组织对坑塘、沟渠等进行清淤、疏浚，防治水体内源污染。
乡镇和街道职责
-/
def check_eef22d6a95b2_15 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "定期组织对坑塘、沟渠等进行清淤、疏浚，防治水体内源污染", false⟩
theorem rule_eef22d6a95b2_15 (xs : List Entry) :
    review check_eef22d6a95b2_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eef22d6a95b2_15 x :=
  witness _ _
example : tests check_eef22d6a95b2_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
