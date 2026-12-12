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

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第十条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_1cb0576e86c9_10 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_1cb0576e86c9_10 (xs : List Entry) :
    review check_1cb0576e86c9_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1cb0576e86c9_10 x :=
  witness _ _
example : tests check_1cb0576e86c9_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第十七条（节选）　任何单位和个人不得违反矿山生态修复方案开采土石料。
普遍禁止
-/
def check_01f1c77c94f8_17 : Rule := ⟨.publicActors, "任何单位和个人", "违反矿山生态修复方案开采土石料", true⟩
theorem rule_01f1c77c94f8_17 (xs : List Entry) :
    review check_01f1c77c94f8_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01f1c77c94f8_17 x :=
  witness _ _
example : tests check_01f1c77c94f8_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新乡市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acd7c7905ae7
原文节选
第十条（节选）　任何单位和个人不得砍伐古树后备资源。
普遍禁止
-/
def check_41c80db29a2b_10 : Rule := ⟨.publicActors, "任何单位和个人", "砍伐古树后备资源", true⟩
theorem rule_41c80db29a2b_10 (xs : List Entry) :
    review check_41c80db29a2b_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41c80db29a2b_10 x :=
  witness _ _
example : tests check_41c80db29a2b_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第十六条（节选）　任何单位和个人不得擅自占用城市道路以及桥梁、地下通道、广场等公共场所从事经营活动。
普遍禁止
-/
def check_c7acdcf67786_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用城市道路以及桥梁、地下通道、广场等公共场所从事经营活动", true⟩
theorem rule_c7acdcf67786_16 (xs : List Entry) :
    review check_c7acdcf67786_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7acdcf67786_16 x :=
  witness _ _
example : tests check_c7acdcf67786_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第二十条（节选）　任何单位和个人不得设置地桩、地锁以及放置其他障碍物圈占道路、公共场地。
普遍禁止
-/
def check_c7acdcf67786_20 : Rule := ⟨.publicActors, "任何单位和个人", "设置地桩、地锁以及放置其他障碍物圈占道路、公共场地", true⟩
theorem rule_c7acdcf67786_20 (xs : List Entry) :
    review check_c7acdcf67786_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7acdcf67786_20 x :=
  witness _ _
example : tests check_c7acdcf67786_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第三十七条（节选）　任何单位和个人不得擅自销售、使用、处置未经无害化处理的粪便。
普遍禁止
-/
def check_c7acdcf67786_37 : Rule := ⟨.publicActors, "任何单位和个人", "擅自销售、使用、处置未经无害化处理的粪便", true⟩
theorem rule_c7acdcf67786_37 (xs : List Entry) :
    review check_c7acdcf67786_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7acdcf67786_37 x :=
  witness _ _
example : tests check_c7acdcf67786_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第三十九条（节选）　任何单位和个人不得将落叶、纸屑、尘土等垃圾扫入下水道、绿地和河沟内。
普遍禁止
-/
def check_c7acdcf67786_39 : Rule := ⟨.publicActors, "任何单位和个人", "将落叶、纸屑、尘土等垃圾扫入下水道、绿地和河沟内", true⟩
theorem rule_c7acdcf67786_39 (xs : List Entry) :
    review check_c7acdcf67786_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7acdcf67786_39 x :=
  witness _ _
example : tests check_c7acdcf67786_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当在县（市）、区人民政府有关部门指导下，做好本辖区建筑垃圾日常管理工作。
乡镇和街道职责
-/
def check_fc7c392e9bd1_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在县（市）、区人民政府有关部门指导下，做好本辖区建筑垃圾日常管理工作", false⟩
theorem rule_fc7c392e9bd1_3 (xs : List Entry) :
    review check_fc7c392e9bd1_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc7c392e9bd1_3 x :=
  witness _ _
example : tests check_fc7c392e9bd1_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当在城市管理主管部门指导下，按照方便居民和利于保洁的原则，组织村（居）民委员会、物业服务企业设置围蔽的临时堆放点并及时清运。
乡镇和街道职责
-/
def check_fc7c392e9bd1_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在城市管理主管部门指导下，按照方便居民和利于保洁的原则，组织村（居）民委员会、物业服务企业设置围蔽的临时堆放点并及时清运", false⟩
theorem rule_fc7c392e9bd1_11 (xs : List Entry) :
    review check_fc7c392e9bd1_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc7c392e9bd1_11 x :=
  witness _ _
example : tests check_fc7c392e9bd1_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第三十八条（节选）　乡镇人民政府、街道办事处应当安排专职或者兼职绿化管理人员，监督指导村民委员会、居民委员会共同做好城市绿化管理工作。
乡镇和街道职责
-/
def check_bb090d543ca6_38 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "安排专职或者兼职绿化管理人员，监督指导村民委员会、居民委员会共同做好城市绿化管理工作", false⟩
theorem rule_bb090d543ca6_38 (xs : List Entry) :
    review check_bb090d543ca6_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bb090d543ca6_38 x :=
  witness _ _
example : tests check_bb090d543ca6_38 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当在县（市、区）人民政府领导及其有关部门的指导下，根据本辖区的实际，组织开展大气污染防治工作。
乡镇和街道职责
-/
def check_91996095d3f3_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "在县（市、区）人民政府领导及其有关部门的指导下，根据本辖区的实际，组织开展大气污染防治工作", false⟩
theorem rule_91996095d3f3_4 (xs : List Entry) :
    review check_91996095d3f3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91996095d3f3_4 x :=
  witness _ _
example : tests check_91996095d3f3_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责分工做好本辖区内河道保护与管理的相关工作。
乡镇和街道职责
-/
def check_1804721f0bae_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责分工做好本辖区内河道保护与管理的相关工作", false⟩
theorem rule_1804721f0bae_4 (xs : List Entry) :
    review check_1804721f0bae_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1804721f0bae_4 x :=
  witness _ _
example : tests check_1804721f0bae_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第十七条（节选）　任何单位和个人不得擅自移动、损毁保护标志。
普遍禁止
-/
def check_1804721f0bae_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁保护标志", true⟩
theorem rule_1804721f0bae_17 (xs : List Entry) :
    review check_1804721f0bae_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1804721f0bae_17 x :=
  witness _ _
example : tests check_1804721f0bae_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当在村（居）民主要活动场所或者显著位置公示网格名称、区域范围和网格长、网格员的姓名、职责、联系方式、监督电话等基本信息，并及时更新。
乡镇和街道职责
-/
def check_b000c7a555cc_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在村（居）民主要活动场所或者显著位置公示网格名称、区域范围和网格长、网格员的姓名、职责、联系方式、监督电话等基本信息，并及时更新", false⟩
theorem rule_b000c7a555cc_11 (xs : List Entry) :
    review check_b000c7a555cc_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b000c7a555cc_11 x :=
  witness _ _
example : tests check_b000c7a555cc_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
