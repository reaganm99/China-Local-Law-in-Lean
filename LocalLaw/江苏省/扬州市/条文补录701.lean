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

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第十六条（节选）　本市各级人民政府和有关部门应当加强商业秘密保护，完善商业秘密保护机制体系，鼓励企业加强商业秘密自我保护，加大行政保护力度。
各级职责
-/
def check_e58a39aaac9d_16 : Rule := ⟨.localLevels, "本市各级人民政府和有关部门", "加强商业秘密保护，完善商业秘密保护机制体系，鼓励企业加强商业秘密自我保护，加大行政保护力度", false⟩
theorem rule_e58a39aaac9d_16 (xs : List Entry) :
    review check_e58a39aaac9d_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e58a39aaac9d_16 x :=
  witness _ _
example : tests check_e58a39aaac9d_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市住宅小区电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d888931331a
原文节选
第二条（节选）　乡镇人民政府、街道办事处应当落实消防安全网格化管理措施和要求，推动住宅小区电动自行车充电设施建设，组织开展相关安全检查。
乡镇和街道职责
-/
def check_66d0d0cc69d0_2 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "落实消防安全网格化管理措施和要求，推动住宅小区电动自行车充电设施建设，组织开展相关安全检查", false⟩
theorem rule_66d0d0cc69d0_2 (xs : List Entry) :
    review check_66d0d0cc69d0_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66d0d0cc69d0_2 x :=
  witness _ _
example : tests check_66d0d0cc69d0_2 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当配合、协助做好电梯安全监督管理相关工作。
乡镇和街道职责
-/
def check_a3a0b2eb69ac_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合、协助做好电梯安全监督管理相关工作", false⟩
theorem rule_a3a0b2eb69ac_3 (xs : List Entry) :
    review check_a3a0b2eb69ac_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3a0b2eb69ac_3 x :=
  witness _ _
example : tests check_a3a0b2eb69ac_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当在本辖区内开展电梯安全宣传教育工作。
乡镇和街道职责
-/
def check_a3a0b2eb69ac_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在本辖区内开展电梯安全宣传教育工作", false⟩
theorem rule_a3a0b2eb69ac_6 (xs : List Entry) :
    review check_a3a0b2eb69ac_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3a0b2eb69ac_6 x :=
  witness _ _
example : tests check_a3a0b2eb69ac_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第十四条（节选）　本市各级人民政府以及有关部门、单位和村（居）民委员会应当建立健全儿童参与公共活动和公共事务机制，支持成立儿童议事会等组织，根据儿童的年龄阶段、智力状况以及表达能力，引导和组织儿童按照力所能及和自愿的原则，参与学校事务、村居事务、社会公共事务中涉及儿童权益事项的讨论。
各级职责
-/
def check_f52c6c48e12c_14 : Rule := ⟨.localLevels, "本市各级人民政府以及有关部门、单位和村（居）民委员会", "建立健全儿童参与公共活动和公共事务机制，支持成立儿童议事会等组织，根据儿童的年龄阶段、智力状况以及表达能力，引导和组织儿童按照力所能及和自愿的原则，参与学校事务、村居事务、社会公共事务中涉及儿童权益事项的讨论", false⟩
theorem rule_f52c6c48e12c_14 (xs : List Entry) :
    review check_f52c6c48e12c_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f52c6c48e12c_14 x :=
  witness _ _
example : tests check_f52c6c48e12c_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bb3a19bd7cf0
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当做好本辖区内的大运河文化遗产保护、传承和利用工作。
乡镇和街道职责
-/
def check_cf5176a3d232_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内的大运河文化遗产保护、传承和利用工作", false⟩
theorem rule_cf5176a3d232_4 (xs : List Entry) :
    review check_cf5176a3d232_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf5176a3d232_4 x :=
  witness _ _
example : tests check_cf5176a3d232_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当明确居家养老服务工作机构和工作人员。
乡镇和街道职责
-/
def check_4c8ef561e37f_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确居家养老服务工作机构和工作人员", false⟩
theorem rule_4c8ef561e37f_7 (xs : List Entry) :
    review check_4c8ef561e37f_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c8ef561e37f_7 x :=
  witness _ _
example : tests check_4c8ef561e37f_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37e16ca0068f
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当依托社区便民服务中心，建设社区综合养老服务平台，一站式受理居家老年人的服务需求。
乡镇和街道职责
-/
def check_4c8ef561e37f_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依托社区便民服务中心，建设社区综合养老服务平台，一站式受理居家老年人的服务需求", false⟩
theorem rule_4c8ef561e37f_11 (xs : List Entry) :
    review check_4c8ef561e37f_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c8ef561e37f_11 x :=
  witness _ _
example : tests check_4c8ef561e37f_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市市区停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a252b7bda07c2
原文节选
第十四条（节选）　任何单位和个人不得擅自停用或者改变配建停车场用途。
普遍禁止
-/
def check_0512061ac914_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自停用或者改变配建停车场用途", true⟩
theorem rule_0512061ac914_14 (xs : List Entry) :
    review check_0512061ac914_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0512061ac914_14 x :=
  witness _ _
example : tests check_0512061ac914_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第十五条（节选）　任何单位和个人不得擅自移动、损毁、掩盖界桩和标识牌。
普遍禁止
-/
def check_dbd6dfd775c8_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁、掩盖界桩和标识牌", true⟩
theorem rule_dbd6dfd775c8_15 (xs : List Entry) :
    review check_dbd6dfd775c8_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dbd6dfd775c8_15 x :=
  witness _ _
example : tests check_dbd6dfd775c8_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第十六条（节选）　村（居）民委员会应当组织对无人照料的儿童、老年人、残疾人和精神障碍患者等特殊人群实施消防安全登记，加强消防安全帮扶。
村居委员会职责
-/
def check_7479e7864e22_16 : Rule := ⟨.committees, "村（居）民委员会", "组织对无人照料的儿童、老年人、残疾人和精神障碍患者等特殊人群实施消防安全登记，加强消防安全帮扶", false⟩
theorem rule_7479e7864e22_16 (xs : List Entry) :
    review check_7479e7864e22_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7479e7864e22_16 x :=
  witness _ _
example : tests check_7479e7864e22_16 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当将生活垃圾分类管理纳入基层社会治理工作，负责本辖区内生活垃圾分类的日常管理，指导居民委员会、村民委员会做好辖区内生活垃圾分类的有关工作。
乡镇和街道职责
-/
def check_de53272b50a8_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将生活垃圾分类管理纳入基层社会治理工作，负责本辖区内生活垃圾分类的日常管理，指导居民委员会、村民委员会做好辖区内生活垃圾分类的有关工作", false⟩
theorem rule_de53272b50a8_5 (xs : List Entry) :
    review check_de53272b50a8_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de53272b50a8_5 x :=
  witness _ _
example : tests check_de53272b50a8_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第七条（节选）　居民委员会、村民委员会应当协助乡镇人民政府、街道办事处做好生活垃圾分类管理工作，组织、动员、指导辖区内的单位和个人参与生活垃圾分类活动。
村居委员会职责
-/
def check_de53272b50a8_7 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助乡镇人民政府、街道办事处做好生活垃圾分类管理工作，组织、动员、指导辖区内的单位和个人参与生活垃圾分类活动", false⟩
theorem rule_de53272b50a8_7 (xs : List Entry) :
    review check_de53272b50a8_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de53272b50a8_7 x :=
  witness _ _
example : tests check_de53272b50a8_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第二十一条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_de53272b50a8_21 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_de53272b50a8_21 (xs : List Entry) :
    review check_de53272b50a8_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de53272b50a8_21 x :=
  witness _ _
example : tests check_de53272b50a8_21 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第四条（节选）　村民委员会、居民委员会应当发挥基层群众性自治组织功能和优势，协助做好老年人优待工作。
村居委员会职责
-/
def check_cf29c02bb1a5_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众性自治组织功能和优势，协助做好老年人优待工作", false⟩
theorem rule_cf29c02bb1a5_4 (xs : List Entry) :
    review check_cf29c02bb1a5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf29c02bb1a5_4 x :=
  witness _ _
example : tests check_cf29c02bb1a5_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第十条（节选）　乡镇人民政府、街道办事处应当整合日间照料、短期托养、社区助餐、专业社会工作、心理咨询、医养康养结合、养老顾问等养老服务资源，提供综合性养老服务支持。
乡镇和街道职责
-/
def check_cf29c02bb1a5_10 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "整合日间照料、短期托养、社区助餐、专业社会工作、心理咨询、医养康养结合、养老顾问等养老服务资源，提供综合性养老服务支持", false⟩
theorem rule_cf29c02bb1a5_10 (xs : List Entry) :
    review check_cf29c02bb1a5_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf29c02bb1a5_10 x :=
  witness _ _
example : tests check_cf29c02bb1a5_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当向高龄、空巢、独居、残疾、失能、计划生育特殊家庭等老年人定期开展关爱巡访服务，建立健全结对帮扶制度，预防和减少老年人居家养老安全风险。
乡镇和街道职责
-/
def check_cf29c02bb1a5_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "向高龄、空巢、独居、残疾、失能、计划生育特殊家庭等老年人定期开展关爱巡访服务，建立健全结对帮扶制度，预防和减少老年人居家养老安全风险", false⟩
theorem rule_cf29c02bb1a5_11 (xs : List Entry) :
    review check_cf29c02bb1a5_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf29c02bb1a5_11 x :=
  witness _ _
example : tests check_cf29c02bb1a5_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第十四条（节选）　任何单位和个人不得违反法律、法规规定，擅自拆改、增建建（构）筑物，擅自改变建（构）筑物原有的立面、色彩、形状和高度，破坏风景名胜区景观。
普遍禁止
-/
def check_d20a6d265fb1_14 : Rule := ⟨.publicActors, "任何单位和个人", "违反法律、法规规定，擅自拆改、增建建（构）筑物，擅自改变建（构）筑物原有的立面、色彩、形状和高度，破坏风景名胜区景观", true⟩
theorem rule_d20a6d265fb1_14 (xs : List Entry) :
    review check_d20a6d265fb1_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d20a6d265fb1_14 x :=
  witness _ _
example : tests check_d20a6d265fb1_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《扬州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e00ba8af43ff
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当明确有关机构和人员负责非物质文化遗产保护工作。
乡镇和街道职责
-/
def check_c75f1b44cabf_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确有关机构和人员负责非物质文化遗产保护工作", false⟩
theorem rule_c75f1b44cabf_4 (xs : List Entry) :
    review check_c75f1b44cabf_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c75f1b44cabf_4 x :=
  witness _ _
example : tests check_c75f1b44cabf_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
