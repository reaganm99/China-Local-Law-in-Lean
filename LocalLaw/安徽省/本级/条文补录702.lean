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

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当指定人员负责管理本机关的档案，监督、指导所属单位以及基层群众性自治组织等的档案工作。
乡镇和街道职责
-/
def check_2e0a6486a30a_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指定人员负责管理本机关的档案，监督、指导所属单位以及基层群众性自治组织等的档案工作", false⟩
theorem rule_2e0a6486a30a_5 (xs : List Entry) :
    review check_2e0a6486a30a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2e0a6486a30a_5 x :=
  witness _ _
example : tests check_2e0a6486a30a_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第十二条（节选）　县级以上人民政府林业行政主管部门应当将年森林采伐限额执行情况报告本级人民政府和上一级林业行政主管部门。
县级以上职责
-/
def check_772ad1cc7705_12 : Rule := ⟨.countyUp, "县级以上人民政府林业行政主管部门", "将年森林采伐限额执行情况报告本级人民政府和上一级林业行政主管部门", false⟩
theorem rule_772ad1cc7705_12 (xs : List Entry) :
    review check_772ad1cc7705_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_772ad1cc7705_12 x :=
  witness _ _
example : tests check_772ad1cc7705_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第二十二条（节选）　各级人民政府以及有关部门应当为动产和权利质押登记、估值、交易流通、信息共享等提供支持和便利。
各级职责
-/
def check_3156a40e9e32_22 : Rule := ⟨.localLevels, "各级人民政府以及有关部门", "为动产和权利质押登记、估值、交易流通、信息共享等提供支持和便利", false⟩
theorem rule_3156a40e9e32_22 (xs : List Entry) :
    review check_3156a40e9e32_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3156a40e9e32_22 x :=
  witness _ _
example : tests check_3156a40e9e32_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第二十四条（节选）　县级以上人民政府地方金融管理、发展改革、数据资源等部门应当加强与人民银行分支机构、国家金融监督管理部门派出机构协作，完善相关平台金融产品供需对接、信用信息共享、授信流程支持等功能，推动金融机构为民营经济组织提供金融综合服务。
县级以上职责
-/
def check_3156a40e9e32_24 : Rule := ⟨.countyUp, "县级以上人民政府地方金融管理、发展改革、数据资源等部门", "加强与人民银行分支机构、国家金融监督管理部门派出机构协作，完善相关平台金融产品供需对接、信用信息共享、授信流程支持等功能，推动金融机构为民营经济组织提供金融综合服务", false⟩
theorem rule_3156a40e9e32_24 (xs : List Entry) :
    review check_3156a40e9e32_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3156a40e9e32_24 x :=
  witness _ _
example : tests check_3156a40e9e32_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第五十二条（节选）　任何单位和个人不得在涉企收费目录清单之外向民营经济组织收取费用。
普遍禁止
-/
def check_3156a40e9e32_52 : Rule := ⟨.publicActors, "任何单位和个人", "在涉企收费目录清单之外向民营经济组织收取费用", true⟩
theorem rule_3156a40e9e32_52 (xs : List Entry) :
    review check_3156a40e9e32_52 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3156a40e9e32_52 x :=
  witness _ _
example : tests check_3156a40e9e32_52 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第六条（节选）　县级以上人民政府应当鼓励和支持社会力量参与水土保持工作。
县级以上职责
-/
def check_7613982e552a_6 : Rule := ⟨.countyUp, "县级以上人民政府", "鼓励和支持社会力量参与水土保持工作", false⟩
theorem rule_7613982e552a_6 (xs : List Entry) :
    review check_7613982e552a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7613982e552a_6 x :=
  witness _ _
example : tests check_7613982e552a_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第二十八条（节选）　县级以上人民政府财政、审计、价格和水行政主管部门应当加强对水土保持补偿费的征收和使用管理的监督检查，确保资金的有效使用和安全。
县级以上职责
-/
def check_7613982e552a_28 : Rule := ⟨.countyUp, "县级以上人民政府财政、审计、价格和水行政主管部门", "加强对水土保持补偿费的征收和使用管理的监督检查，确保资金的有效使用和安全", false⟩
theorem rule_7613982e552a_28 (xs : List Entry) :
    review check_7613982e552a_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7613982e552a_28 x :=
  witness _ _
example : tests check_7613982e552a_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第二十五条（节选）　县级以上人民政府渔业行政主管部门应当在禁渔区或者禁渔期内设置标志，加强管理。
县级以上职责
-/
def check_8d566647e2ed_25 : Rule := ⟨.countyUp, "县级以上人民政府渔业行政主管部门", "在禁渔区或者禁渔期内设置标志，加强管理", false⟩
theorem rule_8d566647e2ed_25 (xs : List Entry) :
    review check_8d566647e2ed_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d566647e2ed_25 x :=
  witness _ _
example : tests check_8d566647e2ed_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国湿地保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932d5116e51238
原文节选
第三条（节选）　县级以上人民政府应当建立湿地保护工作协调机制，统筹解决湿地保护与利用工作中的重大问题。
县级以上职责
-/
def check_cfc8f1578083_3 : Rule := ⟨.countyUp, "县级以上人民政府", "建立湿地保护工作协调机制，统筹解决湿地保护与利用工作中的重大问题", false⟩
theorem rule_cfc8f1578083_3 (xs : List Entry) :
    review check_cfc8f1578083_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfc8f1578083_3 x :=
  witness _ _
example : tests check_cfc8f1578083_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第四条（节选）　县级以上地方各级人民政府应当配合上一级烟草专卖行政主管部门，加强对烟草专卖管理工作的领导与监督，协调解决烟草专卖管理工作中的重大问题。
县级以上职责
-/
def check_88171c16cdfe_4 : Rule := ⟨.countyUp, "县级以上地方各级人民政府", "配合上一级烟草专卖行政主管部门，加强对烟草专卖管理工作的领导与监督，协调解决烟草专卖管理工作中的重大问题", false⟩
theorem rule_88171c16cdfe_4 (xs : List Entry) :
    review check_88171c16cdfe_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_88171c16cdfe_4 x :=
  witness _ _
example : tests check_88171c16cdfe_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文节选
第三条（节选）　县级以上人民政府应当将粮食安全保障纳入国民经济和社会发展规划，健全粮食生产、收购、储存、运输、加工、销售协同保障机制，完善粮食和食物节约常态长效治理机制，落实粮食生产、储备、流通、应急管理制度，增强粮食安全保障能力。
县级以上职责
-/
def check_6af9ac4b316a_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将粮食安全保障纳入国民经济和社会发展规划，健全粮食生产、收购、储存、运输、加工、销售协同保障机制，完善粮食和食物节约常态长效治理机制，落实粮食生产、储备、流通、应急管理制度，增强粮食安全保障能力", false⟩
theorem rule_6af9ac4b316a_3 (xs : List Entry) :
    review check_6af9ac4b316a_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6af9ac4b316a_3 x :=
  witness _ _
example : tests check_6af9ac4b316a_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国粮食安全保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e2870302c62
原文节选
第十三条（节选）　各级人民政府及水行政、农业农村部门应当按照职责开展全域水患治理，加强河流治理和灌区改造，推进农田水利设施建设和沟渠整治，组织做好农田水利工程运行维护，提高保障粮食生产用水能力。
各级职责
-/
def check_6af9ac4b316a_13 : Rule := ⟨.localLevels, "各级人民政府及水行政、农业农村部门", "按照职责开展全域水患治理，加强河流治理和灌区改造，推进农田水利设施建设和沟渠整治，组织做好农田水利工程运行维护，提高保障粮食生产用水能力", false⟩
theorem rule_6af9ac4b316a_13 (xs : List Entry) :
    review check_6af9ac4b316a_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6af9ac4b316a_13 x :=
  witness _ _
example : tests check_6af9ac4b316a_13 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第八条（节选）　县级以上人民政府及有关部门应当支持红十字应急救护工作，为培育师资队伍、建设培训基地、配置设施设备等创造条件。
县级以上职责
-/
def check_91d7f8d04b25_8 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "支持红十字应急救护工作，为培育师资队伍、建设培训基地、配置设施设备等创造条件", false⟩
theorem rule_91d7f8d04b25_8 (xs : List Entry) :
    review check_91d7f8d04b25_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91d7f8d04b25_8 x :=
  witness _ _
example : tests check_91d7f8d04b25_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d583fe659d0
原文节选
第十九条（节选）　县级以上人民政府及有关部门应当支持红十字会的信息化建设，提升红十字会的科学管理和信息公开水平。
县级以上职责
-/
def check_91d7f8d04b25_19 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "支持红十字会的信息化建设，提升红十字会的科学管理和信息公开水平", false⟩
theorem rule_91d7f8d04b25_19 (xs : List Entry) :
    review check_91d7f8d04b25_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_91d7f8d04b25_19 x :=
  witness _ _
example : tests check_91d7f8d04b25_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文节选
第二条（节选）　各级人民政府、县级以上人民政府有关部门应当加强对统计工作的组织领导，树立和践行正确政绩观，加强统计队伍建设，为统计工作提供必要的保障。
县级以上职责
-/
def check_dcaaf31cb32e_2 : Rule := ⟨.countyUp, "各级人民政府、县级以上人民政府有关部门", "加强对统计工作的组织领导，树立和践行正确政绩观，加强统计队伍建设，为统计工作提供必要的保障", false⟩
theorem rule_dcaaf31cb32e_2 (xs : List Entry) :
    review check_dcaaf31cb32e_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcaaf31cb32e_2 x :=
  witness _ _
example : tests check_dcaaf31cb32e_2 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当配备与统计调查任务相匹配的统计人员，明确首席统计员，在统计业务上受上级人民政府统计机构领导。
乡镇和街道职责
-/
def check_dcaaf31cb32e_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配备与统计调查任务相匹配的统计人员，明确首席统计员，在统计业务上受上级人民政府统计机构领导", false⟩
theorem rule_dcaaf31cb32e_5 (xs : List Entry) :
    review check_dcaaf31cb32e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcaaf31cb32e_5 x :=
  witness _ _
example : tests check_dcaaf31cb32e_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文节选
第六条（节选）　各级人民政府、县级以上人民政府统计机构和有关部门应当加强统计法律法规宣传教育工作，普及统计知识，增强全社会支持、配合统计工作的意识。
县级以上职责
-/
def check_dcaaf31cb32e_6 : Rule := ⟨.countyUp, "各级人民政府、县级以上人民政府统计机构和有关部门", "加强统计法律法规宣传教育工作，普及统计知识，增强全社会支持、配合统计工作的意识", false⟩
theorem rule_dcaaf31cb32e_6 (xs : List Entry) :
    review check_dcaaf31cb32e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcaaf31cb32e_6 x :=
  witness _ _
example : tests check_dcaaf31cb32e_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文节选
第七条（节选）　各级人民政府、县级以上人民政府统计机构和有关部门应当按照国家有关规定将防范和惩治统计造假、弄虚作假纳入依法行政、依法履职责任范围，建立健全相关责任制，落实领导干部干预统计工作记录报告制度，加强对领导干部统计工作的考核管理，依法对统计造假、弄虚作假行为追究法律责任。
县级以上职责
-/
def check_dcaaf31cb32e_7 : Rule := ⟨.countyUp, "各级人民政府、县级以上人民政府统计机构和有关部门", "按照国家有关规定将防范和惩治统计造假、弄虚作假纳入依法行政、依法履职责任范围，建立健全相关责任制，落实领导干部干预统计工作记录报告制度，加强对领导干部统计工作的考核管理，依法对统计造假、弄虚作假行为追究法律责任", false⟩
theorem rule_dcaaf31cb32e_7 (xs : List Entry) :
    review check_dcaaf31cb32e_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcaaf31cb32e_7 x :=
  witness _ _
example : tests check_dcaaf31cb32e_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文节选
第八条（节选）　县级以上人民政府统计机构应当加强统计执法监督检查工作，健全举报制度，依法查处统计违法行为。
县级以上职责
-/
def check_dcaaf31cb32e_8 : Rule := ⟨.countyUp, "县级以上人民政府统计机构", "加强统计执法监督检查工作，健全举报制度，依法查处统计违法行为", false⟩
theorem rule_dcaaf31cb32e_8 (xs : List Entry) :
    review check_dcaaf31cb32e_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcaaf31cb32e_8 x :=
  witness _ _
example : tests check_dcaaf31cb32e_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c4531b0884e37
原文节选
第十条（节选）　县级以上人民政府统计机构应当会同有关部门加强对推动高质量发展情况的统计监督。
县级以上职责
-/
def check_dcaaf31cb32e_10 : Rule := ⟨.countyUp, "县级以上人民政府统计机构", "会同有关部门加强对推动高质量发展情况的统计监督", false⟩
theorem rule_dcaaf31cb32e_10 (xs : List Entry) :
    review check_dcaaf31cb32e_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dcaaf31cb32e_10 x :=
  witness _ _
example : tests check_dcaaf31cb32e_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第三条（节选）　各级人民政府应当实施积极应对人口老龄化国家战略，坚持把积极老龄观、健康老龄化理念融入经济社会发展全过程，健全社会保障体系、养老服务体系、健康支撑体系，完善保障老年人权益制度，实现老有所养、老有所医、老有所为、老有所学、老有所乐。
各级职责
-/
def check_c7d8836680aa_3 : Rule := ⟨.localLevels, "各级人民政府", "实施积极应对人口老龄化国家战略，坚持把积极老龄观、健康老龄化理念融入经济社会发展全过程，健全社会保障体系、养老服务体系、健康支撑体系，完善保障老年人权益制度，实现老有所养、老有所医、老有所为、老有所学、老有所乐", false⟩
theorem rule_c7d8836680aa_3 (xs : List Entry) :
    review check_c7d8836680aa_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7d8836680aa_3 x :=
  witness _ _
example : tests check_c7d8836680aa_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第五十九条（节选）　县级以上人民政府应当推进老年人家庭居家适老化改造，支持老旧小区既有多层住宅加装电梯，鼓励家庭配备智能安全监护设备。
县级以上职责
-/
def check_c7d8836680aa_59 : Rule := ⟨.countyUp, "县级以上人民政府", "推进老年人家庭居家适老化改造，支持老旧小区既有多层住宅加装电梯，鼓励家庭配备智能安全监护设备", false⟩
theorem rule_c7d8836680aa_59 (xs : List Entry) :
    review check_c7d8836680aa_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7d8836680aa_59 x :=
  witness _ _
example : tests check_c7d8836680aa_59 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第六十二条（节选）　任何单位和个人不得安排老年人从事危害其身心健康的劳动或者危险作业。
普遍禁止
-/
def check_c7d8836680aa_62 : Rule := ⟨.publicActors, "任何单位和个人", "安排老年人从事危害其身心健康的劳动或者危险作业", true⟩
theorem rule_c7d8836680aa_62 (xs : List Entry) :
    review check_c7d8836680aa_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7d8836680aa_62 x :=
  witness _ _
example : tests check_c7d8836680aa_62 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国航道法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966164ff1a43a2
原文节选
第七条（节选）　县级以上人民政府交通运输、自然资源、生态环境、水行政、应急管理等部门和气象机构应当共享航道、水文、水资源调度、气象、地质灾害、通航建筑物调度、航道事故等相关信息。
县级以上职责
-/
def check_b3248b2e4633_7 : Rule := ⟨.countyUp, "县级以上人民政府交通运输、自然资源、生态环境、水行政、应急管理等部门和气象机构", "共享航道、水文、水资源调度、气象、地质灾害、通航建筑物调度、航道事故等相关信息", false⟩
theorem rule_b3248b2e4633_7 (xs : List Entry) :
    review check_b3248b2e4633_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b3248b2e4633_7 x :=
  witness _ _
example : tests check_b3248b2e4633_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第四条（节选）　县级以上人民政府野生动物保护主管部门应当设置与工作任务相适应的管理机构或者配备专业管理人员。
县级以上职责
-/
def check_ef072dd92fd9_4 : Rule := ⟨.countyUp, "县级以上人民政府野生动物保护主管部门", "设置与工作任务相适应的管理机构或者配备专业管理人员", false⟩
theorem rule_ef072dd92fd9_4 (xs : List Entry) :
    review check_ef072dd92fd9_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ef072dd92fd9_4 x :=
  witness _ _
example : tests check_ef072dd92fd9_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第十五条（节选）　县级以上人民政府野生动物保护主管部门及其野生动物收容救护机构应当按照国家有关规定组织开展野生动物收容救护工作。
县级以上职责
-/
def check_ef072dd92fd9_15 : Rule := ⟨.countyUp, "县级以上人民政府野生动物保护主管部门及其野生动物收容救护机构", "按照国家有关规定组织开展野生动物收容救护工作", false⟩
theorem rule_ef072dd92fd9_15 (xs : List Entry) :
    review check_ef072dd92fd9_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ef072dd92fd9_15 x :=
  witness _ _
example : tests check_ef072dd92fd9_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第二十五条（节选）　县级以上人民政府及其野生动物保护主管部门应当支持有关科学研究机构因物种保护目的人工繁育野生动物。
县级以上职责
-/
def check_ef072dd92fd9_25 : Rule := ⟨.countyUp, "县级以上人民政府及其野生动物保护主管部门", "支持有关科学研究机构因物种保护目的人工繁育野生动物", false⟩
theorem rule_ef072dd92fd9_25 (xs : List Entry) :
    review check_ef072dd92fd9_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ef072dd92fd9_25 x :=
  witness _ _
example : tests check_ef072dd92fd9_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第四十二条（节选）　各级人民政府应当保证实施防洪规划和年度计划所需资金，提高防洪投入的整体水平。
各级职责
-/
def check_e15fc4cfeab0_42 : Rule := ⟨.localLevels, "各级人民政府", "保证实施防洪规划和年度计划所需资金，提高防洪投入的整体水平", false⟩
theorem rule_e15fc4cfeab0_42 (xs : List Entry) :
    review check_e15fc4cfeab0_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e15fc4cfeab0_42 x :=
  witness _ _
example : tests check_e15fc4cfeab0_42 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当支持、指导本辖区内的村民委员会、居民委员会、具有教育功能的单位开展有针对性的预防未成年人犯罪宣传和有益于未成年人身心健康的活动。
乡镇和街道职责
-/
def check_fc1e13203ac4_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "支持、指导本辖区内的村民委员会、居民委员会、具有教育功能的单位开展有针对性的预防未成年人犯罪宣传和有益于未成年人身心健康的活动", false⟩
theorem rule_fc1e13203ac4_4 (xs : List Entry) :
    review check_fc1e13203ac4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc1e13203ac4_4 x :=
  witness _ _
example : tests check_fc1e13203ac4_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第九条（节选）　村民委员会、居民委员会应当依法协助人民政府及有关部门开展预防未成年人犯罪工作。
村居委员会职责
-/
def check_fc1e13203ac4_9 : Rule := ⟨.committees, "村民委员会、居民委员会", "依法协助人民政府及有关部门开展预防未成年人犯罪工作", false⟩
theorem rule_fc1e13203ac4_9 (xs : List Entry) :
    review check_fc1e13203ac4_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc1e13203ac4_9 x :=
  witness _ _
example : tests check_fc1e13203ac4_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第十一条（节选）　各级人民政府财政部门应当及时将经本级人民代表大会批准的预算、人大常委会批准的决算和本级财政的月、季、年度预算执行情况分析，报本级和上一级审计机关。
各级职责
-/
def check_21f3867fc71d_11 : Rule := ⟨.localLevels, "各级人民政府财政部门", "及时将经本级人民代表大会批准的预算、人大常委会批准的决算和本级财政的月、季、年度预算执行情况分析，报本级和上一级审计机关", false⟩
theorem rule_21f3867fc71d_11 (xs : List Entry) :
    review check_21f3867fc71d_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_21f3867fc71d_11 x :=
  witness _ _
example : tests check_21f3867fc71d_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第六条（节选）　县级以上人民政府人力资源社会保障部门应当会同同级地方总工会和企业联合会、工商业联合会等企业代表组织，组成协调劳动关系三方机制，共同研究解决有关工会劳动法律监督的重大问题。
县级以上职责
-/
def check_eb2a0b9854ef_6 : Rule := ⟨.countyUp, "县级以上人民政府人力资源社会保障部门", "会同同级地方总工会和企业联合会、工商业联合会等企业代表组织，组成协调劳动关系三方机制，共同研究解决有关工会劳动法律监督的重大问题", false⟩
theorem rule_eb2a0b9854ef_6 (xs : List Entry) :
    review check_eb2a0b9854ef_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eb2a0b9854ef_6 x :=
  witness _ _
example : tests check_eb2a0b9854ef_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第八条（节选）　县级以上人民政府应当按照国家和省有关规定对维护市政设施做出显著成绩的单位和个人进行表彰或者奖励。
县级以上职责
-/
def check_e721475e534e_8 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家和省有关规定对维护市政设施做出显著成绩的单位和个人进行表彰或者奖励", false⟩
theorem rule_e721475e534e_8 (xs : List Entry) :
    review check_e721475e534e_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e721475e534e_8 x :=
  witness _ _
example : tests check_e721475e534e_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第十五条（节选）　县级以上人民政府应当按照集约化建设原则，有效整合和规范设置依附于城市道路、桥隧的各种管线、杆线等设施，推进架空线入地整治和综合杆建设。
县级以上职责
-/
def check_e721475e534e_15 : Rule := ⟨.countyUp, "县级以上人民政府", "按照集约化建设原则，有效整合和规范设置依附于城市道路、桥隧的各种管线、杆线等设施，推进架空线入地整治和综合杆建设", false⟩
theorem rule_e721475e534e_15 (xs : List Entry) :
    review check_e721475e534e_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e721475e534e_15 x :=
  witness _ _
example : tests check_e721475e534e_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第二十四条（节选）　县级以上人民政府应当支持通过收购储备、使用权转让、合作经营、增容技改等方式对低效闲置用地再开发。
县级以上职责
-/
def check_f9a55d8ca21e_24 : Rule := ⟨.countyUp, "县级以上人民政府", "支持通过收购储备、使用权转让、合作经营、增容技改等方式对低效闲置用地再开发", false⟩
theorem rule_f9a55d8ca21e_24 (xs : List Entry) :
    review check_f9a55d8ca21e_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9a55d8ca21e_24 x :=
  witness _ _
example : tests check_f9a55d8ca21e_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第二十八条（节选）　县级以上人民政府以及开发区管理机构应当培育具有市场竞争力的创新型企业，持续加大高新技术企业、专精特新企业、科技型中小企业等培育力度。
县级以上职责
-/
def check_f9a55d8ca21e_28 : Rule := ⟨.countyUp, "县级以上人民政府以及开发区管理机构", "培育具有市场竞争力的创新型企业，持续加大高新技术企业、专精特新企业、科技型中小企业等培育力度", false⟩
theorem rule_f9a55d8ca21e_28 (xs : List Entry) :
    review check_f9a55d8ca21e_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f9a55d8ca21e_28 x :=
  witness _ _
example : tests check_f9a55d8ca21e_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当指导、支持本区域内开展的志愿服务活动。
乡镇和街道职责
-/
def check_66b8747fe55b_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导、支持本区域内开展的志愿服务活动", false⟩
theorem rule_66b8747fe55b_4 (xs : List Entry) :
    review check_66b8747fe55b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66b8747fe55b_4 x :=
  witness _ _
example : tests check_66b8747fe55b_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第二十八条（节选）　县级以上人民政府应当建立和完善与经济社会发展水平以及抗旱减灾要求相适应的资金投入机制，每年在本级财政预算中安排必要的资金，保障抗旱减灾投入。
县级以上职责
-/
def check_38276d6bed22_28 : Rule := ⟨.countyUp, "县级以上人民政府", "建立和完善与经济社会发展水平以及抗旱减灾要求相适应的资金投入机制，每年在本级财政预算中安排必要的资金，保障抗旱减灾投入", false⟩
theorem rule_38276d6bed22_28 (xs : List Entry) :
    review check_38276d6bed22_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_38276d6bed22_28 x :=
  witness _ _
example : tests check_38276d6bed22_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第二十九条（节选）　县级以上人民政府审计机关应当加强对抗旱资金使用情况的审计监督。
县级以上职责
-/
def check_38276d6bed22_29 : Rule := ⟨.countyUp, "县级以上人民政府审计机关", "加强对抗旱资金使用情况的审计监督", false⟩
theorem rule_38276d6bed22_29 (xs : List Entry) :
    review check_38276d6bed22_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_38276d6bed22_29 x :=
  witness _ _
example : tests check_38276d6bed22_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第十四条（节选）　县级以上人民政府科技、经济和信息化部门应当会同相关部门完善新能源汽车领域大型科学仪器设施开放共享激励机制。
县级以上职责
-/
def check_935fed87757d_14 : Rule := ⟨.countyUp, "县级以上人民政府科技、经济和信息化部门", "会同相关部门完善新能源汽车领域大型科学仪器设施开放共享激励机制", false⟩
theorem rule_935fed87757d_14 (xs : List Entry) :
    review check_935fed87757d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_935fed87757d_14 x :=
  witness _ _
example : tests check_935fed87757d_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第二十条（节选）　县级以上人民政府市场监督管理、经济和信息化、发展和改革部门应当推动新能源汽车产业质量品牌提升建设，建立健全品牌培育、发展、壮大的促进机制和支持制度。
县级以上职责
-/
def check_935fed87757d_20 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理、经济和信息化、发展和改革部门", "推动新能源汽车产业质量品牌提升建设，建立健全品牌培育、发展、壮大的促进机制和支持制度", false⟩
theorem rule_935fed87757d_20 (xs : List Entry) :
    review check_935fed87757d_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_935fed87757d_20 x :=
  witness _ _
example : tests check_935fed87757d_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第三十三条（节选）　县级以上人民政府交通运输部门应当加强新能源汽车产业发展的物流支撑，降低物流成本。
县级以上职责
-/
def check_935fed87757d_33 : Rule := ⟨.countyUp, "县级以上人民政府交通运输部门", "加强新能源汽车产业发展的物流支撑，降低物流成本", false⟩
theorem rule_935fed87757d_33 (xs : List Entry) :
    review check_935fed87757d_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_935fed87757d_33 x :=
  witness _ _
example : tests check_935fed87757d_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第三十八条（节选）　县级以上人民政府教育、人力资源和社会保障部门应当建立和完善新能源汽车产业的人才培养、引进、使用、激励和保障制度，加快新能源汽车领域人才队伍建设，畅通引进绿色通道。
县级以上职责
-/
def check_935fed87757d_38 : Rule := ⟨.countyUp, "县级以上人民政府教育、人力资源和社会保障部门", "建立和完善新能源汽车产业的人才培养、引进、使用、激励和保障制度，加快新能源汽车领域人才队伍建设，畅通引进绿色通道", false⟩
theorem rule_935fed87757d_38 (xs : List Entry) :
    review check_935fed87757d_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_935fed87757d_38 x :=
  witness _ _
example : tests check_935fed87757d_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第十八条（节选）　县级以上人民政府旅游主管部门应当会同交通运输、住房城乡建设等部门，督促公路和城市道路的投资、建设、经营主体，按照国家和本省相关规定，在通往景区的公路、城市道路设置旅游指示标识。
县级以上职责
-/
def check_950f5ebbbdd9_18 : Rule := ⟨.countyUp, "县级以上人民政府旅游主管部门", "会同交通运输、住房城乡建设等部门，督促公路和城市道路的投资、建设、经营主体，按照国家和本省相关规定，在通往景区的公路、城市道路设置旅游指示标识", false⟩
theorem rule_950f5ebbbdd9_18 (xs : List Entry) :
    review check_950f5ebbbdd9_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_950f5ebbbdd9_18 x :=
  witness _ _
example : tests check_950f5ebbbdd9_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第三十条（节选）　县级以上人民政府教育、旅游等部门应当鼓励和支持学校组织中小学生开展研学旅行活动。
县级以上职责
-/
def check_950f5ebbbdd9_30 : Rule := ⟨.countyUp, "县级以上人民政府教育、旅游等部门", "鼓励和支持学校组织中小学生开展研学旅行活动", false⟩
theorem rule_950f5ebbbdd9_30 (xs : List Entry) :
    review check_950f5ebbbdd9_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_950f5ebbbdd9_30 x :=
  witness _ _
example : tests check_950f5ebbbdd9_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第五十条（节选）　县级以上人民政府应当依法将旅游应急管理纳入政府应急管理体系，制定应急预案，建立旅游突发事件应对机制。
县级以上职责
-/
def check_950f5ebbbdd9_50 : Rule := ⟨.countyUp, "县级以上人民政府", "依法将旅游应急管理纳入政府应急管理体系，制定应急预案，建立旅游突发事件应对机制", false⟩
theorem rule_950f5ebbbdd9_50 (xs : List Entry) :
    review check_950f5ebbbdd9_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_950f5ebbbdd9_50 x :=
  witness _ _
example : tests check_950f5ebbbdd9_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第二十四条（节选）　任何单位或者个人不得为非法设置、使用无线电台（站）提供设备、场所、电源等便利条件。
普遍禁止
-/
def check_679c8df46a00_24 : Rule := ⟨.publicActors, "任何单位或者个人", "为非法设置、使用无线电台（站）提供设备、场所、电源等便利条件", true⟩
theorem rule_679c8df46a00_24 (xs : List Entry) :
    review check_679c8df46a00_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_679c8df46a00_24 x :=
  witness _ _
example : tests check_679c8df46a00_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第二十五条（节选）　居民委员会、村民委员会应当设置专人专岗负责未成年人保护工作，协助政府有关部门宣传未成年人保护方面的法律法规，指导、帮助和监督未成年人的父母或者其他监护人依法履行监护职责。
村居委员会职责
-/
def check_c64f875be52e_25 : Rule := ⟨.committees, "居民委员会、村民委员会", "设置专人专岗负责未成年人保护工作，协助政府有关部门宣传未成年人保护方面的法律法规，指导、帮助和监督未成年人的父母或者其他监护人依法履行监护职责", false⟩
theorem rule_c64f875be52e_25 (xs : List Entry) :
    review check_c64f875be52e_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c64f875be52e_25 x :=
  witness _ _
example : tests check_c64f875be52e_25 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第三十二条（节选）　任何组织或者个人不得非法披露未成年人的个人隐私。
普遍禁止
-/
def check_c64f875be52e_32 : Rule := ⟨.publicActors, "任何组织或者个人", "非法披露未成年人的个人隐私", true⟩
theorem rule_c64f875be52e_32 (xs : List Entry) :
    review check_c64f875be52e_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c64f875be52e_32 x :=
  witness _ _
example : tests check_c64f875be52e_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第四十条（节选）　县级以上人民政府承担未成年人保护协调机制具体工作的职能部门应当明确相关内设机构或者专门人员，负责承担未成年人保护工作。
县级以上职责
-/
def check_c64f875be52e_40 : Rule := ⟨.countyUp, "县级以上人民政府承担未成年人保护协调机制具体工作的职能部门", "明确相关内设机构或者专门人员，负责承担未成年人保护工作", false⟩
theorem rule_c64f875be52e_40 (xs : List Entry) :
    review check_c64f875be52e_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c64f875be52e_40 x :=
  witness _ _
example : tests check_c64f875be52e_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第五十九条（节选）　各级人民政府应当保障特殊教育学校的办学条件，鼓励和支持社会力量举办特殊教育学校。
各级职责
-/
def check_c64f875be52e_59 : Rule := ⟨.localLevels, "各级人民政府", "保障特殊教育学校的办学条件，鼓励和支持社会力量举办特殊教育学校", false⟩
theorem rule_c64f875be52e_59 (xs : List Entry) :
    review check_c64f875be52e_59 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c64f875be52e_59 x :=
  witness _ _
example : tests check_c64f875be52e_59 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8becd8620f85
原文节选
第十条（节选）　县级以上人民政府机关事务、发展改革、财政部门应当会同有关部门，结合人员编制、业务需要等，编制本级机关办公用房配置保障规划，优化办公用房布局，完善配套附属设施。
县级以上职责
-/
def check_2aa9dca3357f_10 : Rule := ⟨.countyUp, "县级以上人民政府机关事务、发展改革、财政部门", "会同有关部门，结合人员编制、业务需要等，编制本级机关办公用房配置保障规划，优化办公用房布局，完善配套附属设施", false⟩
theorem rule_2aa9dca3357f_10 (xs : List Entry) :
    review check_2aa9dca3357f_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2aa9dca3357f_10 x :=
  witness _ _
example : tests check_2aa9dca3357f_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8becd8620f85
原文节选
第二十一条（节选）　县级以上人民政府机关事务管理部门应当推行公务用车统一调度使用，提升公务用车使用效益。
县级以上职责
-/
def check_2aa9dca3357f_21 : Rule := ⟨.countyUp, "县级以上人民政府机关事务管理部门", "推行公务用车统一调度使用，提升公务用车使用效益", false⟩
theorem rule_2aa9dca3357f_21 (xs : List Entry) :
    review check_2aa9dca3357f_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2aa9dca3357f_21 x :=
  witness _ _
example : tests check_2aa9dca3357f_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8becd8620f85
原文节选
第二十八条（节选）　县级以上人民政府机关事务管理部门或者其他承担相应职责的部门应当推行机关能源消耗定额管理，制定本级机关的能源消耗定额，利用数字化、智能化等方式加强能源消费监测统计和考核。
县级以上职责
-/
def check_2aa9dca3357f_28 : Rule := ⟨.countyUp, "县级以上人民政府机关事务管理部门或者其他承担相应职责的部门", "推行机关能源消耗定额管理，制定本级机关的能源消耗定额，利用数字化、智能化等方式加强能源消费监测统计和考核", false⟩
theorem rule_2aa9dca3357f_28 (xs : List Entry) :
    review check_2aa9dca3357f_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2aa9dca3357f_28 x :=
  witness _ _
example : tests check_2aa9dca3357f_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b394db24272
原文节选
第四条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_c9e3feb27a86_4 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_c9e3feb27a86_4 (xs : List Entry) :
    review check_c9e3feb27a86_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c9e3feb27a86_4 x :=
  witness _ _
example : tests check_c9e3feb27a86_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省林长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28049322642
原文节选
第十四条（节选）　任何单位和个人不得擅自移动或者损坏林长公示牌。
普遍禁止
-/
def check_9cdf638a6ef6_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者损坏林长公示牌", true⟩
theorem rule_9cdf638a6ef6_14 (xs : List Entry) :
    review check_9cdf638a6ef6_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9cdf638a6ef6_14 x :=
  witness _ _
example : tests check_9cdf638a6ef6_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第五条（节选）　县级以上人民政府其他有关部门应当按照各自职责，依法做好森林公园有关管理工作。
县级以上职责
-/
def check_e7ee7db05ead_5 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，依法做好森林公园有关管理工作", false⟩
theorem rule_e7ee7db05ead_5 (xs : List Entry) :
    review check_e7ee7db05ead_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7ee7db05ead_5 x :=
  witness _ _
example : tests check_e7ee7db05ead_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第二十一条（节选）　县级以上人民政府林业行政主管部门应当对森林公园管理机构保护森林风景资源的情况进行监督检查。
县级以上职责
-/
def check_e7ee7db05ead_21 : Rule := ⟨.countyUp, "县级以上人民政府林业行政主管部门", "对森林公园管理机构保护森林风景资源的情况进行监督检查", false⟩
theorem rule_e7ee7db05ead_21 (xs : List Entry) :
    review check_e7ee7db05ead_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7ee7db05ead_21 x :=
  witness _ _
example : tests check_e7ee7db05ead_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第四条（节选）　县级以上人民政府有关部门应当按照各自职责，做好残疾人保障工作。
县级以上职责
-/
def check_37b92f9c4313_4 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照各自职责，做好残疾人保障工作", false⟩
theorem rule_37b92f9c4313_4 (xs : List Entry) :
    review check_37b92f9c4313_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_37b92f9c4313_4 x :=
  witness _ _
example : tests check_37b92f9c4313_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第二十七条（节选）　各级人民政府和有关部门应当多渠道筹集资金，组织和扶持农村残疾人从事力所能及的生产劳动，并在生产服务、技术指导、农用物资供应、农副产品收购和信贷等方面给予帮助。
各级职责
-/
def check_37b92f9c4313_27 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "多渠道筹集资金，组织和扶持农村残疾人从事力所能及的生产劳动，并在生产服务、技术指导、农用物资供应、农副产品收购和信贷等方面给予帮助", false⟩
theorem rule_37b92f9c4313_27 (xs : List Entry) :
    review check_37b92f9c4313_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_37b92f9c4313_27 x :=
  witness _ _
example : tests check_37b92f9c4313_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第四十三条（节选）　各级人民政府和有关部门应当按照国家无障碍设施工程建设规定，逐步推进已建成设施的改造，优先推进与残疾人日常生活、工作密切相关的公共服务设施以及残疾人居家环境的无障碍改造。
各级职责
-/
def check_37b92f9c4313_43 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "按照国家无障碍设施工程建设规定，逐步推进已建成设施的改造，优先推进与残疾人日常生活、工作密切相关的公共服务设施以及残疾人居家环境的无障碍改造", false⟩
theorem rule_37b92f9c4313_43 (xs : List Entry) :
    review check_37b92f9c4313_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_37b92f9c4313_43 x :=
  witness _ _
example : tests check_37b92f9c4313_43 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第十二条（节选）　任何单位和个人不得擅自变更公民的民族成分。
普遍禁止
-/
def check_0c2e78fc951c_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自变更公民的民族成分", true⟩
theorem rule_0c2e78fc951c_12 (xs : List Entry) :
    review check_0c2e78fc951c_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c2e78fc951c_12 x :=
  witness _ _
example : tests check_0c2e78fc951c_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第十九条（节选）　县级以上人民政府及其有关部门应当采取措施，鼓励教师到民族学校任教，加强民族学校教师的培训，优先培养民族学校师资力量，适当提高民族学校教师的中高级专业技术岗位结构比例。
县级以上职责
-/
def check_0c2e78fc951c_19 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "采取措施，鼓励教师到民族学校任教，加强民族学校教师的培训，优先培养民族学校师资力量，适当提高民族学校教师的中高级专业技术岗位结构比例", false⟩
theorem rule_0c2e78fc951c_19 (xs : List Entry) :
    review check_0c2e78fc951c_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c2e78fc951c_19 x :=
  witness _ _
example : tests check_0c2e78fc951c_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门应当在资金、技术、人员培训等方面对少数民族聚居地区人口和计划生育工作给予重点支持。
县级以上职责
-/
def check_0c2e78fc951c_27 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "在资金、技术、人员培训等方面对少数民族聚居地区人口和计划生育工作给予重点支持", false⟩
theorem rule_0c2e78fc951c_27 (xs : List Entry) :
    review check_0c2e78fc951c_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c2e78fc951c_27 x :=
  witness _ _
example : tests check_0c2e78fc951c_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第二十九条（节选）　任何单位和个人都应当尊重少数民族风俗习惯。
普遍义务
-/
def check_0c2e78fc951c_29 : Rule := ⟨.publicActors, "任何单位和个人都", "尊重少数民族风俗习惯", false⟩
theorem rule_0c2e78fc951c_29 (xs : List Entry) :
    review check_0c2e78fc951c_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c2e78fc951c_29 x :=
  witness _ _
example : tests check_0c2e78fc951c_29 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第十四条（节选）　县级以上人民政府有关部门应当为开发利用气候资源项目的立项、用地、基础设施建设方面提供支持。
县级以上职责
-/
def check_5c471251fbd6_14 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "为开发利用气候资源项目的立项、用地、基础设施建设方面提供支持", false⟩
theorem rule_5c471251fbd6_14 (xs : List Entry) :
    review check_5c471251fbd6_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5c471251fbd6_14 x :=
  witness _ _
example : tests check_5c471251fbd6_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第三条（节选）　县级以上人民政府应当将水文事业纳入本级国民经济和社会发展规划，所需经费纳入本级财政预算，保障水文工作的正常开展，充分发挥水文工作在政府决策、经济社会发展和社会公众服务中的作用。
县级以上职责
-/
def check_bca1ff00ceb9_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将水文事业纳入本级国民经济和社会发展规划，所需经费纳入本级财政预算，保障水文工作的正常开展，充分发挥水文工作在政府决策、经济社会发展和社会公众服务中的作用", false⟩
theorem rule_bca1ff00ceb9_3 (xs : List Entry) :
    review check_bca1ff00ceb9_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bca1ff00ceb9_3 x :=
  witness _ _
example : tests check_bca1ff00ceb9_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第二十条（节选）　任何单位和个人不得挤占、干扰或者破坏水文机构使用的无线电频率和有线通信线路。
普遍禁止
-/
def check_bca1ff00ceb9_20 : Rule := ⟨.publicActors, "任何单位和个人", "挤占、干扰或者破坏水文机构使用的无线电频率和有线通信线路", true⟩
theorem rule_bca1ff00ceb9_20 (xs : List Entry) :
    review check_bca1ff00ceb9_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bca1ff00ceb9_20 x :=
  witness _ _
example : tests check_bca1ff00ceb9_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第三条（节选）　县级以上人民政府应当将货运车辆超限超载治理工作纳入本级政府年度工作目标考核，建立健全治理工作协调机构，将治理工作经费纳入财政预算。
县级以上职责
-/
def check_63873c4e4175_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将货运车辆超限超载治理工作纳入本级政府年度工作目标考核，建立健全治理工作协调机构，将治理工作经费纳入财政预算", false⟩
theorem rule_63873c4e4175_3 (xs : List Entry) :
    review check_63873c4e4175_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_63873c4e4175_3 x :=
  witness _ _
example : tests check_63873c4e4175_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第二十条（节选）　县级以上人民政府公安、民政、卫生和计划生育、人力资源和社会保障等部门应当按照各自的职责，加强对城乡居民的法治宣传教育，提高其守法意识和维权能力。
县级以上职责
-/
def check_2c3c4f340eb3_20 : Rule := ⟨.countyUp, "县级以上人民政府公安、民政、卫生和计划生育、人力资源和社会保障等部门", "按照各自的职责，加强对城乡居民的法治宣传教育，提高其守法意识和维权能力", false⟩
theorem rule_2c3c4f340eb3_20 (xs : List Entry) :
    review check_2c3c4f340eb3_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c3c4f340eb3_20 x :=
  witness _ _
example : tests check_2c3c4f340eb3_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第二十一条（节选）　县级以上人民政府文化、新闻出版、广播电视等部门应当加强法治文化建设，推进法治文化教育基地和阵地建设，指导法治宣传教育题材文学艺术作品的创作、出版、演出、播映工作，组织开展多种形式的法治宣传教育活动。
县级以上职责
-/
def check_2c3c4f340eb3_21 : Rule := ⟨.countyUp, "县级以上人民政府文化、新闻出版、广播电视等部门", "加强法治文化建设，推进法治文化教育基地和阵地建设，指导法治宣传教育题材文学艺术作品的创作、出版、演出、播映工作，组织开展多种形式的法治宣传教育活动", false⟩
theorem rule_2c3c4f340eb3_21 (xs : List Entry) :
    review check_2c3c4f340eb3_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c3c4f340eb3_21 x :=
  witness _ _
example : tests check_2c3c4f340eb3_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第二十五条（节选）　村民委员会、居民委员会应当确定人员做好法治宣传教育工作。
村居委员会职责
-/
def check_2c3c4f340eb3_25 : Rule := ⟨.committees, "村民委员会、居民委员会", "确定人员做好法治宣传教育工作", false⟩
theorem rule_2c3c4f340eb3_25 (xs : List Entry) :
    review check_2c3c4f340eb3_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2c3c4f340eb3_25 x :=
  witness _ _
example : tests check_2c3c4f340eb3_25 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第九条（节选）　乡镇人民政府、街道办事处应当做好本辖区内的测量标志保护工作。
乡镇和街道职责
-/
def check_90df118e1e40_9 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内的测量标志保护工作", false⟩
theorem rule_90df118e1e40_9 (xs : List Entry) :
    review check_90df118e1e40_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_90df118e1e40_9 x :=
  witness _ _
example : tests check_90df118e1e40_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第二十一条（节选）　县级以上人民政府自然资源主管部门应当建立测绘成果质量监督检查制度，加强对测绘成果质量的监督管理。
县级以上职责
-/
def check_90df118e1e40_21 : Rule := ⟨.countyUp, "县级以上人民政府自然资源主管部门", "建立测绘成果质量监督检查制度，加强对测绘成果质量的监督管理", false⟩
theorem rule_90df118e1e40_21 (xs : List Entry) :
    review check_90df118e1e40_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_90df118e1e40_21 x :=
  witness _ _
example : tests check_90df118e1e40_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第三条（节选）　各级人民政府应当把消防工作纳入国民经济和社会发展规划、计划，将消防业务经费列入本级财政预算，加强消防基础设施、设备建设，提高消防科技水平，保障消防工作与经济社会发展相适应。
各级职责
-/
def check_797aea3f5e44_3 : Rule := ⟨.localLevels, "各级人民政府", "把消防工作纳入国民经济和社会发展规划、计划，将消防业务经费列入本级财政预算，加强消防基础设施、设备建设，提高消防科技水平，保障消防工作与经济社会发展相适应", false⟩
theorem rule_797aea3f5e44_3 (xs : List Entry) :
    review check_797aea3f5e44_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_797aea3f5e44_3 x :=
  witness _ _
example : tests check_797aea3f5e44_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第三十条（节选）　村（居）民委员会应当协助人民政府以及有关部门开展安全用火用电、火灾预防、初起火灾扑救、逃生自救等消防安全常识的宣传活动。
村居委员会职责
-/
def check_797aea3f5e44_30 : Rule := ⟨.committees, "村（居）民委员会", "协助人民政府以及有关部门开展安全用火用电、火灾预防、初起火灾扑救、逃生自救等消防安全常识的宣传活动", false⟩
theorem rule_797aea3f5e44_30 (xs : List Entry) :
    review check_797aea3f5e44_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_797aea3f5e44_30 x :=
  witness _ _
example : tests check_797aea3f5e44_30 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第六十九条（节选）　县级以上人民政府市场监督管理部门、消防救援机构应当按照各自职责加强对消防产品的监督检查，建立信息通报制度和联合执法机制，向社会公布监督检查结果。
县级以上职责
-/
def check_797aea3f5e44_69 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理部门、消防救援机构", "按照各自职责加强对消防产品的监督检查，建立信息通报制度和联合执法机制，向社会公布监督检查结果", false⟩
theorem rule_797aea3f5e44_69 (xs : List Entry) :
    review check_797aea3f5e44_69 xs = .conflict ↔ ∃ x ∈ xs, contrary check_797aea3f5e44_69 x :=
  witness _ _
example : tests check_797aea3f5e44_69 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第十一条（节选）　任何单位和个人不得违反湖泊保护规划从事养殖、种植、城乡建设、房地产和旅游资源开发利用等活动。
普遍禁止
-/
def check_859254ef0180_11 : Rule := ⟨.publicActors, "任何单位和个人", "违反湖泊保护规划从事养殖、种植、城乡建设、房地产和旅游资源开发利用等活动", true⟩
theorem rule_859254ef0180_11 (xs : List Entry) :
    review check_859254ef0180_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_859254ef0180_11 x :=
  witness _ _
example : tests check_859254ef0180_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当确定人员，负责本辖区的爱国卫生工作。
乡镇和街道职责
-/
def check_e5f7a5454c9e_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "确定人员，负责本辖区的爱国卫生工作", false⟩
theorem rule_e5f7a5454c9e_5 (xs : List Entry) :
    review check_e5f7a5454c9e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5f7a5454c9e_5 x :=
  witness _ _
example : tests check_e5f7a5454c9e_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第七条（节选）　居（村）民委员会应当指导和协助设立业主大会和选举业主委员会，协助指导和监督业主大会和业主委员会依法履行职责，协助调解物业纠纷，协助街道办事处（乡镇人民政府）做好物业管理其他相关工作。
村居委员会职责
-/
def check_4e5abe519af4_7 : Rule := ⟨.committees, "居（村）民委员会", "指导和协助设立业主大会和选举业主委员会，协助指导和监督业主大会和业主委员会依法履行职责，协助调解物业纠纷，协助街道办事处（乡镇人民政府）做好物业管理其他相关工作", false⟩
theorem rule_4e5abe519af4_7 (xs : List Entry) :
    review check_4e5abe519af4_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4e5abe519af4_7 x :=
  witness _ _
example : tests check_4e5abe519af4_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第一百条（节选）　县级以上人民政府应当有计划地推进城市危险住房处置工作，消除住房使用安全隐患，保障人民群众生命财产安全。
县级以上职责
-/
def check_4e5abe519af4_100 : Rule := ⟨.countyUp, "县级以上人民政府", "有计划地推进城市危险住房处置工作，消除住房使用安全隐患，保障人民群众生命财产安全", false⟩
theorem rule_4e5abe519af4_100 (xs : List Entry) :
    review check_4e5abe519af4_100 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4e5abe519af4_100 x :=
  witness _ _
example : tests check_4e5abe519af4_100 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第四条（节选）　各级人民政府应当对本行政区域的环境质量负责。
各级职责
-/
def check_9818ce7a0287_4 : Rule := ⟨.localLevels, "各级人民政府", "对本行政区域的环境质量负责", false⟩
theorem rule_9818ce7a0287_4 (xs : List Entry) :
    review check_9818ce7a0287_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9818ce7a0287_4 x :=
  witness _ _
example : tests check_9818ce7a0287_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第六条（节选）　村（居）民委员会应当协助当地人民政府及有关部门开展环境保护工作，督促、引导村（居）民参与环境保护活动。
村居委员会职责
-/
def check_9818ce7a0287_6 : Rule := ⟨.committees, "村（居）民委员会", "协助当地人民政府及有关部门开展环境保护工作，督促、引导村（居）民参与环境保护活动", false⟩
theorem rule_9818ce7a0287_6 (xs : List Entry) :
    review check_9818ce7a0287_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9818ce7a0287_6 x :=
  witness _ _
example : tests check_9818ce7a0287_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第九条（节选）　各级人民政府及其生态环境、科技、文化和旅游、卫生健康、新闻广播电视出版等有关部门应当组织开展环境保护宣传教育。
各级职责
-/
def check_9818ce7a0287_9 : Rule := ⟨.localLevels, "各级人民政府及其生态环境、科技、文化和旅游、卫生健康、新闻广播电视出版等有关部门", "组织开展环境保护宣传教育", false⟩
theorem rule_9818ce7a0287_9 (xs : List Entry) :
    review check_9818ce7a0287_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9818ce7a0287_9 x :=
  witness _ _
example : tests check_9818ce7a0287_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第十九条（节选）　县级以上人民政府应当将环境保护目标完成情况纳入对本级人民政府负有环境保护监督管理职责的部门及其负责人和下级人民政府及其负责人的考核内容，作为对其考核评价的重要依据。
县级以上职责
-/
def check_9818ce7a0287_19 : Rule := ⟨.countyUp, "县级以上人民政府", "将环境保护目标完成情况纳入对本级人民政府负有环境保护监督管理职责的部门及其负责人和下级人民政府及其负责人的考核内容，作为对其考核评价的重要依据", false⟩
theorem rule_9818ce7a0287_19 (xs : List Entry) :
    review check_9818ce7a0287_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9818ce7a0287_19 x :=
  witness _ _
example : tests check_9818ce7a0287_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第二十二条（节选）　县级以上人民政府应当加强自然保护区的保护和管理。
县级以上职责
-/
def check_9818ce7a0287_22 : Rule := ⟨.countyUp, "县级以上人民政府", "加强自然保护区的保护和管理", false⟩
theorem rule_9818ce7a0287_22 (xs : List Entry) :
    review check_9818ce7a0287_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9818ce7a0287_22 x :=
  witness _ _
example : tests check_9818ce7a0287_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第二十四条（节选）　县级以上人民政府应当加强生态保护红线网络监测监管能力建设，提高生态保护红线执法监督水平。
县级以上职责
-/
def check_9818ce7a0287_24 : Rule := ⟨.countyUp, "县级以上人民政府", "加强生态保护红线网络监测监管能力建设，提高生态保护红线执法监督水平", false⟩
theorem rule_9818ce7a0287_24 (xs : List Entry) :
    review check_9818ce7a0287_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9818ce7a0287_24 x :=
  witness _ _
example : tests check_9818ce7a0287_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第二十九条（节选）　乡镇人民政府、街道办事处应当做好本行政区域内的饮用水水源环境保护工作，配合生态环境、水行政、卫生健康等部门加强对农村饮用水水源地的水质、水量及卫生监测，采取措施，保障农村居民饮用水安全。
乡镇和街道职责
-/
def check_9818ce7a0287_29 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本行政区域内的饮用水水源环境保护工作，配合生态环境、水行政、卫生健康等部门加强对农村饮用水水源地的水质、水量及卫生监测，采取措施，保障农村居民饮用水安全", false⟩
theorem rule_9818ce7a0287_29 (xs : List Entry) :
    review check_9818ce7a0287_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9818ce7a0287_29 x :=
  witness _ _
example : tests check_9818ce7a0287_29 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第二十一条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_10eb88f5813f_21 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_10eb88f5813f_21 (xs : List Entry) :
    review check_10eb88f5813f_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_10eb88f5813f_21 x :=
  witness _ _
example : tests check_10eb88f5813f_21 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第三条（节选）　任何单位和个人不得危害电力设施安全或者非法侵占、使用电能。
普遍禁止
-/
def check_d623e5a040e0_3 : Rule := ⟨.publicActors, "任何单位和个人", "危害电力设施安全或者非法侵占、使用电能", true⟩
theorem rule_d623e5a040e0_3 (xs : List Entry) :
    review check_d623e5a040e0_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d623e5a040e0_3 x :=
  witness _ _
example : tests check_d623e5a040e0_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第五条（节选）　县级以上人民政府公安、规划、工商、质监、水利、林业、国土资源、安全监管等部门应当按照各自职责，做好电力设施和电能保护的有关工作。
县级以上职责
-/
def check_d623e5a040e0_5 : Rule := ⟨.countyUp, "县级以上人民政府公安、规划、工商、质监、水利、林业、国土资源、安全监管等部门", "按照各自职责，做好电力设施和电能保护的有关工作", false⟩
theorem rule_d623e5a040e0_5 (xs : List Entry) :
    review check_d623e5a040e0_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d623e5a040e0_5 x :=
  witness _ _
example : tests check_d623e5a040e0_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第八条（节选）　任何单位和个人不得破坏和擅自移动电力设施保护标志。
普遍禁止
-/
def check_d623e5a040e0_8 : Rule := ⟨.publicActors, "任何单位和个人", "破坏和擅自移动电力设施保护标志", true⟩
theorem rule_d623e5a040e0_8 (xs : List Entry) :
    review check_d623e5a040e0_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d623e5a040e0_8 x :=
  witness _ _
example : tests check_d623e5a040e0_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第九条（节选）　任何单位和个人不得阻碍或者故意延误电力企业对电力设施进行抢修。
普遍禁止
-/
def check_d623e5a040e0_9 : Rule := ⟨.publicActors, "任何单位和个人", "阻碍或者故意延误电力企业对电力设施进行抢修", true⟩
theorem rule_d623e5a040e0_9 (xs : List Entry) :
    review check_d623e5a040e0_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d623e5a040e0_9 x :=
  witness _ _
example : tests check_d623e5a040e0_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第十一条（节选）　任何单位和个人不得非法生产、销售和使用。
普遍禁止
-/
def check_5bf7acbd44e9_11 : Rule := ⟨.publicActors, "任何单位和个人", "非法生产、销售和使用", true⟩
theorem rule_5bf7acbd44e9_11 (xs : List Entry) :
    review check_5bf7acbd44e9_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5bf7acbd44e9_11 x :=
  witness _ _
example : tests check_5bf7acbd44e9_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第二十七条（节选）　县级以上人民政府农业农村、市场监督管理等行政管理部门应当加强执法队伍建设，提高执法人员素质和执法水平。
县级以上职责
-/
def check_5bf7acbd44e9_27 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、市场监督管理等行政管理部门", "加强执法队伍建设，提高执法人员素质和执法水平", false⟩
theorem rule_5bf7acbd44e9_27 (xs : List Entry) :
    review check_5bf7acbd44e9_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5bf7acbd44e9_27 x :=
  witness _ _
example : tests check_5bf7acbd44e9_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第十四条（节选）　县级以上人民政府市场监督管理（知识产权）、人力资源社会保障等部门应当指导企业、高等学校、科研机构等根据自身行业和技术特点，建立健全商业秘密保护管理制度。
县级以上职责
-/
def check_ba9d82092c0d_14 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理（知识产权）、人力资源社会保障等部门", "指导企业、高等学校、科研机构等根据自身行业和技术特点，建立健全商业秘密保护管理制度", false⟩
theorem rule_ba9d82092c0d_14 (xs : List Entry) :
    review check_ba9d82092c0d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba9d82092c0d_14 x :=
  witness _ _
example : tests check_ba9d82092c0d_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第十五条（节选）　县级以上人民政府及其农业农村、林业主管部门应当鼓励和支持植物新品种培育和成果转化，支持申请植物新品种权。
县级以上职责
-/
def check_ba9d82092c0d_15 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、林业主管部门", "鼓励和支持植物新品种培育和成果转化，支持申请植物新品种权", false⟩
theorem rule_ba9d82092c0d_15 (xs : List Entry) :
    review check_ba9d82092c0d_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba9d82092c0d_15 x :=
  witness _ _
example : tests check_ba9d82092c0d_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第七条（节选）　各级人民政府应当保障投资者的合法权益。
各级职责
-/
def check_a5e857bb1b65_7 : Rule := ⟨.localLevels, "各级人民政府", "保障投资者的合法权益", false⟩
theorem rule_a5e857bb1b65_7 (xs : List Entry) :
    review check_a5e857bb1b65_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a5e857bb1b65_7 x :=
  witness _ _
example : tests check_a5e857bb1b65_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第三十八条（节选）　乡镇人民政府、街道办事处应当在社区戒毒人员报到后及时与其签订社区戒毒协议。
乡镇和街道职责
-/
def check_5438c35b5889_38 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在社区戒毒人员报到后及时与其签订社区戒毒协议", false⟩
theorem rule_5438c35b5889_38 (xs : List Entry) :
    review check_5438c35b5889_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5438c35b5889_38 x :=
  witness _ _
example : tests check_5438c35b5889_38 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第四十六条（节选）　乡镇人民政府、街道办事处应当根据社区戒毒、社区康复工作需要配备戒毒工作专职人员。
乡镇和街道职责
-/
def check_5438c35b5889_46 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据社区戒毒、社区康复工作需要配备戒毒工作专职人员", false⟩
theorem rule_5438c35b5889_46 (xs : List Entry) :
    review check_5438c35b5889_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5438c35b5889_46 x :=
  witness _ _
example : tests check_5438c35b5889_46 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第五条（节选）　各级人民政府应当发展科普事业，支持社会力量兴办科普事业，扶持贫困地区的科普工作，鼓励科普资源共享，促进科普工作交流和合作。
各级职责
-/
def check_253f3f6f4997_5 : Rule := ⟨.localLevels, "各级人民政府", "发展科普事业，支持社会力量兴办科普事业，扶持贫困地区的科普工作，鼓励科普资源共享，促进科普工作交流和合作", false⟩
theorem rule_253f3f6f4997_5 (xs : List Entry) :
    review check_253f3f6f4997_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_253f3f6f4997_5 x :=
  witness _ _
example : tests check_253f3f6f4997_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第六条（节选）　任何单位和个人不得以科普为名从事危害国家安全、有损社会公共利益和他人合法权益的活动。
普遍禁止
-/
def check_253f3f6f4997_6 : Rule := ⟨.publicActors, "任何单位和个人", "以科普为名从事危害国家安全、有损社会公共利益和他人合法权益的活动", true⟩
theorem rule_253f3f6f4997_6 (xs : List Entry) :
    review check_253f3f6f4997_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_253f3f6f4997_6 x :=
  witness _ _
example : tests check_253f3f6f4997_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第十条（节选）　县级以上人民政府及其有关部门应当建立突发事件应对工作专业人才库，成立应急专家组。
县级以上职责
-/
def check_afac3910cb48_10 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "建立突发事件应对工作专业人才库，成立应急专家组", false⟩
theorem rule_afac3910cb48_10 (xs : List Entry) :
    review check_afac3910cb48_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_afac3910cb48_10 x :=
  witness _ _
example : tests check_afac3910cb48_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第二十一条（节选）　县级以上人民政府应当利用广播、电视、报刊、互联网、短信、电子显示屏、人防警报器、宣传车等多种渠道发布预警信息。
县级以上职责
-/
def check_afac3910cb48_21 : Rule := ⟨.countyUp, "县级以上人民政府", "利用广播、电视、报刊、互联网、短信、电子显示屏、人防警报器、宣传车等多种渠道发布预警信息", false⟩
theorem rule_afac3910cb48_21 (xs : List Entry) :
    review check_afac3910cb48_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_afac3910cb48_21 x :=
  witness _ _
example : tests check_afac3910cb48_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第十二条（节选）　任何单位和个人不得擅自设置、移动、涂污、损毁纪念标识或者保护标识。
普遍禁止
-/
def check_e62c607305a7_12 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂污、损毁纪念标识或者保护标识", true⟩
theorem rule_e62c607305a7_12 (xs : List Entry) :
    review check_e62c607305a7_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e62c607305a7_12 x :=
  witness _ _
example : tests check_e62c607305a7_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第二十三条（节选）　县级以上人民政府应当制定政策，编制计划，推动既有民用建筑参照绿色建筑标准进行改造。
县级以上职责
-/
def check_f0a440e9a47d_23 : Rule := ⟨.countyUp, "县级以上人民政府", "制定政策，编制计划，推动既有民用建筑参照绿色建筑标准进行改造", false⟩
theorem rule_f0a440e9a47d_23 (xs : List Entry) :
    review check_f0a440e9a47d_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0a440e9a47d_23 x :=
  witness _ _
example : tests check_f0a440e9a47d_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第二十七条（节选）　县级以上人民政府科技部门应当将绿色建筑关键技术的研发列入科技研发的重点领域，促进绿色建筑科技成果转化，支持绿色建筑公共技术服务平台和研发机构建设。
县级以上职责
-/
def check_f0a440e9a47d_27 : Rule := ⟨.countyUp, "县级以上人民政府科技部门", "将绿色建筑关键技术的研发列入科技研发的重点领域，促进绿色建筑科技成果转化，支持绿色建筑公共技术服务平台和研发机构建设", false⟩
theorem rule_f0a440e9a47d_27 (xs : List Entry) :
    review check_f0a440e9a47d_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0a440e9a47d_27 x :=
  witness _ _
example : tests check_f0a440e9a47d_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第三十四条（节选）　县级以上人民政府住房城乡建设主管部门应当采取措施，鼓励和支持绿色建筑参加绿色建筑创新奖等奖项评选。
县级以上职责
-/
def check_f0a440e9a47d_34 : Rule := ⟨.countyUp, "县级以上人民政府住房城乡建设主管部门", "采取措施，鼓励和支持绿色建筑参加绿色建筑创新奖等奖项评选", false⟩
theorem rule_f0a440e9a47d_34 (xs : List Entry) :
    review check_f0a440e9a47d_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f0a440e9a47d_34 x :=
  witness _ _
example : tests check_f0a440e9a47d_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照各自职责协助做好本辖区内的节能监督管理工作。
乡镇和街道职责
-/
def check_2b082d3eb167_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照各自职责协助做好本辖区内的节能监督管理工作", false⟩
theorem rule_2b082d3eb167_5 (xs : List Entry) :
    review check_2b082d3eb167_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2b082d3eb167_5 x :=
  witness _ _
example : tests check_2b082d3eb167_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第十八条（节选）　县级以上人民政府应当根据国家有关淘汰用能产品、设备、生产工艺的目录和实施办法，淘汰落后的耗能过高的用能产品、设备和生产工艺。
县级以上职责
-/
def check_2b082d3eb167_18 : Rule := ⟨.countyUp, "县级以上人民政府", "根据国家有关淘汰用能产品、设备、生产工艺的目录和实施办法，淘汰落后的耗能过高的用能产品、设备和生产工艺", false⟩
theorem rule_2b082d3eb167_18 (xs : List Entry) :
    review check_2b082d3eb167_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2b082d3eb167_18 x :=
  witness _ _
example : tests check_2b082d3eb167_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第八条（节选）　各级人民政府应当自规范性文件发布之日起15日内将其制定的规范性文件报上一级人民政府备案。
各级职责
-/
def check_8caffbd33df9_8 : Rule := ⟨.localLevels, "各级人民政府", "自规范性文件发布之日起15日内将其制定的规范性文件报上一级人民政府备案", false⟩
theorem rule_8caffbd33df9_8 (xs : List Entry) :
    review check_8caffbd33df9_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8caffbd33df9_8 x :=
  witness _ _
example : tests check_8caffbd33df9_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第十六条（节选）　任何单位和个人不得伪造、盗用、倒卖检定印、证。
普遍禁止
-/
def check_e8ba5ef856ed_16 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、盗用、倒卖检定印、证", true⟩
theorem rule_e8ba5ef856ed_16 (xs : List Entry) :
    review check_e8ba5ef856ed_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8ba5ef856ed_16 x :=
  witness _ _
example : tests check_e8ba5ef856ed_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第二十二条（节选）　任何单位和个人不得转让、出借或者与他人共用《制造计量器具许可证》或者《修理计量器具许可证》。
普遍禁止
-/
def check_e8ba5ef856ed_22 : Rule := ⟨.publicActors, "任何单位和个人", "转让、出借或者与他人共用《制造计量器具许可证》或者《修理计量器具许可证》", true⟩
theorem rule_e8ba5ef856ed_22 (xs : List Entry) :
    review check_e8ba5ef856ed_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e8ba5ef856ed_22 x :=
  witness _ _
example : tests check_e8ba5ef856ed_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c777f76b0e5f
原文节选
第十八条（节选）　县级以上人民政府有关部门应当依法加强对第三方机构质量服务活动的监督检查。
县级以上职责
-/
def check_9caecd392556_18 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "依法加强对第三方机构质量服务活动的监督检查", false⟩
theorem rule_9caecd392556_18 (xs : List Entry) :
    review check_9caecd392556_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9caecd392556_18 x :=
  witness _ _
example : tests check_9caecd392556_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第三条（节选）　任何单位和个人不得封锁或者垄断道路运输市场。
普遍禁止
-/
def check_36842c2a0965_3 : Rule := ⟨.publicActors, "任何单位和个人", "封锁或者垄断道路运输市场", true⟩
theorem rule_36842c2a0965_3 (xs : List Entry) :
    review check_36842c2a0965_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_36842c2a0965_3 x :=
  witness _ _
example : tests check_36842c2a0965_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第十三条（节选）　任何单位或者个人不得擅自发布地震预报信息。
普遍禁止
-/
def check_ef08af2fbc0a_13 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自发布地震预报信息", true⟩
theorem rule_ef08af2fbc0a_13 (xs : List Entry) :
    review check_ef08af2fbc0a_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ef08af2fbc0a_13 x :=
  witness _ _
example : tests check_ef08af2fbc0a_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第十九条（节选）　县级以上人民政府城乡规划、住房城乡建设部门应当将抗震设防作为城乡规划和村庄规划编制的重要内容。
县级以上职责
-/
def check_ef08af2fbc0a_19 : Rule := ⟨.countyUp, "县级以上人民政府城乡规划、住房城乡建设部门", "将抗震设防作为城乡规划和村庄规划编制的重要内容", false⟩
theorem rule_ef08af2fbc0a_19 (xs : List Entry) :
    review check_ef08af2fbc0a_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ef08af2fbc0a_19 x :=
  witness _ _
example : tests check_ef08af2fbc0a_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第二十四条（节选）　县级以上人民政府地震工作主管部门应当建立地震应急预案管理制度，加强对有关部门和单位地震应急预案制定工作的指导和检查。
县级以上职责
-/
def check_ef08af2fbc0a_24 : Rule := ⟨.countyUp, "县级以上人民政府地震工作主管部门", "建立地震应急预案管理制度，加强对有关部门和单位地震应急预案制定工作的指导和检查", false⟩
theorem rule_ef08af2fbc0a_24 (xs : List Entry) :
    review check_ef08af2fbc0a_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ef08af2fbc0a_24 x :=
  witness _ _
example : tests check_ef08af2fbc0a_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d2d17941
原文节选
第三十六条（节选）　县级以上人民政府卫生、食品药品监督、工商、质监、物价等有关部门应当加强对抗震救灾所需的食品、药品、建筑材料等物资的质量、价格的监督检查。
县级以上职责
-/
def check_ef08af2fbc0a_36 : Rule := ⟨.countyUp, "县级以上人民政府卫生、食品药品监督、工商、质监、物价等有关部门", "加强对抗震救灾所需的食品、药品、建筑材料等物资的质量、价格的监督检查", false⟩
theorem rule_ef08af2fbc0a_36 (xs : List Entry) :
    review check_ef08af2fbc0a_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ef08af2fbc0a_36 x :=
  witness _ _
example : tests check_ef08af2fbc0a_36 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第六条（节选）　县级以上人民政府劳动行政部门应当会同同级地方工会和企业方面代表建立协调劳动关系三方机制，研究解决有关集体合同制度实施中的重大问题。
县级以上职责
-/
def check_cd8f31594cfb_6 : Rule := ⟨.countyUp, "县级以上人民政府劳动行政部门", "会同同级地方工会和企业方面代表建立协调劳动关系三方机制，研究解决有关集体合同制度实施中的重大问题", false⟩
theorem rule_cd8f31594cfb_6 (xs : List Entry) :
    review check_cd8f31594cfb_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cd8f31594cfb_6 x :=
  witness _ _
example : tests check_cd8f31594cfb_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第四十二条（节选）　县级以上人民政府文化、财政、审计等部门应当加强对非物质文化遗产保护资金的管理和监督，保证资金专款专用。
县级以上职责
-/
def check_68013b865e6c_42 : Rule := ⟨.countyUp, "县级以上人民政府文化、财政、审计等部门", "加强对非物质文化遗产保护资金的管理和监督，保证资金专款专用", false⟩
theorem rule_68013b865e6c_42 (xs : List Entry) :
    review check_68013b865e6c_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_68013b865e6c_42 x :=
  witness _ _
example : tests check_68013b865e6c_42 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第十二条（节选）　县级以上人民政府财政、价格部门应当向社会公布非税收入项目目录及其依据、范围、对象、标准、期限和执收单位。
县级以上职责
-/
def check_375558b297a5_12 : Rule := ⟨.countyUp, "县级以上人民政府财政、价格部门", "向社会公布非税收入项目目录及其依据、范围、对象、标准、期限和执收单位", false⟩
theorem rule_375558b297a5_12 (xs : List Entry) :
    review check_375558b297a5_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_375558b297a5_12 x :=
  witness _ _
example : tests check_375558b297a5_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822176f63f6
原文节选
第十八条（节选）　县级以上人民政府财政部门应当按照国家财政专户管理规定，在代理机构设立非税收入汇缴结算账户，用于记录、归集、结算非税收入，汇缴结算账户纳入国库单一账户体系。
县级以上职责
-/
def check_375558b297a5_18 : Rule := ⟨.countyUp, "县级以上人民政府财政部门", "按照国家财政专户管理规定，在代理机构设立非税收入汇缴结算账户，用于记录、归集、结算非税收入，汇缴结算账户纳入国库单一账户体系", false⟩
theorem rule_375558b297a5_18 (xs : List Entry) :
    review check_375558b297a5_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_375558b297a5_18 x :=
  witness _ _
example : tests check_375558b297a5_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第二十八条（节选）　各级人民政府应当在下一年第一季度向本级人民代表大会报告上一年度本级总预算和本级预算执行情况。
各级职责
-/
def check_b59635758246_28 : Rule := ⟨.localLevels, "各级人民政府", "在下一年第一季度向本级人民代表大会报告上一年度本级总预算和本级预算执行情况", false⟩
theorem rule_b59635758246_28 (xs : List Entry) :
    review check_b59635758246_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b59635758246_28 x :=
  witness _ _
example : tests check_b59635758246_28 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当负责本辖区食品安全隐患排查、信息报告、宣传教育、协助执法等工作，确定食品安全管理员、宣传员，协助、配合食品安全监督管理等部门开展食品安全监督管理工作。
乡镇和街道职责
-/
def check_fc44524b33ec_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "负责本辖区食品安全隐患排查、信息报告、宣传教育、协助执法等工作，确定食品安全管理员、宣传员，协助、配合食品安全监督管理等部门开展食品安全监督管理工作", false⟩
theorem rule_fc44524b33ec_4 (xs : List Entry) :
    review check_fc44524b33ec_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc44524b33ec_4 x :=
  witness _ _
example : tests check_fc44524b33ec_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第五十六条（节选）　县级以上人民政府食品安全监督管理、教育行政、卫生行政等部门应当依法对幼儿园、中小学校以及周边的食品安全加强管理和监督，查处违法经营行为，保障未成年人身体健康和生命安全。
县级以上职责
-/
def check_fc44524b33ec_56 : Rule := ⟨.countyUp, "县级以上人民政府食品安全监督管理、教育行政、卫生行政等部门", "依法对幼儿园、中小学校以及周边的食品安全加强管理和监督，查处违法经营行为，保障未成年人身体健康和生命安全", false⟩
theorem rule_fc44524b33ec_56 (xs : List Entry) :
    review check_fc44524b33ec_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc44524b33ec_56 x :=
  witness _ _
example : tests check_fc44524b33ec_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第三条（节选）　县级以上人民政府应当将饮用水水源环境保护纳入国民经济和社会发展规划、土地利用总体规划、城乡规划和水资源综合规划，加大对饮用水水源环境保护的投入，保障饮用水水源生态保护所需资金，建立饮用水水源环境保护的协调机制。
县级以上职责
-/
def check_18b619e11c8a_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将饮用水水源环境保护纳入国民经济和社会发展规划、土地利用总体规划、城乡规划和水资源综合规划，加大对饮用水水源环境保护的投入，保障饮用水水源生态保护所需资金，建立饮用水水源环境保护的协调机制", false⟩
theorem rule_18b619e11c8a_3 (xs : List Entry) :
    review check_18b619e11c8a_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18b619e11c8a_3 x :=
  witness _ _
example : tests check_18b619e11c8a_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当做好本行政区域内的饮用水水源环境保护工作，配合有关部门做好饮用水水源环境保护的有关监督管理工作。
乡镇和街道职责
-/
def check_18b619e11c8a_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本行政区域内的饮用水水源环境保护工作，配合有关部门做好饮用水水源环境保护的有关监督管理工作", false⟩
theorem rule_18b619e11c8a_5 (xs : List Entry) :
    review check_18b619e11c8a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18b619e11c8a_5 x :=
  witness _ _
example : tests check_18b619e11c8a_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第十一条（节选）　任何单位和个人不得损毁、擅自移动饮用水水源保护区地理界标、警示标志和隔离防护设施。
普遍禁止
-/
def check_18b619e11c8a_11 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、擅自移动饮用水水源保护区地理界标、警示标志和隔离防护设施", true⟩
theorem rule_18b619e11c8a_11 (xs : List Entry) :
    review check_18b619e11c8a_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18b619e11c8a_11 x :=
  witness _ _
example : tests check_18b619e11c8a_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《安徽省饮用水水源环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb4f050ba3
原文节选
第二十六条（节选）　县级以上人民政府交通运输部门、海事管理机构应当加强对饮用水水源保护区内通航水域船舶污染的监督管理。
县级以上职责
-/
def check_18b619e11c8a_26 : Rule := ⟨.countyUp, "县级以上人民政府交通运输部门、海事管理机构", "加强对饮用水水源保护区内通航水域船舶污染的监督管理", false⟩
theorem rule_18b619e11c8a_26 (xs : List Entry) :
    review check_18b619e11c8a_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_18b619e11c8a_26 x :=
  witness _ _
example : tests check_18b619e11c8a_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第二十条（节选）　县级以上人民政府应当定期向上一级人民政府和同级人民代表大会常务委员会报告巢湖流域水污染防治工作。
县级以上职责
-/
def check_f2a9deaf6849_20 : Rule := ⟨.countyUp, "县级以上人民政府", "定期向上一级人民政府和同级人民代表大会常务委员会报告巢湖流域水污染防治工作", false⟩
theorem rule_f2a9deaf6849_20 (xs : List Entry) :
    review check_f2a9deaf6849_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2a9deaf6849_20 x :=
  witness _ _
example : tests check_f2a9deaf6849_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《巢湖流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcad96f3616cb
原文节选
第三十条（节选）　县级以上人民政府应当组织住房城乡建设、发展改革、生态环境、水行政等部门编制本行政区域的污水处理设施建设规划。
县级以上职责
-/
def check_f2a9deaf6849_30 : Rule := ⟨.countyUp, "县级以上人民政府", "组织住房城乡建设、发展改革、生态环境、水行政等部门编制本行政区域的污水处理设施建设规划", false⟩
theorem rule_f2a9deaf6849_30 (xs : List Entry) :
    review check_f2a9deaf6849_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f2a9deaf6849_30 x :=
  witness _ _
example : tests check_f2a9deaf6849_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
