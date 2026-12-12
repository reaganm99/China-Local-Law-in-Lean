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

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第二十一条（节选）　县级以上地方人民政府应当结合实际推动政府网站、政务服务平台、政务服务大厅、政务新媒体等与12345热线融合发展。
县级以上职责
-/
def check_aa13687ab1fb_21 : Rule := ⟨.countyUp, "县级以上地方人民政府", "结合实际推动政府网站、政务服务平台、政务服务大厅、政务新媒体等与12345热线融合发展", false⟩
theorem rule_aa13687ab1fb_21 (xs : List Entry) :
    review check_aa13687ab1fb_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa13687ab1fb_21 x :=
  witness _ _
example : tests check_aa13687ab1fb_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第四十一条（节选）　县级以上地方人民政府教育、人力资源社会保障、卫生健康、中医药等主管部门应当组织开展中医药毕业后教育，加强中医住院医师规范化培训，推进医教协同培养中医药人才。
县级以上职责
-/
def check_ce5961234a58_41 : Rule := ⟨.countyUp, "县级以上地方人民政府教育、人力资源社会保障、卫生健康、中医药等主管部门", "组织开展中医药毕业后教育，加强中医住院医师规范化培训，推进医教协同培养中医药人才", false⟩
theorem rule_ce5961234a58_41 (xs : List Entry) :
    review check_ce5961234a58_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce5961234a58_41 x :=
  witness _ _
example : tests check_ce5961234a58_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第四十二条（节选）　县级以上地方人民政府教育、人力资源社会保障、卫生健康、中医药等主管部门应当完善中医药专业技术人员继续教育制度，制定中医药专业技术人员培训计划。
县级以上职责
-/
def check_ce5961234a58_42 : Rule := ⟨.countyUp, "县级以上地方人民政府教育、人力资源社会保障、卫生健康、中医药等主管部门", "完善中医药专业技术人员继续教育制度，制定中医药专业技术人员培训计划", false⟩
theorem rule_ce5961234a58_42 (xs : List Entry) :
    review check_ce5961234a58_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce5961234a58_42 x :=
  witness _ _
example : tests check_ce5961234a58_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第四条（节选）　县级以上地方人民政府应当加强对中小企业促进工作的领导，将中小企业促进工作纳入国民经济和社会发展规划，制定促进中小企业发展的政策措施，建立中小企业促进工作协调机制，协调解决中小企业发展中的有关重大问题。
县级以上职责
-/
def check_9d2013bf8d66_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强对中小企业促进工作的领导，将中小企业促进工作纳入国民经济和社会发展规划，制定促进中小企业发展的政策措施，建立中小企业促进工作协调机制，协调解决中小企业发展中的有关重大问题", false⟩
theorem rule_9d2013bf8d66_4 (xs : List Entry) :
    review check_9d2013bf8d66_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d2013bf8d66_4 x :=
  witness _ _
example : tests check_9d2013bf8d66_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第二十一条（节选）　县级以上地方人民政府应当安排资金用于为中小企业提供融资担保服务的融资担保机构的风险补偿和担保费补贴，提高融资担保机构的融资担保和抗风险能力。
县级以上职责
-/
def check_9d2013bf8d66_21 : Rule := ⟨.countyUp, "县级以上地方人民政府", "安排资金用于为中小企业提供融资担保服务的融资担保机构的风险补偿和担保费补贴，提高融资担保机构的融资担保和抗风险能力", false⟩
theorem rule_9d2013bf8d66_21 (xs : List Entry) :
    review check_9d2013bf8d66_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9d2013bf8d66_21 x :=
  witness _ _
example : tests check_9d2013bf8d66_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第十五条（节选）　地方各级人民政府应当加强粮食生产功能区和重要农产品生产保护区建设，推进农村土地综合整治和农用地科学安全利用。
各级职责
-/
def check_5137605e8517_15 : Rule := ⟨.localLevels, "地方各级人民政府", "加强粮食生产功能区和重要农产品生产保护区建设，推进农村土地综合整治和农用地科学安全利用", false⟩
theorem rule_5137605e8517_15 (xs : List Entry) :
    review check_5137605e8517_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5137605e8517_15 x :=
  witness _ _
example : tests check_5137605e8517_15 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第十七条（节选）　县级以上地方人民政府及其科技、农业农村等有关部门应当加强农业种质资源保护和开发利用，抓好重大平台载体建设，支持育种基础性、前沿性和应用技术研究，完善种业研发创新机制，实施粮食、蔬菜、畜禽、水产、林草等良种培育、育种关键技术攻关。
县级以上职责
-/
def check_5137605e8517_17 : Rule := ⟨.countyUp, "县级以上地方人民政府及其科技、农业农村等有关部门", "加强农业种质资源保护和开发利用，抓好重大平台载体建设，支持育种基础性、前沿性和应用技术研究，完善种业研发创新机制，实施粮食、蔬菜、畜禽、水产、林草等良种培育、育种关键技术攻关", false⟩
theorem rule_5137605e8517_17 (xs : List Entry) :
    review check_5137605e8517_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5137605e8517_17 x :=
  witness _ _
example : tests check_5137605e8517_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第二十五条（节选）　地方各级人民政府和市场监管、农业农村等有关部门应当持续推进农业标准化工作，支持标准研制，加快健全现代农业全产业链标准，推动标准化试点示范和集成应用。
各级职责
-/
def check_5137605e8517_25 : Rule := ⟨.localLevels, "地方各级人民政府和市场监管、农业农村等有关部门", "持续推进农业标准化工作，支持标准研制，加快健全现代农业全产业链标准，推动标准化试点示范和集成应用", false⟩
theorem rule_5137605e8517_25 (xs : List Entry) :
    review check_5137605e8517_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5137605e8517_25 x :=
  witness _ _
example : tests check_5137605e8517_25 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第五十八条（节选）　地方各级人民政府应当支持有条件的地区稳步推进村民委员会事务和集体经济事务分离改革。
各级职责
-/
def check_5137605e8517_58 : Rule := ⟨.localLevels, "地方各级人民政府", "支持有条件的地区稳步推进村民委员会事务和集体经济事务分离改革", false⟩
theorem rule_5137605e8517_58 (xs : List Entry) :
    review check_5137605e8517_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5137605e8517_58 x :=
  witness _ _
example : tests check_5137605e8517_58 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第七十条（节选）　地方各级人民政府应当健全分层分类社会救助体系，逐步提高城乡最低生活保障水平，加强对农村留守儿童、妇女和老年人以及残疾人、困境儿童等群体的关爱服务。
各级职责
-/
def check_5137605e8517_70 : Rule := ⟨.localLevels, "地方各级人民政府", "健全分层分类社会救助体系，逐步提高城乡最低生活保障水平，加强对农村留守儿童、妇女和老年人以及残疾人、困境儿童等群体的关爱服务", false⟩
theorem rule_5137605e8517_70 (xs : List Entry) :
    review check_5137605e8517_70 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5137605e8517_70 x :=
  witness _ _
example : tests check_5137605e8517_70 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省产业技术研究院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194165b28ac5714
原文节选
第二十七条（节选）　县级以上地方人民政府、有关部门应当为人才在落户、医疗保障、子女教育、配偶就业、居住、签证等方面提供便利，落实相关待遇。
县级以上职责
-/
def check_ac22b8742974_27 : Rule := ⟨.countyUp, "县级以上地方人民政府、有关部门", "为人才在落户、医疗保障、子女教育、配偶就业、居住、签证等方面提供便利，落实相关待遇", false⟩
theorem rule_ac22b8742974_27 (xs : List Entry) :
    review check_ac22b8742974_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac22b8742974_27 x :=
  witness _ _
example : tests check_ac22b8742974_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b6ec6a447d5
原文节选
第二十六条（节选）　县级以上地方人民政府应当加强人力资源服务产业园的统筹布局和指导服务，制定和落实人力资源服务产业园的扶持政策，完善基础设施和配套服务，引导资本、技术、人力资源等要素聚集，打造人力资源服务全产业链。
县级以上职责
-/
def check_4ca68e2d3199_26 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强人力资源服务产业园的统筹布局和指导服务，制定和落实人力资源服务产业园的扶持政策，完善基础设施和配套服务，引导资本、技术、人力资源等要素聚集，打造人力资源服务全产业链", false⟩
theorem rule_4ca68e2d3199_26 (xs : List Entry) :
    review check_4ca68e2d3199_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ca68e2d3199_26 x :=
  witness _ _
example : tests check_4ca68e2d3199_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第三条（节选）　县级以上地方人民政府其他有关部门应当在政府明确的职责范围内，负责有关的人口与计划生育工作。
县级以上职责
-/
def check_eb2e8e50a99c_3 : Rule := ⟨.countyUp, "县级以上地方人民政府其他有关部门", "在政府明确的职责范围内，负责有关的人口与计划生育工作", false⟩
theorem rule_eb2e8e50a99c_3 (xs : List Entry) :
    review check_eb2e8e50a99c_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb2e8e50a99c_3 x :=
  witness _ _
example : tests check_eb2e8e50a99c_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第三十条（节选）　县级以上地方人民政府应当建立、健全对上述人群的生活、养老、医疗、精神慰藉等全方位帮扶保障制度。
县级以上职责
-/
def check_eb2e8e50a99c_30 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立、健全对上述人群的生活、养老、医疗、精神慰藉等全方位帮扶保障制度", false⟩
theorem rule_eb2e8e50a99c_30 (xs : List Entry) :
    review check_eb2e8e50a99c_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb2e8e50a99c_30 x :=
  witness _ _
example : tests check_eb2e8e50a99c_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
原文节选
第十一条（节选）　村民委员会、居民委员会应当设立人民调解委员会。
村居委员会职责
-/
def check_1ea037ef26d3_11 : Rule := ⟨.committees, "村民委员会、居民委员会", "设立人民调解委员会", false⟩
theorem rule_1ea037ef26d3_11 (xs : List Entry) :
    review check_1ea037ef26d3_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1ea037ef26d3_11 x :=
  witness _ _
example : tests check_1ea037ef26d3_11 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第十条（节选）　县级以上地方人民政府及其有关部门应当加强保护企业知识产权的宣传，为企业知识产权维权提供指导、帮助和服务，依法查处侵犯企业知识产权的违法行为。
县级以上职责
-/
def check_7dea78ae7455_10 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "加强保护企业知识产权的宣传，为企业知识产权维权提供指导、帮助和服务，依法查处侵犯企业知识产权的违法行为", false⟩
theorem rule_7dea78ae7455_10 (xs : List Entry) :
    review check_7dea78ae7455_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7dea78ae7455_10 x :=
  witness _ _
example : tests check_7dea78ae7455_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第八条（节选）　地方各级人民政府和有关部门应当根据营商环境评价结果，及时制定或者调整优化营商环境政策措施，发挥营商环境评价对优化营商环境的引领和督促作用。
各级职责
-/
def check_db1269d466ad_8 : Rule := ⟨.localLevels, "地方各级人民政府和有关部门", "根据营商环境评价结果，及时制定或者调整优化营商环境政策措施，发挥营商环境评价对优化营商环境的引领和督促作用", false⟩
theorem rule_db1269d466ad_8 (xs : List Entry) :
    review check_db1269d466ad_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db1269d466ad_8 x :=
  witness _ _
example : tests check_db1269d466ad_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第十四条（节选）　地方各级人民政府应当完善投资项目服务推进机制，强化跟踪服务，及时协调解决投资项目建设中的重大问题，为企业提供全流程服务保障。
各级职责
-/
def check_db1269d466ad_14 : Rule := ⟨.localLevels, "地方各级人民政府", "完善投资项目服务推进机制，强化跟踪服务，及时协调解决投资项目建设中的重大问题，为企业提供全流程服务保障", false⟩
theorem rule_db1269d466ad_14 (xs : List Entry) :
    review check_db1269d466ad_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db1269d466ad_14 x :=
  witness _ _
example : tests check_db1269d466ad_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第十五条（节选）　县级以上地方人民政府及其有关部门应当健全要素市场监管制度，完善政府调节与监管，提升监管和服务能力，提高要素的应急管理和配置能力，引导各类要素协同向先进生产力集聚。
县级以上职责
-/
def check_db1269d466ad_15 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "健全要素市场监管制度，完善政府调节与监管，提升监管和服务能力，提高要素的应急管理和配置能力，引导各类要素协同向先进生产力集聚", false⟩
theorem rule_db1269d466ad_15 (xs : List Entry) :
    review check_db1269d466ad_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db1269d466ad_15 x :=
  witness _ _
example : tests check_db1269d466ad_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第二十六条（节选）　县级以上地方人民政府负有安全生产监督管理职责的部门应当依法对本行业、本领域生产经营单位执行有关安全生产法律、法规和标准的情况进行监督管理，指导企业完善安全生产管理制度，建立健全安全生产监督管理责任制。
县级以上职责
-/
def check_db1269d466ad_26 : Rule := ⟨.countyUp, "县级以上地方人民政府负有安全生产监督管理职责的部门", "依法对本行业、本领域生产经营单位执行有关安全生产法律、法规和标准的情况进行监督管理，指导企业完善安全生产管理制度，建立健全安全生产监督管理责任制", false⟩
theorem rule_db1269d466ad_26 (xs : List Entry) :
    review check_db1269d466ad_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db1269d466ad_26 x :=
  witness _ _
example : tests check_db1269d466ad_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第三十条（节选）　县级以上地方人民政府及其有关部门应当加大清欠力度，建立防范和治理机关、事业单位拖欠市场主体账款的长效机制和约束惩戒机制，责成有关单位履行司法机关生效判决。
县级以上职责
-/
def check_db1269d466ad_30 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "加大清欠力度，建立防范和治理机关、事业单位拖欠市场主体账款的长效机制和约束惩戒机制，责成有关单位履行司法机关生效判决", false⟩
theorem rule_db1269d466ad_30 (xs : List Entry) :
    review check_db1269d466ad_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db1269d466ad_30 x :=
  witness _ _
example : tests check_db1269d466ad_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第三十一条（节选）　县级以上地方人民政府及其有关部门应当建立健全知识产权公共服务体系，建立健全战略性新兴产业和先进制造业等产业的知识产权预警分析机制，为市场主体提供便捷、优质的知识产权基础信息服务。
县级以上职责
-/
def check_db1269d466ad_31 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "建立健全知识产权公共服务体系，建立健全战略性新兴产业和先进制造业等产业的知识产权预警分析机制，为市场主体提供便捷、优质的知识产权基础信息服务", false⟩
theorem rule_db1269d466ad_31 (xs : List Entry) :
    review check_db1269d466ad_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db1269d466ad_31 x :=
  witness _ _
example : tests check_db1269d466ad_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第三十四条（节选）　地方各级人民政府和有关部门应当依法加强对行业协会商会收费、评比、认证的监督检查。
各级职责
-/
def check_db1269d466ad_34 : Rule := ⟨.localLevels, "地方各级人民政府和有关部门", "依法加强对行业协会商会收费、评比、认证的监督检查", false⟩
theorem rule_db1269d466ad_34 (xs : List Entry) :
    review check_db1269d466ad_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db1269d466ad_34 x :=
  witness _ _
example : tests check_db1269d466ad_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第五十六条（节选）　县级以上地方人民政府有关部门应当根据法定职责，依照国家相关规定和权责清单，编制监管事项清单，明确监管的主体、对象、内容、范围和监管责任等。
县级以上职责
-/
def check_db1269d466ad_56 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "根据法定职责，依照国家相关规定和权责清单，编制监管事项清单，明确监管的主体、对象、内容、范围和监管责任等", false⟩
theorem rule_db1269d466ad_56 (xs : List Entry) :
    review check_db1269d466ad_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db1269d466ad_56 x :=
  witness _ _
example : tests check_db1269d466ad_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第五十七条（节选）　县级以上地方人民政府有关部门应当编制针对市场主体的年度行政执法检查计划，明确检查主体、检查对象范围、检查方式、检查项目和检查比例等内容，并向社会公布。
县级以上职责
-/
def check_db1269d466ad_57 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "编制针对市场主体的年度行政执法检查计划，明确检查主体、检查对象范围、检查方式、检查项目和检查比例等内容，并向社会公布", false⟩
theorem rule_db1269d466ad_57 (xs : List Entry) :
    review check_db1269d466ad_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db1269d466ad_57 x :=
  witness _ _
example : tests check_db1269d466ad_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省传统工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a51c0d43e1ccd
原文节选
第二十四条（节选）　任何组织和个人不得冒用其署名、印记。
普遍禁止
-/
def check_3a6dba065945_24 : Rule := ⟨.publicActors, "任何组织和个人", "冒用其署名、印记", true⟩
theorem rule_3a6dba065945_24 (xs : List Entry) :
    review check_3a6dba065945_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a6dba065945_24 x :=
  witness _ _
example : tests check_3a6dba065945_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省促进和保护外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ea8ac090715
原文节选
第二十五条（节选）　县级以上地方人民政府商务部门或者有关机构应当明确投诉工作规则、投诉方式、投诉处理时限，并向社会公布。
县级以上职责
-/
def check_1c670f310d5c_25 : Rule := ⟨.countyUp, "县级以上地方人民政府商务部门或者有关机构", "明确投诉工作规则、投诉方式、投诉处理时限，并向社会公布", false⟩
theorem rule_1c670f310d5c_25 (xs : List Entry) :
    review check_1c670f310d5c_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c670f310d5c_25 x :=
  witness _ _
example : tests check_1c670f310d5c_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省保护和促进华侨投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0e6c91094
原文节选
第三条（节选）　任何组织或者个人不得侵占、损害华侨投资者的投资和投资收益。
普遍禁止
-/
def check_1787c6279cac_3 : Rule := ⟨.publicActors, "任何组织或者个人", "侵占、损害华侨投资者的投资和投资收益", true⟩
theorem rule_1787c6279cac_3 (xs : List Entry) :
    review check_1787c6279cac_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1787c6279cac_3 x :=
  witness _ _
example : tests check_1787c6279cac_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b799f2e4856
原文节选
第三条（节选）　任何组织或者个人不得侵占和损害台湾同胞投资者的投资和投资收益。
普遍禁止
-/
def check_0ceedc21338d_3 : Rule := ⟨.publicActors, "任何组织或者个人", "侵占和损害台湾同胞投资者的投资和投资收益", true⟩
theorem rule_0ceedc21338d_3 (xs : List Entry) :
    review check_0ceedc21338d_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ceedc21338d_3 x :=
  witness _ _
example : tests check_0ceedc21338d_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省保障和促进宜兴陶瓷高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c93f57c77346c
原文节选
第二十九条（节选）　任何单位和个人不得伪造或者擅自使用宜兴紫砂等地理标志专用标志、地理标志证明商标和集体商标。
普遍禁止
-/
def check_31fb58e69907_29 : Rule := ⟨.publicActors, "任何单位和个人", "伪造或者擅自使用宜兴紫砂等地理标志专用标志、地理标志证明商标和集体商标", true⟩
theorem rule_31fb58e69907_29 (xs : List Entry) :
    review check_31fb58e69907_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_31fb58e69907_29 x :=
  witness _ _
example : tests check_31fb58e69907_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文节选
第四条（节选）　乡（镇）人民政府和街道办事处应当明确负责全民健身工作的机构或者人员。
乡镇和街道职责
-/
def check_1e18a7c7c51a_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "明确负责全民健身工作的机构或者人员", false⟩
theorem rule_1e18a7c7c51a_4 (xs : List Entry) :
    review check_1e18a7c7c51a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e18a7c7c51a_4 x :=
  witness _ _
example : tests check_1e18a7c7c51a_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第三十一条（节选）　任何单位和个人不得利用公共文化设施从事危害公共利益的活动。
普遍禁止
-/
def check_17f09cc88a5e_31 : Rule := ⟨.publicActors, "任何单位和个人", "利用公共文化设施从事危害公共利益的活动", true⟩
theorem rule_17f09cc88a5e_31 (xs : List Entry) :
    review check_17f09cc88a5e_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_17f09cc88a5e_31 x :=
  witness _ _
example : tests check_17f09cc88a5e_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第三十五条（节选）　地方各级人民政府、文化等有关部门应当根据本地区经济社会发展水平、公共文化服务需求状况和财政预算安排情况，制定本地区政府向社会力量购买公共文化服务的指导性目录或者具体购买目录，建立健全政府向社会力量购买公共文化服务的机制，并加强对购买公共文化服务项目的绩效评价。
各级职责
-/
def check_17f09cc88a5e_35 : Rule := ⟨.localLevels, "地方各级人民政府、文化等有关部门", "根据本地区经济社会发展水平、公共文化服务需求状况和财政预算安排情况，制定本地区政府向社会力量购买公共文化服务的指导性目录或者具体购买目录，建立健全政府向社会力量购买公共文化服务的机制，并加强对购买公共文化服务项目的绩效评价", false⟩
theorem rule_17f09cc88a5e_35 (xs : List Entry) :
    review check_17f09cc88a5e_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_17f09cc88a5e_35 x :=
  witness _ _
example : tests check_17f09cc88a5e_35 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省公共文化服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c99cb30a7a
原文节选
第四十条（节选）　地方各级人民政府、文化等有关部门应当引导、扶持、规范民间文艺团队健康发展，采取政府购买服务等方式，引导民间文艺团队参与公共文化服务，为参与公共文化活动的民间文艺团队提供排练场地、业务指导、艺术培训、信息咨询等服务。
各级职责
-/
def check_17f09cc88a5e_40 : Rule := ⟨.localLevels, "地方各级人民政府、文化等有关部门", "引导、扶持、规范民间文艺团队健康发展，采取政府购买服务等方式，引导民间文艺团队参与公共文化服务，为参与公共文化活动的民间文艺团队提供排练场地、业务指导、艺术培训、信息咨询等服务", false⟩
theorem rule_17f09cc88a5e_40 (xs : List Entry) :
    review check_17f09cc88a5e_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_17f09cc88a5e_40 x :=
  witness _ _
example : tests check_17f09cc88a5e_40 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第二十二条（节选）　地方各级人民政府应当按照规定设立青少年法治教育基地和以法治为主题的广场、公园、场馆、长廊、街区、宣传栏等法治文化阵地，每个县（市、区）建成一个以上青少年法治教育基地或者法治资源教室，每个村（居）设有一个法治文化阵地。
各级职责
-/
def check_0c30386814eb_22 : Rule := ⟨.localLevels, "地方各级人民政府", "按照规定设立青少年法治教育基地和以法治为主题的广场、公园、场馆、长廊、街区、宣传栏等法治文化阵地，每个县（市、区）建成一个以上青少年法治教育基地或者法治资源教室，每个村（居）设有一个法治文化阵地", false⟩
theorem rule_0c30386814eb_22 (xs : List Entry) :
    review check_0c30386814eb_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c30386814eb_22 x :=
  witness _ _
example : tests check_0c30386814eb_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第二十四条（节选）　地方各级人民政府应当优先向低收入群体、残疾人、进城务工人员、老年人、未成年人、妇女等特定群体和军人军属、退役军人等优抚对象提供基本公共法律服务，通过设立专门窗口、简化办事流程、实施跟踪回访、开发个性化服务等方式，提供与其特点和需求相适应的公共法律服务。
各级职责
-/
def check_0c30386814eb_24 : Rule := ⟨.localLevels, "地方各级人民政府", "优先向低收入群体、残疾人、进城务工人员、老年人、未成年人、妇女等特定群体和军人军属、退役军人等优抚对象提供基本公共法律服务，通过设立专门窗口、简化办事流程、实施跟踪回访、开发个性化服务等方式，提供与其特点和需求相适应的公共法律服务", false⟩
theorem rule_0c30386814eb_24 (xs : List Entry) :
    review check_0c30386814eb_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c30386814eb_24 x :=
  witness _ _
example : tests check_0c30386814eb_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第三十二条（节选）　县级以上地方人民政府应当将基本公共法律服务项目纳入政府购买服务指导性目录。
县级以上职责
-/
def check_0c30386814eb_32 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将基本公共法律服务项目纳入政府购买服务指导性目录", false⟩
theorem rule_0c30386814eb_32 (xs : List Entry) :
    review check_0c30386814eb_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c30386814eb_32 x :=
  witness _ _
example : tests check_0c30386814eb_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第三条（节选）　地方各级人民政府应当将公路发展纳入本地区国民经济和社会发展计划，并采取有力措施，扶持和促进公路事业的发展。
各级职责
-/
def check_e1ae4f51926f_3 : Rule := ⟨.localLevels, "地方各级人民政府", "将公路发展纳入本地区国民经济和社会发展计划，并采取有力措施，扶持和促进公路事业的发展", false⟩
theorem rule_e1ae4f51926f_3 (xs : List Entry) :
    review check_e1ae4f51926f_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e1ae4f51926f_3 x :=
  witness _ _
example : tests check_e1ae4f51926f_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第六十一条（节选）　任何单位和个人不得擅自移动或者损坏收费站及其附属设施。
普遍禁止
-/
def check_e1ae4f51926f_61 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者损坏收费站及其附属设施", true⟩
theorem rule_e1ae4f51926f_61 (xs : List Entry) :
    review check_e1ae4f51926f_61 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e1ae4f51926f_61 x :=
  witness _ _
example : tests check_e1ae4f51926f_61 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第十六条（节选）　乡镇人民政府、街道办事处应当定期组织巡访高龄、空巢、独居、残疾、失能、计划生育特殊家庭等老年人，及时了解老年人生活状况和家庭赡养、扶养责任落实情况，进行应急和安全知识宣传，防范和化解意外风险。
乡镇和街道职责
-/
def check_56e31841522b_16 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "定期组织巡访高龄、空巢、独居、残疾、失能、计划生育特殊家庭等老年人，及时了解老年人生活状况和家庭赡养、扶养责任落实情况，进行应急和安全知识宣传，防范和化解意外风险", false⟩
theorem rule_56e31841522b_16 (xs : List Entry) :
    review check_56e31841522b_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_56e31841522b_16 x :=
  witness _ _
example : tests check_56e31841522b_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第三十二条（节选）　任何单位和个人不得侵占住宅区养老服务配建用房和其他规划用于社区养老服务的设施。
普遍禁止
-/
def check_56e31841522b_32 : Rule := ⟨.publicActors, "任何单位和个人", "侵占住宅区养老服务配建用房和其他规划用于社区养老服务的设施", true⟩
theorem rule_56e31841522b_32 (xs : List Entry) :
    review check_56e31841522b_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_56e31841522b_32 x :=
  witness _ _
example : tests check_56e31841522b_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第三十三条（节选）　乡镇人民政府、街道办事处应当根据辖区面积、老年人口规模和养老服务需求，建设综合性养老服务中心，提供行业指导、服务咨询、短期托养、长期照护、养老服务技能培训、紧急呼叫救援、康复辅具租赁等服务，推动专业化养老服务向社区、家庭延伸。
乡镇和街道职责
-/
def check_56e31841522b_33 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据辖区面积、老年人口规模和养老服务需求，建设综合性养老服务中心，提供行业指导、服务咨询、短期托养、长期照护、养老服务技能培训、紧急呼叫救援、康复辅具租赁等服务，推动专业化养老服务向社区、家庭延伸", false⟩
theorem rule_56e31841522b_33 (xs : List Entry) :
    review check_56e31841522b_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_56e31841522b_33 x :=
  witness _ _
example : tests check_56e31841522b_33 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第六十条（节选）　县级以上地方人民政府应当帮助养老服务组织拓展融资渠道，支持利用多层次资本市场开展股权融资和债券融资。
县级以上职责
-/
def check_56e31841522b_60 : Rule := ⟨.countyUp, "县级以上地方人民政府", "帮助养老服务组织拓展融资渠道，支持利用多层次资本市场开展股权融资和债券融资", false⟩
theorem rule_56e31841522b_60 (xs : List Entry) :
    review check_56e31841522b_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_56e31841522b_60 x :=
  witness _ _
example : tests check_56e31841522b_60 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184312e43670f0a
原文节选
第六十四条（节选）　县级以上地方人民政府应当根据职业技能等级、护理服务等级、入职养老机构等级等因素，建立健全养老护理员薪酬待遇制度。
县级以上职责
-/
def check_56e31841522b_64 : Rule := ⟨.countyUp, "县级以上地方人民政府", "根据职业技能等级、护理服务等级、入职养老机构等级等因素，建立健全养老护理员薪酬待遇制度", false⟩
theorem rule_56e31841522b_64 (xs : List Entry) :
    review check_56e31841522b_64 xs = .conflict ↔ ∃ x ∈ xs, contrary check_56e31841522b_64 x :=
  witness _ _
example : tests check_56e31841522b_64 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c41eb50eab
原文节选
第四条（节选）　县级以上地方人民政府有关部门应当按照各自职责，协助农业机械管理部门做好农业机械化促进和农业机械管理工作。
县级以上职责
-/
def check_6b293e4f4efd_4 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "按照各自职责，协助农业机械管理部门做好农业机械化促进和农业机械管理工作", false⟩
theorem rule_6b293e4f4efd_4 (xs : List Entry) :
    review check_6b293e4f4efd_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b293e4f4efd_4 x :=
  witness _ _
example : tests check_6b293e4f4efd_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第十八条（节选）　地方各级人民政府以及农业农村主管部门应当指导耕地使用者科学合理安全使用农业投入品。
各级职责
-/
def check_65d92ce3a959_18 : Rule := ⟨.localLevels, "地方各级人民政府以及农业农村主管部门", "指导耕地使用者科学合理安全使用农业投入品", false⟩
theorem rule_65d92ce3a959_18 (xs : List Entry) :
    review check_65d92ce3a959_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65d92ce3a959_18 x :=
  witness _ _
example : tests check_65d92ce3a959_18 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第四条（节选）　县级以上地方人民政府应当将农产品质量安全管理工作纳入国民经济和社会发展规划，所需经费列入本级财政预算，加强农产品质量安全全程监督管理能力建设。
县级以上职责
-/
def check_712c51b3bf79_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将农产品质量安全管理工作纳入国民经济和社会发展规划，所需经费列入本级财政预算，加强农产品质量安全全程监督管理能力建设", false⟩
theorem rule_712c51b3bf79_4 (xs : List Entry) :
    review check_712c51b3bf79_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_712c51b3bf79_4 x :=
  witness _ _
example : tests check_712c51b3bf79_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第九条（节选）　地方各级人民政府和农业农村、市场监管等部门应当加强农产品质量安全知识的宣传，引导农产品生产经营者和社会公众提高农产品质量安全意识。
各级职责
-/
def check_712c51b3bf79_9 : Rule := ⟨.localLevels, "地方各级人民政府和农业农村、市场监管等部门", "加强农产品质量安全知识的宣传，引导农产品生产经营者和社会公众提高农产品质量安全意识", false⟩
theorem rule_712c51b3bf79_9 (xs : List Entry) :
    review check_712c51b3bf79_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_712c51b3bf79_9 x :=
  witness _ _
example : tests check_712c51b3bf79_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第十七条（节选）　县级以上地方人民政府应当对盐碱地综合利用给予政策扶持、资金支持。
县级以上职责
-/
def check_712c51b3bf79_17 : Rule := ⟨.countyUp, "县级以上地方人民政府", "对盐碱地综合利用给予政策扶持、资金支持", false⟩
theorem rule_712c51b3bf79_17 (xs : List Entry) :
    review check_712c51b3bf79_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_712c51b3bf79_17 x :=
  witness _ _
example : tests check_712c51b3bf79_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第三十一条（节选）　县级以上地方人民政府及其农业农村、市场监管等部门应当加强农产品品牌建设，发展区域公用品牌，支持绿色、有机、名特优新、地理标志农产品生产，实施分等分级，推动实现品牌农产品优质优价。
县级以上职责
-/
def check_712c51b3bf79_31 : Rule := ⟨.countyUp, "县级以上地方人民政府及其农业农村、市场监管等部门", "加强农产品品牌建设，发展区域公用品牌，支持绿色、有机、名特优新、地理标志农产品生产，实施分等分级，推动实现品牌农产品优质优价", false⟩
theorem rule_712c51b3bf79_31 (xs : List Entry) :
    review check_712c51b3bf79_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_712c51b3bf79_31 x :=
  witness _ _
example : tests check_712c51b3bf79_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第三十七条（节选）　任何单位和个人不得冒用他人名义开具承诺达标合格证。
普遍禁止
-/
def check_712c51b3bf79_37 : Rule := ⟨.publicActors, "任何单位和个人", "冒用他人名义开具承诺达标合格证", true⟩
theorem rule_712c51b3bf79_37 (xs : List Entry) :
    review check_712c51b3bf79_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_712c51b3bf79_37 x :=
  witness _ _
example : tests check_712c51b3bf79_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第三十八条（节选）　地方各级人民政府以及农业农村、市场监管等部门应当指导农产品生产经营者开具、查验承诺达标合格证，推动承诺达标合格证在农产品生产经营中规范使用。
各级职责
-/
def check_712c51b3bf79_38 : Rule := ⟨.localLevels, "地方各级人民政府以及农业农村、市场监管等部门", "指导农产品生产经营者开具、查验承诺达标合格证，推动承诺达标合格证在农产品生产经营中规范使用", false⟩
theorem rule_712c51b3bf79_38 (xs : List Entry) :
    review check_712c51b3bf79_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_712c51b3bf79_38 x :=
  witness _ _
example : tests check_712c51b3bf79_38 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第七条（节选）　县级以上地方人民政府应当发挥财政资金的引导作用，采取先养后补、以奖代补等多种资金补助方式支持农村公路建设、养护。
县级以上职责
-/
def check_d1053381eeca_7 : Rule := ⟨.countyUp, "县级以上地方人民政府", "发挥财政资金的引导作用，采取先养后补、以奖代补等多种资金补助方式支持农村公路建设、养护", false⟩
theorem rule_d1053381eeca_7 (xs : List Entry) :
    review check_d1053381eeca_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d1053381eeca_7 x :=
  witness _ _
example : tests check_d1053381eeca_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第八条（节选）　县级以上地方人民政府应当对革命老区、经济薄弱地区、交通欠发达地区农村公路建设、养护资金予以重点支持。
县级以上职责
-/
def check_d1053381eeca_8 : Rule := ⟨.countyUp, "县级以上地方人民政府", "对革命老区、经济薄弱地区、交通欠发达地区农村公路建设、养护资金予以重点支持", false⟩
theorem rule_d1053381eeca_8 (xs : List Entry) :
    review check_d1053381eeca_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d1053381eeca_8 x :=
  witness _ _
example : tests check_d1053381eeca_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第四十三条（节选）　县级以上地方人民政府应当制定相关政策措施，扶持农村公路运营。
县级以上职责
-/
def check_d1053381eeca_43 : Rule := ⟨.countyUp, "县级以上地方人民政府", "制定相关政策措施，扶持农村公路运营", false⟩
theorem rule_d1053381eeca_43 (xs : List Entry) :
    review check_d1053381eeca_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d1053381eeca_43 x :=
  witness _ _
example : tests check_d1053381eeca_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第四十八条（节选）　县级以上地方人民政府交通运输、文化和旅游、气象等部门应当将农村公路名称、编号以及桥梁限载等信息、中断交通的养护施工信息、景区景点信息、气象信息等依法向社会公开。
县级以上职责
-/
def check_d1053381eeca_48 : Rule := ⟨.countyUp, "县级以上地方人民政府交通运输、文化和旅游、气象等部门", "将农村公路名称、编号以及桥梁限载等信息、中断交通的养护施工信息、景区景点信息、气象信息等依法向社会公开", false⟩
theorem rule_d1053381eeca_48 (xs : List Entry) :
    review check_d1053381eeca_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d1053381eeca_48 x :=
  witness _ _
example : tests check_d1053381eeca_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第三条（节选）　任何组织和个人不得剥夺和非法限制农村集体经济组织成员依法承包土地的权利。
普遍禁止
-/
def check_39d80c234802_3 : Rule := ⟨.publicActors, "任何组织和个人", "剥夺和非法限制农村集体经济组织成员依法承包土地的权利", true⟩
theorem rule_39d80c234802_3 (xs : List Entry) :
    review check_39d80c234802_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39d80c234802_3 x :=
  witness _ _
example : tests check_39d80c234802_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第二十九条（节选）　县级以上地方人民政府及其有关部门应当采取地表水源替代、节水等措施，逐步削减地下水超采区地下水灌溉取水量。
县级以上职责
-/
def check_f9e081984c0b_29 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "采取地表水源替代、节水等措施，逐步削减地下水超采区地下水灌溉取水量", false⟩
theorem rule_f9e081984c0b_29 (xs : List Entry) :
    review check_f9e081984c0b_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9e081984c0b_29 x :=
  witness _ _
example : tests check_f9e081984c0b_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第三十八条（节选）　任何单位和个人不得擅自移动、损毁地理界标或者警示标志。
普遍禁止
-/
def check_f9e081984c0b_38 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁地理界标或者警示标志", true⟩
theorem rule_f9e081984c0b_38 (xs : List Entry) :
    review check_f9e081984c0b_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9e081984c0b_38 x :=
  witness _ _
example : tests check_f9e081984c0b_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第四十七条（节选）　县级以上地方人民政府应当多渠道筹措农村水利工程建设和管理资金，在国有土地出让收入中按照规定提取资金，足额用于农村水利工程建设和管理。
县级以上职责
-/
def check_f9e081984c0b_47 : Rule := ⟨.countyUp, "县级以上地方人民政府", "多渠道筹措农村水利工程建设和管理资金，在国有土地出让收入中按照规定提取资金，足额用于农村水利工程建设和管理", false⟩
theorem rule_f9e081984c0b_47 (xs : List Entry) :
    review check_f9e081984c0b_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9e081984c0b_47 x :=
  witness _ _
example : tests check_f9e081984c0b_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第五条（节选）　县级以上地方人民政府应当加强对本行政区域内农村集体资产管理工作的领导，明确管理部门职责，建立健全监督指导制度。
县级以上职责
-/
def check_59d375b99fa9_5 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强对本行政区域内农村集体资产管理工作的领导，明确管理部门职责，建立健全监督指导制度", false⟩
theorem rule_59d375b99fa9_5 (xs : List Entry) :
    review check_59d375b99fa9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59d375b99fa9_5 x :=
  witness _ _
example : tests check_59d375b99fa9_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第四条（节选）　任何单位和个人不得侵犯农民专业合作社及其成员的合法权益。
普遍禁止
-/
def check_fdf7ffda665f_4 : Rule := ⟨.publicActors, "任何单位和个人", "侵犯农民专业合作社及其成员的合法权益", true⟩
theorem rule_fdf7ffda665f_4 (xs : List Entry) :
    review check_fdf7ffda665f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fdf7ffda665f_4 x :=
  witness _ _
example : tests check_fdf7ffda665f_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第七条（节选）　县级以上地方人民政府应当建立医疗保障工作部门协同机制，加强统筹协调，研究解决重大问题，促进医保、医疗、医药协同发展和治理。
县级以上职责
-/
def check_270edf5e71bd_7 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立医疗保障工作部门协同机制，加强统筹协调，研究解决重大问题，促进医保、医疗、医药协同发展和治理", false⟩
theorem rule_270edf5e71bd_7 (xs : List Entry) :
    review check_270edf5e71bd_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_270edf5e71bd_7 x :=
  witness _ _
example : tests check_270edf5e71bd_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第十七条（节选）　地方各级人民政府应当在历史文化名城、名镇和历史文化保护区保护规划中，确定需要保护的文物保护单位以外的具有历史、科学、艺术价值的建筑物、构筑物及其他设施。
各级职责
-/
def check_2890a8c09f0c_17 : Rule := ⟨.localLevels, "地方各级人民政府", "在历史文化名城、名镇和历史文化保护区保护规划中，确定需要保护的文物保护单位以外的具有历史、科学、艺术价值的建筑物、构筑物及其他设施", false⟩
theorem rule_2890a8c09f0c_17 (xs : List Entry) :
    review check_2890a8c09f0c_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2890a8c09f0c_17 x :=
  witness _ _
example : tests check_2890a8c09f0c_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第十六条（节选）　乡镇人民政府、街道办事处应当将家庭暴力预防、排查、处置工作纳入基层社会治理和网格化服务管理内容，增强网格员发现处置家庭暴力、家庭纠纷、保护妇女儿童的意识和能力，通过网格走访、巡查等方式，及时排查上报家庭暴力隐患。
乡镇和街道职责
-/
def check_dd8c7fba045f_16 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将家庭暴力预防、排查、处置工作纳入基层社会治理和网格化服务管理内容，增强网格员发现处置家庭暴力、家庭纠纷、保护妇女儿童的意识和能力，通过网格走访、巡查等方式，及时排查上报家庭暴力隐患", false⟩
theorem rule_dd8c7fba045f_16 (xs : List Entry) :
    review check_dd8c7fba045f_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dd8c7fba045f_16 x :=
  witness _ _
example : tests check_dd8c7fba045f_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第四十六条（节选）　任何组织或者个人都不得以任何方式干预选民或者代表自由行使选举权。
普遍禁止
-/
def check_85a0262c198f_46 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民或者代表自由行使选举权", true⟩
theorem rule_85a0262c198f_46 (xs : List Entry) :
    review check_85a0262c198f_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85a0262c198f_46 x :=
  witness _ _
example : tests check_85a0262c198f_46 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省哲学社会科学促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c2bb9e721bf
原文节选
第十一条（节选）　县级以上地方人民政府和哲学社会科学机构应当为哲学社会科学研究人员开展学术研究提供工作便利，发挥其研究专长，为其合理、畅通、有序流动创造环境和条件。
县级以上职责
-/
def check_2d0a2d9c3018_11 : Rule := ⟨.countyUp, "县级以上地方人民政府和哲学社会科学机构", "为哲学社会科学研究人员开展学术研究提供工作便利，发挥其研究专长，为其合理、畅通、有序流动创造环境和条件", false⟩
theorem rule_2d0a2d9c3018_11 (xs : List Entry) :
    review check_2d0a2d9c3018_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d0a2d9c3018_11 x :=
  witness _ _
example : tests check_2d0a2d9c3018_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第四条（节选）　县级以上地方人民政府应当组织、协调、督促有关部门依法履行固体废物污染环境防治监督管理职责，建立固体废物污染环境防治协同监督管理机制，研究、协调、解决固体废物污染环境防治工作中的重大问题和事项。
县级以上职责
-/
def check_b3896a6eb331_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "组织、协调、督促有关部门依法履行固体废物污染环境防治监督管理职责，建立固体废物污染环境防治协同监督管理机制，研究、协调、解决固体废物污染环境防治工作中的重大问题和事项", false⟩
theorem rule_b3896a6eb331_4 (xs : List Entry) :
    review check_b3896a6eb331_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3896a6eb331_4 x :=
  witness _ _
example : tests check_b3896a6eb331_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第十一条（节选）　县级以上地方人民政府以及有关部门应当研究制定政策措施，支持和引导产生、收集、贮存、运输、利用、处置固体废物的单位和其他生产经营者采用相关地方标准、团体标准。
县级以上职责
-/
def check_b3896a6eb331_11 : Rule := ⟨.countyUp, "县级以上地方人民政府以及有关部门", "研究制定政策措施，支持和引导产生、收集、贮存、运输、利用、处置固体废物的单位和其他生产经营者采用相关地方标准、团体标准", false⟩
theorem rule_b3896a6eb331_11 (xs : List Entry) :
    review check_b3896a6eb331_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3896a6eb331_11 x :=
  witness _ _
example : tests check_b3896a6eb331_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第二十六条（节选）　县级以上地方人民政府应当加快建立健全分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，加强和统筹生活垃圾分类管理能力建设，实现生活垃圾分类制度有效覆盖。
县级以上职责
-/
def check_b3896a6eb331_26 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加快建立健全分类投放、分类收集、分类运输、分类处理的生活垃圾管理系统，加强和统筹生活垃圾分类管理能力建设，实现生活垃圾分类制度有效覆盖", false⟩
theorem rule_b3896a6eb331_26 (xs : List Entry) :
    review check_b3896a6eb331_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3896a6eb331_26 x :=
  witness _ _
example : tests check_b3896a6eb331_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第四十四条（节选）　县级以上地方人民政府及其有关部门应当保障建筑垃圾转运、处理、处置等设施、场所用地。
县级以上职责
-/
def check_b3896a6eb331_44 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "保障建筑垃圾转运、处理、处置等设施、场所用地", false⟩
theorem rule_b3896a6eb331_44 (xs : List Entry) :
    review check_b3896a6eb331_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3896a6eb331_44 x :=
  witness _ _
example : tests check_b3896a6eb331_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第五十三条（节选）　县级以上地方人民政府应当统筹安排秸秆机械化还田和离田收储利用。
县级以上职责
-/
def check_b3896a6eb331_53 : Rule := ⟨.countyUp, "县级以上地方人民政府", "统筹安排秸秆机械化还田和离田收储利用", false⟩
theorem rule_b3896a6eb331_53 (xs : List Entry) :
    review check_b3896a6eb331_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3896a6eb331_53 x :=
  witness _ _
example : tests check_b3896a6eb331_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee4c8e9202ce
原文节选
第十一条（节选）　居民委员会、村民委员会应当将国防教育纳入社区、农村精神文明建设的内容，做好国防教育工作。
村居委员会职责
-/
def check_3954124550da_11 : Rule := ⟨.committees, "居民委员会、村民委员会", "将国防教育纳入社区、农村精神文明建设的内容，做好国防教育工作", false⟩
theorem rule_3954124550da_11 (xs : List Entry) :
    review check_3954124550da_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3954124550da_11 x :=
  witness _ _
example : tests check_3954124550da_11 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第二十条（节选）　县级以上地方人民政府应当建立耕地占补平衡项目库，确保本行政区域内耕地占补平衡。
县级以上职责
-/
def check_9ab3ca9b6267_20 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立耕地占补平衡项目库，确保本行政区域内耕地占补平衡", false⟩
theorem rule_9ab3ca9b6267_20 (xs : List Entry) :
    review check_9ab3ca9b6267_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9ab3ca9b6267_20 x :=
  witness _ _
example : tests check_9ab3ca9b6267_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第四十一条（节选）　县级以上地方人民政府应当按照即征即保、应保尽保、分类施保、逐步提高的原则，将被征地农民纳入相应的养老等社会保障体系。
县级以上职责
-/
def check_9ab3ca9b6267_41 : Rule := ⟨.countyUp, "县级以上地方人民政府", "按照即征即保、应保尽保、分类施保、逐步提高的原则，将被征地农民纳入相应的养老等社会保障体系", false⟩
theorem rule_9ab3ca9b6267_41 (xs : List Entry) :
    review check_9ab3ca9b6267_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9ab3ca9b6267_41 x :=
  witness _ _
example : tests check_9ab3ca9b6267_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第四十条（节选）　县级以上地方人民政府以及生态环境、农业农村、林业等主管部门应当加强农药、肥料等农业投入品使用指导和技术服务，鼓励和引导农业生产经营者等有关单位和个人合理使用农药、肥料等农业投入品，防止地下水污染。
县级以上职责
-/
def check_3aa230e66e8c_40 : Rule := ⟨.countyUp, "县级以上地方人民政府以及生态环境、农业农村、林业等主管部门", "加强农药、肥料等农业投入品使用指导和技术服务，鼓励和引导农业生产经营者等有关单位和个人合理使用农药、肥料等农业投入品，防止地下水污染", false⟩
theorem rule_3aa230e66e8c_40 (xs : List Entry) :
    review check_3aa230e66e8c_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3aa230e66e8c_40 x :=
  witness _ _
example : tests check_3aa230e66e8c_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第九条（节选）　任何单位和个人不得要求地方志工作机构和编纂人员在地方志中作虚假记述。
普遍禁止
-/
def check_d1b8ff1eb0d5_9 : Rule := ⟨.publicActors, "任何单位和个人", "要求地方志工作机构和编纂人员在地方志中作虚假记述", true⟩
theorem rule_d1b8ff1eb0d5_9 (xs : List Entry) :
    review check_d1b8ff1eb0d5_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d1b8ff1eb0d5_9 x :=
  witness _ _
example : tests check_d1b8ff1eb0d5_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第三十八条（节选）　任何组织和个人不得未经依法许可或者违反国家金融管理规定，擅自从事金融业务活动。
普遍禁止
-/
def check_76758f2bcbd7_38 : Rule := ⟨.publicActors, "任何组织和个人", "未经依法许可或者违反国家金融管理规定，擅自从事金融业务活动", true⟩
theorem rule_76758f2bcbd7_38 (xs : List Entry) :
    review check_76758f2bcbd7_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76758f2bcbd7_38 x :=
  witness _ _
example : tests check_76758f2bcbd7_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第三十九条（节选）　县级以上地方人民政府应当组织、协调、督促有关部门依法落实本行政区域内非法金融活动的监测、调查、处置等职责，做好教育引导和维护稳定等工作。
县级以上职责
-/
def check_76758f2bcbd7_39 : Rule := ⟨.countyUp, "县级以上地方人民政府", "组织、协调、督促有关部门依法落实本行政区域内非法金融活动的监测、调查、处置等职责，做好教育引导和维护稳定等工作", false⟩
theorem rule_76758f2bcbd7_39 (xs : List Entry) :
    review check_76758f2bcbd7_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76758f2bcbd7_39 x :=
  witness _ _
example : tests check_76758f2bcbd7_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第十一条（节选）　任何单位和个人不得侵占、损毁、非法移动地质环境监测和保护设施及标志。
普遍禁止
-/
def check_e47db444bd04_11 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、损毁、非法移动地质环境监测和保护设施及标志", true⟩
theorem rule_e47db444bd04_11 (xs : List Entry) :
    review check_e47db444bd04_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e47db444bd04_11 x :=
  witness _ _
example : tests check_e47db444bd04_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第十七条（节选）　县级以上地方人民政府自然资源主管部门应当对采矿权人履行矿山地质环境恢复和治理义务的情况进行监督检查。
县级以上职责
-/
def check_e47db444bd04_17 : Rule := ⟨.countyUp, "县级以上地方人民政府自然资源主管部门", "对采矿权人履行矿山地质环境恢复和治理义务的情况进行监督检查", false⟩
theorem rule_e47db444bd04_17 (xs : List Entry) :
    review check_e47db444bd04_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e47db444bd04_17 x :=
  witness _ _
example : tests check_e47db444bd04_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第十九条（节选）　县级以上地方人民政府应当采取措施，鼓励单位和个人对废弃矿山的地质环境进行恢复和治理。
县级以上职责
-/
def check_e47db444bd04_19 : Rule := ⟨.countyUp, "县级以上地方人民政府", "采取措施，鼓励单位和个人对废弃矿山的地质环境进行恢复和治理", false⟩
theorem rule_e47db444bd04_19 (xs : List Entry) :
    review check_e47db444bd04_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e47db444bd04_19 x :=
  witness _ _
example : tests check_e47db444bd04_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第三十六条（节选）　任何单位和个人不得擅自发布地质灾害预报预警。
普遍禁止
-/
def check_e47db444bd04_36 : Rule := ⟨.publicActors, "任何单位和个人", "擅自发布地质灾害预报预警", true⟩
theorem rule_e47db444bd04_36 (xs : List Entry) :
    review check_e47db444bd04_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e47db444bd04_36 x :=
  witness _ _
example : tests check_e47db444bd04_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第十九条（节选）　县级以上地方人民政府应当采取控制重点水污染物排放总量等措施，确保饮用水源地水质不低于国家规定的标准。
县级以上职责
-/
def check_447d787a3cf1_19 : Rule := ⟨.countyUp, "县级以上地方人民政府", "采取控制重点水污染物排放总量等措施，确保饮用水源地水质不低于国家规定的标准", false⟩
theorem rule_447d787a3cf1_19 (xs : List Entry) :
    review check_447d787a3cf1_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_447d787a3cf1_19 x :=
  witness _ _
example : tests check_447d787a3cf1_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第二十五条（节选）　任何单位和个人不得违反城乡规划进行建设。
普遍禁止
-/
def check_29cc7912d1b1_25 : Rule := ⟨.publicActors, "任何单位和个人", "违反城乡规划进行建设", true⟩
theorem rule_29cc7912d1b1_25 (xs : List Entry) :
    review check_29cc7912d1b1_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29cc7912d1b1_25 x :=
  witness _ _
example : tests check_29cc7912d1b1_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第六条（节选）　任何单位和个人都应当自觉维护市容和环境卫生，尊重市容环卫工作人员及其劳动。
普遍义务
-/
def check_1761c1f1f33c_6 : Rule := ⟨.publicActors, "任何单位和个人都", "自觉维护市容和环境卫生，尊重市容环卫工作人员及其劳动", false⟩
theorem rule_1761c1f1f33c_6 (xs : List Entry) :
    review check_1761c1f1f33c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1761c1f1f33c_6 x :=
  witness _ _
example : tests check_1761c1f1f33c_6 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第四十八条（节选）　居（村）民委员会应当推动将垃圾分类相关内容纳入居（村）民公约，动员、引导居（村）民积极参与垃圾分类，共同维护美丽宜居家园。
村居委员会职责
-/
def check_1761c1f1f33c_48 : Rule := ⟨.committees, "居（村）民委员会", "推动将垃圾分类相关内容纳入居（村）民公约，动员、引导居（村）民积极参与垃圾分类，共同维护美丽宜居家园", false⟩
theorem rule_1761c1f1f33c_48 (xs : List Entry) :
    review check_1761c1f1f33c_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1761c1f1f33c_48 x :=
  witness _ _
example : tests check_1761c1f1f33c_48 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省基层卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018928ed0c49496a
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当在职责范围内做好基层卫生相关工作，支持基层医疗卫生机构提供基层卫生服务。
乡镇和街道职责
-/
def check_cbe0ac9e59a3_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在职责范围内做好基层卫生相关工作，支持基层医疗卫生机构提供基层卫生服务", false⟩
theorem rule_cbe0ac9e59a3_5 (xs : List Entry) :
    review check_cbe0ac9e59a3_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cbe0ac9e59a3_5 x :=
  witness _ _
example : tests check_cbe0ac9e59a3_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第十七条（节选）　地方各级人民政府应当制定特殊政策，引导、鼓励农业生产经营组织和农业劳动者增加对基本农田的投入，并在地方财政、农业发展、育林、水利建设等各项农业专项基金中给予扶持。
各级职责
-/
def check_34af40edb745_17 : Rule := ⟨.localLevels, "地方各级人民政府", "制定特殊政策，引导、鼓励农业生产经营组织和农业劳动者增加对基本农田的投入，并在地方财政、农业发展、育林、水利建设等各项农业专项基金中给予扶持", false⟩
theorem rule_34af40edb745_17 (xs : List Entry) :
    review check_34af40edb745_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34af40edb745_17 x :=
  witness _ _
example : tests check_34af40edb745_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第十六条（节选）　县级以上地方人民政府应当将重点大气污染物排放总量控制指标和大气环境质量改善目标完成情况纳入对本级人民政府负有大气环境保护监督管理职责的部门及其负责人和下级人民政府及其负责人的考核内容，作为对其考核评价的重要依据。
县级以上职责
-/
def check_30fd59594ff7_16 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将重点大气污染物排放总量控制指标和大气环境质量改善目标完成情况纳入对本级人民政府负有大气环境保护监督管理职责的部门及其负责人和下级人民政府及其负责人的考核内容，作为对其考核评价的重要依据", false⟩
theorem rule_30fd59594ff7_16 (xs : List Entry) :
    review check_30fd59594ff7_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30fd59594ff7_16 x :=
  witness _ _
example : tests check_30fd59594ff7_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第二十五条（节选）　县级以上地方人民政府应当采取有利于燃煤总量削减的经济、技术政策和措施，改进能源结构，鼓励和支持清洁低碳能源的开发利用，引导企业开展清洁低碳能源替代。
县级以上职责
-/
def check_30fd59594ff7_25 : Rule := ⟨.countyUp, "县级以上地方人民政府", "采取有利于燃煤总量削减的经济、技术政策和措施，改进能源结构，鼓励和支持清洁低碳能源的开发利用，引导企业开展清洁低碳能源替代", false⟩
theorem rule_30fd59594ff7_25 (xs : List Entry) :
    review check_30fd59594ff7_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30fd59594ff7_25 x :=
  witness _ _
example : tests check_30fd59594ff7_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第三十九条（节选）　任何单位和个人不得擅自拆除、闲置或者更改油气回收装置。
普遍禁止
-/
def check_30fd59594ff7_39 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、闲置或者更改油气回收装置", true⟩
theorem rule_30fd59594ff7_39 (xs : List Entry) :
    review check_30fd59594ff7_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30fd59594ff7_39 x :=
  witness _ _
example : tests check_30fd59594ff7_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第七十条（节选）　县级以上地方人民政府应当将重污染天气响应纳入突发事件应急响应体系，按照国家要求制定和完善重污染天气应对预案，报上一级生态环境主管部门备案并向社会公布。
县级以上职责
-/
def check_30fd59594ff7_70 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将重污染天气响应纳入突发事件应急响应体系，按照国家要求制定和完善重污染天气应对预案，报上一级生态环境主管部门备案并向社会公布", false⟩
theorem rule_30fd59594ff7_70 (xs : List Entry) :
    review check_30fd59594ff7_70 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30fd59594ff7_70 x :=
  witness _ _
example : tests check_30fd59594ff7_70 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第四十一条（节选）　任何单位和个人不得截留、挤占和挪用见义勇为人员奖励和保护经费。
普遍禁止
-/
def check_2e4bcff4c1f2_41 : Rule := ⟨.publicActors, "任何单位和个人", "截留、挤占和挪用见义勇为人员奖励和保护经费", true⟩
theorem rule_2e4bcff4c1f2_41 (xs : List Entry) :
    review check_2e4bcff4c1f2_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2e4bcff4c1f2_41 x :=
  witness _ _
example : tests check_2e4bcff4c1f2_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第三条（节选）　地方各级人民政府应当重视和加强妇女权益保障工作。
各级职责
-/
def check_d09616cdb5f5_3 : Rule := ⟨.localLevels, "地方各级人民政府", "重视和加强妇女权益保障工作", false⟩
theorem rule_d09616cdb5f5_3 (xs : List Entry) :
    review check_d09616cdb5f5_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d09616cdb5f5_3 x :=
  witness _ _
example : tests check_d09616cdb5f5_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第十四条（节选）　地方各级人民政府应当支持妇女联合会的工作，发挥妇女联合会的作用。
各级职责
-/
def check_d09616cdb5f5_14 : Rule := ⟨.localLevels, "地方各级人民政府", "支持妇女联合会的工作，发挥妇女联合会的作用", false⟩
theorem rule_d09616cdb5f5_14 (xs : List Entry) :
    review check_d09616cdb5f5_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d09616cdb5f5_14 x :=
  witness _ _
example : tests check_d09616cdb5f5_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第四十一条（节选）　地方各级人民政府及民政、人力资源社会保障等有关部门应当采取必要措施，按照有关规定为困难妇女、老龄妇女、残疾妇女等提供生活帮扶、就业创业支持等关爱服务。
各级职责
-/
def check_d09616cdb5f5_41 : Rule := ⟨.localLevels, "地方各级人民政府及民政、人力资源社会保障等有关部门", "采取必要措施，按照有关规定为困难妇女、老龄妇女、残疾妇女等提供生活帮扶、就业创业支持等关爱服务", false⟩
theorem rule_d09616cdb5f5_41 (xs : List Entry) :
    review check_d09616cdb5f5_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d09616cdb5f5_41 x :=
  witness _ _
example : tests check_d09616cdb5f5_41 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第四十七条（节选）　任何组织或者个人不得干涉妇女结婚、离婚自由。
普遍禁止
-/
def check_d09616cdb5f5_47 : Rule := ⟨.publicActors, "任何组织或者个人", "干涉妇女结婚、离婚自由", true⟩
theorem rule_d09616cdb5f5_47 (xs : List Entry) :
    review check_d09616cdb5f5_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d09616cdb5f5_47 x :=
  witness _ _
example : tests check_d09616cdb5f5_47 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第七条（节选）　县级以上地方人民政府应当组织制定有关部门安全生产工作职责任务清单，将履行安全生产工作职责情况纳入年度综合考核内容。
县级以上职责
-/
def check_003a0d56f5bc_7 : Rule := ⟨.countyUp, "县级以上地方人民政府", "组织制定有关部门安全生产工作职责任务清单，将履行安全生产工作职责情况纳入年度综合考核内容", false⟩
theorem rule_003a0d56f5bc_7 (xs : List Entry) :
    review check_003a0d56f5bc_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_003a0d56f5bc_7 x :=
  witness _ _
example : tests check_003a0d56f5bc_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第八条（节选）　地方各级人民政府应当制定主要负责人、分管安全生产的负责人和其他负责人年度安全生产重点工作任务清单，将履行安全生产工作职责情况纳入年度述职内容，并定期组织安全生产教育和培训。
各级职责
-/
def check_003a0d56f5bc_8 : Rule := ⟨.localLevels, "地方各级人民政府", "制定主要负责人、分管安全生产的负责人和其他负责人年度安全生产重点工作任务清单，将履行安全生产工作职责情况纳入年度述职内容，并定期组织安全生产教育和培训", false⟩
theorem rule_003a0d56f5bc_8 (xs : List Entry) :
    review check_003a0d56f5bc_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_003a0d56f5bc_8 x :=
  witness _ _
example : tests check_003a0d56f5bc_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第四十四条（节选）　乡镇人民政府、街道办事处应当将安全生产管理相关工作纳入网格化服务管理范围。
乡镇和街道职责
-/
def check_003a0d56f5bc_44 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将安全生产管理相关工作纳入网格化服务管理范围", false⟩
theorem rule_003a0d56f5bc_44 (xs : List Entry) :
    review check_003a0d56f5bc_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_003a0d56f5bc_44 x :=
  witness _ _
example : tests check_003a0d56f5bc_44 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第五十三条（节选）　县级以上地方人民政府及其有关部门应当统筹推进安全生产信息化建设，通过省大数据共享交换平台汇聚相关行业、领域安全生产的基础信息，实现部门之间信息共享、互联互通，提升安全生产监督管理的数字化水平。
县级以上职责
-/
def check_003a0d56f5bc_53 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "统筹推进安全生产信息化建设，通过省大数据共享交换平台汇聚相关行业、领域安全生产的基础信息，实现部门之间信息共享、互联互通，提升安全生产监督管理的数字化水平", false⟩
theorem rule_003a0d56f5bc_53 (xs : List Entry) :
    review check_003a0d56f5bc_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_003a0d56f5bc_53 x :=
  witness _ _
example : tests check_003a0d56f5bc_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第三十七条（节选）　任何组织和个人不得散发、销售非法进境或者擅自印刷的宗教类出版物及印刷品。
普遍禁止
-/
def check_35d9f85b351c_37 : Rule := ⟨.publicActors, "任何组织和个人", "散发、销售非法进境或者擅自印刷的宗教类出版物及印刷品", true⟩
theorem rule_35d9f85b351c_37 (xs : List Entry) :
    review check_35d9f85b351c_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35d9f85b351c_37 x :=
  witness _ _
example : tests check_35d9f85b351c_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第三条（节选）　地方各级人民政府应当按照国家规定建立义务教育经费保障机制。
各级职责
-/
def check_d8eb20f487d2_3 : Rule := ⟨.localLevels, "地方各级人民政府", "按照国家规定建立义务教育经费保障机制", false⟩
theorem rule_d8eb20f487d2_3 (xs : List Entry) :
    review check_d8eb20f487d2_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8eb20f487d2_3 x :=
  witness _ _
example : tests check_d8eb20f487d2_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照规定的职责，做好义务教育实施工作。
乡镇和街道职责
-/
def check_d8eb20f487d2_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定的职责，做好义务教育实施工作", false⟩
theorem rule_d8eb20f487d2_5 (xs : List Entry) :
    review check_d8eb20f487d2_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8eb20f487d2_5 x :=
  witness _ _
example : tests check_d8eb20f487d2_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第二十九条（节选）　县级以上地方人民政府教育行政部门应当加强对校长的培训，定期对校长进行考核，提高校长办学、管理能力。
县级以上职责
-/
def check_d8eb20f487d2_29 : Rule := ⟨.countyUp, "县级以上地方人民政府教育行政部门", "加强对校长的培训，定期对校长进行考核，提高校长办学、管理能力", false⟩
theorem rule_d8eb20f487d2_29 (xs : List Entry) :
    review check_d8eb20f487d2_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8eb20f487d2_29 x :=
  witness _ _
example : tests check_d8eb20f487d2_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第三十三条（节选）　任何单位和个人不得要求学校增加国家规定之外的教育教学内容。
普遍禁止
-/
def check_d8eb20f487d2_33 : Rule := ⟨.publicActors, "任何单位和个人", "要求学校增加国家规定之外的教育教学内容", true⟩
theorem rule_d8eb20f487d2_33 (xs : List Entry) :
    review check_d8eb20f487d2_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8eb20f487d2_33 x :=
  witness _ _
example : tests check_d8eb20f487d2_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第三十七条（节选）　任何组织和个人不得以任何形式组织或者变相组织学校、学生购买教辅材料。
普遍禁止
-/
def check_d8eb20f487d2_37 : Rule := ⟨.publicActors, "任何组织和个人", "以任何形式组织或者变相组织学校、学生购买教辅材料", true⟩
theorem rule_d8eb20f487d2_37 (xs : List Entry) :
    review check_d8eb20f487d2_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8eb20f487d2_37 x :=
  witness _ _
example : tests check_d8eb20f487d2_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第三十九条（节选）　县级以上地方人民政府应当将上级人民政府义务教育转移支付资金专款专用。
县级以上职责
-/
def check_d8eb20f487d2_39 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将上级人民政府义务教育转移支付资金专款专用", false⟩
theorem rule_d8eb20f487d2_39 (xs : List Entry) :
    review check_d8eb20f487d2_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d8eb20f487d2_39 x :=
  witness _ _
example : tests check_d8eb20f487d2_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第二条（节选）　县级以上地方人民政府应当将人民防空建设纳入本行政区域国民经济和社会发展规划。
县级以上职责
-/
def check_51d89eaec1fd_2 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将人民防空建设纳入本行政区域国民经济和社会发展规划", false⟩
theorem rule_51d89eaec1fd_2 (xs : List Entry) :
    review check_51d89eaec1fd_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_51d89eaec1fd_2 x :=
  witness _ _
example : tests check_51d89eaec1fd_2 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3ca799d3ba4
原文节选
第七条（节选）　县级以上地方人民政府、行业主管部门应当根据国家和省有关规定，做好本地区、本行业重要目标防护工作的分级指导和组织实施。
县级以上职责
-/
def check_51d89eaec1fd_7 : Rule := ⟨.countyUp, "县级以上地方人民政府、行业主管部门", "根据国家和省有关规定，做好本地区、本行业重要目标防护工作的分级指导和组织实施", false⟩
theorem rule_51d89eaec1fd_7 (xs : List Entry) :
    review check_51d89eaec1fd_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_51d89eaec1fd_7 x :=
  witness _ _
example : tests check_51d89eaec1fd_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第二十七条（节选）　县级以上地方人民政府应当将基层公益性农业技术推广体系健全率纳入农业现代化指标考核体系，与现代农业建设统筹推进。
县级以上职责
-/
def check_ca67efd60384_27 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将基层公益性农业技术推广体系健全率纳入农业现代化指标考核体系，与现代农业建设统筹推进", false⟩
theorem rule_ca67efd60384_27 (xs : List Entry) :
    review check_ca67efd60384_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca67efd60384_27 x :=
  witness _ _
example : tests check_ca67efd60384_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128432296029b
原文节选
第十一条（节选）　任何组织和个人不得侵犯他人商业秘密。
普遍禁止
-/
def check_25d9b6c42f86_11 : Rule := ⟨.publicActors, "任何组织和个人", "侵犯他人商业秘密", true⟩
theorem rule_25d9b6c42f86_11 (xs : List Entry) :
    review check_25d9b6c42f86_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_25d9b6c42f86_11 x :=
  witness _ _
example : tests check_25d9b6c42f86_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文节选
第三条（节选）　地方各级人民政府应当加强对国家通用语言文字工作的领导，将推广普通话、推行规范汉字作为爱国主义教育和精神文明建设的重要内容。
各级职责
-/
def check_19eec91bc319_3 : Rule := ⟨.localLevels, "地方各级人民政府", "加强对国家通用语言文字工作的领导，将推广普通话、推行规范汉字作为爱国主义教育和精神文明建设的重要内容", false⟩
theorem rule_19eec91bc319_3 (xs : List Entry) :
    review check_19eec91bc319_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_19eec91bc319_3 x :=
  witness _ _
example : tests check_19eec91bc319_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第四条（节选）　县级以上地方人民政府应当将产业工人队伍建设改革纳入国民经济和社会发展规划，明确有关部门和单位的职责，保障改革任务落实。
县级以上职责
-/
def check_7c677d2a6b44_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将产业工人队伍建设改革纳入国民经济和社会发展规划，明确有关部门和单位的职责，保障改革任务落实", false⟩
theorem rule_7c677d2a6b44_4 (xs : List Entry) :
    review check_7c677d2a6b44_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c677d2a6b44_4 x :=
  witness _ _
example : tests check_7c677d2a6b44_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第六条（节选）　地方各级人民政府应当鼓励海外各类学有专长人员来本省工作。
各级职责
-/
def check_1b8f62231854_6 : Rule := ⟨.localLevels, "地方各级人民政府", "鼓励海外各类学有专长人员来本省工作", false⟩
theorem rule_1b8f62231854_6 (xs : List Entry) :
    review check_1b8f62231854_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1b8f62231854_6 x :=
  witness _ _
example : tests check_1b8f62231854_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第十二条（节选）　县级以上地方各级人民政府应当根据教育事业发展的需要，全面规划和建设好师范院校、教师进修院校，增加对师范教育的投入，改善办学条件，使其达到国家规定的办学标准。
县级以上职责
-/
def check_59e9445b233c_12 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "根据教育事业发展的需要，全面规划和建设好师范院校、教师进修院校，增加对师范教育的投入，改善办学条件，使其达到国家规定的办学标准", false⟩
theorem rule_59e9445b233c_12 (xs : List Entry) :
    review check_59e9445b233c_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59e9445b233c_12 x :=
  witness _ _
example : tests check_59e9445b233c_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第三十一条（节选）　任何组织和个人不得损毁、丢失、隐匿、涂改或者伪造村务档案。
普遍禁止
-/
def check_390bd60ff713_31 : Rule := ⟨.publicActors, "任何组织和个人", "损毁、丢失、隐匿、涂改或者伪造村务档案", true⟩
theorem rule_390bd60ff713_31 (xs : List Entry) :
    review check_390bd60ff713_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_390bd60ff713_31 x :=
  witness _ _
example : tests check_390bd60ff713_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第三十三条（节选）　地方各级人民政府应当建立健全整治形式主义为基层减负长效机制，严格实施村工作事项准入管理。
各级职责
-/
def check_390bd60ff713_33 : Rule := ⟨.localLevels, "地方各级人民政府", "建立健全整治形式主义为基层减负长效机制，严格实施村工作事项准入管理", false⟩
theorem rule_390bd60ff713_33 (xs : List Entry) :
    review check_390bd60ff713_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_390bd60ff713_33 x :=
  witness _ _
example : tests check_390bd60ff713_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee47ffbc01ac
原文节选
第三十四条（节选）　县级以上地方人民政府应当对村级综合服务设施建设给予支持。
县级以上职责
-/
def check_390bd60ff713_34 : Rule := ⟨.countyUp, "县级以上地方人民政府", "对村级综合服务设施建设给予支持", false⟩
theorem rule_390bd60ff713_34 (xs : List Entry) :
    review check_390bd60ff713_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_390bd60ff713_34 x :=
  witness _ _
example : tests check_390bd60ff713_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第五条（节选）　地方各级人民政府应当将森林资源管理所需经费列入财政预算。
各级职责
-/
def check_00d744c7fbe9_5 : Rule := ⟨.localLevels, "地方各级人民政府", "将森林资源管理所需经费列入财政预算", false⟩
theorem rule_00d744c7fbe9_5 (xs : List Entry) :
    review check_00d744c7fbe9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_00d744c7fbe9_5 x :=
  witness _ _
example : tests check_00d744c7fbe9_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第二十六条（节选）　地方各级人民政府和应急管理、林业、公安等部门应当按照森林防火法律、法规和规章的规定，做好森林火灾的预防、扑救和处置工作。
各级职责
-/
def check_00d744c7fbe9_26 : Rule := ⟨.localLevels, "地方各级人民政府和应急管理、林业、公安等部门", "按照森林防火法律、法规和规章的规定，做好森林火灾的预防、扑救和处置工作", false⟩
theorem rule_00d744c7fbe9_26 (xs : List Entry) :
    review check_00d744c7fbe9_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_00d744c7fbe9_26 x :=
  witness _ _
example : tests check_00d744c7fbe9_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第七条（节选）　各级人民政府及有关部门应当采取多种形式，加强对婚前医学检查必要性的宣传。
各级职责
-/
def check_74545fd0383b_7 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "采取多种形式，加强对婚前医学检查必要性的宣传", false⟩
theorem rule_74545fd0383b_7 (xs : List Entry) :
    review check_74545fd0383b_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_74545fd0383b_7 x :=
  witness _ _
example : tests check_74545fd0383b_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第十六条（节选）　县级以上地方人民政府应当将家庭教育指导服务纳入城乡公共服务体系。
县级以上职责
-/
def check_fe8beeab724c_16 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将家庭教育指导服务纳入城乡公共服务体系", false⟩
theorem rule_fe8beeab724c_16 (xs : List Entry) :
    review check_fe8beeab724c_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe8beeab724c_16 x :=
  witness _ _
example : tests check_fe8beeab724c_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3cb7c573bb5
原文节选
第二十五条（节选）　乡镇人民政府、街道办事处应当将家庭教育指导服务纳入社区教育工作内容。
乡镇和街道职责
-/
def check_fe8beeab724c_25 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将家庭教育指导服务纳入社区教育工作内容", false⟩
theorem rule_fe8beeab724c_25 (xs : List Entry) :
    review check_fe8beeab724c_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fe8beeab724c_25 x :=
  witness _ _
example : tests check_fe8beeab724c_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当在职责范围内，做好就业创业政策宣传和落实、就业失业登记和统计、岗位信息采集和发布、就业创业培训、就业援助等有关工作。
乡镇和街道职责
-/
def check_496d2491ef89_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在职责范围内，做好就业创业政策宣传和落实、就业失业登记和统计、岗位信息采集和发布、就业创业培训、就业援助等有关工作", false⟩
theorem rule_496d2491ef89_7 (xs : List Entry) :
    review check_496d2491ef89_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_496d2491ef89_7 x :=
  witness _ _
example : tests check_496d2491ef89_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第十三条（节选）　县级以上地方人民政府应当在本级财政预算内安排中小企业发展专项资金，并根据需要设立中小企业发展基金，支持中小企业发展。
县级以上职责
-/
def check_496d2491ef89_13 : Rule := ⟨.countyUp, "县级以上地方人民政府", "在本级财政预算内安排中小企业发展专项资金，并根据需要设立中小企业发展基金，支持中小企业发展", false⟩
theorem rule_496d2491ef89_13 (xs : List Entry) :
    review check_496d2491ef89_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_496d2491ef89_13 x :=
  witness _ _
example : tests check_496d2491ef89_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第五十七条（节选）　县级以上地方人民政府应当落实国家劳动力调查统计制度、人口变动情况抽样调查制度、人口统计制度和就业、失业登记制度，完善就业、失业指标体系，组织相关部门定期开展普查或者抽样调查，获取劳动力资源以及就业、失业等数据和状况，依法向社会公布。
县级以上职责
-/
def check_496d2491ef89_57 : Rule := ⟨.countyUp, "县级以上地方人民政府", "落实国家劳动力调查统计制度、人口变动情况抽样调查制度、人口统计制度和就业、失业登记制度，完善就业、失业指标体系，组织相关部门定期开展普查或者抽样调查，获取劳动力资源以及就业、失业等数据和状况，依法向社会公布", false⟩
theorem rule_496d2491ef89_57 (xs : List Entry) :
    review check_496d2491ef89_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_496d2491ef89_57 x :=
  witness _ _
example : tests check_496d2491ef89_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第五十九条（节选）　县级以上地方人民政府及其教育、人力资源社会保障等有关部门应当建立健全覆盖城乡劳动者的公共职业教育和培训体系、职业技能竞赛体系，完善技能劳动者培养、评价、使用和激励机制，推行终身职业技能培训制度。
县级以上职责
-/
def check_496d2491ef89_59 : Rule := ⟨.countyUp, "县级以上地方人民政府及其教育、人力资源社会保障等有关部门", "建立健全覆盖城乡劳动者的公共职业教育和培训体系、职业技能竞赛体系，完善技能劳动者培养、评价、使用和激励机制，推行终身职业技能培训制度", false⟩
theorem rule_496d2491ef89_59 (xs : List Entry) :
    review check_496d2491ef89_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_496d2491ef89_59 x :=
  witness _ _
example : tests check_496d2491ef89_59 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第六十八条（节选）　县级以上地方人民政府应当建立就业见习制度，引导和鼓励各类用人单位接收无就业经历的青年劳动者参加就业见习。
县级以上职责
-/
def check_496d2491ef89_68 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立就业见习制度，引导和鼓励各类用人单位接收无就业经历的青年劳动者参加就业见习", false⟩
theorem rule_496d2491ef89_68 (xs : List Entry) :
    review check_496d2491ef89_68 xs = .conflict ↔ ∃ x ∈ xs, contrary check_496d2491ef89_68 x :=
  witness _ _
example : tests check_496d2491ef89_68 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第八十一条（节选）　县级以上地方人民政府应当建立健全就业专项资金使用效果评价制度，将就业专项资金划拨与资金使用效果相挂钩。
县级以上职责
-/
def check_496d2491ef89_81 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立健全就业专项资金使用效果评价制度，将就业专项资金划拨与资金使用效果相挂钩", false⟩
theorem rule_496d2491ef89_81 (xs : List Entry) :
    review check_496d2491ef89_81 xs = .conflict ↔ ∃ x ∈ xs, contrary check_496d2491ef89_81 x :=
  witness _ _
example : tests check_496d2491ef89_81 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第三条（节选）　县级以上地方各级人民政府应当采取措施，积极培育建筑市场，维护市场秩序，保证建筑市场的健康发展。
县级以上职责
-/
def check_1c8035c2d78a_3 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "采取措施，积极培育建筑市场，维护市场秩序，保证建筑市场的健康发展", false⟩
theorem rule_1c8035c2d78a_3 (xs : List Entry) :
    review check_1c8035c2d78a_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c8035c2d78a_3 x :=
  witness _ _
example : tests check_1c8035c2d78a_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第四条（节选）　县级以上地方人民政府应当建立发展循环经济联席会议制度，协调解决发展循环经济中的重大问题，促进循环经济发展。
县级以上职责
-/
def check_e3de8dab7a2d_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立发展循环经济联席会议制度，协调解决发展循环经济中的重大问题，促进循环经济发展", false⟩
theorem rule_e3de8dab7a2d_4 (xs : List Entry) :
    review check_e3de8dab7a2d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e3de8dab7a2d_4 x :=
  witness _ _
example : tests check_e3de8dab7a2d_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第十一条（节选）　任何单位和个人不得违背自然人的意愿将其注册为志愿者。
普遍禁止
-/
def check_1baaeea07f40_11 : Rule := ⟨.publicActors, "任何单位和个人", "违背自然人的意愿将其注册为志愿者", true⟩
theorem rule_1baaeea07f40_11 (xs : List Entry) :
    review check_1baaeea07f40_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1baaeea07f40_11 x :=
  witness _ _
example : tests check_1baaeea07f40_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f5a90f7026c
原文节选
第二十条（节选）　任何单位和个人不得强行指派志愿服务组织、志愿者提供服务。
普遍禁止
-/
def check_1baaeea07f40_20 : Rule := ⟨.publicActors, "任何单位和个人", "强行指派志愿服务组织、志愿者提供服务", true⟩
theorem rule_1baaeea07f40_20 (xs : List Entry) :
    review check_1baaeea07f40_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1baaeea07f40_20 x :=
  witness _ _
example : tests check_1baaeea07f40_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省惩治生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccadd0e934bf1
原文节选
第十二条（节选）　任何单位和个人不得启封、转移、变卖、隐匿或者损毁被采取强制措施的涉嫌假冒伪劣的商品。
普遍禁止
-/
def check_afb0a8326d07_12 : Rule := ⟨.publicActors, "任何单位和个人", "启封、转移、变卖、隐匿或者损毁被采取强制措施的涉嫌假冒伪劣的商品", true⟩
theorem rule_afb0a8326d07_12 (xs : List Entry) :
    review check_afb0a8326d07_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_afb0a8326d07_12 x :=
  witness _ _
example : tests check_afb0a8326d07_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第四十二条（节选）　任何单位和个人不得为投标人指定出具保函、保单的银行、担保机构或者保险机构。
普遍禁止
-/
def check_1f012bf1d8d5_42 : Rule := ⟨.publicActors, "任何单位和个人", "为投标人指定出具保函、保单的银行、担保机构或者保险机构", true⟩
theorem rule_1f012bf1d8d5_42 (xs : List Entry) :
    review check_1f012bf1d8d5_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f012bf1d8d5_42 x :=
  witness _ _
example : tests check_1f012bf1d8d5_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第五条（节选）　县级以上地方人民政府发展改革、财政、公安、审计、税务、市场监管等部门应当按照法律、法规规定的职责，做好收费公路的相关行政管理工作。
县级以上职责
-/
def check_1fe930c4113d_5 : Rule := ⟨.countyUp, "县级以上地方人民政府发展改革、财政、公安、审计、税务、市场监管等部门", "按照法律、法规规定的职责，做好收费公路的相关行政管理工作", false⟩
theorem rule_1fe930c4113d_5 (xs : List Entry) :
    review check_1fe930c4113d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1fe930c4113d_5 x :=
  witness _ _
example : tests check_1fe930c4113d_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第十二条（节选）　县级以上地方人民政府以及市场监督管理、知识产权、版权等部门应当加强数字经济领域知识产权保护，推动知识产权转化运用，建立快速维权体系，依法打击知识产权侵权行为。
县级以上职责
-/
def check_fbaa91550a49_12 : Rule := ⟨.countyUp, "县级以上地方人民政府以及市场监督管理、知识产权、版权等部门", "加强数字经济领域知识产权保护，推动知识产权转化运用，建立快速维权体系，依法打击知识产权侵权行为", false⟩
theorem rule_fbaa91550a49_12 (xs : List Entry) :
    review check_fbaa91550a49_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fbaa91550a49_12 x :=
  witness _ _
example : tests check_fbaa91550a49_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第二十九条（节选）　县级以上地方人民政府以及有关部门应当根据全省统一布局，结合本地区产业基础和特点，推动软件产业集群建设，培育软件名城和软件名园，构建安全可控、开放协同的现代软件产业体系。
县级以上职责
-/
def check_fbaa91550a49_29 : Rule := ⟨.countyUp, "县级以上地方人民政府以及有关部门", "根据全省统一布局，结合本地区产业基础和特点，推动软件产业集群建设，培育软件名城和软件名园，构建安全可控、开放协同的现代软件产业体系", false⟩
theorem rule_fbaa91550a49_29 (xs : List Entry) :
    review check_fbaa91550a49_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fbaa91550a49_29 x :=
  witness _ _
example : tests check_fbaa91550a49_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
