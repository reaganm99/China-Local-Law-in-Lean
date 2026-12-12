import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第八条（节选）　新建、改建、扩建工程需要接入供热管网的，供热主管部门应当参与规划设计方案联合审查，并对建设单位编制的规划设计方案提出意见，
并列行为核对
-/
def check_48a761f06ac4_8 : Rule := ⟨"新建、改建、扩建工程需要接入供热管网的，供热主管部门", "参与规划设计方案联合审查", .none, "对建设单位编制的规划设计方案提出意见"⟩
theorem rule_48a761f06ac4_8 (e : Evidence) :
    review check_48a761f06ac4_8 e = .met ↔ fulfilled check_48a761f06ac4_8 e :=
  met_iff check_48a761f06ac4_8 e
example : tests check_48a761f06ac4_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第九条（节选）　供热工程的勘察、设计、施工、监理，应当由具有相应资质的单位承担，并执行国家和省有关技术标准和规范。
并列行为核对
-/
def check_48a761f06ac4_9 : Rule := ⟨"供热工程的勘察、设计、施工、监理，", "由具有相应资质的单位承担", .none, "执行国家和省有关技术标准和规范"⟩
theorem rule_48a761f06ac4_9 (e : Evidence) :
    review check_48a761f06ac4_9 e = .met ↔ fulfilled check_48a761f06ac4_9 e :=
  met_iff check_48a761f06ac4_9 e
example : tests check_48a761f06ac4_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第五十二条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_a839ff582847_52 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_a839ff582847_52 (e : Evidence) :
    review check_a839ff582847_52 e = .met ↔ fulfilled check_a839ff582847_52 e :=
  met_iff check_a839ff582847_52 e
example : tests check_a839ff582847_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第三十三条（节选）　以拍卖、招标等方式依法处置不动产的，负责处置的机构应当事先向城乡规划主管部门核实标的物所附着地块的相关规划要求，并在拍卖、招标等文件中予以明确。
并列行为核对
-/
def check_d85671a16a8c_33 : Rule := ⟨"以拍卖、招标等方式依法处置不动产的，负责处置的机构", "事先向城乡规划主管部门核实标的物所附着地块的相关规划要求", .none, "在拍卖、招标等文件中予以明确"⟩
theorem rule_d85671a16a8c_33 (e : Evidence) :
    review check_d85671a16a8c_33 e = .met ↔ fulfilled check_d85671a16a8c_33 e :=
  met_iff check_d85671a16a8c_33 e
example : tests check_d85671a16a8c_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第三十四条（节选）　对文物保护单位、历史文化街区、历史建筑、优秀近现代建筑保护范围内及其建设控制地带内的建设工程，城乡规划主管部门应当会同文物主管部门进行审查，并组织专家论证。
并列行为核对
-/
def check_d85671a16a8c_34 : Rule := ⟨"对文物保护单位、历史文化街区、历史建筑、优秀近现代建筑保护范围内及其建设控制地带内的建设工程，城乡规划主管部门", "会同文物主管部门进行审查", .none, "组织专家论证"⟩
theorem rule_d85671a16a8c_34 (e : Evidence) :
    review check_d85671a16a8c_34 e = .met ↔ fulfilled check_d85671a16a8c_34 e :=
  met_iff check_d85671a16a8c_34 e
example : tests check_d85671a16a8c_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第九条（节选）　市、县（区）人民政府应当将农村法治宣传教育纳入法治宣传教育规划并组织实施。
并列行为核对
-/
def check_a625f311ba97_9 : Rule := ⟨"市、县（区）人民政府", "将农村法治宣传教育纳入法治宣传教育规划", .none, "组织实施"⟩
theorem rule_a625f311ba97_9 (e : Evidence) :
    review check_a625f311ba97_9 e = .met ↔ fulfilled check_a625f311ba97_9 e :=
  met_iff check_a625f311ba97_9 e
example : tests check_a625f311ba97_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第二十条（节选）　物业服务企业应当具有独立法人资格，具备为业主提供物业管理专业服务的能力，并按照规定登录物业服务企业信用信息管理系统填报相关信息。
并列行为核对
-/
def check_690be2bd64f6_20 : Rule := ⟨"物业服务企业", "具有独立法人资格，具备为业主提供物业管理专业服务的能力", .none, "按照规定登录物业服务企业信用信息管理系统填报相关信息"⟩
theorem rule_690be2bd64f6_20 (e : Evidence) :
    review check_690be2bd64f6_20 e = .met ↔ fulfilled check_690be2bd64f6_20 e :=
  met_iff check_690be2bd64f6_20 e
example : tests check_690be2bd64f6_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第十七条（节选）　供电企业应当优化分布式光伏接网流程，定期统计并向社会公布分布式光伏可开放容量。
并列公开核对
-/
def check_a47a0798b4f2_17 : Rule := ⟨"供电企业", "优化分布式光伏接网流程，定期统计", .audience "向社会", "公布分布式光伏可开放容量"⟩
theorem rule_a47a0798b4f2_17 (e : Evidence) :
    review check_a47a0798b4f2_17 e = .met ↔ fulfilled check_a47a0798b4f2_17 e :=
  met_iff check_a47a0798b4f2_17 e
example : tests check_a47a0798b4f2_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第十二条（节选）　蒙山风景名胜区详细规划应当根据核心景区和其他景区的不同要求编制，确定基础设施、旅游设施、文化设施等建设项目的选址、布局与规模等控制要求，并明确建设用地范围和规划设计条件。
并列行为核对
-/
def check_211ac0401dbe_12 : Rule := ⟨"蒙山风景名胜区详细规划", "根据核心景区和其他景区的不同要求编制，确定基础设施、旅游设施、文化设施等建设项目的选址、布局与规模等控制要求", .none, "明确建设用地范围和规划设计条件"⟩
theorem rule_211ac0401dbe_12 (e : Evidence) :
    review check_211ac0401dbe_12 e = .met ↔ fulfilled check_211ac0401dbe_12 e :=
  met_iff check_211ac0401dbe_12 e
example : tests check_211ac0401dbe_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第二十四条（节选）　市、县（区）人民政府应当组织生态环境等部门，对饮用水水源地和供水单位周边区域的环境状况和污染风险定期进行调查评估，筛查可能存在的污染风险因素，并采取相应的风险防范措施。
并列行为核对
-/
def check_24b216551924_24 : Rule := ⟨"市、县（区）人民政府", "组织生态环境等部门，对饮用水水源地和供水单位周边区域的环境状况和污染风险定期进行调查评估，筛查可能存在的污染风险因素", .none, "采取相应的风险防范措施"⟩
theorem rule_24b216551924_24 (e : Evidence) :
    review check_24b216551924_24 e = .met ↔ fulfilled check_24b216551924_24 e :=
  met_iff check_24b216551924_24 e
example : tests check_24b216551924_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第二十八条（节选）　饮用水供水单位应当根据所在地饮用水安全突发事件应急预案，制定相应的突发事件应急预案，报市、县（区）人民政府备案，并定期进行演练。
并列时效核对
-/
def check_24b216551924_28 : Rule := ⟨"饮用水供水单位", "根据所在地饮用水安全突发事件应急预案，制定相应的突发事件应急预案，报市、县（区）人民政府备案", .timing "定期", "进行演练"⟩
theorem rule_24b216551924_28 (e : Evidence) :
    review check_24b216551924_28 e = .met ↔ fulfilled check_24b216551924_28 e :=
  met_iff check_24b216551924_28 e
example : tests check_24b216551924_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
