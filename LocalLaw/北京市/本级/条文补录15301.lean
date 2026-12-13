import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第二十二条（节选）　示范区内的企业、高等院校、科研院所承担国家和本市科技重大专项项目（课题），可以按照一定比例在科技重大专项项目（课题）经费中列支间接费用，用于支付实施项目（课题）过程中发生的管理、协调、监督费用，以及其他无法在直接费用中列支的相关费用。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_735b9808b856_22 : Rule :=
  ⟨"示范区内的企业、高等院校、科研院所承担国家和本市科技重大专项项目（课题），", "本分句依上下文确定的适用主体", "", "按照一定比例在科技重大专项项目（课题）经费中列支间接费用，用于支付实施项目（课题）过程中发生的管理、协调、监督费用，以及其他无法在直接费用中列支的相关费用", .choice⟩
theorem rule_735b9808b856_22 (e : Evidence) :
    review check_735b9808b856_22 e = outcome check_735b9808b856_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_735b9808b856_22.context = .yes ∧ e.party check_735b9808b856_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_735b9808b856_22.action = .yes ∧ qualification check_735b9808b856_22 e = .yes :=
  review_iff check_735b9808b856_22 e
example : tests check_735b9808b856_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第三十七条（节选）　市和区、县人民政府及有关部门应当根据国家和本市的有关规定为高端领军人才和高层次人才在企业设立、项目申报、科研条件保障、户口或者居住证办理、房屋购买和租赁等方面提供便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_735b9808b856_37 : Rule :=
  ⟨"市和区、县人民政府及有关部门", "市和区、县人民政府及有关部门", "", "根据国家和本市的有关规定为高端领军人才和高层次人才在企业设立、项目申报、科研条件保障、户口或者居住证办理、房屋购买和租赁等方面提供便利", .duty⟩
theorem rule_735b9808b856_37 (e : Evidence) :
    review check_735b9808b856_37 e = outcome check_735b9808b856_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_735b9808b856_37.context = .yes ∧ e.party check_735b9808b856_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_735b9808b856_37.action = .yes ∧ qualification check_735b9808b856_37 e = .yes :=
  review_iff check_735b9808b856_37 e
example : tests check_735b9808b856_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第三条（节选）　北京国际科技创新中心建设应当构建高效、协同、开放的创新体系，坚持教育、科技、人才一体部署、一体推进，协同推进科技创新与制度创新；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a06ed38236a5_3 : Rule :=
  ⟨"北京国际科技创新中心建设", "北京国际科技创新中心建设", "", "构建高效、协同、开放的创新体系，坚持教育、科技、人才一体部署、一体推进，协同推进科技创新与制度创新", .duty⟩
theorem rule_a06ed38236a5_3 (e : Evidence) :
    review check_a06ed38236a5_3 e = outcome check_a06ed38236a5_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_a06ed38236a5_3.context = .yes ∧ e.party check_a06ed38236a5_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a06ed38236a5_3.action = .yes ∧ qualification check_a06ed38236a5_3 e = .yes :=
  review_iff check_a06ed38236a5_3 e
example : tests check_a06ed38236a5_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第二十五条（节选）　市科学技术部门应当会同有关部门支持建设世界一流新型研发机构，按照新型研发机构的功能定位、研究领域、发展阶段，实施分类管理和差异化绩效评价。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a06ed38236a5_25 : Rule :=
  ⟨"市科学技术部门", "市科学技术部门", "", "会同有关部门支持建设世界一流新型研发机构，按照新型研发机构的功能定位、研究领域、发展阶段，实施分类管理和差异化绩效评价", .duty⟩
theorem rule_a06ed38236a5_25 (e : Evidence) :
    review check_a06ed38236a5_25 e = outcome check_a06ed38236a5_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_a06ed38236a5_25.context = .yes ∧ e.party check_a06ed38236a5_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a06ed38236a5_25.action = .yes ∧ qualification check_a06ed38236a5_25 e = .yes :=
  review_iff check_a06ed38236a5_25 e
example : tests check_a06ed38236a5_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第三十条（节选）　本市建立统筹资源开展关键核心技术攻关的机制，对维护国家安全、社会公共利益急需的重大科技攻关项目，可以创新项目管理方式、布局多条技术路线，组织应急攻关。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a06ed38236a5_30 : Rule :=
  ⟨"本市建立统筹资源开展关键核心技术攻关的机制，对维护国家安全、社会公共利益急需的重大科技攻关项目，", "本分句依上下文确定的适用主体", "", "创新项目管理方式、布局多条技术路线，组织应急攻关", .choice⟩
theorem rule_a06ed38236a5_30 (e : Evidence) :
    review check_a06ed38236a5_30 e = outcome check_a06ed38236a5_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a06ed38236a5_30.context = .yes ∧ e.party check_a06ed38236a5_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a06ed38236a5_30.action = .yes ∧ qualification check_a06ed38236a5_30 e = .yes :=
  review_iff check_a06ed38236a5_30 e
example : tests check_a06ed38236a5_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第六十九条（节选）　本市有关部门应当为组织和个人开展国际科技交流合作提供及时便利的出入境服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a06ed38236a5_69 : Rule :=
  ⟨"本市有关部门", "本市有关部门", "", "为组织和个人开展国际科技交流合作提供及时便利的出入境服务", .duty⟩
theorem rule_a06ed38236a5_69 (e : Evidence) :
    review check_a06ed38236a5_69 e = outcome check_a06ed38236a5_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_a06ed38236a5_69.context = .yes ∧ e.party check_a06ed38236a5_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a06ed38236a5_69.action = .yes ∧ qualification check_a06ed38236a5_69 e = .yes :=
  review_iff check_a06ed38236a5_69 e
example : tests check_a06ed38236a5_69 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第二十三条（节选）　城市副中心应当构建以人为本的交通体系，提升区域交通辐射能力；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6bfe7439702_23 : Rule :=
  ⟨"城市副中心", "本分句依上下文确定的适用主体", "", "构建以人为本的交通体系，提升区域交通辐射能力", .duty⟩
theorem rule_a6bfe7439702_23 (e : Evidence) :
    review check_a6bfe7439702_23 e = outcome check_a6bfe7439702_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6bfe7439702_23.context = .yes ∧ e.party check_a6bfe7439702_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6bfe7439702_23.action = .yes ∧ qualification check_a6bfe7439702_23 e = .yes :=
  review_iff check_a6bfe7439702_23 e
example : tests check_a6bfe7439702_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第十一条（节选）　政府举办的综合医院、妇幼保健机构和有条件的专科医院等应当设置中医药科室，按照要求配备中医医师、中药师、中医或者中西医结合床位；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45fd5cbb52ca_11 : Rule :=
  ⟨"政府举办的综合医院、妇幼保健机构和有条件的专科医院等", "本分句依上下文确定的适用主体", "", "设置中医药科室，按照要求配备中医医师、中药师、中医或者中西医结合床位", .duty⟩
theorem rule_45fd5cbb52ca_11 (e : Evidence) :
    review check_45fd5cbb52ca_11 e = outcome check_45fd5cbb52ca_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_45fd5cbb52ca_11.context = .yes ∧ e.party check_45fd5cbb52ca_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45fd5cbb52ca_11.action = .yes ∧ qualification check_45fd5cbb52ca_11 e = .yes :=
  review_iff check_45fd5cbb52ca_11 e
example : tests check_45fd5cbb52ca_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第四十二条（节选）　市、区中医药主管部门应当定期开展市民中医药文化素养调查和评价。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45fd5cbb52ca_42 : Rule :=
  ⟨"市、区中医药主管部门", "市、区中医药主管部门", "定期", "开展市民中医药文化素养调查和评价", .duty⟩
theorem rule_45fd5cbb52ca_42 (e : Evidence) :
    review check_45fd5cbb52ca_42 e = outcome check_45fd5cbb52ca_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_45fd5cbb52ca_42.context = .yes ∧ e.party check_45fd5cbb52ca_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45fd5cbb52ca_42.action = .yes ∧ qualification check_45fd5cbb52ca_42 e = .yes :=
  review_iff check_45fd5cbb52ca_42 e
example : tests check_45fd5cbb52ca_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第四十七条（节选）　市中医药主管部门应当组织开展中医经典名方的整理研究和推广应用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45fd5cbb52ca_47 : Rule :=
  ⟨"市中医药主管部门", "市中医药主管部门", "", "组织开展中医经典名方的整理研究和推广应用", .duty⟩
theorem rule_45fd5cbb52ca_47 (e : Evidence) :
    review check_45fd5cbb52ca_47 e = outcome check_45fd5cbb52ca_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_45fd5cbb52ca_47.context = .yes ∧ e.party check_45fd5cbb52ca_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45fd5cbb52ca_47.action = .yes ∧ qualification check_45fd5cbb52ca_47 e = .yes :=
  review_iff check_45fd5cbb52ca_47 e
example : tests check_45fd5cbb52ca_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第四条（节选）　事故的处理应当遵循及时、合法、公正的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d83eea7a6cd1_4 : Rule :=
  ⟨"事故的处理", "事故的处理", "", "遵循及时、合法、公正的原则", .duty⟩
theorem rule_d83eea7a6cd1_4 (e : Evidence) :
    review check_d83eea7a6cd1_4 e = outcome check_d83eea7a6cd1_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_d83eea7a6cd1_4.context = .yes ∧ e.party check_d83eea7a6cd1_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d83eea7a6cd1_4.action = .yes ∧ qualification check_d83eea7a6cd1_4 e = .yes :=
  review_iff check_d83eea7a6cd1_4 e
example : tests check_d83eea7a6cd1_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第十二条（节选）　学校教职工在组织学生参加教育教学活动时，应当根据学生的年龄和认知能力对学生进行安全教育；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d83eea7a6cd1_12 : Rule :=
  ⟨"学校教职工在组织学生参加教育教学活动时，", "本分句依上下文确定的适用主体", "", "根据学生的年龄和认知能力对学生进行安全教育", .duty⟩
theorem rule_d83eea7a6cd1_12 (e : Evidence) :
    review check_d83eea7a6cd1_12 e = outcome check_d83eea7a6cd1_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d83eea7a6cd1_12.context = .yes ∧ e.party check_d83eea7a6cd1_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d83eea7a6cd1_12.action = .yes ∧ qualification check_d83eea7a6cd1_12 e = .yes :=
  review_iff check_d83eea7a6cd1_12 e
example : tests check_d83eea7a6cd1_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第四十条（节选）　农业生产经营主体应当按照国家规定科学合理使用农药、化肥。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9233738b5baf_40 : Rule :=
  ⟨"农业生产经营主体", "农业生产经营主体", "", "按照国家规定科学合理使用农药、化肥", .duty⟩
theorem rule_9233738b5baf_40 (e : Evidence) :
    review check_9233738b5baf_40 e = outcome check_9233738b5baf_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_9233738b5baf_40.context = .yes ∧ e.party check_9233738b5baf_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9233738b5baf_40.action = .yes ∧ qualification check_9233738b5baf_40 e = .yes :=
  review_iff check_9233738b5baf_40 e
example : tests check_9233738b5baf_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第四十六条（节选）　乡镇应当设立综合性政务服务中心和村政务服务站点，制定政务服务事项清单和办事指南，优化政务服务流程，依托一体化政务服务平台，提供劳动就业、医疗卫生、养老助残、社会保障、政策咨询等政务服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9233738b5baf_46 : Rule :=
  ⟨"乡镇", "本分句依上下文确定的适用主体", "", "设立综合性政务服务中心和村政务服务站点，制定政务服务事项清单和办事指南，优化政务服务流程，依托一体化政务服务平台，提供劳动就业、医疗卫生、养老助残、社会保障、政策咨询等政务服务", .duty⟩
theorem rule_9233738b5baf_46 (e : Evidence) :
    review check_9233738b5baf_46 e = outcome check_9233738b5baf_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_9233738b5baf_46.context = .yes ∧ e.party check_9233738b5baf_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9233738b5baf_46.action = .yes ∧ qualification check_9233738b5baf_46 e = .yes :=
  review_iff check_9233738b5baf_46 e
example : tests check_9233738b5baf_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第三十三条（节选）　政府免费向已婚育龄夫妻提供避孕药具，避孕药具由村民委员会、居民委员会、机关、企业事业单位、社会团体、其他组织或者有关医疗卫生机构负责发放，卫生健康部门应当加强监督和管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5640cfd8d364_33 : Rule :=
  ⟨"政府免费向已婚育龄夫妻提供避孕药具，避孕药具由村民委员会、居民委员会、机关、企业事业单位、社会团体、其他组织或者有关医疗卫生机构负责发放", "卫生健康部门", "", "加强监督和管理", .duty⟩
theorem rule_5640cfd8d364_33 (e : Evidence) :
    review check_5640cfd8d364_33 e = outcome check_5640cfd8d364_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_5640cfd8d364_33.context = .yes ∧ e.party check_5640cfd8d364_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5640cfd8d364_33.action = .yes ∧ qualification check_5640cfd8d364_33 e = .yes :=
  review_iff check_5640cfd8d364_33 e
example : tests check_5640cfd8d364_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第四十条（节选）　机关、企业事业单位、社会团体、其他组织不落实本条例规定的奖励、假期、优待政策的，有关当事人可以向卫生健康、人力资源社会保障、医疗保障等部门举报；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5640cfd8d364_40 : Rule :=
  ⟨"机关、企业事业单位、社会团体、其他组织不落实本条例规定的奖励、假期、优待政策的", "有关当事人", "", "向卫生健康、人力资源社会保障、医疗保障等部门举报", .choice⟩
theorem rule_5640cfd8d364_40 (e : Evidence) :
    review check_5640cfd8d364_40 e = outcome check_5640cfd8d364_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_5640cfd8d364_40.context = .yes ∧ e.party check_5640cfd8d364_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5640cfd8d364_40.action = .yes ∧ qualification check_5640cfd8d364_40 e = .yes :=
  review_iff check_5640cfd8d364_40 e
example : tests check_5640cfd8d364_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第四十五条（节选）　房屋建筑工程项目和土方作业量大的市政工程项目，项目单位取得项目设计方案审查意见且施工现场具备条件的，可以先期开展土方、护坡、降水等作业；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00d0640f5c72_45 : Rule :=
  ⟨"房屋建筑工程项目和土方作业量大的市政工程项目，项目单位取得项目设计方案审查意见且施工现场具备条件的，", "本分句依上下文确定的适用主体", "", "先期开展土方、护坡、降水等作业", .choice⟩
theorem rule_00d0640f5c72_45 (e : Evidence) :
    review check_00d0640f5c72_45 e = outcome check_00d0640f5c72_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d0640f5c72_45.context = .yes ∧ e.party check_00d0640f5c72_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d0640f5c72_45.action = .yes ∧ qualification check_00d0640f5c72_45 e = .yes :=
  review_iff check_00d0640f5c72_45 e
example : tests check_00d0640f5c72_45 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第五十条（节选）　海关应当公布报关企业整体通关时间；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00d0640f5c72_50 : Rule :=
  ⟨"海关", "本分句依上下文确定的适用主体", "", "公布报关企业整体通关时间", .duty⟩
theorem rule_00d0640f5c72_50 (e : Evidence) :
    review check_00d0640f5c72_50 e = outcome check_00d0640f5c72_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d0640f5c72_50.context = .yes ∧ e.party check_00d0640f5c72_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d0640f5c72_50.action = .yes ∧ qualification check_00d0640f5c72_50 e = .yes :=
  review_iff check_00d0640f5c72_50 e
example : tests check_00d0640f5c72_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第七十四条（节选）　政府及有关部门制定与经营主体生产经营活动密切相关的政策措施，应当进行合法性审查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_00d0640f5c72_74 : Rule :=
  ⟨"政府及有关部门制定与经营主体生产经营活动密切相关的政策措施，", "本分句依上下文确定的适用主体", "", "进行合法性审查", .duty⟩
theorem rule_00d0640f5c72_74 (e : Evidence) :
    review check_00d0640f5c72_74 e = outcome check_00d0640f5c72_74.mode true ↔ e.sameEvent = true ∧
    e.applies check_00d0640f5c72_74.context = .yes ∧ e.party check_00d0640f5c72_74.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00d0640f5c72_74.action = .yes ∧ qualification check_00d0640f5c72_74 e = .yes :=
  review_iff check_00d0640f5c72_74 e
example : tests check_00d0640f5c72_74 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第十五条（节选）　经核准开办的，可以享受国家和本市规定的优惠政策。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_30c186e41709_15 : Rule :=
  ⟨"经核准开办的，", "本分句依上下文确定的适用主体", "", "享受国家和本市规定的优惠政策", .choice⟩
theorem rule_30c186e41709_15 (e : Evidence) :
    review check_30c186e41709_15 e = outcome check_30c186e41709_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_30c186e41709_15.context = .yes ∧ e.party check_30c186e41709_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30c186e41709_15.action = .yes ∧ qualification check_30c186e41709_15 e = .yes :=
  review_iff check_30c186e41709_15 e
example : tests check_30c186e41709_15 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第九条（节选）　政府设立的研发机构、高等院校，可以将其依法取得的职务科技成果的知识产权，以及其他未形成知识产权的职务科技成果的使用、转让、投资等权利，全部或者部分给予科技成果完成人，并同时约定双方科技成果转化收入分配方式。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_832c2986d018_9 : Rule :=
  ⟨"政府设立的研发机构、高等院校，", "本分句依上下文确定的适用主体", "", "将其依法取得的职务科技成果的知识产权，以及其他未形成知识产权的职务科技成果的使用、转让、投资等权利，全部或者部分给予科技成果完成人，并同时约定双方科技成果转化收入分配方式", .choice⟩
theorem rule_832c2986d018_9 (e : Evidence) :
    review check_832c2986d018_9 e = outcome check_832c2986d018_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_832c2986d018_9.context = .yes ∧ e.party check_832c2986d018_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_832c2986d018_9.action = .yes ∧ qualification check_832c2986d018_9 e = .yes :=
  review_iff check_832c2986d018_9 e
example : tests check_832c2986d018_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第二条（节选）　本市的国家机关、政党、社会团体、企业事业单位和保守国家秘密工作（以下简称保密工作）由本市管理的其他单位，以及个人，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b82d056c48b1_2 : Rule :=
  ⟨"本市的国家机关、政党、社会团体、企业事业单位和保守国家秘密工作（以下简称保密工作）由本市管理的其他单位，以及个人，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_b82d056c48b1_2 (e : Evidence) :
    review check_b82d056c48b1_2 e = outcome check_b82d056c48b1_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_b82d056c48b1_2.context = .yes ∧ e.party check_b82d056c48b1_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b82d056c48b1_2.action = .yes ∧ qualification check_b82d056c48b1_2 e = .yes :=
  review_iff check_b82d056c48b1_2 e
example : tests check_b82d056c48b1_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第七条（节选）　机关、单位应当按照国家规定设立或者明确保密工作机构，配备必要工作力量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b82d056c48b1_7 : Rule :=
  ⟨"机关、单位", "机关、单位", "", "按照国家规定设立或者明确保密工作机构，配备必要工作力量", .duty⟩
theorem rule_b82d056c48b1_7 (e : Evidence) :
    review check_b82d056c48b1_7 e = outcome check_b82d056c48b1_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b82d056c48b1_7.context = .yes ∧ e.party check_b82d056c48b1_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b82d056c48b1_7.action = .yes ∧ qualification check_b82d056c48b1_7 e = .yes :=
  review_iff check_b82d056c48b1_7 e
example : tests check_b82d056c48b1_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第二十七条（节选）　机关、单位应当建立健全信息公开保密审查制度，指定机构或者人员负责保密审查工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b82d056c48b1_27 : Rule :=
  ⟨"机关、单位", "机关、单位", "", "建立健全信息公开保密审查制度，指定机构或者人员负责保密审查工作", .duty⟩
theorem rule_b82d056c48b1_27 (e : Evidence) :
    review check_b82d056c48b1_27 e = outcome check_b82d056c48b1_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b82d056c48b1_27.context = .yes ∧ e.party check_b82d056c48b1_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b82d056c48b1_27.action = .yes ∧ qualification check_b82d056c48b1_27 e = .yes :=
  review_iff check_b82d056c48b1_27 e
example : tests check_b82d056c48b1_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第三十一条（节选）　机关、单位应当与经批准知悉国家秘密的境外人员签订保密协议，督促其履行保密协议、遵守保密管理规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b82d056c48b1_31 : Rule :=
  ⟨"机关、单位", "机关、单位", "", "与经批准知悉国家秘密的境外人员签订保密协议，督促其履行保密协议、遵守保密管理规定", .duty⟩
theorem rule_b82d056c48b1_31 (e : Evidence) :
    review check_b82d056c48b1_31 e = outcome check_b82d056c48b1_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_b82d056c48b1_31.context = .yes ∧ e.party check_b82d056c48b1_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b82d056c48b1_31.action = .yes ∧ qualification check_b82d056c48b1_31 e = .yes :=
  review_iff check_b82d056c48b1_31 e
example : tests check_b82d056c48b1_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第三十二条（节选）　机关、单位应当加强对其驻外机构和出国（境）团组的保密管理，指定专人负责保密工作，严格出国（境）人员审查，开展保密教育培训，加强保密技术防护。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b82d056c48b1_32 : Rule :=
  ⟨"机关、单位", "机关、单位", "", "加强对其驻外机构和出国（境）团组的保密管理，指定专人负责保密工作，严格出国（境）人员审查，开展保密教育培训，加强保密技术防护", .duty⟩
theorem rule_b82d056c48b1_32 (e : Evidence) :
    review check_b82d056c48b1_32 e = outcome check_b82d056c48b1_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_b82d056c48b1_32.context = .yes ∧ e.party check_b82d056c48b1_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b82d056c48b1_32.action = .yes ∧ qualification check_b82d056c48b1_32 e = .yes :=
  review_iff check_b82d056c48b1_32 e
example : tests check_b82d056c48b1_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第三十三条（节选）　机关、单位应当向保密行政管理部门报送本机关、本单位年度保密工作情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b82d056c48b1_33 : Rule :=
  ⟨"机关、单位", "机关、单位", "", "向保密行政管理部门报送本机关、本单位年度保密工作情况", .duty⟩
theorem rule_b82d056c48b1_33 (e : Evidence) :
    review check_b82d056c48b1_33 e = outcome check_b82d056c48b1_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_b82d056c48b1_33.context = .yes ∧ e.party check_b82d056c48b1_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b82d056c48b1_33.action = .yes ∧ qualification check_b82d056c48b1_33 e = .yes :=
  review_iff check_b82d056c48b1_33 e
example : tests check_b82d056c48b1_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第三十三条（节选）　市公安交通管理部门、市公路管理机构、市道路运输管理机构等部门对车辆进行超载超限检测时，被检测车辆应当予以配合；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_45c91a7b44e6_33 : Rule :=
  ⟨"市公安交通管理部门、市公路管理机构、市道路运输管理机构等部门对车辆进行超载超限检测时，被检测车辆", "本分句依上下文确定的适用主体", "", "予以配合", .duty⟩
theorem rule_45c91a7b44e6_33 (e : Evidence) :
    review check_45c91a7b44e6_33 e = outcome check_45c91a7b44e6_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_45c91a7b44e6_33.context = .yes ∧ e.party check_45c91a7b44e6_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45c91a7b44e6_33.action = .yes ∧ qualification check_45c91a7b44e6_33 e = .yes :=
  review_iff check_45c91a7b44e6_33 e
example : tests check_45c91a7b44e6_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第四条（节选）　市和区、县、乡、镇人民政府以及街道办事处，应当建立由公安、工商行政管理、畜牧兽医、卫生等行政部门和城市管理综合执法组织组成的养犬管理协调工作机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6ae6edc5ea8_4 : Rule :=
  ⟨"市和区、县、乡、镇人民政府以及街道办事处，", "本分句依上下文确定的适用主体", "", "建立由公安、工商行政管理、畜牧兽医、卫生等行政部门和城市管理综合执法组织组成的养犬管理协调工作机制", .duty⟩
theorem rule_c6ae6edc5ea8_4 (e : Evidence) :
    review check_c6ae6edc5ea8_4 e = outcome check_c6ae6edc5ea8_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6ae6edc5ea8_4.context = .yes ∧ e.party check_c6ae6edc5ea8_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6ae6edc5ea8_4.action = .yes ∧ qualification check_c6ae6edc5ea8_4 e = .yes :=
  review_iff check_c6ae6edc5ea8_4 e
example : tests check_c6ae6edc5ea8_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第五条（节选）　街道办事处、乡镇人民政府以及居民委员会、村民委员会，应当在居民、村民中开展依法养犬、文明养犬的宣传教育和培训工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c6ae6edc5ea8_5 : Rule :=
  ⟨"街道办事处、乡镇人民政府以及居民委员会、村民委员会，", "本分句依上下文确定的适用主体", "", "在居民、村民中开展依法养犬、文明养犬的宣传教育和培训工作", .duty⟩
theorem rule_c6ae6edc5ea8_5 (e : Evidence) :
    review check_c6ae6edc5ea8_5 e = outcome check_c6ae6edc5ea8_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_c6ae6edc5ea8_5.context = .yes ∧ e.party check_c6ae6edc5ea8_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c6ae6edc5ea8_5.action = .yes ∧ qualification check_c6ae6edc5ea8_5 e = .yes :=
  review_iff check_c6ae6edc5ea8_5 e
example : tests check_c6ae6edc5ea8_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第二十二条（节选）　养老机构、养老服务中心、养老服务站可以按照建设用地功能混合使用的有关规定，为护理站等医疗卫生机构入驻提供场地。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a5d1e412c3da_22 : Rule :=
  ⟨"养老机构、养老服务中心、养老服务站", "本分句依上下文确定的适用主体", "", "按照建设用地功能混合使用的有关规定，为护理站等医疗卫生机构入驻提供场地", .choice⟩
theorem rule_a5d1e412c3da_22 (e : Evidence) :
    review check_a5d1e412c3da_22 e = outcome check_a5d1e412c3da_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a5d1e412c3da_22.context = .yes ∧ e.party check_a5d1e412c3da_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a5d1e412c3da_22.action = .yes ∧ qualification check_a5d1e412c3da_22 e = .yes :=
  review_iff check_a5d1e412c3da_22 e
example : tests check_a5d1e412c3da_22 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第四十条（节选）　农业机械操作人员在农业机械作业前，应当对农业机械进行安全查验；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7a1870422274_40 : Rule :=
  ⟨"农业机械操作人员在农业机械作业前，", "本分句依上下文确定的适用主体", "", "对农业机械进行安全查验", .duty⟩
theorem rule_7a1870422274_40 (e : Evidence) :
    review check_7a1870422274_40 e = outcome check_7a1870422274_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a1870422274_40.context = .yes ∧ e.party check_7a1870422274_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a1870422274_40.action = .yes ∧ qualification check_7a1870422274_40 e = .yes :=
  review_iff check_7a1870422274_40 e
example : tests check_7a1870422274_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第二十四条（节选）　乡联社、村合作社及其经营单位生产经营的农工副产品、半成品、种子、化肥、农药、燃料、原材料、机械零配件和未列入固定资产的低值易耗品等，应当明确专人保管，建立健全产品物资入库、出库、保管、领用制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e89f1cef2b5d_24 : Rule :=
  ⟨"乡联社、村合作社及其经营单位生产经营的农工副产品、半成品、种子、化肥、农药、燃料、原材料、机械零配件和未列入固定资产的低值易耗品等，", "本分句依上下文确定的适用主体", "", "明确专人保管，建立健全产品物资入库、出库、保管、领用制度", .duty⟩
theorem rule_e89f1cef2b5d_24 (e : Evidence) :
    review check_e89f1cef2b5d_24 e = outcome check_e89f1cef2b5d_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e89f1cef2b5d_24.context = .yes ∧ e.party check_e89f1cef2b5d_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e89f1cef2b5d_24.action = .yes ∧ qualification check_e89f1cef2b5d_24 e = .yes :=
  review_iff check_e89f1cef2b5d_24 e
example : tests check_e89f1cef2b5d_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第九条（节选）　旅游客运汽车驾驶员还必须连续从事3年以上大、中型客车驾驶工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c78ade3f8e20_9 : Rule :=
  ⟨"旅游客运汽车驾驶员还", "本分句依上下文确定的适用主体", "", "连续从事3年以上大、中型客车驾驶工作", .duty⟩
theorem rule_c78ade3f8e20_9 (e : Evidence) :
    review check_c78ade3f8e20_9 e = outcome check_c78ade3f8e20_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c78ade3f8e20_9.context = .yes ∧ e.party check_c78ade3f8e20_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c78ade3f8e20_9.action = .yes ∧ qualification check_c78ade3f8e20_9 e = .yes :=
  review_iff check_c78ade3f8e20_9 e
example : tests check_c78ade3f8e20_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第四十二条（节选）　正式代表候选人的人数，应当多于应选代表名额三分之一至一倍。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca5e1d356da0_42 : Rule :=
  ⟨"正式代表候选人的人数，", "本分句依上下文确定的适用主体", "", "多于应选代表名额三分之一至一倍", .duty⟩
theorem rule_ca5e1d356da0_42 (e : Evidence) :
    review check_ca5e1d356da0_42 e = outcome check_ca5e1d356da0_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca5e1d356da0_42.context = .yes ∧ e.party check_ca5e1d356da0_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca5e1d356da0_42.action = .yes ∧ qualification check_ca5e1d356da0_42 e = .yes :=
  review_iff check_ca5e1d356da0_42 e
example : tests check_ca5e1d356da0_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第十五条（节选）　医院应当根据医院规模、病床数、日均门诊量等实际情况，按照规定标准配备专职治安保卫人员及相应器械和装备，对门诊、住院部等区域开展安全巡查，对急诊等重点区域24小时值守。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_407049c81aa3_15 : Rule :=
  ⟨"医院", "本分句依上下文确定的适用主体", "", "根据医院规模、病床数、日均门诊量等实际情况，按照规定标准配备专职治安保卫人员及相应器械和装备，对门诊、住院部等区域开展安全巡查，对急诊等重点区域24小时值守", .duty⟩
theorem rule_407049c81aa3_15 (e : Evidence) :
    review check_407049c81aa3_15 e = outcome check_407049c81aa3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_407049c81aa3_15.context = .yes ∧ e.party check_407049c81aa3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_407049c81aa3_15.action = .yes ∧ qualification check_407049c81aa3_15 e = .yes :=
  review_iff check_407049c81aa3_15 e
example : tests check_407049c81aa3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第十六条（节选）　医务人员触发一键报警装置，民警和医院治安保卫人员应当立即到现场核实情况，果断制止违法行为，将违法行为人带离现场。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_407049c81aa3_16 : Rule :=
  ⟨"医务人员触发一键报警装置", "民警和医院治安保卫人员", "立即", "到现场核实情况，果断制止违法行为，将违法行为人带离现场", .duty⟩
theorem rule_407049c81aa3_16 (e : Evidence) :
    review check_407049c81aa3_16 e = outcome check_407049c81aa3_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_407049c81aa3_16.context = .yes ∧ e.party check_407049c81aa3_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_407049c81aa3_16.action = .yes ∧ qualification check_407049c81aa3_16 e = .yes :=
  review_iff check_407049c81aa3_16 e
example : tests check_407049c81aa3_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第二十一条（节选）　医院治安保卫人员应当及时制止对医务人员的辱骂、威胁、恐吓等行为；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_407049c81aa3_21 : Rule :=
  ⟨"医院治安保卫人员", "医院治安保卫人员", "及时", "制止对医务人员的辱骂、威胁、恐吓等行为", .duty⟩
theorem rule_407049c81aa3_21 (e : Evidence) :
    review check_407049c81aa3_21 e = outcome check_407049c81aa3_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_407049c81aa3_21.context = .yes ∧ e.party check_407049c81aa3_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_407049c81aa3_21.action = .yes ∧ qualification check_407049c81aa3_21 e = .yes :=
  review_iff check_407049c81aa3_21 e
example : tests check_407049c81aa3_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第十六条（节选）　产生危险废物的企业事业单位和其他生产经营者没有自行利用、处置能力的，应当将产生的危险废物委托有资质单位收集、运输、利用、处置，对受托方的主体资格和技术能力进行核实，并签订书面合同。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7a45bffd17e_16 : Rule :=
  ⟨"产生危险废物的企业事业单位和其他生产经营者没有自行利用、处置能力的，", "本分句依上下文确定的适用主体", "", "将产生的危险废物委托有资质单位收集、运输、利用、处置，对受托方的主体资格和技术能力进行核实，并签订书面合同", .duty⟩
theorem rule_e7a45bffd17e_16 (e : Evidence) :
    review check_e7a45bffd17e_16 e = outcome check_e7a45bffd17e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7a45bffd17e_16.context = .yes ∧ e.party check_e7a45bffd17e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7a45bffd17e_16.action = .yes ∧ qualification check_e7a45bffd17e_16 e = .yes :=
  review_iff check_e7a45bffd17e_16 e
example : tests check_e7a45bffd17e_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第三十条（节选）　机动车维修企业办理机动车维修经营备案手续时，应当有明确的危险废物污染防治措施和管理制度，具备符合条件的危险废物专用贮存设施、场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7a45bffd17e_30 : Rule :=
  ⟨"机动车维修企业办理机动车维修经营备案手续时，", "本分句依上下文确定的适用主体", "", "有明确的危险废物污染防治措施和管理制度，具备符合条件的危险废物专用贮存设施、场所", .duty⟩
theorem rule_e7a45bffd17e_30 (e : Evidence) :
    review check_e7a45bffd17e_30 e = outcome check_e7a45bffd17e_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7a45bffd17e_30.context = .yes ∧ e.party check_e7a45bffd17e_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7a45bffd17e_30.action = .yes ∧ qualification check_e7a45bffd17e_30 e = .yes :=
  review_iff check_e7a45bffd17e_30 e
example : tests check_e7a45bffd17e_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第三十一条（节选）　废旧机动车、废弃电器电子产品拆解单位应当对拆解过程中产生的危险废物分类收集、贮存，交有危险废物经营许可证的单位回收利用、处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7a45bffd17e_31 : Rule :=
  ⟨"废旧机动车、废弃电器电子产品拆解单位", "废旧机动车、废弃电器电子产品拆解单位", "", "对拆解过程中产生的危险废物分类收集、贮存，交有危险废物经营许可证的单位回收利用、处置", .duty⟩
theorem rule_e7a45bffd17e_31 (e : Evidence) :
    review check_e7a45bffd17e_31 e = outcome check_e7a45bffd17e_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7a45bffd17e_31.context = .yes ∧ e.party check_e7a45bffd17e_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7a45bffd17e_31.action = .yes ∧ qualification check_e7a45bffd17e_31 e = .yes :=
  review_iff check_e7a45bffd17e_31 e
example : tests check_e7a45bffd17e_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第三十三条（节选）　政府机关、企业事业单位及社会团体对其产生的废弃荧光灯管，应当单独收集、贮存，定期交有危险废物经营许可证的单位回收利用、处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7a45bffd17e_33 : Rule :=
  ⟨"政府机关、企业事业单位及社会团体对其产生的废弃荧光灯管，", "本分句依上下文确定的适用主体", "", "单独收集、贮存，定期交有危险废物经营许可证的单位回收利用、处置", .duty⟩
theorem rule_e7a45bffd17e_33 (e : Evidence) :
    review check_e7a45bffd17e_33 e = outcome check_e7a45bffd17e_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7a45bffd17e_33.context = .yes ∧ e.party check_e7a45bffd17e_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7a45bffd17e_33.action = .yes ∧ qualification check_e7a45bffd17e_33 e = .yes :=
  review_iff check_e7a45bffd17e_33 e
example : tests check_e7a45bffd17e_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第四十八条（节选）　执法机关在查处危险废物污染环境违法行为过程中，发现公职人员涉嫌贪污贿赂、失职渎职等职务违法或者职务犯罪的问题线索，应当移送监察机关。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7a45bffd17e_48 : Rule :=
  ⟨"执法机关在查处危险废物污染环境违法行为过程中，发现公职人员涉嫌贪污贿赂、失职渎职等职务违法或者职务犯罪的问题线索，", "本分句依上下文确定的适用主体", "", "移送监察机关", .duty⟩
theorem rule_e7a45bffd17e_48 (e : Evidence) :
    review check_e7a45bffd17e_48 e = outcome check_e7a45bffd17e_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7a45bffd17e_48.context = .yes ∧ e.party check_e7a45bffd17e_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7a45bffd17e_48.action = .yes ∧ qualification check_e7a45bffd17e_48 e = .yes :=
  review_iff check_e7a45bffd17e_48 e
example : tests check_e7a45bffd17e_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第十九条（节选）　发展改革、生态环境、城市管理、农业农村、园林绿化、交通等部门应当统筹生物质能开发利用与生态环境保护，科学指导农林废弃物、生活垃圾等生物质资源开发利用项目建设，支持生物质能合理用于发电、供热、交通等领域。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b70f2588d1a3_19 : Rule :=
  ⟨"发展改革、生态环境、城市管理、农业农村、园林绿化、交通等部门", "发展改革、生态环境、城市管理、农业农村、园林绿化、交通等部门", "", "统筹生物质能开发利用与生态环境保护，科学指导农林废弃物、生活垃圾等生物质资源开发利用项目建设，支持生物质能合理用于发电、供热、交通等领域", .duty⟩
theorem rule_b70f2588d1a3_19 (e : Evidence) :
    review check_b70f2588d1a3_19 e = outcome check_b70f2588d1a3_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b70f2588d1a3_19.context = .yes ∧ e.party check_b70f2588d1a3_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b70f2588d1a3_19.action = .yes ∧ qualification check_b70f2588d1a3_19 e = .yes :=
  review_iff check_b70f2588d1a3_19 e
example : tests check_b70f2588d1a3_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第十条（节选）　市司法行政部门应当会同相关行政管理部门和协会商会等根据国家规定的司法鉴定登记事项和条件，制定本市相关规范，并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_366595abd7c7_10 : Rule :=
  ⟨"市司法行政部门", "市司法行政部门", "", "会同相关行政管理部门和协会商会等根据国家规定的司法鉴定登记事项和条件，制定本市相关规范，并向社会公布", .duty⟩
theorem rule_366595abd7c7_10 (e : Evidence) :
    review check_366595abd7c7_10 e = outcome check_366595abd7c7_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_366595abd7c7_10.context = .yes ∧ e.party check_366595abd7c7_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_366595abd7c7_10.action = .yes ∧ qualification check_366595abd7c7_10 e = .yes :=
  review_iff check_366595abd7c7_10 e
example : tests check_366595abd7c7_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第三十条（节选）　司法行政部门应当按照国家和本市规定及时调查处理，并将处理结果书面告知投诉人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_366595abd7c7_30 : Rule :=
  ⟨"司法行政部门", "司法行政部门", "", "按照国家和本市规定及时调查处理，并将处理结果书面告知投诉人", .duty⟩
theorem rule_366595abd7c7_30 (e : Evidence) :
    review check_366595abd7c7_30 e = outcome check_366595abd7c7_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_366595abd7c7_30.context = .yes ∧ e.party check_366595abd7c7_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_366595abd7c7_30.action = .yes ∧ qualification check_366595abd7c7_30 e = .yes :=
  review_iff check_366595abd7c7_30 e
example : tests check_366595abd7c7_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第三十二条（节选）　司法行政部门就日常监督检查和投诉调查处理中发现的问题，应当对司法鉴定机构负责人、司法鉴定人进行约谈、提出整改要求；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_366595abd7c7_32 : Rule :=
  ⟨"司法行政部门就日常监督检查和投诉调查处理中发现的问题，", "本分句依上下文确定的适用主体", "", "对司法鉴定机构负责人、司法鉴定人进行约谈、提出整改要求", .duty⟩
theorem rule_366595abd7c7_32 (e : Evidence) :
    review check_366595abd7c7_32 e = outcome check_366595abd7c7_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_366595abd7c7_32.context = .yes ∧ e.party check_366595abd7c7_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_366595abd7c7_32.action = .yes ∧ qualification check_366595abd7c7_32 e = .yes :=
  review_iff check_366595abd7c7_32 e
example : tests check_366595abd7c7_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第三条（节选）　常务委员会行使监督职权，应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规得到全面有效实施，确保行政权、监察权、审判权、检察权依法正确行使。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_40a96db71e92_3 : Rule :=
  ⟨"常务委员会行使监督职权，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，坚持中国特色社会主义道路，确保宪法和法律、法规得到全面有效实施，确保行政权、监察权、审判权、检察权依法正确行使", .duty⟩
theorem rule_40a96db71e92_3 (e : Evidence) :
    review check_40a96db71e92_3 e = outcome check_40a96db71e92_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_40a96db71e92_3.context = .yes ∧ e.party check_40a96db71e92_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_40a96db71e92_3.action = .yes ∧ qualification check_40a96db71e92_3 e = .yes :=
  review_iff check_40a96db71e92_3 e
example : tests check_40a96db71e92_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第十四条（节选）　农业农村、园林绿化等部门应当制定年度农药、化肥用量控制计划；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d51425112e1d_14 : Rule :=
  ⟨"农业农村、园林绿化等部门", "农业农村、园林绿化等部门", "", "制定年度农药、化肥用量控制计划", .duty⟩
theorem rule_d51425112e1d_14 (e : Evidence) :
    review check_d51425112e1d_14 e = outcome check_d51425112e1d_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d51425112e1d_14.context = .yes ∧ e.party check_d51425112e1d_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d51425112e1d_14.action = .yes ∧ qualification check_d51425112e1d_14 e = .yes :=
  review_iff check_d51425112e1d_14 e
example : tests check_d51425112e1d_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第二十条（节选）　种植食用农产品的园地和林地使用者，应当按照循环利用的原则，科学规划种养结构，合理施肥，鼓励有机肥合理达标使用，安全使用农药，使用符合农田灌溉用水水质标准的灌溉水。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d51425112e1d_20 : Rule :=
  ⟨"种植食用农产品的园地和林地使用者，", "本分句依上下文确定的适用主体", "", "按照循环利用的原则，科学规划种养结构，合理施肥，鼓励有机肥合理达标使用，安全使用农药，使用符合农田灌溉用水水质标准的灌溉水", .duty⟩
theorem rule_d51425112e1d_20 (e : Evidence) :
    review check_d51425112e1d_20 e = outcome check_d51425112e1d_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d51425112e1d_20.context = .yes ∧ e.party check_d51425112e1d_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d51425112e1d_20.action = .yes ∧ qualification check_d51425112e1d_20 e = .yes :=
  review_iff check_d51425112e1d_20 e
example : tests check_d51425112e1d_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第二十九条（节选）　地方金融监督管理部门可以根据需要聘请会计师事务所、律师事务所等专业机构协助监督检查工作，并与其签署保密协议。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_29dd9e4fd8af_29 : Rule :=
  ⟨"地方金融监督管理部门", "地方金融监督管理部门", "", "根据需要聘请会计师事务所、律师事务所等专业机构协助监督检查工作，并与其签署保密协议", .choice⟩
theorem rule_29dd9e4fd8af_29 (e : Evidence) :
    review check_29dd9e4fd8af_29 e = outcome check_29dd9e4fd8af_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_29dd9e4fd8af_29.context = .yes ∧ e.party check_29dd9e4fd8af_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_29dd9e4fd8af_29.action = .yes ∧ qualification check_29dd9e4fd8af_29 e = .yes :=
  review_iff check_29dd9e4fd8af_29 e
example : tests check_29dd9e4fd8af_29 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第五条（节选）　本市城乡规划和建设应当坚持以人民为中心，坚持首都城市战略定位，实施以疏解北京非首都功能为重点的京津冀协同发展战略；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6265f046b122_5 : Rule :=
  ⟨"本市城乡规划和建设", "本市城乡规划和建设", "", "坚持以人民为中心，坚持首都城市战略定位，实施以疏解北京非首都功能为重点的京津冀协同发展战略", .duty⟩
theorem rule_6265f046b122_5 (e : Evidence) :
    review check_6265f046b122_5 e = outcome check_6265f046b122_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_6265f046b122_5.context = .yes ∧ e.party check_6265f046b122_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6265f046b122_5.action = .yes ∧ qualification check_6265f046b122_5 e = .yes :=
  review_iff check_6265f046b122_5 e
example : tests check_6265f046b122_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第四十八条（节选）　市规划自然资源部门应当制定具体规则，明确用途转换和兼容使用的正负面清单、比例管控等政策要求和技术标准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_491eeed24ef3_48 : Rule :=
  ⟨"市规划自然资源部门", "市规划自然资源部门", "", "制定具体规则，明确用途转换和兼容使用的正负面清单、比例管控等政策要求和技术标准", .duty⟩
theorem rule_491eeed24ef3_48 (e : Evidence) :
    review check_491eeed24ef3_48 e = outcome check_491eeed24ef3_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_491eeed24ef3_48.context = .yes ∧ e.party check_491eeed24ef3_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_491eeed24ef3_48.action = .yes ∧ qualification check_491eeed24ef3_48 e = .yes :=
  review_iff check_491eeed24ef3_48 e
example : tests check_491eeed24ef3_48 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第四十二条（节选）　举办活动的人民政府应当按照本条例的有关规定，制定严格的安全保卫工作方案，并组织实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6975d7e377d9_42 : Rule :=
  ⟨"举办活动的人民政府", "举办活动的人民政府", "", "按照本条例的有关规定，制定严格的安全保卫工作方案，并组织实施", .duty⟩
theorem rule_6975d7e377d9_42 (e : Evidence) :
    review check_6975d7e377d9_42 e = outcome check_6975d7e377d9_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_6975d7e377d9_42.context = .yes ∧ e.party check_6975d7e377d9_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6975d7e377d9_42.action = .yes ∧ qualification check_6975d7e377d9_42 e = .yes :=
  review_iff check_6975d7e377d9_42 e
example : tests check_6975d7e377d9_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第十一条（节选）　父母或者其他监护人对学龄前儿童的教育负有首要责任，应当为儿童身心健康成长创造良好的家庭教育环境，学习科学的教育方法，与学前教育及其相关的机构互相配合，促进儿童全面发展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d5ae69b36cc_11 : Rule :=
  ⟨"父母或者其他监护人对学龄前儿童的教育负有首要责任，", "本分句依上下文确定的适用主体", "", "为儿童身心健康成长创造良好的家庭教育环境，学习科学的教育方法，与学前教育及其相关的机构互相配合，促进儿童全面发展", .duty⟩
theorem rule_6d5ae69b36cc_11 (e : Evidence) :
    review check_6d5ae69b36cc_11 e = outcome check_6d5ae69b36cc_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d5ae69b36cc_11.context = .yes ∧ e.party check_6d5ae69b36cc_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d5ae69b36cc_11.action = .yes ∧ qualification check_6d5ae69b36cc_11 e = .yes :=
  review_iff check_6d5ae69b36cc_11 e
example : tests check_6d5ae69b36cc_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a943a4bd7
原文节选
第十七条（节选）　从事家庭看护学龄前儿童的从业人员，应当在所在社区接受有关保育与教育的知识及方法的培训，每年定期到卫生计生行政部门指定的医疗保健机构进行健康检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6d5ae69b36cc_17 : Rule :=
  ⟨"从事家庭看护学龄前儿童的从业人员，", "本分句依上下文确定的适用主体", "", "在所在社区接受有关保育与教育的知识及方法的培训，每年定期到卫生计生行政部门指定的医疗保健机构进行健康检查", .duty⟩
theorem rule_6d5ae69b36cc_17 (e : Evidence) :
    review check_6d5ae69b36cc_17 e = outcome check_6d5ae69b36cc_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_6d5ae69b36cc_17.context = .yes ∧ e.party check_6d5ae69b36cc_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6d5ae69b36cc_17.action = .yes ∧ qualification check_6d5ae69b36cc_17 e = .yes :=
  review_iff check_6d5ae69b36cc_17 e
example : tests check_6d5ae69b36cc_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第十三条（节选）　生产经营单位的主要负责人应当依法履行本单位安全生产管理职责，定期组织研究安全生产工作，每年向职工代表大会或者职工大会报告安全生产工作情况；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_714a6aeecc12_13 : Rule :=
  ⟨"生产经营单位的主要负责人", "生产经营单位的主要负责人", "依法", "履行本单位安全生产管理职责，定期组织研究安全生产工作，每年向职工代表大会或者职工大会报告安全生产工作情况", .duty⟩
theorem rule_714a6aeecc12_13 (e : Evidence) :
    review check_714a6aeecc12_13 e = outcome check_714a6aeecc12_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_714a6aeecc12_13.context = .yes ∧ e.party check_714a6aeecc12_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_714a6aeecc12_13.action = .yes ∧ qualification check_714a6aeecc12_13 e = .yes :=
  review_iff check_714a6aeecc12_13 e
example : tests check_714a6aeecc12_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第三十六条（节选）　生产经营单位必须依法参加工伤保险，为从业人员缴纳保险费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_714a6aeecc12_36 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "依法", "参加工伤保险，为从业人员缴纳保险费", .duty⟩
theorem rule_714a6aeecc12_36 (e : Evidence) :
    review check_714a6aeecc12_36 e = outcome check_714a6aeecc12_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_714a6aeecc12_36.context = .yes ∧ e.party check_714a6aeecc12_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_714a6aeecc12_36.action = .yes ∧ qualification check_714a6aeecc12_36 e = .yes :=
  review_iff check_714a6aeecc12_36 e
example : tests check_714a6aeecc12_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第三十八条（节选）　发生生产安全事故时，从业人员应当服从现场统一指挥，配合事故调查并如实提供有关情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_714a6aeecc12_38 : Rule :=
  ⟨"发生生产安全事故时", "从业人员", "", "服从现场统一指挥，配合事故调查并如实提供有关情况", .duty⟩
theorem rule_714a6aeecc12_38 (e : Evidence) :
    review check_714a6aeecc12_38 e = outcome check_714a6aeecc12_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_714a6aeecc12_38.context = .yes ∧ e.party check_714a6aeecc12_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_714a6aeecc12_38.action = .yes ∧ qualification check_714a6aeecc12_38 e = .yes :=
  review_iff check_714a6aeecc12_38 e
example : tests check_714a6aeecc12_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第六条（节选）　宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民应当遵守宪法、法律、法规和规章，践行社会主义核心价值观，维护国家统一、民族团结、宗教和睦与社会稳定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_30bb351ee42a_6 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民", "宗教团体、宗教院校、宗教活动场所、宗教教职人员和信教公民", "", "遵守宪法、法律、法规和规章，践行社会主义核心价值观，维护国家统一、民族团结、宗教和睦与社会稳定", .duty⟩
theorem rule_30bb351ee42a_6 (e : Evidence) :
    review check_30bb351ee42a_6 e = outcome check_30bb351ee42a_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_30bb351ee42a_6.context = .yes ∧ e.party check_30bb351ee42a_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30bb351ee42a_6.action = .yes ∧ qualification check_30bb351ee42a_6 e = .yes :=
  review_iff check_30bb351ee42a_6 e
example : tests check_30bb351ee42a_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
原文节选
第十一条（节选）　物业服务企业应当配合街道办事处、乡镇人民政府做好相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d211d8a36e15_11 : Rule :=
  ⟨"物业服务企业", "物业服务企业", "", "配合街道办事处、乡镇人民政府做好相关工作", .duty⟩
theorem rule_d211d8a36e15_11 (e : Evidence) :
    review check_d211d8a36e15_11 e = outcome check_d211d8a36e15_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_d211d8a36e15_11.context = .yes ∧ e.party check_d211d8a36e15_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d211d8a36e15_11.action = .yes ∧ qualification check_d211d8a36e15_11 e = .yes :=
  review_iff check_d211d8a36e15_11 e
example : tests check_d211d8a36e15_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
原文节选
第二十条（节选）　单位和个人可以将病死动物和病害动物产品送至公共收集暂存点。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d211d8a36e15_20 : Rule :=
  ⟨"单位和个人", "单位和个人", "", "将病死动物和病害动物产品送至公共收集暂存点", .choice⟩
theorem rule_d211d8a36e15_20 (e : Evidence) :
    review check_d211d8a36e15_20 e = outcome check_d211d8a36e15_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d211d8a36e15_20.context = .yes ∧ e.party check_d211d8a36e15_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d211d8a36e15_20.action = .yes ∧ qualification check_d211d8a36e15_20 e = .yes :=
  review_iff check_d211d8a36e15_20 e
example : tests check_d211d8a36e15_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第二十六条（节选）　村民会议制定或者修改村民自治章程、村规民约，以及村民会议或者村民代表讨论决定事项，不得违反宪法、法律、法规和国家政策侵犯妇女财产权益。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_608c67bfe4b5_26 : Rule :=
  ⟨"村民会议制定或者修改村民自治章程、村规民约，以及村民会议或者村民代表讨论决定事项，", "本分句依上下文确定的适用主体", "", "违反宪法、法律、法规和国家政策侵犯妇女财产权益", .ban⟩
theorem rule_608c67bfe4b5_26 (e : Evidence) :
    review check_608c67bfe4b5_26 e = outcome check_608c67bfe4b5_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_608c67bfe4b5_26.context = .yes ∧ e.party check_608c67bfe4b5_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_608c67bfe4b5_26.action = .yes ∧ qualification check_608c67bfe4b5_26 e = .yes :=
  review_iff check_608c67bfe4b5_26 e
example : tests check_608c67bfe4b5_26 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第十八条（节选）　归侨、侨眷出境定居，公安机关应当按照规定办理手续；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a30ec14cc75_18 : Rule :=
  ⟨"归侨、侨眷出境定居", "公安机关", "", "按照规定办理手续", .duty⟩
theorem rule_5a30ec14cc75_18 (e : Evidence) :
    review check_5a30ec14cc75_18 e = outcome check_5a30ec14cc75_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a30ec14cc75_18.context = .yes ∧ e.party check_5a30ec14cc75_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a30ec14cc75_18.action = .yes ∧ qualification check_5a30ec14cc75_18 e = .yes :=
  review_iff check_5a30ec14cc75_18 e
example : tests check_5a30ec14cc75_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第二条（节选）　本市的国家机关、社会团体、企业、事业单位和档案工作由本市管理的其他单位（以下简称单位）以及公民，应当遵守本办法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0a6927abf77a_2 : Rule :=
  ⟨"本市的国家机关、社会团体、企业、事业单位和档案工作由本市管理的其他单位（以下简称单位）以及公民，", "本分句依上下文确定的适用主体", "", "遵守本办法", .duty⟩
theorem rule_0a6927abf77a_2 (e : Evidence) :
    review check_0a6927abf77a_2 e = outcome check_0a6927abf77a_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_0a6927abf77a_2.context = .yes ∧ e.party check_0a6927abf77a_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0a6927abf77a_2.action = .yes ∧ qualification check_0a6927abf77a_2 e = .yes :=
  review_iff check_0a6927abf77a_2 e
example : tests check_0a6927abf77a_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第二条（节选）　母婴保健工作必须坚持预防为主的方针，实行防治结合和医疗保健服务与自我保健相结合的原则，推广先进、实用技术，积极开展科学研究，加强宣传教育，普及母婴保健卫生知识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d953da17fac_2 : Rule :=
  ⟨"母婴保健工作", "母婴保健工作", "", "坚持预防为主的方针，实行防治结合和医疗保健服务与自我保健相结合的原则，推广先进、实用技术，积极开展科学研究，加强宣传教育，普及母婴保健卫生知识", .duty⟩
theorem rule_2d953da17fac_2 (e : Evidence) :
    review check_2d953da17fac_2 e = outcome check_2d953da17fac_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d953da17fac_2.context = .yes ∧ e.party check_2d953da17fac_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d953da17fac_2.action = .yes ∧ qualification check_2d953da17fac_2 e = .yes :=
  review_iff check_2d953da17fac_2 e
example : tests check_2d953da17fac_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第十五条（节选）　生育过严重缺陷患儿的妇女再次妊娠前，夫妻双方必须到市卫生健康部门指定的医疗保健机构进行医学检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d953da17fac_15 : Rule :=
  ⟨"生育过严重缺陷患儿的妇女再次妊娠前，夫妻双方", "本分句依上下文确定的适用主体", "", "到市卫生健康部门指定的医疗保健机构进行医学检查", .duty⟩
theorem rule_2d953da17fac_15 (e : Evidence) :
    review check_2d953da17fac_15 e = outcome check_2d953da17fac_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d953da17fac_15.context = .yes ∧ e.party check_2d953da17fac_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d953da17fac_15.action = .yes ∧ qualification check_2d953da17fac_15 e = .yes :=
  review_iff check_2d953da17fac_15 e
example : tests check_2d953da17fac_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第二十二条（节选）　母婴保健医学技术鉴定委员会成员必须具有副主任医师以上专业技术职务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d953da17fac_22 : Rule :=
  ⟨"母婴保健医学技术鉴定委员会成员", "本分句依上下文确定的适用主体", "", "具有副主任医师以上专业技术职务", .duty⟩
theorem rule_2d953da17fac_22 (e : Evidence) :
    review check_2d953da17fac_22 e = outcome check_2d953da17fac_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d953da17fac_22.context = .yes ∧ e.party check_2d953da17fac_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d953da17fac_22.action = .yes ∧ qualification check_2d953da17fac_22 e = .yes :=
  review_iff check_2d953da17fac_22 e
example : tests check_2d953da17fac_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第十二条（节选）　新建、扩建、改建建设工程，应当避免危害气象探测环境；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de0bb4aa3ade_12 : Rule :=
  ⟨"新建、扩建、改建建设工程，", "本分句依上下文确定的适用主体", "", "避免危害气象探测环境", .duty⟩
theorem rule_de0bb4aa3ade_12 (e : Evidence) :
    review check_de0bb4aa3ade_12 e = outcome check_de0bb4aa3ade_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_de0bb4aa3ade_12.context = .yes ∧ e.party check_de0bb4aa3ade_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de0bb4aa3ade_12.action = .yes ∧ qualification check_de0bb4aa3ade_12 e = .yes :=
  review_iff check_de0bb4aa3ade_12 e
example : tests check_de0bb4aa3ade_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第二十八条（节选）　各类建（构）筑物、场所和设施应当按照《气象灾害防御条例》和有关防雷技术标准安装雷电防护装置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_de0bb4aa3ade_28 : Rule :=
  ⟨"各类建（构）筑物、场所和设施", "各类建（构）筑物、场所和设施", "", "按照《气象灾害防御条例》和有关防雷技术标准安装雷电防护装置", .duty⟩
theorem rule_de0bb4aa3ade_28 (e : Evidence) :
    review check_de0bb4aa3ade_28 e = outcome check_de0bb4aa3ade_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_de0bb4aa3ade_28.context = .yes ∧ e.party check_de0bb4aa3ade_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_de0bb4aa3ade_28.action = .yes ∧ qualification check_de0bb4aa3ade_28 e = .yes :=
  review_iff check_de0bb4aa3ade_28 e
example : tests check_de0bb4aa3ade_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第四条（节选）　水务、环境保护、园林绿化、工商行政管理和公安等部门，应当按照各自职责做好与渔业相关的工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9d6f84a4a88_4 : Rule :=
  ⟨"水务、环境保护、园林绿化、工商行政管理和公安等部门，", "本分句依上下文确定的适用主体", "", "按照各自职责做好与渔业相关的工作", .duty⟩
theorem rule_a9d6f84a4a88_4 (e : Evidence) :
    review check_a9d6f84a4a88_4 e = outcome check_a9d6f84a4a88_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9d6f84a4a88_4.context = .yes ∧ e.party check_a9d6f84a4a88_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9d6f84a4a88_4.action = .yes ∧ qualification check_a9d6f84a4a88_4 e = .yes :=
  review_iff check_a9d6f84a4a88_4 e
example : tests check_a9d6f84a4a88_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第九条（节选）　使用国家公布限制使用的药品、饲料、饲料添加剂及其他化合物，应当按照国家有关规定执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9d6f84a4a88_9 : Rule :=
  ⟨"使用国家公布限制使用的药品、饲料、饲料添加剂及其他化合物，", "本分句依上下文确定的适用主体", "", "按照国家有关规定执行", .duty⟩
theorem rule_a9d6f84a4a88_9 (e : Evidence) :
    review check_a9d6f84a4a88_9 e = outcome check_a9d6f84a4a88_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9d6f84a4a88_9.context = .yes ∧ e.party check_a9d6f84a4a88_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9d6f84a4a88_9.action = .yes ∧ qualification check_a9d6f84a4a88_9 e = .yes :=
  review_iff check_a9d6f84a4a88_9 e
example : tests check_a9d6f84a4a88_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c830dde53377c
原文节选
第十三条（节选）　矿山企业进行矿山建设工程施工、开采作业，必须制定作业规程及保障作业人员安全的技术和组织措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_290ebfbcc630_13 : Rule :=
  ⟨"矿山企业进行矿山建设工程施工、开采作业，", "本分句依上下文确定的适用主体", "", "制定作业规程及保障作业人员安全的技术和组织措施", .duty⟩
theorem rule_290ebfbcc630_13 (e : Evidence) :
    review check_290ebfbcc630_13 e = outcome check_290ebfbcc630_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_290ebfbcc630_13.context = .yes ∧ e.party check_290ebfbcc630_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_290ebfbcc630_13.action = .yes ∧ qualification check_290ebfbcc630_13 e = .yes :=
  review_iff check_290ebfbcc630_13 e
example : tests check_290ebfbcc630_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第十九条（节选）　供水、排水、供电、供煤、供油、供气、供热、交通、通信、有线电视网络等公共设施的经营、管理单位，应当制定具体应急预案，建立安全巡检制度，及时消除事故隐患，保障安全运营。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c747a087ce4a_19 : Rule :=
  ⟨"供水、排水、供电、供煤、供油、供气、供热、交通、通信、有线电视网络等公共设施的经营、管理单位，", "本分句依上下文确定的适用主体", "", "制定具体应急预案，建立安全巡检制度，及时消除事故隐患，保障安全运营", .duty⟩
theorem rule_c747a087ce4a_19 (e : Evidence) :
    review check_c747a087ce4a_19 e = outcome check_c747a087ce4a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c747a087ce4a_19.context = .yes ∧ e.party check_c747a087ce4a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c747a087ce4a_19.action = .yes ∧ qualification check_c747a087ce4a_19 e = .yes :=
  review_iff check_c747a087ce4a_19 e
example : tests check_c747a087ce4a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第三十四条（节选）　应急管理信息化工程的建设单位，应当将工程项目的需求效益、规划布局、技术标准、网络与信息安全、信息资源共享以及其他相关内容，报市突发事件应急委员会常设办事机构、市信息化行政部门审查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c747a087ce4a_34 : Rule :=
  ⟨"应急管理信息化工程的建设单位，", "本分句依上下文确定的适用主体", "", "将工程项目的需求效益、规划布局、技术标准、网络与信息安全、信息资源共享以及其他相关内容，报市突发事件应急委员会常设办事机构、市信息化行政部门审查", .duty⟩
theorem rule_c747a087ce4a_34 (e : Evidence) :
    review check_c747a087ce4a_34 e = outcome check_c747a087ce4a_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_c747a087ce4a_34.context = .yes ∧ e.party check_c747a087ce4a_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c747a087ce4a_34.action = .yes ∧ qualification check_c747a087ce4a_34 e = .yes :=
  review_iff check_c747a087ce4a_34 e
example : tests check_c747a087ce4a_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第五十条（节选）　严重危害社会治安秩序的事件发生时，公安机关应当立即依法出动警力，根据现场情况依法采取相应的强制性措施，尽快使社会秩序恢复正常。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c747a087ce4a_50 : Rule :=
  ⟨"严重危害社会治安秩序的事件发生时", "公安机关", "立即", "依法出动警力，根据现场情况依法采取相应的强制性措施，尽快使社会秩序恢复正常", .duty⟩
theorem rule_c747a087ce4a_50 (e : Evidence) :
    review check_c747a087ce4a_50 e = outcome check_c747a087ce4a_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_c747a087ce4a_50.context = .yes ∧ e.party check_c747a087ce4a_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c747a087ce4a_50.action = .yes ∧ qualification check_c747a087ce4a_50 e = .yes :=
  review_iff check_c747a087ce4a_50 e
example : tests check_c747a087ce4a_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第七条（节选）　公安机关交通管理部门及其交通警察应当依法履行职责，严格、公正、文明执法。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b63be49b9f98_7 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察", "本分句依上下文确定的适用主体", "依法", "履行职责，严格、公正、文明执法", .duty⟩
theorem rule_b63be49b9f98_7 (e : Evidence) :
    review check_b63be49b9f98_7 e = outcome check_b63be49b9f98_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_b63be49b9f98_7.context = .yes ∧ e.party check_b63be49b9f98_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b63be49b9f98_7.action = .yes ∧ qualification check_b63be49b9f98_7 e = .yes :=
  review_iff check_b63be49b9f98_7 e
example : tests check_b63be49b9f98_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第二十二条（节选）　非机动车牌证丢失，车辆所有人应当携带本人身份证明和车辆，到公安机关交通管理部门补领。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b63be49b9f98_22 : Rule :=
  ⟨"非机动车牌证丢失", "车辆所有人", "", "携带本人身份证明和车辆，到公安机关交通管理部门补领", .duty⟩
theorem rule_b63be49b9f98_22 (e : Evidence) :
    review check_b63be49b9f98_22 e = outcome check_b63be49b9f98_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b63be49b9f98_22.context = .yes ∧ e.party check_b63be49b9f98_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b63be49b9f98_22.action = .yes ∧ qualification check_b63be49b9f98_22 e = .yes :=
  review_iff check_b63be49b9f98_22 e
example : tests check_b63be49b9f98_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第三十八条（节选）　遇有重大国事、外事活动，公安机关交通管理部门可以采取临时交通管制措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b63be49b9f98_38 : Rule :=
  ⟨"遇有重大国事、外事活动", "公安机关交通管理部门", "", "采取临时交通管制措施", .choice⟩
theorem rule_b63be49b9f98_38 (e : Evidence) :
    review check_b63be49b9f98_38 e = outcome check_b63be49b9f98_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_b63be49b9f98_38.context = .yes ∧ e.party check_b63be49b9f98_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b63be49b9f98_38.action = .yes ∧ qualification check_b63be49b9f98_38 e = .yes :=
  review_iff check_b63be49b9f98_38 e
example : tests check_b63be49b9f98_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第三十九条（节选）　机动车上道路行驶不得超过限速标志、标线标明的速度；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b63be49b9f98_39 : Rule :=
  ⟨"机动车上道路行驶", "本分句依上下文确定的适用主体", "", "超过限速标志、标线标明的速度", .ban⟩
theorem rule_b63be49b9f98_39 (e : Evidence) :
    review check_b63be49b9f98_39 e = outcome check_b63be49b9f98_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_b63be49b9f98_39.context = .yes ∧ e.party check_b63be49b9f98_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b63be49b9f98_39.action = .yes ∧ qualification check_b63be49b9f98_39 e = .yes :=
  review_iff check_b63be49b9f98_39 e
example : tests check_b63be49b9f98_39 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第四十七条（节选）　机动车在行驶中发生故障、事故的，应当按照规定立即开启危险报警闪光灯，设置警告标志；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b63be49b9f98_47 : Rule :=
  ⟨"机动车在行驶中发生故障、事故的，", "本分句依上下文确定的适用主体", "", "按照规定立即开启危险报警闪光灯，设置警告标志", .duty⟩
theorem rule_b63be49b9f98_47 (e : Evidence) :
    review check_b63be49b9f98_47 e = outcome check_b63be49b9f98_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_b63be49b9f98_47.context = .yes ∧ e.party check_b63be49b9f98_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b63be49b9f98_47.action = .yes ∧ qualification check_b63be49b9f98_47 e = .yes :=
  review_iff check_b63be49b9f98_47 e
example : tests check_b63be49b9f98_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第六十四条（节选）　市或者区人民政府应当及时组织、协调事故处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b63be49b9f98_64 : Rule :=
  ⟨"市或者区人民政府", "市或者区人民政府", "及时", "组织、协调事故处理", .duty⟩
theorem rule_b63be49b9f98_64 (e : Evidence) :
    review check_b63be49b9f98_64 e = outcome check_b63be49b9f98_64.mode true ↔ e.sameEvent = true ∧
    e.applies check_b63be49b9f98_64.context = .yes ∧ e.party check_b63be49b9f98_64.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b63be49b9f98_64.action = .yes ∧ qualification check_b63be49b9f98_64 e = .yes :=
  review_iff check_b63be49b9f98_64 e
example : tests check_b63be49b9f98_64 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第十条（节选）　对于依法举行的集会、游行、示威，公安机关应当派出人民警察维持交通秩序和社会秩序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b2965b41970_10 : Rule :=
  ⟨"对于依法举行的集会、游行、示威", "公安机关", "", "派出人民警察维持交通秩序和社会秩序", .duty⟩
theorem rule_9b2965b41970_10 (e : Evidence) :
    review check_9b2965b41970_10 e = outcome check_9b2965b41970_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b2965b41970_10.context = .yes ∧ e.party check_9b2965b41970_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b2965b41970_10.action = .yes ∧ qualification check_9b2965b41970_10 e = .yes :=
  review_iff check_9b2965b41970_10 e
example : tests check_9b2965b41970_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第十五条（节选）　集会、游行、示威应当按照许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项和平地进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9b2965b41970_15 : Rule :=
  ⟨"集会、游行、示威", "本分句依上下文确定的适用主体", "", "按照许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项和平地进行", .duty⟩
theorem rule_9b2965b41970_15 (e : Evidence) :
    review check_9b2965b41970_15 e = outcome check_9b2965b41970_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_9b2965b41970_15.context = .yes ∧ e.party check_9b2965b41970_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9b2965b41970_15.action = .yes ∧ qualification check_9b2965b41970_15 e = .yes :=
  review_iff check_9b2965b41970_15 e
example : tests check_9b2965b41970_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de
原文节选
第十八条（节选）　各项操作过程和检测数据应当有完整、准确的记录。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_114fb6490470_18 : Rule :=
  ⟨"各项操作过程和检测数据", "本分句依上下文确定的适用主体", "", "有完整、准确的记录", .duty⟩
theorem rule_114fb6490470_18 (e : Evidence) :
    review check_114fb6490470_18 e = outcome check_114fb6490470_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_114fb6490470_18.context = .yes ∧ e.party check_114fb6490470_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_114fb6490470_18.action = .yes ∧ qualification check_114fb6490470_18 e = .yes :=
  review_iff check_114fb6490470_18 e
example : tests check_114fb6490470_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市就业援助规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280871a14a6c
原文节选
第十五条（节选）　就业困难人员自主创业、自谋职业的，按照国家和本市有关规定享受营业税、个人所得税等税费减免，贷款贴息，养老、医疗、失业等社会保险补贴，各级人民政府及有关部门应当在经营场地等方面给予照顾。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_41920b4784ac_15 : Rule :=
  ⟨"就业困难人员自主创业、自谋职业的，按照国家和本市有关规定享受营业税、个人所得税等税费减免，贷款贴息，养老、医疗、失业等社会保险补贴", "各级人民政府及有关部门", "", "在经营场地等方面给予照顾", .duty⟩
theorem rule_41920b4784ac_15 (e : Evidence) :
    review check_41920b4784ac_15 e = outcome check_41920b4784ac_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_41920b4784ac_15.context = .yes ∧ e.party check_41920b4784ac_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_41920b4784ac_15.action = .yes ∧ qualification check_41920b4784ac_15 e = .yes :=
  review_iff check_41920b4784ac_15 e
example : tests check_41920b4784ac_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第三条（节选）　建设、勘察、设计、施工、监理、检测、监测、施工图审查、预拌混凝土生产等建设工程有关单位和人员应当依照法律、法规、工程建设标准和合同约定从事工程建设活动，承担质量责任。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_635dcb8af2d1_3 : Rule :=
  ⟨"建设、勘察、设计、施工、监理、检测、监测、施工图审查、预拌混凝土生产等建设工程有关单位和人员", "建设、勘察、设计、施工、监理、检测、监测、施工图审查、预拌混凝土生产等建设工程有关单位和人员", "", "依照法律、法规、工程建设标准和合同约定从事工程建设活动，承担质量责任", .duty⟩
theorem rule_635dcb8af2d1_3 (e : Evidence) :
    review check_635dcb8af2d1_3 e = outcome check_635dcb8af2d1_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_635dcb8af2d1_3.context = .yes ∧ e.party check_635dcb8af2d1_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_635dcb8af2d1_3.action = .yes ∧ qualification check_635dcb8af2d1_3 e = .yes :=
  review_iff check_635dcb8af2d1_3 e
example : tests check_635dcb8af2d1_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第七条（节选）　任何单位或者个人有权举报工程建设违法违规行为，投诉建设工程质量事故和质量缺陷。
前件合读与行使权利
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_635dcb8af2d1_7 : Rule :=
  ⟨"任何单位或者个人", "任何单位或者个人", "", "举报工程建设违法违规行为，投诉建设工程质量事故和质量缺陷", .right⟩
theorem rule_635dcb8af2d1_7 (e : Evidence) :
    review check_635dcb8af2d1_7 e = outcome check_635dcb8af2d1_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_635dcb8af2d1_7.context = .yes ∧ e.party check_635dcb8af2d1_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_635dcb8af2d1_7.action = .yes ∧ qualification check_635dcb8af2d1_7 e = .yes :=
  review_iff check_635dcb8af2d1_7 e
example : tests check_635dcb8af2d1_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第六十五条（节选）　行业协会、学会、金融机构、行政主管部门等，可以根据建设工程有关单位、从业人员的信用情况，在担保保险、资格资质、招标投标、金融信贷、评奖评优等有关工程建设活动中，采取守信激励、失信惩戒措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_635dcb8af2d1_65 : Rule :=
  ⟨"行业协会、学会、金融机构、行政主管部门等，", "本分句依上下文确定的适用主体", "", "根据建设工程有关单位、从业人员的信用情况，在担保保险、资格资质、招标投标、金融信贷、评奖评优等有关工程建设活动中，采取守信激励、失信惩戒措施", .choice⟩
theorem rule_635dcb8af2d1_65 (e : Evidence) :
    review check_635dcb8af2d1_65 e = outcome check_635dcb8af2d1_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_635dcb8af2d1_65.context = .yes ∧ e.party check_635dcb8af2d1_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_635dcb8af2d1_65.action = .yes ∧ qualification check_635dcb8af2d1_65 e = .yes :=
  review_iff check_635dcb8af2d1_65 e
example : tests check_635dcb8af2d1_65 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第四条（节选）　每年12月31日前年满18岁的男性公民，符合条件的，应当被征集服现役。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8e0383d6045_4 : Rule :=
  ⟨"每年12月31日前年满18岁的男性公民，符合条件的，", "本分句依上下文确定的适用主体", "", "被征集服现役", .duty⟩
theorem rule_c8e0383d6045_4 (e : Evidence) :
    review check_c8e0383d6045_4 e = outcome check_c8e0383d6045_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8e0383d6045_4.context = .yes ∧ e.party check_c8e0383d6045_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8e0383d6045_4.action = .yes ∧ qualification check_c8e0383d6045_4 e = .yes :=
  review_iff check_c8e0383d6045_4 e
example : tests check_c8e0383d6045_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第六条（节选）　乡镇人民政府、街道办事处和机关、团体、企业事业单位以及其他组织，应当根据区、县人民政府的安排和要求，负责本地区、本单位的征兵工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8e0383d6045_6 : Rule :=
  ⟨"乡镇人民政府、街道办事处和机关、团体、企业事业单位以及其他组织，", "本分句依上下文确定的适用主体", "", "根据区、县人民政府的安排和要求，负责本地区、本单位的征兵工作", .duty⟩
theorem rule_c8e0383d6045_6 (e : Evidence) :
    review check_c8e0383d6045_6 e = outcome check_c8e0383d6045_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8e0383d6045_6.context = .yes ∧ e.party check_c8e0383d6045_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8e0383d6045_6.action = .yes ∧ qualification check_c8e0383d6045_6 e = .yes :=
  review_iff check_c8e0383d6045_6 e
example : tests check_c8e0383d6045_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第七条（节选）　各部门、各单位应当加强征兵的宣传工作，广泛开展爱国主义、革命英雄主义和依法服兵役的教育，做好应征公民的思想政治工作，鼓励他们为保卫社会主义祖国积极报名应征。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8e0383d6045_7 : Rule :=
  ⟨"各部门、各单位", "各部门、各单位", "", "加强征兵的宣传工作，广泛开展爱国主义、革命英雄主义和依法服兵役的教育，做好应征公民的思想政治工作，鼓励他们为保卫社会主义祖国积极报名应征", .duty⟩
theorem rule_c8e0383d6045_7 (e : Evidence) :
    review check_c8e0383d6045_7 e = outcome check_c8e0383d6045_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8e0383d6045_7.context = .yes ∧ e.party check_c8e0383d6045_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8e0383d6045_7.action = .yes ∧ qualification check_c8e0383d6045_7 e = .yes :=
  review_iff check_c8e0383d6045_7 e
example : tests check_c8e0383d6045_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第十一条（节选）　区、县人民政府征兵办公室应当于当年兵役登记开始10日前发出兵役登记公告。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8e0383d6045_11 : Rule :=
  ⟨"区、县人民政府征兵办公室", "本分句依上下文确定的适用主体", "", "于当年兵役登记开始10日前发出兵役登记公告", .duty⟩
theorem rule_c8e0383d6045_11 (e : Evidence) :
    review check_c8e0383d6045_11 e = outcome check_c8e0383d6045_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8e0383d6045_11.context = .yes ∧ e.party check_c8e0383d6045_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8e0383d6045_11.action = .yes ∧ qualification check_c8e0383d6045_11 e = .yes :=
  review_iff check_c8e0383d6045_11 e
example : tests check_c8e0383d6045_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第十三条（节选）　乡镇人民政府、街道办事处和机关、团体、企业事业单位以及其他组织应当根据区、县兵役机关的安排，组织本地区、本单位的适龄男性公民进行兵役登记；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8e0383d6045_13 : Rule :=
  ⟨"乡镇人民政府、街道办事处和机关、团体、企业事业单位以及其他组织", "乡镇人民政府、街道办事处和机关、团体、企业事业单位以及其他组织", "", "根据区、县兵役机关的安排，组织本地区、本单位的适龄男性公民进行兵役登记", .duty⟩
theorem rule_c8e0383d6045_13 (e : Evidence) :
    review check_c8e0383d6045_13 e = outcome check_c8e0383d6045_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8e0383d6045_13.context = .yes ∧ e.party check_c8e0383d6045_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8e0383d6045_13.action = .yes ∧ qualification check_c8e0383d6045_13 e = .yes :=
  review_iff check_c8e0383d6045_13 e
example : tests check_c8e0383d6045_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第十四条（节选）　区、县兵役机关和基层单位应当加强对预定征集的应征公民的管理、教育和考察，了解掌握基本情况。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8e0383d6045_14 : Rule :=
  ⟨"区、县兵役机关和基层单位", "区、县兵役机关和基层单位", "", "加强对预定征集的应征公民的管理、教育和考察，了解掌握基本情况", .duty⟩
theorem rule_c8e0383d6045_14 (e : Evidence) :
    review check_c8e0383d6045_14 e = outcome check_c8e0383d6045_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8e0383d6045_14.context = .yes ∧ e.party check_c8e0383d6045_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8e0383d6045_14.action = .yes ∧ qualification check_c8e0383d6045_14 e = .yes :=
  review_iff check_c8e0383d6045_14 e
example : tests check_c8e0383d6045_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第十五条（节选）　《北京市公民兵役证》不得转借、涂改、伪造和变造。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8e0383d6045_15 : Rule :=
  ⟨"《北京市公民兵役证》", "本分句依上下文确定的适用主体", "", "转借、涂改、伪造和变造", .ban⟩
theorem rule_c8e0383d6045_15 (e : Evidence) :
    review check_c8e0383d6045_15 e = outcome check_c8e0383d6045_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8e0383d6045_15.context = .yes ∧ e.party check_c8e0383d6045_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8e0383d6045_15.action = .yes ∧ qualification check_c8e0383d6045_15 e = .yes :=
  review_iff check_c8e0383d6045_15 e
example : tests check_c8e0383d6045_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第二十八条（节选）　区、县人民政府征兵办公室不得擅自接收或者调换被部队退回的新兵。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8e0383d6045_28 : Rule :=
  ⟨"区、县人民政府征兵办公室", "本分句依上下文确定的适用主体", "擅自", "接收或者调换被部队退回的新兵", .ban⟩
theorem rule_c8e0383d6045_28 (e : Evidence) :
    review check_c8e0383d6045_28 e = outcome check_c8e0383d6045_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8e0383d6045_28.context = .yes ∧ e.party check_c8e0383d6045_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8e0383d6045_28.action = .yes ∧ qualification check_c8e0383d6045_28 e = .yes :=
  review_iff check_c8e0383d6045_28 e
example : tests check_c8e0383d6045_28 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .noSuchAct, .pending] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第三十五条（节选）　机关、团体、企业事业单位在农村招收员工时，在同等条件下，应当优先录用退伍军人。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c8e0383d6045_35 : Rule :=
  ⟨"机关、团体、企业事业单位在农村招收员工时，在同等条件下，", "本分句依上下文确定的适用主体", "优先", "录用退伍军人", .duty⟩
theorem rule_c8e0383d6045_35 (e : Evidence) :
    review check_c8e0383d6045_35 e = outcome check_c8e0383d6045_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_c8e0383d6045_35.context = .yes ∧ e.party check_c8e0383d6045_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c8e0383d6045_35.action = .yes ∧ qualification check_c8e0383d6045_35 e = .yes :=
  review_iff check_c8e0383d6045_35 e
example : tests check_c8e0383d6045_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《北京市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fe7dfacb0b88
原文节选
第二十条（节选）　志愿服务对象应当尊重志愿者；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c2eccfbe339_20 : Rule :=
  ⟨"志愿服务对象", "本分句依上下文确定的适用主体", "", "尊重志愿者", .duty⟩
theorem rule_1c2eccfbe339_20 (e : Evidence) :
    review check_1c2eccfbe339_20 e = outcome check_1c2eccfbe339_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c2eccfbe339_20.context = .yes ∧ e.party check_1c2eccfbe339_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c2eccfbe339_20.action = .yes ∧ qualification check_1c2eccfbe339_20 e = .yes :=
  review_iff check_1c2eccfbe339_20 e
example : tests check_1c2eccfbe339_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《北京市户外广告设施、牌匾标识和标语宣传品设置管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d2480179f9e115c00295
原文节选
第四十八条（节选）　城市管理部门、城市管理综合执法机构、街道办事处、乡镇人民政府对户外广告设施、牌匾标识和标语宣传品设置实施监督管理，可以询问、调查有关单位或者个人，查阅、调取、复制有关证据资料，依法采取查封、扣押涉嫌违法设置的户外广告设施、牌匾标识、标语宣传品以及与其直接相关的物品、经营工具、设备等及时消除传播影响的措施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a7be32fafc73_48 : Rule :=
  ⟨"城市管理部门、城市管理综合执法机构、街道办事处、乡镇人民政府对户外广告设施、牌匾标识和标语宣传品设置实施监督管理，", "本分句依上下文确定的适用主体", "", "询问、调查有关单位或者个人，查阅、调取、复制有关证据资料，依法采取查封、扣押涉嫌违法设置的户外广告设施、牌匾标识、标语宣传品以及与其直接相关的物品、经营工具、设备等及时消除传播影响的措施", .choice⟩
theorem rule_a7be32fafc73_48 (e : Evidence) :
    review check_a7be32fafc73_48 e = outcome check_a7be32fafc73_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_a7be32fafc73_48.context = .yes ∧ e.party check_a7be32fafc73_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a7be32fafc73_48.action = .yes ∧ qualification check_a7be32fafc73_48 e = .yes :=
  review_iff check_a7be32fafc73_48 e
example : tests check_a7be32fafc73_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
