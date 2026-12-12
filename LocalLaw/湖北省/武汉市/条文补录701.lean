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

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第十九条（节选）　任何单位和个人不得在风景区内违法建设村（居）民住宅。
普遍禁止
-/
def check_423e666bec29_19 : Rule := ⟨.publicActors, "任何单位和个人", "在风景区内违法建设村（居）民住宅", true⟩
theorem rule_423e666bec29_19 (xs : List Entry) :
    review check_423e666bec29_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_423e666bec29_19 x :=
  witness _ _
example : tests check_423e666bec29_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第七条（节选）　任何单位和个人都应当维护学生的人身安全，支持政府和学校做好学校安全工作。
普遍义务
-/
def check_7833e3d77cd0_7 : Rule := ⟨.publicActors, "任何单位和个人都", "维护学生的人身安全，支持政府和学校做好学校安全工作", false⟩
theorem rule_7833e3d77cd0_7 (xs : List Entry) :
    review check_7833e3d77cd0_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7833e3d77cd0_7 x :=
  witness _ _
example : tests check_7833e3d77cd0_7 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第四条（节选）　居民委员会、村民委员会应当协助街道办事处、乡镇人民政府做好供水用水相关工作。
村居委员会职责
-/
def check_91bbf04d9f30_4 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助街道办事处、乡镇人民政府做好供水用水相关工作", false⟩
theorem rule_91bbf04d9f30_4 (xs : List Entry) :
    review check_91bbf04d9f30_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91bbf04d9f30_4 x :=
  witness _ _
example : tests check_91bbf04d9f30_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第二十七条（节选）　任何单位和个人不得妨碍供水单位对公共供水设施的维护管理。
普遍禁止
-/
def check_91bbf04d9f30_27 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍供水单位对公共供水设施的维护管理", true⟩
theorem rule_91bbf04d9f30_27 (xs : List Entry) :
    review check_91bbf04d9f30_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91bbf04d9f30_27 x :=
  witness _ _
example : tests check_91bbf04d9f30_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第十四条（节选）　居（村）民委员会应当配合有关部门做好养犬管理工作，组织制定依法文明养犬公约，开展宣传教育，调解养犬纠纷，引导、督促养犬人遵守养犬行为规范。
村居委员会职责
-/
def check_c6901a439bd2_14 : Rule := ⟨.committees, "居（村）民委员会", "配合有关部门做好养犬管理工作，组织制定依法文明养犬公约，开展宣传教育，调解养犬纠纷，引导、督促养犬人遵守养犬行为规范", false⟩
theorem rule_c6901a439bd2_14 (xs : List Entry) :
    review check_c6901a439bd2_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6901a439bd2_14 x :=
  witness _ _
example : tests check_c6901a439bd2_14 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第四条（节选）　居民委员会、村民委员会应当协助做好养老服务工作。
村居委员会职责
-/
def check_44df46b30abd_4 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助做好养老服务工作", false⟩
theorem rule_44df46b30abd_4 (xs : List Entry) :
    review check_44df46b30abd_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44df46b30abd_4 x :=
  witness _ _
example : tests check_44df46b30abd_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第十五条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁历史文化风貌街区和优秀历史建筑的保护标志。
普遍禁止
-/
def check_a8199ea501d2_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁历史文化风貌街区和优秀历史建筑的保护标志", true⟩
theorem rule_a8199ea501d2_15 (xs : List Entry) :
    review check_a8199ea501d2_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8199ea501d2_15 x :=
  witness _ _
example : tests check_a8199ea501d2_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第五十四条（节选）　各级人民政府应当建立规划监督、行政执法、行政监察的协调、联动机制和查处违法建设的信息共享机制。
各级职责
-/
def check_052e8e0f0cf3_54 : Rule := ⟨.localLevels, "各级人民政府", "建立规划监督、行政执法、行政监察的协调、联动机制和查处违法建设的信息共享机制", false⟩
theorem rule_052e8e0f0cf3_54 (xs : List Entry) :
    review check_052e8e0f0cf3_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_052e8e0f0cf3_54 x :=
  witness _ _
example : tests check_052e8e0f0cf3_54 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第十五条（节选）　居民委员会、村民委员会应当设立人民调解组织，街道、乡镇、企业事业单位、其他社会组织根据需要设立人民调解组织，积极预防和化解纠纷。
村居委员会职责
-/
def check_a15f76180be2_15 : Rule := ⟨.committees, "居民委员会、村民委员会", "设立人民调解组织，街道、乡镇、企业事业单位、其他社会组织根据需要设立人民调解组织，积极预防和化解纠纷", false⟩
theorem rule_a15f76180be2_15 (xs : List Entry) :
    review check_a15f76180be2_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a15f76180be2_15 x :=
  witness _ _
example : tests check_a15f76180be2_15 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当明确具体机构负责残疾人工作，利用社区资源开展适合于残疾人的服务活动。
乡镇和街道职责
-/
def check_088f7da97324_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "明确具体机构负责残疾人工作，利用社区资源开展适合于残疾人的服务活动", false⟩
theorem rule_088f7da97324_6 (xs : List Entry) :
    review check_088f7da97324_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_088f7da97324_6 x :=
  witness _ _
example : tests check_088f7da97324_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第二十四条（节选）　任何单位和个人不得占用、封闭、堵塞连通道。
普遍禁止
-/
def check_d0d85bf6baa2_24 : Rule := ⟨.publicActors, "任何单位和个人", "占用、封闭、堵塞连通道", true⟩
theorem rule_d0d85bf6baa2_24 (xs : List Entry) :
    review check_d0d85bf6baa2_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d0d85bf6baa2_24 x :=
  witness _ _
example : tests check_d0d85bf6baa2_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第十五条（节选）　任何组织和个人不得非法撤销、合并工会组织或者将工会组织的机构归属其他工作部门。
普遍禁止
-/
def check_045fd4103b9f_15 : Rule := ⟨.publicActors, "任何组织和个人", "非法撤销、合并工会组织或者将工会组织的机构归属其他工作部门", true⟩
theorem rule_045fd4103b9f_15 (xs : List Entry) :
    review check_045fd4103b9f_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_045fd4103b9f_15 x :=
  witness _ _
example : tests check_045fd4103b9f_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第三十三条（节选）　各级人民政府应当给予同级工会一定的经费补助。
各级职责
-/
def check_045fd4103b9f_33 : Rule := ⟨.localLevels, "各级人民政府", "给予同级工会一定的经费补助", false⟩
theorem rule_045fd4103b9f_33 (xs : List Entry) :
    review check_045fd4103b9f_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_045fd4103b9f_33 x :=
  witness _ _
example : tests check_045fd4103b9f_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第三十六条（节选）　任何组织和个人不得侵占、挪用和任意调拨工会经费。
普遍禁止
-/
def check_045fd4103b9f_36 : Rule := ⟨.publicActors, "任何组织和个人", "侵占、挪用和任意调拨工会经费", true⟩
theorem rule_045fd4103b9f_36 (xs : List Entry) :
    review check_045fd4103b9f_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_045fd4103b9f_36 x :=
  witness _ _
example : tests check_045fd4103b9f_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第八条（节选）　本市各级人民政府和新闻、出版、文化、教育等部门应当加强市容环境卫生法律、法规和科学知识的宣传教育，提高公民维护市容环境卫生的自觉性。
各级职责
-/
def check_9ac0f760eb03_8 : Rule := ⟨.localLevels, "本市各级人民政府和新闻、出版、文化、教育等部门", "加强市容环境卫生法律、法规和科学知识的宣传教育，提高公民维护市容环境卫生的自觉性", false⟩
theorem rule_9ac0f760eb03_8 (xs : List Entry) :
    review check_9ac0f760eb03_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9ac0f760eb03_8 x :=
  witness _ _
example : tests check_9ac0f760eb03_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第四十一条（节选）　任何单位或者个人不得非法获取、使用或者披露旅游经营者的营销计划、销售渠道、客户名单以及其他商业秘密。
普遍禁止
-/
def check_8ae7d6606ffe_41 : Rule := ⟨.publicActors, "任何单位或者个人", "非法获取、使用或者披露旅游经营者的营销计划、销售渠道、客户名单以及其他商业秘密", true⟩
theorem rule_8ae7d6606ffe_41 (xs : List Entry) :
    review check_8ae7d6606ffe_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ae7d6606ffe_41 x :=
  witness _ _
example : tests check_8ae7d6606ffe_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第四条（节选）　居（村）民委员会应当协助和配合做好本辖区内的未成年人保护工作。
村居委员会职责
-/
def check_486b456528a5_4 : Rule := ⟨.committees, "居（村）民委员会", "协助和配合做好本辖区内的未成年人保护工作", false⟩
theorem rule_486b456528a5_4 (xs : List Entry) :
    review check_486b456528a5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_486b456528a5_4 x :=
  witness _ _
example : tests check_486b456528a5_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第十三条（节选）　任何单位和个人不得挪用森林植被恢复费。
普遍禁止
-/
def check_5119c85ef7da_13 : Rule := ⟨.publicActors, "任何单位和个人", "挪用森林植被恢复费", true⟩
theorem rule_5119c85ef7da_13 (xs : List Entry) :
    review check_5119c85ef7da_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5119c85ef7da_13 x :=
  witness _ _
example : tests check_5119c85ef7da_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第二十条（节选）　各级人民政府应当组织机关、团体、部队、学校以及企业、事业单位义务植树。
各级职责
-/
def check_5119c85ef7da_20 : Rule := ⟨.localLevels, "各级人民政府", "组织机关、团体、部队、学校以及企业、事业单位义务植树", false⟩
theorem rule_5119c85ef7da_20 (xs : List Entry) :
    review check_5119c85ef7da_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5119c85ef7da_20 x :=
  witness _ _
example : tests check_5119c85ef7da_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第三十一条（节选）　任何单位和个人不得传播虚假或者非法获取的气象灾情信息。
普遍禁止
-/
def check_319b0441d5e1_31 : Rule := ⟨.publicActors, "任何单位和个人", "传播虚假或者非法获取的气象灾情信息", true⟩
theorem rule_319b0441d5e1_31 (xs : List Entry) :
    review check_319b0441d5e1_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_319b0441d5e1_31 x :=
  witness _ _
example : tests check_319b0441d5e1_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第三十八条（节选）　乡、镇人民政府和街道办事处应当做好所辖区域内的测量标志保护管理工作。
乡镇和街道职责
-/
def check_b34aa2023799_38 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "做好所辖区域内的测量标志保护管理工作", false⟩
theorem rule_b34aa2023799_38 (xs : List Entry) :
    review check_b34aa2023799_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b34aa2023799_38 x :=
  witness _ _
example : tests check_b34aa2023799_38 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当对辖区内的湖泊组织巡查，及时发现、制止填占、污染等侵害湖泊的违法行为，及时向有关部门报告涉湖突发事件。
乡镇和街道职责
-/
def check_5f86a9b1f830_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "对辖区内的湖泊组织巡查，及时发现、制止填占、污染等侵害湖泊的违法行为，及时向有关部门报告涉湖突发事件", false⟩
theorem rule_5f86a9b1f830_4 (xs : List Entry) :
    review check_5f86a9b1f830_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f86a9b1f830_4 x :=
  witness _ _
example : tests check_5f86a9b1f830_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第八条（节选）　居民委员会、村民委员会应当确定人员负责落实爱国卫生工作。
村居委员会职责
-/
def check_bdb807bda002_8 : Rule := ⟨.committees, "居民委员会、村民委员会", "确定人员负责落实爱国卫生工作", false⟩
theorem rule_bdb807bda002_8 (xs : List Entry) :
    review check_bdb807bda002_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bdb807bda002_8 x :=
  witness _ _
example : tests check_bdb807bda002_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第四条（节选）　居（村）民委员会应当协助街道办事处、乡镇人民政府做好物业管理相关工作。
村居委员会职责
-/
def check_e20e554c4e88_4 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处、乡镇人民政府做好物业管理相关工作", false⟩
theorem rule_e20e554c4e88_4 (xs : List Entry) :
    review check_e20e554c4e88_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e20e554c4e88_4 x :=
  witness _ _
example : tests check_e20e554c4e88_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第十三条（节选）　任何单位和个人不得干扰精神卫生机构及其从业人员的正常执业活动。
普遍禁止
-/
def check_61745e5b11f8_13 : Rule := ⟨.publicActors, "任何单位和个人", "干扰精神卫生机构及其从业人员的正常执业活动", true⟩
theorem rule_61745e5b11f8_13 (xs : List Entry) :
    review check_61745e5b11f8_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_61745e5b11f8_13 x :=
  witness _ _
example : tests check_61745e5b11f8_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第十六条（节选）　社区居民委员会、村民委员会应当关注居民、村民的精神健康需求，营造有益身心健康的生活环境。
村居委员会职责
-/
def check_61745e5b11f8_16 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "关注居民、村民的精神健康需求，营造有益身心健康的生活环境", false⟩
theorem rule_61745e5b11f8_16 (xs : List Entry) :
    review check_61745e5b11f8_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_61745e5b11f8_16 x :=
  witness _ _
example : tests check_61745e5b11f8_16 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第五条（节选）　居民委员会、村民委员会应当协助做好终身学习促进工作。
村居委员会职责
-/
def check_f4d256f462ea_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助做好终身学习促进工作", false⟩
theorem rule_f4d256f462ea_5 (xs : List Entry) :
    review check_f4d256f462ea_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f4d256f462ea_5 x :=
  witness _ _
example : tests check_f4d256f462ea_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第四条（节选）　任何组织或者个人不得强迫、欺骗、利诱他人捐献。
普遍禁止
-/
def check_40e4c52f193b_4 : Rule := ⟨.publicActors, "任何组织或者个人", "强迫、欺骗、利诱他人捐献", true⟩
theorem rule_40e4c52f193b_4 (xs : List Entry) :
    review check_40e4c52f193b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40e4c52f193b_4 x :=
  witness _ _
example : tests check_40e4c52f193b_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第十四条（节选）　任何单位和个人不得冒用急救中心、急救站的名称、标志。
普遍禁止
-/
def check_be3d90d59304_14 : Rule := ⟨.publicActors, "任何单位和个人", "冒用急救中心、急救站的名称、标志", true⟩
theorem rule_be3d90d59304_14 (xs : List Entry) :
    review check_be3d90d59304_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_be3d90d59304_14 x :=
  witness _ _
example : tests check_be3d90d59304_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
