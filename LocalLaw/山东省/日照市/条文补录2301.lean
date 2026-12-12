import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第六条（节选）　市、县（区）人民政府文化和旅游主管部门应当会同有关部门和单位，制定并组织实施本行政区域的全域旅游宣传推广计划，
并列行为核对
-/
def check_6d8022041311_6 : Rule := ⟨"市、县（区）人民政府文化和旅游主管部门", "会同有关部门和单位，制定", .none, "组织实施本行政区域的全域旅游宣传推广计划"⟩
theorem rule_6d8022041311_6 (e : Evidence) :
    review check_6d8022041311_6 e = .met ↔ fulfilled check_6d8022041311_6 e :=
  met_iff check_6d8022041311_6 e
example : tests check_6d8022041311_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《日照市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
原文节选
第二十条（节选）　公园内设置游乐设施，应当按照公园建设与保护专项规划和公园设计方案在公园游乐区域内集中设置，并符合国家、省有关技术规范和安全标准。
并列行为核对
-/
def check_d3134a3c0314_20 : Rule := ⟨"公园内设置游乐设施，", "按照公园建设与保护专项规划和公园设计方案在公园游乐区域内集中设置", .none, "符合国家、省有关技术规范和安全标准"⟩
theorem rule_d3134a3c0314_20 (e : Evidence) :
    review check_d3134a3c0314_20 e = .met ↔ fulfilled check_d3134a3c0314_20 e :=
  met_iff check_d3134a3c0314_20 e
example : tests check_d3134a3c0314_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第五十一条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_7c2358d84109_51 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_7c2358d84109_51 (e : Evidence) :
    review check_7c2358d84109_51 e = .met ↔ fulfilled check_7c2358d84109_51 e :=
  met_iff check_7c2358d84109_51 e
example : tests check_7c2358d84109_51 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第二十四条（节选）　石油炼化、有机化工、油脂以及生产、使用和储存挥发性有机溶剂的企业，计划开工和维修、检修、停工时，应当提前制定应急预案，按照规定对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制，并按照应急预案开展应急监测。
并列行为核对
-/
def check_0246cfbb068a_24 : Rule := ⟨"石油炼化、有机化工、油脂以及生产、使用和储存挥发性有机溶剂的企业，计划开工和维修、检修、停工时，", "提前制定应急预案，按照规定对生产装置系统的停运、倒空、清洗等环节实施挥发性有机物排放控制", .none, "按照应急预案开展应急监测"⟩
theorem rule_0246cfbb068a_24 (e : Evidence) :
    review check_0246cfbb068a_24 e = .met ↔ fulfilled check_0246cfbb068a_24 e :=
  met_iff check_0246cfbb068a_24 e
example : tests check_0246cfbb068a_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第三十七条（节选）　钢铁、火电、建材、焦化等企业和港口、码头、车站的物料堆放场所，应当按照要求进行地面和道路硬化，采取密闭、围挡、遮盖、喷淋、绿化、设置防风抑尘网等措施，并设置车辆清洗设施。
并列行为核对
-/
def check_0246cfbb068a_37 : Rule := ⟨"钢铁、火电、建材、焦化等企业和港口、码头、车站的物料堆放场所，", "按照要求进行地面和道路硬化，采取密闭、围挡、遮盖、喷淋、绿化、设置防风抑尘网等措施", .none, "设置车辆清洗设施"⟩
theorem rule_0246cfbb068a_37 (e : Evidence) :
    review check_0246cfbb068a_37 e = .met ↔ fulfilled check_0246cfbb068a_37 e :=
  met_iff check_0246cfbb068a_37 e
example : tests check_0246cfbb068a_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第十二条（节选）　海上设施停泊、作业，应当持有法定证书、文书，并按规定配备掌握避碰、信号、通信、消防、救生等专业技能的人员。
并列行为核对
-/
def check_7d936bc43c44_12 : Rule := ⟨"海上设施停泊、作业，", "持有法定证书、文书", .none, "按规定配备掌握避碰、信号、通信、消防、救生等专业技能的人员"⟩
theorem rule_7d936bc43c44_12 (e : Evidence) :
    review check_7d936bc43c44_12 e = .met ↔ fulfilled check_7d936bc43c44_12 e :=
  met_iff check_7d936bc43c44_12 e
example : tests check_7d936bc43c44_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第十七条（节选）　船舶航经渔业养殖区、海洋牧场、海上风电场、海上休闲活动项目附近海域，应当加强瞭望、保持安全航速并遵守海事管理机构公布的特殊航行规定。
并列行为核对
-/
def check_7d936bc43c44_17 : Rule := ⟨"船舶航经渔业养殖区、海洋牧场、海上风电场、海上休闲活动项目附近海域，", "加强瞭望、保持安全航速", .none, "遵守海事管理机构公布的特殊航行规定"⟩
theorem rule_7d936bc43c44_17 (e : Evidence) :
    review check_7d936bc43c44_17 e = .met ↔ fulfilled check_7d936bc43c44_17 e :=
  met_iff check_7d936bc43c44_17 e
example : tests check_7d936bc43c44_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第二十八条（节选）　休闲船舶应当取得船舶检验机构核发的检验证书，并依法向海事、海洋发展等部门和机构申请船舶登记，
并列依据核对
-/
def check_7d936bc43c44_28 : Rule := ⟨"休闲船舶", "取得船舶检验机构核发的检验证书", .legalBasis "依法", "向海事、海洋发展等部门和机构申请船舶登记"⟩
theorem rule_7d936bc43c44_28 (e : Evidence) :
    review check_7d936bc43c44_28 e = .met ↔ fulfilled check_7d936bc43c44_28 e :=
  met_iff check_7d936bc43c44_28 e
example : tests check_7d936bc43c44_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第六十五条（节选）　物业服务区域内共用部位、共用设施设备存在安全隐患时，物业服务人应当设置相应的警示标志，采取具体防范措施，并立即向业主委员会和有关行政管理部门报告。
并列时效核对
-/
def check_72c390d7a7aa_65 : Rule := ⟨"物业服务区域内共用部位、共用设施设备存在安全隐患时，物业服务人", "设置相应的警示标志，采取具体防范措施", .timing "立即", "向业主委员会和有关行政管理部门报告"⟩
theorem rule_72c390d7a7aa_65 (e : Evidence) :
    review check_72c390d7a7aa_65 e = .met ↔ fulfilled check_72c390d7a7aa_65 e :=
  met_iff check_72c390d7a7aa_65 e
example : tests check_72c390d7a7aa_65 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第三十一条（节选）　发生饮用水水源地污染事故导致原水供应中断时，有关人民政府应当按照应急预案，及时启用应急备用水源，并采取其他应急供水措施，
并列行为核对
-/
def check_bf14dc861168_31 : Rule := ⟨"发生饮用水水源地污染事故导致原水供应中断时，有关人民政府", "按照应急预案，及时启用应急备用水源", .none, "采取其他应急供水措施"⟩
theorem rule_bf14dc861168_31 (e : Evidence) :
    review check_bf14dc861168_31 e = .met ↔ fulfilled check_bf14dc861168_31 e :=
  met_iff check_bf14dc861168_31 e
example : tests check_bf14dc861168_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
