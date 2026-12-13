import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文节选
第六条（节选）　下列事项、事务不应当作为代表议案提出：（一）全国人民代表大会及其常务委员会和国务院职权范围内的事项；（二）省人民政府行政管理职权范围内的事项；（三）应当由省以下各级人民代表大会或者其常务委员会和各级人民政府处理的地方性事务；（四）人民法院和人民检察院审判权、检察权范围内的事项；（五）政党、社会团体、企业事业组织和个人的事务；（六）不属于省人民代表大会及其常务委员会职权范围内的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_e3cb0d9b003f_6 : Rule :=
  ⟨"下列事项、事务不应当作为代表议案提出：", .candidate, ["全国人民代表大会及其常务委员会和国务院职权范围内的事项", "省人民政府行政管理职权范围内的事项", "应当由省以下各级人民代表大会或者其常务委员会和各级人民政府处理的地方性事务", "人民法院和人民检察院审判权、检察权范围内的事项", "政党、社会团体、企业事业组织和个人的事务", "不属于省人民代表大会及其常务委员会职权范围内的其他事项"]⟩
theorem rule_e3cb0d9b003f_6 (e : Evidence) :
    confirmed check_e3cb0d9b003f_6 e = true ↔ e.sameCase = true ∧ e.common check_e3cb0d9b003f_6.head = .yes ∧
      (∃ s ∈ check_e3cb0d9b003f_6.items, matched check_e3cb0d9b003f_6 e s = true) ∧
      (requiresAll check_e3cb0d9b003f_6.mode = true → ∀ s ∈ check_e3cb0d9b003f_6.items, accounted check_e3cb0d9b003f_6 e s = true) :=
  confirmed_iff check_e3cb0d9b003f_6 e
set_option maxRecDepth 4096 in
example : tests check_e3cb0d9b003f_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1b477f37ab7
原文节选
第四十四条（节选）　违反本条例规定，有下列行为之一的，由科技主管部门或者其他有关部门按照管理职责予以处罚：（一）在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励或者荣誉称号、诈骗钱财、牟取非法利益的，责令改正，取消其奖励和荣誉称号，处以五万元以上十万元以下的罚款；有违法所得的，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；（二）在科技成果检测或者评估中，提供虚假检测结果或者评估证明的，责令改正，予以警告，对检测组织者、评估机构处以五万元以上十万元以下的罚款；有违法所得的，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；情节严重的，并由有关部门依法吊销营业执照和资格证书；（三）以唆使窃取、利诱胁迫等手段侵占他人科技成果、侵犯他人合法权益的，由科技主管部门责令停止违法行为，可处以五万元以上十万元以下的罚款；（四）在技术交易中从事代理或者居间服务的中介服务机构和从事经纪业务的人员，欺骗委托人，或者与当事人一方串通欺骗另一方当事人的，责令改正，予以警告，处以五万元以上十万元以下的罚款；有违法所得的，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；情节严重的，并由有关部门依法吊销营业执照和资格证书。
连续编号分项核对·择一事由的触发
-/
def check_5ba7229fe39b_44 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由科技主管部门或者其他有关部门按照管理职责予以处罚：", .reason, ["在科技成果转化活动中弄虚作假，采取欺骗手段，骗取奖励或者荣誉称号、诈骗钱财、牟取非法利益的，责令改正，取消其奖励和荣誉称号，处以五万元以上十万元以下的罚款；有违法所得的，没收违法所得，并处以违法所得一倍以上三倍以下的罚款", "在科技成果检测或者评估中，提供虚假检测结果或者评估证明的，责令改正，予以警告，对检测组织者、评估机构处以五万元以上十万元以下的罚款；有违法所得的，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；情节严重的，并由有关部门依法吊销营业执照和资格证书", "以唆使窃取、利诱胁迫等手段侵占他人科技成果、侵犯他人合法权益的，由科技主管部门责令停止违法行为，可处以五万元以上十万元以下的罚款", "在技术交易中从事代理或者居间服务的中介服务机构和从事经纪业务的人员，欺骗委托人，或者与当事人一方串通欺骗另一方当事人的，责令改正，予以警告，处以五万元以上十万元以下的罚款；有违法所得的，没收违法所得，并处以违法所得一倍以上三倍以下的罚款；情节严重的，并由有关部门依法吊销营业执照和资格证书"]⟩
theorem rule_5ba7229fe39b_44 (e : Evidence) :
    confirmed check_5ba7229fe39b_44 e = true ↔ e.sameCase = true ∧ e.common check_5ba7229fe39b_44.head = .yes ∧
      (∃ s ∈ check_5ba7229fe39b_44.items, matched check_5ba7229fe39b_44 e s = true) ∧
      (requiresAll check_5ba7229fe39b_44.mode = true → ∀ s ∈ check_5ba7229fe39b_44.items, accounted check_5ba7229fe39b_44 e s = true) :=
  confirmed_iff check_5ba7229fe39b_44 e
set_option maxRecDepth 4096 in
example : tests check_5ba7229fe39b_44 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第二十三条（节选）　已实施区域评估的，企业投资项目的评估按照下列规定处理：（一）已实施区域规划环境影响评价的，该区域规划包含的企业投资项目的环境影响评价内容按照国家和省有关规定予以简化；（二）已按照《浙江省地质灾害防治条例》进行规划区地质灾害危险性评估的，符合该条例规定条件的企业投资项目可以不再进行地质灾害危险性评估；（三）已按照《浙江省水土保持条例》统一编制水土保持方案报告书并完成场地平整的区域，区域内符合该条例规定条件的企业投资项目不再编制水土保持方案报告书，可以填写水土保持登记表报水行政主管部门备案；（四）已实施区域地震安全性评价的，区域内的房屋建筑和城市基础设施工程可以不再进行地震安全性评价；（五）已完成重要矿产资源一次性调查的区域，区域内的企业投资项目不再开展重要矿产资源调查；经一次性调查有重要矿产资源的区域，统一进行区域压覆重要矿产资源评估，区域内的企业投资项目可以不再进行压覆重要矿产资源评估。
连续编号分项核对·列举事项的分项归属
-/
def check_75335300d542_23 : Rule :=
  ⟨"已实施区域评估的，企业投资项目的评估按照下列规定处理：", .candidate, ["已实施区域规划环境影响评价的，该区域规划包含的企业投资项目的环境影响评价内容按照国家和省有关规定予以简化", "已按照《浙江省地质灾害防治条例》进行规划区地质灾害危险性评估的，符合该条例规定条件的企业投资项目可以不再进行地质灾害危险性评估", "已按照《浙江省水土保持条例》统一编制水土保持方案报告书并完成场地平整的区域，区域内符合该条例规定条件的企业投资项目不再编制水土保持方案报告书，可以填写水土保持登记表报水行政主管部门备案", "已实施区域地震安全性评价的，区域内的房屋建筑和城市基础设施工程可以不再进行地震安全性评价", "已完成重要矿产资源一次性调查的区域，区域内的企业投资项目不再开展重要矿产资源调查；经一次性调查有重要矿产资源的区域，统一进行区域压覆重要矿产资源评估，区域内的企业投资项目可以不再进行压覆重要矿产资源评估"]⟩
theorem rule_75335300d542_23 (e : Evidence) :
    confirmed check_75335300d542_23 e = true ↔ e.sameCase = true ∧ e.common check_75335300d542_23.head = .yes ∧
      (∃ s ∈ check_75335300d542_23.items, matched check_75335300d542_23 e s = true) ∧
      (requiresAll check_75335300d542_23.mode = true → ∀ s ∈ check_75335300d542_23.items, accounted check_75335300d542_23 e s = true) :=
  confirmed_iff check_75335300d542_23 e
set_option maxRecDepth 4096 in
example : tests check_75335300d542_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第三十条（节选）　经鉴定，农业机械的适用性、安全性、可靠性不符合国家和省有关规定的，由省农业机械化主管部门按照下列规定处理：（一）已取得推广鉴定证书的，注销或者建议国务院农业机械化主管部门注销其推广鉴定证书；（二）已列入支持推广的农业机械产品目录的，会同省人民政府有关部门取消其列入省人民政府支持推广产品目录的资格或者建议国家有关部门取消其列入国家支持推广产品目录的资格；（三）产品质量不符合法律、法规规定的，应当移送市场监督管理部门依法处理。
连续编号分项核对·列举事项的分项归属
-/
def check_a49a5e793ab8_30 : Rule :=
  ⟨"经鉴定，农业机械的适用性、安全性、可靠性不符合国家和省有关规定的，由省农业机械化主管部门按照下列规定处理：", .candidate, ["已取得推广鉴定证书的，注销或者建议国务院农业机械化主管部门注销其推广鉴定证书", "已列入支持推广的农业机械产品目录的，会同省人民政府有关部门取消其列入省人民政府支持推广产品目录的资格或者建议国家有关部门取消其列入国家支持推广产品目录的资格", "产品质量不符合法律、法规规定的，应当移送市场监督管理部门依法处理"]⟩
theorem rule_a49a5e793ab8_30 (e : Evidence) :
    confirmed check_a49a5e793ab8_30 e = true ↔ e.sameCase = true ∧ e.common check_a49a5e793ab8_30.head = .yes ∧
      (∃ s ∈ check_a49a5e793ab8_30.items, matched check_a49a5e793ab8_30 e s = true) ∧
      (requiresAll check_a49a5e793ab8_30.mode = true → ∀ s ∈ check_a49a5e793ab8_30.items, accounted check_a49a5e793ab8_30 e s = true) :=
  confirmed_iff check_a49a5e793ab8_30 e
set_option maxRecDepth 4096 in
example : tests check_a49a5e793ab8_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第二条（节选）　本省行政区域内用人单位与劳动者发生的下列劳动人事争议的调解仲裁，适用本条例：（一）企业、个体经济组织、民办非企业单位等组织与劳动者之间，国家机关、事业单位、社会团体和与其建立劳动关系的劳动者之间，发生《中华人民共和国劳动争议调解仲裁法》第二条规定的劳动争议；（二）事业单位、社会团体与其聘用的工作人员之间，因订立、履行、变更、解除和终止聘用合同，以及因执行国家、省和本单位依法规定的休息休假、社会保险、工资福利、劳动保护、培训、经济补偿或者赔偿等发生的人事争议。
连续编号分项核对·列举事项的分项归属
-/
def check_ab03911eb670_2 : Rule :=
  ⟨"本省行政区域内用人单位与劳动者发生的下列劳动人事争议的调解仲裁，适用本条例：", .candidate, ["企业、个体经济组织、民办非企业单位等组织与劳动者之间，国家机关、事业单位、社会团体和与其建立劳动关系的劳动者之间，发生《中华人民共和国劳动争议调解仲裁法》第二条规定的劳动争议", "事业单位、社会团体与其聘用的工作人员之间，因订立、履行、变更、解除和终止聘用合同，以及因执行国家、省和本单位依法规定的休息休假、社会保险、工资福利、劳动保护、培训、经济补偿或者赔偿等发生的人事争议"]⟩
theorem rule_ab03911eb670_2 (e : Evidence) :
    confirmed check_ab03911eb670_2 e = true ↔ e.sameCase = true ∧ e.common check_ab03911eb670_2.head = .yes ∧
      (∃ s ∈ check_ab03911eb670_2.items, matched check_ab03911eb670_2 e s = true) ∧
      (requiresAll check_ab03911eb670_2.mode = true → ∀ s ∈ check_ab03911eb670_2.items, accounted check_ab03911eb670_2 e s = true) :=
  confirmed_iff check_ab03911eb670_2 e
set_option maxRecDepth 4096 in
example : tests check_ab03911eb670_2 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第三十六条（节选）　下列情形的期间不计入劳动人事争议仲裁案件审理期限：（一）委托其他劳动人事争议仲裁委员会或者其他单位调查取证的；（二）当事人要求庭外和解的；（三）进行公告送达的；（四）案件处理需要等待工伤认定、伤残等级鉴定、司法鉴定意见的；（五）其他法律、法规规定不计入审理期限的情形。
连续编号分项核对·列举事项的分项归属
-/
def check_ab03911eb670_36 : Rule :=
  ⟨"下列情形的期间不计入劳动人事争议仲裁案件审理期限：", .candidate, ["委托其他劳动人事争议仲裁委员会或者其他单位调查取证的", "当事人要求庭外和解的", "进行公告送达的", "案件处理需要等待工伤认定、伤残等级鉴定、司法鉴定意见的", "其他法律、法规规定不计入审理期限的情形"]⟩
theorem rule_ab03911eb670_36 (e : Evidence) :
    confirmed check_ab03911eb670_36 e = true ↔ e.sameCase = true ∧ e.common check_ab03911eb670_36.head = .yes ∧
      (∃ s ∈ check_ab03911eb670_36.items, matched check_ab03911eb670_36 e s = true) ∧
      (requiresAll check_ab03911eb670_36.mode = true → ∀ s ∈ check_ab03911eb670_36.items, accounted check_ab03911eb670_36 e s = true) :=
  confirmed_iff check_ab03911eb670_36 e
set_option maxRecDepth 4096 in
example : tests check_ab03911eb670_36 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第十一条（节选）　具备下列条件的街区，可以申报历史文化街区：（一）保存文物特别丰富；（二）历史建筑集中成片；（三）较完整和真实地保留着传统格局和历史风貌；（四）规模达到国家规定的标准。
连续编号分项核对·列举事项的分项归属
-/
def check_40b7dda35bc5_11 : Rule :=
  ⟨"具备下列条件的街区，可以申报历史文化街区：", .candidate, ["保存文物特别丰富", "历史建筑集中成片", "较完整和真实地保留着传统格局和历史风貌", "规模达到国家规定的标准"]⟩
theorem rule_40b7dda35bc5_11 (e : Evidence) :
    confirmed check_40b7dda35bc5_11 e = true ↔ e.sameCase = true ∧ e.common check_40b7dda35bc5_11.head = .yes ∧
      (∃ s ∈ check_40b7dda35bc5_11.items, matched check_40b7dda35bc5_11 e s = true) ∧
      (requiresAll check_40b7dda35bc5_11.mode = true → ∀ s ∈ check_40b7dda35bc5_11.items, accounted check_40b7dda35bc5_11 e s = true) :=
  confirmed_iff check_40b7dda35bc5_11 e
set_option maxRecDepth 4096 in
example : tests check_40b7dda35bc5_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省县级以上人民政府行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4c289630eca
原文节选
第五条（节选）　行政执法监督的内容：（一）行政执法主体和行政执法人员资格的合法性；（二）行政许可、行政处罚等具体行政行为的合法性、适当性；（三）行政执法公示、执法全过程记录和重大行政执法决定法制审核制度执行情况；（四）行政执法责任制度、行政执法投诉制度等执行情况；（五）行政裁量权基准执行情况；（六）综合行政执法制度执行情况；（七）行政执法与刑事司法工作衔接情况；（八）法律、法规规定的其他内容。
连续编号分项核对·列举事项的分项归属
-/
def check_2df6c33edfb3_5 : Rule :=
  ⟨"行政执法监督的内容：", .candidate, ["行政执法主体和行政执法人员资格的合法性", "行政许可、行政处罚等具体行政行为的合法性、适当性", "行政执法公示、执法全过程记录和重大行政执法决定法制审核制度执行情况", "行政执法责任制度、行政执法投诉制度等执行情况", "行政裁量权基准执行情况", "综合行政执法制度执行情况", "行政执法与刑事司法工作衔接情况", "法律、法规规定的其他内容"]⟩
theorem rule_2df6c33edfb3_5 (e : Evidence) :
    confirmed check_2df6c33edfb3_5 e = true ↔ e.sameCase = true ∧ e.common check_2df6c33edfb3_5.head = .yes ∧
      (∃ s ∈ check_2df6c33edfb3_5.items, matched check_2df6c33edfb3_5 e s = true) ∧
      (requiresAll check_2df6c33edfb3_5.mode = true → ∀ s ∈ check_2df6c33edfb3_5.items, accounted check_2df6c33edfb3_5 e s = true) :=
  confirmed_iff check_2df6c33edfb3_5 e
set_option maxRecDepth 4096 in
example : tests check_2df6c33edfb3_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省反走私综合治理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd0c810ef1363
原文节选
第十三条（节选）　行政执法部门查处无合法来源证明进口货物经营行为，可以采取下列措施，有关单位和个人应当配合：（一）对涉嫌违法行为的有关场所、运输工具、设备实施现场检查；（二）询问有关当事人、利害关系人、证人，并要求提供证明材料以及与涉嫌违法行为有关的其他资料；（三）查阅、复制或者登记保存与涉嫌违法行为有关的电子数据、合同、票据、账簿、文件以及其他相关资料；（四）查封、扣押涉嫌无合法来源证明的进口货物以及涉案运输工具、设备；（五）法律、法规规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_c5e39e511937_13 : Rule :=
  ⟨"行政执法部门查处无合法来源证明进口货物经营行为，可以采取下列措施，有关单位和个人应当配合：", .candidate, ["对涉嫌违法行为的有关场所、运输工具、设备实施现场检查", "询问有关当事人、利害关系人、证人，并要求提供证明材料以及与涉嫌违法行为有关的其他资料", "查阅、复制或者登记保存与涉嫌违法行为有关的电子数据、合同、票据、账簿、文件以及其他相关资料", "查封、扣押涉嫌无合法来源证明的进口货物以及涉案运输工具、设备", "法律、法规规定的其他措施"]⟩
theorem rule_c5e39e511937_13 (e : Evidence) :
    confirmed check_c5e39e511937_13 e = true ↔ e.sameCase = true ∧ e.common check_c5e39e511937_13.head = .yes ∧
      (∃ s ∈ check_c5e39e511937_13.items, matched check_c5e39e511937_13 e s = true) ∧
      (requiresAll check_c5e39e511937_13.mode = true → ∀ s ∈ check_c5e39e511937_13.items, accounted check_c5e39e511937_13 e s = true) :=
  confirmed_iff check_c5e39e511937_13 e
set_option maxRecDepth 4096 in
example : tests check_c5e39e511937_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第二十六条（节选）　省、设区的市司法行政部门应当就下列事项，对司法鉴定机构和司法鉴定人进行监督、检查：（一）遵守法律、法规和规章的情况；（二）遵守司法鉴定程序、技术标准和技术操作规范的情况；（三）遵守执业规则、职业道德和职业纪律的情况；（四）法律、法规和规章规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_e4ea9ff0f7c0_26 : Rule :=
  ⟨"省、设区的市司法行政部门应当就下列事项，对司法鉴定机构和司法鉴定人进行监督、检查：", .candidate, ["遵守法律、法规和规章的情况", "遵守司法鉴定程序、技术标准和技术操作规范的情况", "遵守执业规则、职业道德和职业纪律的情况", "法律、法规和规章规定的其他事项"]⟩
theorem rule_e4ea9ff0f7c0_26 (e : Evidence) :
    confirmed check_e4ea9ff0f7c0_26 e = true ↔ e.sameCase = true ∧ e.common check_e4ea9ff0f7c0_26.head = .yes ∧
      (∃ s ∈ check_e4ea9ff0f7c0_26.items, matched check_e4ea9ff0f7c0_26 e s = true) ∧
      (requiresAll check_e4ea9ff0f7c0_26.mode = true → ∀ s ∈ check_e4ea9ff0f7c0_26.items, accounted check_e4ea9ff0f7c0_26 e s = true) :=
  confirmed_iff check_e4ea9ff0f7c0_26 e
set_option maxRecDepth 4096 in
example : tests check_e4ea9ff0f7c0_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第十七条（节选）　本条例所称财政经济工作监督，是指常务委员会依法对下列事项进行监督：（一）审查和批准本级决算；（二）国民经济和社会发展五年规划纲要（以下简称规划纲要）实施情况，国民经济和社会发展年度计划（以下简称年度计划）执行情况；（三）预算执行情况；（四）审查和批准规划纲要、年度计划的调整方案；（五）审查和批准预算调整方案；（六）国有资产管理情况；（七）政府债务管理情况；（八）金融工作情况；（九）预算执行和其他财政收支的审计工作情况、审计查出问题整改情况；（十）财政经济领域其他重要事项。
连续编号分项核对·列举事项的分项归属
-/
def check_7dd7269b174e_17 : Rule :=
  ⟨"本条例所称财政经济工作监督，是指常务委员会依法对下列事项进行监督：", .candidate, ["审查和批准本级决算", "国民经济和社会发展五年规划纲要（以下简称规划纲要）实施情况，国民经济和社会发展年度计划（以下简称年度计划）执行情况", "预算执行情况", "审查和批准规划纲要、年度计划的调整方案", "审查和批准预算调整方案", "国有资产管理情况", "政府债务管理情况", "金融工作情况", "预算执行和其他财政收支的审计工作情况、审计查出问题整改情况", "财政经济领域其他重要事项"]⟩
theorem rule_7dd7269b174e_17 (e : Evidence) :
    confirmed check_7dd7269b174e_17 e = true ↔ e.sameCase = true ∧ e.common check_7dd7269b174e_17.head = .yes ∧
      (∃ s ∈ check_7dd7269b174e_17.items, matched check_7dd7269b174e_17 e s = true) ∧
      (requiresAll check_7dd7269b174e_17.mode = true → ∀ s ∈ check_7dd7269b174e_17.items, accounted check_7dd7269b174e_17 e s = true) :=
  confirmed_iff check_7dd7269b174e_17 e
set_option maxRecDepth 4096 in
example : tests check_7dd7269b174e_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第十二条（节选）　有关重大事项的报告，按照下列规定提请人民代表大会常务委员会会议审议：（一）常务委员会主任会议提出的，直接提请常务委员会会议审议；专门委员会提出的，经常务委员会主任会议决定提请常务委员会会议审议；（二）人民政府、监察委员会、人民法院、人民检察院提出的，经常务委员会主任会议决定提请常务委员会会议审议，或者先交有关的专门委员会审议、提出报告，或者先交常务委员会有关工作机构研究、提出意见，再决定提请常务委员会会议审议。
连续编号分项核对·列举事项的分项归属
-/
def check_3c66e5e410a9_12 : Rule :=
  ⟨"有关重大事项的报告，按照下列规定提请人民代表大会常务委员会会议审议：", .candidate, ["常务委员会主任会议提出的，直接提请常务委员会会议审议；专门委员会提出的，经常务委员会主任会议决定提请常务委员会会议审议", "人民政府、监察委员会、人民法院、人民检察院提出的，经常务委员会主任会议决定提请常务委员会会议审议，或者先交有关的专门委员会审议、提出报告，或者先交常务委员会有关工作机构研究、提出意见，再决定提请常务委员会会议审议"]⟩
theorem rule_3c66e5e410a9_12 (e : Evidence) :
    confirmed check_3c66e5e410a9_12 e = true ↔ e.sameCase = true ∧ e.common check_3c66e5e410a9_12.head = .yes ∧
      (∃ s ∈ check_3c66e5e410a9_12.items, matched check_3c66e5e410a9_12 e s = true) ∧
      (requiresAll check_3c66e5e410a9_12.mode = true → ∀ s ∈ check_3c66e5e410a9_12.items, accounted check_3c66e5e410a9_12 e s = true) :=
  confirmed_iff check_3c66e5e410a9_12 e
set_option maxRecDepth 4096 in
example : tests check_3c66e5e410a9_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第十七条（节选）　省土地管理部门管辖全省行政区域内的下列案件：（一）市（地）人民政府及其土地管理部门超越批准权限非法批准和其他非法批准占用土地的案件；（二）在全省范围内有重大影响的土地违法案件；（三）省人民政府和国家土地管理局交办的土地违法案件；（四）认为应直接处理的其他土地违法案件。
连续编号分项核对·列举事项的分项归属
-/
def check_148161758c79_17 : Rule :=
  ⟨"省土地管理部门管辖全省行政区域内的下列案件：", .candidate, ["市（地）人民政府及其土地管理部门超越批准权限非法批准和其他非法批准占用土地的案件", "在全省范围内有重大影响的土地违法案件", "省人民政府和国家土地管理局交办的土地违法案件", "认为应直接处理的其他土地违法案件"]⟩
theorem rule_148161758c79_17 (e : Evidence) :
    confirmed check_148161758c79_17 e = true ↔ e.sameCase = true ∧ e.common check_148161758c79_17.head = .yes ∧
      (∃ s ∈ check_148161758c79_17.items, matched check_148161758c79_17 e s = true) ∧
      (requiresAll check_148161758c79_17.mode = true → ∀ s ∈ check_148161758c79_17.items, accounted check_148161758c79_17 e s = true) :=
  confirmed_iff check_148161758c79_17 e
set_option maxRecDepth 4096 in
example : tests check_148161758c79_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第十八条（节选）　市（地）土地管理部门管辖本行政区域内的下列案件：（一）县级人民政府及其土地管理部门超越批准权限非法批准和其他非法批准占用土地的案件；（二）在本行政区域内有重大影响的土地违法案件；（三）同级人民政府和上级土地管理部门交办的土地违法案件。
连续编号分项核对·列举事项的分项归属
-/
def check_148161758c79_18 : Rule :=
  ⟨"市（地）土地管理部门管辖本行政区域内的下列案件：", .candidate, ["县级人民政府及其土地管理部门超越批准权限非法批准和其他非法批准占用土地的案件", "在本行政区域内有重大影响的土地违法案件", "同级人民政府和上级土地管理部门交办的土地违法案件"]⟩
theorem rule_148161758c79_18 (e : Evidence) :
    confirmed check_148161758c79_18 e = true ↔ e.sameCase = true ∧ e.common check_148161758c79_18.head = .yes ∧
      (∃ s ∈ check_148161758c79_18.items, matched check_148161758c79_18 e s = true) ∧
      (requiresAll check_148161758c79_18.mode = true → ∀ s ∈ check_148161758c79_18.items, accounted check_148161758c79_18 e s = true) :=
  confirmed_iff check_148161758c79_18 e
set_option maxRecDepth 4096 in
example : tests check_148161758c79_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第二十五条（节选）　土地违法案件调查结束后，土地管理部门应分别下列情形依法处理：（一）违法事实清楚，证据确凿，依法需给予行政处罚的，作出《土地违法行为行政处罚决定书》；（二）侵犯土地所有权或使用权的，作出《土地侵权行为处理决定书》；（三）对国家工作人员违法行为需给予行政处分的，作出《行政处分建议书》并附调查报告和有关证据，移送当事人所在单位或其上级主管部门或监察部门处理；（四）违法行为构成犯罪的，移送司法机关依法追究刑事责任。
连续编号分项核对·列举事项的分项归属
-/
def check_148161758c79_25 : Rule :=
  ⟨"土地违法案件调查结束后，土地管理部门应分别下列情形依法处理：", .candidate, ["违法事实清楚，证据确凿，依法需给予行政处罚的，作出《土地违法行为行政处罚决定书》", "侵犯土地所有权或使用权的，作出《土地侵权行为处理决定书》", "对国家工作人员违法行为需给予行政处分的，作出《行政处分建议书》并附调查报告和有关证据，移送当事人所在单位或其上级主管部门或监察部门处理", "违法行为构成犯罪的，移送司法机关依法追究刑事责任"]⟩
theorem rule_148161758c79_25 (e : Evidence) :
    confirmed check_148161758c79_25 e = true ↔ e.sameCase = true ∧ e.common check_148161758c79_25.head = .yes ∧
      (∃ s ∈ check_148161758c79_25.items, matched check_148161758c79_25 e s = true) ∧
      (requiresAll check_148161758c79_25.mode = true → ∀ s ∈ check_148161758c79_25.items, accounted check_148161758c79_25 e s = true) :=
  confirmed_iff check_148161758c79_25 e
set_option maxRecDepth 4096 in
example : tests check_148161758c79_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第六十二条（节选）　县级以上人民政府应当定期向本级人民代表大会或者其常务委员会报告下列事项:（一）国土空间规划和土地利用年度计划执行情况；（二）永久基本农田和其他耕地保护情况；（三）耕地开垦情况；（四）土地使用权出让金等土地有偿使用费的收缴和使用情况；（五）本级人民代表大会或者其常务委员会要求报告的土地管理方面的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_e17812b3f9ad_62 : Rule :=
  ⟨"县级以上人民政府应当定期向本级人民代表大会或者其常务委员会报告下列事项:", .candidate, ["国土空间规划和土地利用年度计划执行情况", "永久基本农田和其他耕地保护情况", "耕地开垦情况", "土地使用权出让金等土地有偿使用费的收缴和使用情况", "本级人民代表大会或者其常务委员会要求报告的土地管理方面的其他事项"]⟩
theorem rule_e17812b3f9ad_62 (e : Evidence) :
    confirmed check_e17812b3f9ad_62 e = true ↔ e.sameCase = true ∧ e.common check_e17812b3f9ad_62.head = .yes ∧
      (∃ s ∈ check_e17812b3f9ad_62.items, matched check_e17812b3f9ad_62 e s = true) ∧
      (requiresAll check_e17812b3f9ad_62.mode = true → ∀ s ∈ check_e17812b3f9ad_62.items, accounted check_e17812b3f9ad_62 e s = true) :=
  confirmed_iff check_e17812b3f9ad_62 e
set_option maxRecDepth 4096 in
example : tests check_e17812b3f9ad_62 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
原文节选
第六十三条（节选）　省人民政府授权的机构，依照有关法律、法规和本条例的规定，对设区的市、县（市、区）人民政府下列土地利用和土地管理情况进行督察：（一）耕地保护情况；（二）土地开发利用和节约集约利用情况；（三）国土空间规划编制和实施情况；（四）土地征收情况；（五）土地管理有关法律、法规和重大政策执行落实情况；（六）其他土地利用和管理情况。
连续编号分项核对·列举事项的分项归属
-/
def check_e17812b3f9ad_63 : Rule :=
  ⟨"省人民政府授权的机构，依照有关法律、法规和本条例的规定，对设区的市、县（市、区）人民政府下列土地利用和土地管理情况进行督察：", .candidate, ["耕地保护情况", "土地开发利用和节约集约利用情况", "国土空间规划编制和实施情况", "土地征收情况", "土地管理有关法律、法规和重大政策执行落实情况", "其他土地利用和管理情况"]⟩
theorem rule_e17812b3f9ad_63 (e : Evidence) :
    confirmed check_e17812b3f9ad_63 e = true ↔ e.sameCase = true ∧ e.common check_e17812b3f9ad_63.head = .yes ∧
      (∃ s ∈ check_e17812b3f9ad_63.items, matched check_e17812b3f9ad_63 e s = true) ∧
      (requiresAll check_e17812b3f9ad_63.mode = true → ∀ s ∈ check_e17812b3f9ad_63.items, accounted check_e17812b3f9ad_63 e s = true) :=
  confirmed_iff check_e17812b3f9ad_63 e
set_option maxRecDepth 4096 in
example : tests check_e17812b3f9ad_63 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第十九条（节选）　新建建设工程进行地质灾害危险性评估的，按照下列规定办理:（一）有偿使用国有土地的，由国土资源主管部门在国有土地租赁或者国有土地使用权出让、作价出资或者入股前委托进行地质灾害危险性评估，并将地质灾害防治措施作为国有土地有偿使用合同的组成部分；（二）以划拨方式取得国有土地使用权或者使用集体建设用地的，由建设单位或者个人在办理用地审批手续前委托进行地质灾害危险性评估。
连续编号分项核对·列举事项的分项归属
-/
def check_ae19cd47572f_19 : Rule :=
  ⟨"新建建设工程进行地质灾害危险性评估的，按照下列规定办理:", .candidate, ["有偿使用国有土地的，由国土资源主管部门在国有土地租赁或者国有土地使用权出让、作价出资或者入股前委托进行地质灾害危险性评估，并将地质灾害防治措施作为国有土地有偿使用合同的组成部分", "以划拨方式取得国有土地使用权或者使用集体建设用地的，由建设单位或者个人在办理用地审批手续前委托进行地质灾害危险性评估"]⟩
theorem rule_ae19cd47572f_19 (e : Evidence) :
    confirmed check_ae19cd47572f_19 e = true ↔ e.sameCase = true ∧ e.common check_ae19cd47572f_19.head = .yes ∧
      (∃ s ∈ check_ae19cd47572f_19.items, matched check_ae19cd47572f_19 e s = true) ∧
      (requiresAll check_ae19cd47572f_19.mode = true → ∀ s ∈ check_ae19cd47572f_19.items, accounted check_ae19cd47572f_19 e s = true) :=
  confirmed_iff check_ae19cd47572f_19 e
set_option maxRecDepth 4096 in
example : tests check_ae19cd47572f_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第二十一条（节选）　生态环境主管部门和其他负有大气环境保护监督管理职责的部门，应当通过生态环境主管部门指定的网站或者其他便于公众知晓的方式，及时公开下列信息，为公众参与和监督大气环境保护提供便利：（一）大气环境质量；（二）对大气污染源和实行排污许可重点管理的企业事业单位和其他生产经营者的监测情况；（三）重点大气污染物的种类、排放控制和削减情况；（四）突发大气污染环境事件及应对情况；（五）大气环境行政许可、行政处罚情况；（六）其他依法应当公开的大气环境信息。
连续编号分项核对·列举事项的分项归属
-/
def check_54f0da2e9810_21 : Rule :=
  ⟨"生态环境主管部门和其他负有大气环境保护监督管理职责的部门，应当通过生态环境主管部门指定的网站或者其他便于公众知晓的方式，及时公开下列信息，为公众参与和监督大气环境保护提供便利：", .candidate, ["大气环境质量", "对大气污染源和实行排污许可重点管理的企业事业单位和其他生产经营者的监测情况", "重点大气污染物的种类、排放控制和削减情况", "突发大气污染环境事件及应对情况", "大气环境行政许可、行政处罚情况", "其他依法应当公开的大气环境信息"]⟩
theorem rule_54f0da2e9810_21 (e : Evidence) :
    confirmed check_54f0da2e9810_21 e = true ↔ e.sameCase = true ∧ e.common check_54f0da2e9810_21.head = .yes ∧
      (∃ s ∈ check_54f0da2e9810_21.items, matched check_54f0da2e9810_21 e s = true) ∧
      (requiresAll check_54f0da2e9810_21.mode = true → ∀ s ∈ check_54f0da2e9810_21.items, accounted check_54f0da2e9810_21 e s = true) :=
  confirmed_iff check_54f0da2e9810_21 e
set_option maxRecDepth 4096 in
example : tests check_54f0da2e9810_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第六条（节选）　失业保险基金由下列各项组成：（一）企业、国家机关、事业单位、社会团体、民办非企业单位、有雇工的个体工商户（以下统称用人单位）和职工、雇工（以下统称职工）缴纳的失业保险费；（二）失业保险基金的利息等增值收入；（三）财政补贴；（四）失业保险费的滞纳金；（五）社会捐赠；（六）依法纳入失业保险基金的其他资金。
连续编号分项核对·列举事项的分项归属
-/
def check_42b2993ab379_6 : Rule :=
  ⟨"失业保险基金由下列各项组成：", .candidate, ["企业、国家机关、事业单位、社会团体、民办非企业单位、有雇工的个体工商户（以下统称用人单位）和职工、雇工（以下统称职工）缴纳的失业保险费", "失业保险基金的利息等增值收入", "财政补贴", "失业保险费的滞纳金", "社会捐赠", "依法纳入失业保险基金的其他资金"]⟩
theorem rule_42b2993ab379_6 (e : Evidence) :
    confirmed check_42b2993ab379_6 e = true ↔ e.sameCase = true ∧ e.common check_42b2993ab379_6.head = .yes ∧
      (∃ s ∈ check_42b2993ab379_6.items, matched check_42b2993ab379_6 e s = true) ∧
      (requiresAll check_42b2993ab379_6.mode = true → ∀ s ∈ check_42b2993ab379_6.items, accounted check_42b2993ab379_6 e s = true) :=
  confirmed_iff check_42b2993ab379_6 e
set_option maxRecDepth 4096 in
example : tests check_42b2993ab379_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第二十一条（节选）　同时具备下列条件的失业人员，按照本条例规定领取失业保险金，并享受其他失业保险待遇：（一）用人单位和本人已按照规定履行缴费义务满一年的；（二）非因本人意愿中断就业的；（三）已依法办理失业登记的；（四）有求职要求，愿意接受职业培训、职业介绍的。
连续编号分项核对·列举事项的分项归属
-/
def check_42b2993ab379_21 : Rule :=
  ⟨"同时具备下列条件的失业人员，按照本条例规定领取失业保险金，并享受其他失业保险待遇：", .candidate, ["用人单位和本人已按照规定履行缴费义务满一年的", "非因本人意愿中断就业的", "已依法办理失业登记的", "有求职要求，愿意接受职业培训、职业介绍的"]⟩
theorem rule_42b2993ab379_21 (e : Evidence) :
    confirmed check_42b2993ab379_21 e = true ↔ e.sameCase = true ∧ e.common check_42b2993ab379_21.head = .yes ∧
      (∃ s ∈ check_42b2993ab379_21.items, matched check_42b2993ab379_21 e s = true) ∧
      (requiresAll check_42b2993ab379_21.mode = true → ∀ s ∈ check_42b2993ab379_21.items, accounted check_42b2993ab379_21 e s = true) :=
  confirmed_iff check_42b2993ab379_21 e
set_option maxRecDepth 4096 in
example : tests check_42b2993ab379_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bf0bf6ef9
原文节选
第十七条（节选）　本条例第十六条第二项所指符合规定的场所、配套设施和设备，是指符合下列要求的场所、配套设施和设备：（一）举办者对场所拥有所有权或者使用权；（二）场所选址符合国家和省规定的安全、环境保护、日照时间等要求，避开地质灾害易发地带，与污染源、危险源等保持安全距离；（三）场所建筑面积、人均占地面积，活动室、寝室、卫生间、卫生室（保健室）、食堂等场所、设施和设备符合国家和省规定标准，具备与办学规模相适应的户外活动场地。
连续编号分项核对·列举事项的分项归属
-/
def check_0c1cdcfae74b_17 : Rule :=
  ⟨"本条例第十六条第二项所指符合规定的场所、配套设施和设备，是指符合下列要求的场所、配套设施和设备：", .candidate, ["举办者对场所拥有所有权或者使用权", "场所选址符合国家和省规定的安全、环境保护、日照时间等要求，避开地质灾害易发地带，与污染源、危险源等保持安全距离", "场所建筑面积、人均占地面积，活动室、寝室、卫生间、卫生室（保健室）、食堂等场所、设施和设备符合国家和省规定标准，具备与办学规模相适应的户外活动场地"]⟩
theorem rule_0c1cdcfae74b_17 (e : Evidence) :
    confirmed check_0c1cdcfae74b_17 e = true ↔ e.sameCase = true ∧ e.common check_0c1cdcfae74b_17.head = .yes ∧
      (∃ s ∈ check_0c1cdcfae74b_17.items, matched check_0c1cdcfae74b_17 e s = true) ∧
      (requiresAll check_0c1cdcfae74b_17.mode = true → ∀ s ∈ check_0c1cdcfae74b_17.items, accounted check_0c1cdcfae74b_17 e s = true) :=
  confirmed_iff check_0c1cdcfae74b_17 e
set_option maxRecDepth 4096 in
example : tests check_0c1cdcfae74b_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第三十条（节选）　负有安全生产监督管理职责的部门应当根据各自职责，对下列生产经营单位和场所进行重点检查：（一）属于国家规定的高危行业、领域的生产经营单位；（二）近三年发生过人员死亡生产安全事故的生产经营单位；（三）纳入安全生产失信行为联合惩戒对象的生产经营单位；（四）存在重大事故隐患的生产经营单位；（五）试生产或者复工复产的生产经营单位；（六）人员密集的生产经营场所；（七）与居住场所在同一建筑物内的生产经营场所；（八）其他应当重点检查的生产经营单位和场所。
连续编号分项核对·列举事项的分项归属
-/
def check_b5167ffa0dff_30 : Rule :=
  ⟨"负有安全生产监督管理职责的部门应当根据各自职责，对下列生产经营单位和场所进行重点检查：", .candidate, ["属于国家规定的高危行业、领域的生产经营单位", "近三年发生过人员死亡生产安全事故的生产经营单位", "纳入安全生产失信行为联合惩戒对象的生产经营单位", "存在重大事故隐患的生产经营单位", "试生产或者复工复产的生产经营单位", "人员密集的生产经营场所", "与居住场所在同一建筑物内的生产经营场所", "其他应当重点检查的生产经营单位和场所"]⟩
theorem rule_b5167ffa0dff_30 (e : Evidence) :
    confirmed check_b5167ffa0dff_30 e = true ↔ e.sameCase = true ∧ e.common check_b5167ffa0dff_30.head = .yes ∧
      (∃ s ∈ check_b5167ffa0dff_30.items, matched check_b5167ffa0dff_30 e s = true) ∧
      (requiresAll check_b5167ffa0dff_30.mode = true → ∀ s ∈ check_b5167ffa0dff_30.items, accounted check_b5167ffa0dff_30 e s = true) :=
  confirmed_iff check_b5167ffa0dff_30 e
set_option maxRecDepth 4096 in
example : tests check_b5167ffa0dff_30 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第八条（节选）　村民委员会的主要职责：（一）宣传宪法、法律、法规和国家的政策，教育和推动村民履行法律法规规定的义务、爱护公共财产，维护村民的合法权益；（二）办理本村的公共事务和公益事业，推动农村社区建设，加强农村基层社会管理服务；（三）支持和组织村民依法发展各种形式的合作经济和其他经济，承担本村生产的服务和协调工作，促进农村生产建设和经济发展；（四）尊重并支持集体经济组织依法独立进行经济活动的自主权，维护以家庭承包经营为基础、统分结合的双层经营体制，保障集体经济组织和村民、承包经营户、联户或者合伙的合法财产权和其他合法权益；（五）组织实施本村建设规划，兴修水利、道路等基础设施，指导村民建设住宅；（六）引导村民合理利用自然资源，保护和改善生态环境；（七）发展文化教育，普及卫生、科技知识，促进男女平等，做好计划生育工作，促进村民之间、村与村之间、民族之间的团结、互助，开展多种形式的社会主义精神文明创建活动；（八）依法调解民间纠纷，协助做好社区矫正、对刑释人员的安置帮教和维护社会治安工作，向人民政府反映村民的意见、要求，提出建议；（九）建立健全村务公开和民主管理制度；（十）向村民会议或者村民代表会议报告工作，执行村民会议和村民代表会议的决定；（十一）法律、法规规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_d911870738d1_8 : Rule :=
  ⟨"村民委员会的主要职责：", .role, ["宣传宪法、法律、法规和国家的政策，教育和推动村民履行法律法规规定的义务、爱护公共财产，维护村民的合法权益", "办理本村的公共事务和公益事业，推动农村社区建设，加强农村基层社会管理服务", "支持和组织村民依法发展各种形式的合作经济和其他经济，承担本村生产的服务和协调工作，促进农村生产建设和经济发展", "尊重并支持集体经济组织依法独立进行经济活动的自主权，维护以家庭承包经营为基础、统分结合的双层经营体制，保障集体经济组织和村民、承包经营户、联户或者合伙的合法财产权和其他合法权益", "组织实施本村建设规划，兴修水利、道路等基础设施，指导村民建设住宅", "引导村民合理利用自然资源，保护和改善生态环境", "发展文化教育，普及卫生、科技知识，促进男女平等，做好计划生育工作，促进村民之间、村与村之间、民族之间的团结、互助，开展多种形式的社会主义精神文明创建活动", "依法调解民间纠纷，协助做好社区矫正、对刑释人员的安置帮教和维护社会治安工作，向人民政府反映村民的意见、要求，提出建议", "建立健全村务公开和民主管理制度", "向村民会议或者村民代表会议报告工作，执行村民会议和村民代表会议的决定", "法律、法规规定的其他职责"]⟩
theorem rule_d911870738d1_8 (e : Evidence) :
    confirmed check_d911870738d1_8 e = true ↔ e.sameCase = true ∧ e.common check_d911870738d1_8.head = .yes ∧
      (∃ s ∈ check_d911870738d1_8.items, matched check_d911870738d1_8 e s = true) ∧
      (requiresAll check_d911870738d1_8.mode = true → ∀ s ∈ check_d911870738d1_8.items, accounted check_d911870738d1_8 e s = true) :=
  confirmed_iff check_d911870738d1_8 e
set_option maxRecDepth 4096 in
example : tests check_d911870738d1_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第十五条（节选）　涉及村民利益的下列事项，经村民会议讨论决定方可办理：（一）本村建设规划，经济和社会发展规划、年度计划；（二）本村公益事业的兴办和筹资筹劳方案及建设承包方案；（三）本村享受误工补贴的人员及补贴标准；（四）从村集体经济所得收益的使用方案；（五）土地承包经营方案；（六）村集体经济项目的立项、承包方案；（七）宅基地的使用方案；（八）征地补偿费的使用、分配方案；（九）以借贷、租赁、抵押或者其他方式处分村集体财产；（十）村民会议认为应当由村民会议讨论决定的涉及村民利益的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_d911870738d1_15 : Rule :=
  ⟨"涉及村民利益的下列事项，经村民会议讨论决定方可办理：", .candidate, ["本村建设规划，经济和社会发展规划、年度计划", "本村公益事业的兴办和筹资筹劳方案及建设承包方案", "本村享受误工补贴的人员及补贴标准", "从村集体经济所得收益的使用方案", "土地承包经营方案", "村集体经济项目的立项、承包方案", "宅基地的使用方案", "征地补偿费的使用、分配方案", "以借贷、租赁、抵押或者其他方式处分村集体财产", "村民会议认为应当由村民会议讨论决定的涉及村民利益的其他事项"]⟩
theorem rule_d911870738d1_15 (e : Evidence) :
    confirmed check_d911870738d1_15 e = true ↔ e.sameCase = true ∧ e.common check_d911870738d1_15.head = .yes ∧
      (∃ s ∈ check_d911870738d1_15.items, matched check_d911870738d1_15 e s = true) ∧
      (requiresAll check_d911870738d1_15.mode = true → ∀ s ∈ check_d911870738d1_15.items, accounted check_d911870738d1_15 e s = true) :=
  confirmed_iff check_d911870738d1_15 e
set_option maxRecDepth 4096 in
example : tests check_d911870738d1_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第十九条（节选）　在下列条件下开采，必须编制专门设计，并按照矿山安全规程规定履行审批手续：（一）有煤（岩）与瓦斯突出危险的；（二）有冲击地压的；（三）在水体下面开采的；（四）在需要保护的建筑物、构筑物和铁路、重要公路下面开采的；（五）法律、法规规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_faaa796157c7_19 : Rule :=
  ⟨"在下列条件下开采，必须编制专门设计，并按照矿山安全规程规定履行审批手续：", .candidate, ["有煤（岩）与瓦斯突出危险的", "有冲击地压的", "在水体下面开采的", "在需要保护的建筑物、构筑物和铁路、重要公路下面开采的", "法律、法规规定的其他情形"]⟩
theorem rule_faaa796157c7_19 (e : Evidence) :
    confirmed check_faaa796157c7_19 e = true ↔ e.sameCase = true ∧ e.common check_faaa796157c7_19.head = .yes ∧
      (∃ s ∈ check_faaa796157c7_19.items, matched check_faaa796157c7_19 e s = true) ∧
      (requiresAll check_faaa796157c7_19.mode = true → ∀ s ∈ check_faaa796157c7_19.items, accounted check_faaa796157c7_19 e s = true) :=
  confirmed_iff check_faaa796157c7_19 e
set_option maxRecDepth 4096 in
example : tests check_faaa796157c7_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第七十二条（节选）　行人、乘车人有下列行为之一的，处五十元罚款：（一）在车行道上拦车、带路或者从事兜售、发送物品等妨碍交通安全活动的；（二）机动车在高速公路上行驶，乘车人不按规定使用安全带的；（三）扒车、跳车、追车或者抛物击车的。
连续编号分项核对·择一事由的触发
-/
def check_8466f6c8c5a3_72 : Rule :=
  ⟨"行人、乘车人有下列行为之一的，处五十元罚款：", .reason, ["在车行道上拦车、带路或者从事兜售、发送物品等妨碍交通安全活动的", "机动车在高速公路上行驶，乘车人不按规定使用安全带的", "扒车、跳车、追车或者抛物击车的"]⟩
theorem rule_8466f6c8c5a3_72 (e : Evidence) :
    confirmed check_8466f6c8c5a3_72 e = true ↔ e.sameCase = true ∧ e.common check_8466f6c8c5a3_72.head = .yes ∧
      (∃ s ∈ check_8466f6c8c5a3_72.items, matched check_8466f6c8c5a3_72 e s = true) ∧
      (requiresAll check_8466f6c8c5a3_72.mode = true → ∀ s ∈ check_8466f6c8c5a3_72.items, accounted check_8466f6c8c5a3_72 e s = true) :=
  confirmed_iff check_8466f6c8c5a3_72 e
set_option maxRecDepth 4096 in
example : tests check_8466f6c8c5a3_72 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第七十三条（节选）　非机动车驾驶人或者所有人有下列行为之一的，处五十元罚款：（一）逆向行驶的；（二）进入高速公路、城市快速路或者封闭的机动车专用道路通行的；（三）醉酒驾驶、驾驭非机动车的；（四）非下肢残疾的人驾驶残疾人机动轮椅车的；（五）自行车、人力三轮车加装动力装置的；（六）驾驶未经登记或者未悬挂号牌的人力三轮车、电动自行车、残疾人机动轮椅车的；（七）使用伪造、变造非机动车号牌、行驶证，或者使用其他非机动车号牌、行驶证的；（八）擅自改变电动自行车、残疾人机动轮椅车结构、主要技术参数和性能的。
连续编号分项核对·择一事由的触发
-/
def check_8466f6c8c5a3_73 : Rule :=
  ⟨"非机动车驾驶人或者所有人有下列行为之一的，处五十元罚款：", .reason, ["逆向行驶的", "进入高速公路、城市快速路或者封闭的机动车专用道路通行的", "醉酒驾驶、驾驭非机动车的", "非下肢残疾的人驾驶残疾人机动轮椅车的", "自行车、人力三轮车加装动力装置的", "驾驶未经登记或者未悬挂号牌的人力三轮车、电动自行车、残疾人机动轮椅车的", "使用伪造、变造非机动车号牌、行驶证，或者使用其他非机动车号牌、行驶证的", "擅自改变电动自行车、残疾人机动轮椅车结构、主要技术参数和性能的"]⟩
theorem rule_8466f6c8c5a3_73 (e : Evidence) :
    confirmed check_8466f6c8c5a3_73 e = true ↔ e.sameCase = true ∧ e.common check_8466f6c8c5a3_73.head = .yes ∧
      (∃ s ∈ check_8466f6c8c5a3_73.items, matched check_8466f6c8c5a3_73 e s = true) ∧
      (requiresAll check_8466f6c8c5a3_73.mode = true → ∀ s ∈ check_8466f6c8c5a3_73.items, accounted check_8466f6c8c5a3_73 e s = true) :=
  confirmed_iff check_8466f6c8c5a3_73 e
set_option maxRecDepth 4096 in
example : tests check_8466f6c8c5a3_73 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第七十六条（节选）　机动车驾驶人有下列情形之一的，处一百五十元罚款：（一）不按交通信号灯指示通行的；（二）不按规定会车、超车、倒车、掉头或者占用超车道的；（三）不按规定停放影响其他车辆和行人通行的；（四）违反规定牵引故障机动车或者牵引挂车的；（五）运载超限物品不按规定的时间、路线、速度行驶的；（六）使用教练车不按指定的路线或者时间在道路上教练的；（七）拖拉机驶入大中城市中心城区内道路或者其他禁止通行道路的；（八）连续驾驶机动车超过四小时未停车休息或者停车休息时间少于二十分钟的；（九）在驾驶证丢失、损毁期间仍驾驶机动车的。
连续编号分项核对·择一事由的触发
-/
def check_8466f6c8c5a3_76 : Rule :=
  ⟨"机动车驾驶人有下列情形之一的，处一百五十元罚款：", .reason, ["不按交通信号灯指示通行的", "不按规定会车、超车、倒车、掉头或者占用超车道的", "不按规定停放影响其他车辆和行人通行的", "违反规定牵引故障机动车或者牵引挂车的", "运载超限物品不按规定的时间、路线、速度行驶的", "使用教练车不按指定的路线或者时间在道路上教练的", "拖拉机驶入大中城市中心城区内道路或者其他禁止通行道路的", "连续驾驶机动车超过四小时未停车休息或者停车休息时间少于二十分钟的", "在驾驶证丢失、损毁期间仍驾驶机动车的"]⟩
theorem rule_8466f6c8c5a3_76 (e : Evidence) :
    confirmed check_8466f6c8c5a3_76 e = true ↔ e.sameCase = true ∧ e.common check_8466f6c8c5a3_76.head = .yes ∧
      (∃ s ∈ check_8466f6c8c5a3_76.items, matched check_8466f6c8c5a3_76 e s = true) ∧
      (requiresAll check_8466f6c8c5a3_76.mode = true → ∀ s ∈ check_8466f6c8c5a3_76.items, accounted check_8466f6c8c5a3_76 e s = true) :=
  confirmed_iff check_8466f6c8c5a3_76 e
set_option maxRecDepth 4096 in
example : tests check_8466f6c8c5a3_76 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第九条（节选）　审计机关依法对下列事项进行审计：（一）本级人民政府财政部门具体组织的本级预算执行情况和决算草案，本级预算收入征收部门征收预算收入的情况，与本级人民政府财政部门直接发生预算缴款、拨款关系的部门、单位的预算执行情况和决算，未纳入本级人民政府预算管理的开发区（园区）的财政收支、财务收支情况，下级人民政府的预算执行情况和决算，以及其他财政收支情况；（二）国家和省重大经济社会政策措施贯彻落实情况；（三）国有自然资源资产的管理、配置、使用情况和生态环境保护情况；（四）国家的事业组织以及使用财政资金的其他事业组织、社会团体的财务收支情况；（五）国有企业、国有金融机构和国有资本占控股地位或者主导地位的企业、金融机构，参照国有企业管理的集体企业和金融机构的资产、负债、损益以及其他财务收支情况；（六）政府投资和以政府投资为主的建设项目的预算执行情况和决算，其他关系国家利益和公共利益的重大公共工程项目的资金管理使用和建设运营情况；（七）政府部门管理和其他单位受政府委托管理的社会保险基金、社会捐赠资金、住房公积金、住宅专项维修资金以及其他公共资金的财务收支情况；（八）国际组织和外国政府援助、贷款项目的财务收支情况；（九）法律、法规规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_0c47ceb99515_9 : Rule :=
  ⟨"审计机关依法对下列事项进行审计：", .candidate, ["本级人民政府财政部门具体组织的本级预算执行情况和决算草案，本级预算收入征收部门征收预算收入的情况，与本级人民政府财政部门直接发生预算缴款、拨款关系的部门、单位的预算执行情况和决算，未纳入本级人民政府预算管理的开发区（园区）的财政收支、财务收支情况，下级人民政府的预算执行情况和决算，以及其他财政收支情况", "国家和省重大经济社会政策措施贯彻落实情况", "国有自然资源资产的管理、配置、使用情况和生态环境保护情况", "国家的事业组织以及使用财政资金的其他事业组织、社会团体的财务收支情况", "国有企业、国有金融机构和国有资本占控股地位或者主导地位的企业、金融机构，参照国有企业管理的集体企业和金融机构的资产、负债、损益以及其他财务收支情况", "政府投资和以政府投资为主的建设项目的预算执行情况和决算，其他关系国家利益和公共利益的重大公共工程项目的资金管理使用和建设运营情况", "政府部门管理和其他单位受政府委托管理的社会保险基金、社会捐赠资金、住房公积金、住宅专项维修资金以及其他公共资金的财务收支情况", "国际组织和外国政府援助、贷款项目的财务收支情况", "法律、法规规定的其他事项"]⟩
theorem rule_0c47ceb99515_9 (e : Evidence) :
    confirmed check_0c47ceb99515_9 e = true ↔ e.sameCase = true ∧ e.common check_0c47ceb99515_9.head = .yes ∧
      (∃ s ∈ check_0c47ceb99515_9.items, matched check_0c47ceb99515_9 e s = true) ∧
      (requiresAll check_0c47ceb99515_9.mode = true → ∀ s ∈ check_0c47ceb99515_9.items, accounted check_0c47ceb99515_9 e s = true) :=
  confirmed_iff check_0c47ceb99515_9 e
set_option maxRecDepth 4096 in
example : tests check_0c47ceb99515_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第二十条（节选）　劳动能力鉴定委员会下设的办事机构，承办下列具体事务：（一）受理劳动能力鉴定申请；（二）组织劳动能力和与劳动能力相关事项的鉴定；（三）保管劳动能力鉴定档案；（四）调查、统计劳动能力鉴定情况；（五）提供免费咨询服务；（六）其他事务性工作。
连续编号分项核对·列举事项的分项归属
-/
def check_01e6c2befb13_20 : Rule :=
  ⟨"劳动能力鉴定委员会下设的办事机构，承办下列具体事务：", .candidate, ["受理劳动能力鉴定申请", "组织劳动能力和与劳动能力相关事项的鉴定", "保管劳动能力鉴定档案", "调查、统计劳动能力鉴定情况", "提供免费咨询服务", "其他事务性工作"]⟩
theorem rule_01e6c2befb13_20 (e : Evidence) :
    confirmed check_01e6c2befb13_20 e = true ↔ e.sameCase = true ∧ e.common check_01e6c2befb13_20.head = .yes ∧
      (∃ s ∈ check_01e6c2befb13_20.items, matched check_01e6c2befb13_20 e s = true) ∧
      (requiresAll check_01e6c2befb13_20.mode = true → ∀ s ∈ check_01e6c2befb13_20.items, accounted check_01e6c2befb13_20 e s = true) :=
  confirmed_iff check_01e6c2befb13_20 e
set_option maxRecDepth 4096 in
example : tests check_01e6c2befb13_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文节选
第十五条（节选）　教育督导机构应当对下列事项，组织开展评估监测：（一）区域义务教育优质均衡发展情况；（二）教育现代化发展水平情况；（三）教师队伍建设、办学条件、教育教学质量等学校办学水平情况；（四）法律法规和国家教育政策规定的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_2c00c8acf75e_15 : Rule :=
  ⟨"教育督导机构应当对下列事项，组织开展评估监测：", .candidate, ["区域义务教育优质均衡发展情况", "教育现代化发展水平情况", "教师队伍建设、办学条件、教育教学质量等学校办学水平情况", "法律法规和国家教育政策规定的其他事项"]⟩
theorem rule_2c00c8acf75e_15 (e : Evidence) :
    confirmed check_2c00c8acf75e_15 e = true ↔ e.sameCase = true ∧ e.common check_2c00c8acf75e_15.head = .yes ∧
      (∃ s ∈ check_2c00c8acf75e_15.items, matched check_2c00c8acf75e_15 e s = true) ∧
      (requiresAll check_2c00c8acf75e_15.mode = true → ∀ s ∈ check_2c00c8acf75e_15.items, accounted check_2c00c8acf75e_15 e s = true) :=
  confirmed_iff check_2c00c8acf75e_15 e
set_option maxRecDepth 4096 in
example : tests check_2c00c8acf75e_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第四十一条（节选）　网络产品和服务提供者应当建立健全未成年人网络保护机制，依法履行未成年人保护义务，遵守下列规定：（一）建立便捷、合理、有效的举报和投诉渠道，及时受理、处理涉及未成年人的举报、投诉；（二）建立网络信息生产和传播自查、内部审核和处理制度；（三）设置防沉迷技术措施，不得向未成年人提供诱导沉迷的产品和服务；（四）建立未成年人个人信息保护制度，发现未成年人私密信息或者未成年人通过网络发布私密信息的，应当及时提示，并采取必要的保护措施；（五）建立未成年人网络欺凌预警预防机制，设立紧急防护功能；（六）不得推送可能引发模仿不安全行为、诱导不良嗜好或者违反社会公德等影响未成年人身心健康的信息；（七）法律、法规的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_ccccba7c81f0_41 : Rule :=
  ⟨"网络产品和服务提供者应当建立健全未成年人网络保护机制，依法履行未成年人保护义务，遵守下列规定：", .duty, ["建立便捷、合理、有效的举报和投诉渠道，及时受理、处理涉及未成年人的举报、投诉", "建立网络信息生产和传播自查、内部审核和处理制度", "设置防沉迷技术措施，不得向未成年人提供诱导沉迷的产品和服务", "建立未成年人个人信息保护制度，发现未成年人私密信息或者未成年人通过网络发布私密信息的，应当及时提示，并采取必要的保护措施", "建立未成年人网络欺凌预警预防机制，设立紧急防护功能", "不得推送可能引发模仿不安全行为、诱导不良嗜好或者违反社会公德等影响未成年人身心健康的信息", "法律、法规的其他规定"]⟩
theorem rule_ccccba7c81f0_41 (e : Evidence) :
    confirmed check_ccccba7c81f0_41 e = true ↔ e.sameCase = true ∧ e.common check_ccccba7c81f0_41.head = .yes ∧
      (∃ s ∈ check_ccccba7c81f0_41.items, matched check_ccccba7c81f0_41 e s = true) ∧
      (requiresAll check_ccccba7c81f0_41.mode = true → ∀ s ∈ check_ccccba7c81f0_41.items, accounted check_ccccba7c81f0_41 e s = true) :=
  confirmed_iff check_ccccba7c81f0_41 e
set_option maxRecDepth 4096 in
example : tests check_ccccba7c81f0_41 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第九条（节选）　县级以上人民政府交通运输主管部门应当履行下列水上交通安全管理职责：（一）组织港航、船舶检验等管理机构依法承担水上交通安全管理相关工作；（二）督促、指导水路运输和港口经营单位建立健全并落实水上交通安全生产和安全管理责任制度、及时排查和整治安全隐患；（三）法律、法规、规章和本级人民政府规定的其他水上交通安全管理职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_b99909327e05_9 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门应当履行下列水上交通安全管理职责：", .role, ["组织港航、船舶检验等管理机构依法承担水上交通安全管理相关工作", "督促、指导水路运输和港口经营单位建立健全并落实水上交通安全生产和安全管理责任制度、及时排查和整治安全隐患", "法律、法规、规章和本级人民政府规定的其他水上交通安全管理职责"]⟩
theorem rule_b99909327e05_9 (e : Evidence) :
    confirmed check_b99909327e05_9 e = true ↔ e.sameCase = true ∧ e.common check_b99909327e05_9.head = .yes ∧
      (∃ s ∈ check_b99909327e05_9.items, matched check_b99909327e05_9 e s = true) ∧
      (requiresAll check_b99909327e05_9.mode = true → ∀ s ∈ check_b99909327e05_9.items, accounted check_b99909327e05_9 e s = true) :=
  confirmed_iff check_b99909327e05_9 e
set_option maxRecDepth 4096 in
example : tests check_b99909327e05_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文节选
第二十四条（节选）　公安边防部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分:（一）不依法办理《出海船舶户口簿》、《出海船民证》的；（二）泄露在边防治安管理工作中知悉的个人信息，侵害当事人合法权益的；（三）不按照规定将收缴的罚款及没收的违法所得上缴国库的；（四）不依法履行法定监督管理职责的；（五）有其他滥用职权、玩忽职守、徇私舞弊行为的。
连续编号分项核对·择一事由的触发
-/
def check_2a1744aeb26f_24 : Rule :=
  ⟨"公安边防部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分:", .reason, ["不依法办理《出海船舶户口簿》、《出海船民证》的", "泄露在边防治安管理工作中知悉的个人信息，侵害当事人合法权益的", "不按照规定将收缴的罚款及没收的违法所得上缴国库的", "不依法履行法定监督管理职责的", "有其他滥用职权、玩忽职守、徇私舞弊行为的"]⟩
theorem rule_2a1744aeb26f_24 (e : Evidence) :
    confirmed check_2a1744aeb26f_24 e = true ↔ e.sameCase = true ∧ e.common check_2a1744aeb26f_24.head = .yes ∧
      (∃ s ∈ check_2a1744aeb26f_24.items, matched check_2a1744aeb26f_24 e s = true) ∧
      (requiresAll check_2a1744aeb26f_24.mode = true → ∀ s ∈ check_2a1744aeb26f_24.items, accounted check_2a1744aeb26f_24 e s = true) :=
  confirmed_iff check_2a1744aeb26f_24 e
set_option maxRecDepth 4096 in
example : tests check_2a1744aeb26f_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第九条（节选）　下列事项可以申请法律援助：（一）依法请求国家赔偿的；（二）请求给予社会保险待遇或者最低生活保障待遇的；（三）请求发给抚恤金、救济金的；（四）请求给付赡养费、抚养费、扶养费的；（五）请求支付劳动报酬的；（六）请求医疗事故、交通事故、工伤事故赔偿的；（七）主张因见义勇为行为产生的民事权益的；（八）其他按规定可以提供法律援助的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_8bd008931384_9 : Rule :=
  ⟨"下列事项可以申请法律援助：", .candidate, ["依法请求国家赔偿的", "请求给予社会保险待遇或者最低生活保障待遇的", "请求发给抚恤金、救济金的", "请求给付赡养费、抚养费、扶养费的", "请求支付劳动报酬的", "请求医疗事故、交通事故、工伤事故赔偿的", "主张因见义勇为行为产生的民事权益的", "其他按规定可以提供法律援助的事项"]⟩
theorem rule_8bd008931384_9 (e : Evidence) :
    confirmed check_8bd008931384_9 e = true ↔ e.sameCase = true ∧ e.common check_8bd008931384_9.head = .yes ∧
      (∃ s ∈ check_8bd008931384_9.items, matched check_8bd008931384_9 e s = true) ∧
      (requiresAll check_8bd008931384_9.mode = true → ∀ s ∈ check_8bd008931384_9.items, accounted check_8bd008931384_9 e s = true) :=
  confirmed_iff check_8bd008931384_9 e
set_option maxRecDepth 4096 in
example : tests check_8bd008931384_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第十二条（节选）　法律援助主要采取下列形式：（一）法律咨询、代拟法律文书；（二）刑事辩护和刑事代理；（三）民事诉讼代理；（四）行政诉讼和行政复议代理；（五）仲裁代理；（六）非诉讼法律事务代理；（七）公证证明；（八）其他形式的法律服务。
连续编号分项核对·列举事项的分项归属
-/
def check_8bd008931384_12 : Rule :=
  ⟨"法律援助主要采取下列形式：", .candidate, ["法律咨询、代拟法律文书", "刑事辩护和刑事代理", "民事诉讼代理", "行政诉讼和行政复议代理", "仲裁代理", "非诉讼法律事务代理", "公证证明", "其他形式的法律服务"]⟩
theorem rule_8bd008931384_12 (e : Evidence) :
    confirmed check_8bd008931384_12 e = true ↔ e.sameCase = true ∧ e.common check_8bd008931384_12.head = .yes ∧
      (∃ s ∈ check_8bd008931384_12.items, matched check_8bd008931384_12 e s = true) ∧
      (requiresAll check_8bd008931384_12.mode = true → ∀ s ∈ check_8bd008931384_12.items, accounted check_8bd008931384_12 e s = true) :=
  confirmed_iff check_8bd008931384_12 e
set_option maxRecDepth 4096 in
example : tests check_8bd008931384_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省流动人口居住登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a13721974
原文节选
第十二条（节选）　属于下列情形的流动人口，可以不申报居住登记，按照以下规定由有关单位进行身份信息登记：（一）在宾馆、酒店、旅店、招待所、民宿以及可供住宿的其他经营性服务场所居住的，由经营者办理住宿登记；（二）在医疗机构住院就医的，由医疗机构办理住院登记；（三）在学校、培训机构寄宿就学或者培训的，由学校、培训机构办理入学登记；（四）在救助站接受救助的，由救助管理机构办理救助登记。
连续编号分项核对·列举事项的分项归属
-/
def check_cd41d87a21bb_12 : Rule :=
  ⟨"属于下列情形的流动人口，可以不申报居住登记，按照以下规定由有关单位进行身份信息登记：", .candidate, ["在宾馆、酒店、旅店、招待所、民宿以及可供住宿的其他经营性服务场所居住的，由经营者办理住宿登记", "在医疗机构住院就医的，由医疗机构办理住院登记", "在学校、培训机构寄宿就学或者培训的，由学校、培训机构办理入学登记", "在救助站接受救助的，由救助管理机构办理救助登记"]⟩
theorem rule_cd41d87a21bb_12 (e : Evidence) :
    confirmed check_cd41d87a21bb_12 e = true ↔ e.sameCase = true ∧ e.common check_cd41d87a21bb_12.head = .yes ∧
      (∃ s ∈ check_cd41d87a21bb_12.items, matched check_cd41d87a21bb_12 e s = true) ∧
      (requiresAll check_cd41d87a21bb_12.mode = true → ∀ s ∈ check_cd41d87a21bb_12.items, accounted check_cd41d87a21bb_12 e s = true) :=
  confirmed_iff check_cd41d87a21bb_12 e
set_option maxRecDepth 4096 in
example : tests check_cd41d87a21bb_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第十四条（节选）　下列项目用海，报省人民政府审批：（一）填海不足五十公顷的项目用海；（二）围海五十公顷以上不足一百公顷的项目用海；（三）五百公顷以上不足七百公顷的不改变海域自然属性的项目用海；（四）省人民政府规定的其他项目用海。
连续编号分项核对·列举事项的分项归属
-/
def check_9f30a973ea2c_14 : Rule :=
  ⟨"下列项目用海，报省人民政府审批：", .candidate, ["填海不足五十公顷的项目用海", "围海五十公顷以上不足一百公顷的项目用海", "五百公顷以上不足七百公顷的不改变海域自然属性的项目用海", "省人民政府规定的其他项目用海"]⟩
theorem rule_9f30a973ea2c_14 (e : Evidence) :
    confirmed check_9f30a973ea2c_14 e = true ↔ e.sameCase = true ∧ e.common check_9f30a973ea2c_14.head = .yes ∧
      (∃ s ∈ check_9f30a973ea2c_14.items, matched check_9f30a973ea2c_14 e s = true) ∧
      (requiresAll check_9f30a973ea2c_14.mode = true → ∀ s ∈ check_9f30a973ea2c_14.items, accounted check_9f30a973ea2c_14 e s = true) :=
  confirmed_iff check_9f30a973ea2c_14 e
set_option maxRecDepth 4096 in
example : tests check_9f30a973ea2c_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第十二条（节选）　公安派出所按照国家和省有关规定，履行下列消防工作职责：（一）开展消防安全宣传教育；（二）开展日常消防监督检查，依法处理有关消防安全违法行为；（三）协助消防救援机构做好火灾事故现场治安秩序维护工作。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_3c86310b273e_12 : Rule :=
  ⟨"公安派出所按照国家和省有关规定，履行下列消防工作职责：", .role, ["开展消防安全宣传教育", "开展日常消防监督检查，依法处理有关消防安全违法行为", "协助消防救援机构做好火灾事故现场治安秩序维护工作"]⟩
theorem rule_3c86310b273e_12 (e : Evidence) :
    confirmed check_3c86310b273e_12 e = true ↔ e.sameCase = true ∧ e.common check_3c86310b273e_12.head = .yes ∧
      (∃ s ∈ check_3c86310b273e_12.items, matched check_3c86310b273e_12 e s = true) ∧
      (requiresAll check_3c86310b273e_12.mode = true → ∀ s ∈ check_3c86310b273e_12.items, accounted check_3c86310b273e_12 e s = true) :=
  confirmed_iff check_3c86310b273e_12 e
set_option maxRecDepth 4096 in
example : tests check_3c86310b273e_12 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第四十五条（节选）　知识产权快速协同保护机构提供下列公共服务：（一）国家知识产权主管部门委托的知识产权快速审查、快速确权等服务；（二）知识产权快速维权、纠纷调解等服务；（三）知识产权保护技术服务；（四）知识产权分析预警、政策研究、宣传培训等服务。
连续编号分项核对·列举事项的分项归属
-/
def check_d649c9985651_45 : Rule :=
  ⟨"知识产权快速协同保护机构提供下列公共服务：", .candidate, ["国家知识产权主管部门委托的知识产权快速审查、快速确权等服务", "知识产权快速维权、纠纷调解等服务", "知识产权保护技术服务", "知识产权分析预警、政策研究、宣传培训等服务"]⟩
theorem rule_d649c9985651_45 (e : Evidence) :
    confirmed check_d649c9985651_45 e = true ↔ e.sameCase = true ∧ e.common check_d649c9985651_45.head = .yes ∧
      (∃ s ∈ check_d649c9985651_45.items, matched check_d649c9985651_45 e s = true) ∧
      (requiresAll check_d649c9985651_45.mode = true → ∀ s ∈ check_d649c9985651_45.items, accounted check_d649c9985651_45 e s = true) :=
  confirmed_iff check_d649c9985651_45 e
set_option maxRecDepth 4096 in
example : tests check_d649c9985651_45 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第二十八条（节选）　管道企业应当建立健全与管道所在地乡镇人民政府、街道办事处的信息沟通机制，向乡镇人民政府、街道办事处报送下列材料或者信息：（一）管道中线测量成果表、管道线路带状地形图；（二）管道建设后续问题处理的责任单位、联系方式；（三）管道安全隐患排查、治理情况；（四）管道停止运行、封存、报废或者重新启用等信息；（五）管道建设、保护的其他信息。
连续编号分项核对·列举事项的分项归属
-/
def check_2076f8be197a_28 : Rule :=
  ⟨"管道企业应当建立健全与管道所在地乡镇人民政府、街道办事处的信息沟通机制，向乡镇人民政府、街道办事处报送下列材料或者信息：", .candidate, ["管道中线测量成果表、管道线路带状地形图", "管道建设后续问题处理的责任单位、联系方式", "管道安全隐患排查、治理情况", "管道停止运行、封存、报废或者重新启用等信息", "管道建设、保护的其他信息"]⟩
theorem rule_2076f8be197a_28 (e : Evidence) :
    confirmed check_2076f8be197a_28 e = true ↔ e.sameCase = true ∧ e.common check_2076f8be197a_28.head = .yes ∧
      (∃ s ∈ check_2076f8be197a_28.items, matched check_2076f8be197a_28 e s = true) ∧
      (requiresAll check_2076f8be197a_28.mode = true → ∀ s ∈ check_2076f8be197a_28.items, accounted check_2076f8be197a_28 e s = true) :=
  confirmed_iff check_2076f8be197a_28 e
set_option maxRecDepth 4096 in
example : tests check_2076f8be197a_28 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第三十三条（节选）　县级以上人民政府发展改革（能源）、公安、应急管理等部门依法履行职责时，有权采取下列措施：（一）询问有关管道安全情况并查阅、复制或者抄录有关资料；（二）检查管道标志和警示牌设置情况；（三）检查、测试管道保护设施、设备、器材；（四）检查管道保护制度制定、实施及相关岗位人员配备情况；（五）法律、法规规定的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_2076f8be197a_33 : Rule :=
  ⟨"县级以上人民政府发展改革（能源）、公安、应急管理等部门依法履行职责时，有权采取下列措施：", .candidate, ["询问有关管道安全情况并查阅、复制或者抄录有关资料", "检查管道标志和警示牌设置情况", "检查、测试管道保护设施、设备、器材", "检查管道保护制度制定、实施及相关岗位人员配备情况", "法律、法规规定的其他措施"]⟩
theorem rule_2076f8be197a_33 (e : Evidence) :
    confirmed check_2076f8be197a_33 e = true ↔ e.sameCase = true ∧ e.common check_2076f8be197a_33.head = .yes ∧
      (∃ s ∈ check_2076f8be197a_33.items, matched check_2076f8be197a_33 e s = true) ∧
      (requiresAll check_2076f8be197a_33.mode = true → ∀ s ∈ check_2076f8be197a_33.items, accounted check_2076f8be197a_33 e s = true) :=
  confirmed_iff check_2076f8be197a_33 e
set_option maxRecDepth 4096 in
example : tests check_2076f8be197a_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第十九条（节选）　申请开采下列矿产资源，由省地质矿产主管部门审批登记并颁发采矿许可证：（一）国务院地质矿产主管部门审批登记范围以外的储量规模为中型以上的矿产资源；（二）萤石、宝玉石以及其他由省人民政府确定的稀缺的或者具有重要经济价值、用途的矿产资源；（三）年产量一百万吨以上用作普通建筑材料的砂、石、粘土矿产；（四）国务院地质矿产主管部门授权审批登记的矿产资源。
连续编号分项核对·列举事项的分项归属
-/
def check_92bb65534183_19 : Rule :=
  ⟨"申请开采下列矿产资源，由省地质矿产主管部门审批登记并颁发采矿许可证：", .candidate, ["国务院地质矿产主管部门审批登记范围以外的储量规模为中型以上的矿产资源", "萤石、宝玉石以及其他由省人民政府确定的稀缺的或者具有重要经济价值、用途的矿产资源", "年产量一百万吨以上用作普通建筑材料的砂、石、粘土矿产", "国务院地质矿产主管部门授权审批登记的矿产资源"]⟩
theorem rule_92bb65534183_19 (e : Evidence) :
    confirmed check_92bb65534183_19 e = true ↔ e.sameCase = true ∧ e.common check_92bb65534183_19.head = .yes ∧
      (∃ s ∈ check_92bb65534183_19.items, matched check_92bb65534183_19 e s = true) ∧
      (requiresAll check_92bb65534183_19.mode = true → ∀ s ∈ check_92bb65534183_19.items, accounted check_92bb65534183_19 e s = true) :=
  confirmed_iff check_92bb65534183_19 e
set_option maxRecDepth 4096 in
example : tests check_92bb65534183_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第二十条（节选）　申请开采下列矿产资源，由市（地）地质矿产主管部门审批登记并颁发采矿许可证：（一）储量规模为小型的金属矿产资源；（二）年产量五十万吨以上一百万吨以下用作普通建筑材料的砂、石、粘土矿产；（三）省地质矿产主管部门授权审批登记的矿产资源。
连续编号分项核对·列举事项的分项归属
-/
def check_92bb65534183_20 : Rule :=
  ⟨"申请开采下列矿产资源，由市（地）地质矿产主管部门审批登记并颁发采矿许可证：", .candidate, ["储量规模为小型的金属矿产资源", "年产量五十万吨以上一百万吨以下用作普通建筑材料的砂、石、粘土矿产", "省地质矿产主管部门授权审批登记的矿产资源"]⟩
theorem rule_92bb65534183_20 (e : Evidence) :
    confirmed check_92bb65534183_20 e = true ↔ e.sameCase = true ∧ e.common check_92bb65534183_20.head = .yes ∧
      (∃ s ∈ check_92bb65534183_20.items, matched check_92bb65534183_20 e s = true) ∧
      (requiresAll check_92bb65534183_20.mode = true → ∀ s ∈ check_92bb65534183_20.items, accounted check_92bb65534183_20 e s = true) :=
  confirmed_iff check_92bb65534183_20 e
set_option maxRecDepth 4096 in
example : tests check_92bb65534183_20 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第二十一条（节选）　下列人员可以申请医疗救助：（一）最低生活保障家庭成员；（二）特困供养人员；（三）最低生活保障边缘家庭成员；（四）因患大病规定范围内的医疗费用自负部分超出家庭承受能力，导致家庭实际生活水平低于当地最低生活保障边缘家庭标准的人员；（五）县级以上人民政府规定的其他特殊困难人员。
连续编号分项核对·列举事项的分项归属
-/
def check_f99aa438d81a_21 : Rule :=
  ⟨"下列人员可以申请医疗救助：", .candidate, ["最低生活保障家庭成员", "特困供养人员", "最低生活保障边缘家庭成员", "因患大病规定范围内的医疗费用自负部分超出家庭承受能力，导致家庭实际生活水平低于当地最低生活保障边缘家庭标准的人员", "县级以上人民政府规定的其他特殊困难人员"]⟩
theorem rule_f99aa438d81a_21 (e : Evidence) :
    confirmed check_f99aa438d81a_21 e = true ↔ e.sameCase = true ∧ e.common check_f99aa438d81a_21.head = .yes ∧
      (∃ s ∈ check_f99aa438d81a_21.items, matched check_f99aa438d81a_21 e s = true) ∧
      (requiresAll check_f99aa438d81a_21.mode = true → ∀ s ∈ check_f99aa438d81a_21.items, accounted check_f99aa438d81a_21 e s = true) :=
  confirmed_iff check_f99aa438d81a_21 e
set_option maxRecDepth 4096 in
example : tests check_f99aa438d81a_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第三条（节选）　本条例所称红色资源，是指中国共产党团结带领各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、教育意义、纪念意义的下列资源：（一）重要旧址、遗址、遗迹、代表性建筑、纪念设施或者场所等不可移动红色资源；（二）重要档案、文献、手稿、实物、声像资料等可移动红色资源；（三）英雄模范人物和集体的形象、事迹以及具有重要影响的文艺作品、口述记忆、红色地名等非物质红色资源。
连续编号分项核对·列举事项的分项归属
-/
def check_a0a93f3d2fce_3 : Rule :=
  ⟨"本条例所称红色资源，是指中国共产党团结带领各族人民在新民主主义革命时期、社会主义革命和建设时期、改革开放和社会主义现代化建设新时期、中国特色社会主义新时代所形成的具有历史价值、教育意义、纪念意义的下列资源：", .candidate, ["重要旧址、遗址、遗迹、代表性建筑、纪念设施或者场所等不可移动红色资源", "重要档案、文献、手稿、实物、声像资料等可移动红色资源", "英雄模范人物和集体的形象、事迹以及具有重要影响的文艺作品、口述记忆、红色地名等非物质红色资源"]⟩
theorem rule_a0a93f3d2fce_3 (e : Evidence) :
    confirmed check_a0a93f3d2fce_3 e = true ↔ e.sameCase = true ∧ e.common check_a0a93f3d2fce_3.head = .yes ∧
      (∃ s ∈ check_a0a93f3d2fce_3.items, matched check_a0a93f3d2fce_3 e s = true) ∧
      (requiresAll check_a0a93f3d2fce_3.mode = true → ∀ s ∈ check_a0a93f3d2fce_3.items, accounted check_a0a93f3d2fce_3 e s = true) :=
  confirmed_iff check_a0a93f3d2fce_3 e
set_option maxRecDepth 4096 in
example : tests check_a0a93f3d2fce_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第十七条（节选）　省和有关设区的市、县（市、区）人民政府及其发展改革、能源等部门，应当根据资源条件按照下列规定推进可再生能源开发利用：（一）推进集中式和分布式光伏开发利用，支持光伏开发利用项目与农业、林业、渔业、工业、建筑、交通、水利、通信设施、市政基础设施等融合发展；（二）制定海上风电发展年度目标、海上风电场建设技术标准和管理制度，推进深远海风电母港建设，推动风电产业集聚发展；（三）加大潮流能、潮汐能、波浪能等海洋能开发利用新技术、新装备的创新研发力度，支持海洋能规模化利用；（四）应用生物质能、地热能等其他可再生能源。
连续编号分项核对·列举事项的分项归属
-/
def check_d7b78ac9e847_17 : Rule :=
  ⟨"省和有关设区的市、县（市、区）人民政府及其发展改革、能源等部门，应当根据资源条件按照下列规定推进可再生能源开发利用：", .candidate, ["推进集中式和分布式光伏开发利用，支持光伏开发利用项目与农业、林业、渔业、工业、建筑、交通、水利、通信设施、市政基础设施等融合发展", "制定海上风电发展年度目标、海上风电场建设技术标准和管理制度，推进深远海风电母港建设，推动风电产业集聚发展", "加大潮流能、潮汐能、波浪能等海洋能开发利用新技术、新装备的创新研发力度，支持海洋能规模化利用", "应用生物质能、地热能等其他可再生能源"]⟩
theorem rule_d7b78ac9e847_17 (e : Evidence) :
    confirmed check_d7b78ac9e847_17 e = true ↔ e.sameCase = true ∧ e.common check_d7b78ac9e847_17.head = .yes ∧
      (∃ s ∈ check_d7b78ac9e847_17.items, matched check_d7b78ac9e847_17 e s = true) ∧
      (requiresAll check_d7b78ac9e847_17.mode = true → ∀ s ∈ check_d7b78ac9e847_17.items, accounted check_d7b78ac9e847_17 e s = true) :=
  confirmed_iff check_d7b78ac9e847_17 e
set_option maxRecDepth 4096 in
example : tests check_d7b78ac9e847_17 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第三十八条（节选）　建设、购买、运营绿色建筑实行下列扶持政策：（一）因采用墙体保温技术增加的建筑面积不计入容积率核算和不动产登记的建筑面积；（二）利用太阳能、浅层地热能、空气能的，建设单位可以按照国家和省有关规定申请项目资金补助；（三）居住建筑采用地源热泵技术供暖制冷的，供暖制冷系统用电可以执行居民峰谷分时电价；（四）使用住房公积金贷款购买二星级以上绿色建筑的，公积金贷款额度最高可以上浮百分之二十，具体比例由设区的市住房公积金管理部门确定。
连续编号分项核对·列举事项的分项归属
-/
def check_1084ab218d70_38 : Rule :=
  ⟨"建设、购买、运营绿色建筑实行下列扶持政策：", .candidate, ["因采用墙体保温技术增加的建筑面积不计入容积率核算和不动产登记的建筑面积", "利用太阳能、浅层地热能、空气能的，建设单位可以按照国家和省有关规定申请项目资金补助", "居住建筑采用地源热泵技术供暖制冷的，供暖制冷系统用电可以执行居民峰谷分时电价", "使用住房公积金贷款购买二星级以上绿色建筑的，公积金贷款额度最高可以上浮百分之二十，具体比例由设区的市住房公积金管理部门确定"]⟩
theorem rule_1084ab218d70_38 (e : Evidence) :
    confirmed check_1084ab218d70_38 e = true ↔ e.sameCase = true ∧ e.common check_1084ab218d70_38.head = .yes ∧
      (∃ s ∈ check_1084ab218d70_38.items, matched check_1084ab218d70_38 e s = true) ∧
      (requiresAll check_1084ab218d70_38.mode = true → ∀ s ∈ check_1084ab218d70_38.items, accounted check_1084ab218d70_38 e s = true) :=
  confirmed_iff check_1084ab218d70_38 e
set_option maxRecDepth 4096 in
example : tests check_1084ab218d70_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第三十一条（节选）　下列参保人员达到法定退休年龄后，从其办理退休手续的次月起，按月领取基本养老金，直至死亡：（一）1997年12月31日以前参加工作，1998年1月1日以后至2010年12月31日以前退休且缴费年限（包括视同缴费年限）满十年的；（二）1997年12月31日以前参加工作，2011年1月1日以后退休且缴费年限满十五年的；（三）1998年1月1日以后参加工作，缴费年限满十五年的。
连续编号分项核对·列举事项的分项归属
-/
def check_e81b1a594a42_31 : Rule :=
  ⟨"下列参保人员达到法定退休年龄后，从其办理退休手续的次月起，按月领取基本养老金，直至死亡：", .candidate, ["1997年12月31日以前参加工作，1998年1月1日以后至2010年12月31日以前退休且缴费年限（包括视同缴费年限）满十年的", "1997年12月31日以前参加工作，2011年1月1日以后退休且缴费年限满十五年的", "1998年1月1日以后参加工作，缴费年限满十五年的"]⟩
theorem rule_e81b1a594a42_31 (e : Evidence) :
    confirmed check_e81b1a594a42_31 e = true ↔ e.sameCase = true ∧ e.common check_e81b1a594a42_31.head = .yes ∧
      (∃ s ∈ check_e81b1a594a42_31.items, matched check_e81b1a594a42_31 e s = true) ∧
      (requiresAll check_e81b1a594a42_31.mode = true → ∀ s ∈ check_e81b1a594a42_31.items, accounted check_e81b1a594a42_31 e s = true) :=
  confirmed_iff check_e81b1a594a42_31 e
set_option maxRecDepth 4096 in
example : tests check_e81b1a594a42_31 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第十九条（节选）　符合下列条件的组织和团体，可以申请或者被推荐为非物质文化遗产代表性传承单位：（一）掌握某项非物质文化遗产的表演艺术、传统工艺、制作技艺等表现形态；（二）具有若干名该项非物质文化遗产的代表性传承人，并积极开展传承活动；（三）保存该项非物质文化遗产的原始资料、代表性实物；（四）在一定区域内被公认具有代表性或者较大影响。
连续编号分项核对·列举事项的分项归属
-/
def check_27d97e437ab1_19 : Rule :=
  ⟨"符合下列条件的组织和团体，可以申请或者被推荐为非物质文化遗产代表性传承单位：", .candidate, ["掌握某项非物质文化遗产的表演艺术、传统工艺、制作技艺等表现形态", "具有若干名该项非物质文化遗产的代表性传承人，并积极开展传承活动", "保存该项非物质文化遗产的原始资料、代表性实物", "在一定区域内被公认具有代表性或者较大影响"]⟩
theorem rule_27d97e437ab1_19 (e : Evidence) :
    confirmed check_27d97e437ab1_19 e = true ↔ e.sameCase = true ∧ e.common check_27d97e437ab1_19.head = .yes ∧
      (∃ s ∈ check_27d97e437ab1_19.items, matched check_27d97e437ab1_19 e s = true) ∧
      (requiresAll check_27d97e437ab1_19.mode = true → ∀ s ∈ check_27d97e437ab1_19.items, accounted check_27d97e437ab1_19 e s = true) :=
  confirmed_iff check_27d97e437ab1_19 e
set_option maxRecDepth 4096 in
example : tests check_27d97e437ab1_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第四十三条（节选）　各级人民政府及有关部门违反本条例规定，有下列行为之一的，由县级以上人民代表大会常务委员会、乡（镇）人民代表大会主席团责令限期改正：（一）未按规定编制和提交预算草案、预算执行情况报告、预算调整方案、决算草案及部门预算、决算草案和有关材料的；（二）未按规定将有关规范性文件报送本级人民代表大会常务委员会备案的；（三）未按要求研究处理对预算草案、预算调整方案、决算草案的初步审查或者研究意见，或者未按要求及时反馈研究处理情况的；（四）未按要求研究处理对预算执行情况报告、审计工作报告、审计查出问题整改情况报告的审议意见，或者未按要求及时报告研究处理情况的；（五）未将派出机关（机构）编制的预算纳入设立该派出机关（机构）的人民政府本级预算的；（六）其他违反预算审查监督规定的行为。
连续编号分项核对·择一事由的触发
-/
def check_010f64d20836_43 : Rule :=
  ⟨"各级人民政府及有关部门违反本条例规定，有下列行为之一的，由县级以上人民代表大会常务委员会、乡（镇）人民代表大会主席团责令限期改正：", .reason, ["未按规定编制和提交预算草案、预算执行情况报告、预算调整方案、决算草案及部门预算、决算草案和有关材料的", "未按规定将有关规范性文件报送本级人民代表大会常务委员会备案的", "未按要求研究处理对预算草案、预算调整方案、决算草案的初步审查或者研究意见，或者未按要求及时反馈研究处理情况的", "未按要求研究处理对预算执行情况报告、审计工作报告、审计查出问题整改情况报告的审议意见，或者未按要求及时报告研究处理情况的", "未将派出机关（机构）编制的预算纳入设立该派出机关（机构）的人民政府本级预算的", "其他违反预算审查监督规定的行为"]⟩
theorem rule_010f64d20836_43 (e : Evidence) :
    confirmed check_010f64d20836_43 e = true ↔ e.sameCase = true ∧ e.common check_010f64d20836_43.head = .yes ∧
      (∃ s ∈ check_010f64d20836_43.items, matched check_010f64d20836_43 e s = true) ∧
      (requiresAll check_010f64d20836_43.mode = true → ∀ s ∈ check_010f64d20836_43.items, accounted check_010f64d20836_43 e s = true) :=
  confirmed_iff check_010f64d20836_43 e
set_option maxRecDepth 4096 in
example : tests check_010f64d20836_43 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第三十八条（节选）　在风景名胜区内进行下列活动，应当经风景名胜区管理机构审核后，依照有关法律、法规的规定办理审批手续：（一）设置、张贴户外商业广告的；（二）举办大型游乐等活动的；（三）改变水资源、水环境自然状态的；（四）引入外来生物的；（五）其他影响生态和景观的活动。
连续编号分项核对·列举事项的分项归属
-/
def check_5e3d94522811_38 : Rule :=
  ⟨"在风景名胜区内进行下列活动，应当经风景名胜区管理机构审核后，依照有关法律、法规的规定办理审批手续：", .candidate, ["设置、张贴户外商业广告的", "举办大型游乐等活动的", "改变水资源、水环境自然状态的", "引入外来生物的", "其他影响生态和景观的活动"]⟩
theorem rule_5e3d94522811_38 (e : Evidence) :
    confirmed check_5e3d94522811_38 e = true ↔ e.sameCase = true ∧ e.common check_5e3d94522811_38.head = .yes ∧
      (∃ s ∈ check_5e3d94522811_38.items, matched check_5e3d94522811_38 e s = true) ∧
      (requiresAll check_5e3d94522811_38.mode = true → ∀ s ∈ check_5e3d94522811_38.items, accounted check_5e3d94522811_38 e s = true) :=
  confirmed_iff check_5e3d94522811_38 e
set_option maxRecDepth 4096 in
example : tests check_5e3d94522811_38 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《浙江省食品安全数字化追溯规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a5994e1e21
原文节选
第十条（节选）　下列类别的食品和食用农产品，按照本规定实施食品安全数字化追溯管理：（一）粮食加工品，炒货食品及坚果制品，食用油、油脂及其制品，调味品，水产制品，肉制品，薯类及膨化食品，冷冻饮品，方便食品，乳制品，酒类，蔬菜制品，豆制品，蜂产品，特殊膳食食品；（二）保健食品、特殊医学用途配方食品、婴幼儿配方食品；（三）种植业产品、畜牧业产品、水产品；（四）省人民政府规定的其他类别的食品。
连续编号分项核对·列举事项的分项归属
-/
def check_d3d79a263e8a_10 : Rule :=
  ⟨"下列类别的食品和食用农产品，按照本规定实施食品安全数字化追溯管理：", .candidate, ["粮食加工品，炒货食品及坚果制品，食用油、油脂及其制品，调味品，水产制品，肉制品，薯类及膨化食品，冷冻饮品，方便食品，乳制品，酒类，蔬菜制品，豆制品，蜂产品，特殊膳食食品", "保健食品、特殊医学用途配方食品、婴幼儿配方食品", "种植业产品、畜牧业产品、水产品", "省人民政府规定的其他类别的食品"]⟩
theorem rule_d3d79a263e8a_10 (e : Evidence) :
    confirmed check_d3d79a263e8a_10 e = true ↔ e.sameCase = true ∧ e.common check_d3d79a263e8a_10.head = .yes ∧
      (∃ s ∈ check_d3d79a263e8a_10.items, matched check_d3d79a263e8a_10 e s = true) ∧
      (requiresAll check_d3d79a263e8a_10.mode = true → ∀ s ∈ check_d3d79a263e8a_10.items, accounted check_d3d79a263e8a_10 e s = true) :=
  confirmed_iff check_d3d79a263e8a_10 e
set_option maxRecDepth 4096 in
example : tests check_d3d79a263e8a_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
