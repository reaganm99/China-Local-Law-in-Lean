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

/- 《云南省三江并流世界自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8224b0902
原文节选
第十二条（节选）　各级人民政府或者有关部门应当对在三江并流遗产地保护工作中取得显著成绩的单位和个人给予表彰奖励。
各级职责
-/
def check_66a9e790836c_12 : Rule := ⟨.localLevels, "各级人民政府或者有关部门", "对在三江并流遗产地保护工作中取得显著成绩的单位和个人给予表彰奖励", false⟩
theorem rule_66a9e790836c_12 (xs : List Entry) :
    review check_66a9e790836c_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66a9e790836c_12 x :=
  witness _ _
example : tests check_66a9e790836c_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第二十九条（节选）　县级以上人民政府发展改革、工业和信息化、科技、药监等部门应当制定中药生产企业装备升级、技术集成和工艺创新等扶持政策，支持运用现代质量控制技术，提高中药饮片、中成药质量。
县级以上职责
-/
def check_e0158d0e7f7b_29 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、工业和信息化、科技、药监等部门", "制定中药生产企业装备升级、技术集成和工艺创新等扶持政策，支持运用现代质量控制技术，提高中药饮片、中成药质量", false⟩
theorem rule_e0158d0e7f7b_29 (xs : List Entry) :
    review check_e0158d0e7f7b_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e0158d0e7f7b_29 x :=
  witness _ _
example : tests check_e0158d0e7f7b_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第十二条（节选）　县级以上人民政府和人民法院、人民检察院应当采取有效措施，依法保护中小企业及其出资人的财产权、经营自主权和其他合法权益，依法惩治侵犯中小企业及其出资人合法权益的违法犯罪行为，积极营造有利于促进中小企业发展的法治化营商环境。
县级以上职责
-/
def check_4c7f832d92d2_12 : Rule := ⟨.countyUp, "县级以上人民政府和人民法院、人民检察院", "采取有效措施，依法保护中小企业及其出资人的财产权、经营自主权和其他合法权益，依法惩治侵犯中小企业及其出资人合法权益的违法犯罪行为，积极营造有利于促进中小企业发展的法治化营商环境", false⟩
theorem rule_4c7f832d92d2_12 (xs : List Entry) :
    review check_4c7f832d92d2_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c7f832d92d2_12 x :=
  witness _ _
example : tests check_4c7f832d92d2_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第三十三条（节选）　县级以上人民政府及其有关部门应当依法划定江河湖库限捕、禁捕的时间和区域，依法制定并公布禁用渔具目录。
县级以上职责
-/
def check_c42008274b45_33 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "依法划定江河湖库限捕、禁捕的时间和区域，依法制定并公布禁用渔具目录", false⟩
theorem rule_c42008274b45_33 (xs : List Entry) :
    review check_c42008274b45_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c42008274b45_33 x :=
  witness _ _
example : tests check_c42008274b45_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第十三条（节选）　县级以上人民政府及其有关部门、司法机关应当促进知识产权行政保护与司法保护有效衔接，落实知识产权侵权惩罚性赔偿制度。
县级以上职责
-/
def check_dbcf27b4b922_13 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门、司法机关", "促进知识产权行政保护与司法保护有效衔接，落实知识产权侵权惩罚性赔偿制度", false⟩
theorem rule_dbcf27b4b922_13 (xs : List Entry) :
    review check_dbcf27b4b922_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dbcf27b4b922_13 x :=
  witness _ _
example : tests check_dbcf27b4b922_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第四十九条（节选）　各级人民政府及其有关部门应当加强对公用企事业单位运营的监督管理，建立完善本地区特许经营公用企事业单位定期评估评价机制和优胜劣汰的退出机制。
各级职责
-/
def check_dbcf27b4b922_49 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "加强对公用企事业单位运营的监督管理，建立完善本地区特许经营公用企事业单位定期评估评价机制和优胜劣汰的退出机制", false⟩
theorem rule_dbcf27b4b922_49 (xs : List Entry) :
    review check_dbcf27b4b922_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dbcf27b4b922_49 x :=
  witness _ _
example : tests check_dbcf27b4b922_49 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第五十条（节选）　县级以上人民政府及其有关部门应当加大对拖欠市场主体账款的清理力度，并通过预算管理、审计监督、绩效考核、严格责任追究等措施，建立防范和治理国家机关、事业单位拖欠市场主体账款的长效机制和约束惩戒机制。
县级以上职责
-/
def check_dbcf27b4b922_50 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "加大对拖欠市场主体账款的清理力度，并通过预算管理、审计监督、绩效考核、严格责任追究等措施，建立防范和治理国家机关、事业单位拖欠市场主体账款的长效机制和约束惩戒机制", false⟩
theorem rule_dbcf27b4b922_50 (xs : List Entry) :
    review check_dbcf27b4b922_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dbcf27b4b922_50 x :=
  witness _ _
example : tests check_dbcf27b4b922_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第五十三条（节选）　各级人民政府及其有关部门应当统筹协调、合理把握规章、行政规范性文件等的出台节奏，全面评估政策效果，避免因政策叠加或者相互不协调对市场主体正常生产经营活动造成不利影响。
各级职责
-/
def check_dbcf27b4b922_53 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "统筹协调、合理把握规章、行政规范性文件等的出台节奏，全面评估政策效果，避免因政策叠加或者相互不协调对市场主体正常生产经营活动造成不利影响", false⟩
theorem rule_dbcf27b4b922_53 (xs : List Entry) :
    review check_dbcf27b4b922_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dbcf27b4b922_53 x :=
  witness _ _
example : tests check_dbcf27b4b922_53 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第六十六条（节选）　县级以上人民政府及其有关部门应当建立以信用为基础的分级分类监管制度，创新和完善信用监管，依法依规开展守信激励和失信惩戒。
县级以上职责
-/
def check_dbcf27b4b922_66 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "建立以信用为基础的分级分类监管制度，创新和完善信用监管，依法依规开展守信激励和失信惩戒", false⟩
theorem rule_dbcf27b4b922_66 (xs : List Entry) :
    review check_dbcf27b4b922_66 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dbcf27b4b922_66 x :=
  witness _ _
example : tests check_dbcf27b4b922_66 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省供用电条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5aee6f74
原文节选
第八条（节选）　任何单位、个人不得破坏供用电设施及其保护区警示标志。
普遍禁止
-/
def check_84dfb87b5f1a_8 : Rule := ⟨.publicActors, "任何单位、个人", "破坏供用电设施及其保护区警示标志", true⟩
theorem rule_84dfb87b5f1a_8 (xs : List Entry) :
    review check_84dfb87b5f1a_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_84dfb87b5f1a_8 x :=
  witness _ _
example : tests check_84dfb87b5f1a_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当根据国家和本省的有关规定，做好公路路政有关工作。
乡镇和街道职责
-/
def check_cf49fd4f3a54_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "根据国家和本省的有关规定，做好公路路政有关工作", false⟩
theorem rule_cf49fd4f3a54_5 (xs : List Entry) :
    review check_cf49fd4f3a54_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf49fd4f3a54_5 x :=
  witness _ _
example : tests check_cf49fd4f3a54_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第四条（节选）　县级以上人民政府应当明确种子有关机构负责种子储备、质量抽检、农作物品种试验、品种审定登记、新品种示范评价、种业监测统计、种子生产经营指导服务和配合编制种业发展规划等方面的具体工作。
县级以上职责
-/
def check_013ccef456ad_4 : Rule := ⟨.countyUp, "县级以上人民政府", "明确种子有关机构负责种子储备、质量抽检、农作物品种试验、品种审定登记、新品种示范评价、种业监测统计、种子生产经营指导服务和配合编制种业发展规划等方面的具体工作", false⟩
theorem rule_013ccef456ad_4 (xs : List Entry) :
    review check_013ccef456ad_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_013ccef456ad_4 x :=
  witness _ _
example : tests check_013ccef456ad_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第三十九条（节选）　县级以上人民政府农业农村主管部门应当根据种业发展规划，组织开展品种先进性、适用性、安全性和可靠性试验，定期公布适宜当地推广种植的农作物主导品种目录。
县级以上职责
-/
def check_013ccef456ad_39 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "根据种业发展规划，组织开展品种先进性、适用性、安全性和可靠性试验，定期公布适宜当地推广种植的农作物主导品种目录", false⟩
theorem rule_013ccef456ad_39 (xs : List Entry) :
    review check_013ccef456ad_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_013ccef456ad_39 x :=
  witness _ _
example : tests check_013ccef456ad_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第四十条（节选）　县级以上人民政府农业农村主管部门、种子有关机构应当为种子生产经营者、使用者提供信息、技术、咨询等服务。
县级以上职责
-/
def check_013ccef456ad_40 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门、种子有关机构", "为种子生产经营者、使用者提供信息、技术、咨询等服务", false⟩
theorem rule_013ccef456ad_40 (xs : List Entry) :
    review check_013ccef456ad_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_013ccef456ad_40 x :=
  witness _ _
example : tests check_013ccef456ad_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第十二条（节选）　各级人民政府应当加强村卫生室的建设，使村卫生室的建设逐步实现规范化。
各级职责
-/
def check_60583ffdd8c4_12 : Rule := ⟨.localLevels, "各级人民政府", "加强村卫生室的建设，使村卫生室的建设逐步实现规范化", false⟩
theorem rule_60583ffdd8c4_12 (xs : List Entry) :
    review check_60583ffdd8c4_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60583ffdd8c4_12 x :=
  witness _ _
example : tests check_60583ffdd8c4_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第十四条（节选）　县级以上人民政府及其有关部门应当支持和配合中央国家机关、企业事业单位和经济发达地区开展定点帮扶和对口帮扶。
县级以上职责
-/
def check_ec6f9c60497f_14 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "支持和配合中央国家机关、企业事业单位和经济发达地区开展定点帮扶和对口帮扶", false⟩
theorem rule_ec6f9c60497f_14 (xs : List Entry) :
    review check_ec6f9c60497f_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ec6f9c60497f_14 x :=
  witness _ _
example : tests check_ec6f9c60497f_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第二十四条（节选）　县级以上人民政府及其有关部门应当支持贫困县统筹整合使用相关财政涉农资金。
县级以上职责
-/
def check_ec6f9c60497f_24 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "支持贫困县统筹整合使用相关财政涉农资金", false⟩
theorem rule_ec6f9c60497f_24 (xs : List Entry) :
    review check_ec6f9c60497f_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ec6f9c60497f_24 x :=
  witness _ _
example : tests check_ec6f9c60497f_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第五十五条（节选）　县级以上人民政府应当建立健全生态环境监测和评价制度，推进生态环境保护综合行政执法。
县级以上职责
-/
def check_289c28b8adbc_55 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全生态环境监测和评价制度，推进生态环境保护综合行政执法", false⟩
theorem rule_289c28b8adbc_55 (xs : List Entry) :
    review check_289c28b8adbc_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_289c28b8adbc_55 x :=
  witness _ _
example : tests check_289c28b8adbc_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省劳动监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b881a1556ffc
原文节选
第九条（节选）　任何组织和个人不得拒绝、阻碍劳动监察人员依法执行职务。
普遍禁止
-/
def check_3721f41a2614_9 : Rule := ⟨.publicActors, "任何组织和个人", "拒绝、阻碍劳动监察人员依法执行职务", true⟩
theorem rule_3721f41a2614_9 (xs : List Entry) :
    review check_3721f41a2614_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3721f41a2614_9 x :=
  witness _ _
example : tests check_3721f41a2614_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第五条（节选）　任何单位和个人不得扰乱医疗机构的正常秩序。
普遍禁止
-/
def check_eb51bd8a8dac_5 : Rule := ⟨.publicActors, "任何单位和个人", "扰乱医疗机构的正常秩序", true⟩
theorem rule_eb51bd8a8dac_5 (xs : List Entry) :
    review check_eb51bd8a8dac_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb51bd8a8dac_5 x :=
  witness _ _
example : tests check_eb51bd8a8dac_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省历史文化名城名镇名村名街保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470252061d
原文节选
第二十二条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_de6d0d43c97f_22 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_de6d0d43c97f_22 (xs : List Entry) :
    review check_de6d0d43c97f_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de6d0d43c97f_22 x :=
  witness _ _
example : tests check_de6d0d43c97f_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第四十条（节选）　任何组织或者个人都不得以任何方式干预选民自由行使选举权。
普遍禁止
-/
def check_dbd3652ddcc7_40 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民自由行使选举权", true⟩
theorem rule_dbd3652ddcc7_40 (xs : List Entry) :
    review check_dbd3652ddcc7_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dbd3652ddcc7_40 x :=
  witness _ _
example : tests check_dbd3652ddcc7_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当组织居民委员会、村民委员会、派出人民法庭、公安派出所、司法所、基层妇联组织及时排查化解家庭矛盾纠纷，确定重点工作对象，预防家庭暴力的发生。
乡镇和街道职责
-/
def check_169c35ea7c19_18 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织居民委员会、村民委员会、派出人民法庭、公安派出所、司法所、基层妇联组织及时排查化解家庭矛盾纠纷，确定重点工作对象，预防家庭暴力的发生", false⟩
theorem rule_169c35ea7c19_18 (xs : List Entry) :
    review check_169c35ea7c19_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_169c35ea7c19_18 x :=
  witness _ _
example : tests check_169c35ea7c19_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第三条（节选）　任何单位和个人都应当采取措施，减少固体废物的产生量，促进固体废物的综合利用，降低固体废物的危害性。
普遍义务
-/
def check_88f520676101_3 : Rule := ⟨.publicActors, "任何单位和个人都", "采取措施，减少固体废物的产生量，促进固体废物的综合利用，降低固体废物的危害性", false⟩
theorem rule_88f520676101_3 (xs : List Entry) :
    review check_88f520676101_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88f520676101_3 x :=
  witness _ _
example : tests check_88f520676101_3 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第二十一条（节选）　县级以上人民政府工业和信息化主管部门应当会同有关部门研究开发、推广减少工业固体废物产生量和降低工业固体废物危害性的生产工艺和设备，推动落实国家公布的限期淘汰产生严重污染环境的工业固体废物的落后生产工艺、设备名录。
县级以上职责
-/
def check_88f520676101_21 : Rule := ⟨.countyUp, "县级以上人民政府工业和信息化主管部门", "会同有关部门研究开发、推广减少工业固体废物产生量和降低工业固体废物危害性的生产工艺和设备，推动落实国家公布的限期淘汰产生严重污染环境的工业固体废物的落后生产工艺、设备名录", false⟩
theorem rule_88f520676101_21 (xs : List Entry) :
    review check_88f520676101_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88f520676101_21 x :=
  witness _ _
example : tests check_88f520676101_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第三十八条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_88f520676101_38 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_88f520676101_38 (xs : List Entry) :
    review check_88f520676101_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88f520676101_38 x :=
  witness _ _
example : tests check_88f520676101_38 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第四十二条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾。
普遍禁止
-/
def check_88f520676101_42 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾", true⟩
theorem rule_88f520676101_42 (xs : List Entry) :
    review check_88f520676101_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88f520676101_42 x :=
  witness _ _
example : tests check_88f520676101_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第五十二条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧危险废物。
普遍禁止
-/
def check_88f520676101_52 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧危险废物", true⟩
theorem rule_88f520676101_52 (xs : List Entry) :
    review check_88f520676101_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88f520676101_52 x :=
  witness _ _
example : tests check_88f520676101_52 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第六十条（节选）　县级以上人民政府应当加强医疗废物集中处置能力建设，负责组织建设医疗废物集中处置设施。
县级以上职责
-/
def check_88f520676101_60 : Rule := ⟨.countyUp, "县级以上人民政府", "加强医疗废物集中处置能力建设，负责组织建设医疗废物集中处置设施", false⟩
theorem rule_88f520676101_60 (xs : List Entry) :
    review check_88f520676101_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88f520676101_60 x :=
  witness _ _
example : tests check_88f520676101_60 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第六十八条（节选）　县级以上人民政府及其有关部门应当建立不可降解一次性塑料废弃物回收利用体系，采取措施支持可循环、易回收、可降解替代材料和产品的研发、引进、应用和推广，鼓励引导公众使用环保布袋、纸袋等非塑料制品和可降解塑料制品，减少使用不可降解一次性塑料制品。
县级以上职责
-/
def check_88f520676101_68 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "建立不可降解一次性塑料废弃物回收利用体系，采取措施支持可循环、易回收、可降解替代材料和产品的研发、引进、应用和推广，鼓励引导公众使用环保布袋、纸袋等非塑料制品和可降解塑料制品，减少使用不可降解一次性塑料制品", false⟩
theorem rule_88f520676101_68 (xs : List Entry) :
    review check_88f520676101_68 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88f520676101_68 x :=
  witness _ _
example : tests check_88f520676101_68 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第六十九条（节选）　县级以上人民政府市场监督管理部门和有关部门应当按照各自职责，加强对过度包装的监督管理。
县级以上职责
-/
def check_88f520676101_69 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理部门和有关部门", "按照各自职责，加强对过度包装的监督管理", false⟩
theorem rule_88f520676101_69 (xs : List Entry) :
    review check_88f520676101_69 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88f520676101_69 x :=
  witness _ _
example : tests check_88f520676101_69 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4dd3823e4
原文节选
第二十七条（节选）　县级以上人民政府及国防教育办公室应当对在国防教育工作中作出突出贡献的单位和个人给予表彰奖励。
县级以上职责
-/
def check_d16edf810fe1_27 : Rule := ⟨.countyUp, "县级以上人民政府及国防教育办公室", "对在国防教育工作中作出突出贡献的单位和个人给予表彰奖励", false⟩
theorem rule_d16edf810fe1_27 (xs : List Entry) :
    review check_d16edf810fe1_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d16edf810fe1_27 x :=
  witness _ _
example : tests check_d16edf810fe1_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第三条（节选）　各级人民政府应当采取措施全面规划，严格管理，保护和合理开发利用土地资源，推动节约集约用地，制止非法占用土地和破坏土地资源的行为。
各级职责
-/
def check_05f6355fd45e_3 : Rule := ⟨.localLevels, "各级人民政府", "采取措施全面规划，严格管理，保护和合理开发利用土地资源，推动节约集约用地，制止非法占用土地和破坏土地资源的行为", false⟩
theorem rule_05f6355fd45e_3 (xs : List Entry) :
    review check_05f6355fd45e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_05f6355fd45e_3 x :=
  witness _ _
example : tests check_05f6355fd45e_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第十七条（节选）　各级人民政府应当建立耕地保护网格化监管机制，实现耕地保护责任全覆盖。
各级职责
-/
def check_05f6355fd45e_17 : Rule := ⟨.localLevels, "各级人民政府", "建立耕地保护网格化监管机制，实现耕地保护责任全覆盖", false⟩
theorem rule_05f6355fd45e_17 (xs : List Entry) :
    review check_05f6355fd45e_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_05f6355fd45e_17 x :=
  witness _ _
example : tests check_05f6355fd45e_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第四十条（节选）　县级以上人民政府应当将被征地农民纳入相应的社会保障体系，依法安排被征地农民的社会保障费用。
县级以上职责
-/
def check_05f6355fd45e_40 : Rule := ⟨.countyUp, "县级以上人民政府", "将被征地农民纳入相应的社会保障体系，依法安排被征地农民的社会保障费用", false⟩
theorem rule_05f6355fd45e_40 (xs : List Entry) :
    review check_05f6355fd45e_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_05f6355fd45e_40 x :=
  witness _ _
example : tests check_05f6355fd45e_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第四十八条（节选）　各级人民政府应当采取措施，促进、规范建设用地使用权流转。
各级职责
-/
def check_05f6355fd45e_48 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，促进、规范建设用地使用权流转", false⟩
theorem rule_05f6355fd45e_48 (xs : List Entry) :
    review check_05f6355fd45e_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_05f6355fd45e_48 x :=
  witness _ _
example : tests check_05f6355fd45e_48 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第二十条（节选）　县级以上人民政府生态环境、自然资源等主管部门应当依法加强对矿产资源开发区域土壤污染防治的监督管理，按照相关标准和总量控制的要求，严格控制可能造成土壤污染的重点污染物排放。
县级以上职责
-/
def check_ab2f3d2a2ddd_20 : Rule := ⟨.countyUp, "县级以上人民政府生态环境、自然资源等主管部门", "依法加强对矿产资源开发区域土壤污染防治的监督管理，按照相关标准和总量控制的要求，严格控制可能造成土壤污染的重点污染物排放", false⟩
theorem rule_ab2f3d2a2ddd_20 (xs : List Entry) :
    review check_ab2f3d2a2ddd_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ab2f3d2a2ddd_20 x :=
  witness _ _
example : tests check_ab2f3d2a2ddd_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第三十八条（节选）　县级以上人民政府应当制定扶持政策，鼓励、引导农业生产者在严格管控类农用地采取调整种植结构、退耕还林还草还湿、轮作休耕、轮牧休牧等风险管控措施。
县级以上职责
-/
def check_ab2f3d2a2ddd_38 : Rule := ⟨.countyUp, "县级以上人民政府", "制定扶持政策，鼓励、引导农业生产者在严格管控类农用地采取调整种植结构、退耕还林还草还湿、轮作休耕、轮牧休牧等风险管控措施", false⟩
theorem rule_ab2f3d2a2ddd_38 (xs : List Entry) :
    review check_ab2f3d2a2ddd_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ab2f3d2a2ddd_38 x :=
  witness _ _
example : tests check_ab2f3d2a2ddd_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第四十条（节选）　县级以上人民政府农业农村、林业草原主管部门应当会同生态环境、自然资源主管部门加强监督检查，督促土壤污染责任人落实相关风险管控措施。
县级以上职责
-/
def check_ab2f3d2a2ddd_40 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业草原主管部门", "会同生态环境、自然资源主管部门加强监督检查，督促土壤污染责任人落实相关风险管控措施", false⟩
theorem rule_ab2f3d2a2ddd_40 (xs : List Entry) :
    review check_ab2f3d2a2ddd_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ab2f3d2a2ddd_40 x :=
  witness _ _
example : tests check_ab2f3d2a2ddd_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第十七条（节选）　县级以上人民政府发展和改革委员会、经济委员会等部门应当引导外来投资活动，为外来投资企业办理有关的核准和备案事项提供咨询、服务。
县级以上职责
-/
def check_29ddc9b31494_17 : Rule := ⟨.countyUp, "县级以上人民政府发展和改革委员会、经济委员会等部门", "引导外来投资活动，为外来投资企业办理有关的核准和备案事项提供咨询、服务", false⟩
theorem rule_29ddc9b31494_17 (xs : List Entry) :
    review check_29ddc9b31494_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29ddc9b31494_17 x :=
  witness _ _
example : tests check_29ddc9b31494_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第二十一条（节选）　县级以上人民政府教育行政部门应当依法制定措施，保障外来投资者子女受教育的权利。
县级以上职责
-/
def check_29ddc9b31494_21 : Rule := ⟨.countyUp, "县级以上人民政府教育行政部门", "依法制定措施，保障外来投资者子女受教育的权利", false⟩
theorem rule_29ddc9b31494_21 (xs : List Entry) :
    review check_29ddc9b31494_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29ddc9b31494_21 x :=
  witness _ _
example : tests check_29ddc9b31494_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第二十二条（节选）　县级以上人民政府文化、广播电视、新闻出版、通讯管理等部门应当充分利用报刊、广播、电视、互联网等媒体开展促进外来投资的宣传。
县级以上职责
-/
def check_29ddc9b31494_22 : Rule := ⟨.countyUp, "县级以上人民政府文化、广播电视、新闻出版、通讯管理等部门", "充分利用报刊、广播、电视、互联网等媒体开展促进外来投资的宣传", false⟩
theorem rule_29ddc9b31494_22 (xs : List Entry) :
    review check_29ddc9b31494_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29ddc9b31494_22 x :=
  witness _ _
example : tests check_29ddc9b31494_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第四十二条（节选）　县级以上人民政府应当将重污染天气应对纳入突发事件应急管理体系。
县级以上职责
-/
def check_7174976d2d29_42 : Rule := ⟨.countyUp, "县级以上人民政府", "将重污染天气应对纳入突发事件应急管理体系", false⟩
theorem rule_7174976d2d29_42 (xs : List Entry) :
    review check_7174976d2d29_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7174976d2d29_42 x :=
  witness _ _
example : tests check_7174976d2d29_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第十条（节选）　乡镇人民政府、街道办事处应当组织协调有关部门、学前教育机构在辖区内开展学前教育咨询、宣传等活动，动员适龄儿童入园。
乡镇和街道职责
-/
def check_f8a63c1ff232_10 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织协调有关部门、学前教育机构在辖区内开展学前教育咨询、宣传等活动，动员适龄儿童入园", false⟩
theorem rule_f8a63c1ff232_10 (xs : List Entry) :
    review check_f8a63c1ff232_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8a63c1ff232_10 x :=
  witness _ _
example : tests check_f8a63c1ff232_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第二十二条（节选）　乡（镇）人民政府、街道办事处应当加强防学生溺水宣传教育和重点、危险水域巡查，指导村（居）民委员会协助开展防学生溺水工作。
乡镇和街道职责
-/
def check_97b28c9ae061_22 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强防学生溺水宣传教育和重点、危险水域巡查，指导村（居）民委员会协助开展防学生溺水工作", false⟩
theorem rule_97b28c9ae061_22 (xs : List Entry) :
    review check_97b28c9ae061_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97b28c9ae061_22 x :=
  witness _ _
example : tests check_97b28c9ae061_22 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第八条（节选）　各级人民政府及其有关部门应当制定主要负责人、分管安全生产的负责人和其他负责人年度安全生产重点工作任务清单，将履行安全生产工作责任情况纳入年度述职内容。
各级职责
-/
def check_2f23ad7f1a9c_8 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "制定主要负责人、分管安全生产的负责人和其他负责人年度安全生产重点工作任务清单，将履行安全生产工作责任情况纳入年度述职内容", false⟩
theorem rule_2f23ad7f1a9c_8 (xs : List Entry) :
    review check_2f23ad7f1a9c_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f23ad7f1a9c_8 x :=
  witness _ _
example : tests check_2f23ad7f1a9c_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第二十条（节选）　县级以上人民政府负有安全生产监督管理职责的部门应当将重大事故隐患纳入相关信息系统，建立健全重大事故隐患治理督办制度，督促生产经营单位消除重大事故隐患。
县级以上职责
-/
def check_2f23ad7f1a9c_20 : Rule := ⟨.countyUp, "县级以上人民政府负有安全生产监督管理职责的部门", "将重大事故隐患纳入相关信息系统，建立健全重大事故隐患治理督办制度，督促生产经营单位消除重大事故隐患", false⟩
theorem rule_2f23ad7f1a9c_20 (xs : List Entry) :
    review check_2f23ad7f1a9c_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f23ad7f1a9c_20 x :=
  witness _ _
example : tests check_2f23ad7f1a9c_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第四十八条（节选）　县级以上人民政府以及负有安全生产监督管理职责的部门应当完善受理、核查、处理、协调、督办、移送、答复、奖励、统计、报告等处置流程，及时处理报告或者举报，并对报告人、举报人的信息予以保密，保护报告人、举报人的合法权益。
县级以上职责
-/
def check_2f23ad7f1a9c_48 : Rule := ⟨.countyUp, "县级以上人民政府以及负有安全生产监督管理职责的部门", "完善受理、核查、处理、协调、督办、移送、答复、奖励、统计、报告等处置流程，及时处理报告或者举报，并对报告人、举报人的信息予以保密，保护报告人、举报人的合法权益", false⟩
theorem rule_2f23ad7f1a9c_48 (xs : List Entry) :
    review check_2f23ad7f1a9c_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f23ad7f1a9c_48 x :=
  witness _ _
example : tests check_2f23ad7f1a9c_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第三十五条（节选）　任何组织或者个人不得组织、诱使、强迫未成年人参加宗教活动。
普遍禁止
-/
def check_e4e4c62831a2_35 : Rule := ⟨.publicActors, "任何组织或者个人", "组织、诱使、强迫未成年人参加宗教活动", true⟩
theorem rule_e4e4c62831a2_35 (xs : List Entry) :
    review check_e4e4c62831a2_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4e4c62831a2_35 x :=
  witness _ _
example : tests check_e4e4c62831a2_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d556746017d7933523823bc
原文节选
第三十九条（节选）　任何组织和个人不得利用公益慈善活动传教。
普遍禁止
-/
def check_e4e4c62831a2_39 : Rule := ⟨.publicActors, "任何组织和个人", "利用公益慈善活动传教", true⟩
theorem rule_e4e4c62831a2_39 (xs : List Entry) :
    review check_e4e4c62831a2_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4e4c62831a2_39 x :=
  witness _ _
example : tests check_e4e4c62831a2_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第四条（节选）　县级以上人民政府应当将义务教育纳入国民经济和社会发展规划，保障义务教育经费，定期向上级人民政府和同级人民代表大会常务委员会报告义务教育的实施情况。
县级以上职责
-/
def check_e8176409a317_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将义务教育纳入国民经济和社会发展规划，保障义务教育经费，定期向上级人民政府和同级人民代表大会常务委员会报告义务教育的实施情况", false⟩
theorem rule_e8176409a317_4 (xs : List Entry) :
    review check_e8176409a317_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8176409a317_4 x :=
  witness _ _
example : tests check_e8176409a317_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第十五条（节选）　县级以上人民政府及教育、公安、文化等有关部门应当加强对学校安全工作的监督检查，指导学校落实安全工作措施，依法维护学校周边秩序，为学校提供安全保障。
县级以上职责
-/
def check_e8176409a317_15 : Rule := ⟨.countyUp, "县级以上人民政府及教育、公安、文化等有关部门", "加强对学校安全工作的监督检查，指导学校落实安全工作措施，依法维护学校周边秩序，为学校提供安全保障", false⟩
theorem rule_e8176409a317_15 (xs : List Entry) :
    review check_e8176409a317_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8176409a317_15 x :=
  witness _ _
example : tests check_e8176409a317_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第十六条（节选）　县级以上人民政府应当安排专项资金，限期改造或者拆除公办学校的危房。
县级以上职责
-/
def check_e8176409a317_16 : Rule := ⟨.countyUp, "县级以上人民政府", "安排专项资金，限期改造或者拆除公办学校的危房", false⟩
theorem rule_e8176409a317_16 (xs : List Entry) :
    review check_e8176409a317_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8176409a317_16 x :=
  witness _ _
example : tests check_e8176409a317_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第十七条（节选）　县级以上人民政府及教育行政部门应当加大对农村教师的培训力度，健全城乡教师交流机制，推动校长和教师在本行政区域内的合理流动。
县级以上职责
-/
def check_e8176409a317_17 : Rule := ⟨.countyUp, "县级以上人民政府及教育行政部门", "加大对农村教师的培训力度，健全城乡教师交流机制，推动校长和教师在本行政区域内的合理流动", false⟩
theorem rule_e8176409a317_17 (xs : List Entry) :
    review check_e8176409a317_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8176409a317_17 x :=
  witness _ _
example : tests check_e8176409a317_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第三十一条（节选）　各级人民政府应当确保义务教育转移支付资金用于义务教育。
各级职责
-/
def check_e8176409a317_31 : Rule := ⟨.localLevels, "各级人民政府", "确保义务教育转移支付资金用于义务教育", false⟩
theorem rule_e8176409a317_31 (xs : List Entry) :
    review check_e8176409a317_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8176409a317_31 x :=
  witness _ _
example : tests check_e8176409a317_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第九条（节选）　各级人民政府、监察委员会、人民法院、人民检察院应当建立健全联系代表的工作机制，加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作。
各级职责
-/
def check_45c62a798ac7_9 : Rule := ⟨.localLevels, "各级人民政府、监察委员会、人民法院、人民检察院", "建立健全联系代表的工作机制，加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作", false⟩
theorem rule_45c62a798ac7_9 (xs : List Entry) :
    review check_45c62a798ac7_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_45c62a798ac7_9 x :=
  witness _ _
example : tests check_45c62a798ac7_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第三条（节选）　各级人民政府、监察委员会、人民法院和人民检察院应当严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督。
各级职责
-/
def check_3bc990566fe4_3 : Rule := ⟨.localLevels, "各级人民政府、监察委员会、人民法院和人民检察院", "严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督", false⟩
theorem rule_3bc990566fe4_3 (xs : List Entry) :
    review check_3bc990566fe4_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3bc990566fe4_3 x :=
  witness _ _
example : tests check_3bc990566fe4_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第四条（节选）　县级以上人民政府应当将妇女维权工作经费列入同级财政预算。
县级以上职责
-/
def check_8db231baf677_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将妇女维权工作经费列入同级财政预算", false⟩
theorem rule_8db231baf677_4 (xs : List Entry) :
    review check_8db231baf677_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8db231baf677_4 x :=
  witness _ _
example : tests check_8db231baf677_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第十条（节选）　各级人民政府和有关部门应当对保障妇女权益作出显著成绩的单位和个人给予表彰和奖励。
各级职责
-/
def check_8db231baf677_10 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "对保障妇女权益作出显著成绩的单位和个人给予表彰和奖励", false⟩
theorem rule_8db231baf677_10 (xs : List Entry) :
    review check_8db231baf677_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8db231baf677_10 x :=
  witness _ _
example : tests check_8db231baf677_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第十三条（节选）　乡（镇）人民政府、街道办事处应当有妇女领导成员。
乡镇和街道职责
-/
def check_8db231baf677_13 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "有妇女领导成员", false⟩
theorem rule_8db231baf677_13 (xs : List Entry) :
    review check_8db231baf677_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8db231baf677_13 x :=
  witness _ _
example : tests check_8db231baf677_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第十九条（节选）　各级人民政府及有关部门应当加大对边远山区的妇女和少数民族贫困妇女的实用技能培训力度。
各级职责
-/
def check_8db231baf677_19 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "加大对边远山区的妇女和少数民族贫困妇女的实用技能培训力度", false⟩
theorem rule_8db231baf677_19 (xs : List Entry) :
    review check_8db231baf677_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8db231baf677_19 x :=
  witness _ _
example : tests check_8db231baf677_19 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第三条（节选）　任何组织和个人不得阻挠和限制。
普遍禁止
-/
def check_422f3b11db0d_3 : Rule := ⟨.publicActors, "任何组织和个人", "阻挠和限制", true⟩
theorem rule_422f3b11db0d_3 (xs : List Entry) :
    review check_422f3b11db0d_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_422f3b11db0d_3 x :=
  witness _ _
example : tests check_422f3b11db0d_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第五条（节选）　县级以上人民政府应当将产业工人队伍建设纳入国民经济和社会发展规划。
县级以上职责
-/
def check_422f3b11db0d_5 : Rule := ⟨.countyUp, "县级以上人民政府", "将产业工人队伍建设纳入国民经济和社会发展规划", false⟩
theorem rule_422f3b11db0d_5 (xs : List Entry) :
    review check_422f3b11db0d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_422f3b11db0d_5 x :=
  witness _ _
example : tests check_422f3b11db0d_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第十八条（节选）　县级以上人民政府应当对困难职工帮扶工作给予支持。
县级以上职责
-/
def check_422f3b11db0d_18 : Rule := ⟨.countyUp, "县级以上人民政府", "对困难职工帮扶工作给予支持", false⟩
theorem rule_422f3b11db0d_18 (xs : List Entry) :
    review check_422f3b11db0d_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_422f3b11db0d_18 x :=
  witness _ _
example : tests check_422f3b11db0d_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第二十五条（节选）　县级以上人民政府应当与同级工会建立联席会议制度，每年至少召开一次会议，通报政府的重要工作部署和相关措施，研究解决工会反映的意见和要求。
县级以上职责
-/
def check_422f3b11db0d_25 : Rule := ⟨.countyUp, "县级以上人民政府", "与同级工会建立联席会议制度，每年至少召开一次会议，通报政府的重要工作部署和相关措施，研究解决工会反映的意见和要求", false⟩
theorem rule_422f3b11db0d_25 (xs : List Entry) :
    review check_422f3b11db0d_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_422f3b11db0d_25 x :=
  witness _ _
example : tests check_422f3b11db0d_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501891eab954d230a
原文节选
第二十九条（节选）　任何组织和个人不得随意改变工会经费的管理权限。
普遍禁止
-/
def check_422f3b11db0d_29 : Rule := ⟨.publicActors, "任何组织和个人", "随意改变工会经费的管理权限", true⟩
theorem rule_422f3b11db0d_29 (xs : List Entry) :
    review check_422f3b11db0d_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_422f3b11db0d_29 x :=
  witness _ _
example : tests check_422f3b11db0d_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第十条（节选）　各级人民政府应当将在农村、农场、林场符合条件的贫困归侨、侨眷的脱贫纳入扶贫开发规划，给予优先扶持。
各级职责
-/
def check_e50a3e8d0d6a_10 : Rule := ⟨.localLevels, "各级人民政府", "将在农村、农场、林场符合条件的贫困归侨、侨眷的脱贫纳入扶贫开发规划，给予优先扶持", false⟩
theorem rule_e50a3e8d0d6a_10 (xs : List Entry) :
    review check_e50a3e8d0d6a_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e50a3e8d0d6a_10 x :=
  witness _ _
example : tests check_e50a3e8d0d6a_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第二十六条（节选）　任何组织和个人不得以任何形式向未成年人提供网络游戏等账号的租售交易服务。
普遍禁止
-/
def check_56303d26da9f_26 : Rule := ⟨.publicActors, "任何组织和个人", "以任何形式向未成年人提供网络游戏等账号的租售交易服务", true⟩
theorem rule_56303d26da9f_26 (xs : List Entry) :
    review check_56303d26da9f_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_56303d26da9f_26 x :=
  witness _ _
example : tests check_56303d26da9f_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第二十一条（节选）　任何组织、个人不得指定、委派或者更换村民代表。
普遍禁止
-/
def check_338b9f9fd12f_21 : Rule := ⟨.publicActors, "任何组织、个人", "指定、委派或者更换村民代表", true⟩
theorem rule_338b9f9fd12f_21 (xs : List Entry) :
    review check_338b9f9fd12f_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_338b9f9fd12f_21 x :=
  witness _ _
example : tests check_338b9f9fd12f_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第五条（节选）　各级人民政府应当加强水土保持的宣传教育工作，普及水土保持科学知识。
各级职责
-/
def check_0ce113956418_5 : Rule := ⟨.localLevels, "各级人民政府", "加强水土保持的宣传教育工作，普及水土保持科学知识", false⟩
theorem rule_0ce113956418_5 (xs : List Entry) :
    review check_0ce113956418_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ce113956418_5 x :=
  witness _ _
example : tests check_0ce113956418_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第三十五条（节选）　县级以上人民政府水行政主管部门应当向社会公布举报电话。
县级以上职责
-/
def check_69744c08ff10_35 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "向社会公布举报电话", false⟩
theorem rule_69744c08ff10_35 (xs : List Entry) :
    review check_69744c08ff10_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_69744c08ff10_35 x :=
  witness _ _
example : tests check_69744c08ff10_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第十四条（节选）　县级以上人民政府及有关部门应当支持边境地区的广播电视媒体开设少数民族语言频率、频道和栏目。
县级以上职责
-/
def check_8eb53944d164_14 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "支持边境地区的广播电视媒体开设少数民族语言频率、频道和栏目", false⟩
theorem rule_8eb53944d164_14 (xs : List Entry) :
    review check_8eb53944d164_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8eb53944d164_14 x :=
  witness _ _
example : tests check_8eb53944d164_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第五条（节选）　各级人民政府及其建设、地震等部门应当组织开展建设工程抗震知识的宣传教育，提高公民的防震、抗震意识。
各级职责
-/
def check_6f45621a6835_5 : Rule := ⟨.localLevels, "各级人民政府及其建设、地震等部门", "组织开展建设工程抗震知识的宣传教育，提高公民的防震、抗震意识", false⟩
theorem rule_6f45621a6835_5 (xs : List Entry) :
    review check_6f45621a6835_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6f45621a6835_5 x :=
  witness _ _
example : tests check_6f45621a6835_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第九条（节选）　县级以上人民政府或者征兵办公室应当对在征兵工作中做出显著成绩的单位和个人给予表彰奖励。
县级以上职责
-/
def check_4cf538d97d2c_9 : Rule := ⟨.countyUp, "县级以上人民政府或者征兵办公室", "对在征兵工作中做出显著成绩的单位和个人给予表彰奖励", false⟩
theorem rule_4cf538d97d2c_9 (xs : List Entry) :
    review check_4cf538d97d2c_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cf538d97d2c_9 x :=
  witness _ _
example : tests check_4cf538d97d2c_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第三十三条（节选）　县级以上人民政府应当设立抗旱专项经费，并纳入本级财政预算，用于本行政区域内的抗旱工作。
县级以上职责
-/
def check_a6530fa5b52f_33 : Rule := ⟨.countyUp, "县级以上人民政府", "设立抗旱专项经费，并纳入本级财政预算，用于本行政区域内的抗旱工作", false⟩
theorem rule_a6530fa5b52f_33 (xs : List Entry) :
    review check_a6530fa5b52f_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6530fa5b52f_33 x :=
  witness _ _
example : tests check_a6530fa5b52f_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第三十七条（节选）　任何单位和个人不得虚报、冒领、截留、挪用和私分。
普遍禁止
-/
def check_a6530fa5b52f_37 : Rule := ⟨.publicActors, "任何单位和个人", "虚报、冒领、截留、挪用和私分", true⟩
theorem rule_a6530fa5b52f_37 (xs : List Entry) :
    review check_a6530fa5b52f_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6530fa5b52f_37 x :=
  witness _ _
example : tests check_a6530fa5b52f_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第六十五条（节选）　县级以上人民政府应当对负有抚仙湖保护监督管理职责的本级部门和下一级人民政府及其负责人进行考核评价。
县级以上职责
-/
def check_825220ef7a38_65 : Rule := ⟨.countyUp, "县级以上人民政府", "对负有抚仙湖保护监督管理职责的本级部门和下一级人民政府及其负责人进行考核评价", false⟩
theorem rule_825220ef7a38_65 (xs : List Entry) :
    review check_825220ef7a38_65 xs = .conflict ↔ ∃ x ∈ xs, contrary check_825220ef7a38_65 x :=
  witness _ _
example : tests check_825220ef7a38_65 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第十九条（节选）　任何单位和个人不得强制招标人编制或者报审标底，干预其确定标底。
普遍禁止
-/
def check_9f542fa7761f_19 : Rule := ⟨.publicActors, "任何单位和个人", "强制招标人编制或者报审标底，干预其确定标底", true⟩
theorem rule_9f542fa7761f_19 (xs : List Entry) :
    review check_9f542fa7761f_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9f542fa7761f_19 x :=
  witness _ _
example : tests check_9f542fa7761f_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f9fe8430b7
原文节选
第二十一条（节选）　县级以上人民政府住房城乡建设、交通运输、水利等部门应当依法加强本行业建设工程使用散装水泥、预拌混凝土和预拌砂浆质量的监督管理。
县级以上职责
-/
def check_8d5c6e2b6953_21 : Rule := ⟨.countyUp, "县级以上人民政府住房城乡建设、交通运输、水利等部门", "依法加强本行业建设工程使用散装水泥、预拌混凝土和预拌砂浆质量的监督管理", false⟩
theorem rule_8d5c6e2b6953_21 (xs : List Entry) :
    review check_8d5c6e2b6953_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d5c6e2b6953_21 x :=
  witness _ _
example : tests check_8d5c6e2b6953_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第九条（节选）　任何单位和个人不得限制、阻碍本行政区域外的旅行社、导游和旅游车辆在本地的合法旅游经营活动。
普遍禁止
-/
def check_2b4b74dd4243_9 : Rule := ⟨.publicActors, "任何单位和个人", "限制、阻碍本行政区域外的旅行社、导游和旅游车辆在本地的合法旅游经营活动", true⟩
theorem rule_2b4b74dd4243_9 (xs : List Entry) :
    review check_2b4b74dd4243_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2b4b74dd4243_9 x :=
  witness _ _
example : tests check_2b4b74dd4243_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第六十六条（节选）　县级以上人民政府应当对负有星云湖保护监督管理职责的本级部门和下一级人民政府及其负责人进行考核评价。
县级以上职责
-/
def check_ca9129c41251_66 : Rule := ⟨.countyUp, "县级以上人民政府", "对负有星云湖保护监督管理职责的本级部门和下一级人民政府及其负责人进行考核评价", false⟩
theorem rule_ca9129c41251_66 (xs : List Entry) :
    review check_ca9129c41251_66 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca9129c41251_66 x :=
  witness _ _
example : tests check_ca9129c41251_66 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第四条（节选）　各级人民政府应当加强对村民委员会换届选举工作的组织、指导，具体工作由同级人民政府民政部门负责。
各级职责
-/
def check_b17795a7fa49_4 : Rule := ⟨.localLevels, "各级人民政府", "加强对村民委员会换届选举工作的组织、指导，具体工作由同级人民政府民政部门负责", false⟩
theorem rule_b17795a7fa49_4 (xs : List Entry) :
    review check_b17795a7fa49_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b17795a7fa49_4 x :=
  witness _ _
example : tests check_b17795a7fa49_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第十五条（节选）　县级以上人民政府林业主管部门应当建立林木良种推广体系和推广示范基地。
县级以上职责
-/
def check_b940776861cd_15 : Rule := ⟨.countyUp, "县级以上人民政府林业主管部门", "建立林木良种推广体系和推广示范基地", false⟩
theorem rule_b940776861cd_15 (xs : List Entry) :
    review check_b940776861cd_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b940776861cd_15 x :=
  witness _ _
example : tests check_b940776861cd_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第九条（节选）　乡（镇）人民政府、街道办事处应当建立健全档案工作制度规范，指定人员负责管理本机关的档案，按照规定向有关档案馆移交档案，监督、指导所属单位、基层群众性自治组织的档案工作。
乡镇和街道职责
-/
def check_771023c484ae_9 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "建立健全档案工作制度规范，指定人员负责管理本机关的档案，按照规定向有关档案馆移交档案，监督、指导所属单位、基层群众性自治组织的档案工作", false⟩
theorem rule_771023c484ae_9 (xs : List Entry) :
    review check_771023c484ae_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_771023c484ae_9 x :=
  witness _ _
example : tests check_771023c484ae_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第二十四条（节选）　各级人民政府应当制定规划、措施，加强对野生的兰科植物、药材、珍稀花卉、食用菌、竹笋以及树脂、树根、树皮等森林资源的保护和管理，做到合理开发利用。
各级职责
-/
def check_92400f06f3dc_24 : Rule := ⟨.localLevels, "各级人民政府", "制定规划、措施，加强对野生的兰科植物、药材、珍稀花卉、食用菌、竹笋以及树脂、树根、树皮等森林资源的保护和管理，做到合理开发利用", false⟩
theorem rule_92400f06f3dc_24 (xs : List Entry) :
    review check_92400f06f3dc_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_92400f06f3dc_24 x :=
  witness _ _
example : tests check_92400f06f3dc_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第二十三条（节选）　县级以上人民政府质监、工商等部门应当按照各自职责加强对森林防火产品质量的监督检查。
县级以上职责
-/
def check_329dec0875f5_23 : Rule := ⟨.countyUp, "县级以上人民政府质监、工商等部门", "按照各自职责加强对森林防火产品质量的监督检查", false⟩
theorem rule_329dec0875f5_23 (xs : List Entry) :
    review check_329dec0875f5_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_329dec0875f5_23 x :=
  witness _ _
example : tests check_329dec0875f5_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第二十九条（节选）　各级人民政府应当组织应急演练，建立应急值守、应急响应和应急处置机制，科学扑救森林火灾。
各级职责
-/
def check_329dec0875f5_29 : Rule := ⟨.localLevels, "各级人民政府", "组织应急演练，建立应急值守、应急响应和应急处置机制，科学扑救森林火灾", false⟩
theorem rule_329dec0875f5_29 (xs : List Entry) :
    review check_329dec0875f5_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_329dec0875f5_29 x :=
  witness _ _
example : tests check_329dec0875f5_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第十九条（节选）　县级以上人民政府应当安排有关部门和单位对贫困民族乡实行挂钩扶贫。
县级以上职责
-/
def check_31b103bfedbe_19 : Rule := ⟨.countyUp, "县级以上人民政府", "安排有关部门和单位对贫困民族乡实行挂钩扶贫", false⟩
theorem rule_31b103bfedbe_19 (xs : List Entry) :
    review check_31b103bfedbe_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_31b103bfedbe_19 x :=
  witness _ _
example : tests check_31b103bfedbe_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第五条（节选）　任何组织和个人不得有民族歧视、民族侮辱、民族分裂和危害国家统一的言行。
普遍禁止
-/
def check_2591f34581ed_5 : Rule := ⟨.publicActors, "任何组织和个人", "有民族歧视、民族侮辱、民族分裂和危害国家统一的言行", true⟩
theorem rule_2591f34581ed_5 (xs : List Entry) :
    review check_2591f34581ed_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2591f34581ed_5 x :=
  witness _ _
example : tests check_2591f34581ed_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第十一条（节选）　县级以上人民政府及其有关部门应当加强民族乡基础设施建设，优先安排民族乡、少数民族聚居村民生扶持项目，推动民族乡、少数民族聚居村经济社会发展和人民生活水平总体达到所在县（市、区）平均水平。
县级以上职责
-/
def check_2591f34581ed_11 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "加强民族乡基础设施建设，优先安排民族乡、少数民族聚居村民生扶持项目，推动民族乡、少数民族聚居村经济社会发展和人民生活水平总体达到所在县（市、区）平均水平", false⟩
theorem rule_2591f34581ed_11 (xs : List Entry) :
    review check_2591f34581ed_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2591f34581ed_11 x :=
  witness _ _
example : tests check_2591f34581ed_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第二十七条（节选）　县级以上人民政府应当对下一级人民政府和本级部门的示范区建设成效进行绩效评估。
县级以上职责
-/
def check_2591f34581ed_27 : Rule := ⟨.countyUp, "县级以上人民政府", "对下一级人民政府和本级部门的示范区建设成效进行绩效评估", false⟩
theorem rule_2591f34581ed_27 (xs : List Entry) :
    review check_2591f34581ed_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2591f34581ed_27 x :=
  witness _ _
example : tests check_2591f34581ed_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第三十条（节选）　县级以上人民政府及其有关部门应当加强爱国主义教育基地和民族团结进步教育基地建设，强化示范区建设和民族团结进步宣传教育，发挥报刊、广播、影视、互联网等媒体和基层文化阵地的作用，在重要纪念日、民族节庆活动中开展爱国主义和民族团结进步教育。
县级以上职责
-/
def check_2591f34581ed_30 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "加强爱国主义教育基地和民族团结进步教育基地建设，强化示范区建设和民族团结进步宣传教育，发挥报刊、广播、影视、互联网等媒体和基层文化阵地的作用，在重要纪念日、民族节庆活动中开展爱国主义和民族团结进步教育", false⟩
theorem rule_2591f34581ed_30 (xs : List Entry) :
    review check_2591f34581ed_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2591f34581ed_30 x :=
  witness _ _
example : tests check_2591f34581ed_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第二十八条（节选）　县级以上人民政府应当加强重大气象灾害预警系统建设，建立重大气象灾害预警信息紧急发布制度，明确预警信息发布权限、流程、渠道和工作机制。
县级以上职责
-/
def check_f9edccf1ee61_28 : Rule := ⟨.countyUp, "县级以上人民政府", "加强重大气象灾害预警系统建设，建立重大气象灾害预警信息紧急发布制度，明确预警信息发布权限、流程、渠道和工作机制", false⟩
theorem rule_f9edccf1ee61_28 (xs : List Entry) :
    review check_f9edccf1ee61_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9edccf1ee61_28 x :=
  witness _ _
example : tests check_f9edccf1ee61_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助上级人民政府及其有关部门做好水利工程管理和保护工作。
乡镇和街道职责
-/
def check_9b95c1a0a03f_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助上级人民政府及其有关部门做好水利工程管理和保护工作", false⟩
theorem rule_9b95c1a0a03f_4 (xs : List Entry) :
    review check_9b95c1a0a03f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9b95c1a0a03f_4 x :=
  witness _ _
example : tests check_9b95c1a0a03f_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第八条（节选）　县级以上人民政府应当依据水土流失调查结果，划定并公告水土流失重点预防区和重点治理区。
县级以上职责
-/
def check_abd02babb14d_8 : Rule := ⟨.countyUp, "县级以上人民政府", "依据水土流失调查结果，划定并公告水土流失重点预防区和重点治理区", false⟩
theorem rule_abd02babb14d_8 (xs : List Entry) :
    review check_abd02babb14d_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_abd02babb14d_8 x :=
  witness _ _
example : tests check_abd02babb14d_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第十条（节选）　村（居）民委员会应当有兼职法制宣传员。
村居委员会职责
-/
def check_1b19e59470e3_10 : Rule := ⟨.committees, "村（居）民委员会", "有兼职法制宣传员", false⟩
theorem rule_1b19e59470e3_10 (xs : List Entry) :
    review check_1b19e59470e3_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b19e59470e3_10 x :=
  witness _ _
example : tests check_1b19e59470e3_10 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da00a118e7
原文节选
第十七条（节选）　村（居）民委员会应当采取多种形式，向村（居）民宣传法律常识。
村居委员会职责
-/
def check_1b19e59470e3_17 : Rule := ⟨.committees, "村（居）民委员会", "采取多种形式，向村（居）民宣传法律常识", false⟩
theorem rule_1b19e59470e3_17 (xs : List Entry) :
    review check_1b19e59470e3_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b19e59470e3_17 x :=
  witness _ _
example : tests check_1b19e59470e3_17 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第三十八条（节选）　县级以上人民政府应当加强地下空间地理信息的监测、采集和更新。
县级以上职责
-/
def check_b472300564e1_38 : Rule := ⟨.countyUp, "县级以上人民政府", "加强地下空间地理信息的监测、采集和更新", false⟩
theorem rule_b472300564e1_38 (xs : List Entry) :
    review check_b472300564e1_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b472300564e1_38 x :=
  witness _ _
example : tests check_b472300564e1_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第五条（节选）　县级以上人民政府应当根据消费者协会履行法定职能的需要为其配备相应的人员，安排必需的工作经费。
县级以上职责
-/
def check_213c6e873c81_5 : Rule := ⟨.countyUp, "县级以上人民政府", "根据消费者协会履行法定职能的需要为其配备相应的人员，安排必需的工作经费", false⟩
theorem rule_213c6e873c81_5 (xs : List Entry) :
    review check_213c6e873c81_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_213c6e873c81_5 x :=
  witness _ _
example : tests check_213c6e873c81_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第四十条（节选）　任何单位和个人都应当服从指挥。
普遍义务
-/
def check_0495550ab552_40 : Rule := ⟨.publicActors, "任何单位和个人都", "服从指挥", false⟩
theorem rule_0495550ab552_40 (xs : List Entry) :
    review check_0495550ab552_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0495550ab552_40 x :=
  witness _ _
example : tests check_0495550ab552_40 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第十九条（节选）　任何单位和个人不得转让国家公布淘汰的生产技术、工艺、设备或者产品。
普遍禁止
-/
def check_a63e96a1814e_19 : Rule := ⟨.publicActors, "任何单位和个人", "转让国家公布淘汰的生产技术、工艺、设备或者产品", true⟩
theorem rule_a63e96a1814e_19 (xs : List Entry) :
    review check_a63e96a1814e_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a63e96a1814e_19 x :=
  witness _ _
example : tests check_a63e96a1814e_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第三十一条（节选）　县级以上人民政府渔业行政主管部门应当加强水生生物增殖放流的监督管理。
县级以上职责
-/
def check_2d2efe5c1d31_31 : Rule := ⟨.countyUp, "县级以上人民政府渔业行政主管部门", "加强水生生物增殖放流的监督管理", false⟩
theorem rule_2d2efe5c1d31_31 (xs : List Entry) :
    review check_2d2efe5c1d31_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d2efe5c1d31_31 x :=
  witness _ _
example : tests check_2d2efe5c1d31_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第三十五条（节选）　县级以上人民政府工商行政管理部门、渔业行政主管部门应当建立水生野生动物及其产品经营利用的监督检查制度，加强对进入市场的水生野生动物及其产品的监督管理。
县级以上职责
-/
def check_2d2efe5c1d31_35 : Rule := ⟨.countyUp, "县级以上人民政府工商行政管理部门、渔业行政主管部门", "建立水生野生动物及其产品经营利用的监督检查制度，加强对进入市场的水生野生动物及其产品的监督管理", false⟩
theorem rule_2d2efe5c1d31_35 (xs : List Entry) :
    review check_2d2efe5c1d31_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d2efe5c1d31_35 x :=
  witness _ _
example : tests check_2d2efe5c1d31_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第四十一条（节选）　县级以上人民政府卫生、工商行政管理等部门应当加强对销售的水产加工食品质量安全的监督管理。
县级以上职责
-/
def check_2d2efe5c1d31_41 : Rule := ⟨.countyUp, "县级以上人民政府卫生、工商行政管理等部门", "加强对销售的水产加工食品质量安全的监督管理", false⟩
theorem rule_2d2efe5c1d31_41 (xs : List Entry) :
    review check_2d2efe5c1d31_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d2efe5c1d31_41 x :=
  witness _ _
example : tests check_2d2efe5c1d31_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第七条（节选）　各级人民政府应当加强湿地保护宣传教育工作，普及湿地知识，增强全社会湿地保护意识。
各级职责
-/
def check_bef07a7c59a9_7 : Rule := ⟨.localLevels, "各级人民政府", "加强湿地保护宣传教育工作，普及湿地知识，增强全社会湿地保护意识", false⟩
theorem rule_bef07a7c59a9_7 (xs : List Entry) :
    review check_bef07a7c59a9_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bef07a7c59a9_7 x :=
  witness _ _
example : tests check_bef07a7c59a9_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第十一条（节选）　各级人民政府应当采取有效措施，落实湿地面积总量管控目标的要求。
各级职责
-/
def check_bef07a7c59a9_11 : Rule := ⟨.localLevels, "各级人民政府", "采取有效措施，落实湿地面积总量管控目标的要求", false⟩
theorem rule_bef07a7c59a9_11 (xs : List Entry) :
    review check_bef07a7c59a9_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bef07a7c59a9_11 x :=
  witness _ _
example : tests check_bef07a7c59a9_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第十五条（节选）　任何单位和个人不得擅自移动或者破坏湿地保护标志。
普遍禁止
-/
def check_bef07a7c59a9_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏湿地保护标志", true⟩
theorem rule_bef07a7c59a9_15 (xs : List Entry) :
    review check_bef07a7c59a9_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bef07a7c59a9_15 x :=
  witness _ _
example : tests check_bef07a7c59a9_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第二十九条（节选）　各级人民政府应当鼓励有关单位优先安排当地居民参与湿地管护。
各级职责
-/
def check_bef07a7c59a9_29 : Rule := ⟨.localLevels, "各级人民政府", "鼓励有关单位优先安排当地居民参与湿地管护", false⟩
theorem rule_bef07a7c59a9_29 (xs : List Entry) :
    review check_bef07a7c59a9_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bef07a7c59a9_29 x :=
  witness _ _
example : tests check_bef07a7c59a9_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第三十六条（节选）　县级以上人民政府林业草原、自然资源、水行政、住房城乡建设、生态环境、农业农村主管部门应当按照职责分工对湿地的保护、修复、利用等活动进行监督检查，依法查处破坏湿地的违法行为。
县级以上职责
-/
def check_bef07a7c59a9_36 : Rule := ⟨.countyUp, "县级以上人民政府林业草原、自然资源、水行政、住房城乡建设、生态环境、农业农村主管部门", "按照职责分工对湿地的保护、修复、利用等活动进行监督检查，依法查处破坏湿地的违法行为", false⟩
theorem rule_bef07a7c59a9_36 (xs : List Entry) :
    review check_bef07a7c59a9_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bef07a7c59a9_36 x :=
  witness _ _
example : tests check_bef07a7c59a9_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第七十七条（节选）　县级以上人民政府应当对负有滇池保护监督管理职责的本级部门和下一级人民政府及其负责人进行考核评价。
县级以上职责
-/
def check_d6c95ee6fdca_77 : Rule := ⟨.countyUp, "县级以上人民政府", "对负有滇池保护监督管理职责的本级部门和下一级人民政府及其负责人进行考核评价", false⟩
theorem rule_d6c95ee6fdca_77 (xs : List Entry) :
    review check_d6c95ee6fdca_77 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d6c95ee6fdca_77 x :=
  witness _ _
example : tests check_d6c95ee6fdca_77 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第五十四条（节选）　任何单位和个人不得强制燃气经营企业和燃气用户投保。
普遍禁止
-/
def check_945afbc0a546_54 : Rule := ⟨.publicActors, "任何单位和个人", "强制燃气经营企业和燃气用户投保", true⟩
theorem rule_945afbc0a546_54 (xs : List Entry) :
    review check_945afbc0a546_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_945afbc0a546_54 x :=
  witness _ _
example : tests check_945afbc0a546_54 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第十三条（节选）　县级以上人民政府及有关部门应当对在牛栏江流域保护工作中做出显著成绩的单位和个人给予表彰或者奖励。
县级以上职责
-/
def check_2acda9c27ecf_13 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "对在牛栏江流域保护工作中做出显著成绩的单位和个人给予表彰或者奖励", false⟩
theorem rule_2acda9c27ecf_13 (xs : List Entry) :
    review check_2acda9c27ecf_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2acda9c27ecf_13 x :=
  witness _ _
example : tests check_2acda9c27ecf_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第三十六条（节选）　任何单位和个人不得占用、损坏无障碍设施或者改变其用途。
普遍禁止
-/
def check_b9e686adc1df_36 : Rule := ⟨.publicActors, "任何单位和个人", "占用、损坏无障碍设施或者改变其用途", true⟩
theorem rule_b9e686adc1df_36 (xs : List Entry) :
    review check_b9e686adc1df_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b9e686adc1df_36 x :=
  witness _ _
example : tests check_b9e686adc1df_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第十二条（节选）　县级以上人民政府及其有关部门应当将生态环境分区管控方案作为区域开发建设、生态环境影响评价和监督管理的重要依据。
县级以上职责
-/
def check_7c44ac69deaa_12 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "将生态环境分区管控方案作为区域开发建设、生态环境影响评价和监督管理的重要依据", false⟩
theorem rule_7c44ac69deaa_12 (xs : List Entry) :
    review check_7c44ac69deaa_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c44ac69deaa_12 x :=
  witness _ _
example : tests check_7c44ac69deaa_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第十九条（节选）　县级以上人民政府应当建立健全跨行政区域的重点区域、流域生态环境联合保护协调机制，协商跨行政区域污染防治重大事项，强化资源环境信息共享以及污染预警应急联动，加强跨行政区域的环境污染联防联控，共同做好生态环境保护和污染治理工作。
县级以上职责
-/
def check_7c44ac69deaa_19 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全跨行政区域的重点区域、流域生态环境联合保护协调机制，协商跨行政区域污染防治重大事项，强化资源环境信息共享以及污染预警应急联动，加强跨行政区域的环境污染联防联控，共同做好生态环境保护和污染治理工作", false⟩
theorem rule_7c44ac69deaa_19 (xs : List Entry) :
    review check_7c44ac69deaa_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c44ac69deaa_19 x :=
  witness _ _
example : tests check_7c44ac69deaa_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第三十二条（节选）　各级人民政府应当加强长江、珠江、澜沧江、红河、怒江、伊洛瓦底江等水系云南部分的保护和治理。
各级职责
-/
def check_7c44ac69deaa_32 : Rule := ⟨.localLevels, "各级人民政府", "加强长江、珠江、澜沧江、红河、怒江、伊洛瓦底江等水系云南部分的保护和治理", false⟩
theorem rule_7c44ac69deaa_32 (xs : List Entry) :
    review check_7c44ac69deaa_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c44ac69deaa_32 x :=
  witness _ _
example : tests check_7c44ac69deaa_32 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第三十三条（节选）　各级人民政府应当落实保护发展森林、草原资源责任，开展国土绿化行动，提升重点生态功能区和生态环境敏感脆弱区域的水源涵养、水土保持、生物多样性保护水平，提升森林草原火灾和有害生物防控能力，增强森林草原生态系统质量和稳定性。
各级职责
-/
def check_7c44ac69deaa_33 : Rule := ⟨.localLevels, "各级人民政府", "落实保护发展森林、草原资源责任，开展国土绿化行动，提升重点生态功能区和生态环境敏感脆弱区域的水源涵养、水土保持、生物多样性保护水平，提升森林草原火灾和有害生物防控能力，增强森林草原生态系统质量和稳定性", false⟩
theorem rule_7c44ac69deaa_33 (xs : List Entry) :
    review check_7c44ac69deaa_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c44ac69deaa_33 x :=
  witness _ _
example : tests check_7c44ac69deaa_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第三十三条（节选）　县级以上人民政府及其环境保护、林业、农业、卫生、文化等行政主管部门应当加强与生物多样性保护相关的传统知识、方法和技能的调查、收集、整理、保护。
县级以上职责
-/
def check_79a220f59bf1_33 : Rule := ⟨.countyUp, "县级以上人民政府及其环境保护、林业、农业、卫生、文化等行政主管部门", "加强与生物多样性保护相关的传统知识、方法和技能的调查、收集、整理、保护", false⟩
theorem rule_79a220f59bf1_33 (xs : List Entry) :
    review check_79a220f59bf1_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_79a220f59bf1_33 x :=
  witness _ _
example : tests check_79a220f59bf1_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第十条（节选）　县级以上人民政府有关部门应当做好职责范围内的矛盾纠纷化解工作，加强与其他部门和地区间矛盾纠纷化解工作衔接，依法开展行政调解、行政复议、行政裁决工作，指导本部门领域行业性、专业性人民调解组织建设。
县级以上职责
-/
def check_107e7062defb_10 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "做好职责范围内的矛盾纠纷化解工作，加强与其他部门和地区间矛盾纠纷化解工作衔接，依法开展行政调解、行政复议、行政裁决工作，指导本部门领域行业性、专业性人民调解组织建设", false⟩
theorem rule_107e7062defb_10 (xs : List Entry) :
    review check_107e7062defb_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_107e7062defb_10 x :=
  witness _ _
example : tests check_107e7062defb_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当指导、支持和帮助村（居）民委员会将社会科学知识纳入村（居）民自我教育的内容，开展多种形式的社会科学普及活动。
乡镇和街道职责
-/
def check_60ebaf5d7016_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导、支持和帮助村（居）民委员会将社会科学知识纳入村（居）民自我教育的内容，开展多种形式的社会科学普及活动", false⟩
theorem rule_60ebaf5d7016_5 (xs : List Entry) :
    review check_60ebaf5d7016_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60ebaf5d7016_5 x :=
  witness _ _
example : tests check_60ebaf5d7016_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第十六条（节选）　乡（镇）人民政府、街道办事处应当采取群众喜闻乐见、通俗易懂、形式多样的方式开展社会科学普及活动。
乡镇和街道职责
-/
def check_60ebaf5d7016_16 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "采取群众喜闻乐见、通俗易懂、形式多样的方式开展社会科学普及活动", false⟩
theorem rule_60ebaf5d7016_16 (xs : List Entry) :
    review check_60ebaf5d7016_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60ebaf5d7016_16 x :=
  witness _ _
example : tests check_60ebaf5d7016_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第三十三条（节选）　任何单位和个人不得侵占、截留、挪用。
普遍禁止
-/
def check_60ebaf5d7016_33 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、截留、挪用", true⟩
theorem rule_60ebaf5d7016_33 (xs : List Entry) :
    review check_60ebaf5d7016_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60ebaf5d7016_33 x :=
  witness _ _
example : tests check_60ebaf5d7016_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第四条（节选）　县级以上人民政府应当将禁毒工作纳入国民经济和社会发展规划，将禁毒经费列入本级财政预算，并纳入综合考核范围。
县级以上职责
-/
def check_0b7bf317dc4a_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将禁毒工作纳入国民经济和社会发展规划，将禁毒经费列入本级财政预算，并纳入综合考核范围", false⟩
theorem rule_0b7bf317dc4a_4 (xs : List Entry) :
    review check_0b7bf317dc4a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b7bf317dc4a_4 x :=
  witness _ _
example : tests check_0b7bf317dc4a_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第三十七条（节选）　乡镇人民政府、街道办事处应当成立社区戒毒（康复）工作领导小组及其办公室，配备与任务相适应的专职工作人员，组成社区戒毒（康复）工作小组，具体实施社区戒毒（康复）措施。
乡镇和街道职责
-/
def check_0b7bf317dc4a_37 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "成立社区戒毒（康复）工作领导小组及其办公室，配备与任务相适应的专职工作人员，组成社区戒毒（康复）工作小组，具体实施社区戒毒（康复）措施", false⟩
theorem rule_0b7bf317dc4a_37 (xs : List Entry) :
    review check_0b7bf317dc4a_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b7bf317dc4a_37 x :=
  witness _ _
example : tests check_0b7bf317dc4a_37 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第四条（节选）　县级以上人民政府应当建立和完善科普工作协调制度。
县级以上职责
-/
def check_38bcbcf0f3e8_4 : Rule := ⟨.countyUp, "县级以上人民政府", "建立和完善科普工作协调制度", false⟩
theorem rule_38bcbcf0f3e8_4 (xs : List Entry) :
    review check_38bcbcf0f3e8_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_38bcbcf0f3e8_4 x :=
  witness _ _
example : tests check_38bcbcf0f3e8_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第六十五条（节选）　县级以上人民政府应当对负有程海保护监管职责的本级部门和下一级人民政府及其负责人进行考核评价。
县级以上职责
-/
def check_aa0082819e1f_65 : Rule := ⟨.countyUp, "县级以上人民政府", "对负有程海保护监管职责的本级部门和下一级人民政府及其负责人进行考核评价", false⟩
theorem rule_aa0082819e1f_65 (xs : List Entry) :
    review check_aa0082819e1f_65 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa0082819e1f_65 x :=
  witness _ _
example : tests check_aa0082819e1f_65 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第十五条（节选）　县级以上人民政府应当将适宜的学校、广场、公园、绿地、体育场馆等确定为应急避难场所，设立统一、规范、明显的标识和导引图，向社会公布。
县级以上职责
-/
def check_52075afc5d6d_15 : Rule := ⟨.countyUp, "县级以上人民政府", "将适宜的学校、广场、公园、绿地、体育场馆等确定为应急避难场所，设立统一、规范、明显的标识和导引图，向社会公布", false⟩
theorem rule_52075afc5d6d_15 (xs : List Entry) :
    review check_52075afc5d6d_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52075afc5d6d_15 x :=
  witness _ _
example : tests check_52075afc5d6d_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46aafa036ecb
原文节选
第四条（节选）　村民委员会、居民委员会应当指定人员，负责统计工作。
村居委员会职责
-/
def check_db7f0d5d78cf_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "指定人员，负责统计工作", false⟩
theorem rule_db7f0d5d78cf_4 (xs : List Entry) :
    review check_db7f0d5d78cf_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db7f0d5d78cf_4 x :=
  witness _ _
example : tests check_db7f0d5d78cf_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第七条（节选）　各级人民政府应当根据本行政区域内的国土资源状况，制定绿化造林规划，确定近期和长远目标。
各级职责
-/
def check_7b28f62dd237_7 : Rule := ⟨.localLevels, "各级人民政府", "根据本行政区域内的国土资源状况，制定绿化造林规划，确定近期和长远目标", false⟩
theorem rule_7b28f62dd237_7 (xs : List Entry) :
    review check_7b28f62dd237_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7b28f62dd237_7 x :=
  witness _ _
example : tests check_7b28f62dd237_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当确定专人负责老年人权益保障工作，提供必要的工作条件。
乡镇和街道职责
-/
def check_7f478852bd49_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "确定专人负责老年人权益保障工作，提供必要的工作条件", false⟩
theorem rule_7f478852bd49_5 (xs : List Entry) :
    review check_7f478852bd49_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7f478852bd49_5 x :=
  witness _ _
example : tests check_7f478852bd49_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第二十一条（节选）　县级以上人民政府应当对享受最低生活保障的老年人和经济困难的失独老年人、独生子女伤残的老年人、无子女老年人给予医疗救助。
县级以上职责
-/
def check_7f478852bd49_21 : Rule := ⟨.countyUp, "县级以上人民政府", "对享受最低生活保障的老年人和经济困难的失独老年人、独生子女伤残的老年人、无子女老年人给予医疗救助", false⟩
theorem rule_7f478852bd49_21 (xs : List Entry) :
    review check_7f478852bd49_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7f478852bd49_21 x :=
  witness _ _
example : tests check_7f478852bd49_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016a0b99ad857086
原文节选
第二十七条（节选）　县级以上人民政府应当对城市公共交通企业给予补助。
县级以上职责
-/
def check_7f478852bd49_27 : Rule := ⟨.countyUp, "县级以上人民政府", "对城市公共交通企业给予补助", false⟩
theorem rule_7f478852bd49_27 (xs : List Entry) :
    review check_7f478852bd49_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7f478852bd49_27 x :=
  witness _ _
example : tests check_7f478852bd49_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第十八条（节选）　任何组织和个人不得挪用、克扣职业教育经费。
普遍禁止
-/
def check_89cfef37425b_18 : Rule := ⟨.publicActors, "任何组织和个人", "挪用、克扣职业教育经费", true⟩
theorem rule_89cfef37425b_18 (xs : List Entry) :
    review check_89cfef37425b_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_89cfef37425b_18 x :=
  witness _ _
example : tests check_89cfef37425b_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第十九条（节选）　县级以上各级人民政府应当每年安排职业教育专款，用于加强骨干职业学校建设和扶持贫困地区职业教育的发展。
县级以上职责
-/
def check_89cfef37425b_19 : Rule := ⟨.countyUp, "县级以上各级人民政府", "每年安排职业教育专款，用于加强骨干职业学校建设和扶持贫困地区职业教育的发展", false⟩
theorem rule_89cfef37425b_19 (xs : List Entry) :
    review check_89cfef37425b_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_89cfef37425b_19 x :=
  witness _ _
example : tests check_89cfef37425b_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第十一条（节选）　乡（镇）人民政府、街道办事处应当利用贴近农村居民的宣传形式，做好外出务工人员及其家庭成员防艾知识的宣传教育。
乡镇和街道职责
-/
def check_e18947a3f914_11 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "利用贴近农村居民的宣传形式，做好外出务工人员及其家庭成员防艾知识的宣传教育", false⟩
theorem rule_e18947a3f914_11 (xs : List Entry) :
    review check_e18947a3f914_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e18947a3f914_11 x :=
  witness _ _
example : tests check_e18947a3f914_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省节约用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dfbacd1e9c
原文节选
第十六条（节选）　县级以上人民政府及其水利、住房城乡建设、工业和信息化、农业、科技等行政主管部门应当对行业节水技术进行指导，组织节水技术培训和推广。
县级以上职责
-/
def check_61bb90e5f8bb_16 : Rule := ⟨.countyUp, "县级以上人民政府及其水利、住房城乡建设、工业和信息化、农业、科技等行政主管部门", "对行业节水技术进行指导，组织节水技术培训和推广", false⟩
theorem rule_61bb90e5f8bb_16 (xs : List Entry) :
    review check_61bb90e5f8bb_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_61bb90e5f8bb_16 x :=
  witness _ _
example : tests check_61bb90e5f8bb_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第二十条（节选）　县级以上人民政府及其有关部门应当定期调查评估地下水资源状况，监测地下水水量、水位、水环境质量，并采取相应风险防范措施，保障地下水资源安全。
县级以上职责
-/
def check_b8ffb56a6d1d_20 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "定期调查评估地下水资源状况，监测地下水水量、水位、水环境质量，并采取相应风险防范措施，保障地下水资源安全", false⟩
theorem rule_b8ffb56a6d1d_20 (xs : List Entry) :
    review check_b8ffb56a6d1d_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8ffb56a6d1d_20 x :=
  witness _ _
example : tests check_b8ffb56a6d1d_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第二十七条（节选）　县级以上人民政府应当建设废弃土石渣综合利用信息平台，加强对生产建设活动废弃土石渣收集、清运、集中堆放的管理，鼓励开展综合利用。
县级以上职责
-/
def check_b8ffb56a6d1d_27 : Rule := ⟨.countyUp, "县级以上人民政府", "建设废弃土石渣综合利用信息平台，加强对生产建设活动废弃土石渣收集、清运、集中堆放的管理，鼓励开展综合利用", false⟩
theorem rule_b8ffb56a6d1d_27 (xs : List Entry) :
    review check_b8ffb56a6d1d_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8ffb56a6d1d_27 x :=
  witness _ _
example : tests check_b8ffb56a6d1d_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第五十三条（节选）　县级以上人民政府及其有关部门应当与邻省同级人民政府及其有关部门建立健全赤水河流域生态环境、资源、水文、气象、自然灾害等监测网络体系和信息共享系统，加强水质、水量等监测站点的统筹布局和联合监测，提高监测能力，实现信息共享。
县级以上职责
-/
def check_b8ffb56a6d1d_53 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "与邻省同级人民政府及其有关部门建立健全赤水河流域生态环境、资源、水文、气象、自然灾害等监测网络体系和信息共享系统，加强水质、水量等监测站点的统筹布局和联合监测，提高监测能力，实现信息共享", false⟩
theorem rule_b8ffb56a6d1d_53 (xs : List Entry) :
    review check_b8ffb56a6d1d_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8ffb56a6d1d_53 x :=
  witness _ _
example : tests check_b8ffb56a6d1d_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省边境管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddf05f1cb5
原文节选
第十三条（节选）　任何单位和个人不得协助、运送他人非法出境入境或者为非法出境入境人员提供便利。
普遍禁止
-/
def check_7c834a18e29e_13 : Rule := ⟨.publicActors, "任何单位和个人", "协助、运送他人非法出境入境或者为非法出境入境人员提供便利", true⟩
theorem rule_7c834a18e29e_13 (xs : List Entry) :
    review check_7c834a18e29e_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c834a18e29e_13 x :=
  witness _ _
example : tests check_7c834a18e29e_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
