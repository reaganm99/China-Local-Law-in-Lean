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

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第十六条（节选）　任何单位和个人不得为侵犯专利权、假冒专利提供制造、销售、运输、仓储、隐匿、广告、展示等便利条件。
普遍禁止
-/
def check_51601a62dbff_16 : Rule := ⟨.publicActors, "任何单位和个人", "为侵犯专利权、假冒专利提供制造、销售、运输、仓储、隐匿、广告、展示等便利条件", true⟩
theorem rule_51601a62dbff_16 (xs : List Entry) :
    review check_51601a62dbff_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_51601a62dbff_16 x :=
  witness _ _
example : tests check_51601a62dbff_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第二十七条（节选）　任何单位和个人不得擅自转移、毁损已查封或者扣押的物品。
普遍禁止
-/
def check_51601a62dbff_27 : Rule := ⟨.publicActors, "任何单位和个人", "擅自转移、毁损已查封或者扣押的物品", true⟩
theorem rule_51601a62dbff_27 (xs : List Entry) :
    review check_51601a62dbff_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_51601a62dbff_27 x :=
  witness _ _
example : tests check_51601a62dbff_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第三十七条（节选）　县级以上人民政府有关部门应当加强科技创新和成果转化等财政资金支持项目立项、评审、验收、成果鉴定、奖励等项目管理工作中的专利管理，将专利管理纳入项目实施全过程。
县级以上职责
-/
def check_51601a62dbff_37 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "加强科技创新和成果转化等财政资金支持项目立项、评审、验收、成果鉴定、奖励等项目管理工作中的专利管理，将专利管理纳入项目实施全过程", false⟩
theorem rule_51601a62dbff_37 (xs : List Entry) :
    review check_51601a62dbff_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_51601a62dbff_37 x :=
  witness _ _
example : tests check_51601a62dbff_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第十九条（节选）　县级以上人民政府及其有关部门应当加大对中小企业上市资源培育力度，引导证券、会计、法律等专业服务机构为符合条件的中小企业上市挂牌、实施股权融资、发行债券等提供指导和服务。
县级以上职责
-/
def check_65b7053ef4fc_19 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "加大对中小企业上市资源培育力度，引导证券、会计、法律等专业服务机构为符合条件的中小企业上市挂牌、实施股权融资、发行债券等提供指导和服务", false⟩
theorem rule_65b7053ef4fc_19 (xs : List Entry) :
    review check_65b7053ef4fc_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65b7053ef4fc_19 x :=
  witness _ _
example : tests check_65b7053ef4fc_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第八条（节选）　县级以上人民政府应当建立义务教育督导评价制度和督导结果公告制度、奖惩制度。
县级以上职责
-/
def check_a3325c4dc336_8 : Rule := ⟨.countyUp, "县级以上人民政府", "建立义务教育督导评价制度和督导结果公告制度、奖惩制度", false⟩
theorem rule_a3325c4dc336_8 (xs : List Entry) :
    review check_a3325c4dc336_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3325c4dc336_8 x :=
  witness _ _
example : tests check_a3325c4dc336_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第十五条（节选）　县级以上人民政府应当组织实施农村教师周转房建设工程，保障农村教师住房基本需求。
县级以上职责
-/
def check_a3325c4dc336_15 : Rule := ⟨.countyUp, "县级以上人民政府", "组织实施农村教师周转房建设工程，保障农村教师住房基本需求", false⟩
theorem rule_a3325c4dc336_15 (xs : List Entry) :
    review check_a3325c4dc336_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3325c4dc336_15 x :=
  witness _ _
example : tests check_a3325c4dc336_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第二十条（节选）　乡镇人民政府、街道办事处应当根据县级人民政府教育行政部门的安排于开学15日前发送入学通知书。
乡镇和街道职责
-/
def check_a3325c4dc336_20 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据县级人民政府教育行政部门的安排于开学15日前发送入学通知书", false⟩
theorem rule_a3325c4dc336_20 (xs : List Entry) :
    review check_a3325c4dc336_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3325c4dc336_20 x :=
  witness _ _
example : tests check_a3325c4dc336_20 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第三十六条（节选）　县级以上人民政府教育、公安、交通运输、应急等有关部门应当依法加强对学校用于接送学生车辆的监督管理。
县级以上职责
-/
def check_a3325c4dc336_36 : Rule := ⟨.countyUp, "县级以上人民政府教育、公安、交通运输、应急等有关部门", "依法加强对学校用于接送学生车辆的监督管理", false⟩
theorem rule_a3325c4dc336_36 (xs : List Entry) :
    review check_a3325c4dc336_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3325c4dc336_36 x :=
  witness _ _
example : tests check_a3325c4dc336_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第五十条（节选）　县级以上人民政府及其教育行政部门应当加强对社会补习机构的规范和管理。
县级以上职责
-/
def check_a3325c4dc336_50 : Rule := ⟨.countyUp, "县级以上人民政府及其教育行政部门", "加强对社会补习机构的规范和管理", false⟩
theorem rule_a3325c4dc336_50 (xs : List Entry) :
    review check_a3325c4dc336_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3325c4dc336_50 x :=
  witness _ _
example : tests check_a3325c4dc336_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第六十四条（节选）　县级以上人民政府应当全面推进依法治教、依法治校，建立健全教育执法监督队伍，落实教育执法监督责任制，及时查处违反教育法律法规的行为，依法维护学校、学生和教师的合法权益。
县级以上职责
-/
def check_a3325c4dc336_64 : Rule := ⟨.countyUp, "县级以上人民政府", "全面推进依法治教、依法治校，建立健全教育执法监督队伍，落实教育执法监督责任制，及时查处违反教育法律法规的行为，依法维护学校、学生和教师的合法权益", false⟩
theorem rule_a3325c4dc336_64 (xs : List Entry) :
    review check_a3325c4dc336_64 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a3325c4dc336_64 x :=
  witness _ _
example : tests check_a3325c4dc336_64 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第七条（节选）　县级以上人民政府其他有关部门应当按照各自职责做好义务植树的相关工作。
县级以上职责
-/
def check_2893ef6bba5b_7 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责做好义务植树的相关工作", false⟩
theorem rule_2893ef6bba5b_7 (xs : List Entry) :
    review check_2893ef6bba5b_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2893ef6bba5b_7 x :=
  witness _ _
example : tests check_2893ef6bba5b_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第十九条（节选）　县级以上人民政府绿化委员会办公室应当对参加义务植树的单位和个人进行技术指导。
县级以上职责
-/
def check_2893ef6bba5b_19 : Rule := ⟨.countyUp, "县级以上人民政府绿化委员会办公室", "对参加义务植树的单位和个人进行技术指导", false⟩
theorem rule_2893ef6bba5b_19 (xs : List Entry) :
    review check_2893ef6bba5b_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2893ef6bba5b_19 x :=
  witness _ _
example : tests check_2893ef6bba5b_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第二十条（节选）　县级以上人民政府绿化委员会办公室应当建立义务植树登记制度。
县级以上职责
-/
def check_2893ef6bba5b_20 : Rule := ⟨.countyUp, "县级以上人民政府绿化委员会办公室", "建立义务植树登记制度", false⟩
theorem rule_2893ef6bba5b_20 (xs : List Entry) :
    review check_2893ef6bba5b_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2893ef6bba5b_20 x :=
  witness _ _
example : tests check_2893ef6bba5b_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第三十二条（节选）　县级以上人民政府生态环境主管部门应当依法加强乌江流域入河排污口的监督管理。
县级以上职责
-/
def check_560d0390d2af_32 : Rule := ⟨.countyUp, "县级以上人民政府生态环境主管部门", "依法加强乌江流域入河排污口的监督管理", false⟩
theorem rule_560d0390d2af_32 (xs : List Entry) :
    review check_560d0390d2af_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_560d0390d2af_32 x :=
  witness _ _
example : tests check_560d0390d2af_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第五条（节选）　各级人民政府应当加强对本行政区域内乡村振兴促进工作的领导，协调解决乡村振兴促进工作中的重大问题，将乡村振兴促进工作纳入国民经济和社会发展规划，建立乡村振兴考核评价制度、工作年度报告制度和监督检查制度。
各级职责
-/
def check_3d4c7a530326_5 : Rule := ⟨.localLevels, "各级人民政府", "加强对本行政区域内乡村振兴促进工作的领导，协调解决乡村振兴促进工作中的重大问题，将乡村振兴促进工作纳入国民经济和社会发展规划，建立乡村振兴考核评价制度、工作年度报告制度和监督检查制度", false⟩
theorem rule_3d4c7a530326_5 (xs : List Entry) :
    review check_3d4c7a530326_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d4c7a530326_5 x :=
  witness _ _
example : tests check_3d4c7a530326_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第二十七条（节选）　各级人民政府应当统筹兼顾培育新型农业经营主体和扶持小农户，推动发展乡村作坊、家庭工场，规范提升农民专业合作社、家庭农场，培育专业化、市场化服务组织，推动通过土地流转、土地入股、土地托管、联耕联种等多种形式发展适度规模经营。
各级职责
-/
def check_3d4c7a530326_27 : Rule := ⟨.localLevels, "各级人民政府", "统筹兼顾培育新型农业经营主体和扶持小农户，推动发展乡村作坊、家庭工场，规范提升农民专业合作社、家庭农场，培育专业化、市场化服务组织，推动通过土地流转、土地入股、土地托管、联耕联种等多种形式发展适度规模经营", false⟩
theorem rule_3d4c7a530326_27 (xs : List Entry) :
    review check_3d4c7a530326_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d4c7a530326_27 x :=
  witness _ _
example : tests check_3d4c7a530326_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第二十九条（节选）　各级人民政府应当优先保障对人才发展的投入，加大对青年人才、新兴产业人才以及乡村振兴重点领域急需紧缺专门人才等的培养力度。
各级职责
-/
def check_3d4c7a530326_29 : Rule := ⟨.localLevels, "各级人民政府", "优先保障对人才发展的投入，加大对青年人才、新兴产业人才以及乡村振兴重点领域急需紧缺专门人才等的培养力度", false⟩
theorem rule_3d4c7a530326_29 (xs : List Entry) :
    review check_3d4c7a530326_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d4c7a530326_29 x :=
  witness _ _
example : tests check_3d4c7a530326_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第三十条（节选）　县级以上人民政府应当做好农民培育工作，加大面向农村的职业教育投入，加强培训基地建设，做好职业教育与乡村振兴的有效衔接，订单式培养农村实用人才。
县级以上职责
-/
def check_3d4c7a530326_30 : Rule := ⟨.countyUp, "县级以上人民政府", "做好农民培育工作，加大面向农村的职业教育投入，加强培训基地建设，做好职业教育与乡村振兴的有效衔接，订单式培养农村实用人才", false⟩
theorem rule_3d4c7a530326_30 (xs : List Entry) :
    review check_3d4c7a530326_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d4c7a530326_30 x :=
  witness _ _
example : tests check_3d4c7a530326_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第三十一条（节选）　各级人民政府应当落实乡镇工作补贴和艰苦边远地区津贴，确保乡镇机关工作人员收入高于县直机关同职级人员。
各级职责
-/
def check_3d4c7a530326_31 : Rule := ⟨.localLevels, "各级人民政府", "落实乡镇工作补贴和艰苦边远地区津贴，确保乡镇机关工作人员收入高于县直机关同职级人员", false⟩
theorem rule_3d4c7a530326_31 (xs : List Entry) :
    review check_3d4c7a530326_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d4c7a530326_31 x :=
  witness _ _
example : tests check_3d4c7a530326_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第十一条（节选）　村民委员会、居民委员会应当设立人民调解委员会。
村居委员会职责
-/
def check_b073536c1d8f_11 : Rule := ⟨.committees, "村民委员会、居民委员会", "设立人民调解委员会", false⟩
theorem rule_b073536c1d8f_11 (xs : List Entry) :
    review check_b073536c1d8f_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b073536c1d8f_11 x :=
  witness _ _
example : tests check_b073536c1d8f_11 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第二十条（节选）　各级人民政府应当支持人民调解委员会配备专职人民调解员。
各级职责
-/
def check_b073536c1d8f_20 : Rule := ⟨.localLevels, "各级人民政府", "支持人民调解委员会配备专职人民调解员", false⟩
theorem rule_b073536c1d8f_20 (xs : List Entry) :
    review check_b073536c1d8f_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b073536c1d8f_20 x :=
  witness _ _
example : tests check_b073536c1d8f_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第五十三条（节选）　县级以上人民政府司法行政部门应当将人民调解委员会、人民调解员违反人民调解工作规定的情况向社会公开。
县级以上职责
-/
def check_b073536c1d8f_53 : Rule := ⟨.countyUp, "县级以上人民政府司法行政部门", "将人民调解委员会、人民调解员违反人民调解工作规定的情况向社会公开", false⟩
theorem rule_b073536c1d8f_53 (xs : List Entry) :
    review check_b073536c1d8f_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b073536c1d8f_53 x :=
  witness _ _
example : tests check_b073536c1d8f_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300d8484d06d4
原文节选
第四条（节选）　县级以上人民政府应当按照长期准备、重点建设、平战结合的方针，贯彻与经济建设协调发展、与城市建设相结合的原则，将人民防空建设纳入国民经济和社会发展计划。
县级以上职责
-/
def check_73200ebca73d_4 : Rule := ⟨.countyUp, "县级以上人民政府", "按照长期准备、重点建设、平战结合的方针，贯彻与经济建设协调发展、与城市建设相结合的原则，将人民防空建设纳入国民经济和社会发展计划", false⟩
theorem rule_73200ebca73d_4 (xs : List Entry) :
    review check_73200ebca73d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73200ebca73d_4 x :=
  witness _ _
example : tests check_73200ebca73d_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288eac2c44fd
原文节选
第二十一条（节选）　任何单位和个人不得干预和阻碍价格监督检查活动。
普遍禁止
-/
def check_8eee5ecba6a4_21 : Rule := ⟨.publicActors, "任何单位和个人", "干预和阻碍价格监督检查活动", true⟩
theorem rule_8eee5ecba6a4_21 (xs : List Entry) :
    review check_8eee5ecba6a4_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8eee5ecba6a4_21 x :=
  witness _ _
example : tests check_8eee5ecba6a4_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第四条（节选）　各级人民政府应当加强对本行政区域内优化营商环境工作的组织领导，完善优化营商环境的政策措施，建立健全统筹推进、督促落实优化营商环境工作机制和优化营商环境联席会议制度，及时协调、解决优化营商环境工作中的重大问题。
各级职责
-/
def check_dfdc5c01499e_4 : Rule := ⟨.localLevels, "各级人民政府", "加强对本行政区域内优化营商环境工作的组织领导，完善优化营商环境的政策措施，建立健全统筹推进、督促落实优化营商环境工作机制和优化营商环境联席会议制度，及时协调、解决优化营商环境工作中的重大问题", false⟩
theorem rule_dfdc5c01499e_4 (xs : List Entry) :
    review check_dfdc5c01499e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfdc5c01499e_4 x :=
  witness _ _
example : tests check_dfdc5c01499e_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第十四条（节选）　县级以上人民政府应当结合实际，推进其他各类公共资源交易纳入统一平台。
县级以上职责
-/
def check_dfdc5c01499e_14 : Rule := ⟨.countyUp, "县级以上人民政府", "结合实际，推进其他各类公共资源交易纳入统一平台", false⟩
theorem rule_dfdc5c01499e_14 (xs : List Entry) :
    review check_dfdc5c01499e_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfdc5c01499e_14 x :=
  witness _ _
example : tests check_dfdc5c01499e_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第三十二条（节选）　县级以上人民政府及其有关部门应当依法加强对行业协会商会收费、评比、认证的监督检查。
县级以上职责
-/
def check_dfdc5c01499e_32 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "依法加强对行业协会商会收费、评比、认证的监督检查", false⟩
theorem rule_dfdc5c01499e_32 (xs : List Entry) :
    review check_dfdc5c01499e_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfdc5c01499e_32 x :=
  witness _ _
example : tests check_dfdc5c01499e_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第三十六条（节选）　县级以上人民政府及其有关部门应当加大对国家机关、事业单位拖欠市场主体账款的清理力度，并通过加强预算管理、严格责任追究等措施，建立防范和治理国家机关、事业单位拖欠市场主体账款的长效机制。
县级以上职责
-/
def check_dfdc5c01499e_36 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "加大对国家机关、事业单位拖欠市场主体账款的清理力度，并通过加强预算管理、严格责任追究等措施，建立防范和治理国家机关、事业单位拖欠市场主体账款的长效机制", false⟩
theorem rule_dfdc5c01499e_36 (xs : List Entry) :
    review check_dfdc5c01499e_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfdc5c01499e_36 x :=
  witness _ _
example : tests check_dfdc5c01499e_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第六十一条（节选）　县级以上人民政府及其有关部门应当全面落实行政执法公示制度、执法全过程记录制度和重大执法决定法制审核制度，推广运用行政执法三项制度工作平台，通过考核、定期报告、协调指导、执法数据共享等方式，实现执法信息互联、监管标准互通、处理结果互认。
县级以上职责
-/
def check_dfdc5c01499e_61 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "全面落实行政执法公示制度、执法全过程记录制度和重大执法决定法制审核制度，推广运用行政执法三项制度工作平台，通过考核、定期报告、协调指导、执法数据共享等方式，实现执法信息互联、监管标准互通、处理结果互认", false⟩
theorem rule_dfdc5c01499e_61 (xs : List Entry) :
    review check_dfdc5c01499e_61 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfdc5c01499e_61 x :=
  witness _ _
example : tests check_dfdc5c01499e_61 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当鼓励和指导村民委员会将体现民族文化、地域特色和乡村风貌的建房规范纳入村规民约，引导村民依法有序建房。
乡镇和街道职责
-/
def check_e4d9db9a20ae_18 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "鼓励和指导村民委员会将体现民族文化、地域特色和乡村风貌的建房规范纳入村规民约，引导村民依法有序建房", false⟩
theorem rule_e4d9db9a20ae_18 (xs : List Entry) :
    review check_e4d9db9a20ae_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4d9db9a20ae_18 x :=
  witness _ _
example : tests check_e4d9db9a20ae_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第二十八条（节选）　县级以上人民政府应当依托全省统一的民族文化资源数字化平台建立本地民族文化资源数据库，并向社会开放。
县级以上职责
-/
def check_e4d9db9a20ae_28 : Rule := ⟨.countyUp, "县级以上人民政府", "依托全省统一的民族文化资源数字化平台建立本地民族文化资源数据库，并向社会开放", false⟩
theorem rule_e4d9db9a20ae_28 (xs : List Entry) :
    review check_e4d9db9a20ae_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4d9db9a20ae_28 x :=
  witness _ _
example : tests check_e4d9db9a20ae_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省优秀民族文化传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b695f6f65a04
原文节选
第三十八条（节选）　县级以上人民政府应当加强对优秀民族文化知识产权的保护力度，严厉打击侵犯知识产权的行为。
县级以上职责
-/
def check_e4d9db9a20ae_38 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对优秀民族文化知识产权的保护力度，严厉打击侵犯知识产权的行为", false⟩
theorem rule_e4d9db9a20ae_38 (xs : List Entry) :
    review check_e4d9db9a20ae_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4d9db9a20ae_38 x :=
  witness _ _
example : tests check_e4d9db9a20ae_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第二十条（节选）　县级以上人民政府应当根据当地实际，组织制定传统村落保护技术规范。
县级以上职责
-/
def check_bc7c48a1e45f_20 : Rule := ⟨.countyUp, "县级以上人民政府", "根据当地实际，组织制定传统村落保护技术规范", false⟩
theorem rule_bc7c48a1e45f_20 (xs : List Entry) :
    review check_bc7c48a1e45f_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc7c48a1e45f_20 x :=
  witness _ _
example : tests check_bc7c48a1e45f_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第二十四条（节选）　任何单位和个人不得违反传统村落保护和发展规划，改变传统村落保护范围内传统建筑原有高度、体量、外形及色彩等建筑风貌。
普遍禁止
-/
def check_bc7c48a1e45f_24 : Rule := ⟨.publicActors, "任何单位和个人", "违反传统村落保护和发展规划，改变传统村落保护范围内传统建筑原有高度、体量、外形及色彩等建筑风貌", true⟩
theorem rule_bc7c48a1e45f_24 (xs : List Entry) :
    review check_bc7c48a1e45f_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc7c48a1e45f_24 x :=
  witness _ _
example : tests check_bc7c48a1e45f_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第二十八条（节选）　县级以上人民政府林业、环境保护、农业等部门应当开展传统村落生物多样性调查、评估与监测，建立和完善生物多样性传统知识数据库。
县级以上职责
-/
def check_bc7c48a1e45f_28 : Rule := ⟨.countyUp, "县级以上人民政府林业、环境保护、农业等部门", "开展传统村落生物多样性调查、评估与监测，建立和完善生物多样性传统知识数据库", false⟩
theorem rule_bc7c48a1e45f_28 (xs : List Entry) :
    review check_bc7c48a1e45f_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc7c48a1e45f_28 x :=
  witness _ _
example : tests check_bc7c48a1e45f_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第十二条（节选）　各级人民政府应当采取措施，为未成年人、妇女、老年人、残疾人安全参加全民健身活动提供便利和保障，建立健全各级各类青少年、老年人、残疾人体育组织，并对其加强管理，分类指导。
各级职责
-/
def check_c455b91e5b79_12 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，为未成年人、妇女、老年人、残疾人安全参加全民健身活动提供便利和保障，建立健全各级各类青少年、老年人、残疾人体育组织，并对其加强管理，分类指导", false⟩
theorem rule_c455b91e5b79_12 (xs : List Entry) :
    review check_c455b91e5b79_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c455b91e5b79_12 x :=
  witness _ _
example : tests check_c455b91e5b79_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第二十三条（节选）　县级以上人民政府应当根据各自区域优势和特色发展竞技体育项目，鼓励有条件的体育组织、学校、企业事业单位等组建高水平运动队。
县级以上职责
-/
def check_c455b91e5b79_23 : Rule := ⟨.countyUp, "县级以上人民政府", "根据各自区域优势和特色发展竞技体育项目，鼓励有条件的体育组织、学校、企业事业单位等组建高水平运动队", false⟩
theorem rule_c455b91e5b79_23 (xs : List Entry) :
    review check_c455b91e5b79_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c455b91e5b79_23 x :=
  witness _ _
example : tests check_c455b91e5b79_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第三十条（节选）　县级以上人民政府应当建立体育、发展改革、教育、科学技术、工业和信息化、民族宗教、民政、财政、自然资源、住房城乡建设、农业农村、文化和旅游、卫生健康、市场监管、金融等部门合作的体育产业发展工作协调机制，优化产业结构和空间布局，促进体育与健康、文化、旅游、养老、科技、教育等融合发展。
县级以上职责
-/
def check_c455b91e5b79_30 : Rule := ⟨.countyUp, "县级以上人民政府", "建立体育、发展改革、教育、科学技术、工业和信息化、民族宗教、民政、财政、自然资源、住房城乡建设、农业农村、文化和旅游、卫生健康、市场监管、金融等部门合作的体育产业发展工作协调机制，优化产业结构和空间布局，促进体育与健康、文化、旅游、养老、科技、教育等融合发展", false⟩
theorem rule_c455b91e5b79_30 (xs : List Entry) :
    review check_c455b91e5b79_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c455b91e5b79_30 x :=
  witness _ _
example : tests check_c455b91e5b79_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第十一条（节选）　任何组织和个人不得有民族歧视、民族侮辱、民族分裂和危害国家统一的言行。
普遍禁止
-/
def check_35fdb7b54d77_11 : Rule := ⟨.publicActors, "任何组织和个人", "有民族歧视、民族侮辱、民族分裂和危害国家统一的言行", true⟩
theorem rule_35fdb7b54d77_11 (xs : List Entry) :
    review check_35fdb7b54d77_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35fdb7b54d77_11 x :=
  witness _ _
example : tests check_35fdb7b54d77_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第二十七条（节选）　县级以上人民政府卫生计生、食品药品监督等部门应当加强民族医药资源的保护和开发利用，扶持民族医药产业，鼓励研究、创制新产品，推动本地有特色的民族药业的发展。
县级以上职责
-/
def check_35fdb7b54d77_27 : Rule := ⟨.countyUp, "县级以上人民政府卫生计生、食品药品监督等部门", "加强民族医药资源的保护和开发利用，扶持民族医药产业，鼓励研究、创制新产品，推动本地有特色的民族药业的发展", false⟩
theorem rule_35fdb7b54d77_27 (xs : List Entry) :
    review check_35fdb7b54d77_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35fdb7b54d77_27 x :=
  witness _ _
example : tests check_35fdb7b54d77_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第二十八条（节选）　县级以上人民政府科技、人力资源和社会保障等部门应当支持民族地区科技事业发展，将先进、适用的科学技术成果向民族地区推广、运用，鼓励和支持科技人员带技术、项目、资金等到民族地区创业。
县级以上职责
-/
def check_35fdb7b54d77_28 : Rule := ⟨.countyUp, "县级以上人民政府科技、人力资源和社会保障等部门", "支持民族地区科技事业发展，将先进、适用的科学技术成果向民族地区推广、运用，鼓励和支持科技人员带技术、项目、资金等到民族地区创业", false⟩
theorem rule_35fdb7b54d77_28 (xs : List Entry) :
    review check_35fdb7b54d77_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35fdb7b54d77_28 x :=
  witness _ _
example : tests check_35fdb7b54d77_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第三十条（节选）　县级以上人民政府发展改革、人力资源和社会保障、民政等部门应当建立和完善民族地区就业和社会保障体系，扩大社会保险覆盖面，逐步提高城乡低保标准，加大基层公共就业服务网络建设的投入。
县级以上职责
-/
def check_35fdb7b54d77_30 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、人力资源和社会保障、民政等部门", "建立和完善民族地区就业和社会保障体系，扩大社会保险覆盖面，逐步提高城乡低保标准，加大基层公共就业服务网络建设的投入", false⟩
theorem rule_35fdb7b54d77_30 (xs : List Entry) :
    review check_35fdb7b54d77_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35fdb7b54d77_30 x :=
  witness _ _
example : tests check_35fdb7b54d77_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第三十一条（节选）　县级以上人民政府民族宗教事务、公安、人力资源和社会保障、民政、教育、卫生计生等部门应当加强城镇少数民族流动人口的服务和管理，保障少数民族流动人口在劳动就业、子女入学、医疗救助等方面的合法权益。
县级以上职责
-/
def check_35fdb7b54d77_31 : Rule := ⟨.countyUp, "县级以上人民政府民族宗教事务、公安、人力资源和社会保障、民政、教育、卫生计生等部门", "加强城镇少数民族流动人口的服务和管理，保障少数民族流动人口在劳动就业、子女入学、医疗救助等方面的合法权益", false⟩
theorem rule_35fdb7b54d77_31 (xs : List Entry) :
    review check_35fdb7b54d77_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35fdb7b54d77_31 x :=
  witness _ _
example : tests check_35fdb7b54d77_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第三十三条（节选）　县级以上人民政府农业农村主管部门应当会同有关部门推进新一代移动通信网络、大数据、物联网、云计算、人工智能、区块链等在农业生产、经营、管理、服务等方面的创新应用，支持智慧农（牧）场、农产品仓储保鲜冷链物流设施信息化、农业生产服务信息网络平台等建设，推广智能农机，推进精准种植养殖，提升农业数字化、智能化、精细化水平。
县级以上职责
-/
def check_ab2b47c563df_33 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "会同有关部门推进新一代移动通信网络、大数据、物联网、云计算、人工智能、区块链等在农业生产、经营、管理、服务等方面的创新应用，支持智慧农（牧）场、农产品仓储保鲜冷链物流设施信息化、农业生产服务信息网络平台等建设，推广智能农机，推进精准种植养殖，提升农业数字化、智能化、精细化水平", false⟩
theorem rule_ab2b47c563df_33 (xs : List Entry) :
    review check_ab2b47c563df_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ab2b47c563df_33 x :=
  witness _ _
example : tests check_ab2b47c563df_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d057edd5c56c0
原文节选
第十七条（节选）　县级以上人民政府应当给予一定的经费支持。
县级以上职责
-/
def check_7fc973665ef2_17 : Rule := ⟨.countyUp, "县级以上人民政府", "给予一定的经费支持", false⟩
theorem rule_7fc973665ef2_17 (xs : List Entry) :
    review check_7fc973665ef2_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7fc973665ef2_17 x :=
  witness _ _
example : tests check_7fc973665ef2_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第三十一条（节选）　县级以上人民政府应当支持公共图书馆改善民族文化古籍的保护措施。
县级以上职责
-/
def check_3b1abaed1961_31 : Rule := ⟨.countyUp, "县级以上人民政府", "支持公共图书馆改善民族文化古籍的保护措施", false⟩
theorem rule_3b1abaed1961_31 (xs : List Entry) :
    review check_3b1abaed1961_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3b1abaed1961_31 x :=
  witness _ _
example : tests check_3b1abaed1961_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第四十三条（节选）　县级以上人民政府文化主管部门应当对公共图书馆志愿服务给予必要的指导和支持。
县级以上职责
-/
def check_3b1abaed1961_43 : Rule := ⟨.countyUp, "县级以上人民政府文化主管部门", "对公共图书馆志愿服务给予必要的指导和支持", false⟩
theorem rule_3b1abaed1961_43 (xs : List Entry) :
    review check_3b1abaed1961_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3b1abaed1961_43 x :=
  witness _ _
example : tests check_3b1abaed1961_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0fc856e58f4
原文节选
第四条（节选）　县级以上人民政府应当将公共文化服务纳入本级国民经济和社会发展规划，加强公共文化设施建设、管理和维护，完善公共文化服务体系，提高公共文化服务效能。
县级以上职责
-/
def check_9e8339ab0789_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将公共文化服务纳入本级国民经济和社会发展规划，加强公共文化设施建设、管理和维护，完善公共文化服务体系，提高公共文化服务效能", false⟩
theorem rule_9e8339ab0789_4 (xs : List Entry) :
    review check_9e8339ab0789_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e8339ab0789_4 x :=
  witness _ _
example : tests check_9e8339ab0789_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第四条（节选）　县级以上人民政府应当加强公路工作的领导，协调解决公路工作中的重大问题，将公路事业纳入本地区国民经济和社会发展规划，并将政府及其有关部门从事公路管理和养护所需经费、公路管理机构行使公路行政管理职能所需经费纳入本级财政预算。
县级以上职责
-/
def check_fe13ece2359a_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强公路工作的领导，协调解决公路工作中的重大问题，将公路事业纳入本地区国民经济和社会发展规划，并将政府及其有关部门从事公路管理和养护所需经费、公路管理机构行使公路行政管理职能所需经费纳入本级财政预算", false⟩
theorem rule_fe13ece2359a_4 (xs : List Entry) :
    review check_fe13ece2359a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe13ece2359a_4 x :=
  witness _ _
example : tests check_fe13ece2359a_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第二十五条（节选）　县级以上人民政府卫生健康、中医药部门应当为辖区老年人建立统一、规范的健康档案。
县级以上职责
-/
def check_452161a4cf5b_25 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、中医药部门", "为辖区老年人建立统一、规范的健康档案", false⟩
theorem rule_452161a4cf5b_25 (xs : List Entry) :
    review check_452161a4cf5b_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_452161a4cf5b_25 x :=
  witness _ _
example : tests check_452161a4cf5b_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第二十六条（节选）　县级以上人民政府卫生健康、医保部门应当完善基层用药管理制度，保证基层医疗卫生机构药品配备，为老年人治疗常见病、慢性病用药提供方便。
县级以上职责
-/
def check_452161a4cf5b_26 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、医保部门", "完善基层用药管理制度，保证基层医疗卫生机构药品配备，为老年人治疗常见病、慢性病用药提供方便", false⟩
theorem rule_452161a4cf5b_26 (xs : List Entry) :
    review check_452161a4cf5b_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_452161a4cf5b_26 x :=
  witness _ _
example : tests check_452161a4cf5b_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第四十条（节选）　乡镇人民政府、街道办事处应当健全完善农村老年人信息管理和定期巡访制度，村（居）民委员会协助开展农村老年人信息管理和定期巡访工作，重点关爱子女长期不在身边的高龄、失能（失智）、独居的老年人。
乡镇和街道职责
-/
def check_452161a4cf5b_40 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "健全完善农村老年人信息管理和定期巡访制度，村（居）民委员会协助开展农村老年人信息管理和定期巡访工作，重点关爱子女长期不在身边的高龄、失能（失智）、独居的老年人", false⟩
theorem rule_452161a4cf5b_40 (xs : List Entry) :
    review check_452161a4cf5b_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_452161a4cf5b_40 x :=
  witness _ _
example : tests check_452161a4cf5b_40 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第四十七条（节选）　县级以上人民政府应当建立城市与农村养老机构对口支援和合作机制，通过人员培训、技术指导、设备支援等方式，提高农村养老机构服务水平。
县级以上职责
-/
def check_452161a4cf5b_47 : Rule := ⟨.countyUp, "县级以上人民政府", "建立城市与农村养老机构对口支援和合作机制，通过人员培训、技术指导、设备支援等方式，提高农村养老机构服务水平", false⟩
theorem rule_452161a4cf5b_47 (xs : List Entry) :
    review check_452161a4cf5b_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_452161a4cf5b_47 x :=
  witness _ _
example : tests check_452161a4cf5b_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第五十一条（节选）　县级以上人民政府卫生健康、民政、中医药部门应当推动养老机构与医疗机构开展双向合作，形成医疗护理与养老服务之间的转介机制，建立康复病床、预约就诊、双向转诊、急诊就诊等医疗服务绿色通道。
县级以上职责
-/
def check_452161a4cf5b_51 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政、中医药部门", "推动养老机构与医疗机构开展双向合作，形成医疗护理与养老服务之间的转介机制，建立康复病床、预约就诊、双向转诊、急诊就诊等医疗服务绿色通道", false⟩
theorem rule_452161a4cf5b_51 (xs : List Entry) :
    review check_452161a4cf5b_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_452161a4cf5b_51 x :=
  witness _ _
example : tests check_452161a4cf5b_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第五十二条（节选）　县级以上人民政府卫生健康部门应当鼓励养老机构依法设立老年医院、康复医疗中心、护理中心等医疗机构或者在其内部设置门诊部、医务室、护理站等医疗卫生服务场所。
县级以上职责
-/
def check_452161a4cf5b_52 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康部门", "鼓励养老机构依法设立老年医院、康复医疗中心、护理中心等医疗机构或者在其内部设置门诊部、医务室、护理站等医疗卫生服务场所", false⟩
theorem rule_452161a4cf5b_52 (xs : List Entry) :
    review check_452161a4cf5b_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_452161a4cf5b_52 x :=
  witness _ _
example : tests check_452161a4cf5b_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第五十三条（节选）　县级以上人民政府卫生健康、民政部门应当鼓励医疗机构依法设立养老机构、设置老年病专科和门诊。
县级以上职责
-/
def check_452161a4cf5b_53 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政部门", "鼓励医疗机构依法设立养老机构、设置老年病专科和门诊", false⟩
theorem rule_452161a4cf5b_53 (xs : List Entry) :
    review check_452161a4cf5b_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_452161a4cf5b_53 x :=
  witness _ _
example : tests check_452161a4cf5b_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第五十四条（节选）　县级以上人民政府卫生健康、民政、医保部门应当推动医疗卫生服务向家庭、社区延伸，鼓励医疗机构上门为老年人提供康复、护理等服务。
县级以上职责
-/
def check_452161a4cf5b_54 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政、医保部门", "推动医疗卫生服务向家庭、社区延伸，鼓励医疗机构上门为老年人提供康复、护理等服务", false⟩
theorem rule_452161a4cf5b_54 (xs : List Entry) :
    review check_452161a4cf5b_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_452161a4cf5b_54 x :=
  witness _ _
example : tests check_452161a4cf5b_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第五十五条（节选）　县级以上人民政府卫生健康、中医药、民政部门应当支持中医院为老年人提供医疗、护理、康复、养生等服务，充分发挥中医药在治未病、慢性病、疾病治疗和康复中的作用，推广中医药适宜技术产品和服务，增强中医药医养结合服务能力。
县级以上职责
-/
def check_452161a4cf5b_55 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、中医药、民政部门", "支持中医院为老年人提供医疗、护理、康复、养生等服务，充分发挥中医药在治未病、慢性病、疾病治疗和康复中的作用，推广中医药适宜技术产品和服务，增强中医药医养结合服务能力", false⟩
theorem rule_452161a4cf5b_55 (xs : List Entry) :
    review check_452161a4cf5b_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_452161a4cf5b_55 x :=
  witness _ _
example : tests check_452161a4cf5b_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee2c889f2d75
原文节选
第八十一条（节选）　县级以上人民政府民政部门应当设立并向社会公布养老服务监督举报电话和投诉信箱，受理投诉举报。
县级以上职责
-/
def check_452161a4cf5b_81 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "设立并向社会公布养老服务监督举报电话和投诉信箱，受理投诉举报", false⟩
theorem rule_452161a4cf5b_81 (xs : List Entry) :
    review check_452161a4cf5b_81 xs = .conflict ↔ ∃ x ∈ xs, contrary check_452161a4cf5b_81 x :=
  witness _ _
example : tests check_452161a4cf5b_81 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第七条（节选）　任何单位和个人不得侵占、无偿调拨、占用农业机械管理服务组织的房产、场地、设备和资金。
普遍禁止
-/
def check_ab3ae86e2ad9_7 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、无偿调拨、占用农业机械管理服务组织的房产、场地、设备和资金", true⟩
theorem rule_ab3ae86e2ad9_7 (xs : List Entry) :
    review check_ab3ae86e2ad9_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ab3ae86e2ad9_7 x :=
  witness _ _
example : tests check_ab3ae86e2ad9_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第十一条（节选）　各级人民政府应当积极扶持少数民族地区、边远贫困山区开展农业机械技术教育培训工作，促进农业机械化事业发展。
各级职责
-/
def check_ab3ae86e2ad9_11 : Rule := ⟨.localLevels, "各级人民政府", "积极扶持少数民族地区、边远贫困山区开展农业机械技术教育培训工作，促进农业机械化事业发展", false⟩
theorem rule_ab3ae86e2ad9_11 (xs : List Entry) :
    review check_ab3ae86e2ad9_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ab3ae86e2ad9_11 x :=
  witness _ _
example : tests check_ab3ae86e2ad9_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第五条（节选）　县级以上人民政府应当依法确定本级农业农村主管部门、市场监督管理部门和其他有关部门的农产品质量安全监督管理工作职责。
县级以上职责
-/
def check_3e277fbdb6ae_5 : Rule := ⟨.countyUp, "县级以上人民政府", "依法确定本级农业农村主管部门、市场监督管理部门和其他有关部门的农产品质量安全监督管理工作职责", false⟩
theorem rule_3e277fbdb6ae_5 (xs : List Entry) :
    review check_3e277fbdb6ae_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3e277fbdb6ae_5 x :=
  witness _ _
example : tests check_3e277fbdb6ae_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第八条（节选）　任何单位和个人不得擅自移动和损毁标示牌。
普遍禁止
-/
def check_3e277fbdb6ae_8 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动和损毁标示牌", true⟩
theorem rule_3e277fbdb6ae_8 (xs : List Entry) :
    review check_3e277fbdb6ae_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3e277fbdb6ae_8 x :=
  witness _ _
example : tests check_3e277fbdb6ae_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第四十一条（节选）　县级以上人民政府农业农村主管部门应当建立种子质量监督举报机制，公开投诉举报渠道与方式，接受社会的监督。
县级以上职责
-/
def check_b2202d0dd9e2_41 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "建立种子质量监督举报机制，公开投诉举报渠道与方式，接受社会的监督", false⟩
theorem rule_b2202d0dd9e2_41 (xs : List Entry) :
    review check_b2202d0dd9e2_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b2202d0dd9e2_41 x :=
  witness _ _
example : tests check_b2202d0dd9e2_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第三十一条（节选）　任何单位和个人不得买卖、加工、随意弃置病死动物和病害动物产品。
普遍禁止
-/
def check_77cfc6987009_31 : Rule := ⟨.publicActors, "任何单位和个人", "买卖、加工、随意弃置病死动物和病害动物产品", true⟩
theorem rule_77cfc6987009_31 (xs : List Entry) :
    review check_77cfc6987009_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_77cfc6987009_31 x :=
  witness _ _
example : tests check_77cfc6987009_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第十三条（节选）　县级以上人民政府人力资源社会保障部门应当为华侨就业提供职业指导、职业培训、职业介绍和就业援助服务。
县级以上职责
-/
def check_4e438a91b81e_13 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障部门", "为华侨就业提供职业指导、职业培训、职业介绍和就业援助服务", false⟩
theorem rule_4e438a91b81e_13 (xs : List Entry) :
    review check_4e438a91b81e_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4e438a91b81e_13 x :=
  witness _ _
example : tests check_4e438a91b81e_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第十六条（节选）　各级人民政府及其有关部门应当按照国家和省有关规定予以救助。
各级职责
-/
def check_4e438a91b81e_16 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "按照国家和省有关规定予以救助", false⟩
theorem rule_4e438a91b81e_16 (xs : List Entry) :
    review check_4e438a91b81e_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4e438a91b81e_16 x :=
  witness _ _
example : tests check_4e438a91b81e_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第五条（节选）　县级以上人民政府应当加强古树名木大树保护工作的领导，将古树名木大树保护工作所需经费列入同级财政预算。
县级以上职责
-/
def check_e79eae5b1b8a_5 : Rule := ⟨.countyUp, "县级以上人民政府", "加强古树名木大树保护工作的领导，将古树名木大树保护工作所需经费列入同级财政预算", false⟩
theorem rule_e79eae5b1b8a_5 (xs : List Entry) :
    review check_e79eae5b1b8a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e79eae5b1b8a_5 x :=
  witness _ _
example : tests check_e79eae5b1b8a_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第四十一条（节选）　县级以上人民政府及其有关部门应当为公益诉讼提起人提供查阅、复制相关资料等便利。
县级以上职责
-/
def check_e79eae5b1b8a_41 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "为公益诉讼提起人提供查阅、复制相关资料等便利", false⟩
theorem rule_e79eae5b1b8a_41 (xs : List Entry) :
    review check_e79eae5b1b8a_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e79eae5b1b8a_41 x :=
  witness _ _
example : tests check_e79eae5b1b8a_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第四十二条（节选）　县级以上人民政府应当采取保险费补贴等措施鼓励保险机构开展古树名木大树保护管理保险。
县级以上职责
-/
def check_e79eae5b1b8a_42 : Rule := ⟨.countyUp, "县级以上人民政府", "采取保险费补贴等措施鼓励保险机构开展古树名木大树保护管理保险", false⟩
theorem rule_e79eae5b1b8a_42 (xs : List Entry) :
    review check_e79eae5b1b8a_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e79eae5b1b8a_42 x :=
  witness _ _
example : tests check_e79eae5b1b8a_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第五条（节选）　各级人民政府、监察委员会、人民法院和人民检察院应当严格依法行使职权、履行职责、开展工作，贯彻落实执法司法救济保护、国家赔偿等制度，自觉接受本级人民代表大会常务委员会的监督。
各级职责
-/
def check_dd21c7ed0347_5 : Rule := ⟨.localLevels, "各级人民政府、监察委员会、人民法院和人民检察院", "严格依法行使职权、履行职责、开展工作，贯彻落实执法司法救济保护、国家赔偿等制度，自觉接受本级人民代表大会常务委员会的监督", false⟩
theorem rule_dd21c7ed0347_5 (xs : List Entry) :
    review check_dd21c7ed0347_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dd21c7ed0347_5 x :=
  witness _ _
example : tests check_dd21c7ed0347_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第五条（节选）　各级人民政府应当将噪声污染防治工作纳入环境保护规划，制定和实施有利于声环境保护的经济、技术政策和措施。
各级职责
-/
def check_b581e6e7ef0b_5 : Rule := ⟨.localLevels, "各级人民政府", "将噪声污染防治工作纳入环境保护规划，制定和实施有利于声环境保护的经济、技术政策和措施", false⟩
theorem rule_b581e6e7ef0b_5 (xs : List Entry) :
    review check_b581e6e7ef0b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b581e6e7ef0b_5 x :=
  witness _ _
example : tests check_b581e6e7ef0b_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第四条（节选）　县级以上人民政府应当对本行政区域内固体废物污染环境防治负责，制定和实施有利于固体废物污染环境防治的经济、技术政策和措施，将固体废物污染环境防治工作纳入国民经济和社会发展规划、生态环境保护规划，所需经费列入财政预算，提高固体废物源头减量、综合利用及控制污染环境的防治能力。
县级以上职责
-/
def check_8be41f09ca4b_4 : Rule := ⟨.countyUp, "县级以上人民政府", "对本行政区域内固体废物污染环境防治负责，制定和实施有利于固体废物污染环境防治的经济、技术政策和措施，将固体废物污染环境防治工作纳入国民经济和社会发展规划、生态环境保护规划，所需经费列入财政预算，提高固体废物源头减量、综合利用及控制污染环境的防治能力", false⟩
theorem rule_8be41f09ca4b_4 (xs : List Entry) :
    review check_8be41f09ca4b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8be41f09ca4b_4 x :=
  witness _ _
example : tests check_8be41f09ca4b_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当组织、督促辖区内单位和个人做好固体废物污染环境防治工作，排查隐患，配合查处固体废物污染环境违法行为。
乡镇和街道职责
-/
def check_8be41f09ca4b_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织、督促辖区内单位和个人做好固体废物污染环境防治工作，排查隐患，配合查处固体废物污染环境违法行为", false⟩
theorem rule_8be41f09ca4b_7 (xs : List Entry) :
    review check_8be41f09ca4b_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8be41f09ca4b_7 x :=
  witness _ _
example : tests check_8be41f09ca4b_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第十三条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧固体废物。
普遍禁止
-/
def check_8be41f09ca4b_13 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧固体废物", true⟩
theorem rule_8be41f09ca4b_13 (xs : List Entry) :
    review check_8be41f09ca4b_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8be41f09ca4b_13 x :=
  witness _ _
example : tests check_8be41f09ca4b_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第二十四条（节选）　县级以上人民政府应当采取符合本地实际的分类方式，加快建立生活垃圾分类投放、分类收集、分类运输、分类处理的垃圾管理系统，实现垃圾分类制度有效覆盖。
县级以上职责
-/
def check_8be41f09ca4b_24 : Rule := ⟨.countyUp, "县级以上人民政府", "采取符合本地实际的分类方式，加快建立生活垃圾分类投放、分类收集、分类运输、分类处理的垃圾管理系统，实现垃圾分类制度有效覆盖", false⟩
theorem rule_8be41f09ca4b_24 (xs : List Entry) :
    review check_8be41f09ca4b_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8be41f09ca4b_24 x :=
  witness _ _
example : tests check_8be41f09ca4b_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第二十九条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_8be41f09ca4b_29 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_8be41f09ca4b_29 (xs : List Entry) :
    review check_8be41f09ca4b_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8be41f09ca4b_29 x :=
  witness _ _
example : tests check_8be41f09ca4b_29 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第四十二条（节选）　县级以上人民政府应当根据本地实际，统筹规划，逐步建立布局合理、便捷利民、收购有序的电子废物回收体系。
县级以上职责
-/
def check_8be41f09ca4b_42 : Rule := ⟨.countyUp, "县级以上人民政府", "根据本地实际，统筹规划，逐步建立布局合理、便捷利民、收购有序的电子废物回收体系", false⟩
theorem rule_8be41f09ca4b_42 (xs : List Entry) :
    review check_8be41f09ca4b_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8be41f09ca4b_42 x :=
  witness _ _
example : tests check_8be41f09ca4b_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c46be60546
原文节选
第五条（节选）　县级以上人民政府及有关部门应当组织开展宣传活动。
县级以上职责
-/
def check_16e2b46b2076_5 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "组织开展宣传活动", false⟩
theorem rule_16e2b46b2076_5 (xs : List Entry) :
    review check_16e2b46b2076_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16e2b46b2076_5 x :=
  witness _ _
example : tests check_16e2b46b2076_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第二十三条（节选）　县级以上人民政府财政、审计行政主管部门应当加强对土地整治财政资金的监督和管理，严格资金使用方向，提高资金的使用效益。
县级以上职责
-/
def check_02ae5f3ccc9d_23 : Rule := ⟨.countyUp, "县级以上人民政府财政、审计行政主管部门", "加强对土地整治财政资金的监督和管理，严格资金使用方向，提高资金的使用效益", false⟩
theorem rule_02ae5f3ccc9d_23 (xs : List Entry) :
    review check_02ae5f3ccc9d_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_02ae5f3ccc9d_23 x :=
  witness _ _
example : tests check_02ae5f3ccc9d_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第七条（节选）　各级人民政府及其相关部门应当按照国家和省有关规定组织编制国土空间规划。
各级职责
-/
def check_8fb18be3bb51_7 : Rule := ⟨.localLevels, "各级人民政府及其相关部门", "按照国家和省有关规定组织编制国土空间规划", false⟩
theorem rule_8fb18be3bb51_7 (xs : List Entry) :
    review check_8fb18be3bb51_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8fb18be3bb51_7 x :=
  witness _ _
example : tests check_8fb18be3bb51_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第十六条（节选）　乡镇人民政府、街道办事处应当将永久基本农田的位置、范围向社会公告，并在县级人民政府自然资源主管部门的指导下设立保护标志。
乡镇和街道职责
-/
def check_8fb18be3bb51_16 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将永久基本农田的位置、范围向社会公告，并在县级人民政府自然资源主管部门的指导下设立保护标志", false⟩
theorem rule_8fb18be3bb51_16 (xs : List Entry) :
    review check_8fb18be3bb51_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8fb18be3bb51_16 x :=
  witness _ _
example : tests check_8fb18be3bb51_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eff7b7191d47
原文节选
第十条（节选）　任何单位和个人不得要求负责地方志工作的机构和编纂人员在地方志中作虚假记述。
普遍禁止
-/
def check_351b49f9a7e9_10 : Rule := ⟨.publicActors, "任何单位和个人", "要求负责地方志工作的机构和编纂人员在地方志中作虚假记述", true⟩
theorem rule_351b49f9a7e9_10 (xs : List Entry) :
    review check_351b49f9a7e9_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_351b49f9a7e9_10 x :=
  witness _ _
example : tests check_351b49f9a7e9_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8c05af184f
原文节选
第二十九条（节选）　任何单位或者个人不得擅自采掘古生物化石。
普遍禁止
-/
def check_fcf593e694bf_29 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自采掘古生物化石", true⟩
theorem rule_fcf593e694bf_29 (xs : List Entry) :
    review check_fcf593e694bf_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fcf593e694bf_29 x :=
  witness _ _
example : tests check_fcf593e694bf_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第七条（节选）　县级以上人民政府其他有关部门应当按照各自职责，协助做好城乡规划管理的有关工作。
县级以上职责
-/
def check_92bb440979f4_7 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，协助做好城乡规划管理的有关工作", false⟩
theorem rule_92bb440979f4_7 (xs : List Entry) :
    review check_92bb440979f4_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_92bb440979f4_7 x :=
  witness _ _
example : tests check_92bb440979f4_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ade24615ebd
原文节选
第三条（节选）　县级以上人民政府有关部门应当按照各自职责做好城市市容和环境卫生管理工作。
县级以上职责
-/
def check_6e072db017af_3 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照各自职责做好城市市容和环境卫生管理工作", false⟩
theorem rule_6e072db017af_3 (xs : List Entry) :
    review check_6e072db017af_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6e072db017af_3 x :=
  witness _ _
example : tests check_6e072db017af_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第九条（节选）　各级人民政府应当为社会各界参与扶贫开发活动搭建平台、畅通渠道、提供服务，全方位引导社会各界参与扶贫开发。
各级职责
-/
def check_fbfe4831ebdb_9 : Rule := ⟨.localLevels, "各级人民政府", "为社会各界参与扶贫开发活动搭建平台、畅通渠道、提供服务，全方位引导社会各界参与扶贫开发", false⟩
theorem rule_fbfe4831ebdb_9 (xs : List Entry) :
    review check_fbfe4831ebdb_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fbfe4831ebdb_9 x :=
  witness _ _
example : tests check_fbfe4831ebdb_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第三十三条（节选）　县级以上人民政府应当为贫困村、贫困户参与涉农项目投资入股、委托经营、土地流转提供指导和服务，建立健全法律、经营、道德等风险防控机制，依法保障贫困村、贫困户履行股东职责，享有股东知情权、参与权、收益权、监督权、决策权等，保护贫困村、贫困户和生产经营主体的合法权益。
县级以上职责
-/
def check_fbfe4831ebdb_33 : Rule := ⟨.countyUp, "县级以上人民政府", "为贫困村、贫困户参与涉农项目投资入股、委托经营、土地流转提供指导和服务，建立健全法律、经营、道德等风险防控机制，依法保障贫困村、贫困户履行股东职责，享有股东知情权、参与权、收益权、监督权、决策权等，保护贫困村、贫困户和生产经营主体的合法权益", false⟩
theorem rule_fbfe4831ebdb_33 (xs : List Entry) :
    review check_fbfe4831ebdb_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fbfe4831ebdb_33 x :=
  witness _ _
example : tests check_fbfe4831ebdb_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第七十七条（节选）　任何单位和个人不得滞留、截留、挪用、侵占和贪污扶贫资金。
普遍禁止
-/
def check_fbfe4831ebdb_77 : Rule := ⟨.publicActors, "任何单位和个人", "滞留、截留、挪用、侵占和贪污扶贫资金", true⟩
theorem rule_fbfe4831ebdb_77 (xs : List Entry) :
    review check_fbfe4831ebdb_77 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fbfe4831ebdb_77 x :=
  witness _ _
example : tests check_fbfe4831ebdb_77 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省大数据发展应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b117001877c4e
原文节选
第二十九条（节选）　县级以上人民政府行业主管部门应当按照大数据应用场景开放机制要求，采取措施推动开放本行业应用场景，促进场景培育、实施和示范性场景推广。
县级以上职责
-/
def check_825fbb2010b8_29 : Rule := ⟨.countyUp, "县级以上人民政府行业主管部门", "按照大数据应用场景开放机制要求，采取措施推动开放本行业应用场景，促进场景培育、实施和示范性场景推广", false⟩
theorem rule_825fbb2010b8_29 (xs : List Entry) :
    review check_825fbb2010b8_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_825fbb2010b8_29 x :=
  witness _ _
example : tests check_825fbb2010b8_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第四条（节选）　县级以上人民政府应当推行大气污染防治工作政务公开，为公众监督政府及相关部门的大气污染防治工作提供便利。
县级以上职责
-/
def check_af8aece8f9ad_4 : Rule := ⟨.countyUp, "县级以上人民政府", "推行大气污染防治工作政务公开，为公众监督政府及相关部门的大气污染防治工作提供便利", false⟩
theorem rule_af8aece8f9ad_4 (xs : List Entry) :
    review check_af8aece8f9ad_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_af8aece8f9ad_4 x :=
  witness _ _
example : tests check_af8aece8f9ad_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第三十条（节选）　县级以上人民政府及有关职能部门应当依法对环境公益诉讼提起人提供查阅、复制相关资料等便利。
县级以上职责
-/
def check_af8aece8f9ad_30 : Rule := ⟨.countyUp, "县级以上人民政府及有关职能部门", "依法对环境公益诉讼提起人提供查阅、复制相关资料等便利", false⟩
theorem rule_af8aece8f9ad_30 (xs : List Entry) :
    review check_af8aece8f9ad_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_af8aece8f9ad_30 x :=
  witness _ _
example : tests check_af8aece8f9ad_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第五十一条（节选）　县级以上人民政府市场监管、商务主管部门应当加强批发、零售成品油质量的监督检查。
县级以上职责
-/
def check_af8aece8f9ad_51 : Rule := ⟨.countyUp, "县级以上人民政府市场监管、商务主管部门", "加强批发、零售成品油质量的监督检查", false⟩
theorem rule_af8aece8f9ad_51 (xs : List Entry) :
    review check_af8aece8f9ad_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_af8aece8f9ad_51 x :=
  witness _ _
example : tests check_af8aece8f9ad_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当支持本辖区内学前教育发展。
乡镇和街道职责
-/
def check_6a8eee119388_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "支持本辖区内学前教育发展", false⟩
theorem rule_6a8eee119388_4 (xs : List Entry) :
    review check_6a8eee119388_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a8eee119388_4 x :=
  witness _ _
example : tests check_6a8eee119388_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第七条（节选）　县级以上人民政府应当建立同人口变化相协调的学前教育资源供给机制，优化区域资源配置。
县级以上职责
-/
def check_6a8eee119388_7 : Rule := ⟨.countyUp, "县级以上人民政府", "建立同人口变化相协调的学前教育资源供给机制，优化区域资源配置", false⟩
theorem rule_6a8eee119388_7 (xs : List Entry) :
    review check_6a8eee119388_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a8eee119388_7 x :=
  witness _ _
example : tests check_6a8eee119388_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第二十六条（节选）　县级以上人民政府应当优化教育财政投入支出结构，加强学前教育财政经费保障，逐步提高学前教育支持水平，确保学前教育财政经费专款专用，保障学前教育事业发展。
县级以上职责
-/
def check_6a8eee119388_26 : Rule := ⟨.countyUp, "县级以上人民政府", "优化教育财政投入支出结构，加强学前教育财政经费保障，逐步提高学前教育支持水平，确保学前教育财政经费专款专用，保障学前教育事业发展", false⟩
theorem rule_6a8eee119388_26 (xs : List Entry) :
    review check_6a8eee119388_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a8eee119388_26 x :=
  witness _ _
example : tests check_6a8eee119388_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第五条（节选）　各级人民政府应当加强安全生产基础设施建设和安全生产监管能力建设，所需经费列入本级预算。
各级职责
-/
def check_440172a91365_5 : Rule := ⟨.localLevels, "各级人民政府", "加强安全生产基础设施建设和安全生产监管能力建设，所需经费列入本级预算", false⟩
theorem rule_440172a91365_5 (xs : List Entry) :
    review check_440172a91365_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_440172a91365_5 x :=
  witness _ _
example : tests check_440172a91365_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第六条（节选）　乡、镇人民政府和街道办事处应当加强对村（居）民委员会安全生产工作的指导。
乡镇和街道职责
-/
def check_440172a91365_6 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "加强对村（居）民委员会安全生产工作的指导", false⟩
theorem rule_440172a91365_6 (xs : List Entry) :
    review check_440172a91365_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_440172a91365_6 x :=
  witness _ _
example : tests check_440172a91365_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第四十九条（节选）　乡、镇人民政府和街道办事处应当按照法律、行政法规的规定实施行政处罚。
乡镇和街道职责
-/
def check_440172a91365_49 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "按照法律、行政法规的规定实施行政处罚", false⟩
theorem rule_440172a91365_49 (xs : List Entry) :
    review check_440172a91365_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_440172a91365_49 x :=
  witness _ _
example : tests check_440172a91365_49 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第五十三条（节选）　县级以上人民政府负有安全生产监督管理职责的部门应当制定本行业、本领域生产安全事故应急预案，建立完善本行业、本领域安全生产应急资源数据库和应急指挥机制，建立重大事故风险监测监控及预警预报体系，配备必要的监测设备和设施。
县级以上职责
-/
def check_440172a91365_53 : Rule := ⟨.countyUp, "县级以上人民政府负有安全生产监督管理职责的部门", "制定本行业、本领域生产安全事故应急预案，建立完善本行业、本领域安全生产应急资源数据库和应急指挥机制，建立重大事故风险监测监控及预警预报体系，配备必要的监测设备和设施", false⟩
theorem rule_440172a91365_53 (xs : List Entry) :
    review check_440172a91365_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_440172a91365_53 x :=
  witness _ _
example : tests check_440172a91365_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第八条（节选）　村民委员会、居民委员会应当配备专兼职工作人员，依法协助人民政府管理宗教事务。
村居委员会职责
-/
def check_5ca8e990f689_8 : Rule := ⟨.committees, "村民委员会、居民委员会", "配备专兼职工作人员，依法协助人民政府管理宗教事务", false⟩
theorem rule_5ca8e990f689_8 (xs : List Entry) :
    review check_5ca8e990f689_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5ca8e990f689_8 x :=
  witness _ _
example : tests check_5ca8e990f689_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第四十条（节选）　任何组织和个人不得诱使和强迫未成年人参加宗教活动。
普遍禁止
-/
def check_5ca8e990f689_40 : Rule := ⟨.publicActors, "任何组织和个人", "诱使和强迫未成年人参加宗教活动", true⟩
theorem rule_5ca8e990f689_40 (xs : List Entry) :
    review check_5ca8e990f689_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5ca8e990f689_40 x :=
  witness _ _
example : tests check_5ca8e990f689_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第四十七条（节选）　任何组织或者个人不得利用捐资助学等公益慈善，以及项目合作等活动进行传教。
普遍禁止
-/
def check_5ca8e990f689_47 : Rule := ⟨.publicActors, "任何组织或者个人", "利用捐资助学等公益慈善，以及项目合作等活动进行传教", true⟩
theorem rule_5ca8e990f689_47 (xs : List Entry) :
    review check_5ca8e990f689_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5ca8e990f689_47 x :=
  witness _ _
example : tests check_5ca8e990f689_47 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c2bbbdd5e3c5c
原文节选
第十条（节选）　各级人民政府、监察委员会、人民法院、人民检察院应当加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作。
各级职责
-/
def check_e614d2d8eabb_10 : Rule := ⟨.localLevels, "各级人民政府、监察委员会、人民法院、人民检察院", "加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作", false⟩
theorem rule_e614d2d8eabb_10 (xs : List Entry) :
    review check_e614d2d8eabb_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e614d2d8eabb_10 x :=
  witness _ _
example : tests check_e614d2d8eabb_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第二十六条（节选）　县级以上人民政府应当对社区信息化建设进行统筹规划和实施，鼓励和支持居民委员会运用现代信息技术服务居民。
县级以上职责
-/
def check_39e9a4982da2_26 : Rule := ⟨.countyUp, "县级以上人民政府", "对社区信息化建设进行统筹规划和实施，鼓励和支持居民委员会运用现代信息技术服务居民", false⟩
theorem rule_39e9a4982da2_26 (xs : List Entry) :
    review check_39e9a4982da2_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39e9a4982da2_26 x :=
  witness _ _
example : tests check_39e9a4982da2_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第十七条（节选）　任何组织和个人不得通过网络以文字、图片、音视频等形式，实施侵害妇女合法权益的行为。
普遍禁止
-/
def check_8c87335f528a_17 : Rule := ⟨.publicActors, "任何组织和个人", "通过网络以文字、图片、音视频等形式，实施侵害妇女合法权益的行为", true⟩
theorem rule_8c87335f528a_17 (xs : List Entry) :
    review check_8c87335f528a_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8c87335f528a_17 x :=
  witness _ _
example : tests check_8c87335f528a_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第十八条（节选）　任何组织和个人不得歧视被拐卖、绑架的妇女。
普遍禁止
-/
def check_8c87335f528a_18 : Rule := ⟨.publicActors, "任何组织和个人", "歧视被拐卖、绑架的妇女", true⟩
theorem rule_8c87335f528a_18 (xs : List Entry) :
    review check_8c87335f528a_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8c87335f528a_18 x :=
  witness _ _
example : tests check_8c87335f528a_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第二十四条（节选）　村（居）民委员会应当协助政府做好相关工作。
村居委员会职责
-/
def check_8c87335f528a_24 : Rule := ⟨.committees, "村（居）民委员会", "协助政府做好相关工作", false⟩
theorem rule_8c87335f528a_24 (xs : List Entry) :
    review check_8c87335f528a_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8c87335f528a_24 x :=
  witness _ _
example : tests check_8c87335f528a_24 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ef2562a217390
原文节选
第二十九条（节选）　县级以上人民政府应当对村级综合服务设施建设给予支持。
县级以上职责
-/
def check_9c33de8baf07_29 : Rule := ⟨.countyUp, "县级以上人民政府", "对村级综合服务设施建设给予支持", false⟩
theorem rule_9c33de8baf07_29 (xs : List Entry) :
    review check_9c33de8baf07_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9c33de8baf07_29 x :=
  witness _ _
example : tests check_9c33de8baf07_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc68530cb8
原文节选
第十九条（节选）　县级以上人民政府应当建立健全小额贷款担保体系，支持和鼓励小额贷款担保服务机构和担保企业为劳动者、企业的小额贷款提供担保服务，根据市场需要，积极鼓励金融机构改进金融服务，加大对自主创业劳动者的信贷支持。
县级以上职责
-/
def check_4517c8e3a9c4_19 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全小额贷款担保体系，支持和鼓励小额贷款担保服务机构和担保企业为劳动者、企业的小额贷款提供担保服务，根据市场需要，积极鼓励金融机构改进金融服务，加大对自主创业劳动者的信贷支持", false⟩
theorem rule_4517c8e3a9c4_19 (xs : List Entry) :
    review check_4517c8e3a9c4_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4517c8e3a9c4_19 x :=
  witness _ _
example : tests check_4517c8e3a9c4_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第六条（节选）　任何组织和个人不得阻挠和限制。
普遍禁止
-/
def check_43176c0f8570_6 : Rule := ⟨.publicActors, "任何组织和个人", "阻挠和限制", true⟩
theorem rule_43176c0f8570_6 (xs : List Entry) :
    review check_43176c0f8570_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43176c0f8570_6 x :=
  witness _ _
example : tests check_43176c0f8570_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第九条（节选）　任何单位和个人不得阻挠和干涉。
普遍禁止
-/
def check_43176c0f8570_9 : Rule := ⟨.publicActors, "任何单位和个人", "阻挠和干涉", true⟩
theorem rule_43176c0f8570_9 (xs : List Entry) :
    review check_43176c0f8570_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43176c0f8570_9 x :=
  witness _ _
example : tests check_43176c0f8570_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第四条（节选）　县级以上人民政府其他部门应当按照各自的职责，做好市政公用事业特许经营的有关工作。
县级以上职责
-/
def check_68dfe638cb55_4 : Rule := ⟨.countyUp, "县级以上人民政府其他部门", "按照各自的职责，做好市政公用事业特许经营的有关工作", false⟩
theorem rule_68dfe638cb55_4 (xs : List Entry) :
    review check_68dfe638cb55_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_68dfe638cb55_4 x :=
  witness _ _
example : tests check_68dfe638cb55_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第七条（节选）　各级人民政府应当建立社会参与机制，保障公众对特许经营活动的有效监督。
各级职责
-/
def check_68dfe638cb55_7 : Rule := ⟨.localLevels, "各级人民政府", "建立社会参与机制，保障公众对特许经营活动的有效监督", false⟩
theorem rule_68dfe638cb55_7 (xs : List Entry) :
    review check_68dfe638cb55_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_68dfe638cb55_7 x :=
  witness _ _
example : tests check_68dfe638cb55_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第七条（节选）　各级人民政府公安、国家安全、文化和旅游、教育、财政、税务、市场监管等有关部门应当按照各自的职责，配合广播电视行政管理部门做好广播电视的管理工作。
各级职责
-/
def check_375899f30040_7 : Rule := ⟨.localLevels, "各级人民政府公安、国家安全、文化和旅游、教育、财政、税务、市场监管等有关部门", "按照各自的职责，配合广播电视行政管理部门做好广播电视的管理工作", false⟩
theorem rule_375899f30040_7 (xs : List Entry) :
    review check_375899f30040_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_375899f30040_7 x :=
  witness _ _
example : tests check_375899f30040_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第六条（节选）　县级以上人民政府兵役机关应当会同相关部门加强对本行政区域内征兵工作的监督检查。
县级以上职责
-/
def check_26decd41d314_6 : Rule := ⟨.countyUp, "县级以上人民政府兵役机关", "会同相关部门加强对本行政区域内征兵工作的监督检查", false⟩
theorem rule_26decd41d314_6 (xs : List Entry) :
    review check_26decd41d314_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_26decd41d314_6 x :=
  witness _ _
example : tests check_26decd41d314_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae47ff497884
原文节选
第十二条（节选）　县级以上人民政府征兵办公室应当采取职能部门派驻等方式充实配备工作人员，配套专用办公场所，完善办公制度，加强业务培训，推进征兵办公室常态化运行。
县级以上职责
-/
def check_26decd41d314_12 : Rule := ⟨.countyUp, "县级以上人民政府征兵办公室", "采取职能部门派驻等方式充实配备工作人员，配套专用办公场所，完善办公制度，加强业务培训，推进征兵办公室常态化运行", false⟩
theorem rule_26decd41d314_12 (xs : List Entry) :
    review check_26decd41d314_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_26decd41d314_12 x :=
  witness _ _
example : tests check_26decd41d314_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第五条（节选）　县级以上人民政府应当将政府数据共享开放工作纳入本行政区域国民经济和社会发展规划，相关工作所需经费纳入同级财政预算。
县级以上职责
-/
def check_edf5d9e01731_5 : Rule := ⟨.countyUp, "县级以上人民政府", "将政府数据共享开放工作纳入本行政区域国民经济和社会发展规划，相关工作所需经费纳入同级财政预算", false⟩
theorem rule_edf5d9e01731_5 (xs : List Entry) :
    review check_edf5d9e01731_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_edf5d9e01731_5 x :=
  witness _ _
example : tests check_edf5d9e01731_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第三十四条（节选）　县级以上人民政府市场监管部门应当依职权加强数据流通交易主体、数据交易场所以及数据流通交易活动的监管，强化反垄断和反不正当竞争。
县级以上职责
-/
def check_10153274ecca_34 : Rule := ⟨.countyUp, "县级以上人民政府市场监管部门", "依职权加强数据流通交易主体、数据交易场所以及数据流通交易活动的监管，强化反垄断和反不正当竞争", false⟩
theorem rule_10153274ecca_34 (xs : List Entry) :
    review check_10153274ecca_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_10153274ecca_34 x :=
  witness _ _
example : tests check_10153274ecca_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府和精神文明建设工作指导机构要求，做好本辖区文明行为促进工作。
乡镇和街道职责
-/
def check_0b7bbd2bd614_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照上级人民政府和精神文明建设工作指导机构要求，做好本辖区文明行为促进工作", false⟩
theorem rule_0b7bbd2bd614_6 (xs : List Entry) :
    review check_0b7bbd2bd614_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b7bbd2bd614_6 x :=
  witness _ _
example : tests check_0b7bbd2bd614_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300d0d8f56851
原文节选
第二十一条（节选）　任何单位和个人不得伪造、涂改文物审核标识。
普遍禁止
-/
def check_75e862d2e613_21 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、涂改文物审核标识", true⟩
theorem rule_75e862d2e613_21 (xs : List Entry) :
    review check_75e862d2e613_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_75e862d2e613_21 x :=
  witness _ _
example : tests check_75e862d2e613_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第十三条（节选）　县级以上人民政府应当制定政策，引导本行政区域内的粘土砖生产企业转产新型墙体材料。
县级以上职责
-/
def check_4a6f1fae5f98_13 : Rule := ⟨.countyUp, "县级以上人民政府", "制定政策，引导本行政区域内的粘土砖生产企业转产新型墙体材料", false⟩
theorem rule_4a6f1fae5f98_13 (xs : List Entry) :
    review check_4a6f1fae5f98_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a6f1fae5f98_13 x :=
  witness _ _
example : tests check_4a6f1fae5f98_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第二十八条（节选）　各级人民政府、旅游主管部门及有关部门应当加强对旅游资源和环境保护的宣传工作，增强旅游经营者、旅游者和旅游地居民的资源和环境保护意识。
各级职责
-/
def check_c368abf7ef45_28 : Rule := ⟨.localLevels, "各级人民政府、旅游主管部门及有关部门", "加强对旅游资源和环境保护的宣传工作，增强旅游经营者、旅游者和旅游地居民的资源和环境保护意识", false⟩
theorem rule_c368abf7ef45_28 (xs : List Entry) :
    review check_c368abf7ef45_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c368abf7ef45_28 x :=
  witness _ _
example : tests check_c368abf7ef45_28 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第六十二条（节选）　县级以上人民政府应当组织旅游主管部门、有关主管部门和市场监督管理、交通等执法部门对相关旅游经营行为实施监督检查。
县级以上职责
-/
def check_c368abf7ef45_62 : Rule := ⟨.countyUp, "县级以上人民政府", "组织旅游主管部门、有关主管部门和市场监督管理、交通等执法部门对相关旅游经营行为实施监督检查", false⟩
theorem rule_c368abf7ef45_62 (xs : List Entry) :
    review check_c368abf7ef45_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c368abf7ef45_62 x :=
  witness _ _
example : tests check_c368abf7ef45_62 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第四十五条（节选）　任何组织或者个人不得以限制人身自由、暴力胁迫等侵害未成年人身心健康的方式对未成年人沉迷网络进行干预。
普遍禁止
-/
def check_89d8fa268aac_45 : Rule := ⟨.publicActors, "任何组织或者个人", "以限制人身自由、暴力胁迫等侵害未成年人身心健康的方式对未成年人沉迷网络进行干预", true⟩
theorem rule_89d8fa268aac_45 (xs : List Entry) :
    review check_89d8fa268aac_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_89d8fa268aac_45 x :=
  witness _ _
example : tests check_89d8fa268aac_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7cb1b200d5c
原文节选
第五十三条（节选）　县级以上人民政府应当鼓励和支持学校、公办文化体育场馆在国家法定节假日、休息日及寒暑假期将文化体育活动设施对未成年人免费或者优惠开放。
县级以上职责
-/
def check_89d8fa268aac_53 : Rule := ⟨.countyUp, "县级以上人民政府", "鼓励和支持学校、公办文化体育场馆在国家法定节假日、休息日及寒暑假期将文化体育活动设施对未成年人免费或者优惠开放", false⟩
theorem rule_89d8fa268aac_53 (xs : List Entry) :
    review check_89d8fa268aac_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_89d8fa268aac_53 x :=
  witness _ _
example : tests check_89d8fa268aac_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24d8f9c18e7
原文节选
第六条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_62ffca8ef43f_6 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_62ffca8ef43f_6 (xs : List Entry) :
    review check_62ffca8ef43f_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62ffca8ef43f_6 x :=
  witness _ _
example : tests check_62ffca8ef43f_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第四条（节选）　任何单位和个人不得非法占用、转让林地和擅自改变林地用途。
普遍禁止
-/
def check_8c6fef6b2cdb_4 : Rule := ⟨.publicActors, "任何单位和个人", "非法占用、转让林地和擅自改变林地用途", true⟩
theorem rule_8c6fef6b2cdb_4 (xs : List Entry) :
    review check_8c6fef6b2cdb_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8c6fef6b2cdb_4 x :=
  witness _ _
example : tests check_8c6fef6b2cdb_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第五条（节选）　各级人民政府及其有关部门应当按照各自职责，协同做好林木种苗管理工作。
各级职责
-/
def check_bf9b91065aed_5 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "按照各自职责，协同做好林木种苗管理工作", false⟩
theorem rule_bf9b91065aed_5 (xs : List Entry) :
    review check_bf9b91065aed_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf9b91065aed_5 x :=
  witness _ _
example : tests check_bf9b91065aed_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第十五条（节选）　县级以上人民政府应当加强林木种业科技创新能力建设，促进林木种业科技成果转化，维护林木种业科技人员的合法权益。
县级以上职责
-/
def check_bf9b91065aed_15 : Rule := ⟨.countyUp, "县级以上人民政府", "加强林木种业科技创新能力建设，促进林木种业科技成果转化，维护林木种业科技人员的合法权益", false⟩
theorem rule_bf9b91065aed_15 (xs : List Entry) :
    review check_bf9b91065aed_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf9b91065aed_15 x :=
  witness _ _
example : tests check_bf9b91065aed_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第二十一条（节选）　县级以上人民政府林业行政主管部门应当对森林公园管理组织保护森林资源的情况进行监督检查。
县级以上职责
-/
def check_3449659e2555_21 : Rule := ⟨.countyUp, "县级以上人民政府林业行政主管部门", "对森林公园管理组织保护森林资源的情况进行监督检查", false⟩
theorem rule_3449659e2555_21 (xs : List Entry) :
    review check_3449659e2555_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3449659e2555_21 x :=
  witness _ _
example : tests check_3449659e2555_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第八条（节选）　任何单位或者个人不得妨碍森林、林木、林地流转。
普遍禁止
-/
def check_99079c04de67_8 : Rule := ⟨.publicActors, "任何单位或者个人", "妨碍森林、林木、林地流转", true⟩
theorem rule_99079c04de67_8 (xs : List Entry) :
    review check_99079c04de67_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_99079c04de67_8 x :=
  witness _ _
example : tests check_99079c04de67_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第十一条（节选）　各级人民政府及其森林防火指挥机构、林业主管部门应当组织开展经常性的森林防火宣传，普及森林防火法律、法规、规章和森林防火安全常识，增强全民的森林防火意识。
各级职责
-/
def check_ac5a545a3520_11 : Rule := ⟨.localLevels, "各级人民政府及其森林防火指挥机构、林业主管部门", "组织开展经常性的森林防火宣传，普及森林防火法律、法规、规章和森林防火安全常识，增强全民的森林防火意识", false⟩
theorem rule_ac5a545a3520_11 (xs : List Entry) :
    review check_ac5a545a3520_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac5a545a3520_11 x :=
  witness _ _
example : tests check_ac5a545a3520_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第十五条（节选）　村（居）民委员会应当督促用火单位或者个人采取相关防火措施。
村居委员会职责
-/
def check_ac5a545a3520_15 : Rule := ⟨.committees, "村（居）民委员会", "督促用火单位或者个人采取相关防火措施", false⟩
theorem rule_ac5a545a3520_15 (xs : List Entry) :
    review check_ac5a545a3520_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac5a545a3520_15 x :=
  witness _ _
example : tests check_ac5a545a3520_15 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第二十条（节选）　各级人民政府应当按照综合防灾减灾规划和森林防火规划，加强森林防火基础设施建设，储备必要的森林防火物资，根据实际需要整合、完善森林防火指挥信息系统，逐步实现资源共享。
各级职责
-/
def check_ac5a545a3520_20 : Rule := ⟨.localLevels, "各级人民政府", "按照综合防灾减灾规划和森林防火规划，加强森林防火基础设施建设，储备必要的森林防火物资，根据实际需要整合、完善森林防火指挥信息系统，逐步实现资源共享", false⟩
theorem rule_ac5a545a3520_20 (xs : List Entry) :
    review check_ac5a545a3520_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac5a545a3520_20 x :=
  witness _ _
example : tests check_ac5a545a3520_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第三十条（节选）　县级以上人民政府及其有关部门应当有计划地兴建、改建、扩建残疾人文化、体育活动场所，鼓励帮助残疾人参加各种文化、体育、娱乐活动。
县级以上职责
-/
def check_0cb752a9e8f6_30 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "有计划地兴建、改建、扩建残疾人文化、体育活动场所，鼓励帮助残疾人参加各种文化、体育、娱乐活动", false⟩
theorem rule_0cb752a9e8f6_30 (xs : List Entry) :
    review check_0cb752a9e8f6_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0cb752a9e8f6_30 x :=
  witness _ _
example : tests check_0cb752a9e8f6_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3229e75197d
原文节选
第四条（节选）　各级人民政府应当对边远、贫困、少数民族地区的母婴保健工作给予扶持。
各级职责
-/
def check_2cdefc8ea881_4 : Rule := ⟨.localLevels, "各级人民政府", "对边远、贫困、少数民族地区的母婴保健工作给予扶持", false⟩
theorem rule_2cdefc8ea881_4 (xs : List Entry) :
    review check_2cdefc8ea881_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2cdefc8ea881_4 x :=
  witness _ _
example : tests check_2cdefc8ea881_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第三条（节选）　各级人民政府应当将民办教育事业纳入国民经济和社会发展规划。
各级职责
-/
def check_eaf112ff735c_3 : Rule := ⟨.localLevels, "各级人民政府", "将民办教育事业纳入国民经济和社会发展规划", false⟩
theorem rule_eaf112ff735c_3 (xs : List Entry) :
    review check_eaf112ff735c_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eaf112ff735c_3 x :=
  witness _ _
example : tests check_eaf112ff735c_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第十九条（节选）　县级以上人民政府住房和城乡建设行政主管部门应当按照国家要求和本省建筑节能专项规划，制定既有建筑节能改造计划，报同级人民政府批准后实施。
县级以上职责
-/
def check_0149c14be79d_19 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设行政主管部门", "按照国家要求和本省建筑节能专项规划，制定既有建筑节能改造计划，报同级人民政府批准后实施", false⟩
theorem rule_0149c14be79d_19 (xs : List Entry) :
    review check_0149c14be79d_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0149c14be79d_19 x :=
  witness _ _
example : tests check_0149c14be79d_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贵州省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe9429f2edf
原文节选
第四十一条（节选）　县级以上人民政府应当安排民用建筑节能资金，用于支持民用建筑节能的科学技术研究和标准制定、既有建筑围护结构改造、可再生能源利用以及民用建筑节能示范工程、节能项目推广。
县级以上职责
-/
def check_0149c14be79d_41 : Rule := ⟨.countyUp, "县级以上人民政府", "安排民用建筑节能资金，用于支持民用建筑节能的科学技术研究和标准制定、既有建筑围护结构改造、可再生能源利用以及民用建筑节能示范工程、节能项目推广", false⟩
theorem rule_0149c14be79d_41 (xs : List Entry) :
    review check_0149c14be79d_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0149c14be79d_41 x :=
  witness _ _
example : tests check_0149c14be79d_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
