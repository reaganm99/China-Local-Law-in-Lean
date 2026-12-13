import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第七条（节选）　在五当召保护范围和建设控制地带依法设立的保护标志和界桩，任何单位和个人不得擅自移动和破坏。
禁止事项正反记录核对
-/
def check_4028106d266e_7 : Rule :=
  ⟨"在五当召保护范围和建设控制地带依法设立的保护标志和界桩，任何单位和个人", .ban, "擅自移动和破坏"⟩
theorem rule_4028106d266e_7 (e : Evidence) :
    (review check_4028106d266e_7 e = present check_4028106d266e_7.mode ↔ eligible check_4028106d266e_7 e ∧
      e.confirms check_4028106d266e_7.conduct = .yes ∧ e.refutes check_4028106d266e_7.conduct = .no) ∧
    (review check_4028106d266e_7 e = absent check_4028106d266e_7.mode ↔ eligible check_4028106d266e_7 e ∧
      e.confirms check_4028106d266e_7.conduct = .no ∧ e.refutes check_4028106d266e_7.conduct = .yes) ∧
    (review check_4028106d266e_7 e = .conflict ↔ eligible check_4028106d266e_7 e ∧
      e.confirms check_4028106d266e_7.conduct = .yes ∧ e.refutes check_4028106d266e_7.conduct = .yes) :=
  outcomes check_4028106d266e_7 e
example : tests check_4028106d266e_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第六十一条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_3cb1c0258161_61 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_3cb1c0258161_61 (e : Evidence) :
    (review check_3cb1c0258161_61 e = present check_3cb1c0258161_61.mode ↔ eligible check_3cb1c0258161_61 e ∧
      e.confirms check_3cb1c0258161_61.conduct = .yes ∧ e.refutes check_3cb1c0258161_61.conduct = .no) ∧
    (review check_3cb1c0258161_61 e = absent check_3cb1c0258161_61.mode ↔ eligible check_3cb1c0258161_61 e ∧
      e.confirms check_3cb1c0258161_61.conduct = .no ∧ e.refutes check_3cb1c0258161_61.conduct = .yes) ∧
    (review check_3cb1c0258161_61 e = .conflict ↔ eligible check_3cb1c0258161_61 e ∧
      e.confirms check_3cb1c0258161_61.conduct = .yes ∧ e.refutes check_3cb1c0258161_61.conduct = .yes) :=
  outcomes check_3cb1c0258161_61 e
example : tests check_3cb1c0258161_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第七十条（节选）　市人民代表大会认为必要时，可以组织关于特定问题的调查委员会。
可选事项正反记录核对
-/
def check_d46332588422_70 : Rule :=
  ⟨"市人民代表大会认为必要时，", .choice, "组织关于特定问题的调查委员会"⟩
theorem rule_d46332588422_70 (e : Evidence) :
    (review check_d46332588422_70 e = present check_d46332588422_70.mode ↔ eligible check_d46332588422_70 e ∧
      e.confirms check_d46332588422_70.conduct = .yes ∧ e.refutes check_d46332588422_70.conduct = .no) ∧
    (review check_d46332588422_70 e = absent check_d46332588422_70.mode ↔ eligible check_d46332588422_70 e ∧
      e.confirms check_d46332588422_70.conduct = .no ∧ e.refutes check_d46332588422_70.conduct = .yes) ∧
    (review check_d46332588422_70 e = .conflict ↔ eligible check_d46332588422_70 e ∧
      e.confirms check_d46332588422_70.conduct = .yes ∧ e.refutes check_d46332588422_70.conduct = .yes) :=
  outcomes check_d46332588422_70 e
example : tests check_d46332588422_70 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第九条（节选）　市、旗县区人民政府及其有关部门应当坚持绿色发展理念，建立健全绿色低碳发展机制，为市场主体绿色转型提供便利服务，依法推动市场主体提高竞争力。
应为事项正反记录核对
-/
def check_bdab6769688f_9 : Rule :=
  ⟨"市、旗县区人民政府及其有关部门", .duty, "坚持绿色发展理念，建立健全绿色低碳发展机制，为市场主体绿色转型提供便利服务，依法推动市场主体提高竞争力"⟩
theorem rule_bdab6769688f_9 (e : Evidence) :
    (review check_bdab6769688f_9 e = present check_bdab6769688f_9.mode ↔ eligible check_bdab6769688f_9 e ∧
      e.confirms check_bdab6769688f_9.conduct = .yes ∧ e.refutes check_bdab6769688f_9.conduct = .no) ∧
    (review check_bdab6769688f_9 e = absent check_bdab6769688f_9.mode ↔ eligible check_bdab6769688f_9 e ∧
      e.confirms check_bdab6769688f_9.conduct = .no ∧ e.refutes check_bdab6769688f_9.conduct = .yes) ∧
    (review check_bdab6769688f_9 e = .conflict ↔ eligible check_bdab6769688f_9 e ∧
      e.confirms check_bdab6769688f_9.conduct = .yes ∧ e.refutes check_bdab6769688f_9.conduct = .yes) :=
  outcomes check_bdab6769688f_9 e
example : tests check_bdab6769688f_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第二十三条（节选）　市、旗县区人民政府及其有关部门应当建立完善惠企政策机制，动态梳理各类惠企政策并按办理类型分类管理，通过一个平台集中公布、精准推送。
应为事项正反记录核对
-/
def check_bdab6769688f_23 : Rule :=
  ⟨"市、旗县区人民政府及其有关部门", .duty, "建立完善惠企政策机制，动态梳理各类惠企政策并按办理类型分类管理，通过一个平台集中公布、精准推送"⟩
theorem rule_bdab6769688f_23 (e : Evidence) :
    (review check_bdab6769688f_23 e = present check_bdab6769688f_23.mode ↔ eligible check_bdab6769688f_23 e ∧
      e.confirms check_bdab6769688f_23.conduct = .yes ∧ e.refutes check_bdab6769688f_23.conduct = .no) ∧
    (review check_bdab6769688f_23 e = absent check_bdab6769688f_23.mode ↔ eligible check_bdab6769688f_23 e ∧
      e.confirms check_bdab6769688f_23.conduct = .no ∧ e.refutes check_bdab6769688f_23.conduct = .yes) ∧
    (review check_bdab6769688f_23 e = .conflict ↔ eligible check_bdab6769688f_23 e ∧
      e.confirms check_bdab6769688f_23.conduct = .yes ∧ e.refutes check_bdab6769688f_23.conduct = .yes) :=
  outcomes check_bdab6769688f_23 e
example : tests check_bdab6769688f_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第五十二条（节选）　市、旗县区人民政府及其有关部门应当整合律师、公证、司法鉴定、调解、仲裁等公共法律服务资源，加快推进公共法律服务体系建设，全面提升公共法律服务能力和水平，为优化营商环境提供全方位法律服务。
应为事项正反记录核对
-/
def check_bdab6769688f_52 : Rule :=
  ⟨"市、旗县区人民政府及其有关部门", .duty, "整合律师、公证、司法鉴定、调解、仲裁等公共法律服务资源，加快推进公共法律服务体系建设，全面提升公共法律服务能力和水平，为优化营商环境提供全方位法律服务"⟩
theorem rule_bdab6769688f_52 (e : Evidence) :
    (review check_bdab6769688f_52 e = present check_bdab6769688f_52.mode ↔ eligible check_bdab6769688f_52 e ∧
      e.confirms check_bdab6769688f_52.conduct = .yes ∧ e.refutes check_bdab6769688f_52.conduct = .no) ∧
    (review check_bdab6769688f_52 e = absent check_bdab6769688f_52.mode ↔ eligible check_bdab6769688f_52 e ∧
      e.confirms check_bdab6769688f_52.conduct = .no ∧ e.refutes check_bdab6769688f_52.conduct = .yes) ∧
    (review check_bdab6769688f_52 e = .conflict ↔ eligible check_bdab6769688f_52 e ∧
      e.confirms check_bdab6769688f_52.conduct = .yes ∧ e.refutes check_bdab6769688f_52.conduct = .yes) :=
  outcomes check_bdab6769688f_52 e
example : tests check_bdab6769688f_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第三十二条（节选）　劳动保障、工商、银行等部门应当将用人单位拖欠或者克扣劳动者工资和严重干扰、阻挠、抗拒监督检查等违法行为，记入企业诚信评价信息系统，并定期向社会公布。
应为事项正反记录核对
-/
def check_14d503fd401a_32 : Rule :=
  ⟨"劳动保障、工商、银行等部门", .duty, "将用人单位拖欠或者克扣劳动者工资和严重干扰、阻挠、抗拒监督检查等违法行为，记入企业诚信评价信息系统，并定期向社会公布"⟩
theorem rule_14d503fd401a_32 (e : Evidence) :
    (review check_14d503fd401a_32 e = present check_14d503fd401a_32.mode ↔ eligible check_14d503fd401a_32 e ∧
      e.confirms check_14d503fd401a_32.conduct = .yes ∧ e.refutes check_14d503fd401a_32.conduct = .no) ∧
    (review check_14d503fd401a_32 e = absent check_14d503fd401a_32.mode ↔ eligible check_14d503fd401a_32 e ∧
      e.confirms check_14d503fd401a_32.conduct = .no ∧ e.refutes check_14d503fd401a_32.conduct = .yes) ∧
    (review check_14d503fd401a_32 e = .conflict ↔ eligible check_14d503fd401a_32 e ∧
      e.confirms check_14d503fd401a_32.conduct = .yes ∧ e.refutes check_14d503fd401a_32.conduct = .yes) :=
  outcomes check_14d503fd401a_32 e
example : tests check_14d503fd401a_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第十八条（节选）　市、旗县区人民政府地名行政主管部门汇集出版本行政区域内经各级人民政府或者地名行政主管部门以及专业部门批准和审定的标准地名图书，其中专业设施名称有关专业部门可以汇集出版单行本。
可选事项正反记录核对
-/
def check_be39493878b4_18 : Rule :=
  ⟨"市、旗县区人民政府地名行政主管部门汇集出版本行政区域内经各级人民政府或者地名行政主管部门以及专业部门批准和审定的标准地名图书，其中专业设施名称有关专业部门", .choice, "汇集出版单行本"⟩
theorem rule_be39493878b4_18 (e : Evidence) :
    (review check_be39493878b4_18 e = present check_be39493878b4_18.mode ↔ eligible check_be39493878b4_18 e ∧
      e.confirms check_be39493878b4_18.conduct = .yes ∧ e.refutes check_be39493878b4_18.conduct = .no) ∧
    (review check_be39493878b4_18 e = absent check_be39493878b4_18.mode ↔ eligible check_be39493878b4_18 e ∧
      e.confirms check_be39493878b4_18.conduct = .no ∧ e.refutes check_be39493878b4_18.conduct = .yes) ∧
    (review check_be39493878b4_18 e = .conflict ↔ eligible check_be39493878b4_18 e ∧
      e.confirms check_be39493878b4_18.conduct = .yes ∧ e.refutes check_be39493878b4_18.conduct = .yes) :=
  outcomes check_be39493878b4_18 e
example : tests check_be39493878b4_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第二十条（节选）　控制性详细规划应当根据各阶段城镇新区开发和旧区改造的重点，分片区、分阶段编制，并覆盖规划区内的建设用地。
应为事项正反记录核对
-/
def check_4bcc27febdad_20 : Rule :=
  ⟨"控制性详细规划", .duty, "根据各阶段城镇新区开发和旧区改造的重点，分片区、分阶段编制，并覆盖规划区内的建设用地"⟩
theorem rule_4bcc27febdad_20 (e : Evidence) :
    (review check_4bcc27febdad_20 e = present check_4bcc27febdad_20.mode ↔ eligible check_4bcc27febdad_20 e ∧
      e.confirms check_4bcc27febdad_20.conduct = .yes ∧ e.refutes check_4bcc27febdad_20.conduct = .no) ∧
    (review check_4bcc27febdad_20 e = absent check_4bcc27febdad_20.mode ↔ eligible check_4bcc27febdad_20 e ∧
      e.confirms check_4bcc27febdad_20.conduct = .no ∧ e.refutes check_4bcc27febdad_20.conduct = .yes) ∧
    (review check_4bcc27febdad_20 e = .conflict ↔ eligible check_4bcc27febdad_20 e ∧
      e.confirms check_4bcc27febdad_20.conduct = .yes ∧ e.refutes check_4bcc27febdad_20.conduct = .yes) :=
  outcomes check_4bcc27febdad_20 e
example : tests check_4bcc27febdad_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第五十三条（节选）　新建、扩建、改建建筑物、构筑物毗邻各类规划控制线的，应当按照法律、法规、规章的规定和国家标准、技术规范合理退让规划控制线。
应为事项正反记录核对
-/
def check_4bcc27febdad_53 : Rule :=
  ⟨"新建、扩建、改建建筑物、构筑物毗邻各类规划控制线的，", .duty, "按照法律、法规、规章的规定和国家标准、技术规范合理退让规划控制线"⟩
theorem rule_4bcc27febdad_53 (e : Evidence) :
    (review check_4bcc27febdad_53 e = present check_4bcc27febdad_53.mode ↔ eligible check_4bcc27febdad_53 e ∧
      e.confirms check_4bcc27febdad_53.conduct = .yes ∧ e.refutes check_4bcc27febdad_53.conduct = .no) ∧
    (review check_4bcc27febdad_53 e = absent check_4bcc27febdad_53.mode ↔ eligible check_4bcc27febdad_53 e ∧
      e.confirms check_4bcc27febdad_53.conduct = .no ∧ e.refutes check_4bcc27febdad_53.conduct = .yes) ∧
    (review check_4bcc27febdad_53 e = .conflict ↔ eligible check_4bcc27febdad_53 e ∧
      e.confirms check_4bcc27febdad_53.conduct = .yes ∧ e.refutes check_4bcc27febdad_53.conduct = .yes) :=
  outcomes check_4bcc27febdad_53 e
example : tests check_4bcc27febdad_53 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第二十五条（节选）　取得城市公共汽车线路运营权的运营企业，应当自取得运营权之日起六个月内，按照线路特许经营协议的约定开始线路运营。
应为事项正反记录核对
-/
def check_843d252c2bb0_25 : Rule :=
  ⟨"取得城市公共汽车线路运营权的运营企业，", .duty, "自取得运营权之日起六个月内，按照线路特许经营协议的约定开始线路运营"⟩
theorem rule_843d252c2bb0_25 (e : Evidence) :
    (review check_843d252c2bb0_25 e = present check_843d252c2bb0_25.mode ↔ eligible check_843d252c2bb0_25 e ∧
      e.confirms check_843d252c2bb0_25.conduct = .yes ∧ e.refutes check_843d252c2bb0_25.conduct = .no) ∧
    (review check_843d252c2bb0_25 e = absent check_843d252c2bb0_25.mode ↔ eligible check_843d252c2bb0_25 e ∧
      e.confirms check_843d252c2bb0_25.conduct = .no ∧ e.refutes check_843d252c2bb0_25.conduct = .yes) ∧
    (review check_843d252c2bb0_25 e = .conflict ↔ eligible check_843d252c2bb0_25 e ∧
      e.confirms check_843d252c2bb0_25.conduct = .yes ∧ e.refutes check_843d252c2bb0_25.conduct = .yes) :=
  outcomes check_843d252c2bb0_25 e
example : tests check_843d252c2bb0_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f606ffa704ffb
原文节选
第四十五条（节选）　市、旗县区人民政府以及相关部门应当对完成政府指令性运输任务成绩突出，文明服务成绩显著，有救死扶伤、见义勇为等先进事迹的运营企业和相关人员予以表彰。
应为事项正反记录核对
-/
def check_843d252c2bb0_45 : Rule :=
  ⟨"市、旗县区人民政府以及相关部门", .duty, "对完成政府指令性运输任务成绩突出，文明服务成绩显著，有救死扶伤、见义勇为等先进事迹的运营企业和相关人员予以表彰"⟩
theorem rule_843d252c2bb0_45 (e : Evidence) :
    (review check_843d252c2bb0_45 e = present check_843d252c2bb0_45.mode ↔ eligible check_843d252c2bb0_45 e ∧
      e.confirms check_843d252c2bb0_45.conduct = .yes ∧ e.refutes check_843d252c2bb0_45.conduct = .no) ∧
    (review check_843d252c2bb0_45 e = absent check_843d252c2bb0_45.mode ↔ eligible check_843d252c2bb0_45 e ∧
      e.confirms check_843d252c2bb0_45.conduct = .no ∧ e.refutes check_843d252c2bb0_45.conduct = .yes) ∧
    (review check_843d252c2bb0_45 e = .conflict ↔ eligible check_843d252c2bb0_45 e ∧
      e.confirms check_843d252c2bb0_45.conduct = .yes ∧ e.refutes check_843d252c2bb0_45.conduct = .yes) :=
  outcomes check_843d252c2bb0_45 e
example : tests check_843d252c2bb0_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第十三条（节选）　市和石拐区、白云鄂博矿区、土默特右旗、达尔罕茂明安联合旗、固阳县人民政府城市更新主管部门应当会同有关部门，根据优先级、资金保障、社会需求等因素，从城市更新项目库中筛选项目，编制城市更新年度实施计划，推动实施。
应为事项正反记录核对
-/
def check_ece0151f5db6_13 : Rule :=
  ⟨"市和石拐区、白云鄂博矿区、土默特右旗、达尔罕茂明安联合旗、固阳县人民政府城市更新主管部门", .duty, "会同有关部门，根据优先级、资金保障、社会需求等因素，从城市更新项目库中筛选项目，编制城市更新年度实施计划，推动实施"⟩
theorem rule_ece0151f5db6_13 (e : Evidence) :
    (review check_ece0151f5db6_13 e = present check_ece0151f5db6_13.mode ↔ eligible check_ece0151f5db6_13 e ∧
      e.confirms check_ece0151f5db6_13.conduct = .yes ∧ e.refutes check_ece0151f5db6_13.conduct = .no) ∧
    (review check_ece0151f5db6_13 e = absent check_ece0151f5db6_13.mode ↔ eligible check_ece0151f5db6_13 e ∧
      e.confirms check_ece0151f5db6_13.conduct = .no ∧ e.refutes check_ece0151f5db6_13.conduct = .yes) ∧
    (review check_ece0151f5db6_13 e = .conflict ↔ eligible check_ece0151f5db6_13 e ∧
      e.confirms check_ece0151f5db6_13.conduct = .yes ∧ e.refutes check_ece0151f5db6_13.conduct = .yes) :=
  outcomes check_ece0151f5db6_13 e
example : tests check_ece0151f5db6_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第五十条（节选）　市、旗县区人民政府财政、审计等部门应当对城市更新项目的财政资金筹集、使用、管理以及项目建设运营等相关经济活动实施监督，对资金使用情况进行绩效评价。
应为事项正反记录核对
-/
def check_ece0151f5db6_50 : Rule :=
  ⟨"市、旗县区人民政府财政、审计等部门", .duty, "对城市更新项目的财政资金筹集、使用、管理以及项目建设运营等相关经济活动实施监督，对资金使用情况进行绩效评价"⟩
theorem rule_ece0151f5db6_50 (e : Evidence) :
    (review check_ece0151f5db6_50 e = present check_ece0151f5db6_50.mode ↔ eligible check_ece0151f5db6_50 e ∧
      e.confirms check_ece0151f5db6_50.conduct = .yes ∧ e.refutes check_ece0151f5db6_50.conduct = .no) ∧
    (review check_ece0151f5db6_50 e = absent check_ece0151f5db6_50.mode ↔ eligible check_ece0151f5db6_50 e ∧
      e.confirms check_ece0151f5db6_50.conduct = .no ∧ e.refutes check_ece0151f5db6_50.conduct = .yes) ∧
    (review check_ece0151f5db6_50 e = .conflict ↔ eligible check_ece0151f5db6_50 e ∧
      e.confirms check_ece0151f5db6_50.conduct = .yes ∧ e.refutes check_ece0151f5db6_50.conduct = .yes) :=
  outcomes check_ece0151f5db6_50 e
example : tests check_ece0151f5db6_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第五十一条（节选）　市、旗县区人民政府城市更新主管部门及其他负有城市更新工作职责的部门应当按照本条例及市人民政府规定的职责权限建立健全相应的工作制度，提高工作效率，提升工作效能。
应为事项正反记录核对
-/
def check_ece0151f5db6_51 : Rule :=
  ⟨"市、旗县区人民政府城市更新主管部门及其他负有城市更新工作职责的部门", .duty, "按照本条例及市人民政府规定的职责权限建立健全相应的工作制度，提高工作效率，提升工作效能"⟩
theorem rule_ece0151f5db6_51 (e : Evidence) :
    (review check_ece0151f5db6_51 e = present check_ece0151f5db6_51.mode ↔ eligible check_ece0151f5db6_51 e ∧
      e.confirms check_ece0151f5db6_51.conduct = .yes ∧ e.refutes check_ece0151f5db6_51.conduct = .no) ∧
    (review check_ece0151f5db6_51 e = absent check_ece0151f5db6_51.mode ↔ eligible check_ece0151f5db6_51 e ∧
      e.confirms check_ece0151f5db6_51.conduct = .no ∧ e.refutes check_ece0151f5db6_51.conduct = .yes) ∧
    (review check_ece0151f5db6_51 e = .conflict ↔ eligible check_ece0151f5db6_51 e ∧
      e.confirms check_ece0151f5db6_51.conduct = .yes ∧ e.refutes check_ece0151f5db6_51.conduct = .yes) :=
  outcomes check_ece0151f5db6_51 e
example : tests check_ece0151f5db6_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第三十二条（节选）　重型货车集中停放场所的经营者，应当对停放场所和出入口道路采用硬化等措施防治扬尘污染。
应为事项正反记录核对
-/
def check_c5a1cc5473a8_32 : Rule :=
  ⟨"重型货车集中停放场所的经营者，", .duty, "对停放场所和出入口道路采用硬化等措施防治扬尘污染"⟩
theorem rule_c5a1cc5473a8_32 (e : Evidence) :
    (review check_c5a1cc5473a8_32 e = present check_c5a1cc5473a8_32.mode ↔ eligible check_c5a1cc5473a8_32 e ∧
      e.confirms check_c5a1cc5473a8_32.conduct = .yes ∧ e.refutes check_c5a1cc5473a8_32.conduct = .no) ∧
    (review check_c5a1cc5473a8_32 e = absent check_c5a1cc5473a8_32.mode ↔ eligible check_c5a1cc5473a8_32 e ∧
      e.confirms check_c5a1cc5473a8_32.conduct = .no ∧ e.refutes check_c5a1cc5473a8_32.conduct = .yes) ∧
    (review check_c5a1cc5473a8_32 e = .conflict ↔ eligible check_c5a1cc5473a8_32 e ∧
      e.confirms check_c5a1cc5473a8_32.conduct = .yes ∧ e.refutes check_c5a1cc5473a8_32.conduct = .yes) :=
  outcomes check_c5a1cc5473a8_32 e
example : tests check_c5a1cc5473a8_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第四十八条（节选）　经济困难需要法律援助或者司法救助的妇女，当地法律援助机构或者人民法院应当给予帮助，依法为其提供法律援助或者司法救助。
应为事项正反记录核对
-/
def check_a0e9d924ed5c_48 : Rule :=
  ⟨"经济困难需要法律援助或者司法救助的妇女，当地法律援助机构或者人民法院", .duty, "给予帮助，依法为其提供法律援助或者司法救助"⟩
theorem rule_a0e9d924ed5c_48 (e : Evidence) :
    (review check_a0e9d924ed5c_48 e = present check_a0e9d924ed5c_48.mode ↔ eligible check_a0e9d924ed5c_48 e ∧
      e.confirms check_a0e9d924ed5c_48.conduct = .yes ∧ e.refutes check_a0e9d924ed5c_48.conduct = .no) ∧
    (review check_a0e9d924ed5c_48 e = absent check_a0e9d924ed5c_48.mode ↔ eligible check_a0e9d924ed5c_48 e ∧
      e.confirms check_a0e9d924ed5c_48.conduct = .no ∧ e.refutes check_a0e9d924ed5c_48.conduct = .yes) ∧
    (review check_a0e9d924ed5c_48 e = .conflict ↔ eligible check_a0e9d924ed5c_48 e ∧
      e.confirms check_a0e9d924ed5c_48.conduct = .yes ∧ e.refutes check_a0e9d924ed5c_48.conduct = .yes) :=
  outcomes check_a0e9d924ed5c_48 e
example : tests check_a0e9d924ed5c_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第五十二条（节选）　城镇排水主管部门应当根据申请，在有效期届满前作出决定。
应为事项正反记录核对
-/
def check_2adbdcce9b70_52 : Rule :=
  ⟨"城镇排水主管部门", .duty, "根据申请，在有效期届满前作出决定"⟩
theorem rule_2adbdcce9b70_52 (e : Evidence) :
    (review check_2adbdcce9b70_52 e = present check_2adbdcce9b70_52.mode ↔ eligible check_2adbdcce9b70_52 e ∧
      e.confirms check_2adbdcce9b70_52.conduct = .yes ∧ e.refutes check_2adbdcce9b70_52.conduct = .no) ∧
    (review check_2adbdcce9b70_52 e = absent check_2adbdcce9b70_52.mode ↔ eligible check_2adbdcce9b70_52 e ∧
      e.confirms check_2adbdcce9b70_52.conduct = .no ∧ e.refutes check_2adbdcce9b70_52.conduct = .yes) ∧
    (review check_2adbdcce9b70_52 e = .conflict ↔ eligible check_2adbdcce9b70_52 e ∧
      e.confirms check_2adbdcce9b70_52.conduct = .yes ∧ e.refutes check_2adbdcce9b70_52.conduct = .yes) :=
  outcomes check_2adbdcce9b70_52 e
example : tests check_2adbdcce9b70_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第二十八条（节选）　志愿服务对象应当根据志愿服务协议的约定，按照服务的内容和特点，保障志愿者在安全的环境下开展服务。
应为事项正反记录核对
-/
def check_194f17f0e88d_28 : Rule :=
  ⟨"志愿服务对象", .duty, "根据志愿服务协议的约定，按照服务的内容和特点，保障志愿者在安全的环境下开展服务"⟩
theorem rule_194f17f0e88d_28 (e : Evidence) :
    (review check_194f17f0e88d_28 e = present check_194f17f0e88d_28.mode ↔ eligible check_194f17f0e88d_28 e ∧
      e.confirms check_194f17f0e88d_28.conduct = .yes ∧ e.refutes check_194f17f0e88d_28.conduct = .no) ∧
    (review check_194f17f0e88d_28 e = absent check_194f17f0e88d_28.mode ↔ eligible check_194f17f0e88d_28 e ∧
      e.confirms check_194f17f0e88d_28.conduct = .no ∧ e.refutes check_194f17f0e88d_28.conduct = .yes) ∧
    (review check_194f17f0e88d_28 e = .conflict ↔ eligible check_194f17f0e88d_28 e ∧
      e.confirms check_194f17f0e88d_28.conduct = .yes ∧ e.refutes check_194f17f0e88d_28.conduct = .yes) :=
  outcomes check_194f17f0e88d_28 e
example : tests check_194f17f0e88d_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第九条（节选）　父母或者其他监护人应当学习家庭教育知识，掌握正确的教育和监护方法，以健康的思想、良好的行为和科学的方法教育、影响未成年人，帮助和引导未成年人树立正确的人生观、价值观，养成良好的思想品德和行为习惯。
应为事项正反记录核对
-/
def check_99d6c6655cee_9 : Rule :=
  ⟨"父母或者其他监护人", .duty, "学习家庭教育知识，掌握正确的教育和监护方法，以健康的思想、良好的行为和科学的方法教育、影响未成年人，帮助和引导未成年人树立正确的人生观、价值观，养成良好的思想品德和行为习惯"⟩
theorem rule_99d6c6655cee_9 (e : Evidence) :
    (review check_99d6c6655cee_9 e = present check_99d6c6655cee_9.mode ↔ eligible check_99d6c6655cee_9 e ∧
      e.confirms check_99d6c6655cee_9.conduct = .yes ∧ e.refutes check_99d6c6655cee_9.conduct = .no) ∧
    (review check_99d6c6655cee_9 e = absent check_99d6c6655cee_9.mode ↔ eligible check_99d6c6655cee_9 e ∧
      e.confirms check_99d6c6655cee_9.conduct = .no ∧ e.refutes check_99d6c6655cee_9.conduct = .yes) ∧
    (review check_99d6c6655cee_9 e = .conflict ↔ eligible check_99d6c6655cee_9 e ∧
      e.confirms check_99d6c6655cee_9.conduct = .yes ∧ e.refutes check_99d6c6655cee_9.conduct = .yes) :=
  outcomes check_99d6c6655cee_9 e
example : tests check_99d6c6655cee_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286855602704
原文节选
第二十一条（节选）　市和旗县区人民政府应当开发适合残疾人就业的公益性岗位。
应为事项正反记录核对
-/
def check_b020486b7c59_21 : Rule :=
  ⟨"市和旗县区人民政府", .duty, "开发适合残疾人就业的公益性岗位"⟩
theorem rule_b020486b7c59_21 (e : Evidence) :
    (review check_b020486b7c59_21 e = present check_b020486b7c59_21.mode ↔ eligible check_b020486b7c59_21 e ∧
      e.confirms check_b020486b7c59_21.conduct = .yes ∧ e.refutes check_b020486b7c59_21.conduct = .no) ∧
    (review check_b020486b7c59_21 e = absent check_b020486b7c59_21.mode ↔ eligible check_b020486b7c59_21 e ∧
      e.confirms check_b020486b7c59_21.conduct = .no ∧ e.refutes check_b020486b7c59_21.conduct = .yes) ∧
    (review check_b020486b7c59_21 e = .conflict ↔ eligible check_b020486b7c59_21 e ∧
      e.confirms check_b020486b7c59_21.conduct = .yes ∧ e.refutes check_b020486b7c59_21.conduct = .yes) :=
  outcomes check_b020486b7c59_21 e
example : tests check_b020486b7c59_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第十七条（节选）　采用集体讨论形式的，应当于会议召开前十五日通知全体业主，同时告知相关的嘎查村民委员会、居民委员会。
应为事项正反记录核对
-/
def check_e2279b50fbf3_17 : Rule :=
  ⟨"采用集体讨论形式的，", .duty, "于会议召开前十五日通知全体业主，同时告知相关的嘎查村民委员会、居民委员会"⟩
theorem rule_e2279b50fbf3_17 (e : Evidence) :
    (review check_e2279b50fbf3_17 e = present check_e2279b50fbf3_17.mode ↔ eligible check_e2279b50fbf3_17 e ∧
      e.confirms check_e2279b50fbf3_17.conduct = .yes ∧ e.refutes check_e2279b50fbf3_17.conduct = .no) ∧
    (review check_e2279b50fbf3_17 e = absent check_e2279b50fbf3_17.mode ↔ eligible check_e2279b50fbf3_17 e ∧
      e.confirms check_e2279b50fbf3_17.conduct = .no ∧ e.refutes check_e2279b50fbf3_17.conduct = .yes) ∧
    (review check_e2279b50fbf3_17 e = .conflict ↔ eligible check_e2279b50fbf3_17 e ∧
      e.confirms check_e2279b50fbf3_17.conduct = .yes ∧ e.refutes check_e2279b50fbf3_17.conduct = .yes) :=
  outcomes check_e2279b50fbf3_17 e
example : tests check_e2279b50fbf3_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第三十三条（节选）　业主大会决定收取占用费的，可以委托物业服务人代为收取。
可选事项正反记录核对
-/
def check_e2279b50fbf3_33 : Rule :=
  ⟨"业主大会决定收取占用费的，", .choice, "委托物业服务人代为收取"⟩
theorem rule_e2279b50fbf3_33 (e : Evidence) :
    (review check_e2279b50fbf3_33 e = present check_e2279b50fbf3_33.mode ↔ eligible check_e2279b50fbf3_33 e ∧
      e.confirms check_e2279b50fbf3_33.conduct = .yes ∧ e.refutes check_e2279b50fbf3_33.conduct = .no) ∧
    (review check_e2279b50fbf3_33 e = absent check_e2279b50fbf3_33.mode ↔ eligible check_e2279b50fbf3_33 e ∧
      e.confirms check_e2279b50fbf3_33.conduct = .no ∧ e.refutes check_e2279b50fbf3_33.conduct = .yes) ∧
    (review check_e2279b50fbf3_33 e = .conflict ↔ eligible check_e2279b50fbf3_33 e ∧
      e.confirms check_e2279b50fbf3_33.conduct = .yes ∧ e.refutes check_e2279b50fbf3_33.conduct = .yes) :=
  outcomes check_e2279b50fbf3_33 e
example : tests check_e2279b50fbf3_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543dae81d4fad
原文节选
第三十四条（节选）　供水、供电、供热、供气、通信、有线电视等单位，应当负责物业管理区域内分户终端计量装置及其以外设施设备或者入户端口以外设施设备的维修、养护、更新，并承担相关费用。
应为事项正反记录核对
-/
def check_e2279b50fbf3_34 : Rule :=
  ⟨"供水、供电、供热、供气、通信、有线电视等单位，", .duty, "负责物业管理区域内分户终端计量装置及其以外设施设备或者入户端口以外设施设备的维修、养护、更新，并承担相关费用"⟩
theorem rule_e2279b50fbf3_34 (e : Evidence) :
    (review check_e2279b50fbf3_34 e = present check_e2279b50fbf3_34.mode ↔ eligible check_e2279b50fbf3_34 e ∧
      e.confirms check_e2279b50fbf3_34.conduct = .yes ∧ e.refutes check_e2279b50fbf3_34.conduct = .no) ∧
    (review check_e2279b50fbf3_34 e = absent check_e2279b50fbf3_34.mode ↔ eligible check_e2279b50fbf3_34 e ∧
      e.confirms check_e2279b50fbf3_34.conduct = .no ∧ e.refutes check_e2279b50fbf3_34.conduct = .yes) ∧
    (review check_e2279b50fbf3_34 e = .conflict ↔ eligible check_e2279b50fbf3_34 e ∧
      e.confirms check_e2279b50fbf3_34.conduct = .yes ∧ e.refutes check_e2279b50fbf3_34.conduct = .yes) :=
  outcomes check_e2279b50fbf3_34 e
example : tests check_e2279b50fbf3_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第二十六条（节选）　有关单位对从事科普合作，参加科普学术交流、进行科普研究等活动的人员，应当给予支持。
应为事项正反记录核对
-/
def check_db1eac3e8e24_26 : Rule :=
  ⟨"有关单位对从事科普合作，参加科普学术交流、进行科普研究等活动的人员，", .duty, "给予支持"⟩
theorem rule_db1eac3e8e24_26 (e : Evidence) :
    (review check_db1eac3e8e24_26 e = present check_db1eac3e8e24_26.mode ↔ eligible check_db1eac3e8e24_26 e ∧
      e.confirms check_db1eac3e8e24_26.conduct = .yes ∧ e.refutes check_db1eac3e8e24_26.conduct = .no) ∧
    (review check_db1eac3e8e24_26 e = absent check_db1eac3e8e24_26.mode ↔ eligible check_db1eac3e8e24_26 e ∧
      e.confirms check_db1eac3e8e24_26.conduct = .no ∧ e.refutes check_db1eac3e8e24_26.conduct = .yes) ∧
    (review check_db1eac3e8e24_26 e = .conflict ↔ eligible check_db1eac3e8e24_26 e ∧
      e.confirms check_db1eac3e8e24_26.conduct = .yes ∧ e.refutes check_db1eac3e8e24_26.conduct = .yes) :=
  outcomes check_db1eac3e8e24_26 e
example : tests check_db1eac3e8e24_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbbdc4bb4360
原文节选
第三条（节选）　老年人权益保障工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持政府主导、社会参与、全民行动的原则。
应为事项正反记录核对
-/
def check_a54a85d9a01c_3 : Rule :=
  ⟨"老年人权益保障工作", .duty, "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持政府主导、社会参与、全民行动的原则"⟩
theorem rule_a54a85d9a01c_3 (e : Evidence) :
    (review check_a54a85d9a01c_3 e = present check_a54a85d9a01c_3.mode ↔ eligible check_a54a85d9a01c_3 e ∧
      e.confirms check_a54a85d9a01c_3.conduct = .yes ∧ e.refutes check_a54a85d9a01c_3.conduct = .no) ∧
    (review check_a54a85d9a01c_3 e = absent check_a54a85d9a01c_3.mode ↔ eligible check_a54a85d9a01c_3 e ∧
      e.confirms check_a54a85d9a01c_3.conduct = .no ∧ e.refutes check_a54a85d9a01c_3.conduct = .yes) ∧
    (review check_a54a85d9a01c_3 e = .conflict ↔ eligible check_a54a85d9a01c_3 e ∧
      e.confirms check_a54a85d9a01c_3.conduct = .yes ∧ e.refutes check_a54a85d9a01c_3.conduct = .yes) :=
  outcomes check_a54a85d9a01c_3 e
example : tests check_a54a85d9a01c_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市赛汗塔拉城中草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6d5333c5165c
原文节选
第十八条（节选）　控制保护区内的建设项目应当依法经城中草原行政主管部门会同自然资源、住房和城乡建设、生态环境等部门严格审核，报市人民政府批准后进行。
应为事项正反记录核对
-/
def check_36e36358ffd1_18 : Rule :=
  ⟨"控制保护区内的建设项目", .duty, "依法经城中草原行政主管部门会同自然资源、住房和城乡建设、生态环境等部门严格审核，报市人民政府批准后进行"⟩
theorem rule_36e36358ffd1_18 (e : Evidence) :
    (review check_36e36358ffd1_18 e = present check_36e36358ffd1_18.mode ↔ eligible check_36e36358ffd1_18 e ∧
      e.confirms check_36e36358ffd1_18.conduct = .yes ∧ e.refutes check_36e36358ffd1_18.conduct = .no) ∧
    (review check_36e36358ffd1_18 e = absent check_36e36358ffd1_18.mode ↔ eligible check_36e36358ffd1_18 e ∧
      e.confirms check_36e36358ffd1_18.conduct = .no ∧ e.refutes check_36e36358ffd1_18.conduct = .yes) ∧
    (review check_36e36358ffd1_18 e = .conflict ↔ eligible check_36e36358ffd1_18 e ∧
      e.confirms check_36e36358ffd1_18.conduct = .yes ∧ e.refutes check_36e36358ffd1_18.conduct = .yes) :=
  outcomes check_36e36358ffd1_18 e
example : tests check_36e36358ffd1_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第十八条（节选）　市、旗县区人民政府应当采取建设湿地或者建造水源涵养林、清洁小流域等措施，防止水污染物直接排入饮用水水体，提升水体的自净能力，确保饮用水安全。
应为事项正反记录核对
-/
def check_bf934df222ff_18 : Rule :=
  ⟨"市、旗县区人民政府", .duty, "采取建设湿地或者建造水源涵养林、清洁小流域等措施，防止水污染物直接排入饮用水水体，提升水体的自净能力，确保饮用水安全"⟩
theorem rule_bf934df222ff_18 (e : Evidence) :
    (review check_bf934df222ff_18 e = present check_bf934df222ff_18.mode ↔ eligible check_bf934df222ff_18 e ∧
      e.confirms check_bf934df222ff_18.conduct = .yes ∧ e.refutes check_bf934df222ff_18.conduct = .no) ∧
    (review check_bf934df222ff_18 e = absent check_bf934df222ff_18.mode ↔ eligible check_bf934df222ff_18 e ∧
      e.confirms check_bf934df222ff_18.conduct = .no ∧ e.refutes check_bf934df222ff_18.conduct = .yes) ∧
    (review check_bf934df222ff_18 e = .conflict ↔ eligible check_bf934df222ff_18 e ∧
      e.confirms check_bf934df222ff_18.conduct = .yes ∧ e.refutes check_bf934df222ff_18.conduct = .yes) :=
  outcomes check_bf934df222ff_18 e
example : tests check_bf934df222ff_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
