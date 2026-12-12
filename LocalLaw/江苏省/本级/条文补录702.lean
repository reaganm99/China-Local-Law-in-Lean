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

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第三十三条（节选）　县级以上地方人民政府以及发展改革、科技、工业和信息化、商务、数据、市场监督管理等部门应当采取措施，引导和支持数字经济核心产业龙头企业、高新技术企业，以及科技型中小企业和专精特新中小企业发展，培育多层次、递进式的数字产业企业梯队，形成大中小企业相互协同、优势互补的发展格局。
县级以上职责
-/
def check_fbaa91550a49_33 : Rule := ⟨.countyUp, "县级以上地方人民政府以及发展改革、科技、工业和信息化、商务、数据、市场监督管理等部门", "采取措施，引导和支持数字经济核心产业龙头企业、高新技术企业，以及科技型中小企业和专精特新中小企业发展，培育多层次、递进式的数字产业企业梯队，形成大中小企业相互协同、优势互补的发展格局", false⟩
theorem rule_fbaa91550a49_33 (xs : List Entry) :
    review check_fbaa91550a49_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fbaa91550a49_33 x :=
  witness _ _
example : tests check_fbaa91550a49_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第五十五条（节选）　县级以上地方人民政府以及民政、工业和信息化等部门应当加强智慧养老体系建设，推进移动终端、可穿戴设备、服务机器人等智能设备在居家、社区、机构等养老场景集成应用，推广智慧养老服务平台，提供简便快捷的养老政务服务、公共服务、公益服务和链接市场服务。
县级以上职责
-/
def check_fbaa91550a49_55 : Rule := ⟨.countyUp, "县级以上地方人民政府以及民政、工业和信息化等部门", "加强智慧养老体系建设，推进移动终端、可穿戴设备、服务机器人等智能设备在居家、社区、机构等养老场景集成应用，推广智慧养老服务平台，提供简便快捷的养老政务服务、公共服务、公益服务和链接市场服务", false⟩
theorem rule_fbaa91550a49_55 (xs : List Entry) :
    review check_fbaa91550a49_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fbaa91550a49_55 x :=
  witness _ _
example : tests check_fbaa91550a49_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c23eb232052
原文节选
第七十条（节选）　县级以上地方人民政府应当完善投融资服务体系，拓宽数字经济市场主体融资渠道，发挥政策性基金作用，重点支持数字经济领域重大项目建设和高成长、初创型企业发展。
县级以上职责
-/
def check_fbaa91550a49_70 : Rule := ⟨.countyUp, "县级以上地方人民政府", "完善投融资服务体系，拓宽数字经济市场主体融资渠道，发挥政策性基金作用，重点支持数字经济领域重大项目建设和高成长、初创型企业发展", false⟩
theorem rule_fbaa91550a49_70 (xs : List Entry) :
    review check_fbaa91550a49_70 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fbaa91550a49_70 x :=
  witness _ _
example : tests check_fbaa91550a49_70 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第二十六条（节选）　县级以上地方人民政府、有关部门应当引导企业等经营主体提升数据治理能力。
县级以上职责
-/
def check_6b8312be9606_26 : Rule := ⟨.countyUp, "县级以上地方人民政府、有关部门", "引导企业等经营主体提升数据治理能力", false⟩
theorem rule_6b8312be9606_26 (xs : List Entry) :
    review check_6b8312be9606_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b8312be9606_26 x :=
  witness _ _
example : tests check_6b8312be9606_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第五十五条（节选）　地方各级人民政府、农业农村等有关部门应当推进数据在农业生产、加工、销售、物流等领域的应用，推动建设以数据和模型为支撑的数智化场景，提升农业农村生产经营和管理服务的数字化、精准化、智能化水平。
各级职责
-/
def check_6b8312be9606_55 : Rule := ⟨.localLevels, "地方各级人民政府、农业农村等有关部门", "推进数据在农业生产、加工、销售、物流等领域的应用，推动建设以数据和模型为支撑的数智化场景，提升农业农村生产经营和管理服务的数字化、精准化、智能化水平", false⟩
theorem rule_6b8312be9606_55 (xs : List Entry) :
    review check_6b8312be9606_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b8312be9606_55 x :=
  witness _ _
example : tests check_6b8312be9606_55 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第五十七条（节选）　县级以上地方人民政府、有关部门应当提高科技领域数据汇聚整合和共享开放水平，推动数据支撑和服务科学研究、技术创新，通过数智融合等提升协同创新能力，促进产业创新发展。
县级以上职责
-/
def check_6b8312be9606_57 : Rule := ⟨.countyUp, "县级以上地方人民政府、有关部门", "提高科技领域数据汇聚整合和共享开放水平，推动数据支撑和服务科学研究、技术创新，通过数智融合等提升协同创新能力，促进产业创新发展", false⟩
theorem rule_6b8312be9606_57 (xs : List Entry) :
    review check_6b8312be9606_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b8312be9606_57 x :=
  witness _ _
example : tests check_6b8312be9606_57 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第五十八条（节选）　地方各级人民政府、有关部门应当促进数据在公共服务、社会治理、生活服务等领域的深度应用，挖掘公共卫生、医疗、教育、养老、就业、体育、文化旅游、公共法律服务等领域数据资源价值，推动公共服务数字化、普惠化。
各级职责
-/
def check_6b8312be9606_58 : Rule := ⟨.localLevels, "地方各级人民政府、有关部门", "促进数据在公共服务、社会治理、生活服务等领域的深度应用，挖掘公共卫生、医疗、教育、养老、就业、体育、文化旅游、公共法律服务等领域数据资源价值，推动公共服务数字化、普惠化", false⟩
theorem rule_6b8312be9606_58 (xs : List Entry) :
    review check_6b8312be9606_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b8312be9606_58 x :=
  witness _ _
example : tests check_6b8312be9606_58 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第六十条（节选）　地方各级人民政府应当提高数字化履职能力，发挥数据在政府履行经济调节、市场监管、社会管理、公共服务、生态环境保护等职能中的支撑作用。
各级职责
-/
def check_6b8312be9606_60 : Rule := ⟨.localLevels, "地方各级人民政府", "提高数字化履职能力，发挥数据在政府履行经济调节、市场监管、社会管理、公共服务、生态环境保护等职能中的支撑作用", false⟩
theorem rule_6b8312be9606_60 (xs : List Entry) :
    review check_6b8312be9606_60 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b8312be9606_60 x :=
  witness _ _
example : tests check_6b8312be9606_60 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第六十九条（节选）　县级以上地方人民政府、有关部门应当加强数据相关技术知识、法律知识的宣传、教育、培训，提高全社会数据认知和应用水平，提升全民数字素养和数字技能。
县级以上职责
-/
def check_6b8312be9606_69 : Rule := ⟨.countyUp, "县级以上地方人民政府、有关部门", "加强数据相关技术知识、法律知识的宣传、教育、培训，提高全社会数据认知和应用水平，提升全民数字素养和数字技能", false⟩
theorem rule_6b8312be9606_69 (xs : List Entry) :
    review check_6b8312be9606_69 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b8312be9606_69 x :=
  witness _ _
example : tests check_6b8312be9606_69 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第七十二条（节选）　县级以上地方人民政府、有关部门应当建立鼓励创新、包容创新的容错纠错机制，支持在制度机制、价格形成、收益分配等方面积极探索。
县级以上职责
-/
def check_6b8312be9606_72 : Rule := ⟨.countyUp, "县级以上地方人民政府、有关部门", "建立鼓励创新、包容创新的容错纠错机制，支持在制度机制、价格形成、收益分配等方面积极探索", false⟩
theorem rule_6b8312be9606_72 (xs : List Entry) :
    review check_6b8312be9606_72 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b8312be9606_72 x :=
  witness _ _
example : tests check_6b8312be9606_72 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第五条（节选）　县级以上地方人民政府有关部门应当按照各自职责，保障和促进旅游业发展。
县级以上职责
-/
def check_744ed1c0d3b9_5 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "按照各自职责，保障和促进旅游业发展", false⟩
theorem rule_744ed1c0d3b9_5 (xs : List Entry) :
    review check_744ed1c0d3b9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_744ed1c0d3b9_5 x :=
  witness _ _
example : tests check_744ed1c0d3b9_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5093105dd
原文节选
第六十四条（节选）　县级以上地方人民政府旅游主管部门应当会同有关部门建立旅游联合执法机制，加强对旅游市场和旅游服务质量的监督检查，依法查处旅游违法行为。
县级以上职责
-/
def check_744ed1c0d3b9_64 : Rule := ⟨.countyUp, "县级以上地方人民政府旅游主管部门", "会同有关部门建立旅游联合执法机制，加强对旅游市场和旅游服务质量的监督检查，依法查处旅游违法行为", false⟩
theorem rule_744ed1c0d3b9_64 (xs : List Entry) :
    review check_744ed1c0d3b9_64 xs = .conflict ↔ ∃ x ∈ xs, contrary check_744ed1c0d3b9_64 x :=
  witness _ _
example : tests check_744ed1c0d3b9_64 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee3570bd5a4c
原文节选
第十八条（节选）　任何单位和个人不得通过加装发射天线或者射频功率放大器等方式擅自改变无线传声器、模型无线电遥控设备等微功率短距离无线电发射设备技术指标。
普遍禁止
-/
def check_e2af60b177f9_18 : Rule := ⟨.publicActors, "任何单位和个人", "通过加装发射天线或者射频功率放大器等方式擅自改变无线传声器、模型无线电遥控设备等微功率短距离无线电发射设备技术指标", true⟩
theorem rule_e2af60b177f9_18 (xs : List Entry) :
    review check_e2af60b177f9_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2af60b177f9_18 x :=
  witness _ _
example : tests check_e2af60b177f9_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当有专（兼）职人员负责未成年人保护工作。
乡镇和街道职责
-/
def check_46d6ebc11c89_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "有专（兼）职人员负责未成年人保护工作", false⟩
theorem rule_46d6ebc11c89_5 (xs : List Entry) :
    review check_46d6ebc11c89_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_46d6ebc11c89_5 x :=
  witness _ _
example : tests check_46d6ebc11c89_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c69c04076a
原文节选
第二十七条（节选）　县级以上地方各级人民政府应当采取措施，保障适龄未成年人平等接受义务教育。
县级以上职责
-/
def check_46d6ebc11c89_27 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "采取措施，保障适龄未成年人平等接受义务教育", false⟩
theorem rule_46d6ebc11c89_27 (xs : List Entry) :
    review check_46d6ebc11c89_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_46d6ebc11c89_27 x :=
  witness _ _
example : tests check_46d6ebc11c89_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省机动车维修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb366aee5314
原文节选
第十二条（节选）　任何单位和个人不得强制或者变相强制为托修人指定机动车维修经营者进行维修或者装配机动车有关设备。
普遍禁止
-/
def check_dfc0bd9a91ff_12 : Rule := ⟨.publicActors, "任何单位和个人", "强制或者变相强制为托修人指定机动车维修经营者进行维修或者装配机动车有关设备", true⟩
theorem rule_dfc0bd9a91ff_12 (xs : List Entry) :
    review check_dfc0bd9a91ff_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dfc0bd9a91ff_12 x :=
  witness _ _
example : tests check_dfc0bd9a91ff_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee475d17029b
原文节选
第三条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_64d5cea611c1_3 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_64d5cea611c1_3 (xs : List Entry) :
    review check_64d5cea611c1_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_64d5cea611c1_3 x :=
  witness _ _
example : tests check_64d5cea611c1_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f2fcc90746
原文节选
第十条（节选）　任何单位和个人不得阻碍林业等有关部门依法开展林业有害生物防治工作。
普遍禁止
-/
def check_e69e766c658f_10 : Rule := ⟨.publicActors, "任何单位和个人", "阻碍林业等有关部门依法开展林业有害生物防治工作", true⟩
theorem rule_e69e766c658f_10 (xs : List Entry) :
    review check_e69e766c658f_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e69e766c658f_10 x :=
  witness _ _
example : tests check_e69e766c658f_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a51ed98ec0c08
原文节选
第四十三条（节选）　县级以上地方人民政府和市场监管等部门应当加强检验检测领域公平竞争审查和反不正当竞争等执法，营造公平竞争的市场环境。
县级以上职责
-/
def check_b8e7e3acf88d_43 : Rule := ⟨.countyUp, "县级以上地方人民政府和市场监管等部门", "加强检验检测领域公平竞争审查和反不正当竞争等执法，营造公平竞争的市场环境", false⟩
theorem rule_b8e7e3acf88d_43 (xs : List Entry) :
    review check_b8e7e3acf88d_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b8e7e3acf88d_43 x :=
  witness _ _
example : tests check_b8e7e3acf88d_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第四条（节选）　县级以上地方人民政府应当建立和完善残疾人社会保障和服务体系，建设信息共享平台。
县级以上职责
-/
def check_fa87354493a0_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立和完善残疾人社会保障和服务体系，建设信息共享平台", false⟩
theorem rule_fa87354493a0_4 (xs : List Entry) :
    review check_fa87354493a0_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa87354493a0_4 x :=
  witness _ _
example : tests check_fa87354493a0_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第五十二条（节选）　县级以上地方人民政府有关部门应当加强对残疾人托养服务机构的管理，建立残疾人托养服务机构人员管理和教育培训制度，并给予扶持。
县级以上职责
-/
def check_fa87354493a0_52 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "加强对残疾人托养服务机构的管理，建立残疾人托养服务机构人员管理和教育培训制度，并给予扶持", false⟩
theorem rule_fa87354493a0_52 (xs : List Entry) :
    review check_fa87354493a0_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa87354493a0_52 x :=
  witness _ _
example : tests check_fa87354493a0_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第十一条（节选）　任何单位和个人不得在运输机场地区擅自新建、改建、扩建建筑物、构筑物。
普遍禁止
-/
def check_7995fee0d640_11 : Rule := ⟨.publicActors, "任何单位和个人", "在运输机场地区擅自新建、改建、扩建建筑物、构筑物", true⟩
theorem rule_7995fee0d640_11 (xs : List Entry) :
    review check_7995fee0d640_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7995fee0d640_11 x :=
  witness _ _
example : tests check_7995fee0d640_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第五十四条（节选）　县级以上地方人民政府应当制定配套政策措施，吸引社会资本，发展与本地区经济联系紧密的航空产业，发挥航空产业对区域经济发展的带动作用。
县级以上职责
-/
def check_7995fee0d640_54 : Rule := ⟨.countyUp, "县级以上地方人民政府", "制定配套政策措施，吸引社会资本，发展与本地区经济联系紧密的航空产业，发挥航空产业对区域经济发展的带动作用", false⟩
theorem rule_7995fee0d640_54 (xs : List Entry) :
    review check_7995fee0d640_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7995fee0d640_54 x :=
  witness _ _
example : tests check_7995fee0d640_54 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第五十六条（节选）　县级以上地方人民政府及其人社、财政等部门应当根据民用航空发展规划和民用航空人才需求，支持民用航空发展急需的高层次专业技术技能人才的引进。
县级以上职责
-/
def check_7995fee0d640_56 : Rule := ⟨.countyUp, "县级以上地方人民政府及其人社、财政等部门", "根据民用航空发展规划和民用航空人才需求，支持民用航空发展急需的高层次专业技术技能人才的引进", false⟩
theorem rule_7995fee0d640_56 (xs : List Entry) :
    review check_7995fee0d640_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7995fee0d640_56 x :=
  witness _ _
example : tests check_7995fee0d640_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第八条（节选）　县级以上地方人民政府以及有关部门应当采取多种方式，总结推广促进民营经济发展工作先进经验和典型做法，加强对民营经济组织及其经营者创新创业典型、先进事迹的宣传报道，支持民营经济组织及其经营者按照规定参与评比表彰，营造尊重民营经济组织价值、鼓励民营经济组织创新、弘扬企业家精神的社会氛围。
县级以上职责
-/
def check_4db926376db4_8 : Rule := ⟨.countyUp, "县级以上地方人民政府以及有关部门", "采取多种方式，总结推广促进民营经济发展工作先进经验和典型做法，加强对民营经济组织及其经营者创新创业典型、先进事迹的宣传报道，支持民营经济组织及其经营者按照规定参与评比表彰，营造尊重民营经济组织价值、鼓励民营经济组织创新、弘扬企业家精神的社会氛围", false⟩
theorem rule_4db926376db4_8 (xs : List Entry) :
    review check_4db926376db4_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4db926376db4_8 x :=
  witness _ _
example : tests check_4db926376db4_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97c7c12638b6
原文节选
第六十七条（节选）　县级以上地方人民政府应当建立健全信息共享、提醒督办、监督问责机制，加大对拖欠民营经济组织账款的清理力度，并将国家机关、事业单位、国有企业拖欠账款清偿情况纳入审计、督查范围。
县级以上职责
-/
def check_4db926376db4_67 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立健全信息共享、提醒督办、监督问责机制，加大对拖欠民营经济组织账款的清理力度，并将国家机关、事业单位、国有企业拖欠账款清偿情况纳入审计、督查范围", false⟩
theorem rule_4db926376db4_67 (xs : List Entry) :
    review check_4db926376db4_67 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4db926376db4_67 x :=
  witness _ _
example : tests check_4db926376db4_67 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第四条（节选）　县级以上地方人民政府有关部门应当按照各自职责，共同做好气候资源保护和开发利用有关工作。
县级以上职责
-/
def check_e79c9ce463b2_4 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "按照各自职责，共同做好气候资源保护和开发利用有关工作", false⟩
theorem rule_e79c9ce463b2_4 (xs : List Entry) :
    review check_e79c9ce463b2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e79c9ce463b2_4 x :=
  witness _ _
example : tests check_e79c9ce463b2_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第二十四条（节选）　县级以上地方人民政府及其有关部门、气象主管机构应当加强气候资源保护的监督管理，查处破坏气候资源环境的违法行为。
县级以上职责
-/
def check_e79c9ce463b2_24 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门、气象主管机构", "加强气候资源保护的监督管理，查处破坏气候资源环境的违法行为", false⟩
theorem rule_e79c9ce463b2_24 (xs : List Entry) :
    review check_e79c9ce463b2_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e79c9ce463b2_24 x :=
  witness _ _
example : tests check_e79c9ce463b2_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第二十九条（节选）　县级以上地方人民政府及有关部门应当制定、落实相关优惠和扶持政策。
县级以上职责
-/
def check_e79c9ce463b2_29 : Rule := ⟨.countyUp, "县级以上地方人民政府及有关部门", "制定、落实相关优惠和扶持政策", false⟩
theorem rule_e79c9ce463b2_29 (xs : List Entry) :
    review check_e79c9ce463b2_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e79c9ce463b2_29 x :=
  witness _ _
example : tests check_e79c9ce463b2_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第二十一条（节选）　任何单位和个人不得谎报或者故意夸大水上险情。
普遍禁止
-/
def check_87c1b1e47fd8_21 : Rule := ⟨.publicActors, "任何单位和个人", "谎报或者故意夸大水上险情", true⟩
theorem rule_87c1b1e47fd8_21 (xs : List Entry) :
    review check_87c1b1e47fd8_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87c1b1e47fd8_21 x :=
  witness _ _
example : tests check_87c1b1e47fd8_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第二十八条（节选）　任何单位和个人不得妨碍现场指挥人员对水上搜寻救助行动的协调和指挥。
普遍禁止
-/
def check_87c1b1e47fd8_28 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍现场指挥人员对水上搜寻救助行动的协调和指挥", true⟩
theorem rule_87c1b1e47fd8_28 (xs : List Entry) :
    review check_87c1b1e47fd8_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87c1b1e47fd8_28 x :=
  witness _ _
example : tests check_87c1b1e47fd8_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第三十五条（节选）　任何单位和个人不得编造、传播有关水上突发事件事态发展或者水上搜寻救助工作的虚假信息。
普遍禁止
-/
def check_87c1b1e47fd8_35 : Rule := ⟨.publicActors, "任何单位和个人", "编造、传播有关水上突发事件事态发展或者水上搜寻救助工作的虚假信息", true⟩
theorem rule_87c1b1e47fd8_35 (xs : List Entry) :
    review check_87c1b1e47fd8_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87c1b1e47fd8_35 x :=
  witness _ _
example : tests check_87c1b1e47fd8_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当做好本行政区域的水土保持工作。
乡镇和街道职责
-/
def check_b711265250c9_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本行政区域的水土保持工作", false⟩
theorem rule_b711265250c9_5 (xs : List Entry) :
    review check_b711265250c9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b711265250c9_5 x :=
  witness _ _
example : tests check_b711265250c9_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccac97cda546a
原文节选
第三十二条（节选）　任何单位和个人不得拒报、瞒报和伪造水土保持监测数据。
普遍禁止
-/
def check_b711265250c9_32 : Rule := ⟨.publicActors, "任何单位和个人", "拒报、瞒报和伪造水土保持监测数据", true⟩
theorem rule_b711265250c9_32 (xs : List Entry) :
    review check_b711265250c9_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b711265250c9_32 x :=
  witness _ _
example : tests check_b711265250c9_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第三条（节选）　地方各级人民政府应当加强水库的管理与保护工作，加大财政投入，加强安全监督检查，落实安全责任，保障水库安全运行。
各级职责
-/
def check_d62f180aa3a4_3 : Rule := ⟨.localLevels, "地方各级人民政府", "加强水库的管理与保护工作，加大财政投入，加强安全监督检查，落实安全责任，保障水库安全运行", false⟩
theorem rule_d62f180aa3a4_3 (xs : List Entry) :
    review check_d62f180aa3a4_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d62f180aa3a4_3 x :=
  witness _ _
example : tests check_d62f180aa3a4_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第四条（节选）　县级以上地方人民政府其他有关部门应当按照各自职责，做好与水库有关的监督管理工作。
县级以上职责
-/
def check_d62f180aa3a4_4 : Rule := ⟨.countyUp, "县级以上地方人民政府其他有关部门", "按照各自职责，做好与水库有关的监督管理工作", false⟩
theorem rule_d62f180aa3a4_4 (xs : List Entry) :
    review check_d62f180aa3a4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d62f180aa3a4_4 x :=
  witness _ _
example : tests check_d62f180aa3a4_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第十九条（节选）　任何单位和个人不得挤占、干扰或者破坏水文机构使用的无线信道和有线通信线路。
普遍禁止
-/
def check_ea3356327426_19 : Rule := ⟨.publicActors, "任何单位和个人", "挤占、干扰或者破坏水文机构使用的无线信道和有线通信线路", true⟩
theorem rule_ea3356327426_19 (xs : List Entry) :
    review check_ea3356327426_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ea3356327426_19 x :=
  witness _ _
example : tests check_ea3356327426_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第十条（节选）　地方各级人民政府、有关部门应当加强水生态环境保护的宣传教育，倡导绿色低碳生产生活和消费方式，增强全社会水污染防治意识，引导和支持公众参与水生态环境保护工作。
各级职责
-/
def check_68c7c935e7ba_10 : Rule := ⟨.localLevels, "地方各级人民政府、有关部门", "加强水生态环境保护的宣传教育，倡导绿色低碳生产生活和消费方式，增强全社会水污染防治意识，引导和支持公众参与水生态环境保护工作", false⟩
theorem rule_68c7c935e7ba_10 (xs : List Entry) :
    review check_68c7c935e7ba_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_68c7c935e7ba_10 x :=
  witness _ _
example : tests check_68c7c935e7ba_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第十条（节选）　县级以上地方人民政府应当根据经济社会发展水平，以及航道和港口公用基础设施建设、养护的需要，在财政预算中合理安排航道和港口公用基础设施建设、养护资金。
县级以上职责
-/
def check_cea0c0e1bcaa_10 : Rule := ⟨.countyUp, "县级以上地方人民政府", "根据经济社会发展水平，以及航道和港口公用基础设施建设、养护的需要，在财政预算中合理安排航道和港口公用基础设施建设、养护资金", false⟩
theorem rule_cea0c0e1bcaa_10 (xs : List Entry) :
    review check_cea0c0e1bcaa_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cea0c0e1bcaa_10 x :=
  witness _ _
example : tests check_cea0c0e1bcaa_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照规定的职责，加强日常巡查，制止违法行为，做好河道的维修养护和清淤疏浚、保洁等工作。
乡镇和街道职责
-/
def check_8acff79b0580_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定的职责，加强日常巡查，制止违法行为，做好河道的维修养护和清淤疏浚、保洁等工作", false⟩
theorem rule_8acff79b0580_6 (xs : List Entry) :
    review check_8acff79b0580_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8acff79b0580_6 x :=
  witness _ _
example : tests check_8acff79b0580_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第七条（节选）　县级以上地方人民政府应当将海洋经济发展纳入国民经济和社会发展规划。
县级以上职责
-/
def check_0a7fe08d0cdf_7 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将海洋经济发展纳入国民经济和社会发展规划", false⟩
theorem rule_0a7fe08d0cdf_7 (xs : List Entry) :
    review check_0a7fe08d0cdf_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a7fe08d0cdf_7 x :=
  witness _ _
example : tests check_0a7fe08d0cdf_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第六条（节选）　任何单位和个人都应当学习消防知识，预防火灾，保护消防设施，及时报告火警，提高自救互救能力。
普遍义务
-/
def check_01a9c73ee46d_6 : Rule := ⟨.publicActors, "任何单位和个人都", "学习消防知识，预防火灾，保护消防设施，及时报告火警，提高自救互救能力", false⟩
theorem rule_01a9c73ee46d_6 (xs : List Entry) :
    review check_01a9c73ee46d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01a9c73ee46d_6 x :=
  witness _ _
example : tests check_01a9c73ee46d_6 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第十六条（节选）　地方各级人民政府应当制定主要负责人、分管消防工作的负责人和其他负责人消防安全重点工作任务清单。
各级职责
-/
def check_01a9c73ee46d_16 : Rule := ⟨.localLevels, "地方各级人民政府", "制定主要负责人、分管消防工作的负责人和其他负责人消防安全重点工作任务清单", false⟩
theorem rule_01a9c73ee46d_16 (xs : List Entry) :
    review check_01a9c73ee46d_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01a9c73ee46d_16 x :=
  witness _ _
example : tests check_01a9c73ee46d_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处应当根据农村地区灭火救援需要，利用河流、池塘等天然水源设置消防水源，并建设必要的取水设施。
乡镇和街道职责
-/
def check_01a9c73ee46d_32 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据农村地区灭火救援需要，利用河流、池塘等天然水源设置消防水源，并建设必要的取水设施", false⟩
theorem rule_01a9c73ee46d_32 (xs : List Entry) :
    review check_01a9c73ee46d_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01a9c73ee46d_32 x :=
  witness _ _
example : tests check_01a9c73ee46d_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第三十八条（节选）　县级以上地方人民政府应当建立适用于城市更新中既有建筑改造利用规划、建设和消防的审批管理规则，推动自然资源、住房和城乡建设、消防救援等部门和机构实现相关审批受理要件、办理流程、适用标准的衔接和统一。
县级以上职责
-/
def check_01a9c73ee46d_38 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立适用于城市更新中既有建筑改造利用规划、建设和消防的审批管理规则，推动自然资源、住房和城乡建设、消防救援等部门和机构实现相关审批受理要件、办理流程、适用标准的衔接和统一", false⟩
theorem rule_01a9c73ee46d_38 (xs : List Entry) :
    review check_01a9c73ee46d_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01a9c73ee46d_38 x :=
  witness _ _
example : tests check_01a9c73ee46d_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第三条（节选）　县级以上地方人民政府有关部门应当按照各自职责，做好渔业港口和渔业船舶相关管理工作。
县级以上职责
-/
def check_8b440ac3f355_3 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "按照各自职责，做好渔业港口和渔业船舶相关管理工作", false⟩
theorem rule_8b440ac3f355_3 (xs : List Entry) :
    review check_8b440ac3f355_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b440ac3f355_3 x :=
  witness _ _
example : tests check_8b440ac3f355_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee3fa133023a
原文节选
第三十一条（节选）　县级以上地方人民政府市场监管、生态环境、卫生健康、渔业渔政主管部门应当按照各自职责加强对水产品质量安全的监督管理。
县级以上职责
-/
def check_9467bd115ba2_31 : Rule := ⟨.countyUp, "县级以上地方人民政府市场监管、生态环境、卫生健康、渔业渔政主管部门", "按照各自职责加强对水产品质量安全的监督管理", false⟩
theorem rule_9467bd115ba2_31 (xs : List Entry) :
    review check_9467bd115ba2_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9467bd115ba2_31 x :=
  witness _ _
example : tests check_9467bd115ba2_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bba3b1a1606
原文节选
第五条（节选）　县级以上地方人民政府有关部门应当按照职责分工，做好湖泊的有关管理和保护工作。
县级以上职责
-/
def check_d6e230d5e98c_5 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "按照职责分工，做好湖泊的有关管理和保护工作", false⟩
theorem rule_d6e230d5e98c_5 (xs : List Entry) :
    review check_d6e230d5e98c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d6e230d5e98c_5 x :=
  witness _ _
example : tests check_d6e230d5e98c_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第十条（节选）　地方各级人民政府、有关部门应当公开受理举报的电话、电子邮箱或者网络平台等，为举报人提供便利。
各级职责
-/
def check_76bd6ac33b75_10 : Rule := ⟨.localLevels, "地方各级人民政府、有关部门", "公开受理举报的电话、电子邮箱或者网络平台等，为举报人提供便利", false⟩
theorem rule_76bd6ac33b75_10 (xs : List Entry) :
    review check_76bd6ac33b75_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76bd6ac33b75_10 x :=
  witness _ _
example : tests check_76bd6ac33b75_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第二十三条（节选）　县级以上地方人民政府应当完善湿地生态系统保护制度，加强湿地保护政策支持和科技支撑，保障本行政区域湿地生态功能和永续利用，实现生态效益、社会效益、经济效益相统一。
县级以上职责
-/
def check_76bd6ac33b75_23 : Rule := ⟨.countyUp, "县级以上地方人民政府", "完善湿地生态系统保护制度，加强湿地保护政策支持和科技支撑，保障本行政区域湿地生态功能和永续利用，实现生态效益、社会效益、经济效益相统一", false⟩
theorem rule_76bd6ac33b75_23 (xs : List Entry) :
    review check_76bd6ac33b75_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76bd6ac33b75_23 x :=
  witness _ _
example : tests check_76bd6ac33b75_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第三十条（节选）　地方各级人民政府、住房城乡建设等主管部门应当加强对本行政区域内城市湿地的管理和保护，采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能。
各级职责
-/
def check_76bd6ac33b75_30 : Rule := ⟨.localLevels, "地方各级人民政府、住房城乡建设等主管部门", "加强对本行政区域内城市湿地的管理和保护，采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能", false⟩
theorem rule_76bd6ac33b75_30 (xs : List Entry) :
    review check_76bd6ac33b75_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76bd6ac33b75_30 x :=
  witness _ _
example : tests check_76bd6ac33b75_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第二十五条（节选）　县级以上地方人民政府应当组织燃气主管部门、交通运输部门、公安部门等共同制定瓶装燃气配送服务管理办法，逐步实现燃气经营者对瓶装燃气的统一配送。
县级以上职责
-/
def check_bd58f25bb91e_25 : Rule := ⟨.countyUp, "县级以上地方人民政府", "组织燃气主管部门、交通运输部门、公安部门等共同制定瓶装燃气配送服务管理办法，逐步实现燃气经营者对瓶装燃气的统一配送", false⟩
theorem rule_bd58f25bb91e_25 (xs : List Entry) :
    review check_bd58f25bb91e_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd58f25bb91e_25 x :=
  witness _ _
example : tests check_bd58f25bb91e_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当确定组织或者人员承担爱国卫生的具体工作。
乡镇和街道职责
-/
def check_2229c3ad0e74_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "确定组织或者人员承担爱国卫生的具体工作", false⟩
theorem rule_2229c3ad0e74_7 (xs : List Entry) :
    review check_2229c3ad0e74_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2229c3ad0e74_7 x :=
  witness _ _
example : tests check_2229c3ad0e74_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第四十条（节选）　村民委员会、居民委员会应当按照当地爱卫会的部署，协助乡镇人民政府、街道办事处开展病媒生物预防控制活动，将本区域内的病媒生物密度控制在国家规定的标准范围内。
村居委员会职责
-/
def check_2229c3ad0e74_40 : Rule := ⟨.committees, "村民委员会、居民委员会", "按照当地爱卫会的部署，协助乡镇人民政府、街道办事处开展病媒生物预防控制活动，将本区域内的病媒生物密度控制在国家规定的标准范围内", false⟩
theorem rule_2229c3ad0e74_40 (xs : List Entry) :
    review check_2229c3ad0e74_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2229c3ad0e74_40 x :=
  witness _ _
example : tests check_2229c3ad0e74_40 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36aa622b02b9
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当动员和组织本地区内无工作单位的适龄公民参加献血，保证本地区年度献血计划的完成。
乡镇和街道职责
-/
def check_1d40a7474914_8 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "动员和组织本地区内无工作单位的适龄公民参加献血，保证本地区年度献血计划的完成", false⟩
theorem rule_1d40a7474914_8 (xs : List Entry) :
    review check_1d40a7474914_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d40a7474914_8 x :=
  witness _ _
example : tests check_1d40a7474914_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第四条（节选）　地方各级人民政府应当对本行政区域及其管理的海域的生态环境保护工作和生态环境质量负责。
各级职责
-/
def check_494db03361b4_4 : Rule := ⟨.localLevels, "地方各级人民政府", "对本行政区域及其管理的海域的生态环境保护工作和生态环境质量负责", false⟩
theorem rule_494db03361b4_4 (xs : List Entry) :
    review check_494db03361b4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_494db03361b4_4 x :=
  witness _ _
example : tests check_494db03361b4_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第十五条（节选）　县级以上地方人民政府及其有关部门应当将生态环境分区管控方案作为区域开发建设、生态环境影响评价和监督管理的重要依据。
县级以上职责
-/
def check_494db03361b4_15 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "将生态环境分区管控方案作为区域开发建设、生态环境影响评价和监督管理的重要依据", false⟩
theorem rule_494db03361b4_15 (xs : List Entry) :
    review check_494db03361b4_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_494db03361b4_15 x :=
  witness _ _
example : tests check_494db03361b4_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第四十三条（节选）　县级以上地方人民政府应当组织有关部门，按照国家和省有关规定有效拓展政府主导、社会参与、市场化运作、可持续的生态产品价值实现路径，推动形成具有本省特色的生态文明建设新模式。
县级以上职责
-/
def check_494db03361b4_43 : Rule := ⟨.countyUp, "县级以上地方人民政府", "组织有关部门，按照国家和省有关规定有效拓展政府主导、社会参与、市场化运作、可持续的生态产品价值实现路径，推动形成具有本省特色的生态文明建设新模式", false⟩
theorem rule_494db03361b4_43 (xs : List Entry) :
    review check_494db03361b4_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_494db03361b4_43 x :=
  witness _ _
example : tests check_494db03361b4_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第五十五条（节选）　县级以上地方人民政府及其有关部门应当合理布局饮用水水源取水口，加强饮用水水源保护，保障饮用水安全。
县级以上职责
-/
def check_494db03361b4_55 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "合理布局饮用水水源取水口，加强饮用水水源保护，保障饮用水安全", false⟩
theorem rule_494db03361b4_55 (xs : List Entry) :
    review check_494db03361b4_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_494db03361b4_55 x :=
  witness _ _
example : tests check_494db03361b4_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第二十五条（节选）　县级以上地方人民政府以及有关部门应当按照国家、省有关规定，加强生物遗传资源获取、开发利用、进出境、知识产权保护、惠益分享等活动的监督管理。
县级以上职责
-/
def check_022ee3b00685_25 : Rule := ⟨.countyUp, "县级以上地方人民政府以及有关部门", "按照国家、省有关规定，加强生物遗传资源获取、开发利用、进出境、知识产权保护、惠益分享等活动的监督管理", false⟩
theorem rule_022ee3b00685_25 (xs : List Entry) :
    review check_022ee3b00685_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_022ee3b00685_25 x :=
  witness _ _
example : tests check_022ee3b00685_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第四十条（节选）　县级以上地方人民政府应当建立破坏生物多样性行为投诉、举报制度。
县级以上职责
-/
def check_022ee3b00685_40 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立破坏生物多样性行为投诉、举报制度", false⟩
theorem rule_022ee3b00685_40 (xs : List Entry) :
    review check_022ee3b00685_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_022ee3b00685_40 x :=
  witness _ _
example : tests check_022ee3b00685_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第四十三条（节选）　县级以上地方人民政府应当根据全省生物多样性观测网络建设方案和本区域保护需求，整合观测资源，建设、运行观测站点，提升观测能力，强化成果应用。
县级以上职责
-/
def check_022ee3b00685_43 : Rule := ⟨.countyUp, "县级以上地方人民政府", "根据全省生物多样性观测网络建设方案和本区域保护需求，整合观测资源，建设、运行观测站点，提升观测能力，强化成果应用", false⟩
theorem rule_022ee3b00685_43 (xs : List Entry) :
    review check_022ee3b00685_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_022ee3b00685_43 x :=
  witness _ _
example : tests check_022ee3b00685_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06baf2d1815a3
原文节选
第五十条（节选）　县级以上地方人民政府应当建立生物多样性保护执法协作机制，根据生物多样性保护工作需要组织相关部门开展联合执法，依法实施综合执法。
县级以上职责
-/
def check_022ee3b00685_50 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立生物多样性保护执法协作机制，根据生物多样性保护工作需要组织相关部门开展联合执法，依法实施综合执法", false⟩
theorem rule_022ee3b00685_50 (xs : List Entry) :
    review check_022ee3b00685_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_022ee3b00685_50 x :=
  witness _ _
example : tests check_022ee3b00685_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第三条（节选）　任何组织和个人不得滥用知识产权侵害国家利益、社会公共利益或者他人合法权益。
普遍禁止
-/
def check_62f02681b3e1_3 : Rule := ⟨.publicActors, "任何组织和个人", "滥用知识产权侵害国家利益、社会公共利益或者他人合法权益", true⟩
theorem rule_62f02681b3e1_3 (xs : List Entry) :
    review check_62f02681b3e1_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62f02681b3e1_3 x :=
  witness _ _
example : tests check_62f02681b3e1_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb5e763668f8
原文节选
第四条（节选）　县级以上地方人民政府应当建立稳定长效的知识产权发展投入保障机制，将知识产权促进和保护工作经费纳入本级财政预算。
县级以上职责
-/
def check_62f02681b3e1_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立稳定长效的知识产权发展投入保障机制，将知识产权促进和保护工作经费纳入本级财政预算", false⟩
theorem rule_62f02681b3e1_4 (xs : List Entry) :
    review check_62f02681b3e1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62f02681b3e1_4 x :=
  witness _ _
example : tests check_62f02681b3e1_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf48e3b51160
原文节选
第二十七条（节选）　县级以上地方人民政府及其财政、社会保险行政部门应当加强社会保险基金的监督管理，保证社会保险金按照国家和省人民政府规定按时足额支付给参保个人。
县级以上职责
-/
def check_5503d16dbad6_27 : Rule := ⟨.countyUp, "县级以上地方人民政府及其财政、社会保险行政部门", "加强社会保险基金的监督管理，保证社会保险金按照国家和省人民政府规定按时足额支付给参保个人", false⟩
theorem rule_5503d16dbad6_27 (xs : List Entry) :
    review check_5503d16dbad6_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5503d16dbad6_27 x :=
  witness _ _
example : tests check_5503d16dbad6_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第十一条（节选）　县级以上地方人民政府及其有关部门应当建立健全市场主体全生命周期信用管理制度，加强安全生产、产品质量、商贸流通、金融、税务、工程建设、交通运输、电子商务、中介服务、校外培训等领域的信用管理和服务。
县级以上职责
-/
def check_1e7b9c7ee0a1_11 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "建立健全市场主体全生命周期信用管理制度，加强安全生产、产品质量、商贸流通、金融、税务、工程建设、交通运输、电子商务、中介服务、校外培训等领域的信用管理和服务", false⟩
theorem rule_1e7b9c7ee0a1_11 (xs : List Entry) :
    review check_1e7b9c7ee0a1_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e7b9c7ee0a1_11 x :=
  witness _ _
example : tests check_1e7b9c7ee0a1_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c237e762036
原文节选
第三十八条（节选）　县级以上地方人民政府应当推动公共信用信息系统通过政务数据共享交换平台与企业信用信息公示系统、一体化政务服务平台、一体化监管平台等系统和平台的信息共享和交换，避免信用信息重复归集。
县级以上职责
-/
def check_1e7b9c7ee0a1_38 : Rule := ⟨.countyUp, "县级以上地方人民政府", "推动公共信用信息系统通过政务数据共享交换平台与企业信用信息公示系统、一体化政务服务平台、一体化监管平台等系统和平台的信息共享和交换，避免信用信息重复归集", false⟩
theorem rule_1e7b9c7ee0a1_38 (xs : List Entry) :
    review check_1e7b9c7ee0a1_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e7b9c7ee0a1_38 x :=
  witness _ _
example : tests check_1e7b9c7ee0a1_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第二十三条（节选）　居民委员会、村民委员会应当对居民、村民加强法制教育和治安安全教育，制订居民公约和村规民约并监督执行，建立健全人民调解和治安保卫组织，协助维护社会治安。
村居委员会职责
-/
def check_04dab6aed38c_23 : Rule := ⟨.committees, "居民委员会、村民委员会", "对居民、村民加强法制教育和治安安全教育，制订居民公约和村规民约并监督执行，建立健全人民调解和治安保卫组织，协助维护社会治安", false⟩
theorem rule_04dab6aed38c_23 (xs : List Entry) :
    review check_04dab6aed38c_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_04dab6aed38c_23 x :=
  witness _ _
example : tests check_04dab6aed38c_23 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第五条（节选）　任何组织和个人不得以社会科学普及的名义从事危害国家安全、破坏民族团结、损害社会公共利益或者他人合法权益的活动。
普遍禁止
-/
def check_7c737ddaa256_5 : Rule := ⟨.publicActors, "任何组织和个人", "以社会科学普及的名义从事危害国家安全、破坏民族团结、损害社会公共利益或者他人合法权益的活动", true⟩
theorem rule_7c737ddaa256_5 (xs : List Entry) :
    review check_7c737ddaa256_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c737ddaa256_5 x :=
  witness _ _
example : tests check_7c737ddaa256_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第二十二条（节选）　县级以上地方人民政府应当根据实际需要推动社会科学普及场馆和设施建设，将其纳入城乡建设规划。
县级以上职责
-/
def check_7c737ddaa256_22 : Rule := ⟨.countyUp, "县级以上地方人民政府", "根据实际需要推动社会科学普及场馆和设施建设，将其纳入城乡建设规划", false⟩
theorem rule_7c737ddaa256_22 (xs : List Entry) :
    review check_7c737ddaa256_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7c737ddaa256_22 x :=
  witness _ _
example : tests check_7c737ddaa256_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第三十七条（节选）　地方各级人民政府、有关部门应当将社区矫正工作纳入社区治理，将社区矫正专职社会工作者纳入当地社会工作者人才队伍建设体系并推动落实相关政策。
各级职责
-/
def check_a6691669b07e_37 : Rule := ⟨.localLevels, "地方各级人民政府、有关部门", "将社区矫正工作纳入社区治理，将社区矫正专职社会工作者纳入当地社会工作者人才队伍建设体系并推动落实相关政策", false⟩
theorem rule_a6691669b07e_37 (xs : List Entry) :
    review check_a6691669b07e_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6691669b07e_37 x :=
  witness _ _
example : tests check_a6691669b07e_37 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6e9b0880069d
原文节选
第四十五条（节选）　地方各级人民政府应当将社区矫正社会工作服务纳入政府购买服务指导性目录。
各级职责
-/
def check_a6691669b07e_45 : Rule := ⟨.localLevels, "地方各级人民政府", "将社区矫正社会工作服务纳入政府购买服务指导性目录", false⟩
theorem rule_a6691669b07e_45 (xs : List Entry) :
    review check_a6691669b07e_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6691669b07e_45 x :=
  witness _ _
example : tests check_a6691669b07e_45 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第十五条（节选）　县级以上地方人民政府农业主管部门应当加强品种试验单位能力建设。
县级以上职责
-/
def check_29db3561825c_15 : Rule := ⟨.countyUp, "县级以上地方人民政府农业主管部门", "加强品种试验单位能力建设", false⟩
theorem rule_29db3561825c_15 (xs : List Entry) :
    review check_29db3561825c_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29db3561825c_15 x :=
  witness _ _
example : tests check_29db3561825c_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第二十二条（节选）　县级以上地方人民政府农业、林业主管部门应当制定良种推广计划，鼓励农民和经营主体选用优良品种。
县级以上职责
-/
def check_29db3561825c_22 : Rule := ⟨.countyUp, "县级以上地方人民政府农业、林业主管部门", "制定良种推广计划，鼓励农民和经营主体选用优良品种", false⟩
theorem rule_29db3561825c_22 (xs : List Entry) :
    review check_29db3561825c_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29db3561825c_22 x :=
  witness _ _
example : tests check_29db3561825c_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第三十三条（节选）　县级以上地方人民政府农业、林业主管部门应当制定年度种子质量抽检计划并组织实施。
县级以上职责
-/
def check_29db3561825c_33 : Rule := ⟨.countyUp, "县级以上地方人民政府农业、林业主管部门", "制定年度种子质量抽检计划并组织实施", false⟩
theorem rule_29db3561825c_33 (xs : List Entry) :
    review check_29db3561825c_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29db3561825c_33 x :=
  witness _ _
example : tests check_29db3561825c_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省种子条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705afe58826701
原文节选
第四十四条（节选）　县级以上地方人民政府应当鼓励和引导金融机构为种子生产经营和收储提供金融支持。
县级以上职责
-/
def check_29db3561825c_44 : Rule := ⟨.countyUp, "县级以上地方人民政府", "鼓励和引导金融机构为种子生产经营和收储提供金融支持", false⟩
theorem rule_29db3561825c_44 (xs : List Entry) :
    review check_29db3561825c_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29db3561825c_44 x :=
  witness _ _
example : tests check_29db3561825c_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第三十条（节选）　县级以上地方各级人民政府应当将科普经费列入同级财政预算，实行专款专用。
县级以上职责
-/
def check_612dcd9a0340_30 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "将科普经费列入同级财政预算，实行专款专用", false⟩
theorem rule_612dcd9a0340_30 (xs : List Entry) :
    review check_612dcd9a0340_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_612dcd9a0340_30 x :=
  witness _ _
example : tests check_612dcd9a0340_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第三十九条（节选）　县级以上地方人民政府应当制定并实施科学技术人才发展规划，建立和完善人才培养、引进、使用、激励、保障制度。
县级以上职责
-/
def check_1ee820d50066_39 : Rule := ⟨.countyUp, "县级以上地方人民政府", "制定并实施科学技术人才发展规划，建立和完善人才培养、引进、使用、激励、保障制度", false⟩
theorem rule_1ee820d50066_39 (xs : List Entry) :
    review check_1ee820d50066_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1ee820d50066_39 x :=
  witness _ _
example : tests check_1ee820d50066_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653febf5f4fd2
原文节选
第七十五条（节选）　任何单位和个人不得以任何形式虚报、冒领、贪污、挪用、截留财政性科学技术资金。
普遍禁止
-/
def check_1ee820d50066_75 : Rule := ⟨.publicActors, "任何单位和个人", "以任何形式虚报、冒领、贪污、挪用、截留财政性科学技术资金", true⟩
theorem rule_1ee820d50066_75 (xs : List Entry) :
    review check_1ee820d50066_75 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1ee820d50066_75 x :=
  witness _ _
example : tests check_1ee820d50066_75 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第八条（节选）　县级以上地方人民政府及其有关部门应当加强爱粮节粮宣传教育，支持爱粮节粮宣传教育基地建设。
县级以上职责
-/
def check_41ab8e815aa6_8 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "加强爱粮节粮宣传教育，支持爱粮节粮宣传教育基地建设", false⟩
theorem rule_41ab8e815aa6_8 (xs : List Entry) :
    review check_41ab8e815aa6_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41ab8e815aa6_8 x :=
  witness _ _
example : tests check_41ab8e815aa6_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第四条（节选）　任何组织和个人不得侵害其隐私权和个人信息权益。
普遍禁止
-/
def check_ac36e71ba5c1_4 : Rule := ⟨.publicActors, "任何组织和个人", "侵害其隐私权和个人信息权益", true⟩
theorem rule_ac36e71ba5c1_4 (xs : List Entry) :
    review check_ac36e71ba5c1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac36e71ba5c1_4 x :=
  witness _ _
example : tests check_ac36e71ba5c1_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第十八条（节选）　地方各级人民政府和有关部门、人民团体、村民委员会、居民委员会应当鼓励支持专业性社会组织和社会工作者为有需要的人员提供多层次心理健康服务。
各级职责
-/
def check_ac36e71ba5c1_18 : Rule := ⟨.localLevels, "地方各级人民政府和有关部门、人民团体、村民委员会、居民委员会", "鼓励支持专业性社会组织和社会工作者为有需要的人员提供多层次心理健康服务", false⟩
theorem rule_ac36e71ba5c1_18 (xs : List Entry) :
    review check_ac36e71ba5c1_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac36e71ba5c1_18 x :=
  witness _ _
example : tests check_ac36e71ba5c1_18 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第五十三条（节选）　县级以上地方人民政府及其有关部门应当加强对精神卫生工作人员的职业保护，提高精神卫生工作人员的待遇水平。
县级以上职责
-/
def check_ac36e71ba5c1_53 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "加强对精神卫生工作人员的职业保护，提高精神卫生工作人员的待遇水平", false⟩
theorem rule_ac36e71ba5c1_53 (xs : List Entry) :
    review check_ac36e71ba5c1_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac36e71ba5c1_53 x :=
  witness _ _
example : tests check_ac36e71ba5c1_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第五十五条（节选）　县级以上地方人民政府医疗保障部门应当会同卫生健康、民政、财政、残疾人联合会等部门和单位，建立健全精神障碍患者基本医疗保险、大病保险、医疗救助等相衔接的医疗费用一单制直接结算机制，完善异地就医直接结算制度。
县级以上职责
-/
def check_ac36e71ba5c1_55 : Rule := ⟨.countyUp, "县级以上地方人民政府医疗保障部门", "会同卫生健康、民政、财政、残疾人联合会等部门和单位，建立健全精神障碍患者基本医疗保险、大病保险、医疗救助等相衔接的医疗费用一单制直接结算机制，完善异地就医直接结算制度", false⟩
theorem rule_ac36e71ba5c1_55 (xs : List Entry) :
    review check_ac36e71ba5c1_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ac36e71ba5c1_55 x :=
  witness _ _
example : tests check_ac36e71ba5c1_55 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第三十六条（节选）　县级以上地方人民政府及其有关部门应当支持红十字会参与和推动无偿献血、遗体和人体器官（组织）捐献以及参与开展造血干细胞捐献的相关工作，提供捐献转运快捷通道，建立遗体和人体器官（组织）捐献者纪念园等纪念场所，制定并落实无偿献血者、造血干细胞捐献者、遗体和人体器官（组织）捐献者及其相关人员的奖励、优待政策。
县级以上职责
-/
def check_b65dfe32da79_36 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "支持红十字会参与和推动无偿献血、遗体和人体器官（组织）捐献以及参与开展造血干细胞捐献的相关工作，提供捐献转运快捷通道，建立遗体和人体器官（组织）捐献者纪念园等纪念场所，制定并落实无偿献血者、造血干细胞捐献者、遗体和人体器官（组织）捐献者及其相关人员的奖励、优待政策", false⟩
theorem rule_b65dfe32da79_36 (xs : List Entry) :
    review check_b65dfe32da79_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b65dfe32da79_36 x :=
  witness _ _
example : tests check_b65dfe32da79_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc4165a521a35
原文节选
第二十三条（节选）　县级以上地方人民政府应当对红色非物质资源依法加强知识产权保护。
县级以上职责
-/
def check_0b778cd6cc46_23 : Rule := ⟨.countyUp, "县级以上地方人民政府", "对红色非物质资源依法加强知识产权保护", false⟩
theorem rule_0b778cd6cc46_23 (xs : List Entry) :
    review check_0b778cd6cc46_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b778cd6cc46_23 x :=
  witness _ _
example : tests check_0b778cd6cc46_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第四条（节选）　任何单位和个人不得利用虚假统计资料骗取荣誉称号、物质利益或者职务职级等晋升。
普遍禁止
-/
def check_b2af5621c42d_4 : Rule := ⟨.publicActors, "任何单位和个人", "利用虚假统计资料骗取荣誉称号、物质利益或者职务职级等晋升", true⟩
theorem rule_b2af5621c42d_4 (xs : List Entry) :
    review check_b2af5621c42d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b2af5621c42d_4 x :=
  witness _ _
example : tests check_b2af5621c42d_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文节选
第九条（节选）　县级以上地方人民政府、政府统计机构及有关部门应当根据经济社会发展的新情况，将新产业、新业态、新商业模式等新经济新领域纳入统计调查范围。
县级以上职责
-/
def check_b2af5621c42d_9 : Rule := ⟨.countyUp, "县级以上地方人民政府、政府统计机构及有关部门", "根据经济社会发展的新情况，将新产业、新业态、新商业模式等新经济新领域纳入统计调查范围", false⟩
theorem rule_b2af5621c42d_9 (xs : List Entry) :
    review check_b2af5621c42d_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b2af5621c42d_9 x :=
  witness _ _
example : tests check_b2af5621c42d_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第十条（节选）　县级以上地方人民政府有关部门应当组织编制本行政区域绿色建筑、能源综合利用、水资源综合利用、固体废弃物综合利用、绿色交通等专项规划，按照规定报批后实施。
县级以上职责
-/
def check_8714c60de370_10 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "组织编制本行政区域绿色建筑、能源综合利用、水资源综合利用、固体废弃物综合利用、绿色交通等专项规划，按照规定报批后实施", false⟩
theorem rule_8714c60de370_10 (xs : List Entry) :
    review check_8714c60de370_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8714c60de370_10 x :=
  witness _ _
example : tests check_8714c60de370_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文节选
第三十三条（节选）　县级以上地方人民政府应当推进既有建筑节能改造，制定既有建筑节能改造计划，分步骤实施。
县级以上职责
-/
def check_8714c60de370_33 : Rule := ⟨.countyUp, "县级以上地方人民政府", "推进既有建筑节能改造，制定既有建筑节能改造计划，分步骤实施", false⟩
theorem rule_8714c60de370_33 (xs : List Entry) :
    review check_8714c60de370_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8714c60de370_33 x :=
  witness _ _
example : tests check_8714c60de370_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第五条（节选）　县级以上地方人民政府卫生健康、住房和城乡建设、人力资源社会保障等有关部门应当按照各自职责，做好老年人权益保障工作。
县级以上职责
-/
def check_a0eebf2a4b94_5 : Rule := ⟨.countyUp, "县级以上地方人民政府卫生健康、住房和城乡建设、人力资源社会保障等有关部门", "按照各自职责，做好老年人权益保障工作", false⟩
theorem rule_a0eebf2a4b94_5 (xs : List Entry) :
    review check_a0eebf2a4b94_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0eebf2a4b94_5 x :=
  witness _ _
example : tests check_a0eebf2a4b94_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第六条（节选）　村民委员会、居民委员会应当反映老年人的要求，维护老年人的合法权益，做好老年人服务工作。
村居委员会职责
-/
def check_a0eebf2a4b94_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "反映老年人的要求，维护老年人的合法权益，做好老年人服务工作", false⟩
theorem rule_a0eebf2a4b94_6 (xs : List Entry) :
    review check_a0eebf2a4b94_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0eebf2a4b94_6 x :=
  witness _ _
example : tests check_a0eebf2a4b94_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第二十三条（节选）　县级以上地方人民政府应当建立供养标准增长机制，将供养经费纳入财政预算，保障供养标准不低于当地居民平均生活水平。
县级以上职责
-/
def check_a0eebf2a4b94_23 : Rule := ⟨.countyUp, "县级以上地方人民政府", "建立供养标准增长机制，将供养经费纳入财政预算，保障供养标准不低于当地居民平均生活水平", false⟩
theorem rule_a0eebf2a4b94_23 (xs : List Entry) :
    review check_a0eebf2a4b94_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0eebf2a4b94_23 x :=
  witness _ _
example : tests check_a0eebf2a4b94_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
原文节选
第四十一条（节选）　县级以上地方人民政府应当加快推进坡道、电梯、公厕等与老年人日常生活密切相关设施的无障碍改造，推进符合电梯增设条件的公共场所和已建成多层住宅加装电梯。
县级以上职责
-/
def check_a0eebf2a4b94_41 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加快推进坡道、电梯、公厕等与老年人日常生活密切相关设施的无障碍改造，推进符合电梯增设条件的公共场所和已建成多层住宅加装电梯", false⟩
theorem rule_a0eebf2a4b94_41 (xs : List Entry) :
    review check_a0eebf2a4b94_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0eebf2a4b94_41 x :=
  witness _ _
example : tests check_a0eebf2a4b94_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第五条（节选）　县级以上地方人民政府发展改革、财政、国土资源、环境保护、水利等部门应当按照各自职责，做好耕地质量建设与保护的相关工作。
县级以上职责
-/
def check_997d26a5c758_5 : Rule := ⟨.countyUp, "县级以上地方人民政府发展改革、财政、国土资源、环境保护、水利等部门", "按照各自职责，做好耕地质量建设与保护的相关工作", false⟩
theorem rule_997d26a5c758_5 (xs : List Entry) :
    review check_997d26a5c758_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_997d26a5c758_5 x :=
  witness _ _
example : tests check_997d26a5c758_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第十三条（节选）　县级以上地方人民政府农业行政主管部门应当做好新开发、复垦和整理耕地的地力建设的指导工作。
县级以上职责
-/
def check_997d26a5c758_13 : Rule := ⟨.countyUp, "县级以上地方人民政府农业行政主管部门", "做好新开发、复垦和整理耕地的地力建设的指导工作", false⟩
theorem rule_997d26a5c758_13 (xs : List Entry) :
    review check_997d26a5c758_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_997d26a5c758_13 x :=
  witness _ _
example : tests check_997d26a5c758_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文节选
第十九条（节选）　县级以上地方人民政府农业行政主管部门应当指导耕地使用者安全合理使用农业投入品。
县级以上职责
-/
def check_997d26a5c758_19 : Rule := ⟨.countyUp, "县级以上地方人民政府农业行政主管部门", "指导耕地使用者安全合理使用农业投入品", false⟩
theorem rule_997d26a5c758_19 (xs : List Entry) :
    review check_997d26a5c758_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_997d26a5c758_19 x :=
  witness _ _
example : tests check_997d26a5c758_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文节选
第八条（节选）　县级以上地方人民政府和卫生健康、人力资源社会保障等部门应当加强对职业病防治的宣传教育，普及职业病防治知识，提高劳动者自我保护意识和行使职业健康保护权利的能力，增强全社会职业病防治观念和职业健康意识。
县级以上职责
-/
def check_c8722aaca1a0_8 : Rule := ⟨.countyUp, "县级以上地方人民政府和卫生健康、人力资源社会保障等部门", "加强对职业病防治的宣传教育，普及职业病防治知识，提高劳动者自我保护意识和行使职业健康保护权利的能力，增强全社会职业病防治观念和职业健康意识", false⟩
theorem rule_c8722aaca1a0_8 (xs : List Entry) :
    review check_c8722aaca1a0_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c8722aaca1a0_8 x :=
  witness _ _
example : tests check_c8722aaca1a0_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文节选
第四条（节选）　县级以上地方各级人民政府应当鼓励和支持艾滋病防治的科学研究，推广安全有效的艾滋病防治技术和治疗药品。
县级以上职责
-/
def check_bad29c58b597_4 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "鼓励和支持艾滋病防治的科学研究，推广安全有效的艾滋病防治技术和治疗药品", false⟩
theorem rule_bad29c58b597_4 (xs : List Entry) :
    review check_bad29c58b597_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bad29c58b597_4 x :=
  witness _ _
example : tests check_bad29c58b597_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第八条（节选）　县级以上地方人民政府应当依据用水总量和强度控制指标，制定本行政区域年度用水计划。
县级以上职责
-/
def check_9398348b5efe_8 : Rule := ⟨.countyUp, "县级以上地方人民政府", "依据用水总量和强度控制指标，制定本行政区域年度用水计划", false⟩
theorem rule_9398348b5efe_8 (xs : List Entry) :
    review check_9398348b5efe_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9398348b5efe_8 x :=
  witness _ _
example : tests check_9398348b5efe_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第十一条（节选）　县级以上地方人民政府价格、财政部门应当会同有关部门根据当地水资源状况和经济发展水平，按照补偿成本、合理收益、优质优价、公平负担的原则，建立完善分类定价、差别水价、阶梯式水价等水价机制，促进和引导全社会节约用水。
县级以上职责
-/
def check_9398348b5efe_11 : Rule := ⟨.countyUp, "县级以上地方人民政府价格、财政部门", "会同有关部门根据当地水资源状况和经济发展水平，按照补偿成本、合理收益、优质优价、公平负担的原则，建立完善分类定价、差别水价、阶梯式水价等水价机制，促进和引导全社会节约用水", false⟩
theorem rule_9398348b5efe_11 (xs : List Entry) :
    review check_9398348b5efe_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9398348b5efe_11 x :=
  witness _ _
example : tests check_9398348b5efe_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第四条（节选）　县级以上地方人民政府有关部门应当在各自的职责范围内，分别负责做好节能监督管理工作，并接受同级节能主管部门的指导。
县级以上职责
-/
def check_aab5993d91c1_4 : Rule := ⟨.countyUp, "县级以上地方人民政府有关部门", "在各自的职责范围内，分别负责做好节能监督管理工作，并接受同级节能主管部门的指导", false⟩
theorem rule_aab5993d91c1_4 (xs : List Entry) :
    review check_aab5993d91c1_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aab5993d91c1_4 x :=
  witness _ _
example : tests check_aab5993d91c1_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第五条（节选）　县级以上地方人民政府应当每年向上一级人民政府报告节能目标责任的履行情况，并向本级人民代表大会或者其常务委员会报告年度节能工作。
县级以上职责
-/
def check_aab5993d91c1_5 : Rule := ⟨.countyUp, "县级以上地方人民政府", "每年向上一级人民政府报告节能目标责任的履行情况，并向本级人民代表大会或者其常务委员会报告年度节能工作", false⟩
theorem rule_aab5993d91c1_5 (xs : List Entry) :
    review check_aab5993d91c1_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aab5993d91c1_5 x :=
  witness _ _
example : tests check_aab5993d91c1_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百六十一条（节选）　县级以上地方人民政府或者其授权部门应当加强对行政机关依照法定权限和程序行使行政职权的监督检查，及时纠正行政程序违法行为。
县级以上职责
-/
def check_9058c6e11002_161 : Rule := ⟨.countyUp, "县级以上地方人民政府或者其授权部门", "加强对行政机关依照法定权限和程序行使行政职权的监督检查，及时纠正行政程序违法行为", false⟩
theorem rule_9058c6e11002_161 (xs : List Entry) :
    review check_9058c6e11002_161 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9058c6e11002_161 x :=
  witness _ _
example : tests check_9058c6e11002_161 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第四条（节选）　县级以上地方人民政府应当加强对财会监督工作的组织领导，健全财政部门主责监督、有关部门依责监督、各单位内部监督、相关中介机构执业监督、行业协会自律监督的财会监督体系，完善横向协同、上下联动以及财会监督与其他各类监督贯通协调的工作机制，统筹推动本行政区域财会监督工作，协调解决财会监督工作中的重大问题。
县级以上职责
-/
def check_4f7a9ca15ba2_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强对财会监督工作的组织领导，健全财政部门主责监督、有关部门依责监督、各单位内部监督、相关中介机构执业监督、行业协会自律监督的财会监督体系，完善横向协同、上下联动以及财会监督与其他各类监督贯通协调的工作机制，统筹推动本行政区域财会监督工作，协调解决财会监督工作中的重大问题", false⟩
theorem rule_4f7a9ca15ba2_4 (xs : List Entry) :
    review check_4f7a9ca15ba2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f7a9ca15ba2_4 x :=
  witness _ _
example : tests check_4f7a9ca15ba2_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第十条（节选）　县级以上地方人民政府以及工业和信息化等部门应当建立开源生态建设推进机制，完善开源贡献度与人才评价、商业化价值评估挂钩的创新价值评价机制，加强开源人才队伍建设、开源风险防范和重点开源企业培育，在项目孵化、社区运营、创新平台、文化传播等方面给予支持，加快推动开源软件项目的应用和产业化发展。
县级以上职责
-/
def check_07f71b14e6f5_10 : Rule := ⟨.countyUp, "县级以上地方人民政府以及工业和信息化等部门", "建立开源生态建设推进机制，完善开源贡献度与人才评价、商业化价值评估挂钩的创新价值评价机制，加强开源人才队伍建设、开源风险防范和重点开源企业培育，在项目孵化、社区运营、创新平台、文化传播等方面给予支持，加快推动开源软件项目的应用和产业化发展", false⟩
theorem rule_07f71b14e6f5_10 (xs : List Entry) :
    review check_07f71b14e6f5_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_07f71b14e6f5_10 x :=
  witness _ _
example : tests check_07f71b14e6f5_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第十一条（节选）　县级以上地方人民政府以及工业和信息化等部门应当支持发展行业应用软件，提升行业数字化转型整体解决方案供给能力，统筹推进新一代信息技术与实体经济深度融合发展。
县级以上职责
-/
def check_07f71b14e6f5_11 : Rule := ⟨.countyUp, "县级以上地方人民政府以及工业和信息化等部门", "支持发展行业应用软件，提升行业数字化转型整体解决方案供给能力，统筹推进新一代信息技术与实体经济深度融合发展", false⟩
theorem rule_07f71b14e6f5_11 (xs : List Entry) :
    review check_07f71b14e6f5_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_07f71b14e6f5_11 x :=
  witness _ _
example : tests check_07f71b14e6f5_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第十六条（节选）　地方各级人民政府以及有关部门应当推进科技创新应用场景建设和开放，推广使用首版次软件产品，加大政府采购自主创新软件产品力度，组织引导用户单位规范软件采购管理、准确使用软件产品。
各级职责
-/
def check_07f71b14e6f5_16 : Rule := ⟨.localLevels, "地方各级人民政府以及有关部门", "推进科技创新应用场景建设和开放，推广使用首版次软件产品，加大政府采购自主创新软件产品力度，组织引导用户单位规范软件采购管理、准确使用软件产品", false⟩
theorem rule_07f71b14e6f5_16 (xs : List Entry) :
    review check_07f71b14e6f5_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_07f71b14e6f5_16 x :=
  witness _ _
example : tests check_07f71b14e6f5_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文节选
第三十一条（节选）　县级以上地方人民政府以及版权、知识产权、市场监管等部门应当建立健全软件产业的知识产权公共服务体系，为知识产权创造、运用与保护提供知识产权公共信息检索、法律咨询、维权援助、纠纷调解、政策指导、专利快速预审等服务。
县级以上职责
-/
def check_07f71b14e6f5_31 : Rule := ⟨.countyUp, "县级以上地方人民政府以及版权、知识产权、市场监管等部门", "建立健全软件产业的知识产权公共服务体系，为知识产权创造、运用与保护提供知识产权公共信息检索、法律咨询、维权援助、纠纷调解、政策指导、专利快速预审等服务", false⟩
theorem rule_07f71b14e6f5_31 (xs : List Entry) :
    review check_07f71b14e6f5_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_07f71b14e6f5_31 x :=
  witness _ _
example : tests check_07f71b14e6f5_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内的道路交通安全工作。
乡镇和街道职责
-/
def check_ea992f929534_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内的道路交通安全工作", false⟩
theorem rule_ea992f929534_4 (xs : List Entry) :
    review check_ea992f929534_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ea992f929534_4 x :=
  witness _ _
example : tests check_ea992f929534_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第二十八条（节选）　任何单位和个人不得买卖、伪造、变造非机动车号牌。
普遍禁止
-/
def check_ea992f929534_28 : Rule := ⟨.publicActors, "任何单位和个人", "买卖、伪造、变造非机动车号牌", true⟩
theorem rule_ea992f929534_28 (xs : List Entry) :
    review check_ea992f929534_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ea992f929534_28 x :=
  witness _ _
example : tests check_ea992f929534_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第三条（节选）　任何单位和个人不得封锁或者垄断道路运输市场。
普遍禁止
-/
def check_11c787d5efb1_3 : Rule := ⟨.publicActors, "任何单位和个人", "封锁或者垄断道路运输市场", true⟩
theorem rule_11c787d5efb1_3 (xs : List Entry) :
    review check_11c787d5efb1_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11c787d5efb1_3 x :=
  witness _ _
example : tests check_11c787d5efb1_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181905e691701907296f8973b89
原文节选
第四十四条（节选）　县级以上地方人民政府及其有关部门应当统筹规划建设综合交通运输枢纽、集疏运中心，建设、完善换乘、换装设施，实现不同运输方式有效衔接。
县级以上职责
-/
def check_11c787d5efb1_44 : Rule := ⟨.countyUp, "县级以上地方人民政府及其有关部门", "统筹规划建设综合交通运输枢纽、集疏运中心，建设、完善换乘、换装设施，实现不同运输方式有效衔接", false⟩
theorem rule_11c787d5efb1_44 (xs : List Entry) :
    review check_11c787d5efb1_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11c787d5efb1_44 x :=
  witness _ _
example : tests check_11c787d5efb1_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文节选
第三条（节选）　地方各级人民政府应当对承担邮政普遍服务和特殊服务的邮政企业提供财力、物力和政策支持，促进邮政普遍服务发展，保障用户享有基本的通信权利。
各级职责
-/
def check_9bfbcb0f3f29_3 : Rule := ⟨.localLevels, "地方各级人民政府", "对承担邮政普遍服务和特殊服务的邮政企业提供财力、物力和政策支持，促进邮政普遍服务发展，保障用户享有基本的通信权利", false⟩
theorem rule_9bfbcb0f3f29_3 (xs : List Entry) :
    review check_9bfbcb0f3f29_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9bfbcb0f3f29_3 x :=
  witness _ _
example : tests check_9bfbcb0f3f29_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第六条（节选）　县级以上地方人民政府应当将野生动物保护管理经费列入同级财政预算。
县级以上职责
-/
def check_cb938474e9d3_6 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将野生动物保护管理经费列入同级财政预算", false⟩
theorem rule_cb938474e9d3_6 (xs : List Entry) :
    review check_cb938474e9d3_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb938474e9d3_6 x :=
  witness _ _
example : tests check_cb938474e9d3_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第十四条（节选）　任何单位和个人不得随意改变区域的范围与界线。
普遍禁止
-/
def check_cb938474e9d3_14 : Rule := ⟨.publicActors, "任何单位和个人", "随意改变区域的范围与界线", true⟩
theorem rule_cb938474e9d3_14 (xs : List Entry) :
    review check_cb938474e9d3_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cb938474e9d3_14 x :=
  witness _ _
example : tests check_cb938474e9d3_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第二十二条（节选）　任何单位和个人不得违反铁路安全管理法律、法规规定，在铁路线路安全保护区实施危害铁路安全的行为。
普遍禁止
-/
def check_3dd2126df802_22 : Rule := ⟨.publicActors, "任何单位和个人", "违反铁路安全管理法律、法规规定，在铁路线路安全保护区实施危害铁路安全的行为", true⟩
theorem rule_3dd2126df802_22 (xs : List Entry) :
    review check_3dd2126df802_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3dd2126df802_22 x :=
  witness _ _
example : tests check_3dd2126df802_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文节选
第二十九条（节选）　任何单位和个人不得在铁路桥梁下搭建影响铁路安全的建筑物、构筑物。
普遍禁止
-/
def check_3dd2126df802_29 : Rule := ⟨.publicActors, "任何单位和个人", "在铁路桥梁下搭建影响铁路安全的建筑物、构筑物", true⟩
theorem rule_3dd2126df802_29 (xs : List Entry) :
    review check_3dd2126df802_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3dd2126df802_29 x :=
  witness _ _
example : tests check_3dd2126df802_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第三十八条（节选）　县级以上地方各级人民政府应当根据法律、法规和国务院、省人民政府的规定，设立水利建设基金，筹集防洪保安资金。
县级以上职责
-/
def check_3744af96fb70_38 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "根据法律、法规和国务院、省人民政府的规定，设立水利建设基金，筹集防洪保安资金", false⟩
theorem rule_3744af96fb70_38 (xs : List Entry) :
    review check_3744af96fb70_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3744af96fb70_38 x :=
  witness _ _
example : tests check_3744af96fb70_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第十八条（节选）　任何单位和个人不得向社会散布地震预报意见及其评审结果。
普遍禁止
-/
def check_63d1cbdae674_18 : Rule := ⟨.publicActors, "任何单位和个人", "向社会散布地震预报意见及其评审结果", true⟩
theorem rule_63d1cbdae674_18 (xs : List Entry) :
    review check_63d1cbdae674_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_63d1cbdae674_18 x :=
  witness _ _
example : tests check_63d1cbdae674_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第四十八条（节选）　县级以上地方人民政府监察、财政、民政等有关部门和审计机关应当按照各自职责，依法对地震应急救援、地震灾后过渡性安置和恢复重建的资金、物资以及社会捐赠款物使用的情况进行监督管理。
县级以上职责
-/
def check_63d1cbdae674_48 : Rule := ⟨.countyUp, "县级以上地方人民政府监察、财政、民政等有关部门和审计机关", "按照各自职责，依法对地震应急救援、地震灾后过渡性安置和恢复重建的资金、物资以及社会捐赠款物使用的情况进行监督管理", false⟩
theorem rule_63d1cbdae674_48 (xs : List Entry) :
    review check_63d1cbdae674_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_63d1cbdae674_48 x :=
  witness _ _
example : tests check_63d1cbdae674_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第四十九条（节选）　县级以上地方人民政府卫生、食品药品监督、工商、质监、价格等部门应当加强对抗震救灾需要的食品、药品、建筑材料等物资的质量、价格的监督检查。
县级以上职责
-/
def check_63d1cbdae674_49 : Rule := ⟨.countyUp, "县级以上地方人民政府卫生、食品药品监督、工商、质监、价格等部门", "加强对抗震救灾需要的食品、药品、建筑材料等物资的质量、价格的监督检查", false⟩
theorem rule_63d1cbdae674_49 (xs : List Entry) :
    review check_63d1cbdae674_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_63d1cbdae674_49 x :=
  witness _ _
example : tests check_63d1cbdae674_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634
原文节选
第三条（节选）　县级以上地方人民政府应当加强对院前医疗急救工作的领导，将院前医疗急救事业纳入国民经济和社会发展规划以及政府考核体系，建立完善财政投入和运行经费保障机制，推进陆地、水面、空中等多方位、立体化救护网络建设，建立健全急救站（点）布局合理、设施设备先进完备、运行规范高效的院前医疗急救体系。
县级以上职责
-/
def check_5104edbc44a2_3 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强对院前医疗急救工作的领导，将院前医疗急救事业纳入国民经济和社会发展规划以及政府考核体系，建立完善财政投入和运行经费保障机制，推进陆地、水面、空中等多方位、立体化救护网络建设，建立健全急救站（点）布局合理、设施设备先进完备、运行规范高效的院前医疗急救体系", false⟩
theorem rule_5104edbc44a2_3 (xs : List Entry) :
    review check_5104edbc44a2_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5104edbc44a2_3 x :=
  witness _ _
example : tests check_5104edbc44a2_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634
原文节选
第六条（节选）　任何单位和个人不得冒用院前医疗急救专用标识。
普遍禁止
-/
def check_5104edbc44a2_6 : Rule := ⟨.publicActors, "任何单位和个人", "冒用院前医疗急救专用标识", true⟩
theorem rule_5104edbc44a2_6 (xs : List Entry) :
    review check_5104edbc44a2_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5104edbc44a2_6 x :=
  witness _ _
example : tests check_5104edbc44a2_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第四十一条（节选）　任何单位和个人不得侵占、破坏。
普遍禁止
-/
def check_3790a84de09f_41 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、破坏", true⟩
theorem rule_3790a84de09f_41 (xs : List Entry) :
    review check_3790a84de09f_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3790a84de09f_41 x :=
  witness _ _
example : tests check_3790a84de09f_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第四十七条（节选）　县级以上地方人民政府文化、财政等部门应当加强对非物质文化遗产保护专项资金的管理，确保专款专用。
县级以上职责
-/
def check_3790a84de09f_47 : Rule := ⟨.countyUp, "县级以上地方人民政府文化、财政等部门", "加强对非物质文化遗产保护专项资金的管理，确保专款专用", false⟩
theorem rule_3790a84de09f_47 (xs : List Entry) :
    review check_3790a84de09f_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3790a84de09f_47 x :=
  witness _ _
example : tests check_3790a84de09f_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文节选
第五十二条（节选）　县级以上地方人民政府应当对与非物质文化遗产代表性项目直接关联的建（构）筑物、场所、遗迹及其附属物划定保护范围，作出标志说明，建立专门档案，并在城乡规划和建设中采取有效措施予以保护。
县级以上职责
-/
def check_3790a84de09f_52 : Rule := ⟨.countyUp, "县级以上地方人民政府", "对与非物质文化遗产代表性项目直接关联的建（构）筑物、场所、遗迹及其附属物划定保护范围，作出标志说明，建立专门档案，并在城乡规划和建设中采取有效措施予以保护", false⟩
theorem rule_3790a84de09f_52 (xs : List Entry) :
    review check_3790a84de09f_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3790a84de09f_52 x :=
  witness _ _
example : tests check_3790a84de09f_52 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第五条（节选）　县级以上地方人民政府应当将食品安全工作纳入本级国民经济和社会发展规划，将食品安全工作所需经费列入本级财政预算，加强食品安全监督管理能力建设，为食品安全工作提供保障。
县级以上职责
-/
def check_62d68ff1a1b0_5 : Rule := ⟨.countyUp, "县级以上地方人民政府", "将食品安全工作纳入本级国民经济和社会发展规划，将食品安全工作所需经费列入本级财政预算，加强食品安全监督管理能力建设，为食品安全工作提供保障", false⟩
theorem rule_62d68ff1a1b0_5 (xs : List Entry) :
    review check_62d68ff1a1b0_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62d68ff1a1b0_5 x :=
  witness _ _
example : tests check_62d68ff1a1b0_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当建立健全食品安全协管员队伍，做好本辖区的食品安全隐患排查、信息报告、协助执法、宣传教育等工作，支持、协助有关部门依法开展食品安全监督管理工作。
乡镇和街道职责
-/
def check_62d68ff1a1b0_8 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立健全食品安全协管员队伍，做好本辖区的食品安全隐患排查、信息报告、协助执法、宣传教育等工作，支持、协助有关部门依法开展食品安全监督管理工作", false⟩
theorem rule_62d68ff1a1b0_8 (xs : List Entry) :
    review check_62d68ff1a1b0_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62d68ff1a1b0_8 x :=
  witness _ _
example : tests check_62d68ff1a1b0_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第四条（节选）　地方各级人民政府应当采取措施，扶持生产经营本地优质特色食品、传统食品的食品小作坊和食品摊贩的健康发展。
各级职责
-/
def check_2a254412145f_4 : Rule := ⟨.localLevels, "地方各级人民政府", "采取措施，扶持生产经营本地优质特色食品、传统食品的食品小作坊和食品摊贩的健康发展", false⟩
theorem rule_2a254412145f_4 (xs : List Entry) :
    review check_2a254412145f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a254412145f_4 x :=
  witness _ _
example : tests check_2a254412145f_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第六条（节选）　村民委员会、居民委员会应当协助有关部门和乡镇人民政府、街道办事处做好食品小作坊和食品摊贩的监督管理工作。
村居委员会职责
-/
def check_2a254412145f_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助有关部门和乡镇人民政府、街道办事处做好食品小作坊和食品摊贩的监督管理工作", false⟩
theorem rule_2a254412145f_6 (xs : List Entry) :
    review check_2a254412145f_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a254412145f_6 x :=
  witness _ _
example : tests check_2a254412145f_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第二十四条（节选）　乡镇人民政府、街道办事处应当及时将食品摊贩备案信息通报所在地县级市场监督管理、城市管理行政执法部门。
乡镇和街道职责
-/
def check_2a254412145f_24 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "及时将食品摊贩备案信息通报所在地县级市场监督管理、城市管理行政执法部门", false⟩
theorem rule_2a254412145f_24 (xs : List Entry) :
    review check_2a254412145f_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a254412145f_24 x :=
  witness _ _
example : tests check_2a254412145f_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第二十五条（节选）　乡镇人民政府、街道办事处应当根据备案信息制作并发放食品摊贩信息公示卡。
乡镇和街道职责
-/
def check_2a254412145f_25 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据备案信息制作并发放食品摊贩信息公示卡", false⟩
theorem rule_2a254412145f_25 (xs : List Entry) :
    review check_2a254412145f_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a254412145f_25 x :=
  witness _ _
example : tests check_2a254412145f_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第三十八条（节选）　乡镇人民政府、街道办事处应当组织食品安全协管员、信息员队伍，协助市场监督管理等部门开展食品小作坊和食品摊贩的日常管理，根据本地实际情况开展食品小作坊和食品摊贩的安全隐患排查。
乡镇和街道职责
-/
def check_2a254412145f_38 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织食品安全协管员、信息员队伍，协助市场监督管理等部门开展食品小作坊和食品摊贩的日常管理，根据本地实际情况开展食品小作坊和食品摊贩的安全隐患排查", false⟩
theorem rule_2a254412145f_38 (xs : List Entry) :
    review check_2a254412145f_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a254412145f_38 x :=
  witness _ _
example : tests check_2a254412145f_38 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第四十条（节选）　县级以上地方人民政府及其市场监督管理、卫生健康、农业农村等部门应当依照国家和省有关规定在各自职责范围内，通过政府网站、新闻发布会以及报刊、广播、电视等便于公众知晓的方式，准确、及时、客观地公布涉及食品小作坊和食品摊贩食品安全的相关信息。
县级以上职责
-/
def check_2a254412145f_40 : Rule := ⟨.countyUp, "县级以上地方人民政府及其市场监督管理、卫生健康、农业农村等部门", "依照国家和省有关规定在各自职责范围内，通过政府网站、新闻发布会以及报刊、广播、电视等便于公众知晓的方式，准确、及时、客观地公布涉及食品小作坊和食品摊贩食品安全的相关信息", false⟩
theorem rule_2a254412145f_40 (xs : List Entry) :
    review check_2a254412145f_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a254412145f_40 x :=
  witness _ _
example : tests check_2a254412145f_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江苏省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520a40511bf3
原文节选
第五十一条（节选）　任何单位和个人不得强行拖移车辆到指定的场所进行维修。
普遍禁止
-/
def check_c88e4faede7c_51 : Rule := ⟨.publicActors, "任何单位和个人", "强行拖移车辆到指定的场所进行维修", true⟩
theorem rule_c88e4faede7c_51 (xs : List Entry) :
    review check_c88e4faede7c_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c88e4faede7c_51 x :=
  witness _ _
example : tests check_c88e4faede7c_51 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
