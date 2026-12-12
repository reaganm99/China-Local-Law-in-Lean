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

/- 《黑龙江省专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f018652fe2
原文节选
第二十七条（节选）　任何单位或者个人不得为侵犯专利权、假冒他人专利或者冒充专利提供便利条件。
普遍禁止
-/
def check_5798946539f6_27 : Rule := ⟨.publicActors, "任何单位或者个人", "为侵犯专利权、假冒他人专利或者冒充专利提供便利条件", true⟩
theorem rule_5798946539f6_27 (xs : List Entry) :
    review check_5798946539f6_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5798946539f6_27 x :=
  witness _ _
example : tests check_5798946539f6_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第六条（节选）　县级以上人民政府中医药主管部门应当对中医药行业协会、商会开展政策和业务指导。
县级以上职责
-/
def check_ff926fcc50f5_6 : Rule := ⟨.countyUp, "县级以上人民政府中医药主管部门", "对中医药行业协会、商会开展政策和业务指导", false⟩
theorem rule_ff926fcc50f5_6 (xs : List Entry) :
    review check_ff926fcc50f5_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff926fcc50f5_6 x :=
  witness _ _
example : tests check_ff926fcc50f5_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第三十六条（节选）　县级以上人民政府中医药主管部门应当会同同级相关部门整理发掘中医药古籍，组织开展中医药名家学术思想研究，总结国医大师、全国名中医和本省名中医、基层名老中医等临床诊疗经验。
县级以上职责
-/
def check_ff926fcc50f5_36 : Rule := ⟨.countyUp, "县级以上人民政府中医药主管部门", "会同同级相关部门整理发掘中医药古籍，组织开展中医药名家学术思想研究，总结国医大师、全国名中医和本省名中医、基层名老中医等临床诊疗经验", false⟩
theorem rule_ff926fcc50f5_36 (xs : List Entry) :
    review check_ff926fcc50f5_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff926fcc50f5_36 x :=
  witness _ _
example : tests check_ff926fcc50f5_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0abb73212657
原文节选
第四条（节选）　各级人民政府应当将乡村振兴促进工作纳入国民经济和社会发展规划，组织实施乡村振兴战略，协调解决乡村振兴促进工作中的重大问题，建立乡村振兴考核评价制度、工作年度报告制度和监督检查制度。
各级职责
-/
def check_2774f6746c99_4 : Rule := ⟨.localLevels, "各级人民政府", "将乡村振兴促进工作纳入国民经济和社会发展规划，组织实施乡村振兴战略，协调解决乡村振兴促进工作中的重大问题，建立乡村振兴考核评价制度、工作年度报告制度和监督检查制度", false⟩
theorem rule_2774f6746c99_4 (xs : List Entry) :
    review check_2774f6746c99_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2774f6746c99_4 x :=
  witness _ _
example : tests check_2774f6746c99_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be99be9a64c11
原文节选
第三十三条（节选）　县级以上人民政府应当根据经济社会发展和市场主体需求制定实施人才培养、开发、引进、流动、评价、激励、服务、保障等政策，吸引、留住、用好本地人才，引进产业发展急需的各类人才。
县级以上职责
-/
def check_d525f3e32ae3_33 : Rule := ⟨.countyUp, "县级以上人民政府", "根据经济社会发展和市场主体需求制定实施人才培养、开发、引进、流动、评价、激励、服务、保障等政策，吸引、留住、用好本地人才，引进产业发展急需的各类人才", false⟩
theorem rule_d525f3e32ae3_33 (xs : List Entry) :
    review check_d525f3e32ae3_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d525f3e32ae3_33 x :=
  witness _ _
example : tests check_d525f3e32ae3_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01737a618b480b70
原文节选
第十二条（节选）　各级人民政府应当依托现有体育场馆，建立残疾人体育基地，定期举办残疾人运动会，选拔、培养残疾人体育人才。
各级职责
-/
def check_bb38994544c2_12 : Rule := ⟨.localLevels, "各级人民政府", "依托现有体育场馆，建立残疾人体育基地，定期举办残疾人运动会，选拔、培养残疾人体育人才", false⟩
theorem rule_bb38994544c2_12 (xs : List Entry) :
    review check_bb38994544c2_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bb38994544c2_12 x :=
  witness _ _
example : tests check_bb38994544c2_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第十二条（节选）　县级以上人民政府应当及时采取纾困措施，协助受到自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件影响严重的中小企业解决物资供应、融资用工等制约生产经营的突出问题，并将其纳入相关突发事件应对预案。
县级以上职责
-/
def check_579466a734db_12 : Rule := ⟨.countyUp, "县级以上人民政府", "及时采取纾困措施，协助受到自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件影响严重的中小企业解决物资供应、融资用工等制约生产经营的突出问题，并将其纳入相关突发事件应对预案", false⟩
theorem rule_579466a734db_12 (xs : List Entry) :
    review check_579466a734db_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_579466a734db_12 x :=
  witness _ _
example : tests check_579466a734db_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第十六条（节选）　县级以上人民政府承担知识产权管理职能的部门应当加强知识产权保护行政执法和司法保护联动衔接，实现违法线索、监测数据、典型案例等方面信息互通共享。
县级以上职责
-/
def check_579466a734db_16 : Rule := ⟨.countyUp, "县级以上人民政府承担知识产权管理职能的部门", "加强知识产权保护行政执法和司法保护联动衔接，实现违法线索、监测数据、典型案例等方面信息互通共享", false⟩
theorem rule_579466a734db_16 (xs : List Entry) :
    review check_579466a734db_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_579466a734db_16 x :=
  witness _ _
example : tests check_579466a734db_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第十九条（节选）　县级以上人民政府有关部门应当在审计监管、绩效考核中查处和纠正国家机关、事业单位和国有大型企业拖欠中小企业账款的行为。
县级以上职责
-/
def check_579466a734db_19 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "在审计监管、绩效考核中查处和纠正国家机关、事业单位和国有大型企业拖欠中小企业账款的行为", false⟩
theorem rule_579466a734db_19 (xs : List Entry) :
    review check_579466a734db_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_579466a734db_19 x :=
  witness _ _
example : tests check_579466a734db_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9a592ec4d23
原文节选
第四十五条（节选）　县级以上人民政府及其有关部门应当依托中小企业公共服务平台、融资信用服务平台、企业融资服务平台，为中小企业提供融资对接以及信用服务。
县级以上职责
-/
def check_579466a734db_45 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "依托中小企业公共服务平台、融资信用服务平台、企业融资服务平台，为中小企业提供融资对接以及信用服务", false⟩
theorem rule_579466a734db_45 (xs : List Entry) :
    review check_579466a734db_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_579466a734db_45 x :=
  witness _ _
example : tests check_579466a734db_45 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第四条（节选）　县级以上人民政府应当建立促进大数据发展应用联席会议制度，有关网络数据安全和相关监管工作的会议由网信部门负责召集，有关公共数据管理工作的会议由政务数据管理部门负责召集，有关大数据产业发展的会议由工业和信息化部门负责召集，促进大数据发展应用其他工作的会议由县级以上人民政府确定的部门负责召集。
县级以上职责
-/
def check_c60da1b0126d_4 : Rule := ⟨.countyUp, "县级以上人民政府", "建立促进大数据发展应用联席会议制度，有关网络数据安全和相关监管工作的会议由网信部门负责召集，有关公共数据管理工作的会议由政务数据管理部门负责召集，有关大数据产业发展的会议由工业和信息化部门负责召集，促进大数据发展应用其他工作的会议由县级以上人民政府确定的部门负责召集", false⟩
theorem rule_c60da1b0126d_4 (xs : List Entry) :
    review check_c60da1b0126d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c60da1b0126d_4 x :=
  witness _ _
example : tests check_c60da1b0126d_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第四十一条（节选）　县级以上人民政府及其有关部门应当优化大数据发展应用环境，推进数字产业化、产业数字化，培育数字产业集群，支持市场主体利用大数据赋能新兴产业和传统产业。
县级以上职责
-/
def check_c60da1b0126d_41 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "优化大数据发展应用环境，推进数字产业化、产业数字化，培育数字产业集群，支持市场主体利用大数据赋能新兴产业和传统产业", false⟩
theorem rule_c60da1b0126d_41 (xs : List Entry) :
    review check_c60da1b0126d_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c60da1b0126d_41 x :=
  witness _ _
example : tests check_c60da1b0126d_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当配合有关部门做好本辖区内促进旅游业发展的相关工作。
乡镇和街道职责
-/
def check_1d49744e4d96_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合有关部门做好本辖区内促进旅游业发展的相关工作", false⟩
theorem rule_1d49744e4d96_5 (xs : List Entry) :
    review check_1d49744e4d96_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d49744e4d96_5 x :=
  witness _ _
example : tests check_1d49744e4d96_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第九条（节选）　县级以上人民政府应当加强对旅游资源开发利用专项规划实施情况的考核，考核结果作为评价领导班子和有关领导干部业绩表现的重要参考。
县级以上职责
-/
def check_1d49744e4d96_9 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对旅游资源开发利用专项规划实施情况的考核，考核结果作为评价领导班子和有关领导干部业绩表现的重要参考", false⟩
theorem rule_1d49744e4d96_9 (xs : List Entry) :
    review check_1d49744e4d96_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d49744e4d96_9 x :=
  witness _ _
example : tests check_1d49744e4d96_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第十四条（节选）　县级以上人民政府应当指导、扶持具备条件的旅游企业按照国家有关规定，通过发行股票、债券等方式面向资本市场直接融资。
县级以上职责
-/
def check_1d49744e4d96_14 : Rule := ⟨.countyUp, "县级以上人民政府", "指导、扶持具备条件的旅游企业按照国家有关规定，通过发行股票、债券等方式面向资本市场直接融资", false⟩
theorem rule_1d49744e4d96_14 (xs : List Entry) :
    review check_1d49744e4d96_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d49744e4d96_14 x :=
  witness _ _
example : tests check_1d49744e4d96_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第二十二条（节选）　县级以上人民政府发展改革、外事、体育、商务、科技、教育等有关部门应当协同做好旅游宣传推广，利用专业会议、文艺演出、体育赛事、科技交流等活动平台，宣传旅游形象，推广旅游产品。
县级以上职责
-/
def check_1d49744e4d96_22 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、外事、体育、商务、科技、教育等有关部门", "协同做好旅游宣传推广，利用专业会议、文艺演出、体育赛事、科技交流等活动平台，宣传旅游形象，推广旅游产品", false⟩
theorem rule_1d49744e4d96_22 (xs : List Entry) :
    review check_1d49744e4d96_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d49744e4d96_22 x :=
  witness _ _
example : tests check_1d49744e4d96_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第二十三条（节选）　县级以上人民政府应当做大做强会展产业链，通过承接区域大型经贸洽谈会、产业博览会等方式，培育知名会展品牌，开展城市品牌营销。
县级以上职责
-/
def check_1d49744e4d96_23 : Rule := ⟨.countyUp, "县级以上人民政府", "做大做强会展产业链，通过承接区域大型经贸洽谈会、产业博览会等方式，培育知名会展品牌，开展城市品牌营销", false⟩
theorem rule_1d49744e4d96_23 (xs : List Entry) :
    review check_1d49744e4d96_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d49744e4d96_23 x :=
  witness _ _
example : tests check_1d49744e4d96_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第四十二条（节选）　县级以上人民政府有关部门应当拓展公共文化服务配送范围，推动公共图书、文化活动、公益演出进景区，在游客聚集区引入影院、剧场、书店等文化设施，支持农家书屋等农村公共文化服务设施与乡村休闲旅游公共服务设施整合。
县级以上职责
-/
def check_1d49744e4d96_42 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "拓展公共文化服务配送范围，推动公共图书、文化活动、公益演出进景区，在游客聚集区引入影院、剧场、书店等文化设施，支持农家书屋等农村公共文化服务设施与乡村休闲旅游公共服务设施整合", false⟩
theorem rule_1d49744e4d96_42 (xs : List Entry) :
    review check_1d49744e4d96_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d49744e4d96_42 x :=
  witness _ _
example : tests check_1d49744e4d96_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a004ad36d44b9
原文节选
第四条（节选）　县级以上人民政府应当加强科技、财政、教育、投资、人才、产业、金融、知识产权、政府采购、国有资产管理、军民融合、信息等政策协同。
县级以上职责
-/
def check_e2406d99cb28_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强科技、财政、教育、投资、人才、产业、金融、知识产权、政府采购、国有资产管理、军民融合、信息等政策协同", false⟩
theorem rule_e2406d99cb28_4 (xs : List Entry) :
    review check_e2406d99cb28_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2406d99cb28_4 x :=
  witness _ _
example : tests check_e2406d99cb28_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第四条（节选）　任何单位和个人不得利用安全技术防范产品或者安全技术防范系统侵犯他人的合法权益。
普遍禁止
-/
def check_4291c2ce2b84_4 : Rule := ⟨.publicActors, "任何单位和个人", "利用安全技术防范产品或者安全技术防范系统侵犯他人的合法权益", true⟩
theorem rule_4291c2ce2b84_4 (xs : List Entry) :
    review check_4291c2ce2b84_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4291c2ce2b84_4 x :=
  witness _ _
example : tests check_4291c2ce2b84_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省公共安全技术防范条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284993200888
原文节选
第十二条（节选）　任何单位和个人不得阻碍安全技术防范系统的合法安装。
普遍禁止
-/
def check_4291c2ce2b84_12 : Rule := ⟨.publicActors, "任何单位和个人", "阻碍安全技术防范系统的合法安装", true⟩
theorem rule_4291c2ce2b84_12 (xs : List Entry) :
    review check_4291c2ce2b84_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4291c2ce2b84_12 x :=
  witness _ _
example : tests check_4291c2ce2b84_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第四条（节选）　县级以上人民政府应当加强对本行政区域内辅警管理工作的领导，建立工作协调机制，落实保障措施，研究解决辅警管理工作中的重大问题。
县级以上职责
-/
def check_1c05df9149d2_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对本行政区域内辅警管理工作的领导，建立工作协调机制，落实保障措施，研究解决辅警管理工作中的重大问题", false⟩
theorem rule_1c05df9149d2_4 (xs : List Entry) :
    review check_1c05df9149d2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1c05df9149d2_4 x :=
  witness _ _
example : tests check_1c05df9149d2_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b3e91261
原文节选
第七条（节选）　任何单位和个人不得拒绝、阻碍内部审计人员独立实施审计。
普遍禁止
-/
def check_b8a8b0246b34_7 : Rule := ⟨.publicActors, "任何单位和个人", "拒绝、阻碍内部审计人员独立实施审计", true⟩
theorem rule_b8a8b0246b34_7 (xs : List Entry) :
    review check_b8a8b0246b34_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8a8b0246b34_7 x :=
  witness _ _
example : tests check_b8a8b0246b34_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第十四条（节选）　县级以上人民政府商务、农业农村、林业和草原等部门应当鼓励和引导开展农产品气候品质评价区域的农业生产经营主体参加产销对接会、展销会、交易会、博览会等，采取多种形式对外展示推介通过农产品气候品质评价的农产品。
县级以上职责
-/
def check_d1fd2b37119a_14 : Rule := ⟨.countyUp, "县级以上人民政府商务、农业农村、林业和草原等部门", "鼓励和引导开展农产品气候品质评价区域的农业生产经营主体参加产销对接会、展销会、交易会、博览会等，采取多种形式对外展示推介通过农产品气候品质评价的农产品", false⟩
theorem rule_d1fd2b37119a_14 (xs : List Entry) :
    review check_d1fd2b37119a_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d1fd2b37119a_14 x :=
  witness _ _
example : tests check_d1fd2b37119a_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省农产品气候品质评价促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018856008df76565
原文节选
第二十八条（节选）　任何组织或者个人不得伪造、变造、涂改、冒用、转让、出租、出借农产品气候品质评价标识。
普遍禁止
-/
def check_d1fd2b37119a_28 : Rule := ⟨.publicActors, "任何组织或者个人", "伪造、变造、涂改、冒用、转让、出租、出借农产品气候品质评价标识", true⟩
theorem rule_d1fd2b37119a_28 (xs : List Entry) :
    review check_d1fd2b37119a_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d1fd2b37119a_28 x :=
  witness _ _
example : tests check_d1fd2b37119a_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2b00a47bd7
原文节选
第六条（节选）　县级以上人民政府有关部门应当按照职责分工，做好农村公路的相关工作。
县级以上职责
-/
def check_9f51e910a6a9_6 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照职责分工，做好农村公路的相关工作", false⟩
theorem rule_9f51e910a6a9_6 (xs : List Entry) :
    review check_9f51e910a6a9_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9f51e910a6a9_6 x :=
  witness _ _
example : tests check_9f51e910a6a9_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
原文节选
第四条（节选）　县级以上人民政府应当按照减贫任务，加大财政专项扶贫资金投入。
县级以上职责
-/
def check_3fe91283670b_4 : Rule := ⟨.countyUp, "县级以上人民政府", "按照减贫任务，加大财政专项扶贫资金投入", false⟩
theorem rule_3fe91283670b_4 (xs : List Entry) :
    review check_3fe91283670b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3fe91283670b_4 x :=
  witness _ _
example : tests check_3fe91283670b_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
原文节选
第十九条（节选）　任何单位和个人不得虚报、冒领、套取、截留、挤占、挪用扶贫开发资金。
普遍禁止
-/
def check_3fe91283670b_19 : Rule := ⟨.publicActors, "任何单位和个人", "虚报、冒领、套取、截留、挤占、挪用扶贫开发资金", true⟩
theorem rule_3fe91283670b_19 (xs : List Entry) :
    review check_3fe91283670b_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3fe91283670b_19 x :=
  witness _ _
example : tests check_3fe91283670b_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第三十条（节选）　乡（镇）人民政府、街道办事处应当加强农村集体经济组织债务风险防控。
乡镇和街道职责
-/
def check_dfdb2f762c2a_30 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强农村集体经济组织债务风险防控", false⟩
theorem rule_dfdb2f762c2a_30 (xs : List Entry) :
    review check_dfdb2f762c2a_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfdb2f762c2a_30 x :=
  witness _ _
example : tests check_dfdb2f762c2a_30 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第三十八条（节选）　各级人民政府及其有关部门应当为农村集体经济组织资金使用提供便利，提高资金使用效率。
各级职责
-/
def check_dfdb2f762c2a_38 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "为农村集体经济组织资金使用提供便利，提高资金使用效率", false⟩
theorem rule_dfdb2f762c2a_38 (xs : List Entry) :
    review check_dfdb2f762c2a_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfdb2f762c2a_38 x :=
  witness _ _
example : tests check_dfdb2f762c2a_38 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第二十一条（节选）　县级以上人民政府应当在本级财政预算中安排资金，支持农民专业合作社开展信息、培训、农产品质量标准与认证、农业生产基础设施建设、市场营销和技术推广等服务。
县级以上职责
-/
def check_6d6745983cbc_21 : Rule := ⟨.countyUp, "县级以上人民政府", "在本级财政预算中安排资金，支持农民专业合作社开展信息、培训、农产品质量标准与认证、农业生产基础设施建设、市场营销和技术推广等服务", false⟩
theorem rule_6d6745983cbc_21 (xs : List Entry) :
    review check_6d6745983cbc_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d6745983cbc_21 x :=
  witness _ _
example : tests check_6d6745983cbc_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第十一条（节选）　各级人民政府应当鼓励和引导社会资金参与农田水利建设。
各级职责
-/
def check_342de8a767b8_11 : Rule := ⟨.localLevels, "各级人民政府", "鼓励和引导社会资金参与农田水利建设", false⟩
theorem rule_342de8a767b8_11 (xs : List Entry) :
    review check_342de8a767b8_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_342de8a767b8_11 x :=
  witness _ _
example : tests check_342de8a767b8_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第十四条（节选）　各级人民政府应当鼓励、规范和引导农民对直接受益的小型农田水利设施建设投工投劳。
各级职责
-/
def check_342de8a767b8_14 : Rule := ⟨.localLevels, "各级人民政府", "鼓励、规范和引导农民对直接受益的小型农田水利设施建设投工投劳", false⟩
theorem rule_342de8a767b8_14 (xs : List Entry) :
    review check_342de8a767b8_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_342de8a767b8_14 x :=
  witness _ _
example : tests check_342de8a767b8_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省农田水利条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaca2e5a6abb
原文节选
第三十二条（节选）　任何单位和个人不得在水价外加收其他费用。
普遍禁止
-/
def check_342de8a767b8_32 : Rule := ⟨.publicActors, "任何单位和个人", "在水价外加收其他费用", true⟩
theorem rule_342de8a767b8_32 (xs : List Entry) :
    review check_342de8a767b8_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_342de8a767b8_32 x :=
  witness _ _
example : tests check_342de8a767b8_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第三十条（节选）　县级以上人民政府农业农村主管部门应当依法对记录情况进行监督检查。
县级以上职责
-/
def check_d327951cded6_30 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "依法对记录情况进行监督检查", false⟩
theorem rule_d327951cded6_30 (xs : List Entry) :
    review check_d327951cded6_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d327951cded6_30 x :=
  witness _ _
example : tests check_d327951cded6_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第八条（节选）　县级以上人民政府医疗保障行政、财政、税务等部门应当制定基本医疗保险全民参保计划，依法实施全民参保。
县级以上职责
-/
def check_afcbd31cdcbd_8 : Rule := ⟨.countyUp, "县级以上人民政府医疗保障行政、财政、税务等部门", "制定基本医疗保险全民参保计划，依法实施全民参保", false⟩
theorem rule_afcbd31cdcbd_8 (xs : List Entry) :
    review check_afcbd31cdcbd_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_afcbd31cdcbd_8 x :=
  witness _ _
example : tests check_afcbd31cdcbd_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第十三条（节选）　县级以上人民政府医疗保障行政、财政、税务部门和医疗保障经办机构应当加强参保缴费宣传，加大对在校学生、灵活就业人员等重点人群参保的宣传和服务力度。
县级以上职责
-/
def check_afcbd31cdcbd_13 : Rule := ⟨.countyUp, "县级以上人民政府医疗保障行政、财政、税务部门和医疗保障经办机构", "加强参保缴费宣传，加大对在校学生、灵活就业人员等重点人群参保的宣传和服务力度", false⟩
theorem rule_afcbd31cdcbd_13 (xs : List Entry) :
    review check_afcbd31cdcbd_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_afcbd31cdcbd_13 x :=
  witness _ _
example : tests check_afcbd31cdcbd_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第十七条（节选）　县级以上人民政府医疗保障行政、财政、税务部门和医疗保障经办机构应当按照规定编制医疗保障基金收支预算，完善分项分类预算管理办法，加强预算执行监督管理。
县级以上职责
-/
def check_afcbd31cdcbd_17 : Rule := ⟨.countyUp, "县级以上人民政府医疗保障行政、财政、税务部门和医疗保障经办机构", "按照规定编制医疗保障基金收支预算，完善分项分类预算管理办法，加强预算执行监督管理", false⟩
theorem rule_afcbd31cdcbd_17 (xs : List Entry) :
    review check_afcbd31cdcbd_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_afcbd31cdcbd_17 x :=
  witness _ _
example : tests check_afcbd31cdcbd_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第四十七条（节选）　县级以上人民政府医疗保障、卫生健康、中医药、市场监督管理、财政、审计、公安等部门应当分工协作、相互配合，建立沟通协调、案件移送等机制，共同做好医疗保障基金使用监督管理工作。
县级以上职责
-/
def check_afcbd31cdcbd_47 : Rule := ⟨.countyUp, "县级以上人民政府医疗保障、卫生健康、中医药、市场监督管理、财政、审计、公安等部门", "分工协作、相互配合，建立沟通协调、案件移送等机制，共同做好医疗保障基金使用监督管理工作", false⟩
theorem rule_afcbd31cdcbd_47 (xs : List Entry) :
    review check_afcbd31cdcbd_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_afcbd31cdcbd_47 x :=
  witness _ _
example : tests check_afcbd31cdcbd_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省医疗保障基金监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584f835e313e4
原文节选
第五十条（节选）　县级以上人民政府医疗保障行政部门应当畅通举报投诉渠道，依法及时处理有关举报投诉，并对举报人的信息保密。
县级以上职责
-/
def check_afcbd31cdcbd_50 : Rule := ⟨.countyUp, "县级以上人民政府医疗保障行政部门", "畅通举报投诉渠道，依法及时处理有关举报投诉，并对举报人的信息保密", false⟩
theorem rule_afcbd31cdcbd_50 (xs : List Entry) :
    review check_afcbd31cdcbd_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_afcbd31cdcbd_50 x :=
  witness _ _
example : tests check_afcbd31cdcbd_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第四十四条（节选）　任何组织或者个人都不得以任何方式干预选民自由行使选举权。
普遍禁止
-/
def check_187968d4aeae_44 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民自由行使选举权", true⟩
theorem rule_187968d4aeae_44 (xs : List Entry) :
    review check_187968d4aeae_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_187968d4aeae_44 x :=
  witness _ _
example : tests check_187968d4aeae_44 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第六条（节选）　县级以上人民政府教育、公安、民政、司法行政、卫生健康等有关部门和人民法院、人民检察院应当按照各自职责，共同做好反家庭暴力工作。
县级以上职责
-/
def check_b1f945b5241f_6 : Rule := ⟨.countyUp, "县级以上人民政府教育、公安、民政、司法行政、卫生健康等有关部门和人民法院、人民检察院", "按照各自职责，共同做好反家庭暴力工作", false⟩
theorem rule_b1f945b5241f_6 (xs : List Entry) :
    review check_b1f945b5241f_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b1f945b5241f_6 x :=
  witness _ _
example : tests check_b1f945b5241f_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第三十二条（节选）　县级以上人民政府民政部门应当依法指导、监督临时庇护场所的工作。
县级以上职责
-/
def check_b1f945b5241f_32 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "依法指导、监督临时庇护场所的工作", false⟩
theorem rule_b1f945b5241f_32 (xs : List Entry) :
    review check_b1f945b5241f_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b1f945b5241f_32 x :=
  witness _ _
example : tests check_b1f945b5241f_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aa7d9b4259c
原文节选
第三十五条（节选）　县级以上人民政府民政部门、救助管理机构应当及时接收公安部门、妇女联合会等护送或者主动寻求庇护救助的家庭暴力受害人，将受害人安置到临时庇护场所。
县级以上职责
-/
def check_b1f945b5241f_35 : Rule := ⟨.countyUp, "县级以上人民政府民政部门、救助管理机构", "及时接收公安部门、妇女联合会等护送或者主动寻求庇护救助的家庭暴力受害人，将受害人安置到临时庇护场所", false⟩
theorem rule_b1f945b5241f_35 (xs : List Entry) :
    review check_b1f945b5241f_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b1f945b5241f_35 x :=
  witness _ _
example : tests check_b1f945b5241f_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省反窃电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4ad43883efa
原文节选
第四条（节选）　各级人民政府应当加强对反窃电工作的领导，支持和监督有关部门、单位依法开展反窃电工作。
各级职责
-/
def check_ad98c66443ab_4 : Rule := ⟨.localLevels, "各级人民政府", "加强对反窃电工作的领导，支持和监督有关部门、单位依法开展反窃电工作", false⟩
theorem rule_ad98c66443ab_4 (xs : List Entry) :
    review check_ad98c66443ab_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ad98c66443ab_4 x :=
  witness _ _
example : tests check_ad98c66443ab_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8080816e7327db016e7d68d4c9108d
原文节选
第二十三条（节选）　居民委员会、村民委员会应当配合、协助国家安全机关开展反间谍安全防范工作，及时报告有关情况。
村居委员会职责
-/
def check_1f71c0aa5ab6_23 : Rule := ⟨.committees, "居民委员会、村民委员会", "配合、协助国家安全机关开展反间谍安全防范工作，及时报告有关情况", false⟩
theorem rule_1f71c0aa5ab6_23 (xs : List Entry) :
    review check_1f71c0aa5ab6_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f71c0aa5ab6_23 x :=
  witness _ _
example : tests check_1f71c0aa5ab6_23 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第十六条（节选）　县级以上人民政府文化和旅游、新闻出版、广播电视主管部门应当将哲学社会科学普及纳入公共文化服务体系，加大文化惠民力度，提高公民文化素质。
县级以上职责
-/
def check_0f36afe8b8b3_16 : Rule := ⟨.countyUp, "县级以上人民政府文化和旅游、新闻出版、广播电视主管部门", "将哲学社会科学普及纳入公共文化服务体系，加大文化惠民力度，提高公民文化素质", false⟩
theorem rule_0f36afe8b8b3_16 (xs : List Entry) :
    review check_0f36afe8b8b3_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f36afe8b8b3_16 x :=
  witness _ _
example : tests check_0f36afe8b8b3_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第十八条（节选）　县级以上人民政府财政、科学技术、民族宗教、民政、体育等主管部门应当按照各自职责，做好哲学社会科学普及工作。
县级以上职责
-/
def check_0f36afe8b8b3_18 : Rule := ⟨.countyUp, "县级以上人民政府财政、科学技术、民族宗教、民政、体育等主管部门", "按照各自职责，做好哲学社会科学普及工作", false⟩
theorem rule_0f36afe8b8b3_18 (xs : List Entry) :
    review check_0f36afe8b8b3_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f36afe8b8b3_18 x :=
  witness _ _
example : tests check_0f36afe8b8b3_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第三十一条（节选）　任何组织或者个人不得以哲学社会科学普及的名义从事危害国家安全、传播封建迷信和邪教、损害社会公共利益或者他人合法权益的活动。
普遍禁止
-/
def check_0f36afe8b8b3_31 : Rule := ⟨.publicActors, "任何组织或者个人", "以哲学社会科学普及的名义从事危害国家安全、传播封建迷信和邪教、损害社会公共利益或者他人合法权益的活动", true⟩
theorem rule_0f36afe8b8b3_31 (xs : List Entry) :
    review check_0f36afe8b8b3_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f36afe8b8b3_31 x :=
  witness _ _
example : tests check_0f36afe8b8b3_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第三十六条（节选）　县级以上人民政府、省级有关工作部门应当对在哲学社会科学普及工作中作出突出贡献的组织和个人，按照有关规定予以表彰、奖励。
县级以上职责
-/
def check_0f36afe8b8b3_36 : Rule := ⟨.countyUp, "县级以上人民政府、省级有关工作部门", "对在哲学社会科学普及工作中作出突出贡献的组织和个人，按照有关规定予以表彰、奖励", false⟩
theorem rule_0f36afe8b8b3_36 (xs : List Entry) :
    review check_0f36afe8b8b3_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f36afe8b8b3_36 x :=
  witness _ _
example : tests check_0f36afe8b8b3_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b2666b237d1d
原文节选
第四十条（节选）　任何组织或者个人不得克扣、截留、挪用哲学社会科学普及经费以及捐赠的财产。
普遍禁止
-/
def check_0f36afe8b8b3_40 : Rule := ⟨.publicActors, "任何组织或者个人", "克扣、截留、挪用哲学社会科学普及经费以及捐赠的财产", true⟩
theorem rule_0f36afe8b8b3_40 (xs : List Entry) :
    review check_0f36afe8b8b3_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f36afe8b8b3_40 x :=
  witness _ _
example : tests check_0f36afe8b8b3_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第四条（节选）　任何单位和个人都应当履行生态环境保护义务，减少固体废物的产生量，促进固体废物的综合利用，降低固体废物的危害性。
普遍义务
-/
def check_9e85cf7fb87a_4 : Rule := ⟨.publicActors, "任何单位和个人都", "履行生态环境保护义务，减少固体废物的产生量，促进固体废物的综合利用，降低固体废物的危害性", false⟩
theorem rule_9e85cf7fb87a_4 (xs : List Entry) :
    review check_9e85cf7fb87a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e85cf7fb87a_4 x :=
  witness _ _
example : tests check_9e85cf7fb87a_4 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第二十八条（节选）　县级以上人民政府公安部门应当加强对医疗废物运输保障的指导。
县级以上职责
-/
def check_9e85cf7fb87a_28 : Rule := ⟨.countyUp, "县级以上人民政府公安部门", "加强对医疗废物运输保障的指导", false⟩
theorem rule_9e85cf7fb87a_28 (xs : List Entry) :
    review check_9e85cf7fb87a_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e85cf7fb87a_28 x :=
  witness _ _
example : tests check_9e85cf7fb87a_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第三十三条（节选）　县级以上人民政府应当采取措施逐步实现原生生活垃圾零填埋。
县级以上职责
-/
def check_9e85cf7fb87a_33 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施逐步实现原生生活垃圾零填埋", false⟩
theorem rule_9e85cf7fb87a_33 (xs : List Entry) :
    review check_9e85cf7fb87a_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e85cf7fb87a_33 x :=
  witness _ _
example : tests check_9e85cf7fb87a_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第三十五条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_9e85cf7fb87a_35 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_9e85cf7fb87a_35 (xs : List Entry) :
    review check_9e85cf7fb87a_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e85cf7fb87a_35 x :=
  witness _ _
example : tests check_9e85cf7fb87a_35 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03cac11ed3fc7
原文节选
第三十八条（节选）　县级以上人民政府市场监督管理等有关部门应当按照各自职责，加强对过度包装的监督管理。
县级以上职责
-/
def check_9e85cf7fb87a_38 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理等有关部门", "按照各自职责，加强对过度包装的监督管理", false⟩
theorem rule_9e85cf7fb87a_38 (xs : List Entry) :
    review check_9e85cf7fb87a_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e85cf7fb87a_38 x :=
  witness _ _
example : tests check_9e85cf7fb87a_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省地方各级人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e871e340c4403
原文节选
第十一条（节选）　本省各级人民政府、监察委员会、人民法院、人民检察院应当加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作。
各级职责
-/
def check_84ad85b43a94_11 : Rule := ⟨.localLevels, "本省各级人民政府、监察委员会、人民法院、人民检察院", "加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作", false⟩
theorem rule_84ad85b43a94_11 (xs : List Entry) :
    review check_84ad85b43a94_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_84ad85b43a94_11 x :=
  witness _ _
example : tests check_84ad85b43a94_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed52a38d5546d
原文节选
第六条（节选）　县级以上人民政府其他有关部门应当按照各自职责,做好城乡规划管理的相关工作。
县级以上职责
-/
def check_2f5df1a2147b_6 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责,做好城乡规划管理的相关工作", false⟩
theorem rule_2f5df1a2147b_6 (xs : List Entry) :
    review check_2f5df1a2147b_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2f5df1a2147b_6 x :=
  witness _ _
example : tests check_2f5df1a2147b_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d11b2048103e7
原文节选
第十二条（节选）　任何单位和个人不得擅自拆除、迁移、改建、变卖热源设施。
普遍禁止
-/
def check_4e963ceef32e_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、迁移、改建、变卖热源设施", true⟩
theorem rule_4e963ceef32e_12 (xs : List Entry) :
    review check_4e963ceef32e_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4e963ceef32e_12 x :=
  witness _ _
example : tests check_4e963ceef32e_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第三条（节选）　县级以上人民政府有关部门应当在各自的职责范围内，做好城市市容和环境卫生管理的相关工作。
县级以上职责
-/
def check_0de4efdd2590_3 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "在各自的职责范围内，做好城市市容和环境卫生管理的相关工作", false⟩
theorem rule_0de4efdd2590_3 (xs : List Entry) :
    review check_0de4efdd2590_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0de4efdd2590_3 x :=
  witness _ _
example : tests check_0de4efdd2590_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4b9d51f40fb
原文节选
第二十六条（节选）　任何单位和个人不得擅自占用、封闭、损毁、迁移、拆除环境卫生设施或者改变环境卫生设施用途。
普遍禁止
-/
def check_0de4efdd2590_26 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用、封闭、损毁、迁移、拆除环境卫生设施或者改变环境卫生设施用途", true⟩
theorem rule_0de4efdd2590_26 (xs : List Entry) :
    review check_0de4efdd2590_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0de4efdd2590_26 x :=
  witness _ _
example : tests check_0de4efdd2590_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第三十四条（节选）　任何组织或者个人不得为违法宗教活动提供场所、设施、资金、交通等方面的便利和条件。
普遍禁止
-/
def check_38e54e2cbd06_34 : Rule := ⟨.publicActors, "任何组织或者个人", "为违法宗教活动提供场所、设施、资金、交通等方面的便利和条件", true⟩
theorem rule_38e54e2cbd06_34 (xs : List Entry) :
    review check_38e54e2cbd06_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_38e54e2cbd06_34 x :=
  witness _ _
example : tests check_38e54e2cbd06_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第六条（节选）　各级人民政府、监察委员会、人民法院和人民检察院应当严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督。
各级职责
-/
def check_4c1bc09cc0a7_6 : Rule := ⟨.localLevels, "各级人民政府、监察委员会、人民法院和人民检察院", "严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督", false⟩
theorem rule_4c1bc09cc0a7_6 (xs : List Entry) :
    review check_4c1bc09cc0a7_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4c1bc09cc0a7_6 x :=
  witness _ _
example : tests check_4c1bc09cc0a7_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca5467c1a
原文节选
第十九条（节选）　任何组织或者个人不得非法开拆、毁弃、陷匿、盗窃归侨、侨眷的邮件。
普遍禁止
-/
def check_4a7fc570db0b_19 : Rule := ⟨.publicActors, "任何组织或者个人", "非法开拆、毁弃、陷匿、盗窃归侨、侨眷的邮件", true⟩
theorem rule_4a7fc570db0b_19 (xs : List Entry) :
    review check_4a7fc570db0b_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4a7fc570db0b_19 x :=
  witness _ _
example : tests check_4a7fc570db0b_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第二十二条（节选）　各级人民政府应当将限制排污总量作为水污染防治和污染减排工作的依据，执行重点水污染物排放总量控制指标。
各级职责
-/
def check_abb45b412ec9_22 : Rule := ⟨.localLevels, "各级人民政府", "将限制排污总量作为水污染防治和污染减排工作的依据，执行重点水污染物排放总量控制指标", false⟩
theorem rule_abb45b412ec9_22 (xs : List Entry) :
    review check_abb45b412ec9_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_abb45b412ec9_22 x :=
  witness _ _
example : tests check_abb45b412ec9_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第三十条（节选）　县级以上人民政府应当支持节约用水技术和节水产品的研发、示范和推广。
县级以上职责
-/
def check_abb45b412ec9_30 : Rule := ⟨.countyUp, "县级以上人民政府", "支持节约用水技术和节水产品的研发、示范和推广", false⟩
theorem rule_abb45b412ec9_30 (xs : List Entry) :
    review check_abb45b412ec9_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_abb45b412ec9_30 x :=
  witness _ _
example : tests check_abb45b412ec9_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第三条（节选）　任何组织、个人不得强制老年人接受养老服务。
普遍禁止
-/
def check_fce799a30c2e_3 : Rule := ⟨.publicActors, "任何组织、个人", "强制老年人接受养老服务", true⟩
theorem rule_fce799a30c2e_3 (xs : List Entry) :
    review check_fce799a30c2e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fce799a30c2e_3 x :=
  witness _ _
example : tests check_fce799a30c2e_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第九条（节选）　县级以上人民政府或者省人民政府有关部门应当对在居家和社区养老服务工作中成绩显著的组织、家庭或者个人，按照国家有关规定给予表彰或者奖励。
县级以上职责
-/
def check_fce799a30c2e_9 : Rule := ⟨.countyUp, "县级以上人民政府或者省人民政府有关部门", "对在居家和社区养老服务工作中成绩显著的组织、家庭或者个人，按照国家有关规定给予表彰或者奖励", false⟩
theorem rule_fce799a30c2e_9 (xs : List Entry) :
    review check_fce799a30c2e_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fce799a30c2e_9 x :=
  witness _ _
example : tests check_fce799a30c2e_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018fe6368b4b0a77
原文节选
第十七条（节选）　乡（镇）人民政府、街道办事处应当推动专业化养老服务向城乡社区、家庭延伸，依托居家和社区养老服务中心（站）向老年人提供居家和社区养老服务。
乡镇和街道职责
-/
def check_fce799a30c2e_17 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "推动专业化养老服务向城乡社区、家庭延伸，依托居家和社区养老服务中心（站）向老年人提供居家和社区养老服务", false⟩
theorem rule_fce799a30c2e_17 (xs : List Entry) :
    review check_fce799a30c2e_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fce799a30c2e_17 x :=
  witness _ _
example : tests check_fce799a30c2e_17 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省建设工程勘察设计条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed409af4f380c
原文节选
第三十一条（节选）　任何单位和个人不得以任何理由，要求勘察、设计和施工图审查单位违反法律、法规、规章和有关技术标准进行勘察、设计和施工图审查。
普遍禁止
-/
def check_c2c080fa5a85_31 : Rule := ⟨.publicActors, "任何单位和个人", "以任何理由，要求勘察、设计和施工图审查单位违反法律、法规、规章和有关技术标准进行勘察、设计和施工图审查", true⟩
theorem rule_c2c080fa5a85_31 (xs : List Entry) :
    review check_c2c080fa5a85_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2c080fa5a85_31 x :=
  witness _ _
example : tests check_c2c080fa5a85_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第十九条（节选）　县级以上人民政府民政部门应当对已登记的志愿服务组织的登记信息进行公示。
县级以上职责
-/
def check_73d48fc7b4ed_19 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "对已登记的志愿服务组织的登记信息进行公示", false⟩
theorem rule_73d48fc7b4ed_19 (xs : List Entry) :
    review check_73d48fc7b4ed_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73d48fc7b4ed_19 x :=
  witness _ _
example : tests check_73d48fc7b4ed_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第三十一条（节选）　任何组织和个人不得伪造、变造、出售或者使用伪造、变造、购买的志愿服务记录证明。
普遍禁止
-/
def check_73d48fc7b4ed_31 : Rule := ⟨.publicActors, "任何组织和个人", "伪造、变造、出售或者使用伪造、变造、购买的志愿服务记录证明", true⟩
theorem rule_73d48fc7b4ed_31 (xs : List Entry) :
    review check_73d48fc7b4ed_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73d48fc7b4ed_31 x :=
  witness _ _
example : tests check_73d48fc7b4ed_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第三十六条（节选）　县级以上人民政府应当合理安排志愿服务所需资金，依法加强对志愿服务的财税政策支持，落实各项财税优惠政策。
县级以上职责
-/
def check_73d48fc7b4ed_36 : Rule := ⟨.countyUp, "县级以上人民政府", "合理安排志愿服务所需资金，依法加强对志愿服务的财税政策支持，落实各项财税优惠政策", false⟩
theorem rule_73d48fc7b4ed_36 (xs : List Entry) :
    review check_73d48fc7b4ed_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73d48fc7b4ed_36 x :=
  witness _ _
example : tests check_73d48fc7b4ed_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第四十三条（节选）　县级以上人民政府教育部门应当将学生参与志愿服务活动纳入学生思想政治教育、社会实践和综合素质评价体系。
县级以上职责
-/
def check_73d48fc7b4ed_43 : Rule := ⟨.countyUp, "县级以上人民政府教育部门", "将学生参与志愿服务活动纳入学生思想政治教育、社会实践和综合素质评价体系", false⟩
theorem rule_73d48fc7b4ed_43 (xs : List Entry) :
    review check_73d48fc7b4ed_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73d48fc7b4ed_43 x :=
  witness _ _
example : tests check_73d48fc7b4ed_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85a3999436e6
原文节选
第四十九条（节选）　任何组织和个人不得私分、挪用或者侵占志愿服务资金、物资。
普遍禁止
-/
def check_73d48fc7b4ed_49 : Rule := ⟨.publicActors, "任何组织和个人", "私分、挪用或者侵占志愿服务资金、物资", true⟩
theorem rule_73d48fc7b4ed_49 (xs : List Entry) :
    review check_73d48fc7b4ed_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73d48fc7b4ed_49 x :=
  witness _ _
example : tests check_73d48fc7b4ed_49 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第四条（节选）　县级以上人民政府应当加强对本行政区域投资促进和服务保障工作的领导，将所需必要工作经费纳入本级财政预算，明确投资促进和服务保障重点方向和目标任务，加快构建现代化产业体系，促进新质生产力发展。
县级以上职责
-/
def check_bd7007b3b854_4 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对本行政区域投资促进和服务保障工作的领导，将所需必要工作经费纳入本级财政预算，明确投资促进和服务保障重点方向和目标任务，加快构建现代化产业体系，促进新质生产力发展", false⟩
theorem rule_bd7007b3b854_4 (xs : List Entry) :
    review check_bd7007b3b854_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd7007b3b854_4 x :=
  witness _ _
example : tests check_bd7007b3b854_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第五条（节选）　县级以上人民政府相关部门应当按照各自职责，做好投资促进和服务保障相关工作。
县级以上职责
-/
def check_bd7007b3b854_5 : Rule := ⟨.countyUp, "县级以上人民政府相关部门", "按照各自职责，做好投资促进和服务保障相关工作", false⟩
theorem rule_bd7007b3b854_5 (xs : List Entry) :
    review check_bd7007b3b854_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd7007b3b854_5 x :=
  witness _ _
example : tests check_bd7007b3b854_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第十六条（节选）　县级以上地方人民政府应当支持存量企业依法在本省进行再投资，在金融支持、用地保障、人才支持、优化服务等方面实行再投资与新增投资相同的支持政策。
县级以上职责
-/
def check_bd7007b3b854_16 : Rule := ⟨.countyUp, "县级以上地方人民政府", "支持存量企业依法在本省进行再投资，在金融支持、用地保障、人才支持、优化服务等方面实行再投资与新增投资相同的支持政策", false⟩
theorem rule_bd7007b3b854_16 (xs : List Entry) :
    review check_bd7007b3b854_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd7007b3b854_16 x :=
  witness _ _
example : tests check_bd7007b3b854_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门应当搭建校企合作平台，支持高等学校、职业学校通过定向培养、委托培养等方式为投资项目提供人才供给和用工保障。
县级以上职责
-/
def check_bd7007b3b854_27 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "搭建校企合作平台，支持高等学校、职业学校通过定向培养、委托培养等方式为投资项目提供人才供给和用工保障", false⟩
theorem rule_bd7007b3b854_27 (xs : List Entry) :
    review check_bd7007b3b854_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd7007b3b854_27 x :=
  witness _ _
example : tests check_bd7007b3b854_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128296d376c43
原文节选
第十八条（节选）　各级人民政府财政部门应当建立健全并执行政府非税收入票据的发放、使用、保存、审验、核销等制度。
各级职责
-/
def check_c6a58f4084db_18 : Rule := ⟨.localLevels, "各级人民政府财政部门", "建立健全并执行政府非税收入票据的发放、使用、保存、审验、核销等制度", false⟩
theorem rule_c6a58f4084db_18 (xs : List Entry) :
    review check_c6a58f4084db_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6a58f4084db_18 x :=
  witness _ _
example : tests check_c6a58f4084db_18 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第三十五条（节选）　县级以上人民政府或者有关部门应当将督导报告及其整改情况，作为对被督导单位及其主要负责人进行考核、奖惩的重要依据。
县级以上职责
-/
def check_48947e66ee34_35 : Rule := ⟨.countyUp, "县级以上人民政府或者有关部门", "将督导报告及其整改情况，作为对被督导单位及其主要负责人进行考核、奖惩的重要依据", false⟩
theorem rule_48947e66ee34_35 (xs : List Entry) :
    review check_48947e66ee34_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48947e66ee34_35 x :=
  witness _ _
example : tests check_48947e66ee34_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第二十三条（节选）　县级以上人民政府及有关部门应当完善保障体系，优化科技创新全链条全周期服务，推动建设环大学大院大所创新创业生态圈，推动高等学校、科研机构数字技术科技成果转化为现实生产力，强化科技创新与产业创新深度融合。
县级以上职责
-/
def check_40d861e5aaf1_23 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "完善保障体系，优化科技创新全链条全周期服务，推动建设环大学大院大所创新创业生态圈，推动高等学校、科研机构数字技术科技成果转化为现实生产力，强化科技创新与产业创新深度融合", false⟩
theorem rule_40d861e5aaf1_23 (xs : List Entry) :
    review check_40d861e5aaf1_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40d861e5aaf1_23 x :=
  witness _ _
example : tests check_40d861e5aaf1_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467856d4c6626
原文节选
第四十九条（节选）　县级以上人民政府及有关部门应当推动战略性新兴领域企业全面推进数字化转型贯标，推广数字化转型成熟度模型、智能制造能力成熟度模型等国家标准应用。
县级以上职责
-/
def check_40d861e5aaf1_49 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "推动战略性新兴领域企业全面推进数字化转型贯标，推广数字化转型成熟度模型、智能制造能力成熟度模型等国家标准应用", false⟩
theorem rule_40d861e5aaf1_49 (xs : List Entry) :
    review check_40d861e5aaf1_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40d861e5aaf1_49 x :=
  witness _ _
example : tests check_40d861e5aaf1_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第六条（节选）　县级以上人民政府发展改革、财政、审计等部门和机关事务主管部门应当建立健全协同配合、信息共享的工作机制，并根据职责分工，依照有关法律、法规的规定，加强对机关事务管理工作的监督检查。
县级以上职责
-/
def check_cfbe950072cf_6 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、财政、审计等部门和机关事务主管部门", "建立健全协同配合、信息共享的工作机制，并根据职责分工，依照有关法律、法规的规定，加强对机关事务管理工作的监督检查", false⟩
theorem rule_cfbe950072cf_6 (xs : List Entry) :
    review check_cfbe950072cf_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfbe950072cf_6 x :=
  witness _ _
example : tests check_cfbe950072cf_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第十条（节选）　县级以上人民政府机关事务主管部门应当统筹安排机关用地，节约集约利用土地。
县级以上职责
-/
def check_cfbe950072cf_10 : Rule := ⟨.countyUp, "县级以上人民政府机关事务主管部门", "统筹安排机关用地，节约集约利用土地", false⟩
theorem rule_cfbe950072cf_10 (xs : List Entry) :
    review check_cfbe950072cf_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfbe950072cf_10 x :=
  witness _ _
example : tests check_cfbe950072cf_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第十二条（节选）　县级以上人民政府机关事务主管部门、发展改革部门、财政部门应当会同有关部门，编制本级机关办公用房配置保障规划，优化办公用房布局，具备条件的逐步推进集中或者相对集中办公，共用配套附属设施。
县级以上职责
-/
def check_cfbe950072cf_12 : Rule := ⟨.countyUp, "县级以上人民政府机关事务主管部门、发展改革部门、财政部门", "会同有关部门，编制本级机关办公用房配置保障规划，优化办公用房布局，具备条件的逐步推进集中或者相对集中办公，共用配套附属设施", false⟩
theorem rule_cfbe950072cf_12 (xs : List Entry) :
    review check_cfbe950072cf_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfbe950072cf_12 x :=
  witness _ _
example : tests check_cfbe950072cf_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省机关事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be99463cc49b9
原文节选
第二十条（节选）　县级以上人民政府机关事务主管部门应当制定完善机关节能管理的相关制度，会同有关部门制定本级机关节能规划，推进节约型机关建设。
县级以上职责
-/
def check_cfbe950072cf_20 : Rule := ⟨.countyUp, "县级以上人民政府机关事务主管部门", "制定完善机关节能管理的相关制度，会同有关部门制定本级机关节能规划，推进节约型机关建设", false⟩
theorem rule_cfbe950072cf_20 (xs : List Entry) :
    review check_cfbe950072cf_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfbe950072cf_20 x :=
  witness _ _
example : tests check_cfbe950072cf_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第二十六条（节选）　县级以上人民政府应当将划定的森林防火区、森林高火险区，规定的森林防火期、森林高火险期，向社会公布并报上一级森林防火指挥机构备案。
县级以上职责
-/
def check_ca5fde6b4452_26 : Rule := ⟨.countyUp, "县级以上人民政府", "将划定的森林防火区、森林高火险区，规定的森林防火期、森林高火险期，向社会公布并报上一级森林防火指挥机构备案", false⟩
theorem rule_ca5fde6b4452_26 (xs : List Entry) :
    review check_ca5fde6b4452_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca5fde6b4452_26 x :=
  witness _ _
example : tests check_ca5fde6b4452_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第三十一条（节选）　县级以上人民政府及其林业主管部门应当加强对森林火灾扑救队伍的培训和演练。
县级以上职责
-/
def check_ca5fde6b4452_31 : Rule := ⟨.countyUp, "县级以上人民政府及其林业主管部门", "加强对森林火灾扑救队伍的培训和演练", false⟩
theorem rule_ca5fde6b4452_31 (xs : List Entry) :
    review check_ca5fde6b4452_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca5fde6b4452_31 x :=
  witness _ _
example : tests check_ca5fde6b4452_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第二十一条（节选）　各级人民政府应当将具有接受普通教育能力的残疾儿童、少年纳入普通教育机构实施学前教育和义务教育。
各级职责
-/
def check_0c10d98d54c1_21 : Rule := ⟨.localLevels, "各级人民政府", "将具有接受普通教育能力的残疾儿童、少年纳入普通教育机构实施学前教育和义务教育", false⟩
theorem rule_0c10d98d54c1_21 (xs : List Entry) :
    review check_0c10d98d54c1_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c10d98d54c1_21 x :=
  witness _ _
example : tests check_0c10d98d54c1_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb7c992b1e
原文节选
第二十三条（节选）　各级人民政府应当采取各种措施为残疾人接受高等教育和继续教育创造便利条件。
各级职责
-/
def check_0c10d98d54c1_23 : Rule := ⟨.localLevels, "各级人民政府", "采取各种措施为残疾人接受高等教育和继续教育创造便利条件", false⟩
theorem rule_0c10d98d54c1_23 (xs : List Entry) :
    review check_0c10d98d54c1_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c10d98d54c1_23 x :=
  witness _ _
example : tests check_0c10d98d54c1_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf94aaf9569d
原文节选
第二十七条（节选）　县级以上人民政府及其教育、人力资源和社会保障、人事等有关部门应当采取措施，保障民办学校的教职工在业务培训、教师资格认定、职称评定、岗位聘用、教龄和工龄计算、表彰奖励、社会活动以及申请科研项目、课题等方面，享有与同级同类公办学校的教职工同等权利。
县级以上职责
-/
def check_22f965fc617c_27 : Rule := ⟨.countyUp, "县级以上人民政府及其教育、人力资源和社会保障、人事等有关部门", "采取措施，保障民办学校的教职工在业务培训、教师资格认定、职称评定、岗位聘用、教龄和工龄计算、表彰奖励、社会活动以及申请科研项目、课题等方面，享有与同级同类公办学校的教职工同等权利", false⟩
theorem rule_22f965fc617c_27 (xs : List Entry) :
    review check_22f965fc617c_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22f965fc617c_27 x :=
  witness _ _
example : tests check_22f965fc617c_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第十三条（节选）　各级人民政府及其有关部门应当结合本地实际，制定鼓励民营经济组织创业的政策，提供公共服务，鼓励创业带动就业。
各级职责
-/
def check_ed5cd00fb3b2_13 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "结合本地实际，制定鼓励民营经济组织创业的政策，提供公共服务，鼓励创业带动就业", false⟩
theorem rule_ed5cd00fb3b2_13 (xs : List Entry) :
    review check_ed5cd00fb3b2_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed5cd00fb3b2_13 x :=
  witness _ _
example : tests check_ed5cd00fb3b2_13 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第二十二条（节选）　县级以上人民政府应当利用本省主场展会平台推介招商项目，展示本行政区域产业基础、发展潜力和招商方向。
县级以上职责
-/
def check_ed5cd00fb3b2_22 : Rule := ⟨.countyUp, "县级以上人民政府", "利用本省主场展会平台推介招商项目，展示本行政区域产业基础、发展潜力和招商方向", false⟩
theorem rule_ed5cd00fb3b2_22 (xs : List Entry) :
    review check_ed5cd00fb3b2_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed5cd00fb3b2_22 x :=
  witness _ _
example : tests check_ed5cd00fb3b2_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第三十条（节选）　县级以上人民政府及有关部门应当推进铁路、公路、水运、民航等领域的交通基础设施建设，优化综合立体交通布局，畅通物流运输网络，提升物流运输服务水平，降低物流成本。
县级以上职责
-/
def check_ed5cd00fb3b2_30 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "推进铁路、公路、水运、民航等领域的交通基础设施建设，优化综合立体交通布局，畅通物流运输网络，提升物流运输服务水平，降低物流成本", false⟩
theorem rule_ed5cd00fb3b2_30 (xs : List Entry) :
    review check_ed5cd00fb3b2_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed5cd00fb3b2_30 x :=
  witness _ _
example : tests check_ed5cd00fb3b2_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第三十八条（节选）　县级以上人民政府应当制定政策措施，支持民营经济组织加大生产工艺、设备、技术的绿色低碳改造力度，加快发展柔性制造，提升应急扩产转产能力和产业链韧性。
县级以上职责
-/
def check_ed5cd00fb3b2_38 : Rule := ⟨.countyUp, "县级以上人民政府", "制定政策措施，支持民营经济组织加大生产工艺、设备、技术的绿色低碳改造力度，加快发展柔性制造，提升应急扩产转产能力和产业链韧性", false⟩
theorem rule_ed5cd00fb3b2_38 (xs : List Entry) :
    review check_ed5cd00fb3b2_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed5cd00fb3b2_38 x :=
  witness _ _
example : tests check_ed5cd00fb3b2_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第五十七条（节选）　县级以上人民政府及有关部门应当加大对拖欠民营经济组织账款的清理力度，重点清理国家机关、事业单位、国有企业拖欠的账款，制定并落实还款计划。
县级以上职责
-/
def check_ed5cd00fb3b2_57 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "加大对拖欠民营经济组织账款的清理力度，重点清理国家机关、事业单位、国有企业拖欠的账款，制定并落实还款计划", false⟩
theorem rule_ed5cd00fb3b2_57 (xs : List Entry) :
    review check_ed5cd00fb3b2_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed5cd00fb3b2_57 x :=
  witness _ _
example : tests check_ed5cd00fb3b2_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第二十二条（节选）　任何单位和个人不得妨碍现场指挥人员对水上搜寻救助行动的组织和协调。
普遍禁止
-/
def check_918676760e8d_22 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍现场指挥人员对水上搜寻救助行动的组织和协调", true⟩
theorem rule_918676760e8d_22 (xs : List Entry) :
    review check_918676760e8d_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_918676760e8d_22 x :=
  witness _ _
example : tests check_918676760e8d_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1268d200c
原文节选
第二十七条（节选）　任何单位和个人不得编造、传播有关水上突发事件事态发展或者水上搜寻救助工作的虚假信息。
普遍禁止
-/
def check_918676760e8d_27 : Rule := ⟨.publicActors, "任何单位和个人", "编造、传播有关水上突发事件事态发展或者水上搜寻救助工作的虚假信息", true⟩
theorem rule_918676760e8d_27 (xs : List Entry) :
    review check_918676760e8d_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_918676760e8d_27 x :=
  witness _ _
example : tests check_918676760e8d_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828da4c6ba7
原文节选
第二十条（节选）　任何单位和个人不得破坏或者侵占水土保持设施。
普遍禁止
-/
def check_6a7349b3b443_20 : Rule := ⟨.publicActors, "任何单位和个人", "破坏或者侵占水土保持设施", true⟩
theorem rule_6a7349b3b443_20 (xs : List Entry) :
    review check_6a7349b3b443_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a7349b3b443_20 x :=
  witness _ _
example : tests check_6a7349b3b443_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第四条（节选）　县级以上人民政府应当将水生态环境保护工作纳入国民经济和社会发展规划，完善政策，加大对水污染防治的投入。
县级以上职责
-/
def check_2c25f6946a96_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将水生态环境保护工作纳入国民经济和社会发展规划，完善政策，加大对水污染防治的投入", false⟩
theorem rule_2c25f6946a96_4 (xs : List Entry) :
    review check_2c25f6946a96_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c25f6946a96_4 x :=
  witness _ _
example : tests check_2c25f6946a96_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cacbbdc35d5
原文节选
第二十二条（节选）　任何单位和个人不得擅自移动或者破坏地下水环境质量考核点位标识和保护设施。
普遍禁止
-/
def check_2c25f6946a96_22 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏地下水环境质量考核点位标识和保护设施", true⟩
theorem rule_2c25f6946a96_22 (xs : List Entry) :
    review check_2c25f6946a96_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c25f6946a96_22 x :=
  witness _ _
example : tests check_2c25f6946a96_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第十条（节选）　县级以上人民政府应当按照国家和省有关规定，科学合理划定河道的具体管理范围并予以公布。
县级以上职责
-/
def check_e30c4a30459d_10 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家和省有关规定，科学合理划定河道的具体管理范围并予以公布", false⟩
theorem rule_e30c4a30459d_10 (xs : List Entry) :
    review check_e30c4a30459d_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e30c4a30459d_10 x :=
  witness _ _
example : tests check_e30c4a30459d_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第十一条（节选）　县级以上人民政府水行政主管部门应当按照国家有关规定和管理权限组织编制河湖岸线保护和利用规划，合理划分岸线保护区、保留区和控制利用区，严格管控利用强度和方式。
县级以上职责
-/
def check_e30c4a30459d_11 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "按照国家有关规定和管理权限组织编制河湖岸线保护和利用规划，合理划分岸线保护区、保留区和控制利用区，严格管控利用强度和方式", false⟩
theorem rule_e30c4a30459d_11 (xs : List Entry) :
    review check_e30c4a30459d_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e30c4a30459d_11 x :=
  witness _ _
example : tests check_e30c4a30459d_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d859ee5231b89
原文节选
第三十七条（节选）　县级以上人民政府和测绘地理信息主管部门、网信部门等有关部门应当加强对地图编制、出版、展示、登载和互联网地图服务的监督管理，保证地图质量，维护国家主权、安全和利益。
县级以上职责
-/
def check_e6885318f8d5_37 : Rule := ⟨.countyUp, "县级以上人民政府和测绘地理信息主管部门、网信部门等有关部门", "加强对地图编制、出版、展示、登载和互联网地图服务的监督管理，保证地图质量，维护国家主权、安全和利益", false⟩
theorem rule_e6885318f8d5_37 (xs : List Entry) :
    review check_e6885318f8d5_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6885318f8d5_37 x :=
  witness _ _
example : tests check_e6885318f8d5_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第七条（节选）　任何单位和个人不得干涉价格鉴证机构和人员的正常涉案物价格鉴证活动。
普遍禁止
-/
def check_70c73e77f330_7 : Rule := ⟨.publicActors, "任何单位和个人", "干涉价格鉴证机构和人员的正常涉案物价格鉴证活动", true⟩
theorem rule_70c73e77f330_7 (xs : List Entry) :
    review check_70c73e77f330_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_70c73e77f330_7 x :=
  witness _ _
example : tests check_70c73e77f330_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第三条（节选）　各级人民政府应当把爱国卫生工作纳入国民经济和社会发展的总体规划，使爱国卫生工作更好地为经济建设和社会发展服务。
各级职责
-/
def check_7ef417de5629_3 : Rule := ⟨.localLevels, "各级人民政府", "把爱国卫生工作纳入国民经济和社会发展的总体规划，使爱国卫生工作更好地为经济建设和社会发展服务", false⟩
theorem rule_7ef417de5629_3 (xs : List Entry) :
    review check_7ef417de5629_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7ef417de5629_3 x :=
  witness _ _
example : tests check_7ef417de5629_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第十二条（节选）　县级以上人民政府应当统一规划城市地下综合管廊（沟），为电信线路入地提供条件。
县级以上职责
-/
def check_dd381af9db56_12 : Rule := ⟨.countyUp, "县级以上人民政府", "统一规划城市地下综合管廊（沟），为电信线路入地提供条件", false⟩
theorem rule_dd381af9db56_12 (xs : List Entry) :
    review check_dd381af9db56_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dd381af9db56_12 x :=
  witness _ _
example : tests check_dd381af9db56_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fada6a3bb7
原文节选
第三十三条（节选）　任何单位和个人不得非法阻止、妨碍电信设施产权人进入放置电信设施的场所进行正常维护和管理。
普遍禁止
-/
def check_dd381af9db56_33 : Rule := ⟨.publicActors, "任何单位和个人", "非法阻止、妨碍电信设施产权人进入放置电信设施的场所进行正常维护和管理", true⟩
theorem rule_dd381af9db56_33 (xs : List Entry) :
    review check_dd381af9db56_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dd381af9db56_33 x :=
  witness _ _
example : tests check_dd381af9db56_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当加强畜禽定点屠宰的宣传教育，协助做好畜禽屠宰监督管理工作。
乡镇和街道职责
-/
def check_3ad135230c5a_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强畜禽定点屠宰的宣传教育，协助做好畜禽屠宰监督管理工作", false⟩
theorem rule_3ad135230c5a_6 (xs : List Entry) :
    review check_3ad135230c5a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ad135230c5a_6 x :=
  witness _ _
example : tests check_3ad135230c5a_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第十二条（节选）　任何单位和个人不得冒用或者使用伪造的畜禽定点屠宰证书和畜禽定点屠宰标志牌。
普遍禁止
-/
def check_3ad135230c5a_12 : Rule := ⟨.publicActors, "任何单位和个人", "冒用或者使用伪造的畜禽定点屠宰证书和畜禽定点屠宰标志牌", true⟩
theorem rule_3ad135230c5a_12 (xs : List Entry) :
    review check_3ad135230c5a_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ad135230c5a_12 x :=
  witness _ _
example : tests check_3ad135230c5a_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e334c83f7058f
原文节选
第三十一条（节选）　任何单位和个人不得伪造、变造、买卖、冒用、出租、出借肉品品质检验合格验讫印章、肉品品质检验合格证（标志）。
普遍禁止
-/
def check_3ad135230c5a_31 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、变造、买卖、冒用、出租、出借肉品品质检验合格验讫印章、肉品品质检验合格证（标志）", true⟩
theorem rule_3ad135230c5a_31 (xs : List Entry) :
    review check_3ad135230c5a_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3ad135230c5a_31 x :=
  witness _ _
example : tests check_3ad135230c5a_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第四十五条（节选）　任何单位和个人不得收购或者销售无专用发票的矿产品。
普遍禁止
-/
def check_0ec45ceee83f_45 : Rule := ⟨.publicActors, "任何单位和个人", "收购或者销售无专用发票的矿产品", true⟩
theorem rule_0ec45ceee83f_45 (xs : List Entry) :
    review check_0ec45ceee83f_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ec45ceee83f_45 x :=
  witness _ _
example : tests check_0ec45ceee83f_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3ca6d312754
原文节选
第二十三条（节选）　县级以上人民政府应当推动公共信用信息有序开放，加强与信用服务机构、行业协会、商会以及其他组织的信用信息合作，推动公共信用信息和非公共信用信息在商务、金融、民生等领域融合应用。
县级以上职责
-/
def check_2d20dc786b57_23 : Rule := ⟨.countyUp, "县级以上人民政府", "推动公共信用信息有序开放，加强与信用服务机构、行业协会、商会以及其他组织的信用信息合作，推动公共信用信息和非公共信用信息在商务、金融、民生等领域融合应用", false⟩
theorem rule_2d20dc786b57_23 (xs : List Entry) :
    review check_2d20dc786b57_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d20dc786b57_23 x :=
  witness _ _
example : tests check_2d20dc786b57_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第九条（节选）　社区居民委员会、村民委员会应当设立社会治安综合治理工作站，并由一名负责人分管。
村居委员会职责
-/
def check_ee201675896d_9 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "设立社会治安综合治理工作站，并由一名负责人分管", false⟩
theorem rule_ee201675896d_9 (xs : List Entry) :
    review check_ee201675896d_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ee201675896d_9 x :=
  witness _ _
example : tests check_ee201675896d_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第四十七条（节选）　县级以上人民政府应当设立见义勇为基金，建立支持、保障见义勇为行为工作机制，落实保障措施。
县级以上职责
-/
def check_ee201675896d_47 : Rule := ⟨.countyUp, "县级以上人民政府", "设立见义勇为基金，建立支持、保障见义勇为行为工作机制，落实保障措施", false⟩
theorem rule_ee201675896d_47 (xs : List Entry) :
    review check_ee201675896d_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ee201675896d_47 x :=
  witness _ _
example : tests check_ee201675896d_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826a944693d
原文节选
第二十七条（节选）　县级以上人民政府应当将社区戒毒、社区康复人员管理工作纳入政府购买服务项目，组织禁毒社会工作专业人才参与社区戒毒、社区康复工作。
县级以上职责
-/
def check_f2c9fc2b78f2_27 : Rule := ⟨.countyUp, "县级以上人民政府", "将社区戒毒、社区康复人员管理工作纳入政府购买服务项目，组织禁毒社会工作专业人才参与社区戒毒、社区康复工作", false⟩
theorem rule_f2c9fc2b78f2_27 (xs : List Entry) :
    review check_f2c9fc2b78f2_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2c9fc2b78f2_27 x :=
  witness _ _
example : tests check_f2c9fc2b78f2_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第九条（节选）　县级以上人民政府其他有关行政部门应当制定并实施本部门的科普工作计划，并根据各自的职责，做好相关的科普工作。
县级以上职责
-/
def check_5fb3084b58f7_9 : Rule := ⟨.countyUp, "县级以上人民政府其他有关行政部门", "制定并实施本部门的科普工作计划，并根据各自的职责，做好相关的科普工作", false⟩
theorem rule_5fb3084b58f7_9 (xs : List Entry) :
    review check_5fb3084b58f7_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5fb3084b58f7_9 x :=
  witness _ _
example : tests check_5fb3084b58f7_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第十七条（节选）　县级以上人民政府应当在农民科技节期间，组织开展农民科技竞赛、举办农业科技讲座等活动。
县级以上职责
-/
def check_5fb3084b58f7_17 : Rule := ⟨.countyUp, "县级以上人民政府", "在农民科技节期间，组织开展农民科技竞赛、举办农业科技讲座等活动", false⟩
theorem rule_5fb3084b58f7_17 (xs : List Entry) :
    review check_5fb3084b58f7_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5fb3084b58f7_17 x :=
  witness _ _
example : tests check_5fb3084b58f7_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第四十条（节选）　县级以上人民政府应当利用现有的科技、教育、文化等设施和场所，做好科普工作。
县级以上职责
-/
def check_5fb3084b58f7_40 : Rule := ⟨.countyUp, "县级以上人民政府", "利用现有的科技、教育、文化等设施和场所，做好科普工作", false⟩
theorem rule_5fb3084b58f7_40 (xs : List Entry) :
    review check_5fb3084b58f7_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5fb3084b58f7_40 x :=
  witness _ _
example : tests check_5fb3084b58f7_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第二十条（节选）　县级以上人民政府应当统筹高新技术产业开发区与周边地区的基础设施、公共设施以及其他配套设施的开发建设与利用，支持高新技术产业开发区的建设和发展。
县级以上职责
-/
def check_93e5f2919bfa_20 : Rule := ⟨.countyUp, "县级以上人民政府", "统筹高新技术产业开发区与周边地区的基础设施、公共设施以及其他配套设施的开发建设与利用，支持高新技术产业开发区的建设和发展", false⟩
theorem rule_93e5f2919bfa_20 (xs : List Entry) :
    review check_93e5f2919bfa_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_93e5f2919bfa_20 x :=
  witness _ _
example : tests check_93e5f2919bfa_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第三十条（节选）　县级以上人民政府应当支持金融机构、相关中介服务机构合作建立知识产权质押融资平台，为其提供知识产权质押融资服务。
县级以上职责
-/
def check_93e5f2919bfa_30 : Rule := ⟨.countyUp, "县级以上人民政府", "支持金融机构、相关中介服务机构合作建立知识产权质押融资平台，为其提供知识产权质押融资服务", false⟩
theorem rule_93e5f2919bfa_30 (xs : List Entry) :
    review check_93e5f2919bfa_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_93e5f2919bfa_30 x :=
  witness _ _
example : tests check_93e5f2919bfa_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第四十六条（节选）　县级以上人民政府应当建立科学技术人员供需信息发布制度，鼓励高等学校、科学技术研究开发机构的科学技术人员在不违反有关规定的情况下到企业兼职、挂职，深入农村开展科学技术成果转化活动。
县级以上职责
-/
def check_93e5f2919bfa_46 : Rule := ⟨.countyUp, "县级以上人民政府", "建立科学技术人员供需信息发布制度，鼓励高等学校、科学技术研究开发机构的科学技术人员在不违反有关规定的情况下到企业兼职、挂职，深入农村开展科学技术成果转化活动", false⟩
theorem rule_93e5f2919bfa_46 (xs : List Entry) :
    review check_93e5f2919bfa_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_93e5f2919bfa_46 x :=
  witness _ _
example : tests check_93e5f2919bfa_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02de42d2ef2
原文节选
第五十五条（节选）　县级以上人民政府及财政、科学技术等部门应当按时、足额拨付财政性科学技术资金，并按照《中华人民共和国科学技术进步法》的相关规定，保障资金投入事项。
县级以上职责
-/
def check_93e5f2919bfa_55 : Rule := ⟨.countyUp, "县级以上人民政府及财政、科学技术等部门", "按时、足额拨付财政性科学技术资金，并按照《中华人民共和国科学技术进步法》的相关规定，保障资金投入事项", false⟩
theorem rule_93e5f2919bfa_55 (xs : List Entry) :
    review check_93e5f2919bfa_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_93e5f2919bfa_55 x :=
  witness _ _
example : tests check_93e5f2919bfa_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第二十五条（节选）　县级以上人民政府应当定期通报考核结果。
县级以上职责
-/
def check_edb296c1ed6e_25 : Rule := ⟨.countyUp, "县级以上人民政府", "定期通报考核结果", false⟩
theorem rule_edb296c1ed6e_25 (xs : List Entry) :
    review check_edb296c1ed6e_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_edb296c1ed6e_25 x :=
  witness _ _
example : tests check_edb296c1ed6e_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第九条（节选）　县级以上人民政府应当确保本行政区域内耕地和永久基本农田总量不减少、质量有提高。
县级以上职责
-/
def check_7a7488f3677f_9 : Rule := ⟨.countyUp, "县级以上人民政府", "确保本行政区域内耕地和永久基本农田总量不减少、质量有提高", false⟩
theorem rule_7a7488f3677f_9 (xs : List Entry) :
    review check_7a7488f3677f_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7a7488f3677f_9 x :=
  witness _ _
example : tests check_7a7488f3677f_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第四十九条（节选）　县级以上人民政府发展和改革、农业农村、粮食和物资储备主管部门应当会同有关部门按照有关规定加强粮食安全监测、信息采集等相关工作。
县级以上职责
-/
def check_7a7488f3677f_49 : Rule := ⟨.countyUp, "县级以上人民政府发展和改革、农业农村、粮食和物资储备主管部门", "会同有关部门按照有关规定加强粮食安全监测、信息采集等相关工作", false⟩
theorem rule_7a7488f3677f_49 (xs : List Entry) :
    review check_7a7488f3677f_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7a7488f3677f_49 x :=
  witness _ _
example : tests check_7a7488f3677f_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第九条（节选）　县级以上人民政府应当在农历九月初九老年节和本省敬老月组织开展敬老、养老、助老主题活动。
县级以上职责
-/
def check_73a0691bbe17_9 : Rule := ⟨.countyUp, "县级以上人民政府", "在农历九月初九老年节和本省敬老月组织开展敬老、养老、助老主题活动", false⟩
theorem rule_73a0691bbe17_9 (xs : List Entry) :
    review check_73a0691bbe17_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73a0691bbe17_9 x :=
  witness _ _
example : tests check_73a0691bbe17_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处应当为城乡留守、空巢以及失独老年人、无子女老年人提供生活照料、生产帮助、房屋维修、紧急救援、医疗护理、精神慰藉、文化娱乐等关爱服务。
乡镇和街道职责
-/
def check_73a0691bbe17_32 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "为城乡留守、空巢以及失独老年人、无子女老年人提供生活照料、生产帮助、房屋维修、紧急救援、医疗护理、精神慰藉、文化娱乐等关爱服务", false⟩
theorem rule_73a0691bbe17_32 (xs : List Entry) :
    review check_73a0691bbe17_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73a0691bbe17_32 x :=
  witness _ _
example : tests check_73a0691bbe17_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第三十四条（节选）　县级以上人民政府应当采取有效措施，支持社会力量兴办以长期照料、专业护理和临终关怀服务为主的失能、半失能老年人养护机构。
县级以上职责
-/
def check_73a0691bbe17_34 : Rule := ⟨.countyUp, "县级以上人民政府", "采取有效措施，支持社会力量兴办以长期照料、专业护理和临终关怀服务为主的失能、半失能老年人养护机构", false⟩
theorem rule_73a0691bbe17_34 (xs : List Entry) :
    review check_73a0691bbe17_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73a0691bbe17_34 x :=
  witness _ _
example : tests check_73a0691bbe17_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第三十七条（节选）　县级以上人民政府应当加强夏季养老宣传，搭建异地养老协作平台，与异地养老服务实体或者养老联盟组织建立候鸟式置换性服务合作机制，逐步实现夏季养老宣传促销专业化、市场化。
县级以上职责
-/
def check_73a0691bbe17_37 : Rule := ⟨.countyUp, "县级以上人民政府", "加强夏季养老宣传，搭建异地养老协作平台，与异地养老服务实体或者养老联盟组织建立候鸟式置换性服务合作机制，逐步实现夏季养老宣传促销专业化、市场化", false⟩
theorem rule_73a0691bbe17_37 (xs : List Entry) :
    review check_73a0691bbe17_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73a0691bbe17_37 x :=
  witness _ _
example : tests check_73a0691bbe17_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第五十五条（节选）　任何单位和个人不得安排老年人从事危害其身心健康的活动。
普遍禁止
-/
def check_73a0691bbe17_55 : Rule := ⟨.publicActors, "任何单位和个人", "安排老年人从事危害其身心健康的活动", true⟩
theorem rule_73a0691bbe17_55 (xs : List Entry) :
    review check_73a0691bbe17_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73a0691bbe17_55 x :=
  witness _ _
example : tests check_73a0691bbe17_55 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第七条（节选）　县级以上人民政府应当将耕地数量和质量状况、保护措施等保护目标完成情况作为黑土地保护目标责任考核的内容。
县级以上职责
-/
def check_cb770fcd9e39_7 : Rule := ⟨.countyUp, "县级以上人民政府", "将耕地数量和质量状况、保护措施等保护目标完成情况作为黑土地保护目标责任考核的内容", false⟩
theorem rule_cb770fcd9e39_7 (xs : List Entry) :
    review check_cb770fcd9e39_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb770fcd9e39_7 x :=
  witness _ _
example : tests check_cb770fcd9e39_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第五十一条（节选）　县级以上人民政府应当组织有关部门根据耕地质量、数量和土地等级变化情况，采取相应保护措施。
县级以上职责
-/
def check_cb770fcd9e39_51 : Rule := ⟨.countyUp, "县级以上人民政府", "组织有关部门根据耕地质量、数量和土地等级变化情况，采取相应保护措施", false⟩
theorem rule_cb770fcd9e39_51 (xs : List Entry) :
    review check_cb770fcd9e39_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb770fcd9e39_51 x :=
  witness _ _
example : tests check_cb770fcd9e39_51 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e9995339472b
原文节选
第八条（节选）　县级以上人民政府应当建立水资源承载能力监测预警长效机制。
县级以上职责
-/
def check_98188cfec13d_8 : Rule := ⟨.countyUp, "县级以上人民政府", "建立水资源承载能力监测预警长效机制", false⟩
theorem rule_98188cfec13d_8 (xs : List Entry) :
    review check_98188cfec13d_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_98188cfec13d_8 x :=
  witness _ _
example : tests check_98188cfec13d_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第五十七条（节选）　居民委员会、村民委员会应当向社区居民和村民宣传节能理念和节能知识，增强节能意识，提高节能水平。
村居委员会职责
-/
def check_bfb2189f743e_57 : Rule := ⟨.committees, "居民委员会、村民委员会", "向社区居民和村民宣传节能理念和节能知识，增强节能意识，提高节能水平", false⟩
theorem rule_bfb2189f743e_57 (xs : List Entry) :
    review check_bfb2189f743e_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bfb2189f743e_57 x :=
  witness _ _
example : tests check_bfb2189f743e_57 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第十五条（节选）　村民委员会、居民委员会应当依法设立人民调解委员会，乡镇、街道和企业事业单位、社会团体或者其他组织根据需要依法设立人民调解委员会。
村居委员会职责
-/
def check_018ffe94b876_15 : Rule := ⟨.committees, "村民委员会、居民委员会", "依法设立人民调解委员会，乡镇、街道和企业事业单位、社会团体或者其他组织根据需要依法设立人民调解委员会", false⟩
theorem rule_018ffe94b876_15 (xs : List Entry) :
    review check_018ffe94b876_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_018ffe94b876_15 x :=
  witness _ _
example : tests check_018ffe94b876_15 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第十五条（节选）　任何组织或者个人不得在陆地国界附近通过声音、光照、展示标示物、投掷或者传递物品、放置漂流物或者空飘物等方式从事危害国家安全或者影响我国与邻国友好关系的活动。
普遍禁止
-/
def check_745591c921d2_15 : Rule := ⟨.publicActors, "任何组织或者个人", "在陆地国界附近通过声音、光照、展示标示物、投掷或者传递物品、放置漂流物或者空飘物等方式从事危害国家安全或者影响我国与邻国友好关系的活动", true⟩
theorem rule_745591c921d2_15 (xs : List Entry) :
    review check_745591c921d2_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_745591c921d2_15 x :=
  witness _ _
example : tests check_745591c921d2_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第二十一条（节选）　任何组织或者个人不得擅自从事改变或者可能改变界河（江、湖）走向以及影响或者可能影响水道和航道稳定的活动。
普遍禁止
-/
def check_745591c921d2_21 : Rule := ⟨.publicActors, "任何组织或者个人", "擅自从事改变或者可能改变界河（江、湖）走向以及影响或者可能影响水道和航道稳定的活动", true⟩
theorem rule_745591c921d2_21 (xs : List Entry) :
    review check_745591c921d2_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_745591c921d2_21 x :=
  witness _ _
example : tests check_745591c921d2_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第五十四条（节选）　任何单位和个人不得占用、损毁盲道及设施。
普遍禁止
-/
def check_d3f68cd1e21b_54 : Rule := ⟨.publicActors, "任何单位和个人", "占用、损毁盲道及设施", true⟩
theorem rule_d3f68cd1e21b_54 (xs : List Entry) :
    review check_d3f68cd1e21b_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d3f68cd1e21b_54 x :=
  witness _ _
example : tests check_d3f68cd1e21b_54 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
