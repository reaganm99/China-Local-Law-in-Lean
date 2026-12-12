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

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当组织设立综合养老服务中心，负责整合各类资源，统筹、指导本辖区内村（社区）养老服务平台或者居家养老服务站点建设，开展全托、日托和上门服务等综合性养老服务。
乡镇和街道职责
-/
def check_f491f052fffd_18 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织设立综合养老服务中心，负责整合各类资源，统筹、指导本辖区内村（社区）养老服务平台或者居家养老服务站点建设，开展全托、日托和上门服务等综合性养老服务", false⟩
theorem rule_f491f052fffd_18 (xs : List Entry) :
    review check_f491f052fffd_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f491f052fffd_18 x :=
  witness _ _
example : tests check_f491f052fffd_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第十条（节选）　任何单位和个人不得擅自变更。
普遍禁止
-/
def check_2049b3595901_10 : Rule := ⟨.publicActors, "任何单位和个人", "擅自变更", true⟩
theorem rule_2049b3595901_10 (xs : List Entry) :
    review check_2049b3595901_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2049b3595901_10 x :=
  witness _ _
example : tests check_2049b3595901_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第三十九条（节选）　任何单位和个人不得损坏或者擅自改造、拆除经认定公布的历史建筑。
普遍禁止
-/
def check_2049b3595901_39 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自改造、拆除经认定公布的历史建筑", true⟩
theorem rule_2049b3595901_39 (xs : List Entry) :
    review check_2049b3595901_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2049b3595901_39 x :=
  witness _ _
example : tests check_2049b3595901_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第四十二条（节选）　任何单位和个人不得擅自移动、损坏保护设施和保护标牌。
普遍禁止
-/
def check_2049b3595901_42 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损坏保护设施和保护标牌", true⟩
theorem rule_2049b3595901_42 (xs : List Entry) :
    review check_2049b3595901_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2049b3595901_42 x :=
  witness _ _
example : tests check_2049b3595901_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第四条（节选）　村民委员会、居民委员会应当协助乡镇人民政府、街道办事处做好历史文化名城保护相关工作。
村居委员会职责
-/
def check_89a2459f3a48_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助乡镇人民政府、街道办事处做好历史文化名城保护相关工作", false⟩
theorem rule_89a2459f3a48_4 (xs : List Entry) :
    review check_89a2459f3a48_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_89a2459f3a48_4 x :=
  witness _ _
example : tests check_89a2459f3a48_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第四条（节选）　村（居）民委员会应当协助开展扬尘污染防治工作。
村居委员会职责
-/
def check_7915c59f7f4d_4 : Rule := ⟨.committees, "村（居）民委员会", "协助开展扬尘污染防治工作", false⟩
theorem rule_7915c59f7f4d_4 (xs : List Entry) :
    review check_7915c59f7f4d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7915c59f7f4d_4 x :=
  witness _ _
example : tests check_7915c59f7f4d_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当每年组织村（社区）开展一次以先期处置、疏散转移、自救互救等内容为重点的综合演练。
乡镇和街道职责
-/
def check_05738ec084b0_18 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "每年组织村（社区）开展一次以先期处置、疏散转移、自救互救等内容为重点的综合演练", false⟩
theorem rule_05738ec084b0_18 (xs : List Entry) :
    review check_05738ec084b0_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_05738ec084b0_18 x :=
  witness _ _
example : tests check_05738ec084b0_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第十九条（节选）　乡镇人民政府、街道办事处应当按照规定，整合辖区内基层警务人员、民兵、治安巡逻队员、企业应急救援人员等力量，组建基层应急救援队伍，承担防汛抢险救援相关任务。
乡镇和街道职责
-/
def check_05738ec084b0_19 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定，整合辖区内基层警务人员、民兵、治安巡逻队员、企业应急救援人员等力量，组建基层应急救援队伍，承担防汛抢险救援相关任务", false⟩
theorem rule_05738ec084b0_19 (xs : List Entry) :
    review check_05738ec084b0_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_05738ec084b0_19 x :=
  witness _ _
example : tests check_05738ec084b0_19 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第二十三条（节选）　乡镇人民政府、街道办事处应当设置防御物资储存点。
乡镇和街道职责
-/
def check_05738ec084b0_23 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "设置防御物资储存点", false⟩
theorem rule_05738ec084b0_23 (xs : List Entry) :
    review check_05738ec084b0_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_05738ec084b0_23 x :=
  witness _ _
example : tests check_05738ec084b0_23 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第二十七条（节选）　任何单位或者个人不得侵占、损毁或者擅自移动暴雨灾害监测设施。
普遍禁止
-/
def check_05738ec084b0_27 : Rule := ⟨.publicActors, "任何单位或者个人", "侵占、损毁或者擅自移动暴雨灾害监测设施", true⟩
theorem rule_05738ec084b0_27 (xs : List Entry) :
    review check_05738ec084b0_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_05738ec084b0_27 x :=
  witness _ _
example : tests check_05738ec084b0_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第三十五条（节选）　乡镇人民政府、街道办事处应当以村民委员会、居民委员会为单元，划分责任网格区，明确并公布暴雨灾害预警转移责任人。
乡镇和街道职责
-/
def check_05738ec084b0_35 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "以村民委员会、居民委员会为单元，划分责任网格区，明确并公布暴雨灾害预警转移责任人", false⟩
theorem rule_05738ec084b0_35 (xs : List Entry) :
    review check_05738ec084b0_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_05738ec084b0_35 x :=
  witness _ _
example : tests check_05738ec084b0_35 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当配合市、县（市、区）人民政府及其相关部门开展燃气安全宣传培训、隐患排查并及时上报燃气安全隐患，依法开展燃气安全事故应急处置工作。
乡镇和街道职责
-/
def check_bffdb70d1a41_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合市、县（市、区）人民政府及其相关部门开展燃气安全宣传培训、隐患排查并及时上报燃气安全隐患，依法开展燃气安全事故应急处置工作", false⟩
theorem rule_bffdb70d1a41_3 (xs : List Entry) :
    review check_bffdb70d1a41_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bffdb70d1a41_3 x :=
  witness _ _
example : tests check_bffdb70d1a41_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
