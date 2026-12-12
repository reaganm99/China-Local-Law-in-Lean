import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第七条（节选）　工资集体协商应当包括以下内容：（一）职工年度平均工资水平及其调整幅度；（二）一线职工年度平均工资水平及其调整幅度；（三）职工工资最低水平；（四）工资支付办法；（五）双方认为应当协商的其他有关事项。
清单义务适用
-/
def check_6678eb062d16_7 : Rule := ⟨.duty, "工资集体协商应当包括以下内容：", ["职工年度平均工资水平及其调整幅度", "一线职工年度平均工资水平及其调整幅度", "职工工资最低水平", "工资支付办法", "双方认为应当协商的其他有关事项"]⟩
theorem rule_6678eb062d16_7 (e : Evidence) (k : Nat) (s : String)
    (h : check_6678eb062d16_7.items[k]? = some s) (a : eligible e s) :
    review check_6678eb062d16_7 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_6678eb062d16_7 e k s h a
example : tests check_6678eb062d16_7 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第三十七条（节选）　科技、财政、商务、气象等其他行业、领域主管部门应当履行下列安全生产管理职责：（一）将安全生产工作纳入行业、领域管理；（二）协调解决本行业、本领域生产经营单位安全生产工作中存在的问题；（三）督促生产经营单位落实安全风险分级管控和隐患排查治理双重预防工作机制，及时消除事故隐患；（四）编制和完善本部门生产安全事故应急救援预案并定期组织演练，指导生产经营单位编制和演练应急救援预案，协调有关应急救援工作，组织或者参与由本级人民政府负责的事故调查处理，协助做好事故善后工作，督促落实事故处理的有关决定；（五）法律、法规规定的其他职责。
清单义务适用
-/
def check_3f1138a69e6d_37 : Rule := ⟨.duty, "科技、财政、商务、气象等其他行业、领域主管部门应当履行下列安全生产管理职责：", ["将安全生产工作纳入行业、领域管理", "协调解决本行业、本领域生产经营单位安全生产工作中存在的问题", "督促生产经营单位落实安全风险分级管控和隐患排查治理双重预防工作机制，及时消除事故隐患", "编制和完善本部门生产安全事故应急救援预案并定期组织演练，指导生产经营单位编制和演练应急救援预案，协调有关应急救援工作，组织或者参与由本级人民政府负责的事故调查处理，协助做好事故善后工作，督促落实事故处理的有关决定", "法律、法规规定的其他职责"]⟩
theorem rule_3f1138a69e6d_37 (e : Evidence) (k : Nat) (s : String)
    (h : check_3f1138a69e6d_37.items[k]? = some s) (a : eligible e s) :
    review check_3f1138a69e6d_37 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3f1138a69e6d_37 e k s h a
example : tests check_3f1138a69e6d_37 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第三十八条（节选）　施工单位应当履行下列建设工程质量责任：（一）建立、执行施工质量检验制度，严格工序管理，对施工主要工序、关键节点实施样板制度；（二）施工前根据建设工程规模、技术复杂程度等，编制施工组织设计文件、专项施工方案；（三）设立项目管理机构，配备与建设工程项目规模和技术难度相适应的施工现场管理人员和专业技术人员；（四）对检验批、分项和分部工程质量进行自检和验收，保证质量验收文件的内容真实、有效、完整，留存原始记录、影像资料；（五）及时报告建设工程质量事故和隐患，并对建设工程质量问题进行整改；（六）法律、法规规定的其他建设工程质量责任。
清单义务适用
-/
def check_baea46f1855e_38 : Rule := ⟨.duty, "施工单位应当履行下列建设工程质量责任：", ["建立、执行施工质量检验制度，严格工序管理，对施工主要工序、关键节点实施样板制度", "施工前根据建设工程规模、技术复杂程度等，编制施工组织设计文件、专项施工方案", "设立项目管理机构，配备与建设工程项目规模和技术难度相适应的施工现场管理人员和专业技术人员", "对检验批、分项和分部工程质量进行自检和验收，保证质量验收文件的内容真实、有效、完整，留存原始记录、影像资料", "及时报告建设工程质量事故和隐患，并对建设工程质量问题进行整改", "法律、法规规定的其他建设工程质量责任"]⟩
theorem rule_baea46f1855e_38 (e : Evidence) (k : Nat) (s : String)
    (h : check_baea46f1855e_38.items[k]? = some s) (a : eligible e s) :
    review check_baea46f1855e_38 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_baea46f1855e_38 e k s h a
example : tests check_baea46f1855e_38 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第五十七条（节选）　实施建设工程质量监督时，可以采取以下措施：（一）要求被检查单位提供有关工程质量的文件和资料；（二）进入被检查单位的施工现场检查；（三）发现有影响工程质量的问题时，责令改正。
清单许可适用
-/
def check_baea46f1855e_57 : Rule := ⟨.option, "实施建设工程质量监督时，可以采取以下措施：", ["要求被检查单位提供有关工程质量的文件和资料", "进入被检查单位的施工现场检查", "发现有影响工程质量的问题时，责令改正"]⟩
theorem rule_baea46f1855e_57 (e : Evidence) (k : Nat) (s : String)
    (h : check_baea46f1855e_57.items[k]? = some s) (a : eligible e s) :
    review check_baea46f1855e_57 e (k+1) = resolve .option (e.acted s) :=
  applicable check_baea46f1855e_57 e k s h a
example : tests check_baea46f1855e_57 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第二十二条（节选）　燃气经营企业应当履行下列安全管理责任：（一）建立健全并落实全员安全生产责任制、燃气安全评估、燃气安全风险分级管控和隐患排查治理双重预防等机制，及时消除燃气安全隐患；（二）依照法律、法规规定设置安全生产管理机构、配备专职安全生产管理人员，并应当有注册安全工程师从事安全生产管理工作；（三）加大对安全生产资金、物资、技术、人员的投入保障力度，改善安全生产条件；（四）开展从业人员安全生产教育和培训；（五）法律、法规规定的其他安全管理责任。
清单义务适用
-/
def check_4034f05c8b82_22 : Rule := ⟨.duty, "燃气经营企业应当履行下列安全管理责任：", ["建立健全并落实全员安全生产责任制、燃气安全评估、燃气安全风险分级管控和隐患排查治理双重预防等机制，及时消除燃气安全隐患", "依照法律、法规规定设置安全生产管理机构、配备专职安全生产管理人员，并应当有注册安全工程师从事安全生产管理工作", "加大对安全生产资金、物资、技术、人员的投入保障力度，改善安全生产条件", "开展从业人员安全生产教育和培训", "法律、法规规定的其他安全管理责任"]⟩
theorem rule_4034f05c8b82_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_4034f05c8b82_22.items[k]? = some s) (a : eligible e s) :
    review check_4034f05c8b82_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4034f05c8b82_22 e k s h a
example : tests check_4034f05c8b82_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第十二条（节选）　电梯制造单位是产品质量责任主体，应当对电梯安全性能负责，并履行下列义务：（一）提供电梯安全运行必需的技术指导和服务，协助排除电梯故障；（二）对电梯安全运行和维护保养情况进行跟踪调查和了解，对存在的问题提出改进建议；（三）因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止制造、主动召回，及时告知使用单位，并向市场监督管理部门报告；（四）法律、法规和安全技术规范规定的其他义务。
清单义务适用
-/
def check_899c1a097606_12 : Rule := ⟨.duty, "电梯制造单位是产品质量责任主体，应当对电梯安全性能负责，并履行下列义务：", ["提供电梯安全运行必需的技术指导和服务，协助排除电梯故障", "对电梯安全运行和维护保养情况进行跟踪调查和了解，对存在的问题提出改进建议", "因设计、制造等原因造成电梯存在危及安全的同一性缺陷的，应当立即停止制造、主动召回，及时告知使用单位，并向市场监督管理部门报告", "法律、法规和安全技术规范规定的其他义务"]⟩
theorem rule_899c1a097606_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_899c1a097606_12.items[k]? = some s) (a : eligible e s) :
    review check_899c1a097606_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_899c1a097606_12 e k s h a
example : tests check_899c1a097606_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
