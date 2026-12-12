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

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第三十七条（节选）　县级以上人民政府交通运输主管部门应当推进城乡交通一体化，加快通往主要景区、乡村旅游点、旅游特色村道路交通建设，配合旅游主管部门完善高速公路、国道、省道以及通往主要景区和重点乡村旅游点旅游道路的旅游指示标识。
县级以上职责
-/
def check_09bd5585ebde_37 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "推进城乡交通一体化，加快通往主要景区、乡村旅游点、旅游特色村道路交通建设，配合旅游主管部门完善高速公路、国道、省道以及通往主要景区和重点乡村旅游点旅游道路的旅游指示标识", false⟩
theorem rule_09bd5585ebde_37 (xs : List Entry) :
    review check_09bd5585ebde_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_09bd5585ebde_37 x :=
  witness _ _
example : tests check_09bd5585ebde_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第四十五条（节选）　县级以上人民政府旅游主管部门应当加强对导游执业的监督，建立导游服务评价和奖惩制度。
县级以上职责
-/
def check_09bd5585ebde_45 : Rule := ⟨.countyUp, "县级以上人民政府旅游主管部门", "加强对导游执业的监督，建立导游服务评价和奖惩制度", false⟩
theorem rule_09bd5585ebde_45 (xs : List Entry) :
    review check_09bd5585ebde_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_09bd5585ebde_45 x :=
  witness _ _
example : tests check_09bd5585ebde_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第五十五条（节选）　任何单位或者个人不得非法获取、使用或者披露旅游经营者的营销计划、销售渠道、客户名单以及其他商业秘密。
普遍禁止
-/
def check_09bd5585ebde_55 : Rule := ⟨.publicActors, "任何单位或者个人", "非法获取、使用或者披露旅游经营者的营销计划、销售渠道、客户名单以及其他商业秘密", true⟩
theorem rule_09bd5585ebde_55 (xs : List Entry) :
    review check_09bd5585ebde_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_09bd5585ebde_55 x :=
  witness _ _
example : tests check_09bd5585ebde_55 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第六条（节选）　居民委员会、村民委员会应当设置专人专岗负责未成年人保护工作，协助政府有关部门宣传未成年人保护方面的法律法规，指导、帮助和监督未成年人的父母或者其他监护人依法履行监护职责。
村居委员会职责
-/
def check_bb709dcc5de3_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "设置专人专岗负责未成年人保护工作，协助政府有关部门宣传未成年人保护方面的法律法规，指导、帮助和监督未成年人的父母或者其他监护人依法履行监护职责", false⟩
theorem rule_bb709dcc5de3_6 (xs : List Entry) :
    review check_bb709dcc5de3_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bb709dcc5de3_6 x :=
  witness _ _
example : tests check_bb709dcc5de3_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第四十条（节选）　任何组织或者个人不得以侵害未成年人身心健康的方式对未成年人沉迷网络进行干预。
普遍禁止
-/
def check_bb709dcc5de3_40 : Rule := ⟨.publicActors, "任何组织或者个人", "以侵害未成年人身心健康的方式对未成年人沉迷网络进行干预", true⟩
theorem rule_bb709dcc5de3_40 (xs : List Entry) :
    review check_bb709dcc5de3_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bb709dcc5de3_40 x :=
  witness _ _
example : tests check_bb709dcc5de3_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第二十条（节选）　任何单位和个人不得要求机动车所有人和使用人到指定的机动车排放检验机构进行排放检验。
普遍禁止
-/
def check_8020718a9deb_20 : Rule := ⟨.publicActors, "任何单位和个人", "要求机动车所有人和使用人到指定的机动车排放检验机构进行排放检验", true⟩
theorem rule_8020718a9deb_20 (xs : List Entry) :
    review check_8020718a9deb_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8020718a9deb_20 x :=
  witness _ _
example : tests check_8020718a9deb_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第二十七条（节选）　县级以上人民政府标准化行政主管部门应当会同有关部门对社会关注度高、实施影响力大的地方标准建立联合通报机制，及时向社会发布。
县级以上职责
-/
def check_9a2c971c9263_27 : Rule := ⟨.countyUp, "县级以上人民政府标准化行政主管部门", "会同有关部门对社会关注度高、实施影响力大的地方标准建立联合通报机制，及时向社会发布", false⟩
theorem rule_9a2c971c9263_27 (xs : List Entry) :
    review check_9a2c971c9263_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9a2c971c9263_27 x :=
  witness _ _
example : tests check_9a2c971c9263_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第十三条（节选）　任何单位或者个人不得伪造档案。
普遍禁止
-/
def check_053f8eff7652_13 : Rule := ⟨.publicActors, "任何单位或者个人", "伪造档案", true⟩
theorem rule_053f8eff7652_13 (xs : List Entry) :
    review check_053f8eff7652_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_053f8eff7652_13 x :=
  witness _ _
example : tests check_053f8eff7652_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第二十一条（节选）　县级以上人民政府农业农村、卫生健康、市场监督管理、药品监督管理等部门应当加强农产品和食品药品安全监管，减少因有毒有害食品、药品导致的残疾。
县级以上职责
-/
def check_3fb46c567450_21 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、卫生健康、市场监督管理、药品监督管理等部门", "加强农产品和食品药品安全监管，减少因有毒有害食品、药品导致的残疾", false⟩
theorem rule_3fb46c567450_21 (xs : List Entry) :
    review check_3fb46c567450_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3fb46c567450_21 x :=
  witness _ _
example : tests check_3fb46c567450_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第七条（节选）　县级以上人民政府及其有关部门应当对在民族团结进步事业中取得显著成绩的单位和个人，按照有关规定给予表彰、奖励。
县级以上职责
-/
def check_a9a5c0a9a0a5_7 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "对在民族团结进步事业中取得显著成绩的单位和个人，按照有关规定给予表彰、奖励", false⟩
theorem rule_a9a5c0a9a0a5_7 (xs : List Entry) :
    review check_a9a5c0a9a0a5_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a9a5c0a9a0a5_7 x :=
  witness _ _
example : tests check_a9a5c0a9a0a5_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第十四条（节选）　乡镇人民政府、街道办事处应当将社区民族工作纳入网格化综合管理平台，组织社区各民族开展多种形式的互动交流活动，提高社区民族工作服务管理水平。
乡镇和街道职责
-/
def check_a9a5c0a9a0a5_14 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将社区民族工作纳入网格化综合管理平台，组织社区各民族开展多种形式的互动交流活动，提高社区民族工作服务管理水平", false⟩
theorem rule_a9a5c0a9a0a5_14 (xs : List Entry) :
    review check_a9a5c0a9a0a5_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a9a5c0a9a0a5_14 x :=
  witness _ _
example : tests check_a9a5c0a9a0a5_14 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第二十六条（节选）　任何组织和个人不得擅自变更公民的民族成份。
普遍禁止
-/
def check_a9a5c0a9a0a5_26 : Rule := ⟨.publicActors, "任何组织和个人", "擅自变更公民的民族成份", true⟩
theorem rule_a9a5c0a9a0a5_26 (xs : List Entry) :
    review check_a9a5c0a9a0a5_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a9a5c0a9a0a5_26 x :=
  witness _ _
example : tests check_a9a5c0a9a0a5_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第三十条（节选）　县级以上人民政府应当制定和执行既有建筑节能改造的激励政策，推动社会资金参与既有建筑节能改造。
县级以上职责
-/
def check_0962f592862f_30 : Rule := ⟨.countyUp, "县级以上人民政府", "制定和执行既有建筑节能改造的激励政策，推动社会资金参与既有建筑节能改造", false⟩
theorem rule_0962f592862f_30 (xs : List Entry) :
    review check_0962f592862f_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0962f592862f_30 x :=
  witness _ _
example : tests check_0962f592862f_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第二十四条（节选）　任何单位和个人不得利用互联网等传播渠道，以侮辱、诽谤等方式恶意侵害民营经济组织及其经营者的人格权益。
普遍禁止
-/
def check_84990a8038d7_24 : Rule := ⟨.publicActors, "任何单位和个人", "利用互联网等传播渠道，以侮辱、诽谤等方式恶意侵害民营经济组织及其经营者的人格权益", true⟩
theorem rule_84990a8038d7_24 (xs : List Entry) :
    review check_84990a8038d7_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_84990a8038d7_24 x :=
  witness _ _
example : tests check_84990a8038d7_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第四十四条（节选）　县级以上人民政府及其商务、发展改革、司法行政、市场监督管理等有关部门应当在开拓国际市场、境外投资、维护海外合法利益等方面加强对民营经济组织的指导和服务，建立健全涉外法律、政策、风险提示等方面综合服务机制，组织民营经济组织及其经营者参加对外贸易、境外投资、贸易摩擦应对等方面的培训。
县级以上职责
-/
def check_84990a8038d7_44 : Rule := ⟨.countyUp, "县级以上人民政府及其商务、发展改革、司法行政、市场监督管理等有关部门", "在开拓国际市场、境外投资、维护海外合法利益等方面加强对民营经济组织的指导和服务，建立健全涉外法律、政策、风险提示等方面综合服务机制，组织民营经济组织及其经营者参加对外贸易、境外投资、贸易摩擦应对等方面的培训", false⟩
theorem rule_84990a8038d7_44 (xs : List Entry) :
    review check_84990a8038d7_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_84990a8038d7_44 x :=
  witness _ _
example : tests check_84990a8038d7_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e62a9f1551a
原文节选
第五条（节选）　县级以上人民政府及其有关部门以及气象主管机构应当采取多种形式，开展气候资源保护和开发利用法律法规以及相关知识的宣传教育和科学普及，倡导能源节约、低碳发展、绿色消费，增强社会公众对气候资源保护和开发利用的意识。
县级以上职责
-/
def check_a4432ed75afa_5 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门以及气象主管机构", "采取多种形式，开展气候资源保护和开发利用法律法规以及相关知识的宣传教育和科学普及，倡导能源节约、低碳发展、绿色消费，增强社会公众对气候资源保护和开发利用的意识", false⟩
theorem rule_a4432ed75afa_5 (xs : List Entry) :
    review check_a4432ed75afa_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a4432ed75afa_5 x :=
  witness _ _
example : tests check_a4432ed75afa_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01e62a9f1551a
原文节选
第八条（节选）　任何组织和个人不得向未经批准的境外组织、机构和个人提供气候资源探测场所和气候资源探测资料。
普遍禁止
-/
def check_a4432ed75afa_8 : Rule := ⟨.publicActors, "任何组织和个人", "向未经批准的境外组织、机构和个人提供气候资源探测场所和气候资源探测资料", true⟩
theorem rule_a4432ed75afa_8 (xs : List Entry) :
    review check_a4432ed75afa_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a4432ed75afa_8 x :=
  witness _ _
example : tests check_a4432ed75afa_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第九条（节选）　县级以上人民政府、有关部门应当向社会宣传普及气象灾害防御知识，组织气象灾害应急演练并开展气象灾害防御措施检查，提高社会公众避险、避灾、自救、互救的应对能力。
县级以上职责
-/
def check_be091daf549b_9 : Rule := ⟨.countyUp, "县级以上人民政府、有关部门", "向社会宣传普及气象灾害防御知识，组织气象灾害应急演练并开展气象灾害防御措施检查，提高社会公众避险、避灾、自救、互救的应对能力", false⟩
theorem rule_be091daf549b_9 (xs : List Entry) :
    review check_be091daf549b_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_be091daf549b_9 x :=
  witness _ _
example : tests check_be091daf549b_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11b52226dc2
原文节选
第十一条（节选）　县级以上人民政府应当加强气象灾害监测、预警、调查、评估和应急服务系统基础设施建设，根据本地区气象灾害防御工作的需要建设移动气象台，并在城镇显著位置设立气象灾害预警信号播发设施。
县级以上职责
-/
def check_be091daf549b_11 : Rule := ⟨.countyUp, "县级以上人民政府", "加强气象灾害监测、预警、调查、评估和应急服务系统基础设施建设，根据本地区气象灾害防御工作的需要建设移动气象台，并在城镇显著位置设立气象灾害预警信号播发设施", false⟩
theorem rule_be091daf549b_11 (xs : List Entry) :
    review check_be091daf549b_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_be091daf549b_11 x :=
  witness _ _
example : tests check_be091daf549b_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文节选
第八条（节选）　县级以上人民政府及其有关部门应当按照气象设施建设规划的要求，合理安排气象设施建设用地，保障气象设施建设顺利进行。
县级以上职责
-/
def check_ccd185ade6df_8 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "按照气象设施建设规划的要求，合理安排气象设施建设用地，保障气象设施建设顺利进行", false⟩
theorem rule_ccd185ade6df_8 (xs : List Entry) :
    review check_ccd185ade6df_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ccd185ade6df_8 x :=
  witness _ _
example : tests check_ccd185ade6df_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df8e6795c49a8
原文节选
第三十二条（节选）　各级人民政府应当多渠道筹措资金，保障水土保持投入。
各级职责
-/
def check_30cb59a90895_32 : Rule := ⟨.localLevels, "各级人民政府", "多渠道筹措资金，保障水土保持投入", false⟩
theorem rule_30cb59a90895_32 (xs : List Entry) :
    review check_30cb59a90895_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30cb59a90895_32 x :=
  witness _ _
example : tests check_30cb59a90895_32 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第十八条（节选）　县级以上人民政府应当根据上级人民政府批准的水污染物排放总量控制计划，结合本地实际组织制定并实施本行政区域内的水污染物排放总量控制实施方案。
县级以上职责
-/
def check_8979e7549857_18 : Rule := ⟨.countyUp, "县级以上人民政府", "根据上级人民政府批准的水污染物排放总量控制计划，结合本地实际组织制定并实施本行政区域内的水污染物排放总量控制实施方案", false⟩
theorem rule_8979e7549857_18 (xs : List Entry) :
    review check_8979e7549857_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8979e7549857_18 x :=
  witness _ _
example : tests check_8979e7549857_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第四十一条（节选）　任何单位和个人不得向雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾等废弃物。
普遍禁止
-/
def check_8979e7549857_41 : Rule := ⟨.publicActors, "任何单位和个人", "向雨水收集口、雨水管道排放或者倾倒污水、污物和垃圾等废弃物", true⟩
theorem rule_8979e7549857_41 (xs : List Entry) :
    review check_8979e7549857_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8979e7549857_41 x :=
  witness _ _
example : tests check_8979e7549857_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第四十九条（节选）　县级以上人民政府应当合理划定养殖区、限养区，依法规范、限制使用抗生素等化学药品。
县级以上职责
-/
def check_8979e7549857_49 : Rule := ⟨.countyUp, "县级以上人民政府", "合理划定养殖区、限养区，依法规范、限制使用抗生素等化学药品", false⟩
theorem rule_8979e7549857_49 (xs : List Entry) :
    review check_8979e7549857_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8979e7549857_49 x :=
  witness _ _
example : tests check_8979e7549857_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助上级人民政府有关部门做好水资源开发、利用、节约和保护的有关工作。
乡镇和街道职责
-/
def check_c2914e3a6f34_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助上级人民政府有关部门做好水资源开发、利用、节约和保护的有关工作", false⟩
theorem rule_c2914e3a6f34_5 (xs : List Entry) :
    review check_c2914e3a6f34_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2914e3a6f34_5 x :=
  witness _ _
example : tests check_c2914e3a6f34_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第十五条（节选）　县级以上人民政府水行政主管部门和生态环境、自然资源等部门应当按照职责分工，建立健全水文水资源、水环境监测预警体系，加强地表水和地下水的水量、水质和水位监测，实现监测信息共享。
县级以上职责
-/
def check_c2914e3a6f34_15 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门和生态环境、自然资源等部门", "按照职责分工，建立健全水文水资源、水环境监测预警体系，加强地表水和地下水的水量、水质和水位监测，实现监测信息共享", false⟩
theorem rule_c2914e3a6f34_15 (xs : List Entry) :
    review check_c2914e3a6f34_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2914e3a6f34_15 x :=
  witness _ _
example : tests check_c2914e3a6f34_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第四十三条（节选）　乡镇人民政府、街道办事处应当按照有关规定建立健全行政村和船主的船舶安全责任制，确定专（兼）职安全管理人员，落实渡口运营人的安全管理责任，做好辖区内乡镇船舶、渡口的安全管理工作。
乡镇和街道职责
-/
def check_be691cf34257_43 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照有关规定建立健全行政村和船主的船舶安全责任制，确定专（兼）职安全管理人员，落实渡口运营人的安全管理责任，做好辖区内乡镇船舶、渡口的安全管理工作", false⟩
theorem rule_be691cf34257_43 (xs : List Entry) :
    review check_be691cf34257_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_be691cf34257_43 x :=
  witness _ _
example : tests check_be691cf34257_43 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第三十四条（节选）　县级以上人民政府应当通过规划建设、政府购买服务等形式，保障货物卸载的场地需求。
县级以上职责
-/
def check_766ff4c17d8e_34 : Rule := ⟨.countyUp, "县级以上人民政府", "通过规划建设、政府购买服务等形式，保障货物卸载的场地需求", false⟩
theorem rule_766ff4c17d8e_34 (xs : List Entry) :
    review check_766ff4c17d8e_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_766ff4c17d8e_34 x :=
  witness _ _
example : tests check_766ff4c17d8e_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第三条（节选）　县级以上人民政府应当将法律援助经费列入本级财政预算，根据本地经济发展状况，逐步增加财政投入，保障法律援助事业与经济、社会协调发展。
县级以上职责
-/
def check_5df19917c446_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将法律援助经费列入本级财政预算，根据本地经济发展状况，逐步增加财政投入，保障法律援助事业与经济、社会协调发展", false⟩
theorem rule_5df19917c446_3 (xs : List Entry) :
    review check_5df19917c446_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5df19917c446_3 x :=
  witness _ _
example : tests check_5df19917c446_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第二十三条（节选）　各级人民政府、司法行政部门应当对在法律援助工作中做出突出贡献的单位和个人给予表彰、奖励。
各级职责
-/
def check_5df19917c446_23 : Rule := ⟨.localLevels, "各级人民政府、司法行政部门", "对在法律援助工作中做出突出贡献的单位和个人给予表彰、奖励", false⟩
theorem rule_5df19917c446_23 (xs : List Entry) :
    review check_5df19917c446_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5df19917c446_23 x :=
  witness _ _
example : tests check_5df19917c446_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第十八条（节选）　县级以上人民政府公安、民政、人力资源社会保障、卫生和计划生育等部门和信访工作机构应当按照职责，加强对流动人口、失业人员、进城务工人员、农村留守人员和信访人等城乡居民的法治宣传教育，引导其学法守法，提高依法维护自身合法权益的能力。
县级以上职责
-/
def check_4a81bc7ce7e2_18 : Rule := ⟨.countyUp, "县级以上人民政府公安、民政、人力资源社会保障、卫生和计划生育等部门和信访工作机构", "按照职责，加强对流动人口、失业人员、进城务工人员、农村留守人员和信访人等城乡居民的法治宣传教育，引导其学法守法，提高依法维护自身合法权益的能力", false⟩
theorem rule_4a81bc7ce7e2_18 (xs : List Entry) :
    review check_4a81bc7ce7e2_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a81bc7ce7e2_18 x :=
  witness _ _
example : tests check_4a81bc7ce7e2_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第二十四条（节选）　县级以上人民政府文化、新闻出版广电等部门应当加强法治文化建设，组织开展多种形式的法治文艺创作和法治文化宣传活动。
县级以上职责
-/
def check_4a81bc7ce7e2_24 : Rule := ⟨.countyUp, "县级以上人民政府文化、新闻出版广电等部门", "加强法治文化建设，组织开展多种形式的法治文艺创作和法治文化宣传活动", false⟩
theorem rule_4a81bc7ce7e2_24 (xs : List Entry) :
    review check_4a81bc7ce7e2_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a81bc7ce7e2_24 x :=
  witness _ _
example : tests check_4a81bc7ce7e2_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a89216d73
原文节选
第二十八条（节选）　县级以上人民政府司法行政部门应当在法治宣传教育月，集中组织开展法律咨询、法治讲座、法律知识竞赛等多种形式的法治宣传教育活动。
县级以上职责
-/
def check_4a81bc7ce7e2_28 : Rule := ⟨.countyUp, "县级以上人民政府司法行政部门", "在法治宣传教育月，集中组织开展法律咨询、法治讲座、法律知识竞赛等多种形式的法治宣传教育活动", false⟩
theorem rule_4a81bc7ce7e2_28 (xs : List Entry) :
    review check_4a81bc7ce7e2_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a81bc7ce7e2_28 x :=
  witness _ _
example : tests check_4a81bc7ce7e2_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第二十条（节选）　任何单位或者个人不得伪造、涂改、转借、转让测绘资质证书。
普遍禁止
-/
def check_c01ec17fe3ce_20 : Rule := ⟨.publicActors, "任何单位或者个人", "伪造、涂改、转借、转让测绘资质证书", true⟩
theorem rule_c01ec17fe3ce_20 (xs : List Entry) :
    review check_c01ec17fe3ce_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c01ec17fe3ce_20 x :=
  witness _ _
example : tests check_c01ec17fe3ce_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第三十六条（节选）　县级以上人民政府应当制定财政、金融、科技、人才等方面的激励措施，支持企业自主创新和开发各类地理信息产品，推进地理信息产业结构调整和优化升级，促进地理信息产业与其他产业融合发展。
县级以上职责
-/
def check_c01ec17fe3ce_36 : Rule := ⟨.countyUp, "县级以上人民政府", "制定财政、金融、科技、人才等方面的激励措施，支持企业自主创新和开发各类地理信息产品，推进地理信息产业结构调整和优化升级，促进地理信息产业与其他产业融合发展", false⟩
theorem rule_c01ec17fe3ce_36 (xs : List Entry) :
    review check_c01ec17fe3ce_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c01ec17fe3ce_36 x :=
  witness _ _
example : tests check_c01ec17fe3ce_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e106880fd5568
原文节选
第三十条（节选）　任何单位和个人不得妨碍现场指挥对海上搜寻救助的协调和指挥。
普遍禁止
-/
def check_b778c354ebb3_30 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍现场指挥对海上搜寻救助的协调和指挥", true⟩
theorem rule_b778c354ebb3_30 (xs : List Entry) :
    review check_b778c354ebb3_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b778c354ebb3_30 x :=
  witness _ _
example : tests check_b778c354ebb3_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第七条（节选）　县级以上人民政府及其有关部门应当按照国家和省有关规定，落实国家综合性消防救援队伍人员、政府专职消防员优待保障政策。
县级以上职责
-/
def check_ca9dd422bfcd_7 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "按照国家和省有关规定，落实国家综合性消防救援队伍人员、政府专职消防员优待保障政策", false⟩
theorem rule_ca9dd422bfcd_7 (xs : List Entry) :
    review check_ca9dd422bfcd_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca9dd422bfcd_7 x :=
  witness _ _
example : tests check_ca9dd422bfcd_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第四十条（节选）　县级以上人民政府住房城乡建设等有关部门应当依法对机构及其从业人员的服务活动加强监督管理。
县级以上职责
-/
def check_ca9dd422bfcd_40 : Rule := ⟨.countyUp, "县级以上人民政府住房城乡建设等有关部门", "依法对机构及其从业人员的服务活动加强监督管理", false⟩
theorem rule_ca9dd422bfcd_40 (xs : List Entry) :
    review check_ca9dd422bfcd_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca9dd422bfcd_40 x :=
  witness _ _
example : tests check_ca9dd422bfcd_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第四十二条（节选）　县级以上人民政府应急管理部门、消防救援机构应当加强消防法律、法规、规章的宣传，协调有关部门组织本行业、领域消防安全教育培训工作，督促、指导、协助有关单位开展消防宣传教育，帮助公民掌握消防安全知识。
县级以上职责
-/
def check_ca9dd422bfcd_42 : Rule := ⟨.countyUp, "县级以上人民政府应急管理部门、消防救援机构", "加强消防法律、法规、规章的宣传，协调有关部门组织本行业、领域消防安全教育培训工作，督促、指导、协助有关单位开展消防宣传教育，帮助公民掌握消防安全知识", false⟩
theorem rule_ca9dd422bfcd_42 (xs : List Entry) :
    review check_ca9dd422bfcd_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca9dd422bfcd_42 x :=
  witness _ _
example : tests check_ca9dd422bfcd_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ebc87b257b5
原文节选
第十一条（节选）　设区的市级以上人民政府生态环境主管部门应当加强对湖泊水生态环境质量的监测。
市级以上职责
-/
def check_b88a6d440bb4_11 : Rule := ⟨.prefectureUp, "设区的市级以上人民政府生态环境主管部门", "加强对湖泊水生态环境质量的监测", false⟩
theorem rule_b88a6d440bb4_11 (xs : List Entry) :
    review check_b88a6d440bb4_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b88a6d440bb4_11 x :=
  witness _ _
example : tests check_b88a6d440bb4_11 .prefecture .province .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当依法做好湿地保护的相关工作，村民委员会、居民委员会组织群众予以协助。
乡镇和街道职责
-/
def check_e416b85a7b66_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好湿地保护的相关工作，村民委员会、居民委员会组织群众予以协助", false⟩
theorem rule_e416b85a7b66_5 (xs : List Entry) :
    review check_e416b85a7b66_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e416b85a7b66_5 x :=
  witness _ _
example : tests check_e416b85a7b66_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第十五条（节选）　任何单位和个人不得擅自移动或者破坏湿地保护标志。
普遍禁止
-/
def check_e416b85a7b66_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏湿地保护标志", true⟩
theorem rule_e416b85a7b66_15 (xs : List Entry) :
    review check_e416b85a7b66_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e416b85a7b66_15 x :=
  witness _ _
example : tests check_e416b85a7b66_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第三十条（节选）　各级人民政府应当根据湿地分类利用指导意见，鼓励、引导单位和个人开展符合湿地保护要求的生态旅游、生态农业、生态教育、自然体验等活动，合理控制种植养殖等湿地利用规模，依法保障湿地所有者、使用者的合法权益。
各级职责
-/
def check_e416b85a7b66_30 : Rule := ⟨.localLevels, "各级人民政府", "根据湿地分类利用指导意见，鼓励、引导单位和个人开展符合湿地保护要求的生态旅游、生态农业、生态教育、自然体验等活动，合理控制种植养殖等湿地利用规模，依法保障湿地所有者、使用者的合法权益", false⟩
theorem rule_e416b85a7b66_30 (xs : List Entry) :
    review check_e416b85a7b66_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e416b85a7b66_30 x :=
  witness _ _
example : tests check_e416b85a7b66_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第四十四条（节选）　县级以上人民政府林业主管部门及其他有关部门应当按照职责分工，指导、监督自然保护地管理机构做好湿地保护工作。
县级以上职责
-/
def check_e416b85a7b66_44 : Rule := ⟨.countyUp, "县级以上人民政府林业主管部门及其他有关部门", "按照职责分工，指导、监督自然保护地管理机构做好湿地保护工作", false⟩
theorem rule_e416b85a7b66_44 (xs : List Entry) :
    review check_e416b85a7b66_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e416b85a7b66_44 x :=
  witness _ _
example : tests check_e416b85a7b66_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第五十三条（节选）　任何单位和个人不得违规强制物业服务人代收有关费用和提供无偿服务。
普遍禁止
-/
def check_4a45af942e52_53 : Rule := ⟨.publicActors, "任何单位和个人", "违规强制物业服务人代收有关费用和提供无偿服务", true⟩
theorem rule_4a45af942e52_53 (xs : List Entry) :
    review check_4a45af942e52_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a45af942e52_53 x :=
  witness _ _
example : tests check_4a45af942e52_53 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第四十五条（节选）　县级以上人民政府应当建立与特殊教育办学规模、培养成本、办学质量等相适应的经费保障机制，多种渠道筹措经费，并根据需要设立特殊教育专项补助款。
县级以上职责
-/
def check_8055cd1bac91_45 : Rule := ⟨.countyUp, "县级以上人民政府", "建立与特殊教育办学规模、培养成本、办学质量等相适应的经费保障机制，多种渠道筹措经费，并根据需要设立特殊教育专项补助款", false⟩
theorem rule_8055cd1bac91_45 (xs : List Entry) :
    review check_8055cd1bac91_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8055cd1bac91_45 x :=
  witness _ _
example : tests check_8055cd1bac91_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第四十六条（节选）　县级以上人民政府应当按照标准及时足额拨付特殊教育生均公用经费。
县级以上职责
-/
def check_8055cd1bac91_46 : Rule := ⟨.countyUp, "县级以上人民政府", "按照标准及时足额拨付特殊教育生均公用经费", false⟩
theorem rule_8055cd1bac91_46 (xs : List Entry) :
    review check_8055cd1bac91_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8055cd1bac91_46 x :=
  witness _ _
example : tests check_8055cd1bac91_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第六条（节选）　县级以上人民政府生活垃圾主管部门应当组织生活垃圾集中收集、运输、处理设施对公众开放，建立生活垃圾分类示范教育基地。
县级以上职责
-/
def check_199caf521fb5_6 : Rule := ⟨.countyUp, "县级以上人民政府生活垃圾主管部门", "组织生活垃圾集中收集、运输、处理设施对公众开放，建立生活垃圾分类示范教育基地", false⟩
theorem rule_199caf521fb5_6 (xs : List Entry) :
    review check_199caf521fb5_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_199caf521fb5_6 x :=
  witness _ _
example : tests check_199caf521fb5_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f73381b0277d
原文节选
第二十五条（节选）　县级以上人民政府农业农村、卫生健康、海洋、林业等部门应当加强转基因生物环境释放的风险评估，保障转基因生物环境释放安全。
县级以上职责
-/
def check_94236d90bf1d_25 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、卫生健康、海洋、林业等部门", "加强转基因生物环境释放的风险评估，保障转基因生物环境释放安全", false⟩
theorem rule_94236d90bf1d_25 (xs : List Entry) :
    review check_94236d90bf1d_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_94236d90bf1d_25 x :=
  witness _ _
example : tests check_94236d90bf1d_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第十一条（节选）　任何单位和个人不得破坏和擅自移动电力设施保护标志、安全标志。
普遍禁止
-/
def check_eb386d22c9e8_11 : Rule := ⟨.publicActors, "任何单位和个人", "破坏和擅自移动电力设施保护标志、安全标志", true⟩
theorem rule_eb386d22c9e8_11 (xs : List Entry) :
    review check_eb386d22c9e8_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb386d22c9e8_11 x :=
  witness _ _
example : tests check_eb386d22c9e8_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第三十二条（节选）　任何单位和个人不得擅自迁移、更动供电企业用电计量装置及相关装置。
普遍禁止
-/
def check_eb386d22c9e8_32 : Rule := ⟨.publicActors, "任何单位和个人", "擅自迁移、更动供电企业用电计量装置及相关装置", true⟩
theorem rule_eb386d22c9e8_32 (xs : List Entry) :
    review check_eb386d22c9e8_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb386d22c9e8_32 x :=
  witness _ _
example : tests check_eb386d22c9e8_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第二十二条（节选）　任何单位和个人不得妨碍、阻碍管道企业进行日常巡护、检测、维修保养等作业活动。
普遍禁止
-/
def check_f8adb0b432aa_22 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍、阻碍管道企业进行日常巡护、检测、维修保养等作业活动", true⟩
theorem rule_f8adb0b432aa_22 (xs : List Entry) :
    review check_f8adb0b432aa_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8adb0b432aa_22 x :=
  witness _ _
example : tests check_f8adb0b432aa_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第四条（节选）　任何组织和个人不得以社会科学普及为名从事危害国家安全、荣誉和利益，损害公共利益或者他人合法权益的活动。
普遍禁止
-/
def check_43925676c8d7_4 : Rule := ⟨.publicActors, "任何组织和个人", "以社会科学普及为名从事危害国家安全、荣誉和利益，损害公共利益或者他人合法权益的活动", true⟩
theorem rule_43925676c8d7_4 (xs : List Entry) :
    review check_43925676c8d7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43925676c8d7_4 x :=
  witness _ _
example : tests check_43925676c8d7_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第十五条（节选）　村民委员会、居民委员会应当针对村民、居民的需求，开展以环境保护、节约资源、健康卫生、移风易俗和反对愚昧迷信、陈规陋习等为重点内容的社会科学普及活动。
村居委员会职责
-/
def check_43925676c8d7_15 : Rule := ⟨.committees, "村民委员会、居民委员会", "针对村民、居民的需求，开展以环境保护、节约资源、健康卫生、移风易俗和反对愚昧迷信、陈规陋习等为重点内容的社会科学普及活动", false⟩
theorem rule_43925676c8d7_15 (xs : List Entry) :
    review check_43925676c8d7_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43925676c8d7_15 x :=
  witness _ _
example : tests check_43925676c8d7_15 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内的社区矫正工作。
乡镇和街道职责
-/
def check_510e976a94a3_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内的社区矫正工作", false⟩
theorem rule_510e976a94a3_7 (xs : List Entry) :
    review check_510e976a94a3_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_510e976a94a3_7 x :=
  witness _ _
example : tests check_510e976a94a3_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第十二条（节选）　县级以上人民政府司法行政、民政等部门应当引导、扶持社会组织参与社区矫正工作。
县级以上职责
-/
def check_510e976a94a3_12 : Rule := ⟨.countyUp, "县级以上人民政府司法行政、民政等部门", "引导、扶持社会组织参与社区矫正工作", false⟩
theorem rule_510e976a94a3_12 (xs : List Entry) :
    review check_510e976a94a3_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_510e976a94a3_12 x :=
  witness _ _
example : tests check_510e976a94a3_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第四十条（节选）　县级以上人民政府教育、人力资源社会保障等部门应当依法保障社区矫正对象在复学升学等方面享有的权利，依法处理歧视在校社区矫正对象的行为，保护个人隐私，并督促学校配合社区矫正机构对在校社区矫正对象进行监督管理和教育帮扶。
县级以上职责
-/
def check_510e976a94a3_40 : Rule := ⟨.countyUp, "县级以上人民政府教育、人力资源社会保障等部门", "依法保障社区矫正对象在复学升学等方面享有的权利，依法处理歧视在校社区矫正对象的行为，保护个人隐私，并督促学校配合社区矫正机构对在校社区矫正对象进行监督管理和教育帮扶", false⟩
theorem rule_510e976a94a3_40 (xs : List Entry) :
    review check_510e976a94a3_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_510e976a94a3_40 x :=
  witness _ _
example : tests check_510e976a94a3_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文节选
第二十三条（节选）　各级人民政府人口和计划生育、卫生、食品药品监督管理、公安、人事、监察等行政部门应当密切配合，依法查处违法鉴定胎儿性别和选择性别终止妊娠的行为。
各级职责
-/
def check_5dbd15b1fc65_23 : Rule := ⟨.localLevels, "各级人民政府人口和计划生育、卫生、食品药品监督管理、公安、人事、监察等行政部门", "密切配合，依法查处违法鉴定胎儿性别和选择性别终止妊娠的行为", false⟩
theorem rule_5dbd15b1fc65_23 (xs : List Entry) :
    review check_5dbd15b1fc65_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5dbd15b1fc65_23 x :=
  witness _ _
example : tests check_5dbd15b1fc65_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第三十九条（节选）　乡镇人民政府、街道办事处应当根据工作需要成立社区戒毒、社区康复工作领导小组，明确具体承担社区戒毒、社区康复工作的机构，按照规定配备专职工作人员，并向社会公布社区戒毒、社区康复工作机构的地址和联系方式。
乡镇和街道职责
-/
def check_6858842852fa_39 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据工作需要成立社区戒毒、社区康复工作领导小组，明确具体承担社区戒毒、社区康复工作的机构，按照规定配备专职工作人员，并向社会公布社区戒毒、社区康复工作机构的地址和联系方式", false⟩
theorem rule_6858842852fa_39 (xs : List Entry) :
    review check_6858842852fa_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6858842852fa_39 x :=
  witness _ _
example : tests check_6858842852fa_39 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第五十三条（节选）　各级人民政府和公安、司法行政、卫生和计划生育、人力资源社会保障等部门应当采取措施，加强对禁毒工作人员的职业保护，防范和减少禁毒工作中的职业风险。
各级职责
-/
def check_6858842852fa_53 : Rule := ⟨.localLevels, "各级人民政府和公安、司法行政、卫生和计划生育、人力资源社会保障等部门", "采取措施，加强对禁毒工作人员的职业保护，防范和减少禁毒工作中的职业风险", false⟩
theorem rule_6858842852fa_53 (xs : List Entry) :
    review check_6858842852fa_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6858842852fa_53 x :=
  witness _ _
example : tests check_6858842852fa_53 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第四十四条（节选）　县级以上人民政府农业农村、林业主管部门应当加强种子试验示范、质量监测、技术推广等服务设施和能力建设，推动种业科技资源共享，健全完善种业发展服务体系。
县级以上职责
-/
def check_d9e5e12fe0d8_44 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业主管部门", "加强种子试验示范、质量监测、技术推广等服务设施和能力建设，推动种业科技资源共享，健全完善种业发展服务体系", false⟩
theorem rule_d9e5e12fe0d8_44 (xs : List Entry) :
    review check_d9e5e12fe0d8_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d9e5e12fe0d8_44 x :=
  witness _ _
example : tests check_d9e5e12fe0d8_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第四十九条（节选）　县级以上人民政府农业农村、林业主管部门应当加强对种质资源保护、品种选育和种子生产经营等活动实施监督管理，建立完善种子质量追溯体系，依法规范市场秩序，维护种子使用者合法权益。
县级以上职责
-/
def check_d9e5e12fe0d8_49 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业主管部门", "加强对种质资源保护、品种选育和种子生产经营等活动实施监督管理，建立完善种子质量追溯体系，依法规范市场秩序，维护种子使用者合法权益", false⟩
theorem rule_d9e5e12fe0d8_49 (xs : List Entry) :
    review check_d9e5e12fe0d8_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d9e5e12fe0d8_49 x :=
  witness _ _
example : tests check_d9e5e12fe0d8_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第五十三条（节选）　县级以上人民政府农业农村、林业主管部门或者有关综合行政执法部门应当加强种子执法，依法查处生产经营假、劣种子和侵犯植物新品种权等违法行为，保护种子生产经营者和使用者的合法权益，维护公平竞争的市场秩序。
县级以上职责
-/
def check_d9e5e12fe0d8_53 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业主管部门或者有关综合行政执法部门", "加强种子执法，依法查处生产经营假、劣种子和侵犯植物新品种权等违法行为，保护种子生产经营者和使用者的合法权益，维护公平竞争的市场秩序", false⟩
theorem rule_d9e5e12fe0d8_53 (xs : List Entry) :
    review check_d9e5e12fe0d8_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d9e5e12fe0d8_53 x :=
  witness _ _
example : tests check_d9e5e12fe0d8_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第五十五条（节选）　县级以上人民政府农业农村、林业主管部门或者有关综合行政执法部门应当健全完善种子投诉和举报制度，公开投诉和举报方式，并对接到的投诉和举报依法进行处理。
县级以上职责
-/
def check_d9e5e12fe0d8_55 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业主管部门或者有关综合行政执法部门", "健全完善种子投诉和举报制度，公开投诉和举报方式，并对接到的投诉和举报依法进行处理", false⟩
theorem rule_d9e5e12fe0d8_55 (xs : List Entry) :
    review check_d9e5e12fe0d8_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d9e5e12fe0d8_55 x :=
  witness _ _
example : tests check_d9e5e12fe0d8_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c9db5460
原文节选
第三条（节选）　各级人民政府应当保护科普组织和科普工作者的合法权益，鼓励科普组织和科普工作者自主开展科普活动，支持社会力量按照市场运行机制依法兴办科普事业，促进科普工作对外合作和交流。
各级职责
-/
def check_26cb8dfb4534_3 : Rule := ⟨.localLevels, "各级人民政府", "保护科普组织和科普工作者的合法权益，鼓励科普组织和科普工作者自主开展科普活动，支持社会力量按照市场运行机制依法兴办科普事业，促进科普工作对外合作和交流", false⟩
theorem rule_26cb8dfb4534_3 (xs : List Entry) :
    review check_26cb8dfb4534_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_26cb8dfb4534_3 x :=
  witness _ _
example : tests check_26cb8dfb4534_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c9db5460
原文节选
第四条（节选）　县级以上人民政府应当建立科普工作协调制度，负责制定本行政区域内科普工作发展规划，协调、指导本行政区域的科普工作。
县级以上职责
-/
def check_26cb8dfb4534_4 : Rule := ⟨.countyUp, "县级以上人民政府", "建立科普工作协调制度，负责制定本行政区域内科普工作发展规划，协调、指导本行政区域的科普工作", false⟩
theorem rule_26cb8dfb4534_4 (xs : List Entry) :
    review check_26cb8dfb4534_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_26cb8dfb4534_4 x :=
  witness _ _
example : tests check_26cb8dfb4534_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第五十七条（节选）　县级以上人民政府财政、科学技术部门应当会同有关部门完善财政科研经费管理，健全财政性科技资金绩效评价制度，改进财政性科技资金的使用方式，提高资金配置效率和使用效益。
县级以上职责
-/
def check_4b91f803c4ce_57 : Rule := ⟨.countyUp, "县级以上人民政府财政、科学技术部门", "会同有关部门完善财政科研经费管理，健全财政性科技资金绩效评价制度，改进财政性科技资金的使用方式，提高资金配置效率和使用效益", false⟩
theorem rule_4b91f803c4ce_57 (xs : List Entry) :
    review check_4b91f803c4ce_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4b91f803c4ce_57 x :=
  witness _ _
example : tests check_4b91f803c4ce_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第六十一条（节选）　县级以上人民政府及其科学技术行政部门、相关行业主管部门应当加强科研诚信建设，全面推行科研诚信承诺制，完善对科研失信行为的预防、调查、处理和修复机制。
县级以上职责
-/
def check_4b91f803c4ce_61 : Rule := ⟨.countyUp, "县级以上人民政府及其科学技术行政部门、相关行业主管部门", "加强科研诚信建设，全面推行科研诚信承诺制，完善对科研失信行为的预防、调查、处理和修复机制", false⟩
theorem rule_4b91f803c4ce_61 (xs : List Entry) :
    review check_4b91f803c4ce_61 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4b91f803c4ce_61 x :=
  witness _ _
example : tests check_4b91f803c4ce_61 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当确定相关机构和人员，履行本辖区内突发事件应急保障工作职责。
乡镇和街道职责
-/
def check_b3e14f148fa0_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "确定相关机构和人员，履行本辖区内突发事件应急保障工作职责", false⟩
theorem rule_b3e14f148fa0_7 (xs : List Entry) :
    review check_b3e14f148fa0_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3e14f148fa0_7 x :=
  witness _ _
example : tests check_b3e14f148fa0_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第三十六条（节选）　居民委员会、村民委员会应当协助乡镇人民政府、街道办事处开展应急知识宣传普及、应急疏散演练、维护社会治安、风险隐患排查等工作。
村居委员会职责
-/
def check_b3e14f148fa0_36 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助乡镇人民政府、街道办事处开展应急知识宣传普及、应急疏散演练、维护社会治安、风险隐患排查等工作", false⟩
theorem rule_b3e14f148fa0_36 (xs : List Entry) :
    review check_b3e14f148fa0_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3e14f148fa0_36 x :=
  witness _ _
example : tests check_b3e14f148fa0_36 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第八十二条（节选）　任何单位和个人不得故意编造、传播有关突发事件事态发展或者应急处置工作的虚假信息。
普遍禁止
-/
def check_b3e14f148fa0_82 : Rule := ⟨.publicActors, "任何单位和个人", "故意编造、传播有关突发事件事态发展或者应急处置工作的虚假信息", true⟩
theorem rule_b3e14f148fa0_82 (xs : List Entry) :
    review check_b3e14f148fa0_82 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3e14f148fa0_82 x :=
  witness _ _
example : tests check_b3e14f148fa0_82 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第四条（节选）　县级以上人民政府应当承担保障本行政区域内粮食安全的具体责任。
县级以上职责
-/
def check_3d89f5a2f877_4 : Rule := ⟨.countyUp, "县级以上人民政府", "承担保障本行政区域内粮食安全的具体责任", false⟩
theorem rule_3d89f5a2f877_4 (xs : List Entry) :
    review check_3d89f5a2f877_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d89f5a2f877_4 x :=
  witness _ _
example : tests check_3d89f5a2f877_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第二十八条（节选）　任何单位和个人不得挤占、挪用、克扣政府粮食储备财政补贴、信贷资金。
普遍禁止
-/
def check_3d89f5a2f877_28 : Rule := ⟨.publicActors, "任何单位和个人", "挤占、挪用、克扣政府粮食储备财政补贴、信贷资金", true⟩
theorem rule_3d89f5a2f877_28 (xs : List Entry) :
    review check_3d89f5a2f877_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d89f5a2f877_28 x :=
  witness _ _
example : tests check_3d89f5a2f877_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第五十五条（节选）　县级以上人民政府有关部门应当建立健全信息化监管长效机制，加强人工智能、大数据、物联网等先进技术在粮食安全监督管理中的运用，实现数据资源互联互通、共享共用。
县级以上职责
-/
def check_3d89f5a2f877_55 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "建立健全信息化监管长效机制，加强人工智能、大数据、物联网等先进技术在粮食安全监督管理中的运用，实现数据资源互联互通、共享共用", false⟩
theorem rule_3d89f5a2f877_55 (xs : List Entry) :
    review check_3d89f5a2f877_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d89f5a2f877_55 x :=
  witness _ _
example : tests check_3d89f5a2f877_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第五十六条（节选）　县级以上人民政府发展改革、农业农村、粮食和储备主管部门应当会同有关部门开展粮食安全监测预警工作，加强粮食安全风险评估，依法发布粮食安全信息。
县级以上职责
-/
def check_3d89f5a2f877_56 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、农业农村、粮食和储备主管部门", "会同有关部门开展粮食安全监测预警工作，加强粮食安全风险评估，依法发布粮食安全信息", false⟩
theorem rule_3d89f5a2f877_56 (xs : List Entry) :
    review check_3d89f5a2f877_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d89f5a2f877_56 x :=
  witness _ _
example : tests check_3d89f5a2f877_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第十七条（节选）　县级以上人民政府司法行政、公安、民政、卫生健康等部门应当组织对服刑人员、社区矫正人员、强制隔离戒毒人员、社区戒毒康复人员进行心理疏导和干预。
县级以上职责
-/
def check_2ea357cf28ea_17 : Rule := ⟨.countyUp, "县级以上人民政府司法行政、公安、民政、卫生健康等部门", "组织对服刑人员、社区矫正人员、强制隔离戒毒人员、社区戒毒康复人员进行心理疏导和干预", false⟩
theorem rule_2ea357cf28ea_17 (xs : List Entry) :
    review check_2ea357cf28ea_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2ea357cf28ea_17 x :=
  witness _ _
example : tests check_2ea357cf28ea_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第二十七条（节选）　村民委员会、居民委员会应当为精神障碍患者家庭提供帮助，为精神障碍患者融入社会创造条件。
村居委员会职责
-/
def check_2ea357cf28ea_27 : Rule := ⟨.committees, "村民委员会、居民委员会", "为精神障碍患者家庭提供帮助，为精神障碍患者融入社会创造条件", false⟩
theorem rule_2ea357cf28ea_27 (xs : List Entry) :
    review check_2ea357cf28ea_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2ea357cf28ea_27 x :=
  witness _ _
example : tests check_2ea357cf28ea_27 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a2a10b7f0009b
原文节选
第五十四条（节选）　各级人民政府和有关部门应当采取措施，加强对精神卫生工作人员的职业保护，提高精神卫生工作人员的待遇水平,并按照规定给予适当的津贴。
各级职责
-/
def check_2ea357cf28ea_54 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "采取措施，加强对精神卫生工作人员的职业保护，提高精神卫生工作人员的待遇水平,并按照规定给予适当的津贴", false⟩
theorem rule_2ea357cf28ea_54 (xs : List Entry) :
    review check_2ea357cf28ea_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2ea357cf28ea_54 x :=
  witness _ _
example : tests check_2ea357cf28ea_54 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第三十条（节选）　县级以上人民政府应当推动乡镇、街道、村、社区和机关、企业事业单位以及其他组织开展红十字应急救护培训工作，支持红十字会在易发生意外伤害的教育、公共安全等领域以及交通运输、矿山、建筑、电力等行业中开展应急救护培训，普及应急救护知识。
县级以上职责
-/
def check_4a2b9f1a077d_30 : Rule := ⟨.countyUp, "县级以上人民政府", "推动乡镇、街道、村、社区和机关、企业事业单位以及其他组织开展红十字应急救护培训工作，支持红十字会在易发生意外伤害的教育、公共安全等领域以及交通运输、矿山、建筑、电力等行业中开展应急救护培训，普及应急救护知识", false⟩
theorem rule_4a2b9f1a077d_30 (xs : List Entry) :
    review check_4a2b9f1a077d_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a2b9f1a077d_30 x :=
  witness _ _
example : tests check_4a2b9f1a077d_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第五条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好绿色低碳高质量发展相关工作。
县级以上职责
-/
def check_74e2876335f4_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好绿色低碳高质量发展相关工作", false⟩
theorem rule_74e2876335f4_5 (xs : List Entry) :
    review check_74e2876335f4_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_74e2876335f4_5 x :=
  witness _ _
example : tests check_74e2876335f4_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第十六条（节选）　县级以上人民政府及其有关部门应当发展绿色低碳循环农业，加快推行生态种植、生态养殖等绿色生产方式，推进农业投入品减量增效，加强农业面源污染防治，提升农业绿色发展水平。
县级以上职责
-/
def check_74e2876335f4_16 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "发展绿色低碳循环农业，加快推行生态种植、生态养殖等绿色生产方式，推进农业投入品减量增效，加强农业面源污染防治，提升农业绿色发展水平", false⟩
theorem rule_74e2876335f4_16 (xs : List Entry) :
    review check_74e2876335f4_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_74e2876335f4_16 x :=
  witness _ _
example : tests check_74e2876335f4_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第十七条（节选）　县级以上人民政府及其有关部门应当加快新一代信息技术与制造业全过程、全要素深度融合，推进特色优势产业补链强链，积极发展网络协同制造、个性化定制、智能化管理等新模式，推动制造业数字化转型。
县级以上职责
-/
def check_74e2876335f4_17 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "加快新一代信息技术与制造业全过程、全要素深度融合，推进特色优势产业补链强链，积极发展网络协同制造、个性化定制、智能化管理等新模式，推动制造业数字化转型", false⟩
theorem rule_74e2876335f4_17 (xs : List Entry) :
    review check_74e2876335f4_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_74e2876335f4_17 x :=
  witness _ _
example : tests check_74e2876335f4_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第二十三条（节选）　县级以上人民政府及其发展改革、工业和信息化、能源等部门应当加强能效引领，组织落实细分行业新建项目差异化能效准入标准，引导企业主要产品能效水平对标国家能耗限额先进标准。
县级以上职责
-/
def check_74e2876335f4_23 : Rule := ⟨.countyUp, "县级以上人民政府及其发展改革、工业和信息化、能源等部门", "加强能效引领，组织落实细分行业新建项目差异化能效准入标准，引导企业主要产品能效水平对标国家能耗限额先进标准", false⟩
theorem rule_74e2876335f4_23 (xs : List Entry) :
    review check_74e2876335f4_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_74e2876335f4_23 x :=
  witness _ _
example : tests check_74e2876335f4_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第二十九条（节选）　县级以上人民政府自然资源主管部门应当会同有关部门，统筹开展历史遗留工矿废弃地和自然灾害毁损土地的整治，提高土地利用效率和效益。
县级以上职责
-/
def check_74e2876335f4_29 : Rule := ⟨.countyUp, "县级以上人民政府自然资源主管部门", "会同有关部门，统筹开展历史遗留工矿废弃地和自然灾害毁损土地的整治，提高土地利用效率和效益", false⟩
theorem rule_74e2876335f4_29 (xs : List Entry) :
    review check_74e2876335f4_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_74e2876335f4_29 x :=
  witness _ _
example : tests check_74e2876335f4_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第三十二条（节选）　县级以上人民政府发展改革、生态环境、商务等部门应当结合本地区产业特色，建立废弃物循环利用体系，加强可再生产品替代应用和再生材料的使用，提高废弃物资源化和再利用水平。
县级以上职责
-/
def check_74e2876335f4_32 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、生态环境、商务等部门", "结合本地区产业特色，建立废弃物循环利用体系，加强可再生产品替代应用和再生材料的使用，提高废弃物资源化和再利用水平", false⟩
theorem rule_74e2876335f4_32 (xs : List Entry) :
    review check_74e2876335f4_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_74e2876335f4_32 x :=
  witness _ _
example : tests check_74e2876335f4_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第五十一条（节选）　县级以上人民政府人力资源社会保障、科学技术、发展改革、工业和信息化、教育等部门应当加强绿色转型相关领域人才的培育和引进，通过事业育才、政策聚才、柔性引才等模式，建设适应产业绿色转型升级的技术人才队伍。
县级以上职责
-/
def check_74e2876335f4_51 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障、科学技术、发展改革、工业和信息化、教育等部门", "加强绿色转型相关领域人才的培育和引进，通过事业育才、政策聚才、柔性引才等模式，建设适应产业绿色转型升级的技术人才队伍", false⟩
theorem rule_74e2876335f4_51 (xs : List Entry) :
    review check_74e2876335f4_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_74e2876335f4_51 x :=
  witness _ _
example : tests check_74e2876335f4_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省绿色低碳高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019503b85db72658
原文节选
第五十二条（节选）　县级以上人民政府科学技术、发展改革、工业和信息化、教育等部门应当建立完善绿色技术创新体系，加强绿色低碳关键技术研究，推进基础研究和前沿技术布局，加快培育绿色技术相关科技创新平台。
县级以上职责
-/
def check_74e2876335f4_52 : Rule := ⟨.countyUp, "县级以上人民政府科学技术、发展改革、工业和信息化、教育等部门", "建立完善绿色技术创新体系，加强绿色低碳关键技术研究，推进基础研究和前沿技术布局，加快培育绿色技术相关科技创新平台", false⟩
theorem rule_74e2876335f4_52 (xs : List Entry) :
    review check_74e2876335f4_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_74e2876335f4_52 x :=
  witness _ _
example : tests check_74e2876335f4_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第六条（节选）　县级以上人民政府应当将老龄事业纳入国民经济和社会发展规划，制定本行政区域的老龄事业发展规划和年度计划，建立健全保障老年人权益和优待老年人的政策措施。
县级以上职责
-/
def check_e3e16226b9ab_6 : Rule := ⟨.countyUp, "县级以上人民政府", "将老龄事业纳入国民经济和社会发展规划，制定本行政区域的老龄事业发展规划和年度计划，建立健全保障老年人权益和优待老年人的政策措施", false⟩
theorem rule_e3e16226b9ab_6 (xs : List Entry) :
    review check_e3e16226b9ab_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e3e16226b9ab_6 x :=
  witness _ _
example : tests check_e3e16226b9ab_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第八条（节选）　乡镇人民政府和街道办事处应当确定人员负责老年人权益保障工作。
乡镇和街道职责
-/
def check_e3e16226b9ab_8 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "确定人员负责老年人权益保障工作", false⟩
theorem rule_e3e16226b9ab_8 (xs : List Entry) :
    review check_e3e16226b9ab_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e3e16226b9ab_8 x :=
  witness _ _
example : tests check_e3e16226b9ab_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第七条（节选）　县级以上人民政府应当支持举办面向各类转岗、再就业、失业人员以及残疾人等特殊人群的职业教育，保障妇女平等接受职业教育，扶持革命老区、欠发达地区职业教育发展。
县级以上职责
-/
def check_e10d17b81038_7 : Rule := ⟨.countyUp, "县级以上人民政府", "支持举办面向各类转岗、再就业、失业人员以及残疾人等特殊人群的职业教育，保障妇女平等接受职业教育，扶持革命老区、欠发达地区职业教育发展", false⟩
theorem rule_e10d17b81038_7 (xs : List Entry) :
    review check_e10d17b81038_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e10d17b81038_7 x :=
  witness _ _
example : tests check_e10d17b81038_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第二十三条（节选）　县级以上人民政府教育行政部门应当会同有关部门，加强对职业学校教材建设、选用和使用工作的指导、监管。
县级以上职责
-/
def check_e10d17b81038_23 : Rule := ⟨.countyUp, "县级以上人民政府教育行政部门", "会同有关部门，加强对职业学校教材建设、选用和使用工作的指导、监管", false⟩
theorem rule_e10d17b81038_23 (xs : List Entry) :
    review check_e10d17b81038_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e10d17b81038_23 x :=
  witness _ _
example : tests check_e10d17b81038_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第四十条（节选）　县级以上人民政府应当建立健全企业事业单位接纳学生实习成本补助机制，按照规定适当补偿接纳学生实习的成本。
县级以上职责
-/
def check_e10d17b81038_40 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全企业事业单位接纳学生实习成本补助机制，按照规定适当补偿接纳学生实习的成本", false⟩
theorem rule_e10d17b81038_40 (xs : List Entry) :
    review check_e10d17b81038_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e10d17b81038_40 x :=
  witness _ _
example : tests check_e10d17b81038_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照有关规定，配合做好本行政区域内节约用水的相关工作。
乡镇和街道职责
-/
def check_227739402b9a_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照有关规定，配合做好本行政区域内节约用水的相关工作", false⟩
theorem rule_227739402b9a_5 (xs : List Entry) :
    review check_227739402b9a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_227739402b9a_5 x :=
  witness _ _
example : tests check_227739402b9a_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ecf972f3c77
原文节选
第十条（节选）　县级以上人民政府应当每年向上一级人民政府报告节能目标责任的履行情况。
县级以上职责
-/
def check_62624f09fc8b_10 : Rule := ⟨.countyUp, "县级以上人民政府", "每年向上一级人民政府报告节能目标责任的履行情况", false⟩
theorem rule_62624f09fc8b_10 (xs : List Entry) :
    review check_62624f09fc8b_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62624f09fc8b_10 x :=
  witness _ _
example : tests check_62624f09fc8b_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018df91634095415
原文节选
第四条（节选）　县级以上人民政府财政、发展改革、市场监督管理等部门应当按照职责分工，做好行政事业性收费的监督检查工作。
县级以上职责
-/
def check_31db93e940da_4 : Rule := ⟨.countyUp, "县级以上人民政府财政、发展改革、市场监督管理等部门", "按照职责分工，做好行政事业性收费的监督检查工作", false⟩
theorem rule_31db93e940da_4 (xs : List Entry) :
    review check_31db93e940da_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_31db93e940da_4 x :=
  witness _ _
example : tests check_31db93e940da_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第十五条（节选）　县级以上人民政府应当组织其所属部门对行政执法依据进行梳理，科学界定执法岗位职责，合理确定执法人员的执法责任。
县级以上职责
-/
def check_127d0f78f220_15 : Rule := ⟨.countyUp, "县级以上人民政府", "组织其所属部门对行政执法依据进行梳理，科学界定执法岗位职责，合理确定执法人员的执法责任", false⟩
theorem rule_127d0f78f220_15 (xs : List Entry) :
    review check_127d0f78f220_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_127d0f78f220_15 x :=
  witness _ _
example : tests check_127d0f78f220_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第十六条（节选）　县级以上人民政府应当遵循公开、公平、公正的原则，定期对所属部门及其行政执法人员行使行政执法权和履行法定职责的情况进行评议考核。
县级以上职责
-/
def check_127d0f78f220_16 : Rule := ⟨.countyUp, "县级以上人民政府", "遵循公开、公平、公正的原则，定期对所属部门及其行政执法人员行使行政执法权和履行法定职责的情况进行评议考核", false⟩
theorem rule_127d0f78f220_16 (xs : List Entry) :
    review check_127d0f78f220_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_127d0f78f220_16 x :=
  witness _ _
example : tests check_127d0f78f220_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787176f847d8f
原文节选
第五十四条（节选）　县级以上人民政府退役军人工作主管部门应当加强对社会服务机构的监督管理，完善服务质量评价和动态选用、退出机制，提高退役军人社会化服务水平。
县级以上职责
-/
def check_264d51e8f2ad_54 : Rule := ⟨.countyUp, "县级以上人民政府退役军人工作主管部门", "加强对社会服务机构的监督管理，完善服务质量评价和动态选用、退出机制，提高退役军人社会化服务水平", false⟩
theorem rule_264d51e8f2ad_54 (xs : List Entry) :
    review check_264d51e8f2ad_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_264d51e8f2ad_54 x :=
  witness _ _
example : tests check_264d51e8f2ad_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当配合做好通信基础设施建设与保护的有关工作。
乡镇和街道职责
-/
def check_4df7a8190f50_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合做好通信基础设施建设与保护的有关工作", false⟩
theorem rule_4df7a8190f50_5 (xs : List Entry) :
    review check_4df7a8190f50_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4df7a8190f50_5 x :=
  witness _ _
example : tests check_4df7a8190f50_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第十三条（节选）　县级以上人民政府有关部门应当统筹推进通信基础设施与其他公共设施建设资源共享，合理利用既有资源，避免重复建设。
县级以上职责
-/
def check_4df7a8190f50_13 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "统筹推进通信基础设施与其他公共设施建设资源共享，合理利用既有资源，避免重复建设", false⟩
theorem rule_4df7a8190f50_13 (xs : List Entry) :
    review check_4df7a8190f50_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4df7a8190f50_13 x :=
  witness _ _
example : tests check_4df7a8190f50_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11251fc6d8d
原文节选
第四十条（节选）　任何单位和个人不得强制或者变相强制机动车所有者或者使用者实行定点维修或者安装、购买附加设备和产品。
普遍禁止
-/
def check_9086c9792e3b_40 : Rule := ⟨.publicActors, "任何单位和个人", "强制或者变相强制机动车所有者或者使用者实行定点维修或者安装、购买附加设备和产品", true⟩
theorem rule_9086c9792e3b_40 (xs : List Entry) :
    review check_9086c9792e3b_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9086c9792e3b_40 x :=
  witness _ _
example : tests check_9086c9792e3b_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b67d6043faa
原文节选
第二十四条（节选）　任何单位和个人不得破坏和擅自移动安全保护区标桩或者标识。
普遍禁止
-/
def check_643007594580_24 : Rule := ⟨.publicActors, "任何单位和个人", "破坏和擅自移动安全保护区标桩或者标识", true⟩
theorem rule_643007594580_24 (xs : List Entry) :
    review check_643007594580_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_643007594580_24 x :=
  witness _ _
example : tests check_643007594580_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第十一条（节选）　县级以上人民政府有关部门应当及时无偿提供编制防震减灾规划需要的相关资料。
县级以上职责
-/
def check_b9015641e74c_11 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "及时无偿提供编制防震减灾规划需要的相关资料", false⟩
theorem rule_b9015641e74c_11 (xs : List Entry) :
    review check_b9015641e74c_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9015641e74c_11 x :=
  witness _ _
example : tests check_b9015641e74c_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第十三条（节选）　县级以上人民政府应当做好防震减灾规划实施的监督检查和绩效评估。
县级以上职责
-/
def check_b9015641e74c_13 : Rule := ⟨.countyUp, "县级以上人民政府", "做好防震减灾规划实施的监督检查和绩效评估", false⟩
theorem rule_b9015641e74c_13 (xs : List Entry) :
    review check_b9015641e74c_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9015641e74c_13 x :=
  witness _ _
example : tests check_b9015641e74c_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第十五条（节选）　县级以上人民政府应当依法保护地震监测设施和地震观测环境，组织相关单位为地震监测台网的运行提供通信、交通、电力等保障条件。
县级以上职责
-/
def check_b9015641e74c_15 : Rule := ⟨.countyUp, "县级以上人民政府", "依法保护地震监测设施和地震观测环境，组织相关单位为地震监测台网的运行提供通信、交通、电力等保障条件", false⟩
theorem rule_b9015641e74c_15 (xs : List Entry) :
    review check_b9015641e74c_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9015641e74c_15 x :=
  witness _ _
example : tests check_b9015641e74c_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第三十一条（节选）　县级以上人民政府应当将新建、扩建、改建建设工程抗震设防要求管理纳入基本建设管理程序。
县级以上职责
-/
def check_b9015641e74c_31 : Rule := ⟨.countyUp, "县级以上人民政府", "将新建、扩建、改建建设工程抗震设防要求管理纳入基本建设管理程序", false⟩
theorem rule_b9015641e74c_31 (xs : List Entry) :
    review check_b9015641e74c_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9015641e74c_31 x :=
  witness _ _
example : tests check_b9015641e74c_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第五十三条（节选）　县级以上人民政府及其地震、广播电视等部门应当通过广播、电视、报刊、网络等新闻媒体和传播手段，扩大防震减灾宣传教育覆盖面，提高防震减灾宣传教育实效。
县级以上职责
-/
def check_b9015641e74c_53 : Rule := ⟨.countyUp, "县级以上人民政府及其地震、广播电视等部门", "通过广播、电视、报刊、网络等新闻媒体和传播手段，扩大防震减灾宣传教育覆盖面，提高防震减灾宣传教育实效", false⟩
theorem rule_b9015641e74c_53 (xs : List Entry) :
    review check_b9015641e74c_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9015641e74c_53 x :=
  witness _ _
example : tests check_b9015641e74c_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第五十九条（节选）　县级以上人民政府卫生、食品药品监督管理、工商行政管理、质量技术监督、价格等部门应当加强对抗震救灾需要的食品、药品、建筑材料等物资的质量、价格的监督检查。
县级以上职责
-/
def check_b9015641e74c_59 : Rule := ⟨.countyUp, "县级以上人民政府卫生、食品药品监督管理、工商行政管理、质量技术监督、价格等部门", "加强对抗震救灾需要的食品、药品、建筑材料等物资的质量、价格的监督检查", false⟩
theorem rule_b9015641e74c_59 (xs : List Entry) :
    review check_b9015641e74c_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9015641e74c_59 x :=
  witness _ _
example : tests check_b9015641e74c_59 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128422c6101af
原文节选
第六十条（节选）　县级以上人民政府地震、财政、民政等有关部门和审计机关应当加强对地震应急救援、地震灾后过渡性安置和恢复重建资金、物资以及社会捐赠款物使用情况的监督管理。
县级以上职责
-/
def check_b9015641e74c_60 : Rule := ⟨.countyUp, "县级以上人民政府地震、财政、民政等有关部门和审计机关", "加强对地震应急救援、地震灾后过渡性安置和恢复重建资金、物资以及社会捐赠款物使用情况的监督管理", false⟩
theorem rule_b9015641e74c_60 (xs : List Entry) :
    review check_b9015641e74c_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9015641e74c_60 x :=
  witness _ _
example : tests check_b9015641e74c_60 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第三条（节选）　县级以上人民政府应当加强对院前急救工作的领导，将院前急救体系建设纳入医疗卫生服务体系规划，建立稳定的经费和人员保障机制，协调解决院前急救事业发展中的重大问题。
县级以上职责
-/
def check_3e6fad004101_3 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对院前急救工作的领导，将院前急救体系建设纳入医疗卫生服务体系规划，建立稳定的经费和人员保障机制，协调解决院前急救事业发展中的重大问题", false⟩
theorem rule_3e6fad004101_3 (xs : List Entry) :
    review check_3e6fad004101_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3e6fad004101_3 x :=
  witness _ _
example : tests check_3e6fad004101_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省院前急救条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f77b14be5eae
原文节选
第四条（节选）　居民委员会、村民委员会应当配合做好院前急救知识普及等工作。
村居委员会职责
-/
def check_3e6fad004101_4 : Rule := ⟨.committees, "居民委员会、村民委员会", "配合做好院前急救知识普及等工作", false⟩
theorem rule_3e6fad004101_4 (xs : List Entry) :
    review check_3e6fad004101_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3e6fad004101_4 x :=
  witness _ _
example : tests check_3e6fad004101_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当统筹本辖区内的社区服务中心、党群服务中心、新时代文明实践中心（所、站）、青少年活动中心、法治教育实践基地、企业事业单位等资源，为开展预防未成年人犯罪工作提供条件。
乡镇和街道职责
-/
def check_0384efc776c0_12 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "统筹本辖区内的社区服务中心、党群服务中心、新时代文明实践中心（所、站）、青少年活动中心、法治教育实践基地、企业事业单位等资源，为开展预防未成年人犯罪工作提供条件", false⟩
theorem rule_0384efc776c0_12 (xs : List Entry) :
    review check_0384efc776c0_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0384efc776c0_12 x :=
  witness _ _
example : tests check_0384efc776c0_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3492f2637f67
原文节选
第四十四条（节选）　县级以上人民政府教育行政、人力资源社会保障部门应当建立符合专门教育规律的教师工作评价体系。
县级以上职责
-/
def check_0384efc776c0_44 : Rule := ⟨.countyUp, "县级以上人民政府教育行政、人力资源社会保障部门", "建立符合专门教育规律的教师工作评价体系", false⟩
theorem rule_0384efc776c0_44 (xs : List Entry) :
    review check_0384efc776c0_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0384efc776c0_44 x :=
  witness _ _
example : tests check_0384efc776c0_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第七条（节选）　乡镇人民政府和街道办事处应当建立完善食品安全工作机制，将食品安全工作纳入基层治理网格化服务管理体系，开展涉及食品安全的隐患排查、信息报告、宣传教育，支持和协助县级人民政府有关部门开展食品安全执法和食品安全突发事件处置等工作。
乡镇和街道职责
-/
def check_715ec9a2c2e1_7 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "建立完善食品安全工作机制，将食品安全工作纳入基层治理网格化服务管理体系，开展涉及食品安全的隐患排查、信息报告、宣传教育，支持和协助县级人民政府有关部门开展食品安全执法和食品安全突发事件处置等工作", false⟩
theorem rule_715ec9a2c2e1_7 (xs : List Entry) :
    review check_715ec9a2c2e1_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_715ec9a2c2e1_7 x :=
  witness _ _
example : tests check_715ec9a2c2e1_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第三十四条（节选）　县级以上人民政府农业农村、食品安全监督管理等部门应当建立健全食用农产品市场销售质量安全监督管理协作机制，开展食用农产品承诺达标合格证信息协查、不合格食用农产品信息通报和反馈等工作，推动产地准出和市场准入衔接。
县级以上职责
-/
def check_715ec9a2c2e1_34 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、食品安全监督管理等部门", "建立健全食用农产品市场销售质量安全监督管理协作机制，开展食用农产品承诺达标合格证信息协查、不合格食用农产品信息通报和反馈等工作，推动产地准出和市场准入衔接", false⟩
theorem rule_715ec9a2c2e1_34 (xs : List Entry) :
    review check_715ec9a2c2e1_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_715ec9a2c2e1_34 x :=
  witness _ _
example : tests check_715ec9a2c2e1_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第五十二条（节选）　县级以上人民政府食品安全监督管理、农业农村等部门应当制定本行政区域的食品安全抽样检验年度计划并组织实施。
县级以上职责
-/
def check_715ec9a2c2e1_52 : Rule := ⟨.countyUp, "县级以上人民政府食品安全监督管理、农业农村等部门", "制定本行政区域的食品安全抽样检验年度计划并组织实施", false⟩
theorem rule_715ec9a2c2e1_52 (xs : List Entry) :
    review check_715ec9a2c2e1_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_715ec9a2c2e1_52 x :=
  witness _ _
example : tests check_715ec9a2c2e1_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第三十三条（节选）　乡镇人民政府、街道办事处应当在村民委员会、居民委员会确定食品安全协管员或者信息员，明确其职责和相关待遇，组织其协助有关监督管理部门对食品小作坊、小餐饮和食品摊点进行日常管理和信息报告，开展食品安全隐患排查。
乡镇和街道职责
-/
def check_9ca261700e48_33 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在村民委员会、居民委员会确定食品安全协管员或者信息员，明确其职责和相关待遇，组织其协助有关监督管理部门对食品小作坊、小餐饮和食品摊点进行日常管理和信息报告，开展食品安全隐患排查", false⟩
theorem rule_9ca261700e48_33 (xs : List Entry) :
    review check_9ca261700e48_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9ca261700e48_33 x :=
  witness _ _
example : tests check_9ca261700e48_33 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第十一条（节选）　各级人民政府有关行政主管部门应当在项目、资金等方面给予支持。
各级职责
-/
def check_320154dd1bad_11 : Rule := ⟨.localLevels, "各级人民政府有关行政主管部门", "在项目、资金等方面给予支持", false⟩
theorem rule_320154dd1bad_11 (xs : List Entry) :
    review check_320154dd1bad_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_320154dd1bad_11 x :=
  witness _ _
example : tests check_320154dd1bad_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第四十四条（节选）　任何单位和个人不得违反国家和省有关规定对高新区和高新技术企业进行检查、评比、达标、收费等活动。
普遍禁止
-/
def check_320154dd1bad_44 : Rule := ⟨.publicActors, "任何单位和个人", "违反国家和省有关规定对高新区和高新技术企业进行检查、评比、达标、收费等活动", true⟩
theorem rule_320154dd1bad_44 (xs : List Entry) :
    review check_320154dd1bad_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_320154dd1bad_44 x :=
  witness _ _
example : tests check_320154dd1bad_44 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第五条（节选）　任何单位和个人不得截留、挪用黄河防汛、救灾资金和物资。
普遍禁止
-/
def check_cf0311615987_5 : Rule := ⟨.publicActors, "任何单位和个人", "截留、挪用黄河防汛、救灾资金和物资", true⟩
theorem rule_cf0311615987_5 (xs : List Entry) :
    review check_cf0311615987_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf0311615987_5 x :=
  witness _ _
example : tests check_cf0311615987_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第十八条（节选）　县级以上人民政府文物主管部门应当为其提供必要的巡查、看护工具。
县级以上职责
-/
def check_9b110b0239be_18 : Rule := ⟨.countyUp, "县级以上人民政府文物主管部门", "为其提供必要的巡查、看护工具", false⟩
theorem rule_9b110b0239be_18 (xs : List Entry) :
    review check_9b110b0239be_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9b110b0239be_18 x :=
  witness _ _
example : tests check_9b110b0239be_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
