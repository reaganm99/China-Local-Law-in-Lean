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

/- 《泰州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967be706871d6f
原文节选
第九条（节选）　本市各级人民政府应当完善投资项目服务推进机制，强化跟踪服务，及时协调解决投资项目建设中的重大问题，为企业提供全流程服务保障。
各级职责
-/
def check_b18b82cdcd80_9 : Rule := ⟨.localLevels, "本市各级人民政府", "完善投资项目服务推进机制，强化跟踪服务，及时协调解决投资项目建设中的重大问题，为企业提供全流程服务保障", false⟩
theorem rule_b18b82cdcd80_9 (xs : List Entry) :
    review check_b18b82cdcd80_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b18b82cdcd80_9 x :=
  witness _ _
example : tests check_b18b82cdcd80_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第三条（节选）　村民委员会、居民委员会应当协助和配合乡镇人民政府、街道办事处做好住宅物业管理相关工作。
村居委员会职责
-/
def check_c919c7221288_3 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助和配合乡镇人民政府、街道办事处做好住宅物业管理相关工作", false⟩
theorem rule_c919c7221288_3 (xs : List Entry) :
    review check_c919c7221288_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c919c7221288_3 x :=
  witness _ _
example : tests check_c919c7221288_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当将全民健身工作纳入基层公共文化服务体系，明确负责全民健身工作的机构或者人员，组织开展本辖区内的全民健身活动，指导、支持村（居）民委员会开展全民健身活动。
乡镇和街道职责
-/
def check_213cdfb1590b_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将全民健身工作纳入基层公共文化服务体系，明确负责全民健身工作的机构或者人员，组织开展本辖区内的全民健身活动，指导、支持村（居）民委员会开展全民健身活动", false⟩
theorem rule_213cdfb1590b_4 (xs : List Entry) :
    review check_213cdfb1590b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_213cdfb1590b_4 x :=
  witness _ _
example : tests check_213cdfb1590b_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第七条（节选）　本市各级人民政府应当采取措施为未成年人、妇女、老年人、残疾人安全参加全民健身活动提供便利和保障。
各级职责
-/
def check_213cdfb1590b_7 : Rule := ⟨.localLevels, "本市各级人民政府", "采取措施为未成年人、妇女、老年人、残疾人安全参加全民健身活动提供便利和保障", false⟩
theorem rule_213cdfb1590b_7 (xs : List Entry) :
    review check_213cdfb1590b_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_213cdfb1590b_7 x :=
  witness _ _
example : tests check_213cdfb1590b_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018585396669132e
原文节选
第三十一条（节选）　任何组织或者个人不得利用全民健身活动从事宣扬封建迷信、违背社会公德、扰乱公共秩序、损害公民身心健康的活动。
普遍禁止
-/
def check_213cdfb1590b_31 : Rule := ⟨.publicActors, "任何组织或者个人", "利用全民健身活动从事宣扬封建迷信、违背社会公德、扰乱公共秩序、损害公民身心健康的活动", true⟩
theorem rule_213cdfb1590b_31 (xs : List Entry) :
    review check_213cdfb1590b_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_213cdfb1590b_31 x :=
  witness _ _
example : tests check_213cdfb1590b_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73968b770412
原文节选
第四条（节选）　村民委员会、居民委员会应当发挥基层群众性自治组织功能和优势，协助做好养老服务工作。
村居委员会职责
-/
def check_7ba8c41acfe3_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众性自治组织功能和优势，协助做好养老服务工作", false⟩
theorem rule_7ba8c41acfe3_4 (xs : List Entry) :
    review check_7ba8c41acfe3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7ba8c41acfe3_4 x :=
  witness _ _
example : tests check_7ba8c41acfe3_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第三十七条（节选）　任何单位和个人不得擅自设置、移动、遮挡、涂改或者损毁保护标志和标识。
普遍禁止
-/
def check_906544868dc1_37 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、遮挡、涂改或者损毁保护标志和标识", true⟩
theorem rule_906544868dc1_37 (xs : List Entry) :
    review check_906544868dc1_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_906544868dc1_37 x :=
  witness _ _
example : tests check_906544868dc1_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市垛田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19a98a5a27f00
原文节选
第十一条（节选）　任何单位和个人不得涂改、损毁、掩盖或者擅自移动垛田保护界桩和标识牌。
普遍禁止
-/
def check_3da8cfe813da_11 : Rule := ⟨.publicActors, "任何单位和个人", "涂改、损毁、掩盖或者擅自移动垛田保护界桩和标识牌", true⟩
theorem rule_3da8cfe813da_11 (xs : List Entry) :
    review check_3da8cfe813da_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3da8cfe813da_11 x :=
  witness _ _
example : tests check_3da8cfe813da_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助住房和城乡建设部门、相关行政管理部门做好本辖区内房屋安全监督管理工作。
乡镇和街道职责
-/
def check_37e02e8eeca7_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助住房和城乡建设部门、相关行政管理部门做好本辖区内房屋安全监督管理工作", false⟩
theorem rule_37e02e8eeca7_5 (xs : List Entry) :
    review check_37e02e8eeca7_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_37e02e8eeca7_5 x :=
  witness _ _
example : tests check_37e02e8eeca7_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第二十四条（节选）　乡镇人民政府、街道办事处应当根据需要组织紧急处置。
乡镇和街道职责
-/
def check_37e02e8eeca7_24 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据需要组织紧急处置", false⟩
theorem rule_37e02e8eeca7_24 (xs : List Entry) :
    review check_37e02e8eeca7_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_37e02e8eeca7_24 x :=
  witness _ _
example : tests check_37e02e8eeca7_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce81320e79
原文节选
第二十五条（节选）　乡镇人民政府、街道办事处应当督促房屋安全责任人治理危险房屋。
乡镇和街道职责
-/
def check_37e02e8eeca7_25 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "督促房屋安全责任人治理危险房屋", false⟩
theorem rule_37e02e8eeca7_25 (xs : List Entry) :
    review check_37e02e8eeca7_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_37e02e8eeca7_25 x :=
  witness _ _
example : tests check_37e02e8eeca7_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照市、县级市（区）人民政府要求，做好本辖区内文明行为规范与倡导工作。
乡镇和街道职责
-/
def check_d81e3b84bb66_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照市、县级市（区）人民政府要求，做好本辖区内文明行为规范与倡导工作", false⟩
theorem rule_d81e3b84bb66_4 (xs : List Entry) :
    review check_d81e3b84bb66_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d81e3b84bb66_4 x :=
  witness _ _
example : tests check_d81e3b84bb66_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第四十条（节选）　乡镇人民政府、街道办事处应当保护历史文化风貌，优化人居环境，完善基层公共服务，加强矛盾纠纷调解，并指导所属村民委员会、居民委员会的文明行为规范与倡导工作。
乡镇和街道职责
-/
def check_d81e3b84bb66_40 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "保护历史文化风貌，优化人居环境，完善基层公共服务，加强矛盾纠纷调解，并指导所属村民委员会、居民委员会的文明行为规范与倡导工作", false⟩
theorem rule_d81e3b84bb66_40 (xs : List Entry) :
    review check_d81e3b84bb66_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d81e3b84bb66_40 x :=
  witness _ _
example : tests check_d81e3b84bb66_40 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第四十一条（节选）　村民委员会、居民委员会应当通过完善村规民约、居民公约，倡导诚实守信、崇德向善、邻里守望，培育低碳、环保、健康、文明的生活方式，开展移风易俗和文明社区、文明村庄、文明家庭创建活动。
村居委员会职责
-/
def check_d81e3b84bb66_41 : Rule := ⟨.committees, "村民委员会、居民委员会", "通过完善村规民约、居民公约，倡导诚实守信、崇德向善、邻里守望，培育低碳、环保、健康、文明的生活方式，开展移风易俗和文明社区、文明村庄、文明家庭创建活动", false⟩
theorem rule_d81e3b84bb66_41 (xs : List Entry) :
    review check_d81e3b84bb66_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d81e3b84bb66_41 x :=
  witness _ _
example : tests check_d81e3b84bb66_41 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当协助做好本辖区内的标准化工作。
乡镇和街道职责
-/
def check_8b345bf64c37_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助做好本辖区内的标准化工作", false⟩
theorem rule_8b345bf64c37_4 (xs : List Entry) :
    review check_8b345bf64c37_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b345bf64c37_4 x :=
  witness _ _
example : tests check_8b345bf64c37_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第七条（节选）　各级人民政府及有关部门应当加强水环境保护的宣传和相关法律、法规的普及工作，鼓励和支持公民、法人和其他组织参与水环境保护工作。
各级职责
-/
def check_91529792f64c_7 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "加强水环境保护的宣传和相关法律、法规的普及工作，鼓励和支持公民、法人和其他组织参与水环境保护工作", false⟩
theorem rule_91529792f64c_7 (xs : List Entry) :
    review check_91529792f64c_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91529792f64c_7 x :=
  witness _ _
example : tests check_91529792f64c_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当加强组织协调，统筹安排资金，做好本管辖区域内河长制工作实施和河湖治理管护工作。
乡镇和街道职责
-/
def check_4aee7ae41467_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强组织协调，统筹安排资金，做好本管辖区域内河长制工作实施和河湖治理管护工作", false⟩
theorem rule_4aee7ae41467_5 (xs : List Entry) :
    review check_4aee7ae41467_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4aee7ae41467_5 x :=
  witness _ _
example : tests check_4aee7ae41467_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《泰州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb3df3b8439f
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当设立或者明确消防安全管理机构，确定专人负责消防工作，落实消防安全网格化管理要求和保障措施。
乡镇和街道职责
-/
def check_4aaa91f4290a_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "设立或者明确消防安全管理机构，确定专人负责消防工作，落实消防安全网格化管理要求和保障措施", false⟩
theorem rule_4aaa91f4290a_7 (xs : List Entry) :
    review check_4aaa91f4290a_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4aaa91f4290a_7 x :=
  witness _ _
example : tests check_4aaa91f4290a_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
