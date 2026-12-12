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

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文节选
第八条（节选）　各级人民政府、村民委员会应当加强农村环境卫生的宣传教育，倡导绿色低碳、科学健康的生活方式，普及农村环境卫生法律法规，增强公众参与农村环境卫生工作意识和守法意识。
各级职责
-/
def check_88a5f9195744_8 : Rule := ⟨.localLevels, "各级人民政府、村民委员会", "加强农村环境卫生的宣传教育，倡导绿色低碳、科学健康的生活方式，普及农村环境卫生法律法规，增强公众参与农村环境卫生工作意识和守法意识", false⟩
theorem rule_88a5f9195744_8 (xs : List Entry) :
    review check_88a5f9195744_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88a5f9195744_8 x :=
  witness _ _
example : tests check_88a5f9195744_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第七条（节选）　任何单位和个人都应当遵守经依法批准并公布的城乡规划。
普遍义务
-/
def check_74a9f6ad62ef_7 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守经依法批准并公布的城乡规划", false⟩
theorem rule_74a9f6ad62ef_7 (xs : List Entry) :
    review check_74a9f6ad62ef_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_74a9f6ad62ef_7 x :=
  witness _ _
example : tests check_74a9f6ad62ef_7 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第二十八条（节选）　任何单位和个人不得损坏、挪用或者擅自拆除、停用消防水鹤。
普遍禁止
-/
def check_5631913bfe46_28 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、挪用或者擅自拆除、停用消防水鹤", true⟩
theorem rule_5631913bfe46_28 (xs : List Entry) :
    review check_5631913bfe46_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5631913bfe46_28 x :=
  witness _ _
example : tests check_5631913bfe46_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第三十九条（节选）　任何单位或者个人不得阻止或者妨碍供水单位查看、检定或者更换计量器具。
普遍禁止
-/
def check_5631913bfe46_39 : Rule := ⟨.publicActors, "任何单位或者个人", "阻止或者妨碍供水单位查看、检定或者更换计量器具", true⟩
theorem rule_5631913bfe46_39 (xs : List Entry) :
    review check_5631913bfe46_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5631913bfe46_39 x :=
  witness _ _
example : tests check_5631913bfe46_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈尔滨市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c8f585dbb
原文节选
第二十五条（节选）　社区居民委员会、村民委员会应当依法做好家庭矛盾疏导和调解工作，预防家庭暴力的发生。
村居委员会职责
-/
def check_7cb2c352e524_25 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "依法做好家庭矛盾疏导和调解工作，预防家庭暴力的发生", false⟩
theorem rule_7cb2c352e524_25 (xs : List Entry) :
    review check_7cb2c352e524_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7cb2c352e524_25 x :=
  witness _ _
example : tests check_7cb2c352e524_25 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当支持本辖区学生身心健康促进工作。
乡镇和街道职责
-/
def check_a8eb9c3d8121_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "支持本辖区学生身心健康促进工作", false⟩
theorem rule_a8eb9c3d8121_4 (xs : List Entry) :
    review check_a8eb9c3d8121_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8eb9c3d8121_4 x :=
  witness _ _
example : tests check_a8eb9c3d8121_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第二十一条（节选）　任何单位和个人不得侵占、损毁学校体育设施。
普遍禁止
-/
def check_a8eb9c3d8121_21 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、损毁学校体育设施", true⟩
theorem rule_a8eb9c3d8121_21 (xs : List Entry) :
    review check_a8eb9c3d8121_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8eb9c3d8121_21 x :=
  witness _ _
example : tests check_a8eb9c3d8121_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第五条（节选）　社区居民委员会、村民委员会应当在街道办事处、乡（镇）人民政府指导下，依托居家养老服务设施具体负责组织开展居家养老服务工作。
村居委员会职责
-/
def check_4e8c88a4fc02_5 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "在街道办事处、乡（镇）人民政府指导下，依托居家养老服务设施具体负责组织开展居家养老服务工作", false⟩
theorem rule_4e8c88a4fc02_5 (xs : List Entry) :
    review check_4e8c88a4fc02_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4e8c88a4fc02_5 x :=
  witness _ _
example : tests check_4e8c88a4fc02_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈尔滨市建筑市场管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287596b2337c
原文节选
第六条（节选）　任何组织和个人不得干预建设项目审批。
普遍禁止
-/
def check_8b7cb6ae18ec_6 : Rule := ⟨.publicActors, "任何组织和个人", "干预建设项目审批", true⟩
theorem rule_8b7cb6ae18ec_6 (xs : List Entry) :
    review check_8b7cb6ae18ec_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b7cb6ae18ec_6 x :=
  witness _ _
example : tests check_8b7cb6ae18ec_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈尔滨市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01736f0d997d0189
原文节选
第五条（节选）　居民委员会、村民委员会应当协助相关单位开展文明行为促进工作。
村居委员会职责
-/
def check_0f638236db51_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助相关单位开展文明行为促进工作", false⟩
theorem rule_0f638236db51_5 (xs : List Entry) :
    review check_0f638236db51_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f638236db51_5 x :=
  witness _ _
example : tests check_0f638236db51_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第二十八条（节选）　任何单位和个人不得挪用、挤占和截留。
普遍禁止
-/
def check_1011717703fe_28 : Rule := ⟨.publicActors, "任何单位和个人", "挪用、挤占和截留", true⟩
theorem rule_1011717703fe_28 (xs : List Entry) :
    review check_1011717703fe_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1011717703fe_28 x :=
  witness _ _
example : tests check_1011717703fe_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第七条（节选）　社区居民委员会、村民委员会应当协助街道办事处、乡镇人民政府做好宣传、动员工作，组织、指导居民分类投放生活垃圾。
村居委员会职责
-/
def check_c24cfc0948b1_7 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "协助街道办事处、乡镇人民政府做好宣传、动员工作，组织、指导居民分类投放生活垃圾", false⟩
theorem rule_c24cfc0948b1_7 (xs : List Entry) :
    review check_c24cfc0948b1_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c24cfc0948b1_7 x :=
  witness _ _
example : tests check_c24cfc0948b1_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当配合气象主管机构和有关主管部门做好雷电灾害防御工作。
乡镇和街道职责
-/
def check_3f0691cf53a6_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合气象主管机构和有关主管部门做好雷电灾害防御工作", false⟩
theorem rule_3f0691cf53a6_6 (xs : List Entry) :
    review check_3f0691cf53a6_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3f0691cf53a6_6 x :=
  witness _ _
example : tests check_3f0691cf53a6_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
