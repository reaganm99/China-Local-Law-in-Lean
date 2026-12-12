import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第十三条（节选）　提出法规案，应当同时提出法规草案文本和说明，并提供必要的资料。
并列行为核对
-/
def check_125278d274f5_13 : Rule := ⟨"提出法规案，", "同时提出法规草案文本和说明", .none, "提供必要的资料"⟩
theorem rule_125278d274f5_13 (e : Evidence) :
    review check_125278d274f5_13 e = .met ↔ fulfilled check_125278d274f5_13 e :=
  met_iff check_125278d274f5_13 e
example : tests check_125278d274f5_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第二十三条（节选）　法规案在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_125278d274f5_23 : Rule := ⟨"法规案在交付表决前，提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_125278d274f5_23 (e : Evidence) :
    review check_125278d274f5_23 e = .met ↔ fulfilled check_125278d274f5_23 e :=
  met_iff check_125278d274f5_23 e
example : tests check_125278d274f5_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第二十七条（节选）　主任会议、市人民政府、市人民代表大会各专门委员会提出的法规案，应当分别先经主任会议、市人民政府常务会议、市人民代表大会各专门委员会会议讨论通过，并提交提请审议的议案。
并列行为核对
-/
def check_125278d274f5_27 : Rule := ⟨"主任会议、市人民政府、市人民代表大会各专门委员会提出的法规案，", "分别先经主任会议、市人民政府常务会议、市人民代表大会各专门委员会会议讨论通过", .none, "提交提请审议的议案"⟩
theorem rule_125278d274f5_27 (e : Evidence) :
    review check_125278d274f5_27 e = .met ↔ fulfilled check_125278d274f5_27 e :=
  met_iff check_125278d274f5_27 e
example : tests check_125278d274f5_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第四十二条（节选）　法规案在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，
并列行为核对
-/
def check_125278d274f5_42 : Rule := ⟨"法规案在交付表决前，提案人要求撤回的，", "说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_125278d274f5_42 (e : Evidence) :
    review check_125278d274f5_42 e = .met ↔ fulfilled check_125278d274f5_42 e :=
  met_iff check_125278d274f5_42 e
example : tests check_125278d274f5_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第十四条（节选）　二级保护区内的水质，应当达到国家《地表水环境质量标准》Ⅲ类标准，并保证流入一级保护区的水质满足一级保护区水质标准要求；
并列行为核对
-/
def check_45ea263bbe27_14 : Rule := ⟨"二级保护区内的水质，", "达到国家《地表水环境质量标准》Ⅲ类标准", .none, "保证流入一级保护区的水质满足一级保护区水质标准要求"⟩
theorem rule_45ea263bbe27_14 (e : Evidence) :
    review check_45ea263bbe27_14 e = .met ↔ fulfilled check_45ea263bbe27_14 e :=
  met_iff check_45ea263bbe27_14 e
example : tests check_45ea263bbe27_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第二十六条（节选）　湘江河湖岸线利用管理规划，应当划定城市蓝线和河道控制线，明确岸线功能区界线并向社会公布。
并列公开核对
-/
def check_1c72648fcff6_26 : Rule := ⟨"湘江河湖岸线利用管理规划，", "划定城市蓝线和河道控制线，明确岸线功能区界线", .audience "向社会", "公布"⟩
theorem rule_1c72648fcff6_26 (e : Evidence) :
    review check_1c72648fcff6_26 e = .met ↔ fulfilled check_1c72648fcff6_26 e :=
  met_iff check_1c72648fcff6_26 e
example : tests check_1c72648fcff6_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第四十三条（节选）　湘江沿岸实行排污许可重点管理的企业事业单位和其他生产经营者应当按照管理要求安装水污染物排放自动监测设备，与县级以上人民政府生态环境行政主管部门在线监控平台联网，并保证监测设备正常运行。
并列行为核对
-/
def check_1c72648fcff6_43 : Rule := ⟨"湘江沿岸实行排污许可重点管理的企业事业单位和其他生产经营者", "按照管理要求安装水污染物排放自动监测设备，与县级以上人民政府生态环境行政主管部门在线监控平台联网", .none, "保证监测设备正常运行"⟩
theorem rule_1c72648fcff6_43 (e : Evidence) :
    review check_1c72648fcff6_43 e = .met ↔ fulfilled check_1c72648fcff6_43 e :=
  met_iff check_1c72648fcff6_43 e
example : tests check_1c72648fcff6_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《遵义市现代山地特色高效农业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efcbc8e7b3841
原文节选
第十八条（节选）　市、县级人民政府应当统筹财政资金支持现代山地特色高效农业促进工作，重点用于基础设施建设、加工能力提升、科技创新及农产品品牌培育等，并对财政资金全面实施预算绩效管理，
并列行为核对
-/
def check_6e353f3c5383_18 : Rule := ⟨"市、县级人民政府", "统筹财政资金支持现代山地特色高效农业促进工作，重点用于基础设施建设、加工能力提升、科技创新及农产品品牌培育等", .none, "对财政资金全面实施预算绩效管理"⟩
theorem rule_6e353f3c5383_18 (e : Evidence) :
    review check_6e353f3c5383_18 e = .met ↔ fulfilled check_6e353f3c5383_18 e :=
  met_iff check_6e353f3c5383_18 e
example : tests check_6e353f3c5383_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
