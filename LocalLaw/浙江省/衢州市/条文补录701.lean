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

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第十五条（节选）　乡（镇）人民政府、街道办事处应当结合建房村民的家庭人口、年龄、婚姻状况、人均住房面积、房屋现状、宅基地管理情况等因素，制定相对稳定的宅基地分配规则。
乡镇和街道职责
-/
def check_b7005fb61a04_15 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "结合建房村民的家庭人口、年龄、婚姻状况、人均住房面积、房屋现状、宅基地管理情况等因素，制定相对稳定的宅基地分配规则", false⟩
theorem rule_b7005fb61a04_15 (xs : List Entry) :
    review check_b7005fb61a04_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7005fb61a04_15 x :=
  witness _ _
example : tests check_b7005fb61a04_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第三十一条（节选）　乡（镇）人民政府、街道办事处应当会同农业农村、自然资源和规划等主管部门派出工作人员在农村住房建设定位放线、基槽验线、施工过程、竣工验收时到场并形成记录。
乡镇和街道职责
-/
def check_b7005fb61a04_31 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "会同农业农村、自然资源和规划等主管部门派出工作人员在农村住房建设定位放线、基槽验线、施工过程、竣工验收时到场并形成记录", false⟩
theorem rule_b7005fb61a04_31 (xs : List Entry) :
    review check_b7005fb61a04_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7005fb61a04_31 x :=
  witness _ _
example : tests check_b7005fb61a04_31 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衢州市南孔文化传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ef8a39cf5b67
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处应当根据当地社会生活和文化特点，以喜闻乐见的形式因地制宜开展南孔文化宣传。
乡镇和街道职责
-/
def check_a7216d840af1_32 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据当地社会生活和文化特点，以喜闻乐见的形式因地制宜开展南孔文化宣传", false⟩
theorem rule_a7216d840af1_32 (xs : List Entry) :
    review check_a7216d840af1_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a7216d840af1_32 x :=
  witness _ _
example : tests check_a7216d840af1_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第二十二条（节选）　任何组织和个人不得擅自设置、移动、涂改或者毁损保护标志牌。
普遍禁止
-/
def check_4b0f51f78fb4_22 : Rule := ⟨.publicActors, "任何组织和个人", "擅自设置、移动、涂改或者毁损保护标志牌", true⟩
theorem rule_4b0f51f78fb4_22 (xs : List Entry) :
    review check_4b0f51f78fb4_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4b0f51f78fb4_22 x :=
  witness _ _
example : tests check_4b0f51f78fb4_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衢州市围棋发展振兴条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9e33baa1439
原文节选
第十条（节选）　任何组织和个人不得损毁烂柯围棋文物、历史建筑和文化古迹。
普遍禁止
-/
def check_1c458dddcc82_10 : Rule := ⟨.publicActors, "任何组织和个人", "损毁烂柯围棋文物、历史建筑和文化古迹", true⟩
theorem rule_1c458dddcc82_10 (xs : List Entry) :
    review check_1c458dddcc82_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c458dddcc82_10 x :=
  witness _ _
example : tests check_1c458dddcc82_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衢州市国际花园城市促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cd8b45dde729b
原文节选
第四十三条（节选）　任何单位和个人不得妨碍他人使用新能源公共充电设施。
普遍禁止
-/
def check_6479b605db2b_43 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍他人使用新能源公共充电设施", true⟩
theorem rule_6479b605db2b_43 (xs : List Entry) :
    review check_6479b605db2b_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6479b605db2b_43 x :=
  witness _ _
example : tests check_6479b605db2b_43 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第六条（节选）　村（居）民委员会应当协助乡（镇）人民政府、街道办事处开展城乡网格化服务管理工作，配合联村（社区）服务团队开展相关服务，发动和组织村（居）民参与城乡网格化服务管理工作。
村居委员会职责
-/
def check_5846782de0c8_6 : Rule := ⟨.committees, "村（居）民委员会", "协助乡（镇）人民政府、街道办事处开展城乡网格化服务管理工作，配合联村（社区）服务团队开展相关服务，发动和组织村（居）民参与城乡网格化服务管理工作", false⟩
theorem rule_5846782de0c8_6 (xs : List Entry) :
    review check_5846782de0c8_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5846782de0c8_6 x :=
  witness _ _
example : tests check_5846782de0c8_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第十四条（节选）　乡（镇）人民政府和街道办事处应当在村（居）民主要活动场所公布网格名称、区域范围和网格长、专职网格员、兼职网格员、网格指导员的姓名以及联系电话等基本情况。
乡镇和街道职责
-/
def check_5846782de0c8_14 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "在村（居）民主要活动场所公布网格名称、区域范围和网格长、专职网格员、兼职网格员、网格指导员的姓名以及联系电话等基本情况", false⟩
theorem rule_5846782de0c8_14 (xs : List Entry) :
    review check_5846782de0c8_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5846782de0c8_14 x :=
  witness _ _
example : tests check_5846782de0c8_14 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第二十三条（节选）　乡（镇）人民政府、街道办事处应当制定城乡网格化服务管理工作考核细则，实行绩效考核。
乡镇和街道职责
-/
def check_5846782de0c8_23 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "制定城乡网格化服务管理工作考核细则，实行绩效考核", false⟩
theorem rule_5846782de0c8_23 (xs : List Entry) :
    review check_5846782de0c8_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5846782de0c8_23 x :=
  witness _ _
example : tests check_5846782de0c8_23 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第十二条（节选）　乡（镇）人民政府、街道办事处应当根据实际需要至少配置一个居家养老服务中心，单个建筑面积不少于五百平方米。
乡镇和街道职责
-/
def check_e7d352b9b692_12 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据实际需要至少配置一个居家养老服务中心，单个建筑面积不少于五百平方米", false⟩
theorem rule_e7d352b9b692_12 (xs : List Entry) :
    review check_e7d352b9b692_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7d352b9b692_12 x :=
  witness _ _
example : tests check_e7d352b9b692_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衢州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a215b0772155d0
原文节选
第五条（节选）　村（居）民委员会应当协助做好文明行为促进工作。
村居委员会职责
-/
def check_96feec3a0e45_5 : Rule := ⟨.committees, "村（居）民委员会", "协助做好文明行为促进工作", false⟩
theorem rule_96feec3a0e45_5 (xs : List Entry) :
    review check_96feec3a0e45_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_96feec3a0e45_5 x :=
  witness _ _
example : tests check_96feec3a0e45_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衢州市残疾人社会服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01949253f434286e
原文节选
第二十条（节选）　乡镇人民政府、街道办事处应当在所辖区域内至少建立一家符合标准的残疾人之家，为劳动年龄段的智力、精神（稳定期）残疾人及其他重度残疾人提供日间生活照料、技能培训、康复服务、文体服务和辅助性就业等服务。
乡镇和街道职责
-/
def check_fd92070b0ad0_20 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在所辖区域内至少建立一家符合标准的残疾人之家，为劳动年龄段的智力、精神（稳定期）残疾人及其他重度残疾人提供日间生活照料、技能培训、康复服务、文体服务和辅助性就业等服务", false⟩
theorem rule_fd92070b0ad0_20 (xs : List Entry) :
    review check_fd92070b0ad0_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd92070b0ad0_20 x :=
  witness _ _
example : tests check_fd92070b0ad0_20 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衢州市烟花爆竹经营燃放管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b0bdee1fc8
原文节选
第六条（节选）　任何单位和个人不得破坏、损坏警示标志。
普遍禁止
-/
def check_b17fc38c2c0d_6 : Rule := ⟨.publicActors, "任何单位和个人", "破坏、损坏警示标志", true⟩
theorem rule_b17fc38c2c0d_6 (xs : List Entry) :
    review check_b17fc38c2c0d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b17fc38c2c0d_6 x :=
  witness _ _
example : tests check_b17fc38c2c0d_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衢州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683bef7f0809a5
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当加强对本辖区内电梯安全状况的监督检查，协助有关部门依法履行电梯安全监督管理职责。
乡镇和街道职责
-/
def check_3bfcc3faa787_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强对本辖区内电梯安全状况的监督检查，协助有关部门依法履行电梯安全监督管理职责", false⟩
theorem rule_3bfcc3faa787_3 (xs : List Entry) :
    review check_3bfcc3faa787_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3bfcc3faa787_3 x :=
  witness _ _
example : tests check_3bfcc3faa787_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当组织协调本辖区内公安派出所、司法所、村（居）民委员会和人民调解组织等，开展矛盾纠纷预防、排查和化解工作。
乡镇和街道职责
-/
def check_f84fb5fab109_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织协调本辖区内公安派出所、司法所、村（居）民委员会和人民调解组织等，开展矛盾纠纷预防、排查和化解工作", false⟩
theorem rule_f84fb5fab109_5 (xs : List Entry) :
    review check_f84fb5fab109_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f84fb5fab109_5 x :=
  witness _ _
example : tests check_f84fb5fab109_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第十三条（节选）　乡（镇）人民政府、街道办事处应当为村、社区提供合法性审查指导服务。
乡镇和街道职责
-/
def check_f84fb5fab109_13 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "为村、社区提供合法性审查指导服务", false⟩
theorem rule_f84fb5fab109_13 (xs : List Entry) :
    review check_f84fb5fab109_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f84fb5fab109_13 x :=
  witness _ _
example : tests check_f84fb5fab109_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《衢州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b92032ded4b5e
原文节选
第十九条（节选）　乡（镇）人民政府、街道办事处应当发挥矛盾纠纷受理平台统筹作用，依法及时、就地化解矛盾纠纷。
乡镇和街道职责
-/
def check_f84fb5fab109_19 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "发挥矛盾纠纷受理平台统筹作用，依法及时、就地化解矛盾纠纷", false⟩
theorem rule_f84fb5fab109_19 (xs : List Entry) :
    review check_f84fb5fab109_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f84fb5fab109_19 x :=
  witness _ _
example : tests check_f84fb5fab109_19 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
