import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第十八条（节选）　禁止在延安革命遗址保护范围内设立集贸市场。
直接禁止行为
-/
def check_da67c7d32c61_18 : Rule := ⟨.direct, "", "", "在延安革命遗址保护范围内设立集贸市场"⟩
theorem rule_da67c7d32c61_18 (e : Evidence) :
    review check_da67c7d32c61_18 e = .conflict ↔ conflictFacts check_da67c7d32c61_18 e :=
  conflict_iff check_da67c7d32c61_18 e
example : tests check_da67c7d32c61_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第十一条（节选）　在学校周围，不得建造产生污染、噪音的工厂、娱乐场所或者其他设施。
直接禁止行为
-/
def check_4ad3348aae31_11 : Rule := ⟨.direct, "在学校周围，", "", "建造产生污染、噪音的工厂、娱乐场所或者其他设施"⟩
theorem rule_4ad3348aae31_11 (e : Evidence) :
    review check_4ad3348aae31_11 e = .conflict ↔ conflictFacts check_4ad3348aae31_11 e :=
  conflict_iff check_4ad3348aae31_11 e
example : tests check_4ad3348aae31_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第十二条（节选）　禁止在校门附近开设农贸市场。
直接禁止行为
-/
def check_4ad3348aae31_12 : Rule := ⟨.direct, "", "", "在校门附近开设农贸市场"⟩
theorem rule_4ad3348aae31_12 (e : Evidence) :
    review check_4ad3348aae31_12 e = .conflict ↔ conflictFacts check_4ad3348aae31_12 e :=
  conflict_iff check_4ad3348aae31_12 e
example : tests check_4ad3348aae31_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第十五条（节选）　禁止以任何形式侮辱、殴打教师和学生；
直接禁止行为
-/
def check_4ad3348aae31_15 : Rule := ⟨.direct, "", "", "以任何形式侮辱、殴打教师和学生"⟩
theorem rule_4ad3348aae31_15 (e : Evidence) :
    review check_4ad3348aae31_15 e = .conflict ↔ conflictFacts check_4ad3348aae31_15 e :=
  conflict_iff check_4ad3348aae31_15 e
example : tests check_4ad3348aae31_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省中小学保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842c6820240
原文节选
第十六条（节选）　禁止对女学生进行调戏、猥亵或者性侵害。
直接禁止行为
-/
def check_4ad3348aae31_16 : Rule := ⟨.direct, "", "", "对女学生进行调戏、猥亵或者性侵害"⟩
theorem rule_4ad3348aae31_16 (e : Evidence) :
    review check_4ad3348aae31_16 e = .conflict ↔ conflictFacts check_4ad3348aae31_16 e :=
  conflict_iff check_4ad3348aae31_16 e
example : tests check_4ad3348aae31_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第三十九条（节选）　禁止违法多占宅基地。
直接禁止行为
-/
def check_8cf4d2f42fa4_39 : Rule := ⟨.direct, "", "", "违法多占宅基地"⟩
theorem rule_8cf4d2f42fa4_39 (e : Evidence) :
    review check_8cf4d2f42fa4_39 e = .conflict ↔ conflictFacts check_8cf4d2f42fa4_39 e :=
  conflict_iff check_8cf4d2f42fa4_39 e
example : tests check_8cf4d2f42fa4_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第四十二条（节选）　禁止在乡村公共饮用水源地建厕所、畜禽圈、污染型企业或者排放污水以及堆放垃圾和其他废弃物。
直接禁止行为
-/
def check_8cf4d2f42fa4_42 : Rule := ⟨.direct, "", "", "在乡村公共饮用水源地建厕所、畜禽圈、污染型企业或者排放污水以及堆放垃圾和其他废弃物"⟩
theorem rule_8cf4d2f42fa4_42 (e : Evidence) :
    review check_8cf4d2f42fa4_42 e = .conflict ↔ conflictFacts check_8cf4d2f42fa4_42 e :=
  conflict_iff check_8cf4d2f42fa4_42 e
example : tests check_8cf4d2f42fa4_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f26d4ae386585
原文节选
第二十八条（节选）　乡镇人民代表大会主席、副主席不得担任国家行政机关的职务；
直接禁止行为
-/
def check_3a51a5bc3d4f_28 : Rule := ⟨.direct, "乡镇人民代表大会主席、副主席", "", "担任国家行政机关的职务"⟩
theorem rule_3a51a5bc3d4f_28 (e : Evidence) :
    review check_3a51a5bc3d4f_28 e = .conflict ↔ conflictFacts check_3a51a5bc3d4f_28 e :=
  conflict_iff check_3a51a5bc3d4f_28 e
example : tests check_3a51a5bc3d4f_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd50953f60966
原文节选
第九条（节选）　监督抽查不得向被抽查者收费。
直接禁止行为
-/
def check_e3da6f85d14c_9 : Rule := ⟨.direct, "监督抽查", "", "向被抽查者收费"⟩
theorem rule_e3da6f85d14c_9 (e : Evidence) :
    review check_e3da6f85d14c_9 e = .conflict ↔ conflictFacts check_e3da6f85d14c_9 e :=
  conflict_iff check_e3da6f85d14c_9 e
example : tests check_e3da6f85d14c_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省人民代表大会常务委员会任免国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a4574e13f00
原文节选
第十条（节选）　常务委员会组成人员、省人民代表大会专门委员会组成人员，不得担任国家行政机关、监察机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_c57462ae784f_10 : Rule := ⟨.direct, "常务委员会组成人员、省人民代表大会专门委员会组成人员，", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_c57462ae784f_10 (e : Evidence) :
    review check_c57462ae784f_10 e = .conflict ↔ conflictFacts check_c57462ae784f_10 e :=
  conflict_iff check_c57462ae784f_10 e
example : tests check_c57462ae784f_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441e040393
原文节选
第三十条（节选）　政府投资建设项目、政府采购项目以及财政支出或者补贴的建设项目、采购项目、服务项目等,不得交付给实施工资支付重点监察的单位承担。
直接禁止行为
-/
def check_0abbfd823baa_30 : Rule := ⟨.direct, "政府投资建设项目、政府采购项目以及财政支出或者补贴的建设项目、采购项目、服务项目等,", "", "交付给实施工资支付重点监察的单位承担"⟩
theorem rule_0abbfd823baa_30 (e : Evidence) :
    review check_0abbfd823baa_30 e = .conflict ↔ conflictFacts check_0abbfd823baa_30 e :=
  conflict_iff check_0abbfd823baa_30 e
example : tests check_0abbfd823baa_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第十二条（节选）　企业工会工作人员不得担任企业方协商代表；
直接禁止行为
-/
def check_99a20e2e8c05_12 : Rule := ⟨.direct, "企业工会工作人员", "", "担任企业方协商代表"⟩
theorem rule_99a20e2e8c05_12 (e : Evidence) :
    review check_99a20e2e8c05_12 e = .conflict ↔ conflictFacts check_99a20e2e8c05_12 e :=
  conflict_iff check_99a20e2e8c05_12 e
example : tests check_99a20e2e8c05_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第十五条（节选）　企业职工在担任协商代表期间非法定事由，企业方不得单方解除与协商代表签订的劳动合同。
直接禁止行为
-/
def check_99a20e2e8c05_15 : Rule := ⟨.direct, "企业职工在担任协商代表期间非法定事由，企业方", "", "单方解除与协商代表签订的劳动合同"⟩
theorem rule_99a20e2e8c05_15 (e : Evidence) :
    review check_99a20e2e8c05_15 e = .conflict ↔ conflictFacts check_99a20e2e8c05_15 e :=
  conflict_iff check_99a20e2e8c05_15 e
example : tests check_99a20e2e8c05_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500364bb0bb7
原文节选
第十六条（节选）　职工方协商代表在任期内，企业无正当理由不得降低其工资、福利等待遇标准。
直接禁止行为
-/
def check_99a20e2e8c05_16 : Rule := ⟨.direct, "职工方协商代表在任期内，企业无正当理由", "", "降低其工资、福利等待遇标准"⟩
theorem rule_99a20e2e8c05_16 (e : Evidence) :
    review check_99a20e2e8c05_16 e = .conflict ↔ conflictFacts check_99a20e2e8c05_16 e :=
  conflict_iff check_99a20e2e8c05_16 e
example : tests check_99a20e2e8c05_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128455f0504ad
原文节选
第十四条（节选）　企业在劳动合同期内不得违法解除职工协商代表的劳动合同。
直接禁止行为
-/
def check_2ad3164c83ee_14 : Rule := ⟨.direct, "企业在劳动合同期内", "", "违法解除职工协商代表的劳动合同"⟩
theorem rule_2ad3164c83ee_14 (e : Evidence) :
    review check_2ad3164c83ee_14 e = .conflict ↔ conflictFacts check_2ad3164c83ee_14 e :=
  conflict_iff check_2ad3164c83ee_14 e
example : tests check_2ad3164c83ee_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第二十九条（节选）　禁止供水、供电、供气、供热、通信等公用企事业单位在工程建设、报装接入、验收开通、设施维护及转供等环节违规收取费用。
直接禁止行为
-/
def check_7d5f79c19065_29 : Rule := ⟨.direct, "", "", "供水、供电、供气、供热、通信等公用企事业单位在工程建设、报装接入、验收开通、设施维护及转供等环节违规收取费用"⟩
theorem rule_7d5f79c19065_29 (e : Evidence) :
    review check_7d5f79c19065_29 e = .conflict ↔ conflictFacts check_7d5f79c19065_29 e :=
  conflict_iff check_7d5f79c19065_29 e
example : tests check_7d5f79c19065_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省体育场馆管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128435b1e02d3
原文节选
第十五条（节选）　在使用期间不得擅自改建和损坏体育场馆；
擅自行为限制
-/
def check_cbecf423e4da_15 : Rule := ⟨.unilateral, "在使用期间", "擅自", "改建和损坏体育场馆"⟩
theorem rule_cbecf423e4da_15 (e : Evidence) :
    review check_cbecf423e4da_15 e = .conflict ↔ conflictFacts check_cbecf423e4da_15 e :=
  conflict_iff check_cbecf423e4da_15 e
example : tests check_cbecf423e4da_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第十四条（节选）　从事保健用品注册检验、监督检验的检验机构，不得向社会推荐使用保健用品。
直接禁止行为
-/
def check_96f5d98f296a_14 : Rule := ⟨.direct, "从事保健用品注册检验、监督检验的检验机构，", "", "向社会推荐使用保健用品"⟩
theorem rule_96f5d98f296a_14 (e : Evidence) :
    review check_96f5d98f296a_14 e = .conflict ↔ conflictFacts check_96f5d98f296a_14 e :=
  conflict_iff check_96f5d98f296a_14 e
example : tests check_96f5d98f296a_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第二十四条（节选）　保健用品说明书、产品或者包装、标签的标示图文，不得超出省级保健用品行政主管部门核准的说明书内容。
直接禁止行为
-/
def check_96f5d98f296a_24 : Rule := ⟨.direct, "保健用品说明书、产品或者包装、标签的标示图文，", "", "超出省级保健用品行政主管部门核准的说明书内容"⟩
theorem rule_96f5d98f296a_24 (e : Evidence) :
    review check_96f5d98f296a_24 e = .conflict ↔ conflictFacts check_96f5d98f296a_24 e :=
  conflict_iff check_96f5d98f296a_24 e
example : tests check_96f5d98f296a_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846cd8d05e8
原文节选
第二十八条（节选）　不得以举办健康讲座、免费试用、体检、培训等方式欺骗或者误导消费者购买其保健用品。
直接禁止行为
-/
def check_96f5d98f296a_28 : Rule := ⟨.direct, "", "", "以举办健康讲座、免费试用、体检、培训等方式欺骗或者误导消费者购买其保健用品"⟩
theorem rule_96f5d98f296a_28 (e : Evidence) :
    review check_96f5d98f296a_28 e = .conflict ↔ conflictFacts check_96f5d98f296a_28 e :=
  conflict_iff check_96f5d98f296a_28 e
example : tests check_96f5d98f296a_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省保护公民举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c569ba0640
原文节选
第四条（节选）　对于公民的举报，一切国家机关、团体、单位和个人不得阻挠、压制和打击报复。
直接禁止行为
-/
def check_b7a54b5d0b4a_4 : Rule := ⟨.direct, "对于公民的举报，一切国家机关、团体、单位和个人", "", "阻挠、压制和打击报复"⟩
theorem rule_b7a54b5d0b4a_4 (e : Evidence) :
    review check_b7a54b5d0b4a_4 e = .conflict ↔ conflictFacts check_b7a54b5d0b4a_4 e :=
  conflict_iff check_b7a54b5d0b4a_4 e
example : tests check_b7a54b5d0b4a_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第二十一条（节选）　公共信用信息工作机构不得篡改、虚构公共信用信息。
直接禁止行为
-/
def check_dc5012fa6e24_21 : Rule := ⟨.direct, "公共信用信息工作机构", "", "篡改、虚构公共信用信息"⟩
theorem rule_dc5012fa6e24_21 (e : Evidence) :
    review check_dc5012fa6e24_21 e = .conflict ↔ conflictFacts check_dc5012fa6e24_21 e :=
  conflict_iff check_dc5012fa6e24_21 e
example : tests check_dc5012fa6e24_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第三十条（节选）　机关和组织不得披露从公共信用信息工作机构获取的非本单位或者本行业提供共享的企业信用信息。
直接禁止行为
-/
def check_dc5012fa6e24_30 : Rule := ⟨.direct, "机关和组织", "", "披露从公共信用信息工作机构获取的非本单位或者本行业提供共享的企业信用信息"⟩
theorem rule_dc5012fa6e24_30 (e : Evidence) :
    review check_dc5012fa6e24_30 e = .conflict ↔ conflictFacts check_dc5012fa6e24_30 e :=
  conflict_iff check_dc5012fa6e24_30 e
example : tests check_dc5012fa6e24_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第二十三条（节选）　禁止超限运输车辆在四级公路、等外公路和技术状况低于三类的桥梁上行驶。
直接禁止行为
-/
def check_ac112346eb59_23 : Rule := ⟨.direct, "", "", "超限运输车辆在四级公路、等外公路和技术状况低于三类的桥梁上行驶"⟩
theorem rule_ac112346eb59_23 (e : Evidence) :
    review check_ac112346eb59_23 e = .conflict ↔ conflictFacts check_ac112346eb59_23 e :=
  conflict_iff check_ac112346eb59_23 e
example : tests check_ac112346eb59_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a3427fd1a5115
原文节选
第二十五条（节选）　检测超限运输车辆不得影响其他车辆通行。
直接禁止行为
-/
def check_ac112346eb59_25 : Rule := ⟨.direct, "检测超限运输车辆", "", "影响其他车辆通行"⟩
theorem rule_ac112346eb59_25 (e : Evidence) :
    review check_ac112346eb59_25 e = .conflict ↔ conflictFacts check_ac112346eb59_25 e :=
  conflict_iff check_ac112346eb59_25 e
example : tests check_ac112346eb59_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第二十一条（节选）　禁止使用拖拉机、联合收割机从事客运和违法载人；
直接禁止行为
-/
def check_711a5c838513_21 : Rule := ⟨.direct, "", "", "使用拖拉机、联合收割机从事客运和违法载人"⟩
theorem rule_711a5c838513_21 (e : Evidence) :
    review check_711a5c838513_21 e = .conflict ↔ conflictFacts check_711a5c838513_21 e :=
  conflict_iff check_711a5c838513_21 e
example : tests check_711a5c838513_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第三十五条（节选）　出租汽车不得在车辆营运证件划定的范围以外驻地经营。
直接禁止行为
-/
def check_10a1aa0ae19d_35 : Rule := ⟨.direct, "出租汽车", "", "在车辆营运证件划定的范围以外驻地经营"⟩
theorem rule_10a1aa0ae19d_35 (e : Evidence) :
    review check_10a1aa0ae19d_35 e = .conflict ↔ conflictFacts check_10a1aa0ae19d_35 e :=
  conflict_iff check_10a1aa0ae19d_35 e
example : tests check_10a1aa0ae19d_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第四十二条（节选）　公益性营运站场和出租汽车停靠点不得收取停车费。
直接禁止行为
-/
def check_10a1aa0ae19d_42 : Rule := ⟨.direct, "公益性营运站场和出租汽车停靠点", "", "收取停车费"⟩
theorem rule_10a1aa0ae19d_42 (e : Evidence) :
    review check_10a1aa0ae19d_42 e = .conflict ↔ conflictFacts check_10a1aa0ae19d_42 e :=
  conflict_iff check_10a1aa0ae19d_42 e
example : tests check_10a1aa0ae19d_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省出租汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128454c7a049f
原文节选
第四十五条（节选）　交通运输行政主管部门、出租汽车行业管理机构及其工作人员不得参与出租汽车经营活动。
直接禁止行为
-/
def check_10a1aa0ae19d_45 : Rule := ⟨.direct, "交通运输行政主管部门、出租汽车行业管理机构及其工作人员", "", "参与出租汽车经营活动"⟩
theorem rule_10a1aa0ae19d_45 (e : Evidence) :
    review check_10a1aa0ae19d_45 e = .conflict ↔ conflictFacts check_10a1aa0ae19d_45 e :=
  conflict_iff check_10a1aa0ae19d_45 e
example : tests check_10a1aa0ae19d_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第三十五条（节选）　单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
擅自行为限制
-/
def check_d3e0ed22b841_35 : Rule := ⟨.unilateral, "单位和个人", "擅自", "设置、移动、涂改或者损毁标志牌"⟩
theorem rule_d3e0ed22b841_35 (e : Evidence) :
    review check_d3e0ed22b841_35 e = .conflict ↔ conflictFacts check_d3e0ed22b841_35 e :=
  conflict_iff check_d3e0ed22b841_35 e
example : tests check_d3e0ed22b841_35 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第二十八条（节选）　司法鉴定费及其他相关费用由司法鉴定机构统一收取，司法鉴定人不得私自收取任何费用。
直接禁止行为
-/
def check_081fce7e2528_28 : Rule := ⟨.direct, "司法鉴定费及其他相关费用由司法鉴定机构统一收取，司法鉴定人", "", "私自收取任何费用"⟩
theorem rule_081fce7e2528_28 (e : Evidence) :
    review check_081fce7e2528_28 e = .conflict ↔ conflictFacts check_081fce7e2528_28 e :=
  conflict_iff check_081fce7e2528_28 e
example : tests check_081fce7e2528_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第二十八条（节选）　禁止将餐饮垃圾及其资源化利用产品用于食品、餐饮和其他可能危害人体健康的行业。
直接禁止行为
-/
def check_6f3bf14badb0_28 : Rule := ⟨.direct, "", "", "将餐饮垃圾及其资源化利用产品用于食品、餐饮和其他可能危害人体健康的行业"⟩
theorem rule_6f3bf14badb0_28 (e : Evidence) :
    review check_6f3bf14badb0_28 e = .conflict ↔ conflictFacts check_6f3bf14badb0_28 e :=
  conflict_iff check_6f3bf14badb0_28 e
example : tests check_6f3bf14badb0_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第三十三条（节选）　禁止无许可证或者未按照许可证规定从事危险废物收集、贮存、利用、处置的经营活动。
直接禁止行为
-/
def check_6f3bf14badb0_33 : Rule := ⟨.direct, "", "", "无许可证或者未按照许可证规定从事危险废物收集、贮存、利用、处置的经营活动"⟩
theorem rule_6f3bf14badb0_33 (e : Evidence) :
    review check_6f3bf14badb0_33 e = .conflict ↔ conflictFacts check_6f3bf14badb0_33 e :=
  conflict_iff check_6f3bf14badb0_33 e
example : tests check_6f3bf14badb0_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6aaf6530
原文节选
第四十五条（节选）　禁止擅自拆解、处置废旧机动车、废弃电器电子产品。
擅自行为限制
-/
def check_6f3bf14badb0_45 : Rule := ⟨.unilateral, "", "擅自", "拆解、处置废旧机动车、废弃电器电子产品"⟩
theorem rule_6f3bf14badb0_45 (e : Evidence) :
    review check_6f3bf14badb0_45 e = .conflict ↔ conflictFacts check_6f3bf14badb0_45 e :=
  conflict_iff check_6f3bf14badb0_45 e
example : tests check_6f3bf14badb0_45 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第二十八条（节选）　禁止抽取难以更新的地下水用于需要取水的地热能开发利用项目。
直接禁止行为
-/
def check_5cbe3c1717c0_28 : Rule := ⟨.direct, "", "", "抽取难以更新的地下水用于需要取水的地热能开发利用项目"⟩
theorem rule_5cbe3c1717c0_28 (e : Evidence) :
    review check_5cbe3c1717c0_28 e = .conflict ↔ conflictFacts check_5cbe3c1717c0_28 e :=
  conflict_iff check_5cbe3c1717c0_28 e
example : tests check_5cbe3c1717c0_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第三十五条（节选）　采用人工回灌方式补给地下水的，回灌水水质不得劣于含水层地下水水质和地下水功能区的目标水质。
直接禁止行为
-/
def check_5cbe3c1717c0_35 : Rule := ⟨.direct, "采用人工回灌方式补给地下水的，回灌水水质", "", "劣于含水层地下水水质和地下水功能区的目标水质"⟩
theorem rule_5cbe3c1717c0_35 (e : Evidence) :
    review check_5cbe3c1717c0_35 e = .conflict ↔ conflictFacts check_5cbe3c1717c0_35 e :=
  conflict_iff check_5cbe3c1717c0_35 e
example : tests check_5cbe3c1717c0_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省城乡供水用水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d216ba118d
原文节选
第三十七条（节选）　单位和个人不得阻挠和干扰供水设施的抢修。
直接禁止行为
-/
def check_d676c5667999_37 : Rule := ⟨.direct, "单位和个人", "", "阻挠和干扰供水设施的抢修"⟩
theorem rule_d676c5667999_37 (e : Evidence) :
    review check_d676c5667999_37 e = .conflict ↔ conflictFacts check_d676c5667999_37 e :=
  conflict_iff check_d676c5667999_37 e
example : tests check_d676c5667999_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第三十五条（节选）　未确定规划条件的地块，不得出让国有土地使用权。
直接禁止行为
-/
def check_ec7ce2025d74_35 : Rule := ⟨.direct, "未确定规划条件的地块，", "", "出让国有土地使用权"⟩
theorem rule_ec7ce2025d74_35 (e : Evidence) :
    review check_ec7ce2025d74_35 e = .conflict ↔ conflictFacts check_ec7ce2025d74_35 e :=
  conflict_iff check_ec7ce2025d74_35 e
example : tests check_ec7ce2025d74_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第四十九条（节选）　禁止在临时用地上建设永久性建筑物、构筑物和其他设施。
直接禁止行为
-/
def check_ec7ce2025d74_49 : Rule := ⟨.direct, "", "", "在临时用地上建设永久性建筑物、构筑物和其他设施"⟩
theorem rule_ec7ce2025d74_49 (e : Evidence) :
    review check_ec7ce2025d74_49 e = .conflict ↔ conflictFacts check_ec7ce2025d74_49 e :=
  conflict_iff check_ec7ce2025d74_49 e
example : tests check_ec7ce2025d74_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e59cf724ac
原文节选
第五十条（节选）　建设单位或者个人不得擅自改变临时建设和临时用地的用途。
擅自行为限制
-/
def check_ec7ce2025d74_50 : Rule := ⟨.unilateral, "建设单位或者个人", "擅自", "改变临时建设和临时用地的用途"⟩
theorem rule_ec7ce2025d74_50 (e : Evidence) :
    review check_ec7ce2025d74_50 e = .conflict ↔ conflictFacts check_ec7ce2025d74_50 e :=
  conflict_iff check_ec7ce2025d74_50 e
example : tests check_ec7ce2025d74_50 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第十四条（节选）　国土空间规划确定的道路、公园、广场、绿地、公共停车场、公共交通换乘站、城市滨水空间等城市公共空间的用地，禁止擅自改变用途。
擅自行为限制
-/
def check_36bb073df22f_14 : Rule := ⟨.unilateral, "国土空间规划确定的道路、公园、广场、绿地、公共停车场、公共交通换乘站、城市滨水空间等城市公共空间的用地，", "擅自", "改变用途"⟩
theorem rule_36bb073df22f_14 (e : Evidence) :
    review check_36bb073df22f_14 e = .conflict ↔ conflictFacts check_36bb073df22f_14 e :=
  conflict_iff check_36bb073df22f_14 e
example : tests check_36bb073df22f_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第十六条（节选）　不得占用城市道路设立固定集贸市场。
直接禁止行为
-/
def check_36bb073df22f_16 : Rule := ⟨.direct, "", "", "占用城市道路设立固定集贸市场"⟩
theorem rule_36bb073df22f_16 (e : Evidence) :
    review check_36bb073df22f_16 e = .conflict ↔ conflictFacts check_36bb073df22f_16 e :=
  conflict_iff check_36bb073df22f_16 e
example : tests check_36bb073df22f_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省城市公共空间管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9bb96f3509
原文节选
第二十条（节选）　临街的商业、饮食业、车辆清洗维修等行业的经营者，不得擅自出店经营、作业或者展示商品。
擅自行为限制
-/
def check_36bb073df22f_20 : Rule := ⟨.unilateral, "临街的商业、饮食业、车辆清洗维修等行业的经营者，", "擅自", "出店经营、作业或者展示商品"⟩
theorem rule_36bb073df22f_20 (e : Evidence) :
    review check_36bb073df22f_20 e = .conflict ↔ conflictFacts check_36bb073df22f_20 e :=
  conflict_iff check_36bb073df22f_20 e
example : tests check_36bb073df22f_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第三十一条（节选）　地下管线产权、管理单位不得擅自迁移、变更地下管线。
擅自行为限制
-/
def check_9243aba48f93_31 : Rule := ⟨.unilateral, "地下管线产权、管理单位", "擅自", "迁移、变更地下管线"⟩
theorem rule_9243aba48f93_31 (e : Evidence) :
    review check_9243aba48f93_31 e = .conflict ↔ conflictFacts check_9243aba48f93_31 e :=
  conflict_iff check_9243aba48f93_31 e
example : tests check_9243aba48f93_31 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省城镇企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86a0e1763
原文节选
第二十二条（节选）　个人账户储存额只能用于本人养老，不得提前支取。
直接禁止行为
-/
def check_2445d4f8a228_22 : Rule := ⟨.direct, "个人账户储存额只能用于本人养老，", "", "提前支取"⟩
theorem rule_2445d4f8a228_22 (e : Evidence) :
    review check_2445d4f8a228_22 e = .conflict ↔ conflictFacts check_2445d4f8a228_22 e :=
  conflict_iff check_2445d4f8a228_22 e
example : tests check_2445d4f8a228_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第二十五条（节选）　不得非法更改、删除或者伪造政务数据。
直接禁止行为
-/
def check_81c10b79a073_25 : Rule := ⟨.direct, "", "", "非法更改、删除或者伪造政务数据"⟩
theorem rule_81c10b79a073_25 (e : Evidence) :
    review check_81c10b79a073_25 e = .conflict ↔ conflictFacts check_81c10b79a073_25 e :=
  conflict_iff check_81c10b79a073_25 e
example : tests check_81c10b79a073_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第十三条（节选）　不得擅自拆除、闲置。
擅自行为限制
-/
def check_580eaeaf8397_13 : Rule := ⟨.unilateral, "", "擅自", "拆除、闲置"⟩
theorem rule_580eaeaf8397_13 (e : Evidence) :
    review check_580eaeaf8397_13 e = .conflict ↔ conflictFacts check_580eaeaf8397_13 e :=
  conflict_iff check_580eaeaf8397_13 e
example : tests check_580eaeaf8397_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第二十八条（节选）　在禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_580eaeaf8397_28 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_580eaeaf8397_28 (e : Evidence) :
    review check_580eaeaf8397_28 e = .conflict ↔ conflictFacts check_580eaeaf8397_28 e :=
  conflict_iff check_580eaeaf8397_28 e
example : tests check_580eaeaf8397_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第四十九条（节选）　禁止在专门区域外新建、改建、扩建有毒有害物质生产建设项目。
直接禁止行为
-/
def check_580eaeaf8397_49 : Rule := ⟨.direct, "", "", "在专门区域外新建、改建、扩建有毒有害物质生产建设项目"⟩
theorem rule_580eaeaf8397_49 (e : Evidence) :
    review check_580eaeaf8397_49 e = .conflict ↔ conflictFacts check_580eaeaf8397_49 e :=
  conflict_iff check_580eaeaf8397_49 e
example : tests check_580eaeaf8397_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第五十一条（节选）　新建、改建、扩建产生油烟、异味、废气的餐饮服务项目选址，不得设在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层。
直接禁止行为
-/
def check_580eaeaf8397_51 : Rule := ⟨.direct, "新建、改建、扩建产生油烟、异味、废气的餐饮服务项目选址，", "", "设在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层"⟩
theorem rule_580eaeaf8397_51 (e : Evidence) :
    review check_580eaeaf8397_51 e = .conflict ↔ conflictFacts check_580eaeaf8397_51 e :=
  conflict_iff check_580eaeaf8397_51 e
example : tests check_580eaeaf8397_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第五十五条（节选）　在机关、学校、医院、居民住宅区等地方，禁止从事石油化工、油漆涂料、塑料橡胶、造纸印刷、饲料加工、养殖屠宰、餐厨垃圾处置等产生有毒有害或者恶臭气体的生产活动。
直接禁止行为
-/
def check_580eaeaf8397_55 : Rule := ⟨.direct, "在机关、学校、医院、居民住宅区等地方，", "", "从事石油化工、油漆涂料、塑料橡胶、造纸印刷、饲料加工、养殖屠宰、餐厨垃圾处置等产生有毒有害或者恶臭气体的生产活动"⟩
theorem rule_580eaeaf8397_55 (e : Evidence) :
    review check_580eaeaf8397_55 e = .conflict ↔ conflictFacts check_580eaeaf8397_55 e :=
  conflict_iff check_580eaeaf8397_55 e
example : tests check_580eaeaf8397_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第四条（节选）　生产经营单位的主要负责人和其他责任人不得以任何形式转移安全生产责任。
直接禁止行为
-/
def check_a97f9804cb12_4 : Rule := ⟨.direct, "生产经营单位的主要负责人和其他责任人", "", "以任何形式转移安全生产责任"⟩
theorem rule_a97f9804cb12_4 (e : Evidence) :
    review check_a97f9804cb12_4 e = .conflict ↔ conflictFacts check_a97f9804cb12_4 e :=
  conflict_iff check_a97f9804cb12_4 e
example : tests check_a97f9804cb12_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d12407c89
原文节选
第二十二条（节选）　信教公民按照宗教习俗在家中过宗教生活，不得影响他人的正常生活。
直接禁止行为
-/
def check_c35710361adb_22 : Rule := ⟨.direct, "信教公民按照宗教习俗在家中过宗教生活，", "", "影响他人的正常生活"⟩
theorem rule_c35710361adb_22 (e : Evidence) :
    review check_c35710361adb_22 e = .conflict ↔ conflictFacts check_c35710361adb_22 e :=
  conflict_iff check_c35710361adb_22 e
example : tests check_c35710361adb_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第四十四条（节选）　政府采购不得在企业股权结构、经营年限、经营规模和财务指标等方面对中小企业实行歧视或者差别待遇。
直接禁止行为
-/
def check_4bdb5d66fb2b_44 : Rule := ⟨.direct, "政府采购", "", "在企业股权结构、经营年限、经营规模和财务指标等方面对中小企业实行歧视或者差别待遇"⟩
theorem rule_4bdb5d66fb2b_44 (e : Evidence) :
    review check_4bdb5d66fb2b_44 e = .conflict ↔ conflictFacts check_4bdb5d66fb2b_44 e :=
  conflict_iff check_4bdb5d66fb2b_44 e
example : tests check_4bdb5d66fb2b_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第五十四条（节选）　不得强制或者变相强制中小企业参加各类培训、达标、评比、表彰、评优、升级、鉴定、考试、考核等活动。
直接禁止行为
-/
def check_4bdb5d66fb2b_54 : Rule := ⟨.direct, "", "", "强制或者变相强制中小企业参加各类培训、达标、评比、表彰、评优、升级、鉴定、考试、考核等活动"⟩
theorem rule_4bdb5d66fb2b_54 (e : Evidence) :
    review check_4bdb5d66fb2b_54 e = .conflict ↔ conflictFacts check_4bdb5d66fb2b_54 e :=
  conflict_iff check_4bdb5d66fb2b_54 e
example : tests check_4bdb5d66fb2b_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第四十五条（节选）　各级人民政府拨付的义务教育经费和专项资金，任何组织和个人不得侵占、截留、挪用。
直接禁止行为
-/
def check_d267e6151080_45 : Rule := ⟨.direct, "各级人民政府拨付的义务教育经费和专项资金，任何组织和个人", "", "侵占、截留、挪用"⟩
theorem rule_d267e6151080_45 (e : Evidence) :
    review check_d267e6151080_45 e = .conflict ↔ conflictFacts check_d267e6151080_45 e :=
  conflict_iff check_d267e6151080_45 e
example : tests check_d267e6151080_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第二十七条（节选）　农业技术推广的各项资金实行专款专用，任何机关或单位不得截留或挪用。
直接禁止行为
-/
def check_62363bf19671_27 : Rule := ⟨.direct, "农业技术推广的各项资金实行专款专用，任何机关或单位", "", "截留或挪用"⟩
theorem rule_62363bf19671_27 (e : Evidence) :
    review check_62363bf19671_27 e = .conflict ↔ conflictFacts check_62363bf19671_27 e :=
  conflict_iff check_62363bf19671_27 e
example : tests check_62363bf19671_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a137db2
原文节选
第三十二条（节选）　各级人民政府不得因此减拨农业技术推广机构的事业经费和农业技术推广专项经费。
直接禁止行为
-/
def check_62363bf19671_32 : Rule := ⟨.direct, "各级人民政府", "", "因此减拨农业技术推广机构的事业经费和农业技术推广专项经费"⟩
theorem rule_62363bf19671_32 (e : Evidence) :
    review check_62363bf19671_32 e = .conflict ↔ conflictFacts check_62363bf19671_32 e :=
  conflict_iff check_62363bf19671_32 e
example : tests check_62363bf19671_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第六条（节选）　村民自治章程、村规民约以及村民会议或者村民代表会议的决定不得有侵犯村民土地承包经营权的内容。
直接禁止行为
-/
def check_f9e96bf302b1_6 : Rule := ⟨.direct, "村民自治章程、村规民约以及村民会议或者村民代表会议的决定", "", "有侵犯村民土地承包经营权的内容"⟩
theorem rule_f9e96bf302b1_6 (e : Evidence) :
    review check_f9e96bf302b1_6 e = .conflict ↔ conflictFacts check_f9e96bf302b1_6 e :=
  conflict_iff check_f9e96bf302b1_6 e
example : tests check_f9e96bf302b1_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54a8366a3c09
原文节选
第十四条（节选）　承包期内，发包方不得调整承包地。
直接禁止行为
-/
def check_f9e96bf302b1_14 : Rule := ⟨.direct, "承包期内，发包方", "", "调整承包地"⟩
theorem rule_f9e96bf302b1_14 (e : Evidence) :
    review check_f9e96bf302b1_14 e = .conflict ↔ conflictFacts check_f9e96bf302b1_14 e :=
  conflict_iff check_f9e96bf302b1_14 e
example : tests check_f9e96bf302b1_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第二十条（节选）　理事长、理事、经理和财务会计人员不得兼任监事。
直接禁止行为
-/
def check_b9076149f48b_20 : Rule := ⟨.direct, "理事长、理事、经理和财务会计人员", "", "兼任监事"⟩
theorem rule_b9076149f48b_20 (e : Evidence) :
    review check_b9076149f48b_20 e = .conflict ↔ conflictFacts check_b9076149f48b_20 e :=
  conflict_iff check_b9076149f48b_20 e
example : tests check_b9076149f48b_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第二十二条（节选）　未经依法登记，不得以农民专业合作社名义从事经营活动。
须事先办理手续
-/
def check_b9076149f48b_22 : Rule := ⟨.prior .procedure, "未经依法登记，", "未经依法登记", "以农民专业合作社名义从事经营活动"⟩
theorem rule_b9076149f48b_22 (e : Evidence) :
    review check_b9076149f48b_22 e = .conflict ↔ conflictFacts check_b9076149f48b_22 e :=
  conflict_iff check_b9076149f48b_22 e
example : tests check_b9076149f48b_22 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017609596e883a9d
原文节选
第三条（节选）　禁止任何形式的家庭暴力。
直接禁止行为
-/
def check_9820746e7b81_3 : Rule := ⟨.direct, "", "", "任何形式的家庭暴力"⟩
theorem rule_9820746e7b81_3 (e : Evidence) :
    review check_9820746e7b81_3 e = .conflict ↔ conflictFacts check_9820746e7b81_3 e :=
  conflict_iff check_9820746e7b81_3 e
example : tests check_9820746e7b81_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a105a8842346
原文节选
第五十二条（节选）　与调查的问题有利害关系的常务委员会组成人员和其他人员不得参加调查委员会。
直接禁止行为
-/
def check_221747cf4789_52 : Rule := ⟨.direct, "与调查的问题有利害关系的常务委员会组成人员和其他人员", "", "参加调查委员会"⟩
theorem rule_221747cf4789_52 (e : Evidence) :
    review check_221747cf4789_52 e = .conflict ↔ conflictFacts check_221747cf4789_52 e :=
  conflict_iff check_221747cf4789_52 e
example : tests check_221747cf4789_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第五十七条（节选）　禁止违背农村村民意愿强制流转宅基地。
直接禁止行为
-/
def check_1882bff3fd14_57 : Rule := ⟨.direct, "", "", "违背农村村民意愿强制流转宅基地"⟩
theorem rule_1882bff3fd14_57 (e : Evidence) :
    review check_1882bff3fd14_57 e = .conflict ↔ conflictFacts check_1882bff3fd14_57 e :=
  conflict_iff check_1882bff3fd14_57 e
example : tests check_1882bff3fd14_57 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第四条（节选）　任何部门和单位不得无偿调用居民委员会的财产。
直接禁止行为
-/
def check_2d59d7ef1b29_4 : Rule := ⟨.direct, "任何部门和单位", "", "无偿调用居民委员会的财产"⟩
theorem rule_2d59d7ef1b29_4 (e : Evidence) :
    review check_2d59d7ef1b29_4 e = .conflict ↔ conflictFacts check_2d59d7ef1b29_4 e :=
  conflict_iff check_2d59d7ef1b29_4 e
example : tests check_2d59d7ef1b29_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434c08bba0020
原文节选
第十五条（节选）　居民会议的决议、决定和居民公约不得与宪法、法律、法规和国家的政策相抵触。
直接禁止行为
-/
def check_2d59d7ef1b29_15 : Rule := ⟨.direct, "居民会议的决议、决定和居民公约", "", "与宪法、法律、法规和国家的政策相抵触"⟩
theorem rule_2d59d7ef1b29_15 (e : Evidence) :
    review check_2d59d7ef1b29_15 e = .conflict ↔ conflictFacts check_2d59d7ef1b29_15 e :=
  conflict_iff check_2d59d7ef1b29_15 e
example : tests check_2d59d7ef1b29_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844caa00435
原文节选
第十六条（节选）　归侨、侨眷与境外亲友的联系和往来受法律保护，任何组织或者个人不得非法限制和干涉。
直接禁止行为
-/
def check_00cac4a9806e_16 : Rule := ⟨.direct, "归侨、侨眷与境外亲友的联系和往来受法律保护，任何组织或者个人", "", "非法限制和干涉"⟩
theorem rule_00cac4a9806e_16 (e : Evidence) :
    review check_00cac4a9806e_16 e = .conflict ↔ conflictFacts check_00cac4a9806e_16 e :=
  conflict_iff check_00cac4a9806e_16 e
example : tests check_00cac4a9806e_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第二十三条（节选）　开展定向募捐，不得采取或者变相采取公开募捐的方式。
直接禁止行为
-/
def check_ede803ddb212_23 : Rule := ⟨.direct, "开展定向募捐，", "", "采取或者变相采取公开募捐的方式"⟩
theorem rule_ede803ddb212_23 (e : Evidence) :
    review check_ede803ddb212_23 e = .conflict ↔ conflictFacts check_ede803ddb212_23 e :=
  conflict_iff check_ede803ddb212_23 e
example : tests check_ede803ddb212_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第二十七条（节选）　不得降低国家规定的投标资格条件。
直接禁止行为
-/
def check_cea0dbc5abea_27 : Rule := ⟨.direct, "", "", "降低国家规定的投标资格条件"⟩
theorem rule_cea0dbc5abea_27 (e : Evidence) :
    review check_cea0dbc5abea_27 e = .conflict ↔ conflictFacts check_cea0dbc5abea_27 e :=
  conflict_iff check_cea0dbc5abea_27 e
example : tests check_cea0dbc5abea_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第五十一条（节选）　招标人不得在评标委员会推荐的中标候选人之外确定中标人。
直接禁止行为
-/
def check_cea0dbc5abea_51 : Rule := ⟨.direct, "招标人", "", "在评标委员会推荐的中标候选人之外确定中标人"⟩
theorem rule_cea0dbc5abea_51 (e : Evidence) :
    review check_cea0dbc5abea_51 e = .conflict ↔ conflictFacts check_cea0dbc5abea_51 e :=
  conflict_iff check_cea0dbc5abea_51 e
example : tests check_cea0dbc5abea_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第六十二条（节选）　项目审批部门、行政监督部门及其工作人员不得增加招标投标活动法定以外的审批条件、事项或者环节；
直接禁止行为
-/
def check_cea0dbc5abea_62 : Rule := ⟨.direct, "项目审批部门、行政监督部门及其工作人员", "", "增加招标投标活动法定以外的审批条件、事项或者环节"⟩
theorem rule_cea0dbc5abea_62 (e : Evidence) :
    review check_cea0dbc5abea_62 e = .conflict ↔ conflictFacts check_cea0dbc5abea_62 e :=
  conflict_iff check_cea0dbc5abea_62 e
example : tests check_cea0dbc5abea_62 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第二十三条（节选）　奖励基金用于奖励先进教师，不得挪作他用。
直接禁止行为
-/
def check_e0bc554e1d1d_23 : Rule := ⟨.direct, "奖励基金用于奖励先进教师，", "", "挪作他用"⟩
theorem rule_e0bc554e1d1d_23 (e : Evidence) :
    review check_e0bc554e1d1d_23 e = .conflict ↔ conflictFacts check_e0bc554e1d1d_23 e :=
  conflict_iff check_e0bc554e1d1d_23 e
example : tests check_e0bc554e1d1d_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第三十四条（节选）　以未成年人为对象的图书、报刊、电影、广播电视节目、舞台艺术作品、音像制品、电子出版物、玩具、文创产品、网络信息等不得含有宣扬淫秽、色情、暴力、邪教、迷信、赌博、引诱自残自杀、恐怖主义、分裂主义、极端主义等危害或者可能影响未成年人身心健康的内容。
直接禁止行为
-/
def check_22c5cd8c48b6_34 : Rule := ⟨.direct, "以未成年人为对象的图书、报刊、电影、广播电视节目、舞台艺术作品、音像制品、电子出版物、玩具、文创产品、网络信息等", "", "含有宣扬淫秽、色情、暴力、邪教、迷信、赌博、引诱自残自杀、恐怖主义、分裂主义、极端主义等危害或者可能影响未成年人身心健康的内容"⟩
theorem rule_22c5cd8c48b6_34 (e : Evidence) :
    review check_22c5cd8c48b6_34 e = .conflict ↔ conflictFacts check_22c5cd8c48b6_34 e :=
  conflict_iff check_22c5cd8c48b6_34 e
example : tests check_22c5cd8c48b6_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第六条（节选）　村民委员会成员之间不得有近亲属关系。
直接禁止行为
-/
def check_30bb1f1dd100_6 : Rule := ⟨.direct, "村民委员会成员之间", "", "有近亲属关系"⟩
theorem rule_30bb1f1dd100_6 (e : Evidence) :
    review check_30bb1f1dd100_6 e = .conflict ↔ conflictFacts check_30bb1f1dd100_6 e :=
  conflict_iff check_30bb1f1dd100_6 e
example : tests check_30bb1f1dd100_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50321f048a1
原文节选
第二十三条（节选）　村民委员会成员不得兼任村民代表。
直接禁止行为
-/
def check_30bb1f1dd100_23 : Rule := ⟨.direct, "村民委员会成员", "", "兼任村民代表"⟩
theorem rule_30bb1f1dd100_23 (e : Evidence) :
    review check_30bb1f1dd100_23 e = .conflict ↔ conflictFacts check_30bb1f1dd100_23 e :=
  conflict_iff check_30bb1f1dd100_23 e
example : tests check_30bb1f1dd100_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第二条（节选）　禁止基于残疾的歧视。
直接禁止行为
-/
def check_bed25dc007e5_2 : Rule := ⟨.direct, "", "", "基于残疾的歧视"⟩
theorem rule_bed25dc007e5_2 (e : Evidence) :
    review check_bed25dc007e5_2 e = .conflict ↔ conflictFacts check_bed25dc007e5_2 e :=
  conflict_iff check_bed25dc007e5_2 e
example : tests check_bed25dc007e5_2 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第四十二条（节选）　残疾人供养、托养服务机构及其工作人员不得侮辱、虐待、遗弃残疾人。
直接禁止行为
-/
def check_bed25dc007e5_42 : Rule := ⟨.direct, "残疾人供养、托养服务机构及其工作人员", "", "侮辱、虐待、遗弃残疾人"⟩
theorem rule_bed25dc007e5_42 (e : Evidence) :
    review check_bed25dc007e5_42 e = .conflict ↔ conflictFacts check_bed25dc007e5_42 e :=
  conflict_iff check_bed25dc007e5_42 e
example : tests check_bed25dc007e5_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第十九条（节选）　严禁采用技术手段对胎儿进行性别鉴定。
直接禁止行为
-/
def check_9bcc500c60e1_19 : Rule := ⟨.direct, "", "", "采用技术手段对胎儿进行性别鉴定"⟩
theorem rule_9bcc500c60e1_19 (e : Evidence) :
    review check_9bcc500c60e1_19 e = .conflict ↔ conflictFacts check_9bcc500c60e1_19 e :=
  conflict_iff check_9bcc500c60e1_19 e
example : tests check_9bcc500c60e1_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第十一条（节选）　不得在负面清单之外违规增设或者变相设置市场准入许可和限制性条件。
直接禁止行为
-/
def check_5824505e4a11_11 : Rule := ⟨.direct, "", "", "在负面清单之外违规增设或者变相设置市场准入许可和限制性条件"⟩
theorem rule_5824505e4a11_11 (e : Evidence) :
    review check_5824505e4a11_11 e = .conflict ↔ conflictFacts check_5824505e4a11_11 e :=
  conflict_iff check_5824505e4a11_11 e
example : tests check_5824505e4a11_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第四十六条（节选）　禁止利用行政或者刑事手段违法干预经济纠纷和民营经济组织内部事务管理。
直接禁止行为
-/
def check_5824505e4a11_46 : Rule := ⟨.direct, "", "", "利用行政或者刑事手段违法干预经济纠纷和民营经济组织内部事务管理"⟩
theorem rule_5824505e4a11_46 (e : Evidence) :
    review check_5824505e4a11_46 e = .conflict ↔ conflictFacts check_5824505e4a11_46 e :=
  conflict_iff check_5824505e4a11_46 e
example : tests check_5824505e4a11_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee0a3294716e2
原文节选
第二十一条（节选）　禁止在饮用水水源保护区内设置排污口。
直接禁止行为
-/
def check_c8ac1cd755d4_21 : Rule := ⟨.direct, "", "", "在饮用水水源保护区内设置排污口"⟩
theorem rule_c8ac1cd755d4_21 (e : Evidence) :
    review check_c8ac1cd755d4_21 e = .conflict ↔ conflictFacts check_c8ac1cd755d4_21 e :=
  conflict_iff check_c8ac1cd755d4_21 e
example : tests check_c8ac1cd755d4_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第二十一条（节选）　禁止在江河、湖泊等天然水域捕捞大鲵、秦岭细鳞鲑、川陕哲罗鲑、水獭、金钱龟、小鲵等水生野生保护动物。
直接禁止行为
-/
def check_94e5dbdee1f6_21 : Rule := ⟨.direct, "", "", "在江河、湖泊等天然水域捕捞大鲵、秦岭细鳞鲑、川陕哲罗鲑、水獭、金钱龟、小鲵等水生野生保护动物"⟩
theorem rule_94e5dbdee1f6_21 (e : Evidence) :
    review check_94e5dbdee1f6_21 e = .conflict ↔ conflictFacts check_94e5dbdee1f6_21 e :=
  conflict_iff check_94e5dbdee1f6_21 e
example : tests check_94e5dbdee1f6_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第二十六条（节选）　禁止在开放水域养殖、投放外来物种和其他非本地物种种质资源。
直接禁止行为
-/
def check_94e5dbdee1f6_26 : Rule := ⟨.direct, "", "", "在开放水域养殖、投放外来物种和其他非本地物种种质资源"⟩
theorem rule_94e5dbdee1f6_26 (e : Evidence) :
    review check_94e5dbdee1f6_26 e = .conflict ↔ conflictFacts check_94e5dbdee1f6_26 e :=
  conflict_iff check_94e5dbdee1f6_26 e
example : tests check_94e5dbdee1f6_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第十七条（节选）　禁止雇用他人冒名献血。
直接禁止行为
-/
def check_ab29e1352fde_17 : Rule := ⟨.direct, "", "", "雇用他人冒名献血"⟩
theorem rule_ab29e1352fde_17 (e : Evidence) :
    review check_ab29e1352fde_17 e = .conflict ↔ conflictFacts check_ab29e1352fde_17 e :=
  conflict_iff check_ab29e1352fde_17 e
example : tests check_ab29e1352fde_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第三十一条（节选）　任何组织或者个人未经红十字会授权不得使用红十字标志和名称。
须事先办理手续
-/
def check_16098ed68b90_31 : Rule := ⟨.prior .procedure, "任何组织或者个人未经红十字会授权", "未经红十字会授权", "使用红十字标志和名称"⟩
theorem rule_16098ed68b90_31 (e : Evidence) :
    review check_16098ed68b90_31 e = .conflict ↔ conflictFacts check_16098ed68b90_31 e :=
  conflict_iff check_16098ed68b90_31 e
example : tests check_16098ed68b90_31 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c510b105e5
原文节选
第十一条（节选）　任何人不得篡改、隐匿或者销毁保存期限内的原始统计记录和统计台账。
直接禁止行为
-/
def check_6130e969ab9d_11 : Rule := ⟨.direct, "任何人", "", "篡改、隐匿或者销毁保存期限内的原始统计记录和统计台账"⟩
theorem rule_6130e969ab9d_11 (e : Evidence) :
    review check_6130e969ab9d_11 e = .conflict ↔ conflictFacts check_6130e969ab9d_11 e :=
  conflict_iff check_6130e969ab9d_11 e
example : tests check_6130e969ab9d_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第三条（节选）　禁止歧视、侮辱、虐待或者遗弃老年人。
直接禁止行为
-/
def check_d8db80da7842_3 : Rule := ⟨.direct, "", "", "歧视、侮辱、虐待或者遗弃老年人"⟩
theorem rule_d8db80da7842_3 (e : Evidence) :
    review check_d8db80da7842_3 e = .conflict ↔ conflictFacts check_d8db80da7842_3 e :=
  conflict_iff check_d8db80da7842_3 e
example : tests check_d8db80da7842_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第十二条（节选）　赡养人、扶养人不得以放弃继承权或者老年人离婚、再婚以及其他原因而拒绝履行法定的赡养、扶养义务。
直接禁止行为
-/
def check_d8db80da7842_12 : Rule := ⟨.direct, "赡养人、扶养人", "", "以放弃继承权或者老年人离婚、再婚以及其他原因而拒绝履行法定的赡养、扶养义务"⟩
theorem rule_d8db80da7842_12 (e : Evidence) :
    review check_d8db80da7842_12 e = .conflict ↔ conflictFacts check_d8db80da7842_12 e :=
  conflict_iff check_d8db80da7842_12 e
example : tests check_d8db80da7842_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第十七条（节选）　子女或者其他亲属不得干涉老年人的婚姻自由和再婚后的家庭生活。
直接禁止行为
-/
def check_d8db80da7842_17 : Rule := ⟨.direct, "子女或者其他亲属", "", "干涉老年人的婚姻自由和再婚后的家庭生活"⟩
theorem rule_d8db80da7842_17 (e : Evidence) :
    review check_d8db80da7842_17 e = .conflict ↔ conflictFacts check_d8db80da7842_17 e :=
  conflict_iff check_d8db80da7842_17 e
example : tests check_d8db80da7842_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第十三条（节选）　在草原承包期内，不得擅自对承包经营者使用的草原进行调整。
擅自行为限制
-/
def check_f7d01ea47b07_13 : Rule := ⟨.unilateral, "在草原承包期内，", "擅自", "对承包经营者使用的草原进行调整"⟩
theorem rule_f7d01ea47b07_13 (e : Evidence) :
    review check_f7d01ea47b07_13 e = .conflict ↔ conflictFacts check_f7d01ea47b07_13 e :=
  conflict_iff check_f7d01ea47b07_13 e
example : tests check_f7d01ea47b07_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第二十七条（节选）　禁止任何单位和个人无证生产和经营草种；
直接禁止行为
-/
def check_f7d01ea47b07_27 : Rule := ⟨.direct, "", "", "任何单位和个人无证生产和经营草种"⟩
theorem rule_f7d01ea47b07_27 (e : Evidence) :
    review check_f7d01ea47b07_27 e = .conflict ↔ conflictFacts check_f7d01ea47b07_27 e :=
  conflict_iff check_f7d01ea47b07_27 e
example : tests check_f7d01ea47b07_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第四十条（节选）　禁止开垦草原。
直接禁止行为
-/
def check_f7d01ea47b07_40 : Rule := ⟨.direct, "", "", "开垦草原"⟩
theorem rule_f7d01ea47b07_40 (e : Evidence) :
    review check_f7d01ea47b07_40 e = .conflict ↔ conflictFacts check_f7d01ea47b07_40 e :=
  conflict_iff check_f7d01ea47b07_40 e
example : tests check_f7d01ea47b07_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第四十二条（节选）　禁止向草原倾倒垃圾、废渣或者排放油、污水以及其他破坏草原植被的有害物质。
直接禁止行为
-/
def check_f7d01ea47b07_42 : Rule := ⟨.direct, "", "", "向草原倾倒垃圾、废渣或者排放油、污水以及其他破坏草原植被的有害物质"⟩
theorem rule_f7d01ea47b07_42 (e : Evidence) :
    review check_f7d01ea47b07_42 e = .conflict ↔ conflictFacts check_f7d01ea47b07_42 e :=
  conflict_iff check_f7d01ea47b07_42 e
example : tests check_f7d01ea47b07_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第十条（节选）　机动车不得违反规定加装、改装和使用高音装置、镜面反光遮阳膜、非车灯闪光设备和其他影响道路交通安全的灯光设备。
直接禁止行为
-/
def check_d4eb0b0ee6bd_10 : Rule := ⟨.direct, "机动车", "", "违反规定加装、改装和使用高音装置、镜面反光遮阳膜、非车灯闪光设备和其他影响道路交通安全的灯光设备"⟩
theorem rule_d4eb0b0ee6bd_10 (e : Evidence) :
    review check_d4eb0b0ee6bd_10 e = .conflict ↔ conflictFacts check_d4eb0b0ee6bd_10 e :=
  conflict_iff check_d4eb0b0ee6bd_10 e
example : tests check_d4eb0b0ee6bd_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第十八条（节选）　非下肢残疾的人不得驾驶残疾人机动轮椅车。
直接禁止行为
-/
def check_d4eb0b0ee6bd_18 : Rule := ⟨.direct, "非下肢残疾的人", "", "驾驶残疾人机动轮椅车"⟩
theorem rule_d4eb0b0ee6bd_18 (e : Evidence) :
    review check_d4eb0b0ee6bd_18 e = .conflict ↔ conflictFacts check_d4eb0b0ee6bd_18 e :=
  conflict_iff check_d4eb0b0ee6bd_18 e
example : tests check_d4eb0b0ee6bd_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第二十四条（节选）　自行车、人力三轮车不得加装动力装置；
直接禁止行为
-/
def check_d4eb0b0ee6bd_24 : Rule := ⟨.direct, "自行车、人力三轮车", "", "加装动力装置"⟩
theorem rule_d4eb0b0ee6bd_24 (e : Evidence) :
    review check_d4eb0b0ee6bd_24 e = .conflict ↔ conflictFacts check_d4eb0b0ee6bd_24 e :=
  conflict_iff check_d4eb0b0ee6bd_24 e
example : tests check_d4eb0b0ee6bd_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第四十八条（节选）　机动车驾驶人不得在道路上驾驶机动车追逐竞驶。
直接禁止行为
-/
def check_d4eb0b0ee6bd_48 : Rule := ⟨.direct, "机动车驾驶人", "", "在道路上驾驶机动车追逐竞驶"⟩
theorem rule_d4eb0b0ee6bd_48 (e : Evidence) :
    review check_d4eb0b0ee6bd_48 e = .conflict ↔ conflictFacts check_d4eb0b0ee6bd_48 e :=
  conflict_iff check_d4eb0b0ee6bd_48 e
example : tests check_d4eb0b0ee6bd_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第七十九条（节选）　不得给公安机关交通管理部门下达或者变相下达罚款指标；
直接禁止行为
-/
def check_d4eb0b0ee6bd_79 : Rule := ⟨.direct, "", "", "给公安机关交通管理部门下达或者变相下达罚款指标"⟩
theorem rule_d4eb0b0ee6bd_79 (e : Evidence) :
    review check_d4eb0b0ee6bd_79 e = .conflict ↔ conflictFacts check_d4eb0b0ee6bd_79 e :=
  conflict_iff check_d4eb0b0ee6bd_79 e
example : tests check_d4eb0b0ee6bd_79 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第十三条（节选）　禁止在沙化土地上砍挖灌木、药材及其他固沙植物。
直接禁止行为
-/
def check_b330a62c6896_13 : Rule := ⟨.direct, "", "", "在沙化土地上砍挖灌木、药材及其他固沙植物"⟩
theorem rule_b330a62c6896_13 (e : Evidence) :
    review check_b330a62c6896_13 e = .conflict ↔ conflictFacts check_b330a62c6896_13 e :=
  conflict_iff check_b330a62c6896_13 e
example : tests check_b330a62c6896_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第十四条（节选）　禁止在沙化土地上放牧。
直接禁止行为
-/
def check_b330a62c6896_14 : Rule := ⟨.direct, "", "", "在沙化土地上放牧"⟩
theorem rule_b330a62c6896_14 (e : Evidence) :
    review check_b330a62c6896_14 e = .conflict ↔ conflictFacts check_b330a62c6896_14 e :=
  conflict_iff check_b330a62c6896_14 e
example : tests check_b330a62c6896_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第二十三条（节选）　林业行政主管部门依法对防沙治沙单位防沙治沙责任落实情况进行监督检查，任何单位和个人不得干涉和阻拦。
直接禁止行为
-/
def check_b330a62c6896_23 : Rule := ⟨.direct, "林业行政主管部门依法对防沙治沙单位防沙治沙责任落实情况进行监督检查，任何单位和个人", "", "干涉和阻拦"⟩
theorem rule_b330a62c6896_23 (e : Evidence) :
    review check_b330a62c6896_23 e = .conflict ↔ conflictFacts check_b330a62c6896_23 e :=
  conflict_iff check_b330a62c6896_23 e
example : tests check_b330a62c6896_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防沙治沙法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd5014bfe1497
原文节选
第二十六条（节选）　防沙治沙资金实行专款专用，任何单位和个人不得截留、挪用。
直接禁止行为
-/
def check_b330a62c6896_26 : Rule := ⟨.direct, "防沙治沙资金实行专款专用，任何单位和个人", "", "截留、挪用"⟩
theorem rule_b330a62c6896_26 (e : Evidence) :
    review check_b330a62c6896_26 e = .conflict ↔ conflictFacts check_b330a62c6896_26 e :=
  conflict_iff check_b330a62c6896_26 e
example : tests check_b330a62c6896_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第十三条（节选）　防洪规划保留区内不得建设与防洪无关的工程设施。
直接禁止行为
-/
def check_0fe6b905fee2_13 : Rule := ⟨.direct, "防洪规划保留区内", "", "建设与防洪无关的工程设施"⟩
theorem rule_0fe6b905fee2_13 (e : Evidence) :
    review check_0fe6b905fee2_13 e = .conflict ↔ conflictFacts check_0fe6b905fee2_13 e :=
  conflict_iff check_0fe6b905fee2_13 e
example : tests check_0fe6b905fee2_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第二十条（节选）　非经西安市人民政府批准，不得在西安市新城广场、钟楼周围盘道内举行集会、游行、示威。
直接禁止行为
-/
def check_a67d45cffd37_20 : Rule := ⟨.direct, "非经西安市人民政府批准，", "", "在西安市新城广场、钟楼周围盘道内举行集会、游行、示威"⟩
theorem rule_a67d45cffd37_20 (e : Evidence) :
    review check_a67d45cffd37_20 e = .conflict ↔ conflictFacts check_a67d45cffd37_20 e :=
  conflict_iff check_a67d45cffd37_20 e
example : tests check_a67d45cffd37_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第二十五条（节选）　外国人在本省行政区域内未经主管机关批准不得参加本省公民举行的集会、游行、示威。
须事先取得批准
-/
def check_a67d45cffd37_25 : Rule := ⟨.prior .approval, "外国人在本省行政区域内未经主管机关批准", "未经主管机关批准", "参加本省公民举行的集会、游行、示威"⟩
theorem rule_a67d45cffd37_25 (e : Evidence) :
    review check_a67d45cffd37_25 e = .conflict ↔ conflictFacts check_a67d45cffd37_25 e :=
  conflict_iff check_a67d45cffd37_25 e
example : tests check_a67d45cffd37_25 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第十五条（节选）　用人单位、公共就业服务机构和人力资源中介服务机构、公众媒体发布招聘信息或者广告，不得包含就业歧视的内容。
直接禁止行为
-/
def check_561be661a124_15 : Rule := ⟨.direct, "用人单位、公共就业服务机构和人力资源中介服务机构、公众媒体发布招聘信息或者广告，", "", "包含就业歧视的内容"⟩
theorem rule_561be661a124_15 (e : Evidence) :
    review check_561be661a124_15 e = .conflict ↔ conflictFacts check_561be661a124_15 e :=
  conflict_iff check_561be661a124_15 e
example : tests check_561be661a124_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd50af097164f
原文节选
第十九条（节选）　农村劳动者进城就业享有与城镇劳动者平等的劳动权利，不得对农村劳动者进城就业设置地域、户籍等歧视性限制。
直接禁止行为
-/
def check_561be661a124_19 : Rule := ⟨.direct, "农村劳动者进城就业享有与城镇劳动者平等的劳动权利，", "", "对农村劳动者进城就业设置地域、户籍等歧视性限制"⟩
theorem rule_561be661a124_19 (e : Evidence) :
    review check_561be661a124_19 e = .conflict ↔ conflictFacts check_561be661a124_19 e :=
  conflict_iff check_561be661a124_19 e
example : tests check_561be661a124_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第二十三条（节选）　在延安革命旧址的保护范围和建设控制地带内，不得建设污染延安革命旧址及其环境的设施。
直接禁止行为
-/
def check_d3a5f625d69f_23 : Rule := ⟨.direct, "在延安革命旧址的保护范围和建设控制地带内，", "", "建设污染延安革命旧址及其环境的设施"⟩
theorem rule_d3a5f625d69f_23 (e : Evidence) :
    review check_d3a5f625d69f_23 e = .conflict ↔ conflictFacts check_d3a5f625d69f_23 e :=
  conflict_iff check_d3a5f625d69f_23 e
example : tests check_d3a5f625d69f_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第二十三条（节选）　不得在建设工程承包发包中行贿受贿。
直接禁止行为
-/
def check_7e62a9b07b49_23 : Rule := ⟨.direct, "", "", "在建设工程承包发包中行贿受贿"⟩
theorem rule_7e62a9b07b49_23 (e : Evidence) :
    review check_7e62a9b07b49_23 e = .conflict ↔ conflictFacts check_7e62a9b07b49_23 e :=
  conflict_iff check_7e62a9b07b49_23 e
example : tests check_7e62a9b07b49_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第二十九条（节选）　禁止在建设工程上使用不符合质量标准和设计要求的建筑材料、建筑构配件和设备。
直接禁止行为
-/
def check_7e62a9b07b49_29 : Rule := ⟨.direct, "", "", "在建设工程上使用不符合质量标准和设计要求的建筑材料、建筑构配件和设备"⟩
theorem rule_7e62a9b07b49_29 (e : Evidence) :
    review check_7e62a9b07b49_29 e = .conflict ↔ conflictFacts check_7e62a9b07b49_29 e :=
  conflict_iff check_7e62a9b07b49_29 e
example : tests check_7e62a9b07b49_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第三十条（节选）　发包单位未经施工承包单位同意，不得超越合同约定指定承包单位购入用于工程的材料、构配件、设备或指定材料、构配件、设备的生产厂家或供应商。
须事先取得同意
-/
def check_7e62a9b07b49_30 : Rule := ⟨.prior .consent, "发包单位未经施工承包单位同意，", "未经施工承包单位同意", "超越合同约定指定承包单位购入用于工程的材料、构配件、设备或指定材料、构配件、设备的生产厂家或供应商"⟩
theorem rule_7e62a9b07b49_30 (e : Evidence) :
    review check_7e62a9b07b49_30 e = .conflict ↔ conflictFacts check_7e62a9b07b49_30 e :=
  conflict_iff check_7e62a9b07b49_30 e
example : tests check_7e62a9b07b49_30 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb53d07f96
原文节选
第四十四条（节选）　招标代理单位不得与承包单位有隶属关系或经营性业务关系。
直接禁止行为
-/
def check_7e62a9b07b49_44 : Rule := ⟨.direct, "招标代理单位", "", "与承包单位有隶属关系或经营性业务关系"⟩
theorem rule_7e62a9b07b49_44 (e : Evidence) :
    review check_7e62a9b07b49_44 e = .conflict ↔ conflictFacts check_7e62a9b07b49_44 e :=
  conflict_iff check_7e62a9b07b49_44 e
example : tests check_7e62a9b07b49_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第十七条（节选）　建设单位不得明示或者暗示施工单位使用不合格的建筑材料、建筑构配件和设备。
直接禁止行为
-/
def check_942a65b11222_17 : Rule := ⟨.direct, "建设单位", "", "明示或者暗示施工单位使用不合格的建筑材料、建筑构配件和设备"⟩
theorem rule_942a65b11222_17 (e : Evidence) :
    review check_942a65b11222_17 e = .conflict ↔ conflictFacts check_942a65b11222_17 e :=
  conflict_iff check_942a65b11222_17 e
example : tests check_942a65b11222_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0126c8
原文节选
第三十五条（节选）　禁止在建设工程中使用不符合质量标准和设计要求的建筑材料、建筑构配件和设备。
直接禁止行为
-/
def check_942a65b11222_35 : Rule := ⟨.direct, "", "", "在建设工程中使用不符合质量标准和设计要求的建筑材料、建筑构配件和设备"⟩
theorem rule_942a65b11222_35 (e : Evidence) :
    review check_942a65b11222_35 e = .conflict ↔ conflictFacts check_942a65b11222_35 e :=
  conflict_iff check_942a65b11222_35 e
example : tests check_942a65b11222_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第六条（节选）　律师依法执业受法律保护，任何组织和个人不得侵害律师合法权益。
直接禁止行为
-/
def check_90dd1051502b_6 : Rule := ⟨.direct, "律师依法执业受法律保护，任何组织和个人", "", "侵害律师合法权益"⟩
theorem rule_90dd1051502b_6 (e : Evidence) :
    review check_90dd1051502b_6 e = .conflict ↔ conflictFacts check_90dd1051502b_6 e :=
  conflict_iff check_90dd1051502b_6 e
example : tests check_90dd1051502b_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第二十三条（节选）　律师事务所和律师不得以诋毁其他律师事务所、律师或者支付介绍费等不正当手段承揽业务。
直接禁止行为
-/
def check_90dd1051502b_23 : Rule := ⟨.direct, "律师事务所和律师", "", "以诋毁其他律师事务所、律师或者支付介绍费等不正当手段承揽业务"⟩
theorem rule_90dd1051502b_23 (e : Evidence) :
    review check_90dd1051502b_23 e = .conflict ↔ conflictFacts check_90dd1051502b_23 e :=
  conflict_iff check_90dd1051502b_23 e
example : tests check_90dd1051502b_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第三十条（节选）　在有条件使用中水的地方，禁止将自来水作为公共设施保洁、道路洒水、洗车、绿化和景观用水。
直接禁止行为
-/
def check_3d8e0b707c23_30 : Rule := ⟨.direct, "在有条件使用中水的地方，", "", "将自来水作为公共设施保洁、道路洒水、洗车、绿化和景观用水"⟩
theorem rule_3d8e0b707c23_30 (e : Evidence) :
    review check_3d8e0b707c23_30 e = .conflict ↔ conflictFacts check_3d8e0b707c23_30 e :=
  conflict_iff check_3d8e0b707c23_30 e
example : tests check_3d8e0b707c23_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第三十三条（节选）　禁止损毁耕地烧砖。
直接禁止行为
-/
def check_3d8e0b707c23_33 : Rule := ⟨.direct, "", "", "损毁耕地烧砖"⟩
theorem rule_3d8e0b707c23_33 (e : Evidence) :
    review check_3d8e0b707c23_33 e = .conflict ↔ conflictFacts check_3d8e0b707c23_33 e :=
  conflict_iff check_3d8e0b707c23_33 e
example : tests check_3d8e0b707c23_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第三十九条（节选）　倡导宾馆减少提供一次性用品，禁止餐饮业提供一次性筷子。
直接禁止行为
-/
def check_3d8e0b707c23_39 : Rule := ⟨.direct, "倡导宾馆减少提供一次性用品，", "", "餐饮业提供一次性筷子"⟩
theorem rule_3d8e0b707c23_39 (e : Evidence) :
    review check_3d8e0b707c23_39 e = .conflict ↔ conflictFacts check_3d8e0b707c23_39 e :=
  conflict_iff check_3d8e0b707c23_39 e
example : tests check_3d8e0b707c23_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd4fae0a7133e
原文节选
第四十八条（节选）　禁止将报废机动车、明令淘汰的机电设备等涉及公共安全的产品重新拼装或者翻新出售。
直接禁止行为
-/
def check_3d8e0b707c23_48 : Rule := ⟨.direct, "", "", "将报废机动车、明令淘汰的机电设备等涉及公共安全的产品重新拼装或者翻新出售"⟩
theorem rule_3d8e0b707c23_48 (e : Evidence) :
    review check_3d8e0b707c23_48 e = .conflict ↔ conflictFacts check_3d8e0b707c23_48 e :=
  conflict_iff check_3d8e0b707c23_48 e
example : tests check_3d8e0b707c23_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第十七条（节选）　备案不得收取任何费用。
直接禁止行为
-/
def check_0dc05f45e9b9_17 : Rule := ⟨.direct, "备案", "", "收取任何费用"⟩
theorem rule_0dc05f45e9b9_17 (e : Evidence) :
    review check_0dc05f45e9b9_17 e = .conflict ↔ conflictFacts check_0dc05f45e9b9_17 e :=
  conflict_iff check_0dc05f45e9b9_17 e
example : tests check_0dc05f45e9b9_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省新型墙体材料发展应用条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4fbdf49477b
原文节选
第十八条（节选）　禁止新建、扩建黏土实心砖生产企业。
直接禁止行为
-/
def check_0dc05f45e9b9_18 : Rule := ⟨.direct, "", "", "新建、扩建黏土实心砖生产企业"⟩
theorem rule_0dc05f45e9b9_18 (e : Evidence) :
    review check_0dc05f45e9b9_18 e = .conflict ↔ conflictFacts check_0dc05f45e9b9_18 e :=
  conflict_iff check_0dc05f45e9b9_18 e
example : tests check_0dc05f45e9b9_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第四十七条（节选）　禁止强行出售联票、套票。
直接禁止行为
-/
def check_115f71d614de_47 : Rule := ⟨.direct, "", "", "强行出售联票、套票"⟩
theorem rule_115f71d614de_47 (e : Evidence) :
    review check_115f71d614de_47 e = .conflict ↔ conflictFacts check_115f71d614de_47 e :=
  conflict_iff check_115f71d614de_47 e
example : tests check_115f71d614de_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第四十九条（节选）　旅游经营者的营销计划、销售渠道、客户名单等经营信息，任何单位和个人不得以非法方式获取、使用或者披露。
直接禁止行为
-/
def check_115f71d614de_49 : Rule := ⟨.direct, "旅游经营者的营销计划、销售渠道、客户名单等经营信息，任何单位和个人", "", "以非法方式获取、使用或者披露"⟩
theorem rule_115f71d614de_49 (e : Evidence) :
    review check_115f71d614de_49 e = .conflict ↔ conflictFacts check_115f71d614de_49 e :=
  conflict_iff check_115f71d614de_49 e
example : tests check_115f71d614de_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54d75a4e7db6
原文节选
第二十二条（节选）　候选人及其近亲属不得担任监票人、计票人。
直接禁止行为
-/
def check_9aa1d2537adf_22 : Rule := ⟨.direct, "候选人及其近亲属", "", "担任监票人、计票人"⟩
theorem rule_9aa1d2537adf_22 (e : Evidence) :
    review check_9aa1d2537adf_22 e = .conflict ↔ conflictFacts check_9aa1d2537adf_22 e :=
  conflict_iff check_9aa1d2537adf_22 e
example : tests check_9aa1d2537adf_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第十条（节选）　禁止利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为。
直接禁止行为
-/
def check_68fd06760ad0_10 : Rule := ⟨.direct, "", "", "利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为"⟩
theorem rule_68fd06760ad0_10 (e : Evidence) :
    review check_68fd06760ad0_10 e = .conflict ↔ conflictFacts check_68fd06760ad0_10 e :=
  conflict_iff check_68fd06760ad0_10 e
example : tests check_68fd06760ad0_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第八条（节选）　禁止任何单位和个人破坏、侵占森林风景资源。
直接禁止行为
-/
def check_47c4715ba7f8_8 : Rule := ⟨.direct, "", "", "任何单位和个人破坏、侵占森林风景资源"⟩
theorem rule_47c4715ba7f8_8 (e : Evidence) :
    review check_47c4715ba7f8_8 e = .conflict ↔ conflictFacts check_47c4715ba7f8_8 e :=
  conflict_iff check_47c4715ba7f8_8 e
example : tests check_47c4715ba7f8_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第十九条（节选）　禁止任何单位和个人非法采集野生植物或者破坏其生长环境。
直接禁止行为
-/
def check_d5a3e04a9e1a_19 : Rule := ⟨.direct, "", "", "任何单位和个人非法采集野生植物或者破坏其生长环境"⟩
theorem rule_d5a3e04a9e1a_19 (e : Evidence) :
    review check_d5a3e04a9e1a_19 e = .conflict ↔ conflictFacts check_d5a3e04a9e1a_19 e :=
  conflict_iff check_d5a3e04a9e1a_19 e
example : tests check_d5a3e04a9e1a_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第四十一条（节选）　禁止收购、加工、存储、运输明知是盗伐、滥伐等非法来源的林木。
直接禁止行为
-/
def check_d5a3e04a9e1a_41 : Rule := ⟨.direct, "", "", "收购、加工、存储、运输明知是盗伐、滥伐等非法来源的林木"⟩
theorem rule_d5a3e04a9e1a_41 (e : Evidence) :
    review check_d5a3e04a9e1a_41 e = .conflict ↔ conflictFacts check_d5a3e04a9e1a_41 e :=
  conflict_iff check_d5a3e04a9e1a_41 e
example : tests check_d5a3e04a9e1a_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第十一条（节选）　保障要素不具备，增加群众及企业负担、政府债务风险和涉稳风险等项目不得列入民生实事候选项目。
直接禁止行为
-/
def check_5eb254539494_11 : Rule := ⟨.direct, "保障要素不具备，增加群众及企业负担、政府债务风险和涉稳风险等项目", "", "列入民生实事候选项目"⟩
theorem rule_5eb254539494_11 (e : Evidence) :
    review check_5eb254539494_11 e = .conflict ↔ conflictFacts check_5eb254539494_11 e :=
  conflict_iff check_5eb254539494_11 e
example : tests check_5eb254539494_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第十八条（节选）　其他任何组织或者个人不得向社会发布公众气象预报和灾害性天气警报。
直接禁止行为
-/
def check_b8f78d49542e_18 : Rule := ⟨.direct, "其他任何组织或者个人", "", "向社会发布公众气象预报和灾害性天气警报"⟩
theorem rule_b8f78d49542e_18 (e : Evidence) :
    review check_b8f78d49542e_18 e = .conflict ↔ conflictFacts check_b8f78d49542e_18 e :=
  conflict_iff check_b8f78d49542e_18 e
example : tests check_b8f78d49542e_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7e22261039
原文节选
第三十一条（节选）　升放气球不得妨碍气象探测活动和航空安全。
直接禁止行为
-/
def check_b8f78d49542e_31 : Rule := ⟨.direct, "升放气球", "", "妨碍气象探测活动和航空安全"⟩
theorem rule_b8f78d49542e_31 (e : Evidence) :
    review check_b8f78d49542e_31 e = .conflict ↔ conflictFacts check_b8f78d49542e_31 e :=
  conflict_iff check_b8f78d49542e_31 e
example : tests check_b8f78d49542e_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第十五条（节选）　禁止在崩塌、滑坡危险区和泥石流易发区从事取土、挖砂、开矿、采石等可能造成水土流失的活动。
直接禁止行为
-/
def check_882d21ad74e2_15 : Rule := ⟨.direct, "", "", "在崩塌、滑坡危险区和泥石流易发区从事取土、挖砂、开矿、采石等可能造成水土流失的活动"⟩
theorem rule_882d21ad74e2_15 (e : Evidence) :
    review check_882d21ad74e2_15 e = .conflict ↔ conflictFacts check_882d21ad74e2_15 e :=
  conflict_iff check_882d21ad74e2_15 e
example : tests check_882d21ad74e2_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第十六条（节选）　禁止在二十五度以上的陡坡地开垦种植农作物。
直接禁止行为
-/
def check_882d21ad74e2_16 : Rule := ⟨.direct, "", "", "在二十五度以上的陡坡地开垦种植农作物"⟩
theorem rule_882d21ad74e2_16 (e : Evidence) :
    review check_882d21ad74e2_16 e = .conflict ↔ conflictFacts check_882d21ad74e2_16 e :=
  conflict_iff check_882d21ad74e2_16 e
example : tests check_882d21ad74e2_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第十二条（节选）　未经有关各方所在地人民政府或共同的上一级人民政府同意，禁止任何单位或个人在边界河、库、渠、井的管理范围和保护范围内修建挑水、挡水、蓄水、抽水、排水等工程。
须事先取得同意
-/
def check_7b5cea3799a4_12 : Rule := ⟨.prior .consent, "未经有关各方所在地人民政府或共同的上一级人民政府同意，", "未经有关各方所在地人民政府或共同的上一级人民政府同意", "任何单位或个人在边界河、库、渠、井的管理范围和保护范围内修建挑水、挡水、蓄水、抽水、排水等工程"⟩
theorem rule_7b5cea3799a4_12 (e : Evidence) :
    review check_7b5cea3799a4_12 e = .conflict ↔ conflictFacts check_7b5cea3799a4_12 e :=
  conflict_iff check_7b5cea3799a4_12 e
example : tests check_7b5cea3799a4_12 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第十一条（节选）　设立专用水文测站，不得与国家基本水文测站重复；
直接禁止行为
-/
def check_8b6c80f213af_11 : Rule := ⟨.direct, "设立专用水文测站，", "", "与国家基本水文测站重复"⟩
theorem rule_8b6c80f213af_11 (e : Evidence) :
    review check_8b6c80f213af_11 e = .conflict ↔ conflictFacts check_8b6c80f213af_11 e :=
  conflict_iff check_8b6c80f213af_11 e
example : tests check_8b6c80f213af_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省水文条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f00e3d333d93
原文节选
第十七条（节选）　禁止任何其他单位和个人发布水文情报预报。
直接禁止行为
-/
def check_8b6c80f213af_17 : Rule := ⟨.direct, "", "", "任何其他单位和个人发布水文情报预报"⟩
theorem rule_8b6c80f213af_17 (e : Evidence) :
    review check_8b6c80f213af_17 e = .conflict ↔ conflictFacts check_8b6c80f213af_17 e :=
  conflict_iff check_8b6c80f213af_17 e
example : tests check_8b6c80f213af_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第四十条（节选）　禁止擅自设置、迁移、撤销渡口。
擅自行为限制
-/
def check_6a6d80b280cc_40 : Rule := ⟨.unilateral, "", "擅自", "设置、迁移、撤销渡口"⟩
theorem rule_6a6d80b280cc_40 (e : Evidence) :
    review check_6a6d80b280cc_40 e = .conflict ↔ conflictFacts check_6a6d80b280cc_40 e :=
  conflict_iff check_6a6d80b280cc_40 e
example : tests check_6a6d80b280cc_40 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第十二条（节选）　禁止通过裂隙、溶洞、渗坑、灌注、渗井、暗管、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行水污染防治设施等逃避监管的方式排放水污染物。
直接禁止行为
-/
def check_57107dad1d56_12 : Rule := ⟨.direct, "", "", "通过裂隙、溶洞、渗坑、灌注、渗井、暗管、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行水污染防治设施等逃避监管的方式排放水污染物"⟩
theorem rule_57107dad1d56_12 (e : Evidence) :
    review check_57107dad1d56_12 e = .conflict ↔ conflictFacts check_57107dad1d56_12 e :=
  conflict_iff check_57107dad1d56_12 e
example : tests check_57107dad1d56_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
