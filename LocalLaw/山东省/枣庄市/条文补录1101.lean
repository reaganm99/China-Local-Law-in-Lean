import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第十五条（节选）　市、区（市）人民政府应当引导企业在技术改造实施过程中按照产业规划和布局向园区集聚，支持企业开展异地技术改造，完善产业生态，提升产业竞争优势。
并列四项任务
-/
def check_0d83127593f6_15 : Rule := ⟨"市、区（市）人民政府", "引导企业在技术改造实施过程中按照产业规划和布局向园区集聚", "支持企业开展异地技术改造", ["完善产业生态", "提升产业竞争优势"]⟩
theorem rule_0d83127593f6_15 (x : Record) :
    review check_0d83127593f6_15 x = .missing ↔ gap check_0d83127593f6_15 x :=
  missing_iff check_0d83127593f6_15 x
example : tests check_0d83127593f6_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第二十一条（节选）　市、区（市）人民政府及有关部门应当建立职责明确、科学高效的企业技术改造工作管理机制，优化工作流程，提高管理服务水平。
并列三项任务
-/
def check_0d83127593f6_21 : Rule := ⟨"市、区（市）人民政府及有关部门", "建立职责明确、科学高效的企业技术改造工作管理机制", "优化工作流程", ["提高管理服务水平"]⟩
theorem rule_0d83127593f6_21 (x : Record) :
    review check_0d83127593f6_21 x = .missing ↔ gap check_0d83127593f6_21 x :=
  missing_iff check_0d83127593f6_21 x
example : tests check_0d83127593f6_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第二十六条（节选）　市、区（市）人民政府和人民法院应当建立健全破产审判府院联动机制，协调解决企业破产启动、职工安置、资产处置、信用修复、涉税事项处理等问题，提高审判效率。
并列三项任务
-/
def check_41a42e14d482_26 : Rule := ⟨"市、区（市）人民政府和人民法院", "建立健全破产审判府院联动机制", "协调解决企业破产启动、职工安置、资产处置、信用修复、涉税事项处理等问题", ["提高审判效率"]⟩
theorem rule_41a42e14d482_26 (x : Record) :
    review check_41a42e14d482_26 x = .missing ↔ gap check_41a42e14d482_26 x :=
  missing_iff check_41a42e14d482_26 x
example : tests check_41a42e14d482_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第五十条（节选）　市、区（市）人民代表大会常务委员会应当采取听取和审议专项工作报告、执法检查、专题询问、质询、特定问题调查、备案审查等方式，加强对优化营商环境工作的监督。
并列两项任务
-/
def check_41a42e14d482_50 : Rule := ⟨"市、区（市）人民代表大会常务委员会", "采取听取和审议专项工作报告、执法检查、专题询问、质询、特定问题调查、备案审查等方式", "加强对优化营商环境工作的监督", []⟩
theorem rule_41a42e14d482_50 (x : Record) :
    review check_41a42e14d482_50 x = .missing ↔ gap check_41a42e14d482_50 x :=
  missing_iff check_41a42e14d482_50 x
example : tests check_41a42e14d482_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第八条（节选）　市、区（市）人民政府及其有关部门应当加强传统村落保护的宣传教育，提高全社会对传统村落的保护意识。
并列两项任务
-/
def check_0d3a89d2005b_8 : Rule := ⟨"市、区（市）人民政府及其有关部门", "加强传统村落保护的宣传教育", "提高全社会对传统村落的保护意识", []⟩
theorem rule_0d3a89d2005b_8 (x : Record) :
    review check_0d3a89d2005b_8 x = .missing ↔ gap check_0d3a89d2005b_8 x :=
  missing_iff check_0d3a89d2005b_8 x
example : tests check_0d3a89d2005b_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第二十二条（节选）　市、区（市）人民政府应当完善传统村落道路、供水、供电、通信、生活垃圾与污水处理等基础设施，提高人居环境品质。
并列两项任务
-/
def check_0d3a89d2005b_22 : Rule := ⟨"市、区（市）人民政府", "完善传统村落道路、供水、供电、通信、生活垃圾与污水处理等基础设施", "提高人居环境品质", []⟩
theorem rule_0d3a89d2005b_22 (x : Record) :
    review check_0d3a89d2005b_22 x = .missing ↔ gap check_0d3a89d2005b_22 x :=
  missing_iff check_0d3a89d2005b_22 x
example : tests check_0d3a89d2005b_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第二十条（节选）　区（市）人民政府应当制定农村公路管理养护责任清单，明确有关部门、镇人民政府、街道办事处责任分工，建立健全执法部门与镇人民政府、街道办事处的协作机制，统筹做好农村公路相关工作。
并列四项任务
-/
def check_896bd4a8338d_20 : Rule := ⟨"区（市）人民政府", "制定农村公路管理养护责任清单", "明确有关部门、镇人民政府、街道办事处责任分工", ["建立健全执法部门与镇人民政府、街道办事处的协作机制", "统筹做好农村公路相关工作"]⟩
theorem rule_896bd4a8338d_20 (x : Record) :
    review check_896bd4a8338d_20 x = .missing ↔ gap check_896bd4a8338d_20 x :=
  missing_iff check_896bd4a8338d_20 x
example : tests check_896bd4a8338d_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第三十条（节选）　市、区（市）交通运输主管部门应当加强农村公路智慧化建设，运用大数据、物联网等新技术提升农村公路管理效能和养护水平。
并列两项任务
-/
def check_896bd4a8338d_30 : Rule := ⟨"市、区（市）交通运输主管部门", "加强农村公路智慧化建设", "运用大数据、物联网等新技术提升农村公路管理效能和养护水平", []⟩
theorem rule_896bd4a8338d_30 (x : Record) :
    review check_896bd4a8338d_30 x = .missing ↔ gap check_896bd4a8338d_30 x :=
  missing_iff check_896bd4a8338d_30 x
example : tests check_896bd4a8338d_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文节选
第三十九条（节选）　市、区（市）人民政府应当制定相关政策措施，扶持农村公路运营。
并列两项任务
-/
def check_896bd4a8338d_39 : Rule := ⟨"市、区（市）人民政府", "制定相关政策措施", "扶持农村公路运营", []⟩
theorem rule_896bd4a8338d_39 (x : Record) :
    review check_896bd4a8338d_39 x = .missing ↔ gap check_896bd4a8338d_39 x :=
  missing_iff check_896bd4a8338d_39 x
example : tests check_896bd4a8338d_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文节选
第六条（节选）　市、区（市）人民政府应当加强古树名木保护的文化发掘、科学研究以及成果应用，提高保护管理水平。
并列两项任务
-/
def check_2063620f0223_6 : Rule := ⟨"市、区（市）人民政府", "加强古树名木保护的文化发掘、科学研究以及成果应用", "提高保护管理水平", []⟩
theorem rule_2063620f0223_6 (x : Record) :
    review check_2063620f0223_6 x = .missing ↔ gap check_2063620f0223_6 x :=
  missing_iff check_2063620f0223_6 x
example : tests check_2063620f0223_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市地名管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f7a8bf30dc5
原文节选
第三条（节选）　市、区（市）人民政府应当建立健全地名管理工作协调机制，指导、督促、监督地名管理工作，协调解决地名管理工作中的重大问题。
并列三项任务
-/
def check_5d1fd4a28513_3 : Rule := ⟨"市、区（市）人民政府", "建立健全地名管理工作协调机制", "指导、督促、监督地名管理工作", ["协调解决地名管理工作中的重大问题"]⟩
theorem rule_5d1fd4a28513_3 (x : Record) :
    review check_5d1fd4a28513_3 x = .missing ↔ gap check_5d1fd4a28513_3 x :=
  missing_iff check_5d1fd4a28513_3 x
example : tests check_5d1fd4a28513_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第二十条（节选）　城乡水务、交通运输等部门应当依法履行大运河河道管理、水资源调度、水工程维护等职责，加强大运河水系治理，保障生态基流，开展河道清淤、岸线整治、堤防提标等工作，完善大运河沿线环境基础设施。
并列五项任务
-/
def check_fbddfb168f8a_20 : Rule := ⟨"城乡水务、交通运输等部门", "依法履行大运河河道管理、水资源调度、水工程维护等职责", "加强大运河水系治理", ["保障生态基流", "开展河道清淤、岸线整治、堤防提标等工作", "完善大运河沿线环境基础设施"]⟩
theorem rule_fbddfb168f8a_20 (x : Record) :
    review check_fbddfb168f8a_20 x = .missing ↔ gap check_fbddfb168f8a_20 x :=
  missing_iff check_fbddfb168f8a_20 x
example : tests check_fbddfb168f8a_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第二十九条（节选）　市、区（市）人民政府及有关部门应当统筹大运河文化遗产保护与城乡发展、民生改善的关系，完善基础设施、公共服务设施，改善人居环境，促进遗产保护共治、成果共享。
并列四项任务
-/
def check_fbddfb168f8a_29 : Rule := ⟨"市、区（市）人民政府及有关部门", "统筹大运河文化遗产保护与城乡发展、民生改善的关系", "完善基础设施、公共服务设施", ["改善人居环境", "促进遗产保护共治、成果共享"]⟩
theorem rule_fbddfb168f8a_29 (x : Record) :
    review check_fbddfb168f8a_29 x = .missing ↔ gap check_fbddfb168f8a_29 x :=
  missing_iff check_fbddfb168f8a_29 x
example : tests check_fbddfb168f8a_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第三十八条（节选）　市、区（市）人民政府应当加强大运河文化遗产相关名称、标识和文化品牌的建设、宣传，推动商标、地理标志产品等知识产权保护。
并列两项任务
-/
def check_fbddfb168f8a_38 : Rule := ⟨"市、区（市）人民政府", "加强大运河文化遗产相关名称、标识和文化品牌的建设、宣传", "推动商标、地理标志产品等知识产权保护", []⟩
theorem rule_fbddfb168f8a_38 (x : Record) :
    review check_fbddfb168f8a_38 x = .missing ↔ gap check_fbddfb168f8a_38 x :=
  missing_iff check_fbddfb168f8a_38 x
example : tests check_fbddfb168f8a_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第二十条（节选）　卫生健康、应急管理等部门和医疗机构、红十字会组织应当积极开展社会化救护培训，提升公民救护能力。
并列两项任务
-/
def check_47f0f1481999_20 : Rule := ⟨"卫生健康、应急管理等部门和医疗机构、红十字会组织", "积极开展社会化救护培训", "提升公民救护能力", []⟩
theorem rule_47f0f1481999_20 (x : Record) :
    review check_47f0f1481999_20 x = .missing ↔ gap check_47f0f1481999_20 x :=
  missing_iff check_47f0f1481999_20 x
example : tests check_47f0f1481999_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第六条（节选）　市、区（市）人民政府以及有关部门、燃气经营企业应当加强燃气法律、法规和安全知识宣传，普及燃气设施规范使用和事故紧急处置等基本常识，提高全民的燃气安全意识和应急技能。
并列三项任务
-/
def check_82a418a2be96_6 : Rule := ⟨"市、区（市）人民政府以及有关部门、燃气经营企业", "加强燃气法律、法规和安全知识宣传", "普及燃气设施规范使用和事故紧急处置等基本常识", ["提高全民的燃气安全意识和应急技能"]⟩
theorem rule_82a418a2be96_6 (x : Record) :
    review check_82a418a2be96_6 x = .missing ↔ gap check_82a418a2be96_6 x :=
  missing_iff check_82a418a2be96_6 x
example : tests check_82a418a2be96_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第三十七条（节选）　市、区（市）人民政府应当加强燃气经营、使用以及燃气设施建设的安全管理，明确相关部门安全管理职责分工，加强对相关部门履行燃气管理职责的监督检查。
并列三项任务
-/
def check_82a418a2be96_37 : Rule := ⟨"市、区（市）人民政府", "加强燃气经营、使用以及燃气设施建设的安全管理", "明确相关部门安全管理职责分工", ["加强对相关部门履行燃气管理职责的监督检查"]⟩
theorem rule_82a418a2be96_37 (x : Record) :
    review check_82a418a2be96_37 x = .missing ↔ gap check_82a418a2be96_37 x :=
  missing_iff check_82a418a2be96_37 x
example : tests check_82a418a2be96_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第四十一条（节选）　市、区（市）人民政府应当建立燃气应急储备制度，组织编制燃气应急预案，采取综合措施提高燃气应急保障能力。
并列三项任务
-/
def check_82a418a2be96_41 : Rule := ⟨"市、区（市）人民政府", "建立燃气应急储备制度", "组织编制燃气应急预案", ["采取综合措施提高燃气应急保障能力"]⟩
theorem rule_82a418a2be96_41 (x : Record) :
    review check_82a418a2be96_41 x = .missing ↔ gap check_82a418a2be96_41 x :=
  missing_iff check_82a418a2be96_41 x
example : tests check_82a418a2be96_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第九条（节选）　电梯行业协会、物业行业协会等组织应当加强行业自律，推进行业诚信体系建设，协助做好电梯安全工作。
并列三项任务
-/
def check_89b9dfa76827_9 : Rule := ⟨"电梯行业协会、物业行业协会等组织", "加强行业自律", "推进行业诚信体系建设", ["协助做好电梯安全工作"]⟩
theorem rule_89b9dfa76827_9 (x : Record) :
    review check_89b9dfa76827_9 x = .missing ↔ gap check_89b9dfa76827_9 x :=
  missing_iff check_89b9dfa76827_9 x
example : tests check_89b9dfa76827_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第二十五条（节选）　农业农村、市场监督管理部门和林业主管部门应当加强石榴及其制品质量安全检测和监督管理，提高计量、检验检测、认证认可等质量基础设施水平，促进全产业链质量提升。
并列三项任务
-/
def check_48e95e2d42da_25 : Rule := ⟨"农业农村、市场监督管理部门和林业主管部门", "加强石榴及其制品质量安全检测和监督管理", "提高计量、检验检测、认证认可等质量基础设施水平", ["促进全产业链质量提升"]⟩
theorem rule_48e95e2d42da_25 (x : Record) :
    review check_48e95e2d42da_25 x = .missing ↔ gap check_48e95e2d42da_25 x :=
  missing_iff check_48e95e2d42da_25 x
example : tests check_48e95e2d42da_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第三十一条（节选）　市场监督管理、农业农村、公安等部门应当建立执法协作机制，依法查处制售石榴相关假冒伪劣产品等违法行为，维护石榴产业市场秩序。
并列三项任务
-/
def check_48e95e2d42da_31 : Rule := ⟨"市场监督管理、农业农村、公安等部门", "建立执法协作机制", "依法查处制售石榴相关假冒伪劣产品等违法行为", ["维护石榴产业市场秩序"]⟩
theorem rule_48e95e2d42da_31 (x : Record) :
    review check_48e95e2d42da_31 x = .missing ↔ gap check_48e95e2d42da_31 x :=
  missing_iff check_48e95e2d42da_31 x
example : tests check_48e95e2d42da_31 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第四十条（节选）　市、区（市）人民政府应当加强对石榴产业的政策扶持，加大资金投入，推进科技创新和人才培养，优化产业发展环境，促进石榴产业可持续发展。
并列五项任务
-/
def check_48e95e2d42da_40 : Rule := ⟨"市、区（市）人民政府", "加强对石榴产业的政策扶持", "加大资金投入", ["推进科技创新和人才培养", "优化产业发展环境", "促进石榴产业可持续发展"]⟩
theorem rule_48e95e2d42da_40 (x : Record) :
    review check_48e95e2d42da_40 x = .missing ↔ gap check_48e95e2d42da_40 x :=
  missing_iff check_48e95e2d42da_40 x
example : tests check_48e95e2d42da_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第四十三条（节选）　发展改革、商务、农业农村等部门应当推进石榴冷链物流基础设施建设，健全冷链服务规范和监管保障机制，扩大高品质市场供给。
并列三项任务
-/
def check_48e95e2d42da_43 : Rule := ⟨"发展改革、商务、农业农村等部门", "推进石榴冷链物流基础设施建设", "健全冷链服务规范和监管保障机制", ["扩大高品质市场供给"]⟩
theorem rule_48e95e2d42da_43 (x : Record) :
    review check_48e95e2d42da_43 x = .missing ↔ gap check_48e95e2d42da_43 x :=
  missing_iff check_48e95e2d42da_43 x
example : tests check_48e95e2d42da_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第四十九条（节选）　市、区（市）人民政府应当加大石榴产业招商引资力度，依法制定投资便利化政策，强化土地、项目、资金等方面的支持。
并列三项任务
-/
def check_48e95e2d42da_49 : Rule := ⟨"市、区（市）人民政府", "加大石榴产业招商引资力度", "依法制定投资便利化政策", ["强化土地、项目、资金等方面的支持"]⟩
theorem rule_48e95e2d42da_49 (x : Record) :
    review check_48e95e2d42da_49 x = .missing ↔ gap check_48e95e2d42da_49 x :=
  missing_iff check_48e95e2d42da_49 x
example : tests check_48e95e2d42da_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第五十条（节选）　市、区（市）人民政府应当支持石榴产业全产业链发展，加大链主企业和骨干企业培育，支持农户、大户种植园、农民专业合作社、龙头企业组建枣庄石榴产业化联合体，推动企业跨区域发展，提高产业辐射带动能力。
并列五项任务
-/
def check_48e95e2d42da_50 : Rule := ⟨"市、区（市）人民政府", "支持石榴产业全产业链发展", "加大链主企业和骨干企业培育", ["支持农户、大户种植园、农民专业合作社、龙头企业组建枣庄石榴产业化联合体", "推动企业跨区域发展", "提高产业辐射带动能力"]⟩
theorem rule_48e95e2d42da_50 (x : Record) :
    review check_48e95e2d42da_50 x = .missing ↔ gap check_48e95e2d42da_50 x :=
  missing_iff check_48e95e2d42da_50 x
example : tests check_48e95e2d42da_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第五十二条（节选）　市、区（市）人民政府应当采取保费补贴等措施，支持保险机构适当增加保险品种，探索开展石榴目标价格保险，扩大石榴苗木种植、石榴收入等险种覆盖面。
并列四项任务
-/
def check_48e95e2d42da_52 : Rule := ⟨"市、区（市）人民政府", "采取保费补贴等措施", "支持保险机构适当增加保险品种", ["探索开展石榴目标价格保险", "扩大石榴苗木种植、石榴收入等险种覆盖面"]⟩
theorem rule_48e95e2d42da_52 (x : Record) :
    review check_48e95e2d42da_52 x = .missing ↔ gap check_48e95e2d42da_52 x :=
  missing_iff check_48e95e2d42da_52 x
example : tests check_48e95e2d42da_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文节选
第十二条（节选）　市、区（市）人民政府应当强化科学布局，支持利用现有停车场、港口码头、加油站、新建居民小区等场地资源有序开展充换电基础设施和网络建设。
并列两项任务
-/
def check_b0b9e1d36b95_12 : Rule := ⟨"市、区（市）人民政府", "强化科学布局", "支持利用现有停车场、港口码头、加油站、新建居民小区等场地资源有序开展充换电基础设施和网络建设", []⟩
theorem rule_b0b9e1d36b95_12 (x : Record) :
    review check_b0b9e1d36b95_12 x = .missing ↔ gap check_b0b9e1d36b95_12 x :=
  missing_iff check_b0b9e1d36b95_12 x
example : tests check_b0b9e1d36b95_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第九条（节选）　市、区（市）人民政府以及有关部门应当组织开展饮用水水源保护宣传教育，普及饮用水水源保护法律、法规和科学知识，提高公众饮用水水源保护意识。
并列三项任务
-/
def check_c4070f56d359_9 : Rule := ⟨"市、区（市）人民政府以及有关部门", "组织开展饮用水水源保护宣传教育", "普及饮用水水源保护法律、法规和科学知识", ["提高公众饮用水水源保护意识"]⟩
theorem rule_c4070f56d359_9 (x : Record) :
    review check_c4070f56d359_9 x = .missing ↔ gap check_c4070f56d359_9 x :=
  missing_iff check_c4070f56d359_9 x
example : tests check_c4070f56d359_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第二十五条（节选）　市、区（市）人民政府应当建立饮用水水源水质监测预警预报系统和信息共享机制，完善饮用水水源水量、水质信息管理系统，落实饮用水水源安全评估、监管、检查巡查制度。
并列三项任务
-/
def check_c4070f56d359_25 : Rule := ⟨"市、区（市）人民政府", "建立饮用水水源水质监测预警预报系统和信息共享机制", "完善饮用水水源水量、水质信息管理系统", ["落实饮用水水源安全评估、监管、检查巡查制度"]⟩
theorem rule_c4070f56d359_25 (x : Record) :
    review check_c4070f56d359_25 x = .missing ↔ gap check_c4070f56d359_25 x :=
  missing_iff check_c4070f56d359_25 x
example : tests check_c4070f56d359_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第三十八条（节选）　市、区（市）人民政府应当组织编制饮用水安全突发事件应急预案，建立应急救援队伍，配备应急救援设施设备和物资。
并列三项任务
-/
def check_c4070f56d359_38 : Rule := ⟨"市、区（市）人民政府", "组织编制饮用水安全突发事件应急预案", "建立应急救援队伍", ["配备应急救援设施设备和物资"]⟩
theorem rule_c4070f56d359_38 (x : Record) :
    review check_c4070f56d359_38 x = .missing ↔ gap check_c4070f56d359_38 x :=
  missing_iff check_c4070f56d359_38 x
example : tests check_c4070f56d359_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
