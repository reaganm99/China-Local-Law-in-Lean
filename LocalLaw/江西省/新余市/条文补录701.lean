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

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第二十一条（节选）　任何单位和个人不得损毁、涂改或者擅自移动保护区界碑、界桩、警示标志、隔离防护设施和视频监控设备。
普遍禁止
-/
def check_2b5c4e9dd3b9_21 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动保护区界碑、界桩、警示标志、隔离防护设施和视频监控设备", true⟩
theorem rule_2b5c4e9dd3b9_21 (xs : List Entry) :
    review check_2b5c4e9dd3b9_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2b5c4e9dd3b9_21 x :=
  witness _ _
example : tests check_2b5c4e9dd3b9_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当组织协调村（居）民委员会，采取必要措施，做好本辖区内流浪犬的管控和处置，防止疫病传播。
乡镇和街道职责
-/
def check_c14790ea3bc6_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织协调村（居）民委员会，采取必要措施，做好本辖区内流浪犬的管控和处置，防止疫病传播", false⟩
theorem rule_c14790ea3bc6_5 (xs : List Entry) :
    review check_c14790ea3bc6_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c14790ea3bc6_5 x :=
  witness _ _
example : tests check_c14790ea3bc6_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第十九条（节选）　任何单位和个人不得损毁、擅自移动地理界标、警示标志、隔离防护设施和视频监控设施。
普遍禁止
-/
def check_44f06a5d86ea_19 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、擅自移动地理界标、警示标志、隔离防护设施和视频监控设施", true⟩
theorem rule_44f06a5d86ea_19 (xs : List Entry) :
    review check_44f06a5d86ea_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44f06a5d86ea_19 x :=
  witness _ _
example : tests check_44f06a5d86ea_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第二十七条（节选）　村（居）民委员会应当协助乡镇人民政府、街道办事处开展孔目江水体清洁等活动。
村居委员会职责
-/
def check_44f06a5d86ea_27 : Rule := ⟨.committees, "村（居）民委员会", "协助乡镇人民政府、街道办事处开展孔目江水体清洁等活动", false⟩
theorem rule_44f06a5d86ea_27 (xs : List Entry) :
    review check_44f06a5d86ea_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44f06a5d86ea_27 x :=
  witness _ _
example : tests check_44f06a5d86ea_27 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_67b52c40a270_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内的文明行为促进工作", false⟩
theorem rule_67b52c40a270_5 (xs : List Entry) :
    review check_67b52c40a270_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67b52c40a270_5 x :=
  witness _ _
example : tests check_67b52c40a270_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文节选
第二十一条（节选）　乡（镇）人民政府、街道办事处应当优化人居环境，完善基层公共服务，加强矛盾纠纷调解，并指导所辖村（居）民委员会的文明行为促进工作。
乡镇和街道职责
-/
def check_67b52c40a270_21 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "优化人居环境，完善基层公共服务，加强矛盾纠纷调解，并指导所辖村（居）民委员会的文明行为促进工作", false⟩
theorem rule_67b52c40a270_21 (xs : List Entry) :
    review check_67b52c40a270_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67b52c40a270_21 x :=
  witness _ _
example : tests check_67b52c40a270_21 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当负责本辖区的爱国卫生工作，确定专职或者兼职人员。
乡镇和街道职责
-/
def check_433548f44201_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "负责本辖区的爱国卫生工作，确定专职或者兼职人员", false⟩
theorem rule_433548f44201_11 (xs : List Entry) :
    review check_433548f44201_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_433548f44201_11 x :=
  witness _ _
example : tests check_433548f44201_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文节选
第五条（节选）　乡镇人民政府和街道办事处应当协助环境保护、农业主管部门以及其他有关部门做好本行政区域的畜禽养殖污染防治工作。
乡镇和街道职责
-/
def check_bbfb52fcf1b7_5 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "协助环境保护、农业主管部门以及其他有关部门做好本行政区域的畜禽养殖污染防治工作", false⟩
theorem rule_bbfb52fcf1b7_5 (xs : List Entry) :
    review check_bbfb52fcf1b7_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bbfb52fcf1b7_5 x :=
  witness _ _
example : tests check_bbfb52fcf1b7_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当组织实施本辖区内颐养之家工作。
乡镇和街道职责
-/
def check_0ea7872f2569_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织实施本辖区内颐养之家工作", false⟩
theorem rule_0ea7872f2569_5 (xs : List Entry) :
    review check_0ea7872f2569_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ea7872f2569_5 x :=
  witness _ _
example : tests check_0ea7872f2569_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
