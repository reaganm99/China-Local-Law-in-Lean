import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第六十六条（节选）　本市人民法院应当依法优化破产案件立案审查机制、执行与破产衔接机制、简化破产案件审理流程和文书，
行动合法性核对
-/
def check_aafa900937ca_66 : Rule := ⟨"本市人民法院", .lawful, "依法", "优化破产案件立案审查机制、执行与破产衔接机制、简化破产案件审理流程和文书"⟩
theorem rule_aafa900937ca_66 (e : Evidence) :
    review check_aafa900937ca_66 e = .met ↔ fulfilled check_aafa900937ca_66 e :=
  met_iff check_aafa900937ca_66 e
example : tests check_aafa900937ca_66 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第六十八条（节选）　市人民政府及其有关部门应当积极推动天府中央法务区建设，
办理程度核对
-/
def check_aafa900937ca_68 : Rule := ⟨"市人民政府及其有关部门", .quality, "积极", "推动天府中央法务区建设"⟩
theorem rule_aafa900937ca_68 (e : Evidence) :
    review check_aafa900937ca_68 e = .met ↔ fulfilled check_aafa900937ca_68 e :=
  met_iff check_aafa900937ca_68 e
example : tests check_aafa900937ca_68 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第十六条（节选）　住房租赁企业、住房租赁经纪机构应当依法办理市场主体登记。
行动合法性核对
-/
def check_5fd4f1b8ea7f_16 : Rule := ⟨"住房租赁企业、住房租赁经纪机构", .lawful, "依法", "办理市场主体登记"⟩
theorem rule_5fd4f1b8ea7f_16 (e : Evidence) :
    review check_5fd4f1b8ea7f_16 e = .met ↔ fulfilled check_5fd4f1b8ea7f_16 e :=
  met_iff check_5fd4f1b8ea7f_16 e
example : tests check_5fd4f1b8ea7f_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第二十六条（节选）　自然人转租他人住房开展住房租赁经营业务，经营规模达到国家规定标准的，应当依法办理住房租赁企业市场主体登记，
行动合法性核对
-/
def check_5fd4f1b8ea7f_26 : Rule := ⟨"自然人转租他人住房开展住房租赁经营业务，经营规模达到国家规定标准的，", .lawful, "依法", "办理住房租赁企业市场主体登记"⟩
theorem rule_5fd4f1b8ea7f_26 (e : Evidence) :
    review check_5fd4f1b8ea7f_26 e = .met ↔ fulfilled check_5fd4f1b8ea7f_26 e :=
  met_iff check_5fd4f1b8ea7f_26 e
example : tests check_5fd4f1b8ea7f_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市促进律师业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15303fa5f2e91
原文节选
第十九条（节选）　律师事务所应当依法开展业务活动，
行动合法性核对
-/
def check_ec88b77a0d40_19 : Rule := ⟨"律师事务所", .lawful, "依法", "开展业务活动"⟩
theorem rule_ec88b77a0d40_19 (e : Evidence) :
    review check_ec88b77a0d40_19 e = .met ↔ fulfilled check_ec88b77a0d40_19 e :=
  met_iff check_ec88b77a0d40_19 e
example : tests check_ec88b77a0d40_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市兴隆湖区域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1393140b91bbd
原文节选
第十六条（节选）　市生态环境、水务、农业等主管部门应当按照职责分工开展兴隆湖区域水资源保护，
行动与明示依据核对
-/
def check_4c9598dcd48e_16 : Rule := ⟨"市生态环境、水务、农业等主管部门", .reference, "按照职责分工", "开展兴隆湖区域水资源保护"⟩
theorem rule_4c9598dcd48e_16 (e : Evidence) :
    review check_4c9598dcd48e_16 e = .met ↔ fulfilled check_4c9598dcd48e_16 e :=
  met_iff check_4c9598dcd48e_16 e
example : tests check_4c9598dcd48e_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第二十七条（节选）　历史建筑保护责任人应当按照消防安全制度和要求落实消防安全措施。
行动与明示依据核对
-/
def check_25e98c4a04dc_27 : Rule := ⟨"历史建筑保护责任人", .reference, "按照消防安全制度和要求", "落实消防安全措施"⟩
theorem rule_25e98c4a04dc_27 (e : Evidence) :
    review check_25e98c4a04dc_27 e = .met ↔ fulfilled check_25e98c4a04dc_27 e :=
  met_iff check_25e98c4a04dc_27 e
example : tests check_25e98c4a04dc_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第三十条（节选）　市、区（市）县房产主管部门应当按照各自职责建立历史建筑档案，
行动与明示依据核对
-/
def check_25e98c4a04dc_30 : Rule := ⟨"市、区（市）县房产主管部门", .reference, "按照各自职责", "建立历史建筑档案"⟩
theorem rule_25e98c4a04dc_30 (e : Evidence) :
    review check_25e98c4a04dc_30 e = .met ↔ fulfilled check_25e98c4a04dc_30 e :=
  met_iff check_25e98c4a04dc_30 e
example : tests check_25e98c4a04dc_30 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第十六条（节选）　建设项目竣工后，规划和自然资源主管部门应当依据规划条件对建设项目绿地率进行复核，
行动与明示依据核对
-/
def check_09c8087cfe6e_16 : Rule := ⟨"建设项目竣工后，规划和自然资源主管部门", .reference, "依据规划条件", "对建设项目绿地率进行复核"⟩
theorem rule_09c8087cfe6e_16 (e : Evidence) :
    review check_09c8087cfe6e_16 e = .met ↔ fulfilled check_09c8087cfe6e_16 e :=
  met_iff check_09c8087cfe6e_16 e
example : tests check_09c8087cfe6e_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第三十条（节选）　地下空间建设项目竣工验收合格后六个月内，建设单位应当按规定移交竣工图、测绘报告等完整的建设工程档案的纸质文本和电子数据。
行动与明示依据核对
-/
def check_0b453f2f8185_30 : Rule := ⟨"地下空间建设项目竣工验收合格后六个月内，建设单位", .reference, "按规定", "移交竣工图、测绘报告等完整的建设工程档案的纸质文本和电子数据"⟩
theorem rule_0b453f2f8185_30 (e : Evidence) :
    review check_0b453f2f8185_30 e = .met ↔ fulfilled check_0b453f2f8185_30 e :=
  met_iff check_0b453f2f8185_30 e
example : tests check_0b453f2f8185_30 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第三十四条（节选）　地下空间建设项目，经批准改变规划用途的，应当依法办理相关手续。
行动合法性核对
-/
def check_0b453f2f8185_34 : Rule := ⟨"地下空间建设项目，经批准改变规划用途的，", .lawful, "依法", "办理相关手续"⟩
theorem rule_0b453f2f8185_34 (e : Evidence) :
    review check_0b453f2f8185_34 e = .met ↔ fulfilled check_0b453f2f8185_34 e :=
  met_iff check_0b453f2f8185_34 e
example : tests check_0b453f2f8185_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第十四条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_13842227fe27_14 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_13842227fe27_14 (e : Evidence) :
    review check_13842227fe27_14 e = .met ↔ fulfilled check_13842227fe27_14 e :=
  met_iff check_13842227fe27_14 e
example : tests check_13842227fe27_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第十二条（节选）　新城建设应当科学确定区域功能和产业结构，
办理程度核对
-/
def check_e8fa2328d344_12 : Rule := ⟨"新城建设", .quality, "科学", "确定区域功能和产业结构"⟩
theorem rule_e8fa2328d344_12 (e : Evidence) :
    review check_e8fa2328d344_12 e = .met ↔ fulfilled check_e8fa2328d344_12 e :=
  met_iff check_e8fa2328d344_12 e
example : tests check_e8fa2328d344_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第四十条（节选）　城乡规划主管部门应当依据规划条件对建设工程设计方案进行审查，
行动与明示依据核对
-/
def check_e8fa2328d344_40 : Rule := ⟨"城乡规划主管部门", .reference, "依据规划条件", "对建设工程设计方案进行审查"⟩
theorem rule_e8fa2328d344_40 (e : Evidence) :
    review check_e8fa2328d344_40 e = .met ↔ fulfilled check_e8fa2328d344_40 e :=
  met_iff check_e8fa2328d344_40 e
example : tests check_e8fa2328d344_40 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第四十一条（节选）　开发利用公共空间的地下空间和地上空间应当依法办理土地利用、规划许可等相关审批手续。
行动合法性核对
-/
def check_e8fa2328d344_41 : Rule := ⟨"开发利用公共空间的地下空间和地上空间", .lawful, "依法", "办理土地利用、规划许可等相关审批手续"⟩
theorem rule_e8fa2328d344_41 (e : Evidence) :
    review check_e8fa2328d344_41 e = .met ↔ fulfilled check_e8fa2328d344_41 e :=
  met_iff check_e8fa2328d344_41 e
example : tests check_e8fa2328d344_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第十五条（节选）　重点地区城市设计的主要景观风貌管理要求应当依法纳入控制性详细规划。
行动合法性核对
-/
def check_9bd4cf5abcf3_15 : Rule := ⟨"重点地区城市设计的主要景观风貌管理要求", .lawful, "依法", "纳入控制性详细规划"⟩
theorem rule_9bd4cf5abcf3_15 (e : Evidence) :
    review check_9bd4cf5abcf3_15 e = .met ↔ fulfilled check_9bd4cf5abcf3_15 e :=
  met_iff check_9bd4cf5abcf3_15 e
example : tests check_9bd4cf5abcf3_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第九条（节选）　市和县（市、区）人民政府及有关部门在推进城市更新活动中，应当充分征求社会公众意见，
办理程度核对
-/
def check_8b551e7085db_9 : Rule := ⟨"市和县（市、区）人民政府及有关部门在推进城市更新活动中，", .quality, "充分", "征求社会公众意见"⟩
theorem rule_8b551e7085db_9 (e : Evidence) :
    review check_8b551e7085db_9 e = .met ↔ fulfilled check_8b551e7085db_9 e :=
  met_iff check_8b551e7085db_9 e
example : tests check_8b551e7085db_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第十六条（节选）　新建、改建、扩建建设项目应当按照标准建设雨水源头减排设施，
行动与明示依据核对
-/
def check_c61c57343173_16 : Rule := ⟨"新建、改建、扩建建设项目", .reference, "按照标准", "建设雨水源头减排设施"⟩
theorem rule_c61c57343173_16 (e : Evidence) :
    review check_c61c57343173_16 e = .met ↔ fulfilled check_c61c57343173_16 e :=
  met_iff check_c61c57343173_16 e
example : tests check_c61c57343173_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第六条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者、因实施大气环境违法行为受到行政处罚的排污单位，其负责的主管人员和其他直接责任人员应当按照规定参加生态环境主管部门组织的环境警示教育培训。
行动与明示依据核对
-/
def check_e5d34c41c2db_6 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者、因实施大气环境违法行为受到行政处罚的排污单位，其负责的主管人员和其他直接责任人员", .reference, "按照规定", "参加生态环境主管部门组织的环境警示教育培训"⟩
theorem rule_e5d34c41c2db_6 (e : Evidence) :
    review check_e5d34c41c2db_6 e = .met ↔ fulfilled check_e5d34c41c2db_6 e :=
  met_iff check_e5d34c41c2db_6 e
example : tests check_e5d34c41c2db_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第十条（节选）　本市在制定国土空间规划时，应当充分考虑对大气环境的影响，
办理程度核对
-/
def check_e5d34c41c2db_10 : Rule := ⟨"本市在制定国土空间规划时，", .quality, "充分", "考虑对大气环境的影响"⟩
theorem rule_e5d34c41c2db_10 (e : Evidence) :
    review check_e5d34c41c2db_10 e = .met ↔ fulfilled check_e5d34c41c2db_10 e :=
  met_iff check_e5d34c41c2db_10 e
example : tests check_e5d34c41c2db_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821d39d63a8
原文节选
第二十一条（节选）　镇（乡）人民政府或街道办事处应当依法对所辖区域内的村民自治章程、村规民约和农村集体经济组织章程进行监督检查。
行动合法性核对
-/
def check_02a158a1f9fd_21 : Rule := ⟨"镇（乡）人民政府或街道办事处", .lawful, "依法", "对所辖区域内的村民自治章程、村规民约和农村集体经济组织章程进行监督检查"⟩
theorem rule_02a158a1f9fd_21 (e : Evidence) :
    review check_02a158a1f9fd_21 e = .met ↔ fulfilled check_02a158a1f9fd_21 e :=
  met_iff check_02a158a1f9fd_21 e
example : tests check_02a158a1f9fd_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第七十三条（节选）　已取得巡游车车辆经营权的个体经营者，应当按照交通运输主管部门的要求接受经营企业的业务管理，
行动与明示依据核对
-/
def check_113683b3c590_73 : Rule := ⟨"已取得巡游车车辆经营权的个体经营者，", .reference, "按照交通运输主管部门的要求", "接受经营企业的业务管理"⟩
theorem rule_113683b3c590_73 (e : Evidence) :
    review check_113683b3c590_73 e = .met ↔ fulfilled check_113683b3c590_73 e :=
  met_iff check_113683b3c590_73 e
example : tests check_113683b3c590_73 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第四十六条（节选）　公共厕所应当规范设置标志。
办理程度核对
-/
def check_20990d653258_46 : Rule := ⟨"公共厕所", .quality, "规范", "设置标志"⟩
theorem rule_20990d653258_46 (e : Evidence) :
    review check_20990d653258_46 e = .met ↔ fulfilled check_20990d653258_46 e :=
  met_iff check_20990d653258_46 e
example : tests check_20990d653258_46 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第十一条（节选）　市政工程设施的设计、施工，应当严格执行相关技术规范。
办理程度核对
-/
def check_9d62371b0773_11 : Rule := ⟨"市政工程设施的设计、施工，", .quality, "严格", "执行相关技术规范"⟩
theorem rule_9d62371b0773_11 (e : Evidence) :
    review check_9d62371b0773_11 e = .met ↔ fulfilled check_9d62371b0773_11 e :=
  met_iff check_9d62371b0773_11 e
example : tests check_9d62371b0773_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第四十一条（节选）　施工现场设置职工食堂的，应当依法办理食品经营行政许可手续，
行动合法性核对
-/
def check_d299359a93b4_41 : Rule := ⟨"施工现场设置职工食堂的，", .lawful, "依法", "办理食品经营行政许可手续"⟩
theorem rule_d299359a93b4_41 (e : Evidence) :
    review check_d299359a93b4_41 e = .met ↔ fulfilled check_d299359a93b4_41 e :=
  met_iff check_d299359a93b4_41 e
example : tests check_d299359a93b4_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d798569f
原文节选
第二十条（节选）　每年十二月四日全国法制宣传日，各部门各单位应当根据法制宣传教育工作的安排开展法制宣传教育专题活动。
行动与明示依据核对
-/
def check_f7b7ac4345d5_20 : Rule := ⟨"每年十二月四日全国法制宣传日，各部门各单位", .reference, "根据法制宣传教育工作的安排", "开展法制宣传教育专题活动"⟩
theorem rule_f7b7ac4345d5_20 (e : Evidence) :
    review check_f7b7ac4345d5_20 e = .met ↔ fulfilled check_f7b7ac4345d5_20 e :=
  met_iff check_f7b7ac4345d5_20 e
example : tests check_f7b7ac4345d5_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第三十一条（节选）　燃气经营者与用户双方应当按照平等自愿、协商一致的原则签订供用气合同，
行动与明示依据核对
-/
def check_4188d2d5268c_31 : Rule := ⟨"燃气经营者与用户双方", .reference, "按照平等自愿、协商一致的原则", "签订供用气合同"⟩
theorem rule_4188d2d5268c_31 (e : Evidence) :
    review check_4188d2d5268c_31 e = .met ↔ fulfilled check_4188d2d5268c_31 e :=
  met_iff check_4188d2d5268c_31 e
example : tests check_4188d2d5268c_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第三十九条（节选）　业主委员会应当按照规定公示业主大会和业主委员会工作经费的收支情况。
行动与明示依据核对
-/
def check_82d30cd49249_39 : Rule := ⟨"业主委员会", .reference, "按照规定", "公示业主大会和业主委员会工作经费的收支情况"⟩
theorem rule_82d30cd49249_39 (e : Evidence) :
    review check_82d30cd49249_39 e = .met ↔ fulfilled check_82d30cd49249_39 e :=
  met_iff check_82d30cd49249_39 e
example : tests check_82d30cd49249_39 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第五十三条（节选）　应急物业服务期间物业服务人应当按照原物业服务合同约定的服务标准提供服务，
行动与明示依据核对
-/
def check_82d30cd49249_53 : Rule := ⟨"应急物业服务期间物业服务人", .reference, "按照原物业服务合同约定的服务标准", "提供服务"⟩
theorem rule_82d30cd49249_53 (e : Evidence) :
    review check_82d30cd49249_53 e = .met ↔ fulfilled check_82d30cd49249_53 e :=
  met_iff check_82d30cd49249_53 e
example : tests check_82d30cd49249_53 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第五十一条（节选）　与环城生态区相邻一百米范围内的建设用地上的建设项目，其建设形态应当按照由低向高逐渐过渡、高低错落的天际轮廓线要求进行控制，
行动与明示依据核对
-/
def check_ab30fc61aa5b_51 : Rule := ⟨"与环城生态区相邻一百米范围内的建设用地上的建设项目，其建设形态", .reference, "按照由低向高逐渐过渡、高低错落的天际轮廓线要求", "进行控制"⟩
theorem rule_ab30fc61aa5b_51 (e : Evidence) :
    review check_ab30fc61aa5b_51 e = .met ↔ fulfilled check_ab30fc61aa5b_51 e :=
  met_iff check_ab30fc61aa5b_51 e
example : tests check_ab30fc61aa5b_51 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第八条（节选）　产生生活垃圾的单位、家庭和个人应当依法承担垃圾产生者责任，
行动合法性核对
-/
def check_2a90d6335968_8 : Rule := ⟨"产生生活垃圾的单位、家庭和个人", .lawful, "依法", "承担垃圾产生者责任"⟩
theorem rule_2a90d6335968_8 (e : Evidence) :
    review check_2a90d6335968_8 e = .met ↔ fulfilled check_2a90d6335968_8 e :=
  met_iff check_2a90d6335968_8 e
example : tests check_2a90d6335968_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第九条（节选）　生活垃圾产生者应当按照规定缴纳生活垃圾处理费。
行动与明示依据核对
-/
def check_2a90d6335968_9 : Rule := ⟨"生活垃圾产生者", .reference, "按照规定", "缴纳生活垃圾处理费"⟩
theorem rule_2a90d6335968_9 (e : Evidence) :
    review check_2a90d6335968_9 e = .met ↔ fulfilled check_2a90d6335968_9 e :=
  met_iff check_2a90d6335968_9 e
example : tests check_2a90d6335968_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市社区发展治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563fe02d92e73
原文节选
第四十二条（节选）　市和区（市）县国家机关和国有企业、事业单位应当积极创造条件向居民开放体育、文化、教育等资源和设施。
办理程度核对
-/
def check_67152250d4cb_42 : Rule := ⟨"市和区（市）县国家机关和国有企业、事业单位", .quality, "积极", "创造条件向居民开放体育、文化、教育等资源和设施"⟩
theorem rule_67152250d4cb_42 (e : Evidence) :
    review check_67152250d4cb_42 e = .met ↔ fulfilled check_67152250d4cb_42 e :=
  met_iff check_67152250d4cb_42 e
example : tests check_67152250d4cb_42 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第二十七条（节选）　新建水利工程应当充分利用天然降水，
办理程度核对
-/
def check_62f076ed3d17_27 : Rule := ⟨"新建水利工程", .quality, "充分", "利用天然降水"⟩
theorem rule_62f076ed3d17_27 (e : Evidence) :
    review check_62f076ed3d17_27 e = .met ↔ fulfilled check_62f076ed3d17_27 e :=
  met_iff check_62f076ed3d17_27 e
example : tests check_62f076ed3d17_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第二十七条（节选）　查处机关查处违法建设，需要向其他行政机关和单位查询资料、复印档案的，相关行政机关和单位应当按照要求提供协助。
行动与明示依据核对
-/
def check_f71d83d87f9e_27 : Rule := ⟨"查处机关查处违法建设，需要向其他行政机关和单位查询资料、复印档案的，相关行政机关和单位", .reference, "按照要求", "提供协助"⟩
theorem rule_f71d83d87f9e_27 (e : Evidence) :
    review check_f71d83d87f9e_27 e = .met ↔ fulfilled check_f71d83d87f9e_27 e :=
  met_iff check_f71d83d87f9e_27 e
example : tests check_f71d83d87f9e_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第十一条（节选）　食用农产品生产企业、农民专业合作经济组织应当依法建立生产记录档案。
行动合法性核对
-/
def check_1c42001855f0_11 : Rule := ⟨"食用农产品生产企业、农民专业合作经济组织", .lawful, "依法", "建立生产记录档案"⟩
theorem rule_1c42001855f0_11 (e : Evidence) :
    review check_1c42001855f0_11 e = .met ↔ fulfilled check_1c42001855f0_11 e :=
  met_iff check_1c42001855f0_11 e
example : tests check_1c42001855f0_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
