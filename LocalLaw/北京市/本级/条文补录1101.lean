import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第二十三条（节选）　市科技、教育、经济和信息化、发展改革、质量技术监督等行政管理部门应当整合公共科技资源，采取多种方式为示范区内的企业创新发展提供研发、工业设计、咨询、检测、测试等技术服务，帮助企业研发新产品、调整产品结构、创新管理和开拓市场。
并列三项任务
-/
def check_735b9808b856_23 : Rule := ⟨"市科技、教育、经济和信息化、发展改革、质量技术监督等行政管理部门", "整合公共科技资源", "采取多种方式为示范区内的企业创新发展提供研发、工业设计、咨询、检测、测试等技术服务", ["帮助企业研发新产品、调整产品结构、创新管理和开拓市场"]⟩
theorem rule_735b9808b856_23 (x : Record) :
    review check_735b9808b856_23 x = .missing ↔ gap check_735b9808b856_23 x :=
  missing_iff check_735b9808b856_23 x
example : tests check_735b9808b856_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第三十三条（节选）　工商行政管理部门应当指导和帮助示范区内的企业制定和实施商标战略，加强商标管理，培育驰名商标、著名商标。
并列三项任务
-/
def check_735b9808b856_33 : Rule := ⟨"工商行政管理部门", "指导和帮助示范区内的企业制定和实施商标战略", "加强商标管理", ["培育驰名商标、著名商标"]⟩
theorem rule_735b9808b856_33 (x : Record) :
    review check_735b9808b856_33 x = .missing ↔ gap check_735b9808b856_33 x :=
  missing_iff check_735b9808b856_33 x
example : tests check_735b9808b856_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第三十五条（节选）　专利、商标、著作权等行政管理部门应当建立健全示范区知识产权保护的举报、投诉、维权、援助平台以及有关案件行政处理的快速通道，完善行政机关之间以及行政机关与司法机关之间的案件移送和线索通报制度。
并列两项任务
-/
def check_735b9808b856_35 : Rule := ⟨"专利、商标、著作权等行政管理部门", "建立健全示范区知识产权保护的举报、投诉、维权、援助平台以及有关案件行政处理的快速通道", "完善行政机关之间以及行政机关与司法机关之间的案件移送和线索通报制度", []⟩
theorem rule_735b9808b856_35 (x : Record) :
    review check_735b9808b856_35 x = .missing ↔ gap check_735b9808b856_35 x :=
  missing_iff check_735b9808b856_35 x
example : tests check_735b9808b856_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第四十一条（节选）　市人力资源和社会保障、科技、教育、经济和信息化、发展改革等行政管理部门应当建立健全示范区内的高等院校、科研院所的科技人员与企业的沟通交流机制，促进科技人员与企业的双向选择。
并列两项任务
-/
def check_735b9808b856_41 : Rule := ⟨"市人力资源和社会保障、科技、教育、经济和信息化、发展改革等行政管理部门", "建立健全示范区内的高等院校、科研院所的科技人员与企业的沟通交流机制", "促进科技人员与企业的双向选择", []⟩
theorem rule_735b9808b856_41 (x : Record) :
    review check_735b9808b856_41 x = .missing ↔ gap check_735b9808b856_41 x :=
  missing_iff check_735b9808b856_41 x
example : tests check_735b9808b856_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第四十三条（节选）　市和区、县人民政府及有关部门应当鼓励和支持各类金融机构在示范区开展金融创新，促进技术与资本的对接。
并列两项任务
-/
def check_735b9808b856_43 : Rule := ⟨"市和区、县人民政府及有关部门", "鼓励和支持各类金融机构在示范区开展金融创新", "促进技术与资本的对接", []⟩
theorem rule_735b9808b856_43 (x : Record) :
    review check_735b9808b856_43 x = .missing ↔ gap check_735b9808b856_43 x :=
  missing_iff check_735b9808b856_43 x
example : tests check_735b9808b856_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第五十条（节选）　市国土资源等行政管理部门应当建立示范区土地节约集约利用的评价和动态监测机制，提高建设用地的利用效率。
并列两项任务
-/
def check_735b9808b856_50 : Rule := ⟨"市国土资源等行政管理部门", "建立示范区土地节约集约利用的评价和动态监测机制", "提高建设用地的利用效率", []⟩
theorem rule_735b9808b856_50 (x : Record) :
    review check_735b9808b856_50 x = .missing ↔ gap check_735b9808b856_50 x :=
  missing_iff check_735b9808b856_50 x
example : tests check_735b9808b856_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《中关村国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ca8784d22
原文节选
第五十七条（节选）　市人力资源和社会保障、科技、金融、专利、商标、著作权等行政管理部门应当组织建设人才流动和技术、资本、产权交易的平台，促进创新要素的聚集和高效配置。
并列两项任务
-/
def check_735b9808b856_57 : Rule := ⟨"市人力资源和社会保障、科技、金融、专利、商标、著作权等行政管理部门", "组织建设人才流动和技术、资本、产权交易的平台", "促进创新要素的聚集和高效配置", []⟩
theorem rule_735b9808b856_57 (x : Record) :
    review check_735b9808b856_57 x = .missing ↔ gap check_735b9808b856_57 x :=
  missing_iff check_735b9808b856_57 x
example : tests check_735b9808b856_57 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第九条（节选）　保护对象的所有人、管理人、使用人以及其他保护责任人应当依法履行保护责任，维护北京中轴线的完整性、真实性。
并列两项任务
-/
def check_b7cac74d8305_9 : Rule := ⟨"保护对象的所有人、管理人、使用人以及其他保护责任人", "依法履行保护责任", "维护北京中轴线的完整性、真实性", []⟩
theorem rule_b7cac74d8305_9 (x : Record) :
    review check_b7cac74d8305_9 x = .missing ↔ gap check_b7cac74d8305_9 x :=
  missing_iff check_b7cac74d8305_9 x
example : tests check_b7cac74d8305_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第二十四条（节选）　遗产区内保护对象的所有人、管理人、使用人以及其他保护责任人应当加强对讲解员、志愿者、导游的培训，提供规范的讲解文本；
并列两项任务
-/
def check_b7cac74d8305_24 : Rule := ⟨"遗产区内保护对象的所有人、管理人、使用人以及其他保护责任人", "加强对讲解员、志愿者、导游的培训", "提供规范的讲解文本", []⟩
theorem rule_b7cac74d8305_24 (x : Record) :
    review check_b7cac74d8305_24 x = .missing ↔ gap check_b7cac74d8305_24 x :=
  missing_iff check_b7cac74d8305_24 x
example : tests check_b7cac74d8305_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第二十八条（节选）　北京中轴线保护机构应当建立与北京中轴线保护区域内居民的日常沟通机制，听取对遗产保护与管理工作的意见和建议。
并列两项任务
-/
def check_b7cac74d8305_28 : Rule := ⟨"北京中轴线保护机构", "建立与北京中轴线保护区域内居民的日常沟通机制", "听取对遗产保护与管理工作的意见和建议", []⟩
theorem rule_b7cac74d8305_28 (x : Record) :
    review check_b7cac74d8305_28 x = .missing ↔ gap check_b7cac74d8305_28 x :=
  missing_iff check_b7cac74d8305_28 x
example : tests check_b7cac74d8305_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第三十六条（节选）　市人民政府应当建立跨区保护协调机制，统筹协调三条文化带的保护利用。
并列两项任务
-/
def check_dfbd274d6aa0_36 : Rule := ⟨"市人民政府", "建立跨区保护协调机制", "统筹协调三条文化带的保护利用", []⟩
theorem rule_dfbd274d6aa0_36 (x : Record) :
    review check_dfbd274d6aa0_36 x = .missing ↔ gap check_dfbd274d6aa0_36 x :=
  missing_iff check_dfbd274d6aa0_36 x
example : tests check_dfbd274d6aa0_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第十五条（节选）　市人民政府应当建立中关村国家自主创新示范区统筹发展机制，明确各园区重点发展方向和功能布局，引导创新资源和创新主体合理分布、有序流动，推动空间范围动态调整，促进园区高端化、特色化、协同化发展。
并列五项任务
-/
def check_a06ed38236a5_15 : Rule := ⟨"市人民政府", "建立中关村国家自主创新示范区统筹发展机制", "明确各园区重点发展方向和功能布局", ["引导创新资源和创新主体合理分布、有序流动", "推动空间范围动态调整", "促进园区高端化、特色化、协同化发展"]⟩
theorem rule_a06ed38236a5_15 (x : Record) :
    review check_a06ed38236a5_15 x = .missing ↔ gap check_a06ed38236a5_15 x :=
  missing_iff check_a06ed38236a5_15 x
example : tests check_a06ed38236a5_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第二十二条（节选）　高等学校、科研机构应当优化学科专业布局，推进基础学科、新兴学科、交叉学科建设，强化有组织科研；
并列三项任务
-/
def check_a06ed38236a5_22 : Rule := ⟨"高等学校、科研机构", "优化学科专业布局", "推进基础学科、新兴学科、交叉学科建设", ["强化有组织科研"]⟩
theorem rule_a06ed38236a5_22 (x : Record) :
    review check_a06ed38236a5_22 x = .missing ↔ gap check_a06ed38236a5_22 x :=
  missing_iff check_a06ed38236a5_22 x
example : tests check_a06ed38236a5_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第二十三条（节选）　市科学技术、经济和信息化、财政等部门应当推动大企业向中小企业开放创新资源，落实研发费用税前加计扣除、研发费用资助、科技创新券等支持政策。
并列两项任务
-/
def check_a06ed38236a5_23 : Rule := ⟨"市科学技术、经济和信息化、财政等部门", "推动大企业向中小企业开放创新资源", "落实研发费用税前加计扣除、研发费用资助、科技创新券等支持政策", []⟩
theorem rule_a06ed38236a5_23 (x : Record) :
    review check_a06ed38236a5_23 x = .missing ↔ gap check_a06ed38236a5_23 x :=
  missing_iff check_a06ed38236a5_23 x
example : tests check_a06ed38236a5_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第二十七条（节选）　科技类学会、行业协会、产业联盟等组织应当加强行业自律，完善行业规范；
并列两项任务
-/
def check_a06ed38236a5_27 : Rule := ⟨"科技类学会、行业协会、产业联盟等组织", "加强行业自律", "完善行业规范", []⟩
theorem rule_a06ed38236a5_27 (x : Record) :
    review check_a06ed38236a5_27 x = .missing ↔ gap check_a06ed38236a5_27 x :=
  missing_iff check_a06ed38236a5_27 x
example : tests check_a06ed38236a5_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第三十二条（节选）　市科学技术、人力资源和社会保障、国有资产监督管理、教育、人才工作、卫生健康等部门应当健全促进科技成果转化的组织协调和政策协同机制，加强技术转移机构和技术转移人才队伍建设，完善职务科技成果资产在国有资产管理中单列管理等制度，提高科技成果转化效率。
并列四项任务
-/
def check_a06ed38236a5_32 : Rule := ⟨"市科学技术、人力资源和社会保障、国有资产监督管理、教育、人才工作、卫生健康等部门", "健全促进科技成果转化的组织协调和政策协同机制", "加强技术转移机构和技术转移人才队伍建设", ["完善职务科技成果资产在国有资产管理中单列管理等制度", "提高科技成果转化效率"]⟩
theorem rule_a06ed38236a5_32 (x : Record) :
    review check_a06ed38236a5_32 x = .missing ↔ gap check_a06ed38236a5_32 x :=
  missing_iff check_a06ed38236a5_32 x
example : tests check_a06ed38236a5_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第三十四条（节选）　市财政、科学技术部门应当建立合理的首购、订购风险分担与激励机制，支持企业开展新产品、新服务研发活动。
并列两项任务
-/
def check_a06ed38236a5_34 : Rule := ⟨"市财政、科学技术部门", "建立合理的首购、订购风险分担与激励机制", "支持企业开展新产品、新服务研发活动", []⟩
theorem rule_a06ed38236a5_34 (x : Record) :
    review check_a06ed38236a5_34 x = .missing ↔ gap check_a06ed38236a5_34 x :=
  missing_iff check_a06ed38236a5_34 x
example : tests check_a06ed38236a5_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第三十七条（节选）　市、区人民政府应当制定促进科技创业的政策措施，支持创办科技企业。
并列两项任务
-/
def check_a06ed38236a5_37 : Rule := ⟨"市、区人民政府", "制定促进科技创业的政策措施", "支持创办科技企业", []⟩
theorem rule_a06ed38236a5_37 (x : Record) :
    review check_a06ed38236a5_37 x = .missing ↔ gap check_a06ed38236a5_37 x :=
  missing_iff check_a06ed38236a5_37 x
example : tests check_a06ed38236a5_37 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第三十九条（节选）　高等学校应当加强基础学科人才培养，优化教育资源配置；
并列两项任务
-/
def check_a06ed38236a5_39 : Rule := ⟨"高等学校", "加强基础学科人才培养", "优化教育资源配置", []⟩
theorem rule_a06ed38236a5_39 (x : Record) :
    review check_a06ed38236a5_39 x = .missing ↔ gap check_a06ed38236a5_39 x :=
  missing_iff check_a06ed38236a5_39 x
example : tests check_a06ed38236a5_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第四十六条（节选）　市人才工作、人力资源和社会保障、科学技术等部门应当完善相关政策，支持科技项目经理人、园区运营管理人才、创业孵化人才、知识产权人才、技术转移转化人才和法律服务人才等科技服务人才的培养和引进。
并列两项任务
-/
def check_a06ed38236a5_46 : Rule := ⟨"市人才工作、人力资源和社会保障、科学技术等部门", "完善相关政策", "支持科技项目经理人、园区运营管理人才、创业孵化人才、知识产权人才、技术转移转化人才和法律服务人才等科技服务人才的培养和引进", []⟩
theorem rule_a06ed38236a5_46 (x : Record) :
    review check_a06ed38236a5_46 x = .missing ↔ gap check_a06ed38236a5_46 x :=
  missing_iff check_a06ed38236a5_46 x
example : tests check_a06ed38236a5_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第六十四条（节选）　科研机构、高等学校、医疗卫生机构等事业单位和国有企业应当完善本单位科技创新尽职免责制度，明确相关负责人的合理注意义务和监督管理职责的具体要求。
并列两项任务
-/
def check_a06ed38236a5_64 : Rule := ⟨"科研机构、高等学校、医疗卫生机构等事业单位和国有企业", "完善本单位科技创新尽职免责制度", "明确相关负责人的合理注意义务和监督管理职责的具体要求", []⟩
theorem rule_a06ed38236a5_64 (x : Record) :
    review check_a06ed38236a5_64 x = .missing ↔ gap check_a06ed38236a5_64 x :=
  missing_iff check_a06ed38236a5_64 x
example : tests check_a06ed38236a5_64 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第十三条（节选）　城市副中心管理委员会、通州区人民政府应当建立健全行使市级管理职权的制度规范和保障机制，加强审批与监管衔接，提升管理运行效能。
并列三项任务
-/
def check_a6bfe7439702_13 : Rule := ⟨"城市副中心管理委员会、通州区人民政府", "建立健全行使市级管理职权的制度规范和保障机制", "加强审批与监管衔接", ["提升管理运行效能"]⟩
theorem rule_a6bfe7439702_13 (x : Record) :
    review check_a6bfe7439702_13 x = .missing ↔ gap check_a6bfe7439702_13 x :=
  missing_iff check_a6bfe7439702_13 x
example : tests check_a6bfe7439702_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第六十条（节选）　城市副中心管理委员会、通州区人民政府和北京经济技术开发区管理委员会应当做好城市副中心和亦庄新城规划建设管理发展的衔接与协调，推动台湖、马驹桥地区与亦庄新城核心区一体化发展。
并列两项任务
-/
def check_a6bfe7439702_60 : Rule := ⟨"城市副中心管理委员会、通州区人民政府和北京经济技术开发区管理委员会", "做好城市副中心和亦庄新城规划建设管理发展的衔接与协调", "推动台湖、马驹桥地区与亦庄新城核心区一体化发展", []⟩
theorem rule_a6bfe7439702_60 (x : Record) :
    review check_a6bfe7439702_60 x = .missing ↔ gap check_a6bfe7439702_60 x :=
  missing_iff check_a6bfe7439702_60 x
example : tests check_a6bfe7439702_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第二十七条（节选）　市和区人民政府应当鼓励、引导企业开展专利预警工作，支持行业协会、专利中介服务机构在专利预警方面为政府决策和企业发展提供服务，维护产业安全，提高企业应对专利纠纷的能力。
并列四项任务
-/
def check_a8bf81800eda_27 : Rule := ⟨"市和区人民政府", "鼓励、引导企业开展专利预警工作", "支持行业协会、专利中介服务机构在专利预警方面为政府决策和企业发展提供服务", ["维护产业安全", "提高企业应对专利纠纷的能力"]⟩
theorem rule_a8bf81800eda_27 (x : Record) :
    review check_a8bf81800eda_27 x = .missing ↔ gap check_a8bf81800eda_27 x :=
  missing_iff check_a8bf81800eda_27 x
example : tests check_a8bf81800eda_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第四条（节选）　市、区人民政府应当建立健全中医药工作联席会议制度，研究本行政区域促进中医药事业发展的政策，指导、督促有关政策措施的落实，协调解决中医药事业发展中的重大问题。
并列四项任务
-/
def check_45fd5cbb52ca_4 : Rule := ⟨"市、区人民政府", "建立健全中医药工作联席会议制度", "研究本行政区域促进中医药事业发展的政策", ["指导、督促有关政策措施的落实", "协调解决中医药事业发展中的重大问题"]⟩
theorem rule_45fd5cbb52ca_4 (x : Record) :
    review check_45fd5cbb52ca_4 x = .missing ↔ gap check_45fd5cbb52ca_4 x :=
  missing_iff check_45fd5cbb52ca_4 x
example : tests check_45fd5cbb52ca_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第三十五条（节选）　市、区教育、人力资源和社会保障、卫生健康、中医药等部门应当完善中医药继续教育制度，制定中医药专业技术人员培训计划，组织开展中医药基本知识和技能培训。
并列三项任务
-/
def check_45fd5cbb52ca_35 : Rule := ⟨"市、区教育、人力资源和社会保障、卫生健康、中医药等部门", "完善中医药继续教育制度", "制定中医药专业技术人员培训计划", ["组织开展中医药基本知识和技能培训"]⟩
theorem rule_45fd5cbb52ca_35 (x : Record) :
    review check_45fd5cbb52ca_35 x = .missing ↔ gap check_45fd5cbb52ca_35 x :=
  missing_iff check_45fd5cbb52ca_35 x
example : tests check_45fd5cbb52ca_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第三十六条（节选）　市、区中医药主管部门应当定期开展中医药师承教育项目，组织本市名老中医、具有较高学术水平和丰富临床经验的高年资中医药专家带徒授业。
并列两项任务
-/
def check_45fd5cbb52ca_36 : Rule := ⟨"市、区中医药主管部门", "定期开展中医药师承教育项目", "组织本市名老中医、具有较高学术水平和丰富临床经验的高年资中医药专家带徒授业", []⟩
theorem rule_45fd5cbb52ca_36 (x : Record) :
    review check_45fd5cbb52ca_36 x = .missing ↔ gap check_45fd5cbb52ca_36 x :=
  missing_iff check_45fd5cbb52ca_36 x
example : tests check_45fd5cbb52ca_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第九条（节选）　市、涉农区人民政府应当统筹规划、建设、管护城乡道路以及供水供电供气、垃圾处理、排水与污水处理、物流、客运、信息通信、广播电视、消防、防灾减灾等公共基础设施和新型基础设施，推动城乡基础设施标准协调、互联互通，保障农民生产生活和乡村发展需求。
并列三项任务
-/
def check_9233738b5baf_9 : Rule := ⟨"市、涉农区人民政府", "统筹规划、建设、管护城乡道路以及供水供电供气、垃圾处理、排水与污水处理、物流、客运、信息通信、广播电视、消防、防灾减灾等公共基础设施和新型基础设施", "推动城乡基础设施标准协调、互联互通", ["保障农民生产生活和乡村发展需求"]⟩
theorem rule_9233738b5baf_9 (x : Record) :
    review check_9233738b5baf_9 x = .missing ↔ gap check_9233738b5baf_9 x :=
  missing_iff check_9233738b5baf_9 x
example : tests check_9233738b5baf_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第十条（节选）　教育部门应当推动城区优质教育资源向乡村延伸，完善集团化办学、点对点帮扶、教师跨区跨校教研和培训、优质数字教育资源共享等政策措施。
并列两项任务
-/
def check_9233738b5baf_10 : Rule := ⟨"教育部门", "推动城区优质教育资源向乡村延伸", "完善集团化办学、点对点帮扶、教师跨区跨校教研和培训、优质数字教育资源共享等政策措施", []⟩
theorem rule_9233738b5baf_10 (x : Record) :
    review check_9233738b5baf_10 x = .missing ↔ gap check_9233738b5baf_10 x :=
  missing_iff check_9233738b5baf_10 x
example : tests check_9233738b5baf_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第十一条（节选）　卫生健康部门应当推动城区优质医疗资源向乡村下沉，完善医疗联合体建设、定期巡诊、互联网诊疗等政策措施，提高乡村医疗卫生服务水平。
并列三项任务
-/
def check_9233738b5baf_11 : Rule := ⟨"卫生健康部门", "推动城区优质医疗资源向乡村下沉", "完善医疗联合体建设、定期巡诊、互联网诊疗等政策措施", ["提高乡村医疗卫生服务水平"]⟩
theorem rule_9233738b5baf_11 (x : Record) :
    review check_9233738b5baf_11 x = .missing ↔ gap check_9233738b5baf_11 x :=
  missing_iff check_9233738b5baf_11 x
example : tests check_9233738b5baf_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第十二条（节选）　市、涉农区人民政府及其有关部门应当推进城乡基本养老服务均等化，统筹建设乡村养老服务设施；
并列两项任务
-/
def check_9233738b5baf_12 : Rule := ⟨"市、涉农区人民政府及其有关部门", "推进城乡基本养老服务均等化", "统筹建设乡村养老服务设施", []⟩
theorem rule_9233738b5baf_12 (x : Record) :
    review check_9233738b5baf_12 x = .missing ↔ gap check_9233738b5baf_12 x :=
  missing_iff check_9233738b5baf_12 x
example : tests check_9233738b5baf_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第十九条（节选）　农业农村、园林绿化等部门应当加强智慧农业应用场景建设，推进农业生产经营和管理服务数字化，推广高效集约、种养结合、智能管控的种植养殖工艺和模式，推广适合设施农业、林果作业、丘陵山地的智能农机装备。
并列四项任务
-/
def check_9233738b5baf_19 : Rule := ⟨"农业农村、园林绿化等部门", "加强智慧农业应用场景建设", "推进农业生产经营和管理服务数字化", ["推广高效集约、种养结合、智能管控的种植养殖工艺和模式", "推广适合设施农业、林果作业、丘陵山地的智能农机装备"]⟩
theorem rule_9233738b5baf_19 (x : Record) :
    review check_9233738b5baf_19 x = .missing ↔ gap check_9233738b5baf_19 x :=
  missing_iff check_9233738b5baf_19 x
example : tests check_9233738b5baf_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第二十一条（节选）　市农业农村、园林绿化部门应当完善扶持政策，支持现代设施农业发展，推动老旧设施改造利用，促进高效设施农业技术研发和推广应用。
并列四项任务
-/
def check_9233738b5baf_21 : Rule := ⟨"市农业农村、园林绿化部门", "完善扶持政策", "支持现代设施农业发展", ["推动老旧设施改造利用", "促进高效设施农业技术研发和推广应用"]⟩
theorem rule_9233738b5baf_21 (x : Record) :
    review check_9233738b5baf_21 x = .missing ↔ gap check_9233738b5baf_21 x :=
  missing_iff check_9233738b5baf_21 x
example : tests check_9233738b5baf_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第二十二条（节选）　市、涉农区人民政府及其有关部门应当完善技术指导、目录保护、品牌认证、宣传推介等政策措施，支持名特优新农产品和北京地理标志农产品相关产业发展，培育农产品北京优农品牌。
并列三项任务
-/
def check_9233738b5baf_22 : Rule := ⟨"市、涉农区人民政府及其有关部门", "完善技术指导、目录保护、品牌认证、宣传推介等政策措施", "支持名特优新农产品和北京地理标志农产品相关产业发展", ["培育农产品北京优农品牌"]⟩
theorem rule_9233738b5baf_22 (x : Record) :
    review check_9233738b5baf_22 x = .missing ↔ gap check_9233738b5baf_22 x :=
  missing_iff check_9233738b5baf_22 x
example : tests check_9233738b5baf_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第二十三条（节选）　商务、农业农村部门应当加强农产品流通体系建设，完善产地贮藏、预冷保鲜、冷链物流、城市配送设施，创新产地直供、平台优选等农产品电商模式，促进农产品产地与超市、社区、企业、学校等对接。
并列四项任务
-/
def check_9233738b5baf_23 : Rule := ⟨"商务、农业农村部门", "加强农产品流通体系建设", "完善产地贮藏、预冷保鲜、冷链物流、城市配送设施", ["创新产地直供、平台优选等农产品电商模式", "促进农产品产地与超市、社区、企业、学校等对接"]⟩
theorem rule_9233738b5baf_23 (x : Record) :
    review check_9233738b5baf_23 x = .missing ↔ gap check_9233738b5baf_23 x :=
  missing_iff check_9233738b5baf_23 x
example : tests check_9233738b5baf_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第二十七条（节选）　市、相关区人民政府及有关部门应当完善财政、金融和土地等扶持政策，促进农村集体经济发展；
并列两项任务
-/
def check_9233738b5baf_27 : Rule := ⟨"市、相关区人民政府及有关部门", "完善财政、金融和土地等扶持政策", "促进农村集体经济发展", []⟩
theorem rule_9233738b5baf_27 (x : Record) :
    review check_9233738b5baf_27 x = .missing ↔ gap check_9233738b5baf_27 x :=
  missing_iff check_9233738b5baf_27 x
example : tests check_9233738b5baf_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第二十九条（节选）　市、涉农区人民政府和有关部门应当完善乡村振兴人才培养、引进、管理、使用、流动和激励政策措施，加强乡村产业发展、教育、医疗卫生、经营管理、法律服务、社会工作、农业科技等实用人才队伍建设。
并列两项任务
-/
def check_9233738b5baf_29 : Rule := ⟨"市、涉农区人民政府和有关部门", "完善乡村振兴人才培养、引进、管理、使用、流动和激励政策措施", "加强乡村产业发展、教育、医疗卫生、经营管理、法律服务、社会工作、农业科技等实用人才队伍建设", []⟩
theorem rule_9233738b5baf_29 (x : Record) :
    review check_9233738b5baf_29 x = .missing ↔ gap check_9233738b5baf_29 x :=
  missing_iff check_9233738b5baf_29 x
example : tests check_9233738b5baf_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第三十二条（节选）　市、涉农区人民政府及其有关部门应当完善政策措施，支持外出务工经商人员、高校毕业生、退役军人、退休人员等返乡创业，参与乡村治理。
并列三项任务
-/
def check_9233738b5baf_32 : Rule := ⟨"市、涉农区人民政府及其有关部门", "完善政策措施", "支持外出务工经商人员、高校毕业生、退役军人、退休人员等返乡创业", ["参与乡村治理"]⟩
theorem rule_9233738b5baf_32 (x : Record) :
    review check_9233738b5baf_32 x = .missing ↔ gap check_9233738b5baf_32 x :=
  missing_iff check_9233738b5baf_32 x
example : tests check_9233738b5baf_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第三十四条（节选）　市、涉农区人民政府和有关部门应当组织开展新时代文明实践活动，开展文明村镇和文明家庭创建活动，倡导科学健康生活方式，培育文明乡风、良好家风、淳朴民风。
并列四项任务
-/
def check_9233738b5baf_34 : Rule := ⟨"市、涉农区人民政府和有关部门", "组织开展新时代文明实践活动", "开展文明村镇和文明家庭创建活动", ["倡导科学健康生活方式", "培育文明乡风、良好家风、淳朴民风"]⟩
theorem rule_9233738b5baf_34 (x : Record) :
    review check_9233738b5baf_34 x = .missing ↔ gap check_9233738b5baf_34 x :=
  missing_iff check_9233738b5baf_34 x
example : tests check_9233738b5baf_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第三十五条（节选）　文化和旅游、文物、农业农村等部门应当完善政策措施，加强对民间习俗、民族节庆、农事节气、乡土手工艺、地方餐饮的研究阐释和活态利用，保护传承利用重要农业文化遗产和非物质文化遗产。
并列三项任务
-/
def check_9233738b5baf_35 : Rule := ⟨"文化和旅游、文物、农业农村等部门", "完善政策措施", "加强对民间习俗、民族节庆、农事节气、乡土手工艺、地方餐饮的研究阐释和活态利用", ["保护传承利用重要农业文化遗产和非物质文化遗产"]⟩
theorem rule_9233738b5baf_35 (x : Record) :
    review check_9233738b5baf_35 x = .missing ↔ gap check_9233738b5baf_35 x :=
  missing_iff check_9233738b5baf_35 x
example : tests check_9233738b5baf_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第三十六条（节选）　涉农区、相关乡镇人民政府应当编制实施历史文化名镇名村保护规划、传统村落保护发展规划，开展资源调查、名录管理、维护修缮、风貌保护等工作。
并列两项任务
-/
def check_9233738b5baf_36 : Rule := ⟨"涉农区、相关乡镇人民政府", "编制实施历史文化名镇名村保护规划、传统村落保护发展规划", "开展资源调查、名录管理、维护修缮、风貌保护等工作", []⟩
theorem rule_9233738b5baf_36 (x : Record) :
    review check_9233738b5baf_36 x = .missing ↔ gap check_9233738b5baf_36 x :=
  missing_iff check_9233738b5baf_36 x
example : tests check_9233738b5baf_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第四十二条（节选）　涉农区人民政府及其有关部门应当保障农村人居环境设施建设用地需求，完善村庄小型建设项目简易审批和统筹实施制度。
并列两项任务
-/
def check_9233738b5baf_42 : Rule := ⟨"涉农区人民政府及其有关部门", "保障农村人居环境设施建设用地需求", "完善村庄小型建设项目简易审批和统筹实施制度", []⟩
theorem rule_9233738b5baf_42 (x : Record) :
    review check_9233738b5baf_42 x = .missing ↔ gap check_9233738b5baf_42 x :=
  missing_iff check_9233738b5baf_42 x
example : tests check_9233738b5baf_42 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第四十七条（节选）　涉农区人民政府应当制定村务、财务公开事项目录，明确公开内容、时间和程序。
并列两项任务
-/
def check_9233738b5baf_47 : Rule := ⟨"涉农区人民政府", "制定村务、财务公开事项目录", "明确公开内容、时间和程序", []⟩
theorem rule_9233738b5baf_47 (x : Record) :
    review check_9233738b5baf_47 x = .missing ↔ gap check_9233738b5baf_47 x :=
  missing_iff check_9233738b5baf_47 x
example : tests check_9233738b5baf_47 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第五十条（节选）　涉农区、乡镇人民政府应当加强基层执法能力建设，开展农村交通、消防、安全生产、房屋安全管理、公共卫生、自然灾害防御、食品药品安全等重点领域风险隐患排查和专项治理。
并列两项任务
-/
def check_9233738b5baf_50 : Rule := ⟨"涉农区、乡镇人民政府", "加强基层执法能力建设", "开展农村交通、消防、安全生产、房屋安全管理、公共卫生、自然灾害防御、食品药品安全等重点领域风险隐患排查和专项治理", []⟩
theorem rule_9233738b5baf_50 (x : Record) :
    review check_9233738b5baf_50 x = .missing ↔ gap check_9233738b5baf_50 x :=
  missing_iff check_9233738b5baf_50 x
example : tests check_9233738b5baf_50 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048e80f985422
原文节选
第五十五条（节选）　市发展改革、财政、规划和自然资源、生态环境、统计、水务、农业农村、园林绿化等部门应当开展生态产品基础信息调查和动态监测，制定生态产品目录清单；
并列两项任务
-/
def check_9233738b5baf_55 : Rule := ⟨"市发展改革、财政、规划和自然资源、生态环境、统计、水务、农业农村、园林绿化等部门", "开展生态产品基础信息调查和动态监测", "制定生态产品目录清单", []⟩
theorem rule_9233738b5baf_55 (x : Record) :
    review check_9233738b5baf_55 x = .missing ↔ gap check_9233738b5baf_55 x :=
  missing_iff check_9233738b5baf_55 x
example : tests check_9233738b5baf_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第三十四条（节选）　市和区、县人民政府应当加强人民防空预定的疏散地建设，做好城市疏散人口安置和物资储运、供应的准备工作。
并列两项任务
-/
def check_233cc09763ac_34 : Rule := ⟨"市和区、县人民政府", "加强人民防空预定的疏散地建设", "做好城市疏散人口安置和物资储运、供应的准备工作", []⟩
theorem rule_233cc09763ac_34 (x : Record) :
    review check_233cc09763ac_34 x = .missing ↔ gap check_233cc09763ac_34 x :=
  missing_iff check_233cc09763ac_34 x
example : tests check_233cc09763ac_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第八十四条（节选）　破产管理人协会应当加强行业自律，加大对破产管理人的培训力度，提高破产管理人的履职能力和水平。
并列三项任务
-/
def check_00d0640f5c72_84 : Rule := ⟨"破产管理人协会", "加强行业自律", "加大对破产管理人的培训力度", ["提高破产管理人的履职能力和水平"]⟩
theorem rule_00d0640f5c72_84 (x : Record) :
    review check_00d0640f5c72_84 x = .missing ↔ gap check_00d0640f5c72_84 x :=
  missing_iff check_00d0640f5c72_84 x
example : tests check_00d0640f5c72_84 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第八十七条（节选）　人民法院应当健全破产案件债权人权益保障机制，保障债权人会议对破产企业财产分配、处置的决策权，保障债权人的知情权、参与权和监督权。
并列三项任务
-/
def check_00d0640f5c72_87 : Rule := ⟨"人民法院", "健全破产案件债权人权益保障机制", "保障债权人会议对破产企业财产分配、处置的决策权", ["保障债权人的知情权、参与权和监督权"]⟩
theorem rule_00d0640f5c72_87 (x : Record) :
    review check_00d0640f5c72_87 x = .missing ↔ gap check_00d0640f5c72_87 x :=
  missing_iff check_00d0640f5c72_87 x
example : tests check_00d0640f5c72_87 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第十条（节选）　住房租赁、房地产经纪等行业组织应当加强行业自律，建立健全行业服务标准、行为规范、职业道德准则等行规行约，定期开展从业人员专业技能培训和评价，加强住房租赁纠纷的行业调解。
并列四项任务
-/
def check_22d355d9b812_10 : Rule := ⟨"住房租赁、房地产经纪等行业组织", "加强行业自律", "建立健全行业服务标准、行为规范、职业道德准则等行规行约", ["定期开展从业人员专业技能培训和评价", "加强住房租赁纠纷的行业调解"]⟩
theorem rule_22d355d9b812_10 (x : Record) :
    review check_22d355d9b812_10 x = .missing ↔ gap check_22d355d9b812_10 x :=
  missing_iff check_22d355d9b812_10 x
example : tests check_22d355d9b812_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第二十九条（节选）　市知识产权部门应当建立中小企业海外知识产权应急援助机制，鼓励、引导中小企业建立知识产权预警制度。
并列两项任务
-/
def check_6c2c6488da41_29 : Rule := ⟨"市知识产权部门", "建立中小企业海外知识产权应急援助机制", "鼓励、引导中小企业建立知识产权预警制度", []⟩
theorem rule_6c2c6488da41_29 (x : Record) :
    review check_6c2c6488da41_29 x = .missing ↔ gap check_6c2c6488da41_29 x :=
  missing_iff check_6c2c6488da41_29 x
example : tests check_6c2c6488da41_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第二十六条（节选）　市科学技术部门及相关部门应当建立健全相关服务规范，加强对科技成果转化服务机构的监督管理。
并列两项任务
-/
def check_832c2986d018_26 : Rule := ⟨"市科学技术部门及相关部门", "建立健全相关服务规范", "加强对科技成果转化服务机构的监督管理", []⟩
theorem rule_832c2986d018_26 (x : Record) :
    review check_832c2986d018_26 x = .missing ↔ gap check_832c2986d018_26 x :=
  missing_iff check_832c2986d018_26 x
example : tests check_832c2986d018_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1854f1b30a4e
原文节选
第三十二条（节选）　市、区人民政府应当完善科技成果转化配套条件，制定科技成果中试熟化与产业化用地用房保障政策，加强住房、医疗、教育等公共服务设施建设，推动符合产业发展定位的科技成果落地转化。
并列四项任务
-/
def check_832c2986d018_32 : Rule := ⟨"市、区人民政府", "完善科技成果转化配套条件", "制定科技成果中试熟化与产业化用地用房保障政策", ["加强住房、医疗、教育等公共服务设施建设", "推动符合产业发展定位的科技成果落地转化"]⟩
theorem rule_832c2986d018_32 (x : Record) :
    review check_832c2986d018_32 x = .missing ↔ gap check_832c2986d018_32 x :=
  missing_iff check_832c2986d018_32 x
example : tests check_832c2986d018_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第九条（节选）　市、区人民政府及其有关部门应当指导、督促机关、单位做好保密宣传教育工作，鼓励大众传播媒介面向社会进行保密宣传教育。
并列两项任务
-/
def check_b82d056c48b1_9 : Rule := ⟨"市、区人民政府及其有关部门", "指导、督促机关、单位做好保密宣传教育工作", "鼓励大众传播媒介面向社会进行保密宣传教育", []⟩
theorem rule_b82d056c48b1_9 (x : Record) :
    review check_b82d056c48b1_9 x = .missing ↔ gap check_b82d056c48b1_9 x :=
  missing_iff check_b82d056c48b1_9 x
example : tests check_b82d056c48b1_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第十条（节选）　市、区人民政府应当加强对全民健身工作的领导，健全乡镇人民政府、街道办事处统筹本辖区全民健身工作的职能、机构和工作机制；
并列两项任务
-/
def check_a0ef8dd9b933_10 : Rule := ⟨"市、区人民政府", "加强对全民健身工作的领导", "健全乡镇人民政府、街道办事处统筹本辖区全民健身工作的职能、机构和工作机制", []⟩
theorem rule_a0ef8dd9b933_10 (x : Record) :
    review check_a0ef8dd9b933_10 x = .missing ↔ gap check_a0ef8dd9b933_10 x :=
  missing_iff check_a0ef8dd9b933_10 x
example : tests check_a0ef8dd9b933_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第十一条（节选）　市、区人民政府应当制定并完善政策措施，促进全社会的全民健身活动和健身服务业发展；
并列两项任务
-/
def check_a0ef8dd9b933_11 : Rule := ⟨"市、区人民政府", "制定并完善政策措施", "促进全社会的全民健身活动和健身服务业发展", []⟩
theorem rule_a0ef8dd9b933_11 (x : Record) :
    review check_a0ef8dd9b933_11 x = .missing ↔ gap check_a0ef8dd9b933_11 x :=
  missing_iff check_a0ef8dd9b933_11 x
example : tests check_a0ef8dd9b933_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第五条（节选）　市、区人民政府应当健全公共文化服务体系建设综合协调机制，统筹指导、协调公共文化服务保障工作，研究制定、督促落实重大公共文化服务保障政策，协调解决公共文化服务体系建设的重大问题，促进公共文化服务与相关领域融合发展。
并列五项任务
-/
def check_70b7445c1a91_5 : Rule := ⟨"市、区人民政府", "健全公共文化服务体系建设综合协调机制", "统筹指导、协调公共文化服务保障工作", ["研究制定、督促落实重大公共文化服务保障政策", "协调解决公共文化服务体系建设的重大问题", "促进公共文化服务与相关领域融合发展"]⟩
theorem rule_70b7445c1a91_5 (x : Record) :
    review check_70b7445c1a91_5 x = .missing ↔ gap check_70b7445c1a91_5 x :=
  missing_iff check_70b7445c1a91_5 x
example : tests check_70b7445c1a91_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第二十八条（节选）　文化和旅游、广播电视、新闻出版、电影、文物、体育、科技等部门应当加强对本行业、本领域公共文化服务需求的调查研究，制定符合行业发展规律、贴近群众文化需求的政策措施，推动公共文化服务供给与群众文化需求有效对接。
并列三项任务
-/
def check_70b7445c1a91_28 : Rule := ⟨"文化和旅游、广播电视、新闻出版、电影、文物、体育、科技等部门", "加强对本行业、本领域公共文化服务需求的调查研究", "制定符合行业发展规律、贴近群众文化需求的政策措施", ["推动公共文化服务供给与群众文化需求有效对接"]⟩
theorem rule_70b7445c1a91_28 (x : Record) :
    review check_70b7445c1a91_28 x = .missing ↔ gap check_70b7445c1a91_28 x :=
  missing_iff check_70b7445c1a91_28 x
example : tests check_70b7445c1a91_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第四十条（节选）　各级人民政府及其有关部门应当支持法治文化产品创作和展示，推进法治文化惠民工程，培育法治文化传播品牌，建设法治宣传教育基地并免费向公众开放；
并列四项任务
-/
def check_70b7445c1a91_40 : Rule := ⟨"各级人民政府及其有关部门", "支持法治文化产品创作和展示", "推进法治文化惠民工程", ["培育法治文化传播品牌", "建设法治宣传教育基地并免费向公众开放"]⟩
theorem rule_70b7445c1a91_40 (x : Record) :
    review check_70b7445c1a91_40 x = .missing ↔ gap check_70b7445c1a91_40 x :=
  missing_iff check_70b7445c1a91_40 x
example : tests check_70b7445c1a91_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第四十三条（节选）　教育、文化和旅游等有关部门应当加强面向在校学生的公共文化服务，推动优质公共文化服务进校园；
并列两项任务
-/
def check_70b7445c1a91_43 : Rule := ⟨"教育、文化和旅游等有关部门", "加强面向在校学生的公共文化服务", "推动优质公共文化服务进校园", []⟩
theorem rule_70b7445c1a91_43 (x : Record) :
    review check_70b7445c1a91_43 x = .missing ↔ gap check_70b7445c1a91_43 x :=
  missing_iff check_70b7445c1a91_43 x
example : tests check_70b7445c1a91_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第六十条（节选）　文化和旅游、广播电视、新闻出版、电影、教育、体育、科技、文物等行业主管部门应当定期组织培训，提高公共文化服务从业人员的职业素养和服务能力。
并列两项任务
-/
def check_70b7445c1a91_60 : Rule := ⟨"文化和旅游、广播电视、新闻出版、电影、教育、体育、科技、文物等行业主管部门", "定期组织培训", "提高公共文化服务从业人员的职业素养和服务能力", []⟩
theorem rule_70b7445c1a91_60 (x : Record) :
    review check_70b7445c1a91_60 x = .missing ↔ gap check_70b7445c1a91_60 x :=
  missing_iff check_70b7445c1a91_60 x
example : tests check_70b7445c1a91_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第三十九条（节选）　市卫生健康、民政、医疗保障等部门应当健全医养结合工作机制，加强医疗卫生服务与养老服务在政策体系、服务制度、业务流程等方面的协调衔接。
并列两项任务
-/
def check_a5d1e412c3da_39 : Rule := ⟨"市卫生健康、民政、医疗保障等部门", "健全医养结合工作机制", "加强医疗卫生服务与养老服务在政策体系、服务制度、业务流程等方面的协调衔接", []⟩
theorem rule_a5d1e412c3da_39 (x : Record) :
    review check_a5d1e412c3da_39 x = .missing ↔ gap check_a5d1e412c3da_39 x :=
  missing_iff check_a5d1e412c3da_39 x
example : tests check_a5d1e412c3da_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第四十一条（节选）　卫生健康部门应当支持医疗卫生机构通过新建、转型、改扩建等形式，发展康复、护理、安宁疗护机构；
并列两项任务
-/
def check_a5d1e412c3da_41 : Rule := ⟨"卫生健康部门", "支持医疗卫生机构通过新建、转型、改扩建等形式", "发展康复、护理、安宁疗护机构", []⟩
theorem rule_a5d1e412c3da_41 (x : Record) :
    review check_a5d1e412c3da_41 x = .missing ↔ gap check_a5d1e412c3da_41 x :=
  missing_iff check_a5d1e412c3da_41 x
example : tests check_a5d1e412c3da_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市单用途预付卡管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd099f3b530e
原文节选
第五条（节选）　市、区人民政府应当加强对预付卡工作的领导，建立健全长效管理工作协调机制，明确有关部门监督管理职责，做好消费者合法权益保护工作。
并列四项任务
-/
def check_490acade2619_5 : Rule := ⟨"市、区人民政府", "加强对预付卡工作的领导", "建立健全长效管理工作协调机制", ["明确有关部门监督管理职责", "做好消费者合法权益保护工作"]⟩
theorem rule_490acade2619_5 (x : Record) :
    review check_490acade2619_5 x = .missing ↔ gap check_490acade2619_5 x :=
  missing_iff check_490acade2619_5 x
example : tests check_490acade2619_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第五条（节选）　司法行政部门与公安机关、检察机关、审判机关等办案机关（以下统称办案机关）及相关行政管理部门应当建立司法鉴定工作衔接协调机制，研究解决司法鉴定管理与使用中的重大问题，完善信息交流和情况通报制度，推动部门间信息化管理平台对接和数据共享，规范和保障司法鉴定活动。
并列五项任务
-/
def check_366595abd7c7_5 : Rule := ⟨"司法行政部门与公安机关、检察机关、审判机关等办案机关（以下统称办案机关）及相关行政管理部门", "建立司法鉴定工作衔接协调机制", "研究解决司法鉴定管理与使用中的重大问题", ["完善信息交流和情况通报制度", "推动部门间信息化管理平台对接和数据共享", "规范和保障司法鉴定活动"]⟩
theorem rule_366595abd7c7_5 (x : Record) :
    review check_366595abd7c7_5 x = .missing ↔ gap check_366595abd7c7_5 x :=
  missing_iff check_366595abd7c7_5 x
example : tests check_366595abd7c7_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第十七条（节选）　地方金融组织应当制定金融风险应急预案，明确金融风险的种类、级别、处置机构及人员、处置程序和应急措施等内容；
并列两项任务
-/
def check_29dd9e4fd8af_17 : Rule := ⟨"地方金融组织", "制定金融风险应急预案", "明确金融风险的种类、级别、处置机构及人员、处置程序和应急措施等内容", []⟩
theorem rule_29dd9e4fd8af_17 (x : Record) :
    review check_29dd9e4fd8af_17 x = .missing ↔ gap check_29dd9e4fd8af_17 x :=
  missing_iff check_29dd9e4fd8af_17 x
example : tests check_29dd9e4fd8af_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第三十条（节选）　有关主管部门应当公布审批事项清单，制定全市统一的工程建设项目审批服务事项规范标准、办事指南实用手册和事项申报材料规范。
并列两项任务
-/
def check_6265f046b122_30 : Rule := ⟨"有关主管部门", "公布审批事项清单", "制定全市统一的工程建设项目审批服务事项规范标准、办事指南实用手册和事项申报材料规范", []⟩
theorem rule_6265f046b122_30 (x : Record) :
    review check_6265f046b122_30 x = .missing ↔ gap check_6265f046b122_30 x :=
  missing_iff check_6265f046b122_30 x
example : tests check_6265f046b122_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第二十五条（节选）　区人民政府应当加强对议事协调工作的指导，健全完善相关工作指引。
并列两项任务
-/
def check_491eeed24ef3_25 : Rule := ⟨"区人民政府", "加强对议事协调工作的指导", "健全完善相关工作指引", []⟩
theorem rule_491eeed24ef3_25 (x : Record) :
    review check_491eeed24ef3_25 x = .missing ↔ gap check_491eeed24ef3_25 x :=
  missing_iff check_491eeed24ef3_25 x
example : tests check_491eeed24ef3_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第十条（节选）　市投资促进服务机构应当统筹外商投资招商引资工作，编制招商引资中长期规划，加强招商引资与中国国际服务贸易交易会、中关村论坛、北京文化论坛、金融街论坛等会展平台和国际经贸、文化、科技、体育等交流联动，创新招商引资模式，推动政府部门、引资机构、商会、协会、企业等多方参与外商投资促进。
并列五项任务
-/
def check_2139762f0f55_10 : Rule := ⟨"市投资促进服务机构", "统筹外商投资招商引资工作", "编制招商引资中长期规划", ["加强招商引资与中国国际服务贸易交易会、中关村论坛、北京文化论坛、金融街论坛等会展平台和国际经贸、文化、科技、体育等交流联动", "创新招商引资模式", "推动政府部门、引资机构、商会、协会、企业等多方参与外商投资促进"]⟩
theorem rule_2139762f0f55_10 (x : Record) :
    review check_2139762f0f55_10 x = .missing ↔ gap check_2139762f0f55_10 x :=
  missing_iff check_2139762f0f55_10 x
example : tests check_2139762f0f55_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第二十四条（节选）　市商务部门应当制定外商投资企业投诉工作管理办法，明确投诉方式、投诉处理时限等内容。
并列两项任务
-/
def check_2139762f0f55_24 : Rule := ⟨"市商务部门", "制定外商投资企业投诉工作管理办法", "明确投诉方式、投诉处理时限等内容", []⟩
theorem rule_2139762f0f55_24 (x : Record) :
    review check_2139762f0f55_24 x = .missing ↔ gap check_2139762f0f55_24 x :=
  missing_iff check_2139762f0f55_24 x
example : tests check_2139762f0f55_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第三十五条（节选）　市人力资源和社会保障部门应当建立健全境外职业资格认可目录并动态调整，优化配套举措；
并列两项任务
-/
def check_2139762f0f55_35 : Rule := ⟨"市人力资源和社会保障部门", "建立健全境外职业资格认可目录并动态调整", "优化配套举措", []⟩
theorem rule_2139762f0f55_35 (x : Record) :
    review check_2139762f0f55_35 x = .missing ↔ gap check_2139762f0f55_35 x :=
  missing_iff check_2139762f0f55_35 x
example : tests check_2139762f0f55_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第二十七条（节选）　负有安全生产监督管理职责的部门应当编制本行业、领域安全风险辨识评估标准，指导、督促生产经营单位落实安全风险分级管控责任、实现有效管控，加强新兴行业、领域以及使用新工艺、新技术、新材料等的安全风险辨识。
并列三项任务
-/
def check_714a6aeecc12_27 : Rule := ⟨"负有安全生产监督管理职责的部门", "编制本行业、领域安全风险辨识评估标准", "指导、督促生产经营单位落实安全风险分级管控责任、实现有效管控", ["加强新兴行业、领域以及使用新工艺、新技术、新材料等的安全风险辨识"]⟩
theorem rule_714a6aeecc12_27 (x : Record) :
    review check_714a6aeecc12_27 x = .missing ↔ gap check_714a6aeecc12_27 x :=
  missing_iff check_714a6aeecc12_27 x
example : tests check_714a6aeecc12_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第九条（节选）　市和区、县人民政府应当制定和完善对困难群体适龄儿童、少年的就学补助政策，保障农村、家庭经济困难和残疾适龄儿童、少年等接受义务教育。
并列两项任务
-/
def check_92bcc0147d61_9 : Rule := ⟨"市和区、县人民政府", "制定和完善对困难群体适龄儿童、少年的就学补助政策", "保障农村、家庭经济困难和残疾适龄儿童、少年等接受义务教育", []⟩
theorem rule_92bcc0147d61_9 (x : Record) :
    review check_92bcc0147d61_9 x = .missing ↔ gap check_92bcc0147d61_9 x :=
  missing_iff check_92bcc0147d61_9 x
example : tests check_92bcc0147d61_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第四十九条（节选）　市和区、县人民政府应当建立健全义务教育经费的审计监督、统计和定期公告制度，加强管理，提高经费的使用效益。
并列三项任务
-/
def check_92bcc0147d61_49 : Rule := ⟨"市和区、县人民政府", "建立健全义务教育经费的审计监督、统计和定期公告制度", "加强管理", ["提高经费的使用效益"]⟩
theorem rule_92bcc0147d61_49 (x : Record) :
    review check_92bcc0147d61_49 x = .missing ↔ gap check_92bcc0147d61_49 x :=
  missing_iff check_92bcc0147d61_49 x
example : tests check_92bcc0147d61_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810fe825169
原文节选
第二十九条（节选）　负有国防教育职责的部门应当建立国防教育责任制，落实国防教育工作。
并列两项任务
-/
def check_18b6bf551313_29 : Rule := ⟨"负有国防教育职责的部门", "建立国防教育责任制", "落实国防教育工作", []⟩
theorem rule_18b6bf551313_29 (x : Record) :
    review check_18b6bf551313_29 x = .missing ↔ gap check_18b6bf551313_29 x :=
  missing_iff check_18b6bf551313_29 x
example : tests check_18b6bf551313_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第十七条（节选）　本市各级人民政府应当采取多种措施，促进妇女就业，鼓励、支持妇女自主创业；
并列三项任务
-/
def check_608c67bfe4b5_17 : Rule := ⟨"本市各级人民政府", "采取多种措施", "促进妇女就业", ["鼓励、支持妇女自主创业"]⟩
theorem rule_608c67bfe4b5_17 (x : Record) :
    review check_608c67bfe4b5_17 x = .missing ↔ gap check_608c67bfe4b5_17 x :=
  missing_iff check_608c67bfe4b5_17 x
example : tests check_608c67bfe4b5_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第三十九条（节选）　企业、事业单位、社会组织应当建立健全以职工代表大会为基本形式的民主管理制度，保障职工民主管理权利的实现。
并列两项任务
-/
def check_b6dee3f2f244_39 : Rule := ⟨"企业、事业单位、社会组织", "建立健全以职工代表大会为基本形式的民主管理制度", "保障职工民主管理权利的实现", []⟩
theorem rule_b6dee3f2f244_39 (x : Record) :
    review check_b6dee3f2f244_39 x = .missing ↔ gap check_b6dee3f2f244_39 x :=
  missing_iff check_b6dee3f2f244_39 x
example : tests check_b6dee3f2f244_39 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第七条（节选）　市、区人民政府及其有关部门应当加强森林资源保护的宣传教育和知识普及，开展自然教育活动，支持科普、义务植树等宣传教育基地建设。
并列三项任务
-/
def check_663cc1b16af1_7 : Rule := ⟨"市、区人民政府及其有关部门", "加强森林资源保护的宣传教育和知识普及", "开展自然教育活动", ["支持科普、义务植树等宣传教育基地建设"]⟩
theorem rule_663cc1b16af1_7 (x : Record) :
    review check_663cc1b16af1_7 x = .missing ↔ gap check_663cc1b16af1_7 x :=
  missing_iff check_663cc1b16af1_7 x
example : tests check_663cc1b16af1_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第十一条（节选）　市规划和自然资源、园林绿化部门应当加强林权登记和林业管理的工作衔接和业务协同，做好资料移交、数据整合和信息共享工作，协调解决工作推进中的重大问题。
并列三项任务
-/
def check_663cc1b16af1_11 : Rule := ⟨"市规划和自然资源、园林绿化部门", "加强林权登记和林业管理的工作衔接和业务协同", "做好资料移交、数据整合和信息共享工作", ["协调解决工作推进中的重大问题"]⟩
theorem rule_663cc1b16af1_11 (x : Record) :
    review check_663cc1b16af1_11 x = .missing ↔ gap check_663cc1b16af1_11 x :=
  missing_iff check_663cc1b16af1_11 x
example : tests check_663cc1b16af1_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第二十四条（节选）　有关区人民政府及其有关部门应当统筹各类补助资金，保障护林人员待遇。
并列两项任务
-/
def check_663cc1b16af1_24 : Rule := ⟨"有关区人民政府及其有关部门", "统筹各类补助资金", "保障护林人员待遇", []⟩
theorem rule_663cc1b16af1_24 (x : Record) :
    review check_663cc1b16af1_24 x = .missing ↔ gap check_663cc1b16af1_24 x :=
  missing_iff check_663cc1b16af1_24 x
example : tests check_663cc1b16af1_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第二十五条（节选）　市、区人民政府应当完善现代林业产业支持政策，加强技术创新和示范推广，引导林业产业绿色、优质、安全、高效发展。
并列三项任务
-/
def check_663cc1b16af1_25 : Rule := ⟨"市、区人民政府", "完善现代林业产业支持政策", "加强技术创新和示范推广", ["引导林业产业绿色、优质、安全、高效发展"]⟩
theorem rule_663cc1b16af1_25 (x : Record) :
    review check_663cc1b16af1_25 x = .missing ↔ gap check_663cc1b16af1_25 x :=
  missing_iff check_663cc1b16af1_25 x
example : tests check_663cc1b16af1_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第三十三条（节选）　发展改革、财政、生态环境、规划和自然资源、园林绿化、统计等有关部门应当完善生态产品价值核算方法，探索核算结果应用，推进森林生态产品价值实现。
并列三项任务
-/
def check_663cc1b16af1_33 : Rule := ⟨"发展改革、财政、生态环境、规划和自然资源、园林绿化、统计等有关部门", "完善生态产品价值核算方法", "探索核算结果应用", ["推进森林生态产品价值实现"]⟩
theorem rule_663cc1b16af1_33 (x : Record) :
    review check_663cc1b16af1_33 x = .missing ↔ gap check_663cc1b16af1_33 x :=
  missing_iff check_663cc1b16af1_33 x
example : tests check_663cc1b16af1_33 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第十五条（节选）　市和区人民政府应当组织卫生健康等部门和残疾人联合会编制康复机构建设发展计划，建立公益性康复机构；
并列两项任务
-/
def check_d4c0b22ca88a_15 : Rule := ⟨"市和区人民政府", "组织卫生健康等部门和残疾人联合会编制康复机构建设发展计划", "建立公益性康复机构", []⟩
theorem rule_d4c0b22ca88a_15 (x : Record) :
    review check_d4c0b22ca88a_15 x = .missing ↔ gap check_d4c0b22ca88a_15 x :=
  missing_iff check_d4c0b22ca88a_15 x
example : tests check_d4c0b22ca88a_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第二十一条（节选）　教育部门应当指导各类医学院校和其他有关院校增设康复课程，设置相关专业，开展康复科学研究与教学。
并列三项任务
-/
def check_d4c0b22ca88a_21 : Rule := ⟨"教育部门", "指导各类医学院校和其他有关院校增设康复课程", "设置相关专业", ["开展康复科学研究与教学"]⟩
theorem rule_d4c0b22ca88a_21 (x : Record) :
    review check_d4c0b22ca88a_21 x = .missing ↔ gap check_d4c0b22ca88a_21 x :=
  missing_iff check_d4c0b22ca88a_21 x
example : tests check_d4c0b22ca88a_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第十六条（节选）　医疗保健机构应当采取措施，提高婴儿的母乳喂养率。
并列两项任务
-/
def check_2d953da17fac_16 : Rule := ⟨"医疗保健机构", "采取措施", "提高婴儿的母乳喂养率", []⟩
theorem rule_2d953da17fac_16 (x : Record) :
    review check_2d953da17fac_16 x = .missing ↔ gap check_2d953da17fac_16 x :=
  missing_iff check_2d953da17fac_16 x
example : tests check_2d953da17fac_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第三条（节选）　市和区、县人民政府应当支持消费者协会的工作，保障其职能的正常履行和必要的经费。
并列两项任务
-/
def check_6a7f1ac0321c_3 : Rule := ⟨"市和区、县人民政府", "支持消费者协会的工作", "保障其职能的正常履行和必要的经费", []⟩
theorem rule_6a7f1ac0321c_3 (x : Record) :
    review check_6a7f1ac0321c_3 x = .missing ↔ gap check_6a7f1ac0321c_3 x :=
  missing_iff check_6a7f1ac0321c_3 x
example : tests check_6a7f1ac0321c_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第三条（节选）　市和区、县人民政府应当加强水域的统一规划和综合开发利用，保护渔业资源和渔业水域生态环境。
并列两项任务
-/
def check_a9d6f84a4a88_3 : Rule := ⟨"市和区、县人民政府", "加强水域的统一规划和综合开发利用", "保护渔业资源和渔业水域生态环境", []⟩
theorem rule_a9d6f84a4a88_3 (x : Record) :
    review check_a9d6f84a4a88_3 x = .missing ↔ gap check_a9d6f84a4a88_3 x :=
  missing_iff check_a9d6f84a4a88_3 x
example : tests check_a9d6f84a4a88_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第十九条（节选）　市和区、县人民政府及渔业行政主管部门应当加强渔业资源增殖工作，采取措施，促进渔业资源增殖。
并列三项任务
-/
def check_a9d6f84a4a88_19 : Rule := ⟨"市和区、县人民政府及渔业行政主管部门", "加强渔业资源增殖工作", "采取措施", ["促进渔业资源增殖"]⟩
theorem rule_a9d6f84a4a88_19 (x : Record) :
    review check_a9d6f84a4a88_19 x = .missing ↔ gap check_a9d6f84a4a88_19 x :=
  missing_iff check_a9d6f84a4a88_19 x
example : tests check_a9d6f84a4a88_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第三十条（节选）　建立应急救援队伍的行政机关和单位应当加强对应急救援队伍专业技能的培训，提高抢险救援和安全防护能力。
并列两项任务
-/
def check_c747a087ce4a_30 : Rule := ⟨"建立应急救援队伍的行政机关和单位", "加强对应急救援队伍专业技能的培训", "提高抢险救援和安全防护能力", []⟩
theorem rule_c747a087ce4a_30 (x : Record) :
    review check_c747a087ce4a_30 x = .missing ↔ gap check_c747a087ce4a_30 x :=
  missing_iff check_c747a087ce4a_30 x
example : tests check_c747a087ce4a_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第三十二条（节选）　市和区、县人民政府应当设置应对突发事件专项准备资金，保障突发事件应对工作所需经费。
并列两项任务
-/
def check_c747a087ce4a_32 : Rule := ⟨"市和区、县人民政府", "设置应对突发事件专项准备资金", "保障突发事件应对工作所需经费", []⟩
theorem rule_c747a087ce4a_32 (x : Record) :
    review check_c747a087ce4a_32 x = .missing ↔ gap check_c747a087ce4a_32 x :=
  missing_iff check_c747a087ce4a_32 x
example : tests check_c747a087ce4a_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第七条（节选）　市和区、县人民政府应当建立、完善职业教育督导制度，加强教育督导机构和督导队伍建设。
并列两项任务
-/
def check_27499f068498_7 : Rule := ⟨"市和区、县人民政府", "建立、完善职业教育督导制度", "加强教育督导机构和督导队伍建设", []⟩
theorem rule_27499f068498_7 (x : Record) :
    review check_27499f068498_7 x = .missing ↔ gap check_27499f068498_7 x :=
  missing_iff check_27499f068498_7 x
example : tests check_27499f068498_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第十五条（节选）　郊区（县）人民政府应当建立区（县）、乡（镇）、村三级职业教育网络，组织和举办多种形式的农业实用技术培训和非农产业的职业培训。
并列两项任务
-/
def check_27499f068498_15 : Rule := ⟨"郊区（县）人民政府", "建立区（县）、乡（镇）、村三级职业教育网络", "组织和举办多种形式的农业实用技术培训和非农产业的职业培训", []⟩
theorem rule_27499f068498_15 (x : Record) :
    review check_27499f068498_15 x = .missing ↔ gap check_27499f068498_15 x :=
  missing_iff check_27499f068498_15 x
example : tests check_27499f068498_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第十九条（节选）　市和区、县人民政府、有关部门应当加强职业教育科学研究和教学研究以及教材建设，提供并发布职业需求信息，开展职业咨询、职业指导和职业介绍，建立、健全职业教育服务体系。
并列四项任务
-/
def check_27499f068498_19 : Rule := ⟨"市和区、县人民政府、有关部门", "加强职业教育科学研究和教学研究以及教材建设", "提供并发布职业需求信息", ["开展职业咨询、职业指导和职业介绍", "建立、健全职业教育服务体系"]⟩
theorem rule_27499f068498_19 (x : Record) :
    review check_27499f068498_19 x = .missing ↔ gap check_27499f068498_19 x :=
  missing_iff check_27499f068498_19 x
example : tests check_27499f068498_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国防震减灾法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
原文节选
第二十四条（节选）　有关行政主管部门应当加强对地震应急和救护物资生产、销售的监督管理，引导市民储备必要的应急和救护物资，提高市民在地震灾害中自救、互救的能力。
并列三项任务
-/
def check_a031177a6e8e_24 : Rule := ⟨"有关行政主管部门", "加强对地震应急和救护物资生产、销售的监督管理", "引导市民储备必要的应急和救护物资", ["提高市民在地震灾害中自救、互救的能力"]⟩
theorem rule_a031177a6e8e_24 (x : Record) :
    review check_a031177a6e8e_24 x = .missing ↔ gap check_a031177a6e8e_24 x :=
  missing_iff check_a031177a6e8e_24 x
example : tests check_a031177a6e8e_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第五十二条（节选）　行业协会应当加强行业自律，开展从业人员教育培训，引导会员单位以及从业人员依法开展建筑绿色发展相关活动。
并列三项任务
-/
def check_869b4067cc8c_52 : Rule := ⟨"行业协会", "加强行业自律", "开展从业人员教育培训", ["引导会员单位以及从业人员依法开展建筑绿色发展相关活动"]⟩
theorem rule_869b4067cc8c_52 (x : Record) :
    review check_869b4067cc8c_52 x = .missing ↔ gap check_869b4067cc8c_52 x :=
  missing_iff check_869b4067cc8c_52 x
example : tests check_869b4067cc8c_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第四十条（节选）　涉农区、乡镇人民政府应当合理安排农村房屋建设用地，保障选址安全，规范设计施工，加强审批管理；
并列四项任务
-/
def check_0358d2cfdd3e_40 : Rule := ⟨"涉农区、乡镇人民政府", "合理安排农村房屋建设用地", "保障选址安全", ["规范设计施工", "加强审批管理"]⟩
theorem rule_0358d2cfdd3e_40 (x : Record) :
    review check_0358d2cfdd3e_40 x = .missing ↔ gap check_0358d2cfdd3e_40 x :=
  missing_iff check_0358d2cfdd3e_40 x
example : tests check_0358d2cfdd3e_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第五条（节选）　市人民政府应当加强接诉即办工作保障，强化监督检查，督促责任落实；
并列三项任务
-/
def check_d0b8878945dc_5 : Rule := ⟨"市人民政府", "加强接诉即办工作保障", "强化监督检查", ["督促责任落实"]⟩
theorem rule_d0b8878945dc_5 (x : Record) :
    review check_d0b8878945dc_5 x = .missing ↔ gap check_d0b8878945dc_5 x :=
  missing_iff check_d0b8878945dc_5 x
example : tests check_d0b8878945dc_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第十八条（节选）　市、区政府部门应当优化办事流程，提升政务服务效能；
并列两项任务
-/
def check_d0b8878945dc_18 : Rule := ⟨"市、区政府部门", "优化办事流程", "提升政务服务效能", []⟩
theorem rule_d0b8878945dc_18 (x : Record) :
    review check_d0b8878945dc_18 x = .missing ↔ gap check_d0b8878945dc_18 x :=
  missing_iff check_d0b8878945dc_18 x
example : tests check_d0b8878945dc_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第二十一条（节选）　人力资源和社会保障、政务服务和数据管理及其他用卡场景业务主管部门应当加强线上线下业务安全管理，建立突发事件应急处置机制，加强风险监测，采取相应的技术措施和其他必要措施，做好京津冀一卡通相关数据安全和网络安全工作；
并列五项任务
-/
def check_45d8995b8dcc_21 : Rule := ⟨"人力资源和社会保障、政务服务和数据管理及其他用卡场景业务主管部门", "加强线上线下业务安全管理", "建立突发事件应急处置机制", ["加强风险监测", "采取相应的技术措施和其他必要措施", "做好京津冀一卡通相关数据安全和网络安全工作"]⟩
theorem rule_45d8995b8dcc_21 (x : Record) :
    review check_45d8995b8dcc_21 x = .missing ↔ gap check_45d8995b8dcc_21 x :=
  missing_iff check_45d8995b8dcc_21 x
example : tests check_45d8995b8dcc_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第四十四条（节选）　市、区人民政府及其有关部门和有关组织应当强化数字经济安全风险综合研判，推动关键产品多元化供给，提高产业链供应链韧性；
并列三项任务
-/
def check_38d40b066a52_44 : Rule := ⟨"市、区人民政府及其有关部门和有关组织", "强化数字经济安全风险综合研判", "推动关键产品多元化供给", ["提高产业链供应链韧性"]⟩
theorem rule_38d40b066a52_44 (x : Record) :
    review check_38d40b066a52_44 x = .missing ↔ gap check_38d40b066a52_44 x :=
  missing_iff check_38d40b066a52_44 x
example : tests check_38d40b066a52_44 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第四十九条（节选）　发展改革、市场监管、网信等部门应当建立健全平台经济治理规则和监管方式，依法查处垄断和不正当竞争行为，保障平台从业人员、中小企业和消费者合法权益。
并列三项任务
-/
def check_38d40b066a52_49 : Rule := ⟨"发展改革、市场监管、网信等部门", "建立健全平台经济治理规则和监管方式", "依法查处垄断和不正当竞争行为", ["保障平台从业人员、中小企业和消费者合法权益"]⟩
theorem rule_38d40b066a52_49 (x : Record) :
    review check_38d40b066a52_49 x = .missing ↔ gap check_38d40b066a52_49 x :=
  missing_iff check_38d40b066a52_49 x
example : tests check_38d40b066a52_49 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第五十二条（节选）　财政、发展改革、科技、经济和信息化等部门应当统筹运用财政资金和各类产业基金，加大对数字经济关键核心技术研发、重大创新载体平台建设、应用示范和产业化发展等方面的资金支持力度，引导和支持天使投资、风险投资等社会力量加大资金投入，鼓励金融机构开展数字经济领域的产品和服务创新。
并列四项任务
-/
def check_38d40b066a52_52 : Rule := ⟨"财政、发展改革、科技、经济和信息化等部门", "统筹运用财政资金和各类产业基金", "加大对数字经济关键核心技术研发、重大创新载体平台建设、应用示范和产业化发展等方面的资金支持力度", ["引导和支持天使投资、风险投资等社会力量加大资金投入", "鼓励金融机构开展数字经济领域的产品和服务创新"]⟩
theorem rule_38d40b066a52_52 (x : Record) :
    review check_38d40b066a52_52 x = .missing ↔ gap check_38d40b066a52_52 x :=
  missing_iff check_38d40b066a52_52 x
example : tests check_38d40b066a52_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第五十四条（节选）　大型活动的主办、承办单位应当制定文明保障方案，完善相应保障措施，加强对参加人员的文明宣传和教育。
并列三项任务
-/
def check_f169fc7964b5_54 : Rule := ⟨"大型活动的主办、承办单位", "制定文明保障方案", "完善相应保障措施", ["加强对参加人员的文明宣传和教育"]⟩
theorem rule_f169fc7964b5_54 (x : Record) :
    review check_f169fc7964b5_54 x = .missing ↔ gap check_f169fc7964b5_54 x :=
  missing_iff check_f169fc7964b5_54 x
example : tests check_f169fc7964b5_54 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第五十五条（节选）　互联网租赁自行车经营企业及物流配送等企业应当建立企业交通安全管理制度，落实道路交通安全防范责任制度；
并列两项任务
-/
def check_f169fc7964b5_55 : Rule := ⟨"互联网租赁自行车经营企业及物流配送等企业", "建立企业交通安全管理制度", "落实道路交通安全防范责任制度", []⟩
theorem rule_f169fc7964b5_55 (x : Record) :
    review check_f169fc7964b5_55 x = .missing ↔ gap check_f169fc7964b5_55 x :=
  missing_iff check_f169fc7964b5_55 x
example : tests check_f169fc7964b5_55 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第七条（节选）　旅游者和旅游经营者应当遵守文明旅游公约，保护旅游资源和生态环境，维护旅游秩序。
并列三项任务
-/
def check_4c578a87a59e_7 : Rule := ⟨"旅游者和旅游经营者", "遵守文明旅游公约", "保护旅游资源和生态环境", ["维护旅游秩序"]⟩
theorem rule_4c578a87a59e_7 (x : Record) :
    review check_4c578a87a59e_7 x = .missing ↔ gap check_4c578a87a59e_7 x :=
  missing_iff check_4c578a87a59e_7 x
example : tests check_4c578a87a59e_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第十五条（节选）　市、区人民政府应当加强对乡村旅游的规划引导，加大乡村生态环境和文化遗存保护力度，改善乡村停车场、厕所、垃圾污水处理等基础服务设施，支持特色村镇的开发与建设，促进乡村休闲旅游产业发展。
并列五项任务
-/
def check_4c578a87a59e_15 : Rule := ⟨"市、区人民政府", "加强对乡村旅游的规划引导", "加大乡村生态环境和文化遗存保护力度", ["改善乡村停车场、厕所、垃圾污水处理等基础服务设施", "支持特色村镇的开发与建设", "促进乡村休闲旅游产业发展"]⟩
theorem rule_4c578a87a59e_15 (x : Record) :
    review check_4c578a87a59e_15 x = .missing ↔ gap check_4c578a87a59e_15 x :=
  missing_iff check_4c578a87a59e_15 x
example : tests check_4c578a87a59e_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289076504716
原文节选
第十八条（节选）　市、区人民政府应当组织旅游、城市管理和交通等有关行政部门建立健全旅游公共服务体系，完善旅游公共服务设施，提升旅游公共服务的质量和水平。
并列三项任务
-/
def check_4c578a87a59e_18 : Rule := ⟨"市、区人民政府", "组织旅游、城市管理和交通等有关行政部门建立健全旅游公共服务体系", "完善旅游公共服务设施", ["提升旅游公共服务的质量和水平"]⟩
theorem rule_4c578a87a59e_18 (x : Record) :
    review check_4c578a87a59e_18 x = .missing ↔ gap check_4c578a87a59e_18 x :=
  missing_iff check_4c578a87a59e_18 x
example : tests check_4c578a87a59e_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第七条（节选）　政府及其有关部门应当提供资金、人员培训等方面的支持，鼓励以服务残疾人、老年人为宗旨的公益慈善组织的发展。
并列两项任务
-/
def check_79c697495497_7 : Rule := ⟨"政府及其有关部门", "提供资金、人员培训等方面的支持", "鼓励以服务残疾人、老年人为宗旨的公益慈善组织的发展", []⟩
theorem rule_79c697495497_7 (x : Record) :
    review check_79c697495497_7 x = .missing ↔ gap check_79c697495497_7 x :=
  missing_iff check_79c697495497_7 x
example : tests check_79c697495497_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第八条（节选）　残疾人联合会、老年人组织应当组织编制无障碍服务通用知识读本，普及无障碍服务知识，指导有关单位开展无障碍服务技能培训，提升对残疾人、老年人等社会成员的服务水平。
并列四项任务
-/
def check_79c697495497_8 : Rule := ⟨"残疾人联合会、老年人组织", "组织编制无障碍服务通用知识读本", "普及无障碍服务知识", ["指导有关单位开展无障碍服务技能培训", "提升对残疾人、老年人等社会成员的服务水平"]⟩
theorem rule_79c697495497_8 (x : Record) :
    review check_79c697495497_8 x = .missing ↔ gap check_79c697495497_8 x :=
  missing_iff check_79c697495497_8 x
example : tests check_79c697495497_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第十九条（节选）　学校应当完善管理制度，保障未成年学生在课间、课后使用学校的体育运动场地、设施开展体育锻炼；
并列两项任务
-/
def check_1885527c062b_19 : Rule := ⟨"学校", "完善管理制度", "保障未成年学生在课间、课后使用学校的体育运动场地、设施开展体育锻炼", []⟩
theorem rule_1885527c062b_19 (x : Record) :
    review check_1885527c062b_19 x = .missing ↔ gap check_1885527c062b_19 x :=
  missing_iff check_1885527c062b_19 x
example : tests check_1885527c062b_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第四十条（节选）　市、区人民政府应当建立和改善适合未成年人的活动场所和设施，支持公益性未成年人活动场所和设施的建设、运行，鼓励社会力量兴办适合未成年人的活动场所和设施，并加强管理。
并列四项任务
-/
def check_1885527c062b_40 : Rule := ⟨"市、区人民政府", "建立和改善适合未成年人的活动场所和设施", "支持公益性未成年人活动场所和设施的建设、运行", ["鼓励社会力量兴办适合未成年人的活动场所和设施", "并加强管理"]⟩
theorem rule_1885527c062b_40 (x : Record) :
    review check_1885527c062b_40 x = .missing ↔ gap check_1885527c062b_40 x :=
  missing_iff check_1885527c062b_40 x
example : tests check_1885527c062b_40 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第四十五条（节选）　市、区人民政府及其教育等部门应当保障特殊教育学校、幼儿园的办学、办园条件，鼓励和支持社会力量举办特殊教育学校、幼儿园。
并列两项任务
-/
def check_1885527c062b_45 : Rule := ⟨"市、区人民政府及其教育等部门", "保障特殊教育学校、幼儿园的办学、办园条件", "鼓励和支持社会力量举办特殊教育学校、幼儿园", []⟩
theorem rule_1885527c062b_45 (x : Record) :
    review check_1885527c062b_45 x = .missing ↔ gap check_1885527c062b_45 x :=
  missing_iff check_1885527c062b_45 x
example : tests check_1885527c062b_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188ad4a228e30e0
原文节选
第五十二条（节选）　公安、民政、教育、卫生健康、网信等部门应当制定报告指引，细化报告情形，指导、督促相关的密切接触未成年人的单位依法履行报告义务。
并列三项任务
-/
def check_1885527c062b_52 : Rule := ⟨"公安、民政、教育、卫生健康、网信等部门", "制定报告指引", "细化报告情形", ["指导、督促相关的密切接触未成年人的单位依法履行报告义务"]⟩
theorem rule_1885527c062b_52 (x : Record) :
    review check_1885527c062b_52 x = .missing ↔ gap check_1885527c062b_52 x :=
  missing_iff check_1885527c062b_52 x
example : tests check_1885527c062b_52 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef527203b737c
原文节选
第十一条（节选）　市规划自然资源、市交通主管部门应当制定新建、改建、扩建公共建筑和居住小区等配建停车泊位的标准，明确上限、下限，并建立动态调整机制。
并列三项任务
-/
def check_68a446d89fc1_11 : Rule := ⟨"市规划自然资源、市交通主管部门", "制定新建、改建、扩建公共建筑和居住小区等配建停车泊位的标准", "明确上限、下限", ["并建立动态调整机制"]⟩
theorem rule_68a446d89fc1_11 (x : Record) :
    review check_68a446d89fc1_11 x = .missing ↔ gap check_68a446d89fc1_11 x :=
  missing_iff check_68a446d89fc1_11 x
example : tests check_68a446d89fc1_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3e7cb93808
原文节选
第二十五条（节选）　水土保持设施的管护单位应当建立健全日常管护制度，保障设施正常运行，并保存水土保持设施清单和管护记录。
并列三项任务
-/
def check_59c897e1fced_25 : Rule := ⟨"水土保持设施的管护单位", "建立健全日常管护制度", "保障设施正常运行", ["并保存水土保持设施清单和管护记录"]⟩
theorem rule_59c897e1fced_25 (x : Record) :
    review check_59c897e1fced_25 x = .missing ↔ gap check_59c897e1fced_25 x :=
  missing_iff check_59c897e1fced_25 x
example : tests check_59c897e1fced_25 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第二十三条（节选）　市、有关区人民政府应当加强永定河流域山区防洪工程、道路、桥梁、电力、通信等基础设施建设，提高山区防洪减灾能力。
并列两项任务
-/
def check_a1d28a3cc3d7_23 : Rule := ⟨"市、有关区人民政府", "加强永定河流域山区防洪工程、道路、桥梁、电力、通信等基础设施建设", "提高山区防洪减灾能力", []⟩
theorem rule_a1d28a3cc3d7_23 (x : Record) :
    review check_a1d28a3cc3d7_23 x = .missing ↔ gap check_a1d28a3cc3d7_23 x :=
  missing_iff check_a1d28a3cc3d7_23 x
example : tests check_a1d28a3cc3d7_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第三十四条（节选）　水务部门应当采取水系间联通互济、水资源合理调度配置、科学调节河道流量等措施，提升永定河流域水资源优化配置能力，保障流域内水资源充分利用。
并列三项任务
-/
def check_a1d28a3cc3d7_34 : Rule := ⟨"水务部门", "采取水系间联通互济、水资源合理调度配置、科学调节河道流量等措施", "提升永定河流域水资源优化配置能力", ["保障流域内水资源充分利用"]⟩
theorem rule_a1d28a3cc3d7_34 (x : Record) :
    review check_a1d28a3cc3d7_34 x = .missing ↔ gap check_a1d28a3cc3d7_34 x :=
  missing_iff check_a1d28a3cc3d7_34 x
example : tests check_a1d28a3cc3d7_34 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第四十五条（节选）　生态环境、水务、园林绿化、规划和自然资源等部门应当加强永定河流域生物多样性保护，实施栖息地修复、生态通道修复、河湖自然岸线保护等措施，维护流域生物多样性和生态系统完整性。
并列三项任务
-/
def check_a1d28a3cc3d7_45 : Rule := ⟨"生态环境、水务、园林绿化、规划和自然资源等部门", "加强永定河流域生物多样性保护", "实施栖息地修复、生态通道修复、河湖自然岸线保护等措施", ["维护流域生物多样性和生态系统完整性"]⟩
theorem rule_a1d28a3cc3d7_45 (x : Record) :
    review check_a1d28a3cc3d7_45 x = .missing ↔ gap check_a1d28a3cc3d7_45 x :=
  missing_iff check_a1d28a3cc3d7_45 x
example : tests check_a1d28a3cc3d7_45 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedbbd0a63cf5
原文节选
第五十一条（节选）　市、有关区水务、文化和旅游、文物、规划和自然资源等部门应当统筹利用博物馆、纪念馆、展览馆、文化馆、陈列室、水工程等资源，加强流域文化的内涵挖掘和宣传展示，支持开展流域文化传承、传播活动。
并列三项任务
-/
def check_a1d28a3cc3d7_51 : Rule := ⟨"市、有关区水务、文化和旅游、文物、规划和自然资源等部门", "统筹利用博物馆、纪念馆、展览馆、文化馆、陈列室、水工程等资源", "加强流域文化的内涵挖掘和宣传展示", ["支持开展流域文化传承、传播活动"]⟩
theorem rule_a1d28a3cc3d7_51 (x : Record) :
    review check_a1d28a3cc3d7_51 x = .missing ↔ gap check_a1d28a3cc3d7_51 x :=
  missing_iff check_a1d28a3cc3d7_51 x
example : tests check_a1d28a3cc3d7_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第二十九条（节选）　水行政主管部门和生态环境部门应当运用信息化手段对河湖水质实施动态监测，定期公布水质监测结果。
并列两项任务
-/
def check_67ba9cb96090_29 : Rule := ⟨"水行政主管部门和生态环境部门", "运用信息化手段对河湖水质实施动态监测", "定期公布水质监测结果", []⟩
theorem rule_67ba9cb96090_29 (x : Record) :
    review check_67ba9cb96090_29 x = .missing ↔ gap check_67ba9cb96090_29 x :=
  missing_iff check_67ba9cb96090_29 x
example : tests check_67ba9cb96090_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280515d446bd
原文节选
第二条（节选）　法律援助服务机构应当接受法律援助机构的指派，安排人员办理法律援助。
并列两项任务
-/
def check_6e07009da71d_2 : Rule := ⟨"法律援助服务机构", "接受法律援助机构的指派", "安排人员办理法律援助", []⟩
theorem rule_6e07009da71d_2 (x : Record) :
    review check_6e07009da71d_2 x = .missing ↔ gap check_6e07009da71d_2 x :=
  missing_iff check_6e07009da71d_2 x
example : tests check_6e07009da71d_2 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第三十六条（节选）　单位、住宅区物业服务企业应当加强电动自行车消防安全管理，组织开展日常巡查，制止违规停放、充电等行为。
并列三项任务
-/
def check_e9ae54ac125c_36 : Rule := ⟨"单位、住宅区物业服务企业", "加强电动自行车消防安全管理", "组织开展日常巡查", ["制止违规停放、充电等行为"]⟩
theorem rule_e9ae54ac125c_36 (x : Record) :
    review check_e9ae54ac125c_36 x = .missing ↔ gap check_e9ae54ac125c_36 x :=
  missing_iff check_e9ae54ac125c_36 x
example : tests check_e9ae54ac125c_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第五十一条（节选）　市、区人民政府应当组织建设消防安全监控系统，完善火灾防范和预警机制。
并列两项任务
-/
def check_e9ae54ac125c_51 : Rule := ⟨"市、区人民政府", "组织建设消防安全监控系统", "完善火灾防范和预警机制", []⟩
theorem rule_e9ae54ac125c_51 (x : Record) :
    review check_e9ae54ac125c_51 x = .missing ↔ gap check_e9ae54ac125c_51 x :=
  missing_iff check_e9ae54ac125c_51 x
example : tests check_e9ae54ac125c_51 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第七十一条（节选）　市、区人民政府应当组织消防监管、交通、卫生健康、城市管理等有关部门制定火灾应急预案，明确火灾应急处置的组织指挥体系和部门职责、处置程序、人员疏散、保障措施等内容。
并列两项任务
-/
def check_e9ae54ac125c_71 : Rule := ⟨"市、区人民政府", "组织消防监管、交通、卫生健康、城市管理等有关部门制定火灾应急预案", "明确火灾应急处置的组织指挥体系和部门职责、处置程序、人员疏散、保障措施等内容", []⟩
theorem rule_e9ae54ac125c_71 (x : Record) :
    review check_e9ae54ac125c_71 x = .missing ↔ gap check_e9ae54ac125c_71 x :=
  missing_iff check_e9ae54ac125c_71 x
example : tests check_e9ae54ac125c_71 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第七十三条（节选）　市住房和城乡建设主管部门应当发布住宅小区物业服务项目清单，明确物业服务内容和标准。
并列两项任务
-/
def check_f6387d871123_73 : Rule := ⟨"市住房和城乡建设主管部门", "发布住宅小区物业服务项目清单", "明确物业服务内容和标准", []⟩
theorem rule_f6387d871123_73 (x : Record) :
    review check_f6387d871123_73 x = .missing ↔ gap check_f6387d871123_73 x :=
  missing_iff check_f6387d871123_73 x
example : tests check_f6387d871123_73 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第四十一条（节选）　市、区卫生健康部门应当加强医疗机构用血质量控制管理，建立医疗机构临床用血评价制度，定期组织对医疗机构临床用血情况进行评价；
并列三项任务
-/
def check_04091771d681_41 : Rule := ⟨"市、区卫生健康部门", "加强医疗机构用血质量控制管理", "建立医疗机构临床用血评价制度", ["定期组织对医疗机构临床用血情况进行评价"]⟩
theorem rule_04091771d681_41 (x : Record) :
    review check_04091771d681_41 x = .missing ↔ gap check_04091771d681_41 x :=
  missing_iff check_04091771d681_41 x
example : tests check_04091771d681_41 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第七条（节选）　市、有关区人民政府应当建立健全专家咨询机制，组织对生态涵养区生态保护和绿色发展的战略、政策、规划、措施等重大事项开展咨询。
并列两项任务
-/
def check_3c0366df0d92_7 : Rule := ⟨"市、有关区人民政府", "建立健全专家咨询机制", "组织对生态涵养区生态保护和绿色发展的战略、政策、规划、措施等重大事项开展咨询", []⟩
theorem rule_3c0366df0d92_7 (x : Record) :
    review check_3c0366df0d92_7 x = .missing ↔ gap check_3c0366df0d92_7 x :=
  missing_iff check_3c0366df0d92_7 x
example : tests check_3c0366df0d92_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第三十条（节选）　科技、经济和信息化、规划和自然资源、商务、农业农村、文化旅游、园林绿化等有关部门应当制定支持政策，鼓励和引导生态旅游、精品民宿、森林康养、田园综合体、农村电商、智慧物流、数字经济、科创智能等适宜生态涵养区的新兴业态发展。
并列两项任务
-/
def check_3c0366df0d92_30 : Rule := ⟨"科技、经济和信息化、规划和自然资源、商务、农业农村、文化旅游、园林绿化等有关部门", "制定支持政策", "鼓励和引导生态旅游、精品民宿、森林康养、田园综合体、农村电商、智慧物流、数字经济、科创智能等适宜生态涵养区的新兴业态发展", []⟩
theorem rule_3c0366df0d92_30 (x : Record) :
    review check_3c0366df0d92_30 x = .missing ↔ gap check_3c0366df0d92_30 x :=
  missing_iff check_3c0366df0d92_30 x
example : tests check_3c0366df0d92_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第三十五条（节选）　市和有关区教育、发展改革、财政、规划和自然资源等部门应当支持生态涵养区基础教育发展，改善办学条件，加强师资队伍建设，鼓励有关区与中心城区优质学校合作，提高基础教育质量和水平。
并列五项任务
-/
def check_3c0366df0d92_35 : Rule := ⟨"市和有关区教育、发展改革、财政、规划和自然资源等部门", "支持生态涵养区基础教育发展", "改善办学条件", ["加强师资队伍建设", "鼓励有关区与中心城区优质学校合作", "提高基础教育质量和水平"]⟩
theorem rule_3c0366df0d92_35 (x : Record) :
    review check_3c0366df0d92_35 x = .missing ↔ gap check_3c0366df0d92_35 x :=
  missing_iff check_3c0366df0d92_35 x
example : tests check_3c0366df0d92_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第十条（节选）　城市管理部门应当组织生活垃圾集中收集、运输、处理设施对公众开放，建立生活垃圾管理宣传教育基地。
并列两项任务
-/
def check_1cbc7a1b3f49_10 : Rule := ⟨"城市管理部门", "组织生活垃圾集中收集、运输、处理设施对公众开放", "建立生活垃圾管理宣传教育基地", []⟩
theorem rule_1cbc7a1b3f49_10 (x : Record) :
    review check_1cbc7a1b3f49_10 x = .missing ↔ gap check_1cbc7a1b3f49_10 x :=
  missing_iff check_1cbc7a1b3f49_10 x
example : tests check_1cbc7a1b3f49_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第二十九条（节选）　市、区人民政府应当加快建筑垃圾资源化处理设施建设，提高处理能力，并制定建筑垃圾综合管理循环利用政策，促进建筑垃圾排放减量化、运输规范化、处置资源化以及再生产品利用规模化。
并列四项任务
-/
def check_1cbc7a1b3f49_29 : Rule := ⟨"市、区人民政府", "加快建筑垃圾资源化处理设施建设", "提高处理能力", ["并制定建筑垃圾综合管理循环利用政策", "促进建筑垃圾排放减量化、运输规范化、处置资源化以及再生产品利用规模化"]⟩
theorem rule_1cbc7a1b3f49_29 (x : Record) :
    review check_1cbc7a1b3f49_29 x = .missing ↔ gap check_1cbc7a1b3f49_29 x :=
  missing_iff check_1cbc7a1b3f49_29 x
example : tests check_1cbc7a1b3f49_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第十六条（节选）　版权、文化和旅游部门应当加强对著作权侵权违法行为的监管，制定适应网络环境和数字经济形态的著作权保护措施。
并列两项任务
-/
def check_37cf4ece56e5_16 : Rule := ⟨"版权、文化和旅游部门", "加强对著作权侵权违法行为的监管", "制定适应网络环境和数字经济形态的著作权保护措施", []⟩
theorem rule_37cf4ece56e5_16 (x : Record) :
    review check_37cf4ece56e5_16 x = .missing ↔ gap check_37cf4ece56e5_16 x :=
  missing_iff check_37cf4ece56e5_16 x
example : tests check_37cf4ece56e5_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第三十五条（节选）　市知识产权部门应当引导、支持公益性专利导航工具类产品的开发，组织开展专利导航培训。
并列两项任务
-/
def check_37cf4ece56e5_35 : Rule := ⟨"市知识产权部门", "引导、支持公益性专利导航工具类产品的开发", "组织开展专利导航培训", []⟩
theorem rule_37cf4ece56e5_35 (x : Record) :
    review check_37cf4ece56e5_35 x = .missing ↔ gap check_37cf4ece56e5_35 x :=
  missing_iff check_37cf4ece56e5_35 x
example : tests check_37cf4ece56e5_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3ea4191707b6
原文节选
第二十八条（节选）　文化旅游、广播电视、电影、网信、市场监督管理等部门应当加强行业监管，落实禁毒工作责任。
并列两项任务
-/
def check_ea0d759128f0_28 : Rule := ⟨"文化旅游、广播电视、电影、网信、市场监督管理等部门", "加强行业监管", "落实禁毒工作责任", []⟩
theorem rule_ea0d759128f0_28 (x : Record) :
    review check_ea0d759128f0_28 x = .missing ↔ gap check_ea0d759128f0_28 x :=
  missing_iff check_ea0d759128f0_28 x
example : tests check_ea0d759128f0_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7690bb9e3173
原文节选
第十三条（节选）　市农业农村、园林绿化部门应当组织开展种质资源普查和专项调查，收集、整理、登记、保存、鉴定、评价种质资源。
并列两项任务
-/
def check_ea7d5f1b9db0_13 : Rule := ⟨"市农业农村、园林绿化部门", "组织开展种质资源普查和专项调查", "收集、整理、登记、保存、鉴定、评价种质资源", []⟩
theorem rule_ea7d5f1b9db0_13 (x : Record) :
    review check_ea7d5f1b9db0_13 x = .missing ↔ gap check_ea7d5f1b9db0_13 x :=
  missing_iff check_ea7d5f1b9db0_13 x
example : tests check_ea7d5f1b9db0_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第六条（节选）　市和区、县人民政府应当制定政策，鼓励和支持社会力量兴办科普事业，促进科普工作国内、国际间的合作与交流。
并列三项任务
-/
def check_d02355c26278_6 : Rule := ⟨"市和区、县人民政府", "制定政策", "鼓励和支持社会力量兴办科普事业", ["促进科普工作国内、国际间的合作与交流"]⟩
theorem rule_d02355c26278_6 (x : Record) :
    review check_d02355c26278_6 x = .missing ↔ gap check_d02355c26278_6 x :=
  missing_iff check_d02355c26278_6 x
example : tests check_d02355c26278_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第五条（节选）　市、区人民政府有关部门应当建立健全突发公共卫生事件预防和应急处置责任制，落实部门联动机制，推进信息互联互通和工作协同。
并列三项任务
-/
def check_d0d3c410d074_5 : Rule := ⟨"市、区人民政府有关部门", "建立健全突发公共卫生事件预防和应急处置责任制", "落实部门联动机制", ["推进信息互联互通和工作协同"]⟩
theorem rule_d0d3c410d074_5 (x : Record) :
    review check_d0d3c410d074_5 x = .missing ↔ gap check_d0d3c410d074_5 x :=
  missing_iff check_d0d3c410d074_5 x
example : tests check_d0d3c410d074_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第十三条（节选）　市和区、县卫生行政部门应当加强对精神卫生专业人员的在职培训，提高其业务水平和工作能力；
并列两项任务
-/
def check_20a816d10e6c_13 : Rule := ⟨"市和区、县卫生行政部门", "加强对精神卫生专业人员的在职培训", "提高其业务水平和工作能力", []⟩
theorem rule_20a816d10e6c_13 (x : Record) :
    review check_20a816d10e6c_13 x = .missing ↔ gap check_20a816d10e6c_13 x :=
  missing_iff check_20a816d10e6c_13 x
example : tests check_20a816d10e6c_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第三十五条（节选）　绿化委员会应当指导各单位义务植树责任区和义务植树基地的建设和管理，做好服务工作。
并列两项任务
-/
def check_0073d439641f_35 : Rule := ⟨"绿化委员会", "指导各单位义务植树责任区和义务植树基地的建设和管理", "做好服务工作", []⟩
theorem rule_0073d439641f_35 (x : Record) :
    review check_0073d439641f_35 x = .missing ↔ gap check_0073d439641f_35 x :=
  missing_iff check_0073d439641f_35 x
example : tests check_0073d439641f_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市节水条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018625671f5b46d8
原文节选
第四十六条（节选）　市、区人民政府应当统筹财政、政府固定资产投资等相关资金，支持节水型社会建设、节水技术科研、农业节水技术推广、工业和服务业节水技术改造、地下水超采区综合治理、公共供水管网漏损控制、再生水利用等。
并列两项任务
-/
def check_a06122e15e49_46 : Rule := ⟨"市、区人民政府", "统筹财政、政府固定资产投资等相关资金", "支持节水型社会建设、节水技术科研、农业节水技术推广、工业和服务业节水技术改造、地下水超采区综合治理、公共供水管网漏损控制、再生水利用等", []⟩
theorem rule_a06122e15e49_46 (x : Record) :
    review check_a06122e15e49_46 x = .missing ↔ gap check_a06122e15e49_46 x :=
  missing_iff check_a06122e15e49_46 x
example : tests check_a06122e15e49_46 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第五条（节选）　政府有关部门、运营单位及相关社会组织应当开展轨道交通运营安全教育和宣传，提高社会公众安全意识。
并列两项任务
-/
def check_74c873796ae2_5 : Rule := ⟨"政府有关部门、运营单位及相关社会组织", "开展轨道交通运营安全教育和宣传", "提高社会公众安全意识", []⟩
theorem rule_74c873796ae2_5 (x : Record) :
    review check_74c873796ae2_5 x = .missing ↔ gap check_74c873796ae2_5 x :=
  missing_iff check_74c873796ae2_5 x
example : tests check_74c873796ae2_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
