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

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第十六条（节选）　各级人民政府应当积极筹措资金，统筹安排，保证继续教育管理工作的正常经费需要。
各级职责
-/
def check_b2caf5d37421_16 : Rule := ⟨.localLevels, "各级人民政府", "积极筹措资金，统筹安排，保证继续教育管理工作的正常经费需要", false⟩
theorem rule_b2caf5d37421_16 (xs : List Entry) :
    review check_b2caf5d37421_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b2caf5d37421_16 x :=
  witness _ _
example : tests check_b2caf5d37421_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第二十三条（节选）　县级以上人民政府应当建立健全专利行政执法与司法衔接机制，加强专利行政部门与公安机关、人民法院、人民检察院的协调配合，共同打击专利违法犯罪行为。
县级以上职责
-/
def check_e0c05f06098e_23 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全专利行政执法与司法衔接机制，加强专利行政部门与公安机关、人民法院、人民检察院的协调配合，共同打击专利违法犯罪行为", false⟩
theorem rule_e0c05f06098e_23 (xs : List Entry) :
    review check_e0c05f06098e_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e0c05f06098e_23 x :=
  witness _ _
example : tests check_e0c05f06098e_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第四十八条（节选）　县级以上人民政府教育、人力资源社会保障等部门应当指导高等学校、中等职业学校（含技工学校）、职业培训机构等，结合中小企业人才需求情况合理设置学科和教学培训内容，为中小企业培养经营管理、专业技术、技能应用等方面的人才。
县级以上职责
-/
def check_6e5a65df1ffb_48 : Rule := ⟨.countyUp, "县级以上人民政府教育、人力资源社会保障等部门", "指导高等学校、中等职业学校（含技工学校）、职业培训机构等，结合中小企业人才需求情况合理设置学科和教学培训内容，为中小企业培养经营管理、专业技术、技能应用等方面的人才", false⟩
theorem rule_6e5a65df1ffb_48 (xs : List Entry) :
    review check_6e5a65df1ffb_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6e5a65df1ffb_48 x :=
  witness _ _
example : tests check_6e5a65df1ffb_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01891a9f8bb10d99
原文节选
第五十六条（节选）　县级以上人民政府司法行政部门应当按照国家和省有关规定，整合法律服务资源，完善公共法律服务体系，为促进中小企业健康发展提供法律服务。
县级以上职责
-/
def check_6e5a65df1ffb_56 : Rule := ⟨.countyUp, "县级以上人民政府司法行政部门", "按照国家和省有关规定，整合法律服务资源，完善公共法律服务体系，为促进中小企业健康发展提供法律服务", false⟩
theorem rule_6e5a65df1ffb_56 (xs : List Entry) :
    review check_6e5a65df1ffb_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6e5a65df1ffb_56 x :=
  witness _ _
example : tests check_6e5a65df1ffb_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第三条（节选）　县级以上人民政府应当建立和完善义务教育经费保障机制，保证义务教育制度实施。
县级以上职责
-/
def check_98ff8c4e68c3_3 : Rule := ⟨.countyUp, "县级以上人民政府", "建立和完善义务教育经费保障机制，保证义务教育制度实施", false⟩
theorem rule_98ff8c4e68c3_3 (xs : List Entry) :
    review check_98ff8c4e68c3_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98ff8c4e68c3_3 x :=
  witness _ _
example : tests check_98ff8c4e68c3_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第十五条（节选）　居民委员会、村民委员会应当协助人民政府做好工作。
村居委员会职责
-/
def check_98ff8c4e68c3_15 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助人民政府做好工作", false⟩
theorem rule_98ff8c4e68c3_15 (xs : List Entry) :
    review check_98ff8c4e68c3_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98ff8c4e68c3_15 x :=
  witness _ _
example : tests check_98ff8c4e68c3_15 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第四十九条（节选）　县级以上人民政府及其教育行政部门应当建立课程评估机制，保障课程方案实施。
县级以上职责
-/
def check_98ff8c4e68c3_49 : Rule := ⟨.countyUp, "县级以上人民政府及其教育行政部门", "建立课程评估机制，保障课程方案实施", false⟩
theorem rule_98ff8c4e68c3_49 (xs : List Entry) :
    review check_98ff8c4e68c3_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98ff8c4e68c3_49 x :=
  witness _ _
example : tests check_98ff8c4e68c3_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第六十四条（节选）　任何组织和个人不得向学校非法收取或者摊派费用。
普遍禁止
-/
def check_98ff8c4e68c3_64 : Rule := ⟨.publicActors, "任何组织和个人", "向学校非法收取或者摊派费用", true⟩
theorem rule_98ff8c4e68c3_64 (xs : List Entry) :
    review check_98ff8c4e68c3_64 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98ff8c4e68c3_64 x :=
  witness _ _
example : tests check_98ff8c4e68c3_64 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第四条（节选）　任何单位和个人不得侵害劳动者、用人单位和人力资源服务机构的合法权益。
普遍禁止
-/
def check_f5bceec54f28_4 : Rule := ⟨.publicActors, "任何单位和个人", "侵害劳动者、用人单位和人力资源服务机构的合法权益", true⟩
theorem rule_f5bceec54f28_4 (xs : List Entry) :
    review check_f5bceec54f28_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f5bceec54f28_4 x :=
  witness _ _
example : tests check_f5bceec54f28_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c43b98761450
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助做好本辖区人工影响天气相关工作。
乡镇和街道职责
-/
def check_15bfaf706842_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好本辖区人工影响天气相关工作", false⟩
theorem rule_15bfaf706842_5 (xs : List Entry) :
    review check_15bfaf706842_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_15bfaf706842_5 x :=
  witness _ _
example : tests check_15bfaf706842_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第四条（节选）　县级以上人民政府应当将人才工作纳入国民经济与社会发展规划和年度计划，推进人才发展体制机制改革，制定实施人才发展规划和年度计划，并将人才建设资金作为财政支出重点领域予以优先保障。
县级以上职责
-/
def check_1322f8e03c76_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将人才工作纳入国民经济与社会发展规划和年度计划，推进人才发展体制机制改革，制定实施人才发展规划和年度计划，并将人才建设资金作为财政支出重点领域予以优先保障", false⟩
theorem rule_1322f8e03c76_4 (xs : List Entry) :
    review check_1322f8e03c76_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1322f8e03c76_4 x :=
  witness _ _
example : tests check_1322f8e03c76_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第八条（节选）　县级以上人民政府应当积极推进人才服务管理体制改革，保障和落实用人单位自主权，发挥用人单位在人才培养、引进和使用中的主导作用。
县级以上职责
-/
def check_1322f8e03c76_8 : Rule := ⟨.countyUp, "县级以上人民政府", "积极推进人才服务管理体制改革，保障和落实用人单位自主权，发挥用人单位在人才培养、引进和使用中的主导作用", false⟩
theorem rule_1322f8e03c76_8 (xs : List Entry) :
    review check_1322f8e03c76_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1322f8e03c76_8 x :=
  witness _ _
example : tests check_1322f8e03c76_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第十六条（节选）　县级以上人民政府应当对从事新型研发机构建设的高等学校、科研机构以及其他企业事业单位和社会组织给予支持。
县级以上职责
-/
def check_1322f8e03c76_16 : Rule := ⟨.countyUp, "县级以上人民政府", "对从事新型研发机构建设的高等学校、科研机构以及其他企业事业单位和社会组织给予支持", false⟩
theorem rule_1322f8e03c76_16 (xs : List Entry) :
    review check_1322f8e03c76_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1322f8e03c76_16 x :=
  witness _ _
example : tests check_1322f8e03c76_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186dd95ee60b9
原文节选
第五十四条（节选）　县级以上人民政府应当加强知识产权运营服务体系建设，建立知识产权交易评估评价、质押融资风险补偿扶持等机制，促进知识产权转移转化。
县级以上职责
-/
def check_1322f8e03c76_54 : Rule := ⟨.countyUp, "县级以上人民政府", "加强知识产权运营服务体系建设，建立知识产权交易评估评价、质押融资风险补偿扶持等机制，促进知识产权转移转化", false⟩
theorem rule_1322f8e03c76_54 (xs : List Entry) :
    review check_1322f8e03c76_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1322f8e03c76_54 x :=
  witness _ _
example : tests check_1322f8e03c76_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第四条（节选）　县级以上人民政府应当建立健全国有资产保值增值考核和责任追究制度，落实企业国有资产保值增值责任。
县级以上职责
-/
def check_d4ffc7ba2a70_4 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全国有资产保值增值考核和责任追究制度，落实企业国有资产保值增值责任", false⟩
theorem rule_d4ffc7ba2a70_4 (xs : List Entry) :
    review check_d4ffc7ba2a70_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d4ffc7ba2a70_4 x :=
  witness _ _
example : tests check_d4ffc7ba2a70_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第五条（节选）　各级人民政府和有关部门、司法机关应当按照权利平等、机会平等、规则平等的原则，保障各种所有制经济依法平等使用生产要素、公平参与市场竞争、同等受到法律保护。
各级职责
-/
def check_6c39065599ce_5 : Rule := ⟨.localLevels, "各级人民政府和有关部门、司法机关", "按照权利平等、机会平等、规则平等的原则，保障各种所有制经济依法平等使用生产要素、公平参与市场竞争、同等受到法律保护", false⟩
theorem rule_6c39065599ce_5 (xs : List Entry) :
    review check_6c39065599ce_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c39065599ce_5 x :=
  witness _ _
example : tests check_6c39065599ce_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第二十五条（节选）　县级以上人民政府、人民法院应当建立和完善企业破产工作联动机制，协调解决企业破产启动、职工安置、资产处置、信用修复、涉税事项处理、破产企业重整等问题。
县级以上职责
-/
def check_6c39065599ce_25 : Rule := ⟨.countyUp, "县级以上人民政府、人民法院", "建立和完善企业破产工作联动机制，协调解决企业破产启动、职工安置、资产处置、信用修复、涉税事项处理、破产企业重整等问题", false⟩
theorem rule_6c39065599ce_25 (xs : List Entry) :
    review check_6c39065599ce_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c39065599ce_25 x :=
  witness _ _
example : tests check_6c39065599ce_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第二十七条（节选）　县级以上人民政府人力资源社会保障部门应当加大破产企业职工权益保障力度，完善职工社会保险关系转移、退休人员社会化管理、档案接转等制度，保障职工合法权益。
县级以上职责
-/
def check_6c39065599ce_27 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障部门", "加大破产企业职工权益保障力度，完善职工社会保险关系转移、退休人员社会化管理、档案接转等制度，保障职工合法权益", false⟩
theorem rule_6c39065599ce_27 (xs : List Entry) :
    review check_6c39065599ce_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c39065599ce_27 x :=
  witness _ _
example : tests check_6c39065599ce_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第四十一条（节选）　县级以上人民政府应当组织有关部门编制并公布证明事项清单，逐项列明设定依据、索要单位、开具单位、办理指南等。
县级以上职责
-/
def check_6c39065599ce_41 : Rule := ⟨.countyUp, "县级以上人民政府", "组织有关部门编制并公布证明事项清单，逐项列明设定依据、索要单位、开具单位、办理指南等", false⟩
theorem rule_6c39065599ce_41 (xs : List Entry) :
    review check_6c39065599ce_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c39065599ce_41 x :=
  witness _ _
example : tests check_6c39065599ce_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第四十三条（节选）　县级以上人民政府及其有关部门应当对政策措施进行全面评估，避免因政策措施叠加或者相互不协调对市场主体正常生产经营活动造成不利影响。
县级以上职责
-/
def check_6c39065599ce_43 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "对政策措施进行全面评估，避免因政策措施叠加或者相互不协调对市场主体正常生产经营活动造成不利影响", false⟩
theorem rule_6c39065599ce_43 (xs : List Entry) :
    review check_6c39065599ce_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c39065599ce_43 x :=
  witness _ _
example : tests check_6c39065599ce_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第四十七条（节选）　县级以上人民政府应当加强行政执法监督，防止和纠正违法或者不当的行政执法行为，督促有关部门依法履行职责，切实保障市场主体的合法权益。
县级以上职责
-/
def check_6c39065599ce_47 : Rule := ⟨.countyUp, "县级以上人民政府", "加强行政执法监督，防止和纠正违法或者不当的行政执法行为，督促有关部门依法履行职责，切实保障市场主体的合法权益", false⟩
theorem rule_6c39065599ce_47 (xs : List Entry) :
    review check_6c39065599ce_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c39065599ce_47 x :=
  witness _ _
example : tests check_6c39065599ce_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第五十二条（节选）　县级以上人民政府司法行政等部门应当整合律师、公证、司法鉴定、调解、仲裁等公共法律服务资源，加快推进公共法律服务体系建设，为市场主体提供优质精准的法律服务。
县级以上职责
-/
def check_6c39065599ce_52 : Rule := ⟨.countyUp, "县级以上人民政府司法行政等部门", "整合律师、公证、司法鉴定、调解、仲裁等公共法律服务资源，加快推进公共法律服务体系建设，为市场主体提供优质精准的法律服务", false⟩
theorem rule_6c39065599ce_52 (xs : List Entry) :
    review check_6c39065599ce_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c39065599ce_52 x :=
  witness _ _
example : tests check_6c39065599ce_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第二十条（节选）　任何组织和个人不得以任何理由侵占、破坏和出让、转让学校体育场地设施。
普遍禁止
-/
def check_3c17d88d1e05_20 : Rule := ⟨.publicActors, "任何组织和个人", "以任何理由侵占、破坏和出让、转让学校体育场地设施", true⟩
theorem rule_3c17d88d1e05_20 (xs : List Entry) :
    review check_3c17d88d1e05_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3c17d88d1e05_20 x :=
  witness _ _
example : tests check_3c17d88d1e05_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第十二条（节选）　县级以上人民政府及其质量技术监督、科学技术等部门应当鼓励、支持企业对新技术、新工艺、新材料、新产品制定企业标准，参与地方标准、行业标准、国家标准以及国际标准的制定，推动先进适用技术推广应用。
县级以上职责
-/
def check_e048484a5eee_12 : Rule := ⟨.countyUp, "县级以上人民政府及其质量技术监督、科学技术等部门", "鼓励、支持企业对新技术、新工艺、新材料、新产品制定企业标准，参与地方标准、行业标准、国家标准以及国际标准的制定，推动先进适用技术推广应用", false⟩
theorem rule_e048484a5eee_12 (xs : List Entry) :
    review check_e048484a5eee_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e048484a5eee_12 x :=
  witness _ _
example : tests check_e048484a5eee_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第十六条（节选）　县级以上人民政府及其科学技术、发展改革、经济和信息化、质量技术监督等部门应当鼓励、支持企业与科学技术研究开发机构、高等学校通过联合建立研究开发平台、技术转移机构或者技术创新联盟等方式，共享人才、技术、信息和研究开发设施，共同开展研究开发、成果应用与推广、标准研究与制定等活动。
县级以上职责
-/
def check_e048484a5eee_16 : Rule := ⟨.countyUp, "县级以上人民政府及其科学技术、发展改革、经济和信息化、质量技术监督等部门", "鼓励、支持企业与科学技术研究开发机构、高等学校通过联合建立研究开发平台、技术转移机构或者技术创新联盟等方式，共享人才、技术、信息和研究开发设施，共同开展研究开发、成果应用与推广、标准研究与制定等活动", false⟩
theorem rule_e048484a5eee_16 (xs : List Entry) :
    review check_e048484a5eee_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e048484a5eee_16 x :=
  witness _ _
example : tests check_e048484a5eee_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc5d94812728
原文节选
第十四条（节选）　县级以上人民政府及其工业和信息化、发展改革、生态环境等部门应当以绿色低碳转型为目标，推动重点行业节能降碳，支持工业园区循环化改造，培育绿色工厂、绿色工业园区、绿色供应链管理企业等，推进绿色制造体系建设。
县级以上职责
-/
def check_a2d56ebfc1c5_14 : Rule := ⟨.countyUp, "县级以上人民政府及其工业和信息化、发展改革、生态环境等部门", "以绿色低碳转型为目标，推动重点行业节能降碳，支持工业园区循环化改造，培育绿色工厂、绿色工业园区、绿色供应链管理企业等，推进绿色制造体系建设", false⟩
theorem rule_a2d56ebfc1c5_14 (xs : List Entry) :
    review check_a2d56ebfc1c5_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a2d56ebfc1c5_14 x :=
  witness _ _
example : tests check_a2d56ebfc1c5_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc5d94812728
原文节选
第十七条（节选）　县级以上人民政府应当分级分类保障制造业项目用地需求，优先使用存量，合理安排增量，鼓励采用长期租赁、租赁和出让结合、先租赁后出让、弹性年期出让等方式为制造业企业供应土地。
县级以上职责
-/
def check_a2d56ebfc1c5_17 : Rule := ⟨.countyUp, "县级以上人民政府", "分级分类保障制造业项目用地需求，优先使用存量，合理安排增量，鼓励采用长期租赁、租赁和出让结合、先租赁后出让、弹性年期出让等方式为制造业企业供应土地", false⟩
theorem rule_a2d56ebfc1c5_17 (xs : List Entry) :
    review check_a2d56ebfc1c5_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a2d56ebfc1c5_17 x :=
  witness _ _
example : tests check_a2d56ebfc1c5_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第四条（节选）　各级人民政府应当依法保障公民参加全民健身活动的权利。
各级职责
-/
def check_e295a5e49ce0_4 : Rule := ⟨.localLevels, "各级人民政府", "依法保障公民参加全民健身活动的权利", false⟩
theorem rule_e295a5e49ce0_4 (xs : List Entry) :
    review check_e295a5e49ce0_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e295a5e49ce0_4 x :=
  witness _ _
example : tests check_e295a5e49ce0_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第九条（节选）　县级以上人民政府应当建立全民健身工作协调机制，统筹推动全民健身事业发展。
县级以上职责
-/
def check_e295a5e49ce0_9 : Rule := ⟨.countyUp, "县级以上人民政府", "建立全民健身工作协调机制，统筹推动全民健身事业发展", false⟩
theorem rule_e295a5e49ce0_9 (xs : List Entry) :
    review check_e295a5e49ce0_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e295a5e49ce0_9 x :=
  witness _ _
example : tests check_e295a5e49ce0_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第十二条（节选）　村民委员会、居民委员会应当协助乡镇人民政府、街道办事处做好全民健身相关工作。
村居委员会职责
-/
def check_e295a5e49ce0_12 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助乡镇人民政府、街道办事处做好全民健身相关工作", false⟩
theorem rule_e295a5e49ce0_12 (xs : List Entry) :
    review check_e295a5e49ce0_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e295a5e49ce0_12 x :=
  witness _ _
example : tests check_e295a5e49ce0_12 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第二十一条（节选）　村民委员会、居民委员会应当根据村民、居民的健身需求，组织开展全民健身活动，引导其科学、文明健身。
村居委员会职责
-/
def check_e295a5e49ce0_21 : Rule := ⟨.committees, "村民委员会、居民委员会", "根据村民、居民的健身需求，组织开展全民健身活动，引导其科学、文明健身", false⟩
theorem rule_e295a5e49ce0_21 (xs : List Entry) :
    review check_e295a5e49ce0_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e295a5e49ce0_21 x :=
  witness _ _
example : tests check_e295a5e49ce0_21 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当建立集中提供公共法律服务的场所，统一命名为公共法律服务工作站。
乡镇和街道职责
-/
def check_ff516fa19743_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立集中提供公共法律服务的场所，统一命名为公共法律服务工作站", false⟩
theorem rule_ff516fa19743_11 (xs : List Entry) :
    review check_ff516fa19743_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff516fa19743_11 x :=
  witness _ _
example : tests check_ff516fa19743_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第二十六条（节选）　县级以上人民政府发展改革、财政、人力资源社会保障、农业农村等部门应当在发展规划、立项审批、经费保障、队伍建设等方面为公共法律服务体系建设提供支持保障。
县级以上职责
-/
def check_ff516fa19743_26 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、财政、人力资源社会保障、农业农村等部门", "在发展规划、立项审批、经费保障、队伍建设等方面为公共法律服务体系建设提供支持保障", false⟩
theorem rule_ff516fa19743_26 (xs : List Entry) :
    review check_ff516fa19743_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff516fa19743_26 x :=
  witness _ _
example : tests check_ff516fa19743_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第二十八条（节选）　县级以上人民政府发展改革、公安、民政、市场监督管理等有关部门和大数据主管部门应当在信息资源共享、服务运行等方面为公共法律服务提供支持。
县级以上职责
-/
def check_ff516fa19743_28 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、公安、民政、市场监督管理等有关部门和大数据主管部门", "在信息资源共享、服务运行等方面为公共法律服务提供支持", false⟩
theorem rule_ff516fa19743_28 (xs : List Entry) :
    review check_ff516fa19743_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff516fa19743_28 x :=
  witness _ _
example : tests check_ff516fa19743_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第四十一条（节选）　任何单位和个人不得利用公共法律服务设施、服务产品、服务活动以及其他相关法律服务，从事危害国家安全、损害社会公共利益、损害他人合法权益和其他违反法律法规的活动。
普遍禁止
-/
def check_ff516fa19743_41 : Rule := ⟨.publicActors, "任何单位和个人", "利用公共法律服务设施、服务产品、服务活动以及其他相关法律服务，从事危害国家安全、损害社会公共利益、损害他人合法权益和其他违反法律法规的活动", true⟩
theorem rule_ff516fa19743_41 (xs : List Entry) :
    review check_ff516fa19743_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff516fa19743_41 x :=
  witness _ _
example : tests check_ff516fa19743_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第五条（节选）　任何单位和个人不得破坏、损坏、非法占用或者非法利用公路、公路用地和公路附属设施。
普遍禁止
-/
def check_2dc39b38b2df_5 : Rule := ⟨.publicActors, "任何单位和个人", "破坏、损坏、非法占用或者非法利用公路、公路用地和公路附属设施", true⟩
theorem rule_2dc39b38b2df_5 (xs : List Entry) :
    review check_2dc39b38b2df_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2dc39b38b2df_5 x :=
  witness _ _
example : tests check_2dc39b38b2df_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第六条（节选）　居民委员会、村民委员会应当发挥基层群众性自治组织功能，做好老年人的服务保障工作。
村居委员会职责
-/
def check_04240c5e77a3_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "发挥基层群众性自治组织功能，做好老年人的服务保障工作", false⟩
theorem rule_04240c5e77a3_6 (xs : List Entry) :
    review check_04240c5e77a3_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04240c5e77a3_6 x :=
  witness _ _
example : tests check_04240c5e77a3_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第十条（节选）　各级人民政府应当根据国土空间规划，保障养老服务设施建设用地。
各级职责
-/
def check_04240c5e77a3_10 : Rule := ⟨.localLevels, "各级人民政府", "根据国土空间规划，保障养老服务设施建设用地", false⟩
theorem rule_04240c5e77a3_10 (xs : List Entry) :
    review check_04240c5e77a3_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04240c5e77a3_10 x :=
  witness _ _
example : tests check_04240c5e77a3_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第二十五条（节选）　县级以上人民政府卫生健康、民政、医疗保障部门应当推动医疗卫生服务向社区、家庭延伸，鼓励医疗机构上门为老年人提供康复、护理等服务。
县级以上职责
-/
def check_04240c5e77a3_25 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政、医疗保障部门", "推动医疗卫生服务向社区、家庭延伸，鼓励医疗机构上门为老年人提供康复、护理等服务", false⟩
theorem rule_04240c5e77a3_25 (xs : List Entry) :
    review check_04240c5e77a3_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04240c5e77a3_25 x :=
  witness _ _
example : tests check_04240c5e77a3_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第二十六条（节选）　县级以上人民政府卫生健康、医疗保障等部门应当按照各自职责，完善基层用药管理制度和基本医疗保险用药报销政策，保证基层医疗卫生机构药品配备，为老年人治疗常见病、慢性病用药提供方便。
县级以上职责
-/
def check_04240c5e77a3_26 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、医疗保障等部门", "按照各自职责，完善基层用药管理制度和基本医疗保险用药报销政策，保证基层医疗卫生机构药品配备，为老年人治疗常见病、慢性病用药提供方便", false⟩
theorem rule_04240c5e77a3_26 (xs : List Entry) :
    review check_04240c5e77a3_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04240c5e77a3_26 x :=
  witness _ _
example : tests check_04240c5e77a3_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第四十一条（节选）　县级以上人民政府民政部门应当建立城市与农村养老服务对口支援和合作机制，通过人员培训、技术指导、设备支援等帮扶方式，提高农村养老服务水平。
县级以上职责
-/
def check_04240c5e77a3_41 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "建立城市与农村养老服务对口支援和合作机制，通过人员培训、技术指导、设备支援等帮扶方式，提高农村养老服务水平", false⟩
theorem rule_04240c5e77a3_41 (xs : List Entry) :
    review check_04240c5e77a3_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04240c5e77a3_41 x :=
  witness _ _
example : tests check_04240c5e77a3_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第四十二条（节选）　县级以上人民政府卫生健康、民政、医疗保障等部门应当建立健全医养结合工作机制，根据老年人口数量和分布等情况，统筹医疗卫生和养老服务设施、资源，发挥互补优势，促进医疗卫生与养老服务融合发展。
县级以上职责
-/
def check_04240c5e77a3_42 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、民政、医疗保障等部门", "建立健全医养结合工作机制，根据老年人口数量和分布等情况，统筹医疗卫生和养老服务设施、资源，发挥互补优势，促进医疗卫生与养老服务融合发展", false⟩
theorem rule_04240c5e77a3_42 (xs : List Entry) :
    review check_04240c5e77a3_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04240c5e77a3_42 x :=
  witness _ _
example : tests check_04240c5e77a3_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第四十四条（节选）　县级以上人民政府卫生健康、医疗保障部门应当支持养老机构设立老年医院、康复医疗中心、护理中心等医疗机构或者在其内部设置门诊部、医务室、护理站等医疗卫生服务场所，将符合条件的医疗机构和服务场所纳入医保定点范围。
县级以上职责
-/
def check_04240c5e77a3_44 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、医疗保障部门", "支持养老机构设立老年医院、康复医疗中心、护理中心等医疗机构或者在其内部设置门诊部、医务室、护理站等医疗卫生服务场所，将符合条件的医疗机构和服务场所纳入医保定点范围", false⟩
theorem rule_04240c5e77a3_44 (xs : List Entry) :
    review check_04240c5e77a3_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04240c5e77a3_44 x :=
  witness _ _
example : tests check_04240c5e77a3_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e069ba60dd
原文节选
第五十一条（节选）　县级以上人民政府民政部门应当培育和扶持各类为老年人服务的志愿服务组织，建立健全服务时间记录、储蓄、回馈等激励机制。
县级以上职责
-/
def check_04240c5e77a3_51 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "培育和扶持各类为老年人服务的志愿服务组织，建立健全服务时间记录、储蓄、回馈等激励机制", false⟩
theorem rule_04240c5e77a3_51 (xs : List Entry) :
    review check_04240c5e77a3_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04240c5e77a3_51 x :=
  witness _ _
example : tests check_04240c5e77a3_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第四条（节选）　县级以上人民政府应当将农产品质量安全工作纳入国民经济和社会发展规划，建立健全农产品质量安全工作机制，加强农产品质量安全监督管理能力建设，并将所需经费纳入本级财政预算。
县级以上职责
-/
def check_f1aa2e44d4e4_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将农产品质量安全工作纳入国民经济和社会发展规划，建立健全农产品质量安全工作机制，加强农产品质量安全监督管理能力建设，并将所需经费纳入本级财政预算", false⟩
theorem rule_f1aa2e44d4e4_4 (xs : List Entry) :
    review check_f1aa2e44d4e4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1aa2e44d4e4_4 x :=
  witness _ _
example : tests check_f1aa2e44d4e4_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第十一条（节选）　县级以上人民政府农业农村、林业、畜牧兽医部门应当会同生态环境、自然资源等部门制定实施农产品产地监测计划，明确监测项目、监测频次、采样检测标准和流程，查明主要污染物以及污染区域、面积、分布，并评价分析对农产品质量安全的影响。
县级以上职责
-/
def check_f1aa2e44d4e4_11 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业、畜牧兽医部门", "会同生态环境、自然资源等部门制定实施农产品产地监测计划，明确监测项目、监测频次、采样检测标准和流程，查明主要污染物以及污染区域、面积、分布，并评价分析对农产品质量安全的影响", false⟩
theorem rule_f1aa2e44d4e4_11 (xs : List Entry) :
    review check_f1aa2e44d4e4_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1aa2e44d4e4_11 x :=
  witness _ _
example : tests check_f1aa2e44d4e4_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第十二条（节选）　县级以上人民政府农业农村、林业、畜牧兽医部门应当会同生态环境、自然资源等部门，根据土地、水域利用状况以及农产品种类和种植面积、养殖规模等情况，科学布设农产品产地监测点位。
县级以上职责
-/
def check_f1aa2e44d4e4_12 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业、畜牧兽医部门", "会同生态环境、自然资源等部门，根据土地、水域利用状况以及农产品种类和种植面积、养殖规模等情况，科学布设农产品产地监测点位", false⟩
theorem rule_f1aa2e44d4e4_12 (xs : List Entry) :
    review check_f1aa2e44d4e4_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1aa2e44d4e4_12 x :=
  witness _ _
example : tests check_f1aa2e44d4e4_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第十九条（节选）　县级以上人民政府农业农村、林业、畜牧兽医、工业和信息化、生态环境、市场监督管理等部门应当依法加强对农业投入品生产、经营、使用的管理和指导，建立健全农业投入品的安全使用制度，推广农业投入品科学使用技术，普及安全、环保农业投入品的使用。
县级以上职责
-/
def check_f1aa2e44d4e4_19 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业、畜牧兽医、工业和信息化、生态环境、市场监督管理等部门", "依法加强对农业投入品生产、经营、使用的管理和指导，建立健全农业投入品的安全使用制度，推广农业投入品科学使用技术，普及安全、环保农业投入品的使用", false⟩
theorem rule_f1aa2e44d4e4_19 (xs : List Entry) :
    review check_f1aa2e44d4e4_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1aa2e44d4e4_19 x :=
  witness _ _
example : tests check_f1aa2e44d4e4_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第三十九条（节选）　县级以上人民政府应当结合优势特色产业集群、现代农业产业园建设，推动品种培优、品质提升、品牌打造和标准化生产，提高产品附加值，推动品牌农产品实现优质优价。
县级以上职责
-/
def check_f1aa2e44d4e4_39 : Rule := ⟨.countyUp, "县级以上人民政府", "结合优势特色产业集群、现代农业产业园建设，推动品种培优、品质提升、品牌打造和标准化生产，提高产品附加值，推动品牌农产品实现优质优价", false⟩
theorem rule_f1aa2e44d4e4_39 (xs : List Entry) :
    review check_f1aa2e44d4e4_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1aa2e44d4e4_39 x :=
  witness _ _
example : tests check_f1aa2e44d4e4_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第四十二条（节选）　乡镇人民政府、街道办事处应当为农户提供农产品快速检测、承诺达标合格证便捷开具等服务，引导农户积极开具承诺达标合格证。
乡镇和街道职责
-/
def check_f1aa2e44d4e4_42 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "为农户提供农产品快速检测、承诺达标合格证便捷开具等服务，引导农户积极开具承诺达标合格证", false⟩
theorem rule_f1aa2e44d4e4_42 (xs : List Entry) :
    review check_f1aa2e44d4e4_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1aa2e44d4e4_42 x :=
  witness _ _
example : tests check_f1aa2e44d4e4_42 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第五十一条（节选）　县级以上人民政府农业农村、市场监督管理等部门应当建立健全食用农产品市场销售质量安全监督管理协作机制，开展食用农产品承诺达标合格证信息协查、不合格食用农产品信息通报和反馈等工作，推动产地准出和市场准入衔接。
县级以上职责
-/
def check_f1aa2e44d4e4_51 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、市场监督管理等部门", "建立健全食用农产品市场销售质量安全监督管理协作机制，开展食用农产品承诺达标合格证信息协查、不合格食用农产品信息通报和反馈等工作，推动产地准出和市场准入衔接", false⟩
theorem rule_f1aa2e44d4e4_51 (xs : List Entry) :
    review check_f1aa2e44d4e4_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1aa2e44d4e4_51 x :=
  witness _ _
example : tests check_f1aa2e44d4e4_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第五十六条（节选）　县级以上人民政府农业农村、林业、畜牧兽医部门应当根据农产品质量安全风险监测结果和农产品质量安全状况等，制定农产品质量安全监督抽查计划，明确抽查品种、抽查项目和抽查频次等，并按照有关规定发布监督抽查结果。
县级以上职责
-/
def check_f1aa2e44d4e4_56 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业、畜牧兽医部门", "根据农产品质量安全风险监测结果和农产品质量安全状况等，制定农产品质量安全监督抽查计划，明确抽查品种、抽查项目和抽查频次等，并按照有关规定发布监督抽查结果", false⟩
theorem rule_f1aa2e44d4e4_56 (xs : List Entry) :
    review check_f1aa2e44d4e4_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1aa2e44d4e4_56 x :=
  witness _ _
example : tests check_f1aa2e44d4e4_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第五十七条（节选）　县级以上人民政府畜牧兽医部门应当及时将相关畜禽以及畜禽产品的批次、流向等信息通报市场监督管理、公安等部门。
县级以上职责
-/
def check_f1aa2e44d4e4_57 : Rule := ⟨.countyUp, "县级以上人民政府畜牧兽医部门", "及时将相关畜禽以及畜禽产品的批次、流向等信息通报市场监督管理、公安等部门", false⟩
theorem rule_f1aa2e44d4e4_57 (xs : List Entry) :
    review check_f1aa2e44d4e4_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1aa2e44d4e4_57 x :=
  witness _ _
example : tests check_f1aa2e44d4e4_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f8533291237
原文节选
第二十九条（节选）　县级以上人民政府发展改革部门应当会同水行政、财政等部门，建立完善农村供水水价形成机制，按照补偿成本、合理收益、公平负担的原则，实行农村居民生活用水和非居民生活用水分类计价。
县级以上职责
-/
def check_dc4831d2befc_29 : Rule := ⟨.countyUp, "县级以上人民政府发展改革部门", "会同水行政、财政等部门，建立完善农村供水水价形成机制，按照补偿成本、合理收益、公平负担的原则，实行农村居民生活用水和非居民生活用水分类计价", false⟩
theorem rule_dc4831d2befc_29 (xs : List Entry) :
    review check_dc4831d2befc_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dc4831d2befc_29 x :=
  witness _ _
example : tests check_dc4831d2befc_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed184803c88
原文节选
第四十条（节选）　县级以上人民政府交通运输主管部门应当会同财政部门对农村公路发展资金实施全过程预算绩效管理，强化绩效评价结果运用，确保资金使用效益。
县级以上职责
-/
def check_c8ff79c0c7bf_40 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "会同财政部门对农村公路发展资金实施全过程预算绩效管理，强化绩效评价结果运用，确保资金使用效益", false⟩
theorem rule_c8ff79c0c7bf_40 (xs : List Entry) :
    review check_c8ff79c0c7bf_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8ff79c0c7bf_40 x :=
  witness _ _
example : tests check_c8ff79c0c7bf_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第十二条（节选）　各级人民政府应当将农村可再生能源技术推广工作纳入农业技术推广体系，充分发挥农村可再生能源技术推广机构的作用，开展农村可再生能源科学研究、技术指导、技术培训、信息咨询、安全管理等公益性服务，并鼓励和支持农村集体经济组织、企业和个人建立专业服务组织，开展农村可再生能源社会化服务活动。
各级职责
-/
def check_32692cda7987_12 : Rule := ⟨.localLevels, "各级人民政府", "将农村可再生能源技术推广工作纳入农业技术推广体系，充分发挥农村可再生能源技术推广机构的作用，开展农村可再生能源科学研究、技术指导、技术培训、信息咨询、安全管理等公益性服务，并鼓励和支持农村集体经济组织、企业和个人建立专业服务组织，开展农村可再生能源社会化服务活动", false⟩
theorem rule_32692cda7987_12 (xs : List Entry) :
    review check_32692cda7987_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32692cda7987_12 x :=
  witness _ _
example : tests check_32692cda7987_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当建立和完善人力资源社会保障基层公共服务平台，做好本辖区劳动合同制度实施的有关工作。
乡镇和街道职责
-/
def check_7912c8cb29ce_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立和完善人力资源社会保障基层公共服务平台，做好本辖区劳动合同制度实施的有关工作", false⟩
theorem rule_7912c8cb29ce_5 (xs : List Entry) :
    review check_7912c8cb29ce_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7912c8cb29ce_5 x :=
  witness _ _
example : tests check_7912c8cb29ce_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第二十一条（节选）　各级人民政府和有关部门应当对引进的华侨科技创新人才，在创业扶持、配偶就业、子女入学、住房、医疗、社会保险等方面提供便利。
各级职责
-/
def check_bd37acf5fbc1_21 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "对引进的华侨科技创新人才，在创业扶持、配偶就业、子女入学、住房、医疗、社会保险等方面提供便利", false⟩
theorem rule_bd37acf5fbc1_21 (xs : List Entry) :
    review check_bd37acf5fbc1_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd37acf5fbc1_21 x :=
  witness _ _
example : tests check_bd37acf5fbc1_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第二十二条（节选）　各级人民政府和有关部门应当完善扶持政策和激励措施，完善涉侨经济贸易合作平台，提供法律法规、政策措施、投资项目信息等方面的咨询和服务。
各级职责
-/
def check_bd37acf5fbc1_22 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "完善扶持政策和激励措施，完善涉侨经济贸易合作平台，提供法律法规、政策措施、投资项目信息等方面的咨询和服务", false⟩
theorem rule_bd37acf5fbc1_22 (xs : List Entry) :
    review check_bd37acf5fbc1_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd37acf5fbc1_22 x :=
  witness _ _
example : tests check_bd37acf5fbc1_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助做好历史文化名城、名镇、名村的保护和监督管理工作。
乡镇和街道职责
-/
def check_0e7762a63ea7_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助做好历史文化名城、名镇、名村的保护和监督管理工作", false⟩
theorem rule_0e7762a63ea7_5 (xs : List Entry) :
    review check_0e7762a63ea7_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0e7762a63ea7_5 x :=
  witness _ _
example : tests check_0e7762a63ea7_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第三十九条（节选）　任何组织或者个人都不得以任何方式干预选民自由行使选举权。
普遍禁止
-/
def check_1e09e07284c3_39 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民自由行使选举权", true⟩
theorem rule_1e09e07284c3_39 (xs : List Entry) :
    review check_1e09e07284c3_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e09e07284c3_39 x :=
  witness _ _
example : tests check_1e09e07284c3_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第八条（节选）　居民委员会、村民委员会应当通过自我管理、自我教育、自我服务，做好反家庭暴力工作。
村居委员会职责
-/
def check_056e36bc6b07_8 : Rule := ⟨.committees, "居民委员会、村民委员会", "通过自我管理、自我教育、自我服务，做好反家庭暴力工作", false⟩
theorem rule_056e36bc6b07_8 (xs : List Entry) :
    review check_056e36bc6b07_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_056e36bc6b07_8 x :=
  witness _ _
example : tests check_056e36bc6b07_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第十六条（节选）　乡镇人民政府、街道办事处应当指导、支持和帮助居民委员会、村民委员会开展反家庭暴力宣传教育。
乡镇和街道职责
-/
def check_056e36bc6b07_16 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导、支持和帮助居民委员会、村民委员会开展反家庭暴力宣传教育", false⟩
theorem rule_056e36bc6b07_16 (xs : List Entry) :
    review check_056e36bc6b07_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_056e36bc6b07_16 x :=
  witness _ _
example : tests check_056e36bc6b07_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff80818182b5a6d30182c348da06118b
原文节选
第三条（节选）　任何单位和个人都应当遵守反食品浪费法律、法规，自觉抵制食品浪费行为。
普遍义务
-/
def check_8eb69f845e54_3 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守反食品浪费法律、法规，自觉抵制食品浪费行为", false⟩
theorem rule_8eb69f845e54_3 (xs : List Entry) :
    review check_8eb69f845e54_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8eb69f845e54_3 x :=
  witness _ _
example : tests check_8eb69f845e54_3 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff80818182b5a6d30182c348da06118b
原文节选
第八条（节选）　村民委员会、居民委员会应当将反食品浪费纳入村规民约、居民公约，倡导婚丧嫁娶等集体用餐活动从简用餐。
村居委员会职责
-/
def check_8eb69f845e54_8 : Rule := ⟨.committees, "村民委员会、居民委员会", "将反食品浪费纳入村规民约、居民公约，倡导婚丧嫁娶等集体用餐活动从简用餐", false⟩
theorem rule_8eb69f845e54_8 (xs : List Entry) :
    review check_8eb69f845e54_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8eb69f845e54_8 x :=
  witness _ _
example : tests check_8eb69f845e54_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第三十条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾。
普遍禁止
-/
def check_0655d78b77ae_30 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾", true⟩
theorem rule_0655d78b77ae_30 (xs : List Entry) :
    review check_0655d78b77ae_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0655d78b77ae_30 x :=
  witness _ _
example : tests check_0655d78b77ae_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第三十二条（节选）　任何单位和个人不得采取暴力、威胁或者违反规定中断供水、供热、供气、供电和道路通行等非法方式迫使被征收人搬迁。
普遍禁止
-/
def check_344b89e5164a_32 : Rule := ⟨.publicActors, "任何单位和个人", "采取暴力、威胁或者违反规定中断供水、供热、供气、供电和道路通行等非法方式迫使被征收人搬迁", true⟩
theorem rule_344b89e5164a_32 (xs : List Entry) :
    review check_344b89e5164a_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_344b89e5164a_32 x :=
  witness _ _
example : tests check_344b89e5164a_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第十二条（节选）　县级以上人民政府国土资源主管部门应当会同财政等部门，根据土地整治规划和年度土地利用计划，编制本行政区域土地整治年度计划，确定土地整治项目，明确资金来源和投资规模。
县级以上职责
-/
def check_e93f5c3223c4_12 : Rule := ⟨.countyUp, "县级以上人民政府国土资源主管部门", "会同财政等部门，根据土地整治规划和年度土地利用计划，编制本行政区域土地整治年度计划，确定土地整治项目，明确资金来源和投资规模", false⟩
theorem rule_e93f5c3223c4_12 (xs : List Entry) :
    review check_e93f5c3223c4_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e93f5c3223c4_12 x :=
  witness _ _
example : tests check_e93f5c3223c4_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第三十六条（节选）　县级以上人民政府财政、审计部门应当加强对土地整治项目资金使用情况的监督。
县级以上职责
-/
def check_e93f5c3223c4_36 : Rule := ⟨.countyUp, "县级以上人民政府财政、审计部门", "加强对土地整治项目资金使用情况的监督", false⟩
theorem rule_e93f5c3223c4_36 (xs : List Entry) :
    review check_e93f5c3223c4_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e93f5c3223c4_36 x :=
  witness _ _
example : tests check_e93f5c3223c4_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第二十四条（节选）　县级以上人民政府应急管理部门应当监督尾矿库运营、管理单位履行防治土壤污染的法定义务，防止其发生可能污染土壤的事故。
县级以上职责
-/
def check_3bab600ae07f_24 : Rule := ⟨.countyUp, "县级以上人民政府应急管理部门", "监督尾矿库运营、管理单位履行防治土壤污染的法定义务，防止其发生可能污染土壤的事故", false⟩
theorem rule_3bab600ae07f_24 (xs : List Entry) :
    review check_3bab600ae07f_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3bab600ae07f_24 x :=
  witness _ _
example : tests check_3bab600ae07f_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第二十六条（节选）　县级以上人民政府农业农村、林业等部门应当积极推广测土配方施肥和低毒低残留农药、兽药的使用，严格控制化肥、农药、兽药使用量。
县级以上职责
-/
def check_3bab600ae07f_26 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业等部门", "积极推广测土配方施肥和低毒低残留农药、兽药的使用，严格控制化肥、农药、兽药使用量", false⟩
theorem rule_3bab600ae07f_26 (xs : List Entry) :
    review check_3bab600ae07f_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3bab600ae07f_26 x :=
  witness _ _
example : tests check_3bab600ae07f_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第十六条（节选）　任何单位和个人不得擅自发布重污染天气预报预警信息。
普遍禁止
-/
def check_3a96df763123_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自发布重污染天气预报预警信息", true⟩
theorem rule_3a96df763123_16 (xs : List Entry) :
    review check_3a96df763123_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a96df763123_16 x :=
  witness _ _
example : tests check_3a96df763123_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第三十八条（节选）　县级以上人民政府及其农业农村、林业等部门应当制定农药、化肥减量计划和措施，积极推广缓控释肥等技术，指导农业生产经营者科学合理施用农药、化肥等农业投入品，减少农业生产活动产生的大气污染物，防止农业面源污染。
县级以上职责
-/
def check_3a96df763123_38 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、林业等部门", "制定农药、化肥减量计划和措施，积极推广缓控释肥等技术，指导农业生产经营者科学合理施用农药、化肥等农业投入品，减少农业生产活动产生的大气污染物，防止农业面源污染", false⟩
theorem rule_3a96df763123_38 (xs : List Entry) :
    review check_3a96df763123_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a96df763123_38 x :=
  witness _ _
example : tests check_3a96df763123_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第四条（节选）　县级以上人民政府应当重视和加强妇女权益保障工作，制定并组织实施本行政区域的妇女发展规划，将其纳入国民经济和社会发展规划，并将妇女权益保障所需经费列入本级财政预算。
县级以上职责
-/
def check_4a21d4f72ac0_4 : Rule := ⟨.countyUp, "县级以上人民政府", "重视和加强妇女权益保障工作，制定并组织实施本行政区域的妇女发展规划，将其纳入国民经济和社会发展规划，并将妇女权益保障所需经费列入本级财政预算", false⟩
theorem rule_4a21d4f72ac0_4 (xs : List Entry) :
    review check_4a21d4f72ac0_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a21d4f72ac0_4 x :=
  witness _ _
example : tests check_4a21d4f72ac0_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第十四条（节选）　居民委员会、村民委员会应当为妇女参与居民自治、村民自治提供便利，创造条件。
村居委员会职责
-/
def check_4a21d4f72ac0_14 : Rule := ⟨.committees, "居民委员会、村民委员会", "为妇女参与居民自治、村民自治提供便利，创造条件", false⟩
theorem rule_4a21d4f72ac0_14 (xs : List Entry) :
    review check_4a21d4f72ac0_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a21d4f72ac0_14 x :=
  witness _ _
example : tests check_4a21d4f72ac0_14 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第二十五条（节选）　县级以上人民政府卫生健康、医疗保障等部门应当提供生育全程基本医疗保健服务，将孕产妇健康管理纳入基本公共卫生服务范围。
县级以上职责
-/
def check_4a21d4f72ac0_25 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、医疗保障等部门", "提供生育全程基本医疗保健服务，将孕产妇健康管理纳入基本公共卫生服务范围", false⟩
theorem rule_4a21d4f72ac0_25 (xs : List Entry) :
    review check_4a21d4f72ac0_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a21d4f72ac0_25 x :=
  witness _ _
example : tests check_4a21d4f72ac0_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第三十条（节选）　居民委员会、村民委员会应当协助做好相关工作。
村居委员会职责
-/
def check_4a21d4f72ac0_30 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助做好相关工作", false⟩
theorem rule_4a21d4f72ac0_30 (xs : List Entry) :
    review check_4a21d4f72ac0_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a21d4f72ac0_30 x :=
  witness _ _
example : tests check_4a21d4f72ac0_30 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第三十四条（节选）　各级人民政府和有关部门应当完善就业保障政策措施，依法保障妇女就业创业、职业发展、职业健康与安全等方面的合法权益，构建公平的就业创业环境。
各级职责
-/
def check_4a21d4f72ac0_34 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "完善就业保障政策措施，依法保障妇女就业创业、职业发展、职业健康与安全等方面的合法权益，构建公平的就业创业环境", false⟩
theorem rule_4a21d4f72ac0_34 (xs : List Entry) :
    review check_4a21d4f72ac0_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a21d4f72ac0_34 x :=
  witness _ _
example : tests check_4a21d4f72ac0_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第三十六条（节选）　县级以上人民政府人力资源社会保障部门应当将招聘、录取、晋职、晋级、评聘专业技术职称和职务、培训、辞退等过程中的性别歧视行为纳入劳动保障监察范围。
县级以上职责
-/
def check_4a21d4f72ac0_36 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障部门", "将招聘、录取、晋职、晋级、评聘专业技术职称和职务、培训、辞退等过程中的性别歧视行为纳入劳动保障监察范围", false⟩
theorem rule_4a21d4f72ac0_36 (xs : List Entry) :
    review check_4a21d4f72ac0_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a21d4f72ac0_36 x :=
  witness _ _
example : tests check_4a21d4f72ac0_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第五十六条（节选）　任何组织和个人不得因老年妇女丧偶、离婚、再婚，非法限制或者剥夺其财产权。
普遍禁止
-/
def check_4a21d4f72ac0_56 : Rule := ⟨.publicActors, "任何组织和个人", "因老年妇女丧偶、离婚、再婚，非法限制或者剥夺其财产权", true⟩
theorem rule_4a21d4f72ac0_56 (xs : List Entry) :
    review check_4a21d4f72ac0_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a21d4f72ac0_56 x :=
  witness _ _
example : tests check_4a21d4f72ac0_56 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第十六条（节选）　任何单位和个人不得擅自改变城镇居住区配套幼儿园的性质和用途。
普遍禁止
-/
def check_1aa457435d95_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变城镇居住区配套幼儿园的性质和用途", true⟩
theorem rule_1aa457435d95_16 (xs : List Entry) :
    review check_1aa457435d95_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1aa457435d95_16 x :=
  witness _ _
example : tests check_1aa457435d95_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第十九条（节选）　县级以上人民政府应当鼓励、支持农村集体经济组织、国有企业事业单位举办公办幼儿园，引导民办幼儿园规范发展，支持民办幼儿园提供优质的保育教育服务，满足家长对学前教育的多元化需求。
县级以上职责
-/
def check_1aa457435d95_19 : Rule := ⟨.countyUp, "县级以上人民政府", "鼓励、支持农村集体经济组织、国有企业事业单位举办公办幼儿园，引导民办幼儿园规范发展，支持民办幼儿园提供优质的保育教育服务，满足家长对学前教育的多元化需求", false⟩
theorem rule_1aa457435d95_19 (xs : List Entry) :
    review check_1aa457435d95_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1aa457435d95_19 x :=
  witness _ _
example : tests check_1aa457435d95_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第五十二条（节选）　县级以上人民政府应当对长期在偏远地区、条件艰苦地区工作的幼儿园教师，按照规定在专业技术职称评聘、福利待遇等方面予以倾斜。
县级以上职责
-/
def check_1aa457435d95_52 : Rule := ⟨.countyUp, "县级以上人民政府", "对长期在偏远地区、条件艰苦地区工作的幼儿园教师，按照规定在专业技术职称评聘、福利待遇等方面予以倾斜", false⟩
theorem rule_1aa457435d95_52 (xs : List Entry) :
    review check_1aa457435d95_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1aa457435d95_52 x :=
  witness _ _
example : tests check_1aa457435d95_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第五十八条（节选）　县级以上人民政府财政、教育行政部门应当根据经济和社会发展状况，制定、落实公办幼儿园生均公用经费财政拨款标准和普惠性民办幼儿园生均补助标准，并逐步提高。
县级以上职责
-/
def check_1aa457435d95_58 : Rule := ⟨.countyUp, "县级以上人民政府财政、教育行政部门", "根据经济和社会发展状况，制定、落实公办幼儿园生均公用经费财政拨款标准和普惠性民办幼儿园生均补助标准，并逐步提高", false⟩
theorem rule_1aa457435d95_58 (xs : List Entry) :
    review check_1aa457435d95_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1aa457435d95_58 x :=
  witness _ _
example : tests check_1aa457435d95_58 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第五条（节选）　县级以上人民政府应当将学校安全工作经费列入本级财政预算，保障学校安全工作的开展。
县级以上职责
-/
def check_a9a199b748f7_5 : Rule := ⟨.countyUp, "县级以上人民政府", "将学校安全工作经费列入本级财政预算，保障学校安全工作的开展", false⟩
theorem rule_a9a199b748f7_5 (xs : List Entry) :
    review check_a9a199b748f7_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a9a199b748f7_5 x :=
  witness _ _
example : tests check_a9a199b748f7_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省学校安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854d86a220d39
原文节选
第五十二条（节选）　乡镇人民政府、街道办事处应当建立学校安全事故调解工作机制，支持、帮助学校处理学校安全事故纠纷。
乡镇和街道职责
-/
def check_a9a199b748f7_52 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立学校安全事故调解工作机制，支持、帮助学校处理学校安全事故纠纷", false⟩
theorem rule_a9a199b748f7_52 (xs : List Entry) :
    review check_a9a199b748f7_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a9a199b748f7_52 x :=
  witness _ _
example : tests check_a9a199b748f7_52 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166d21fb5b11008
原文节选
第六条（节选）　村民委员会、居民委员会应当协助乡镇人民政府、街道办事处做好学生体质健康促进相关工作。
村居委员会职责
-/
def check_a63d5fe1ef8c_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助乡镇人民政府、街道办事处做好学生体质健康促进相关工作", false⟩
theorem rule_a63d5fe1ef8c_6 (xs : List Entry) :
    review check_a63d5fe1ef8c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a63d5fe1ef8c_6 x :=
  witness _ _
example : tests check_a63d5fe1ef8c_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当设立或者明确安全生产监督管理机构，配备执法检查人员，依法对本辖区内的安全生产工作进行综合监督管理，并指导村民委员会、居民委员会做好安全生产工作。
乡镇和街道职责
-/
def check_f2944509df6c_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "设立或者明确安全生产监督管理机构，配备执法检查人员，依法对本辖区内的安全生产工作进行综合监督管理，并指导村民委员会、居民委员会做好安全生产工作", false⟩
theorem rule_f2944509df6c_7 (xs : List Entry) :
    review check_f2944509df6c_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2944509df6c_7 x :=
  witness _ _
example : tests check_f2944509df6c_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第五十八条（节选）　乡镇人民政府、街道办事处应当根据省人民政府的决定，加强安全生产执法能力建设，按照规定范围、依照法定程序实施行政处罚。
乡镇和街道职责
-/
def check_f2944509df6c_58 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据省人民政府的决定，加强安全生产执法能力建设，按照规定范围、依照法定程序实施行政处罚", false⟩
theorem rule_f2944509df6c_58 (xs : List Entry) :
    review check_f2944509df6c_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2944509df6c_58 x :=
  witness _ _
example : tests check_f2944509df6c_58 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a1062c422de
原文节选
第六十七条（节选）　任何单位和个人不得阻挠、干涉对事故的依法调查处理。
普遍禁止
-/
def check_f2944509df6c_67 : Rule := ⟨.publicActors, "任何单位和个人", "阻挠、干涉对事故的依法调查处理", true⟩
theorem rule_f2944509df6c_67 (xs : List Entry) :
    review check_f2944509df6c_67 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2944509df6c_67 x :=
  witness _ _
example : tests check_f2944509df6c_67 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第三条（节选）　县级以上人民政府应当将人民防空建设纳入国民经济和社会发展计划。
县级以上职责
-/
def check_ff7f1656ee46_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将人民防空建设纳入国民经济和社会发展计划", false⟩
theorem rule_ff7f1656ee46_3 (xs : List Entry) :
    review check_ff7f1656ee46_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff7f1656ee46_3 x :=
  witness _ _
example : tests check_ff7f1656ee46_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第二十五条（节选）　任何单位或者个人不得擅自拆除人民防空工程。
普遍禁止
-/
def check_ff7f1656ee46_25 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自拆除人民防空工程", true⟩
theorem rule_ff7f1656ee46_25 (xs : List Entry) :
    review check_ff7f1656ee46_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff7f1656ee46_25 x :=
  witness _ _
example : tests check_ff7f1656ee46_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第三十三条（节选）　县级以上人民政府应当根据城市人民防空疏散计划，组织有关部门和单位加强预定疏散地区建设，做好城市疏散人口安置和物资储运、供应的准备工作。
县级以上职责
-/
def check_ff7f1656ee46_33 : Rule := ⟨.countyUp, "县级以上人民政府", "根据城市人民防空疏散计划，组织有关部门和单位加强预定疏散地区建设，做好城市疏散人口安置和物资储运、供应的准备工作", false⟩
theorem rule_ff7f1656ee46_33 (xs : List Entry) :
    review check_ff7f1656ee46_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff7f1656ee46_33 x :=
  witness _ _
example : tests check_ff7f1656ee46_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第十一条（节选）　地方各级人民政府、监察委员会、人民法院、人民检察院应当加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作。
各级职责
-/
def check_23bea56af515_11 : Rule := ⟨.localLevels, "地方各级人民政府、监察委员会、人民法院、人民检察院", "加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作", false⟩
theorem rule_23bea56af515_11 (xs : List Entry) :
    review check_23bea56af515_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_23bea56af515_11 x :=
  witness _ _
example : tests check_23bea56af515_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第三十四条（节选）　县级以上人民政府应当按照国家和省有关规定向上级人民政府缴纳新增建设用地有偿使用费。
县级以上职责
-/
def check_feb9c044a4c4_34 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家和省有关规定向上级人民政府缴纳新增建设用地有偿使用费", false⟩
theorem rule_feb9c044a4c4_34 (xs : List Entry) :
    review check_feb9c044a4c4_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_feb9c044a4c4_34 x :=
  witness _ _
example : tests check_feb9c044a4c4_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第四十条（节选）　县级以上人民政府应当对社区信息化建设进行统筹规划和实施，鼓励和支持居民委员会运用现代信息技术服务居民。
县级以上职责
-/
def check_4af06e34dada_40 : Rule := ⟨.countyUp, "县级以上人民政府", "对社区信息化建设进行统筹规划和实施，鼓励和支持居民委员会运用现代信息技术服务居民", false⟩
theorem rule_4af06e34dada_40 (xs : List Entry) :
    review check_4af06e34dada_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4af06e34dada_40 x :=
  witness _ _
example : tests check_4af06e34dada_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第四条（节选）　任何组织和个人不得阻挠和限制。
普遍禁止
-/
def check_b99f33e7e036_4 : Rule := ⟨.publicActors, "任何组织和个人", "阻挠和限制", true⟩
theorem rule_b99f33e7e036_4 (xs : List Entry) :
    review check_b99f33e7e036_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b99f33e7e036_4 x :=
  witness _ _
example : tests check_b99f33e7e036_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第九条（节选）　县级以上人民政府应当将产业工人队伍建设改革纳入本级国民经济和社会发展规划，建立健全协调机制，研究落实相关工作。
县级以上职责
-/
def check_b99f33e7e036_9 : Rule := ⟨.countyUp, "县级以上人民政府", "将产业工人队伍建设改革纳入本级国民经济和社会发展规划，建立健全协调机制，研究落实相关工作", false⟩
theorem rule_b99f33e7e036_9 (xs : List Entry) :
    review check_b99f33e7e036_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b99f33e7e036_9 x :=
  witness _ _
example : tests check_b99f33e7e036_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964802c7d920fd
原文节选
第二十一条（节选）　县级以上人民政府人力资源社会保障部门应当会同同级工会和企业方面代表，建立劳动关系三方协商机制，研究并协调解决涉及劳动关系方面的重大问题。
县级以上职责
-/
def check_b99f33e7e036_21 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障部门", "会同同级工会和企业方面代表，建立劳动关系三方协商机制，研究并协调解决涉及劳动关系方面的重大问题", false⟩
theorem rule_b99f33e7e036_21 (xs : List Entry) :
    review check_b99f33e7e036_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b99f33e7e036_21 x :=
  witness _ _
example : tests check_b99f33e7e036_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128272ec669e4
原文节选
第二十一条（节选）　各级人民政府应当对在尊师重教工作中做出突出贡献的单位和个人给予表彰和奖励。
各级职责
-/
def check_cf515eb8c550_21 : Rule := ⟨.localLevels, "各级人民政府", "对在尊师重教工作中做出突出贡献的单位和个人给予表彰和奖励", false⟩
theorem rule_cf515eb8c550_21 (xs : List Entry) :
    review check_cf515eb8c550_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cf515eb8c550_21 x :=
  witness _ _
example : tests check_cf515eb8c550_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第五十一条（节选）　县级以上人民政府应当对村级综合服务设施建设给予支持。
县级以上职责
-/
def check_6b19ac689f38_51 : Rule := ⟨.countyUp, "县级以上人民政府", "对村级综合服务设施建设给予支持", false⟩
theorem rule_6b19ac689f38_51 (xs : List Entry) :
    review check_6b19ac689f38_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b19ac689f38_51 x :=
  witness _ _
example : tests check_6b19ac689f38_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第六条（节选）　各级人民政府和有关部门应当密切联系残疾人，听取残疾人的意见，按照各自职责做好残疾人工作。
各级职责
-/
def check_e6aa27b1e2a6_6 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "密切联系残疾人，听取残疾人的意见，按照各自职责做好残疾人工作", false⟩
theorem rule_e6aa27b1e2a6_6 (xs : List Entry) :
    review check_e6aa27b1e2a6_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6aa27b1e2a6_6 x :=
  witness _ _
example : tests check_e6aa27b1e2a6_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第四十七条（节选）　县级以上人民政府应当对向智力残疾、精神残疾和其他重度残疾人提供集中托养、日间照料或者居家安养的机构，按照规定标准给予经费补贴。
县级以上职责
-/
def check_e6aa27b1e2a6_47 : Rule := ⟨.countyUp, "县级以上人民政府", "对向智力残疾、精神残疾和其他重度残疾人提供集中托养、日间照料或者居家安养的机构，按照规定标准给予经费补贴", false⟩
theorem rule_e6aa27b1e2a6_47 (xs : List Entry) :
    review check_e6aa27b1e2a6_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6aa27b1e2a6_47 x :=
  witness _ _
example : tests check_e6aa27b1e2a6_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第四条（节选）　县级以上人民政府有关部门应当在各自职责范围内做好有关渔业工作。
县级以上职责
-/
def check_18009cbf8e22_4 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "在各自职责范围内做好有关渔业工作", false⟩
theorem rule_18009cbf8e22_4 (xs : List Entry) :
    review check_18009cbf8e22_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18009cbf8e22_4 x :=
  witness _ _
example : tests check_18009cbf8e22_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第九条（节选）　任何单位和个人不得擅自变更经批准的工程设计方案。
普遍禁止
-/
def check_f44f060c38a5_9 : Rule := ⟨.publicActors, "任何单位和个人", "擅自变更经批准的工程设计方案", true⟩
theorem rule_f44f060c38a5_9 (xs : List Entry) :
    review check_f44f060c38a5_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f44f060c38a5_9 x :=
  witness _ _
example : tests check_f44f060c38a5_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第三条（节选）　各级人民政府应当采取有效措施，广泛宣传献血的意义，普及献血的科学知识，开展献血的法律、法规以及预防和控制经血液途径传播疾病的教育。
各级职责
-/
def check_0a7041358959_3 : Rule := ⟨.localLevels, "各级人民政府", "采取有效措施，广泛宣传献血的意义，普及献血的科学知识，开展献血的法律、法规以及预防和控制经血液途径传播疾病的教育", false⟩
theorem rule_0a7041358959_3 (xs : List Entry) :
    review check_0a7041358959_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a7041358959_3 x :=
  witness _ _
example : tests check_0a7041358959_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第八条（节选）　各级人民政府应当将血站的经费纳入财政预算，予以保证。
各级职责
-/
def check_0a7041358959_8 : Rule := ⟨.localLevels, "各级人民政府", "将血站的经费纳入财政预算，予以保证", false⟩
theorem rule_0a7041358959_8 (xs : List Entry) :
    review check_0a7041358959_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a7041358959_8 x :=
  witness _ _
example : tests check_0a7041358959_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内的道路交通安全工作，加强道路交通安全宣传教育，督促有关单位落实道路交通安全责任制，及时消除安全隐患。
乡镇和街道职责
-/
def check_f8d99323e4e3_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内的道路交通安全工作，加强道路交通安全宣传教育，督促有关单位落实道路交通安全责任制，及时消除安全隐患", false⟩
theorem rule_f8d99323e4e3_4 (xs : List Entry) :
    review check_f8d99323e4e3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8d99323e4e3_4 x :=
  witness _ _
example : tests check_f8d99323e4e3_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第三十一条（节选）　任何单位和个人不得擅自设置、移动、占用、损毁。
普遍禁止
-/
def check_f8d99323e4e3_31 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、占用、损毁", true⟩
theorem rule_f8d99323e4e3_31 (xs : List Entry) :
    review check_f8d99323e4e3_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8d99323e4e3_31 x :=
  witness _ _
example : tests check_f8d99323e4e3_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第三十二条（节选）　任何单位和个人不得占用或者损毁盲道、人行道及其设施。
普遍禁止
-/
def check_f8d99323e4e3_32 : Rule := ⟨.publicActors, "任何单位和个人", "占用或者损毁盲道、人行道及其设施", true⟩
theorem rule_f8d99323e4e3_32 (xs : List Entry) :
    review check_f8d99323e4e3_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8d99323e4e3_32 x :=
  witness _ _
example : tests check_f8d99323e4e3_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第十二条（节选）　县级以上人民政府应当明确承担野生动物收容救护工作的机构，建立收容救护场所，配备相应的专业技术人员、救护工具、设备和药品等设施设备，建立收容救护档案，提高野生动物收容救护能力。
县级以上职责
-/
def check_4f44749c8740_12 : Rule := ⟨.countyUp, "县级以上人民政府", "明确承担野生动物收容救护工作的机构，建立收容救护场所，配备相应的专业技术人员、救护工具、设备和药品等设施设备，建立收容救护档案，提高野生动物收容救护能力", false⟩
theorem rule_4f44749c8740_12 (xs : List Entry) :
    review check_4f44749c8740_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f44749c8740_12 x :=
  witness _ _
example : tests check_4f44749c8740_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第三十五条（节选）　各级人民政府应当保证实施防洪规划和年度计划所需资金，提高防洪投入的总体水平。
各级职责
-/
def check_765f52c60101_35 : Rule := ⟨.localLevels, "各级人民政府", "保证实施防洪规划和年度计划所需资金，提高防洪投入的总体水平", false⟩
theorem rule_765f52c60101_35 (xs : List Entry) :
    review check_765f52c60101_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_765f52c60101_35 x :=
  witness _ _
example : tests check_765f52c60101_35 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当将家庭教育指导服务纳入社区服务和社区教育工作，指导居民委员会、村民委员会开展家庭教育服务活动。
乡镇和街道职责
-/
def check_472da91e071c_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将家庭教育指导服务纳入社区服务和社区教育工作，指导居民委员会、村民委员会开展家庭教育服务活动", false⟩
theorem rule_472da91e071c_7 (xs : List Entry) :
    review check_472da91e071c_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_472da91e071c_7 x :=
  witness _ _
example : tests check_472da91e071c_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01915009afc9770e
原文节选
第十一条（节选）　各级人民政府应当在全国家庭教育宣传周期间，集中开展公益讲座、咨询辅导、亲子实践等多种形式的家庭教育宣传活动。
各级职责
-/
def check_472da91e071c_11 : Rule := ⟨.localLevels, "各级人民政府", "在全国家庭教育宣传周期间，集中开展公益讲座、咨询辅导、亲子实践等多种形式的家庭教育宣传活动", false⟩
theorem rule_472da91e071c_11 (xs : List Entry) :
    review check_472da91e071c_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_472da91e071c_11 x :=
  witness _ _
example : tests check_472da91e071c_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第十九条（节选）　县级以上人民政府设立的公共就业服务机构应当为高等学校学生提供职业供求信息，开展就业指导和服务。
县级以上职责
-/
def check_b44000a27e24_19 : Rule := ⟨.countyUp, "县级以上人民政府设立的公共就业服务机构", "为高等学校学生提供职业供求信息，开展就业指导和服务", false⟩
theorem rule_b44000a27e24_19 (xs : List Entry) :
    review check_b44000a27e24_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b44000a27e24_19 x :=
  witness _ _
example : tests check_b44000a27e24_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6178817c03f9
原文节选
第二十一条（节选）　县级以上人民政府人力资源社会保障等有关部门应当与同级地方总工会就劳动法律、法规实施情况相互通报，定期会商，实现资源信息共享。
县级以上职责
-/
def check_6d6846166020_21 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障等有关部门", "与同级地方总工会就劳动法律、法规实施情况相互通报，定期会商，实现资源信息共享", false⟩
theorem rule_6d6846166020_21 (xs : List Entry) :
    review check_6d6846166020_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d6846166020_21 x :=
  witness _ _
example : tests check_6d6846166020_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第六条（节选）　村民委员会、居民委员会应当协助做好乡村建设工程抗震设防的相关工作。
村居委员会职责
-/
def check_6d8e39b17234_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好乡村建设工程抗震设防的相关工作", false⟩
theorem rule_6d8e39b17234_6 (xs : List Entry) :
    review check_6d8e39b17234_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d8e39b17234_6 x :=
  witness _ _
example : tests check_6d8e39b17234_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第七条（节选）　各级人民政府和地震、住房城乡建设等部门应当采取多种形式，组织开展经常性的建设工程抗震知识宣传教育，提高公民的防震、抗震意识和能力。
各级职责
-/
def check_6d8e39b17234_7 : Rule := ⟨.localLevels, "各级人民政府和地震、住房城乡建设等部门", "采取多种形式，组织开展经常性的建设工程抗震知识宣传教育，提高公民的防震、抗震意识和能力", false⟩
theorem rule_6d8e39b17234_7 (xs : List Entry) :
    review check_6d8e39b17234_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d8e39b17234_7 x :=
  witness _ _
example : tests check_6d8e39b17234_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处应当推广实行限额以下乡村建设工程服务协议制度。
乡镇和街道职责
-/
def check_6d8e39b17234_32 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "推广实行限额以下乡村建设工程服务协议制度", false⟩
theorem rule_6d8e39b17234_32 (xs : List Entry) :
    review check_6d8e39b17234_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d8e39b17234_32 x :=
  witness _ _
example : tests check_6d8e39b17234_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第三十五条（节选）　县级以上人民政府应当根据当地经济社会发展水平、抗震设防技术标准和抗震安全排查情况，结合旧城改造、棚户区改造、农村危房改造、产业升级改造等，制定实施抗震加固改造工作计划。
县级以上职责
-/
def check_6d8e39b17234_35 : Rule := ⟨.countyUp, "县级以上人民政府", "根据当地经济社会发展水平、抗震设防技术标准和抗震安全排查情况，结合旧城改造、棚户区改造、农村危房改造、产业升级改造等，制定实施抗震加固改造工作计划", false⟩
theorem rule_6d8e39b17234_35 (xs : List Entry) :
    review check_6d8e39b17234_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d8e39b17234_35 x :=
  witness _ _
example : tests check_6d8e39b17234_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第四十一条（节选）　县级以上人民政府应当采取措施，加强对既有建设工程抗震性能鉴定和抗震加固工作的监督检查。
县级以上职责
-/
def check_6d8e39b17234_41 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施，加强对既有建设工程抗震性能鉴定和抗震加固工作的监督检查", false⟩
theorem rule_6d8e39b17234_41 (xs : List Entry) :
    review check_6d8e39b17234_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d8e39b17234_41 x :=
  witness _ _
example : tests check_6d8e39b17234_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第十三条（节选）　县级以上人民政府公安机关交通管理、交通运输等部门和邮政管理机构应当加强协调配合，建立健全快递运输保障机制，依法规范快递服务车辆的管理和使用，为快递服务车辆道路通行和临时停靠提供便利。
县级以上职责
-/
def check_95a1acd2776b_13 : Rule := ⟨.countyUp, "县级以上人民政府公安机关交通管理、交通运输等部门和邮政管理机构", "加强协调配合，建立健全快递运输保障机制，依法规范快递服务车辆的管理和使用，为快递服务车辆道路通行和临时停靠提供便利", false⟩
theorem rule_95a1acd2776b_13 (xs : List Entry) :
    review check_95a1acd2776b_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95a1acd2776b_13 x :=
  witness _ _
example : tests check_95a1acd2776b_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第三十一条（节选）　任何组织或者个人不得利用快递服务从事危害国家安全、社会公共利益或者他人合法权益的活动。
普遍禁止
-/
def check_95a1acd2776b_31 : Rule := ⟨.publicActors, "任何组织或者个人", "利用快递服务从事危害国家安全、社会公共利益或者他人合法权益的活动", true⟩
theorem rule_95a1acd2776b_31 (xs : List Entry) :
    review check_95a1acd2776b_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95a1acd2776b_31 x :=
  witness _ _
example : tests check_95a1acd2776b_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第三十四条（节选）　任何组织或者个人不得违法封堵快递场所、扣留快件，扰乱快递正常生产秩序。
普遍禁止
-/
def check_95a1acd2776b_34 : Rule := ⟨.publicActors, "任何组织或者个人", "违法封堵快递场所、扣留快件，扰乱快递正常生产秩序", true⟩
theorem rule_95a1acd2776b_34 (xs : List Entry) :
    review check_95a1acd2776b_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95a1acd2776b_34 x :=
  witness _ _
example : tests check_95a1acd2776b_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc397db35266
原文节选
第三十五条（节选）　县级以上人民政府及其有关部门、邮政管理机构应当加快培育数字快递新业态和新模式，支持快递经营企业在快件收寄、分拣、运输、投递等环节应用数字化技术，促进快递业数字化发展。
县级以上职责
-/
def check_95a1acd2776b_35 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门、邮政管理机构", "加快培育数字快递新业态和新模式，支持快递经营企业在快件收寄、分拣、运输、投递等环节应用数字化技术，促进快递业数字化发展", false⟩
theorem rule_95a1acd2776b_35 (xs : List Entry) :
    review check_95a1acd2776b_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_95a1acd2776b_35 x :=
  witness _ _
example : tests check_95a1acd2776b_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第十一条（节选）　任何组织和个人不得私分、挪用、截留或者侵占慈善财产。
普遍禁止
-/
def check_5f75e283cdf8_11 : Rule := ⟨.publicActors, "任何组织和个人", "私分、挪用、截留或者侵占慈善财产", true⟩
theorem rule_5f75e283cdf8_11 (xs : List Entry) :
    review check_5f75e283cdf8_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f75e283cdf8_11 x :=
  witness _ _
example : tests check_5f75e283cdf8_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第四条（节选）　县级以上人民政府应当将数字经济发展纳入国民经济和社会发展规划，健全数字经济发展协作机制，协调解决数字经济发展中的重大问题。
县级以上职责
-/
def check_81e5af9cff7a_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将数字经济发展纳入国民经济和社会发展规划，健全数字经济发展协作机制，协调解决数字经济发展中的重大问题", false⟩
theorem rule_81e5af9cff7a_4 (xs : List Entry) :
    review check_81e5af9cff7a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81e5af9cff7a_4 x :=
  witness _ _
example : tests check_81e5af9cff7a_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第十五条（节选）　县级以上人民政府交通运输、能源、水行政、住房城乡建设等部门应当推动数字技术与交通、能源、水利、市政等领域基础设施深度融合，提升传统基础设施数字化、网络化、智能化水平。
县级以上职责
-/
def check_81e5af9cff7a_15 : Rule := ⟨.countyUp, "县级以上人民政府交通运输、能源、水行政、住房城乡建设等部门", "推动数字技术与交通、能源、水利、市政等领域基础设施深度融合，提升传统基础设施数字化、网络化、智能化水平", false⟩
theorem rule_81e5af9cff7a_15 (xs : List Entry) :
    review check_81e5af9cff7a_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81e5af9cff7a_15 x :=
  witness _ _
example : tests check_81e5af9cff7a_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第二十三条（节选）　县级以上人民政府工业和信息化、发展改革、科学技术等部门应当根据本地电子信息制造业发展实际，统筹做好重大项目推进、企业培育、产业链上下游对接，促进电子信息制造业集聚发展。
县级以上职责
-/
def check_81e5af9cff7a_23 : Rule := ⟨.countyUp, "县级以上人民政府工业和信息化、发展改革、科学技术等部门", "根据本地电子信息制造业发展实际，统筹做好重大项目推进、企业培育、产业链上下游对接，促进电子信息制造业集聚发展", false⟩
theorem rule_81e5af9cff7a_23 (xs : List Entry) :
    review check_81e5af9cff7a_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81e5af9cff7a_23 x :=
  witness _ _
example : tests check_81e5af9cff7a_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第二十四条（节选）　县级以上人民政府工业和信息化、发展改革、科学技术等部门应当统筹推动软件和信息技术服务业创新发展，重点突破关键基础软件，聚力做强高端工业软件，培育发展新兴平台软件、行业应用软件、嵌入式软件，构建自主创新的产业生态。
县级以上职责
-/
def check_81e5af9cff7a_24 : Rule := ⟨.countyUp, "县级以上人民政府工业和信息化、发展改革、科学技术等部门", "统筹推动软件和信息技术服务业创新发展，重点突破关键基础软件，聚力做强高端工业软件，培育发展新兴平台软件、行业应用软件、嵌入式软件，构建自主创新的产业生态", false⟩
theorem rule_81e5af9cff7a_24 (xs : List Entry) :
    review check_81e5af9cff7a_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81e5af9cff7a_24 x :=
  witness _ _
example : tests check_81e5af9cff7a_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第三十四条（节选）　县级以上人民政府发展改革、交通运输、商务等部门以及邮政管理部门应当加快智能物流体系建设，推广应用数字化技术、无人装备和智能终端设备，支持企业采集、分析和应用物流数据，推进货物管理、运输服务、场站设施智能化升级，提升物流智能化水平。
县级以上职责
-/
def check_81e5af9cff7a_34 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、交通运输、商务等部门以及邮政管理部门", "加快智能物流体系建设，推广应用数字化技术、无人装备和智能终端设备，支持企业采集、分析和应用物流数据，推进货物管理、运输服务、场站设施智能化升级，提升物流智能化水平", false⟩
theorem rule_81e5af9cff7a_34 (xs : List Entry) :
    review check_81e5af9cff7a_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81e5af9cff7a_34 x :=
  witness _ _
example : tests check_81e5af9cff7a_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第四十条（节选）　县级以上人民政府财政、数据管理、国有资产监督管理部门应当加强数据资产管理，支持行政事业单位、企业依法对数据资源进行会计处理，按照国家规定推进数据资产价值化。
县级以上职责
-/
def check_81e5af9cff7a_40 : Rule := ⟨.countyUp, "县级以上人民政府财政、数据管理、国有资产监督管理部门", "加强数据资产管理，支持行政事业单位、企业依法对数据资源进行会计处理，按照国家规定推进数据资产价值化", false⟩
theorem rule_81e5af9cff7a_40 (xs : List Entry) :
    review check_81e5af9cff7a_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81e5af9cff7a_40 x :=
  witness _ _
example : tests check_81e5af9cff7a_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第五十六条（节选）　县级以上人民政府及其教育、人力资源社会保障等部门应当建立健全数字经济领域人才培养体系，完善适应数字经济发展需要的人才评价机制，支持企业、高等学校和科研机构共建产教融合育人基地，强化技能培训，加强复合型人才培养。
县级以上职责
-/
def check_81e5af9cff7a_56 : Rule := ⟨.countyUp, "县级以上人民政府及其教育、人力资源社会保障等部门", "建立健全数字经济领域人才培养体系，完善适应数字经济发展需要的人才评价机制，支持企业、高等学校和科研机构共建产教融合育人基地，强化技能培训，加强复合型人才培养", false⟩
theorem rule_81e5af9cff7a_56 (xs : List Entry) :
    review check_81e5af9cff7a_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_81e5af9cff7a_56 x :=
  witness _ _
example : tests check_81e5af9cff7a_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第二十六条（节选）　任何单位和个人不得私自发掘地下埋藏和水下遗存的文物。
普遍禁止
-/
def check_bf4fbe9dcf81_26 : Rule := ⟨.publicActors, "任何单位和个人", "私自发掘地下埋藏和水下遗存的文物", true⟩
theorem rule_bf4fbe9dcf81_26 (xs : List Entry) :
    review check_bf4fbe9dcf81_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf4fbe9dcf81_26 x :=
  witness _ _
example : tests check_bf4fbe9dcf81_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第三十二条（节选）　任何单位和个人不得侵占或者擅自处理出土、出水文物和考古发掘资料。
普遍禁止
-/
def check_bf4fbe9dcf81_32 : Rule := ⟨.publicActors, "任何单位和个人", "侵占或者擅自处理出土、出水文物和考古发掘资料", true⟩
theorem rule_bf4fbe9dcf81_32 (xs : List Entry) :
    review check_bf4fbe9dcf81_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf4fbe9dcf81_32 x :=
  witness _ _
example : tests check_bf4fbe9dcf81_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第四十四条（节选）　县级以上人民政府文物行政部门应当加强对民间收藏活动的指导、管理和服务。
县级以上职责
-/
def check_bf4fbe9dcf81_44 : Rule := ⟨.countyUp, "县级以上人民政府文物行政部门", "加强对民间收藏活动的指导、管理和服务", false⟩
theorem rule_bf4fbe9dcf81_44 (xs : List Entry) :
    review check_bf4fbe9dcf81_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bf4fbe9dcf81_44 x :=
  witness _ _
example : tests check_bf4fbe9dcf81_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省新旧动能转换促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd74644961896
原文节选
第十二条（节选）　县级以上人民政府财政、科技等部门应当完善扶持科技计划和资金管理制度，落实激励企业研发的首台套重大技术装备应用、税前加计扣除、固定资产加速折旧以及企业研发投入后补助等普惠性政策，健全促进创新产品研发应用的政府采购机制，引导创新要素向企业聚集。
县级以上职责
-/
def check_1de61ddd5cf9_12 : Rule := ⟨.countyUp, "县级以上人民政府财政、科技等部门", "完善扶持科技计划和资金管理制度，落实激励企业研发的首台套重大技术装备应用、税前加计扣除、固定资产加速折旧以及企业研发投入后补助等普惠性政策，健全促进创新产品研发应用的政府采购机制，引导创新要素向企业聚集", false⟩
theorem rule_1de61ddd5cf9_12 (xs : List Entry) :
    review check_1de61ddd5cf9_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1de61ddd5cf9_12 x :=
  witness _ _
example : tests check_1de61ddd5cf9_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省新旧动能转换促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd74644961896
原文节选
第二十六条（节选）　县级以上人民政府地方金融监管、财政等部门应当完善融资风险补偿机制，推进政府性融资担保体系建设，统筹政府性融资担保、再担保和商业性担保、互助担保协同发展。
县级以上职责
-/
def check_1de61ddd5cf9_26 : Rule := ⟨.countyUp, "县级以上人民政府地方金融监管、财政等部门", "完善融资风险补偿机制，推进政府性融资担保体系建设，统筹政府性融资担保、再担保和商业性担保、互助担保协同发展", false⟩
theorem rule_1de61ddd5cf9_26 (xs : List Entry) :
    review check_1de61ddd5cf9_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1de61ddd5cf9_26 x :=
  witness _ _
example : tests check_1de61ddd5cf9_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省新旧动能转换促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd74644961896
原文节选
第二十七条（节选）　县级以上人民政府人力资源社会保障、教育、科技、公安等部门应当制定发布本地区人才培养、引进计划，完善人才培养、引进措施，创新人才服务机制，优化人才结构，加大高精尖领军人才、高素质实用型技能人才培养和柔性引才力度。
县级以上职责
-/
def check_1de61ddd5cf9_27 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障、教育、科技、公安等部门", "制定发布本地区人才培养、引进计划，完善人才培养、引进措施，创新人才服务机制，优化人才结构，加大高精尖领军人才、高素质实用型技能人才培养和柔性引才力度", false⟩
theorem rule_1de61ddd5cf9_27 (xs : List Entry) :
    review check_1de61ddd5cf9_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1de61ddd5cf9_27 x :=
  witness _ _
example : tests check_1de61ddd5cf9_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第十七条（节选）　县级以上人民政府及其有关部门应当围绕好客山东品牌，整合旅游资源，培育文化旅游目的地品牌，建设具有鲜明地方特色的旅游目的地。
县级以上职责
-/
def check_09bd5585ebde_17 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "围绕好客山东品牌，整合旅游资源，培育文化旅游目的地品牌，建设具有鲜明地方特色的旅游目的地", false⟩
theorem rule_09bd5585ebde_17 (xs : List Entry) :
    review check_09bd5585ebde_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_09bd5585ebde_17 x :=
  witness _ _
example : tests check_09bd5585ebde_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
