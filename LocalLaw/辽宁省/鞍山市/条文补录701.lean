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

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第十六条（节选）　任何单位和个人不得擅自移动或者损毁古树名木保护牌和保护设施。
普遍禁止
-/
def check_9f8125b16bc6_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者损毁古树名木保护牌和保护设施", true⟩
theorem rule_9f8125b16bc6_16 (xs : List Entry) :
    review check_9f8125b16bc6_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9f8125b16bc6_16 x :=
  witness _ _
example : tests check_9f8125b16bc6_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第八条（节选）　本市各级人民政府有关部门应当根据编制城乡规划的需要，及时予以提供。
各级职责
-/
def check_57c46b0142f8_8 : Rule := ⟨.localLevels, "本市各级人民政府有关部门", "根据编制城乡规划的需要，及时予以提供", false⟩
theorem rule_57c46b0142f8_8 (xs : List Entry) :
    review check_57c46b0142f8_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_57c46b0142f8_8 x :=
  witness _ _
example : tests check_57c46b0142f8_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第二十九条（节选）　任何单位和个人不得擅自改装、移动、覆盖、拆除、损坏、变卖共用供热设施及供热保护装置和供热安全警示识别标志。
普遍禁止
-/
def check_320040013689_29 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改装、移动、覆盖、拆除、损坏、变卖共用供热设施及供热保护装置和供热安全警示识别标志", true⟩
theorem rule_320040013689_29 (xs : List Entry) :
    review check_320040013689_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_320040013689_29 x :=
  witness _ _
example : tests check_320040013689_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第十四条（节选）　任何单位和个人不得伪造、涂改《公有住房租赁证》和《国有非住宅房产使用证》。
普遍禁止
-/
def check_0b7d940cc60a_14 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、涂改《公有住房租赁证》和《国有非住宅房产使用证》", true⟩
theorem rule_0b7d940cc60a_14 (xs : List Entry) :
    review check_0b7d940cc60a_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b7d940cc60a_14 x :=
  witness _ _
example : tests check_0b7d940cc60a_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助做好燃气管理相关工作。
乡镇和街道职责
-/
def check_8474f0cee302_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好燃气管理相关工作", false⟩
theorem rule_8474f0cee302_4 (xs : List Entry) :
    review check_8474f0cee302_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8474f0cee302_4 x :=
  witness _ _
example : tests check_8474f0cee302_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当鼓励和支持在本辖区内开展志愿服务活动。
乡镇和街道职责
-/
def check_984b0df7da74_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "鼓励和支持在本辖区内开展志愿服务活动", false⟩
theorem rule_984b0df7da74_4 (xs : List Entry) :
    review check_984b0df7da74_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_984b0df7da74_4 x :=
  witness _ _
example : tests check_984b0df7da74_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第二十条（节选）　任何单位和个人不得强行指派志愿服务组织或者强迫他人从事志愿服务。
普遍禁止
-/
def check_984b0df7da74_20 : Rule := ⟨.publicActors, "任何单位和个人", "强行指派志愿服务组织或者强迫他人从事志愿服务", true⟩
theorem rule_984b0df7da74_20 (xs : List Entry) :
    review check_984b0df7da74_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_984b0df7da74_20 x :=
  witness _ _
example : tests check_984b0df7da74_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第二十八条（节选）　乡镇人民政府、街道办事处应当围绕本辖区诉求反映集中的问题，组织村民委员会、居民委员会、企业事业单位、社会团体等，运用民主协商机制，推动基层社会主动治理。
乡镇和街道职责
-/
def check_91d11344c4e4_28 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "围绕本辖区诉求反映集中的问题，组织村民委员会、居民委员会、企业事业单位、社会团体等，运用民主协商机制，推动基层社会主动治理", false⟩
theorem rule_91d11344c4e4_28 (xs : List Entry) :
    review check_91d11344c4e4_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91d11344c4e4_28 x :=
  witness _ _
example : tests check_91d11344c4e4_28 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当将文明行为促进工作纳入工作日程，确定责任部门和专门人员，推进工作落实。
乡镇和街道职责
-/
def check_b1296230f444_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将文明行为促进工作纳入工作日程，确定责任部门和专门人员，推进工作落实", false⟩
theorem rule_b1296230f444_6 (xs : List Entry) :
    review check_b1296230f444_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b1296230f444_6 x :=
  witness _ _
example : tests check_b1296230f444_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当确定人员，协助气象主管机构、民政部门开展气象灾害防御知识宣传、应急联络、信息传递、灾害报告和灾情调查等工作。
乡镇和街道职责
-/
def check_7edc535ebdf6_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "确定人员，协助气象主管机构、民政部门开展气象灾害防御知识宣传、应急联络、信息传递、灾害报告和灾情调查等工作", false⟩
theorem rule_7edc535ebdf6_6 (xs : List Entry) :
    review check_7edc535ebdf6_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7edc535ebdf6_6 x :=
  witness _ _
example : tests check_7edc535ebdf6_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鞍山市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb73e73c5e
原文节选
第四十六条（节选）　任何组织或者个人不得虚报、冒领、贪污、挪用、截留科技专项资金。
普遍禁止
-/
def check_fa3276c16b72_46 : Rule := ⟨.publicActors, "任何组织或者个人", "虚报、冒领、贪污、挪用、截留科技专项资金", true⟩
theorem rule_fa3276c16b72_46 (xs : List Entry) :
    review check_fa3276c16b72_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa3276c16b72_46 x :=
  witness _ _
example : tests check_fa3276c16b72_46 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
