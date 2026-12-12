import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第五条（节选）　区（市）县管河道由区（市）县水行政主管部门实施管理。
组织实施主体
-/
def check_69225fb6b000_5 : Rule := ⟨"区（市）县管河道", "区（市）县水行政主管部门", .organize, "实施管理", false, false⟩
theorem rule_69225fb6b000_5 (e : Evidence) :
    review check_69225fb6b000_5 e = .missing ↔ gap check_69225fb6b000_5 e :=
  gap_iff check_69225fb6b000_5 e
example : tests check_69225fb6b000_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第十九条（节选）　岸边捕鱼和娱乐性游钓的管理办法，由区（市）县人民政府制定。
制定编制主体
-/
def check_10943c2a2fd2_19 : Rule := ⟨"岸边捕鱼和娱乐性游钓的管理办法，", "区（市）县人民政府", .prepare, "制定", false, false⟩
theorem rule_10943c2a2fd2_19 (e : Evidence) :
    review check_10943c2a2fd2_19 e = .missing ↔ gap check_10943c2a2fd2_19 e :=
  gap_iff check_10943c2a2fd2_19 e
example : tests check_10943c2a2fd2_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca3eb1f48530e
原文节选
第十五条（节选）　市人大常委会任命国家机关工作人员，实行任前法律知识考试制度，考试办法由市人大常委会主任会议制定。
制定编制主体
-/
def check_fd803b1c39d5_15 : Rule := ⟨"市人大常委会任命国家机关工作人员，实行任前法律知识考试制度，考试办法", "市人大常委会主任会议", .prepare, "制定", false, false⟩
theorem rule_fd803b1c39d5_15 (e : Evidence) :
    review check_fd803b1c39d5_15 e = .missing ↔ gap check_fd803b1c39d5_15 e :=
  gap_iff check_fd803b1c39d5_15 e
example : tests check_fd803b1c39d5_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市人民代表大会常务委员会执法检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822b8de64b2
原文节选
第十二条（节选）　执法检查由执法检查组根据执法检查方案组织实施。
组织实施主体
-/
def check_f1fee392650e_12 : Rule := ⟨"执法检查", "执法检查组根据执法检查方案组织", .organize, "实施", false, false⟩
theorem rule_f1fee392650e_12 (e : Evidence) :
    review check_f1fee392650e_12 e = .missing ↔ gap check_f1fee392650e_12 e :=
  gap_iff check_f1fee392650e_12 e
example : tests check_f1fee392650e_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197bfe2c2457fdb
原文节选
第六十条（节选）　多个部门对同一市场主体实施的多项检查，由本级人民政府协调，
组织实施主体
-/
def check_aafa900937ca_60 : Rule := ⟨"多个部门对同一市场主体实施的多项检查，", "本级人民政府", .organize, "协调", false, false⟩
theorem rule_aafa900937ca_60 (e : Evidence) :
    review check_aafa900937ca_60 e = .missing ↔ gap check_aafa900937ca_60 e :=
  gap_iff check_aafa900937ca_60 e
example : tests check_aafa900937ca_60 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9d137ae2a0e
原文节选
第二十一条（节选）　本市实行住房租赁房源信息入库管理，住房租赁房源信息入库的具体规定由市人民政府住建主管部门制定。
制定编制主体
-/
def check_5fd4f1b8ea7f_21 : Rule := ⟨"本市实行住房租赁房源信息入库管理，住房租赁房源信息入库的具体规定", "市人民政府住建主管部门", .prepare, "制定", false, false⟩
theorem rule_5fd4f1b8ea7f_21 (e : Evidence) :
    review check_5fd4f1b8ea7f_21 e = .missing ↔ gap check_5fd4f1b8ea7f_21 e :=
  gap_iff check_5fd4f1b8ea7f_21 e
example : tests check_5fd4f1b8ea7f_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ccf64557e11
原文节选
第三十二条（节选）　赛事活动管理具体办法由市人民政府制定。
制定编制主体
-/
def check_96e70077625b_32 : Rule := ⟨"赛事活动管理具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_96e70077625b_32 (e : Evidence) :
    review check_96e70077625b_32 e = .missing ↔ gap check_96e70077625b_32 e :=
  gap_iff check_96e70077625b_32 e
example : tests check_96e70077625b_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
原文节选
第二十一条（节选）　根据消防、园林绿化、环卫等公共服务用水单位需要设置的公共取水栓，由供水单位负责运行维护，
办理管理主体
-/
def check_2b41c3236617_21 : Rule := ⟨"根据消防、园林绿化、环卫等公共服务用水单位需要设置的公共取水栓，", "供水单位", .administer, "负责运行维护", false, false⟩
theorem rule_2b41c3236617_21 (e : Evidence) :
    review check_2b41c3236617_21 e = .missing ↔ gap check_2b41c3236617_21 e :=
  gap_iff check_2b41c3236617_21 e
example : tests check_2b41c3236617_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第四条（节选）　保护委员会的工作规则由市人民政府规定。
制定编制主体
-/
def check_25e98c4a04dc_4 : Rule := ⟨"保护委员会的工作规则", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_25e98c4a04dc_4 (e : Evidence) :
    review check_25e98c4a04dc_4 e = .missing ↔ gap check_25e98c4a04dc_4 e :=
  gap_iff check_25e98c4a04dc_4 e
example : tests check_25e98c4a04dc_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第六条（节选）　专家咨询委员会的具体组成办法和工作规则由市人民政府规定。
制定编制主体
-/
def check_25e98c4a04dc_6 : Rule := ⟨"专家咨询委员会的具体组成办法和工作规则", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_25e98c4a04dc_6 (e : Evidence) :
    review check_25e98c4a04dc_6 e = .missing ↔ gap check_25e98c4a04dc_6 e :=
  gap_iff check_25e98c4a04dc_6 e
example : tests check_25e98c4a04dc_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第二十一条（节选）　历史建筑的修缮技术规定由市房产主管部门组织制定并公布。
组织实施主体
-/
def check_25e98c4a04dc_21 : Rule := ⟨"历史建筑的修缮技术规定", "市房产主管部门", .organize, "组织制定并公布", false, false⟩
theorem rule_25e98c4a04dc_21 (e : Evidence) :
    review check_25e98c4a04dc_21 e = .missing ↔ gap check_25e98c4a04dc_21 e :=
  gap_iff check_25e98c4a04dc_21 e
example : tests check_25e98c4a04dc_21 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第三十五条（节选）　历史建筑修缮和装饰装修管理办法由市房产主管部门另行制定。
制定编制主体
-/
def check_25e98c4a04dc_35 : Rule := ⟨"历史建筑修缮和装饰装修管理办法", "市房产主管部门", .prepare, "制定", false, true⟩
theorem rule_25e98c4a04dc_35 (e : Evidence) :
    review check_25e98c4a04dc_35 e = .missing ↔ gap check_25e98c4a04dc_35 e :=
  gap_iff check_25e98c4a04dc_35 e
example : tests check_25e98c4a04dc_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第十三条（节选）　二级古树由市古树名木主管部门审核，
决定审批主体
-/
def check_986f4c53a5f9_13 : Rule := ⟨"二级古树", "市古树名木主管部门", .decide, "审核", false, false⟩
theorem rule_986f4c53a5f9_13 (e : Evidence) :
    review check_986f4c53a5f9_13 e = .missing ↔ gap check_986f4c53a5f9_13 e :=
  gap_iff check_986f4c53a5f9_13 e
example : tests check_986f4c53a5f9_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市古树名木保护管理规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9851065064
原文节选
第三十四条（节选）　本规定中的行政处罚事项，纳入城市管理综合行政执法的，由城市管理综合行政执法部门负责实施。
办理管理主体
-/
def check_986f4c53a5f9_34 : Rule := ⟨"本规定中的行政处罚事项，纳入城市管理综合行政执法的，", "城市管理综合行政执法部门", .administer, "负责实施", false, false⟩
theorem rule_986f4c53a5f9_34 (e : Evidence) :
    review check_986f4c53a5f9_34 e = .missing ↔ gap check_986f4c53a5f9_34 e :=
  gap_iff check_986f4c53a5f9_34 e
example : tests check_986f4c53a5f9_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第五十二条（节选）　法规由常务委员会负责解释，
办理管理主体
-/
def check_13842227fe27_52 : Rule := ⟨"法规", "常务委员会", .administer, "负责解释", false, false⟩
theorem rule_13842227fe27_52 (e : Evidence) :
    review check_13842227fe27_52 e = .missing ↔ gap check_13842227fe27_52 e :=
  gap_iff check_13842227fe27_52 e
example : tests check_13842227fe27_52 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第六十七条（节选）　报请批准法规、法规解释的议案、文本及其说明和有关资料的准备工作，由常务委员会法制工作机构负责办理。
办理管理主体
-/
def check_13842227fe27_67 : Rule := ⟨"报请批准法规、法规解释的议案、文本及其说明和有关资料的准备工作，", "常务委员会法制工作机构", .administer, "负责办理", false, false⟩
theorem rule_13842227fe27_67 (e : Evidence) :
    review check_13842227fe27_67 e = .missing ↔ gap check_13842227fe27_67 e :=
  gap_iff check_13842227fe27_67 e
example : tests check_13842227fe27_67 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第十七条（节选）　村规划由镇（乡）人民政府组织编制，
组织实施主体
-/
def check_e8fa2328d344_17 : Rule := ⟨"村规划", "镇（乡）人民政府", .organize, "组织编制", false, false⟩
theorem rule_e8fa2328d344_17 (e : Evidence) :
    review check_e8fa2328d344_17 e = .missing ↔ gap check_e8fa2328d344_17 e :=
  gap_iff check_e8fa2328d344_17 e
example : tests check_e8fa2328d344_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第二十条（节选）　市辖区和市人民政府确定的特定区域的城市控制性详细规划，由市城乡规划主管部门组织编制；
组织实施主体
-/
def check_e8fa2328d344_20 : Rule := ⟨"市辖区和市人民政府确定的特定区域的城市控制性详细规划，", "市城乡规划主管部门", .organize, "组织编制", false, false⟩
theorem rule_e8fa2328d344_20 (e : Evidence) :
    review check_e8fa2328d344_20 e = .missing ↔ gap check_e8fa2328d344_20 e :=
  gap_iff check_e8fa2328d344_20 e
example : tests check_e8fa2328d344_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第七条（节选）　本市建立城市景观风貌保护专家咨询制度，其具体工作规则由市人民政府规定。
制定编制主体
-/
def check_9bd4cf5abcf3_7 : Rule := ⟨"本市建立城市景观风貌保护专家咨询制度，其具体工作规则", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_9bd4cf5abcf3_7 (e : Evidence) :
    review check_9bd4cf5abcf3_7 e = .missing ↔ gap check_9bd4cf5abcf3_7 e :=
  gap_iff check_9bd4cf5abcf3_7 e
example : tests check_9bd4cf5abcf3_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第十八条（节选）　因城市轨道交通建设及综合开发需收回国有土地使用权，征收集体土地及其地上附着物的，由相关的区（市）县人民政府负责组织实施。
办理管理主体
-/
def check_41d7b33bcc53_18 : Rule := ⟨"因城市轨道交通建设及综合开发需收回国有土地使用权，征收集体土地及其地上附着物的，", "相关的区（市）县人民政府", .administer, "负责组织实施", false, false⟩
theorem rule_41d7b33bcc53_18 (e : Evidence) :
    review check_41d7b33bcc53_18 e = .missing ↔ gap check_41d7b33bcc53_18 e :=
  gap_iff check_41d7b33bcc53_18 e
example : tests check_41d7b33bcc53_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第四十四条（节选）　轨道交通的运营享受政策和资金支持，具体办法由市人民政府制定。
制定编制主体
-/
def check_41d7b33bcc53_44 : Rule := ⟨"轨道交通的运营享受政策和资金支持，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_41d7b33bcc53_44 (e : Evidence) :
    review check_41d7b33bcc53_44 e = .missing ↔ gap check_41d7b33bcc53_44 e :=
  gap_iff check_41d7b33bcc53_44 e
example : tests check_41d7b33bcc53_44 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139ef24782530
原文节选
第三十五条（节选）　建设单位因撤销、注销等原因不能管理市政排水设施的，由承受其权利义务的单位负责，
办理管理主体
-/
def check_c61c57343173_35 : Rule := ⟨"建设单位因撤销、注销等原因不能管理市政排水设施的，", "承受其权利义务的单位", .administer, "负责", false, false⟩
theorem rule_c61c57343173_35 (e : Evidence) :
    review check_c61c57343173_35 e = .missing ↔ gap check_c61c57343173_35 e :=
  gap_iff check_c61c57343173_35 e
example : tests check_c61c57343173_35 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第七条（节选）　本市实行大气污染防治网格化监督管理制度、大气环境质量改善目标责任制度、大气污染防治重点任务考核评价及约谈问责和激励表彰制度，具体办法由市人民政府另行制定。
制定编制主体
-/
def check_e5d34c41c2db_7 : Rule := ⟨"本市实行大气污染防治网格化监督管理制度、大气环境质量改善目标责任制度、大气污染防治重点任务考核评价及约谈问责和激励表彰制度，具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_e5d34c41c2db_7 (e : Evidence) :
    review check_e5d34c41c2db_7 e = .missing ↔ gap check_e5d34c41c2db_7 e :=
  gap_iff check_e5d34c41c2db_7 e
example : tests check_e5d34c41c2db_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第十条（节选）　保护名录由市文物主管部门负责编制。
办理管理主体
-/
def check_0dc2fec6ae05_10 : Rule := ⟨"保护名录", "市文物主管部门", .administer, "负责编制", false, false⟩
theorem rule_0dc2fec6ae05_10 (e : Evidence) :
    review check_0dc2fec6ae05_10 e = .missing ↔ gap check_0dc2fec6ae05_10 e :=
  gap_iff check_0dc2fec6ae05_10 e
example : tests check_0dc2fec6ae05_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第十七条（节选）　市文物主管部门负责依法组织开展大遗址保护范围和建设控制地带内建设工程的考古发掘工作，由具备相应资质等级的考古机构具体负责实施，
办理管理主体
-/
def check_0dc2fec6ae05_17 : Rule := ⟨"市文物主管部门负责依法组织开展大遗址保护范围和建设控制地带内建设工程的考古发掘工作，", "具备相应资质等级的考古机构", .administer, "具体负责实施", false, false⟩
theorem rule_0dc2fec6ae05_17 (e : Evidence) :
    review check_0dc2fec6ae05_17 e = .missing ↔ gap check_0dc2fec6ae05_17 e :=
  gap_iff check_0dc2fec6ae05_17 e
example : tests check_0dc2fec6ae05_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第十七条（节选）　继续授予车辆经营权的具体规定由交通运输主管部门另行制定。
制定编制主体
-/
def check_113683b3c590_17 : Rule := ⟨"继续授予车辆经营权的具体规定", "交通运输主管部门", .prepare, "制定", false, true⟩
theorem rule_113683b3c590_17 (e : Evidence) :
    review check_113683b3c590_17 e = .missing ↔ gap check_113683b3c590_17 e :=
  gap_iff check_113683b3c590_17 e
example : tests check_113683b3c590_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第六十五条（节选）　同一车辆在一个考核年度内服务质量信誉考核不合格的，由交通运输主管部门责令限期改正；
责令改正主体
-/
def check_113683b3c590_65 : Rule := ⟨"同一车辆在一个考核年度内服务质量信誉考核不合格的，", "交通运输主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_113683b3c590_65 (e : Evidence) :
    review check_113683b3c590_65 e = .missing ↔ gap check_113683b3c590_65 e :=
  gap_iff check_113683b3c590_65 e
example : tests check_113683b3c590_65 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第四十三条（节选）　本市餐厨垃圾管理的具体办法由市人民政府另行规定。
制定编制主体
-/
def check_20990d653258_43 : Rule := ⟨"本市餐厨垃圾管理的具体办法", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_20990d653258_43 (e : Evidence) :
    review check_20990d653258_43 e = .missing ↔ gap check_20990d653258_43 e :=
  gap_iff check_20990d653258_43 e
example : tests check_20990d653258_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b55e518d14c6
原文节选
第十三条（节选）　市政工程设施竣工移交的具体办法由市人民政府另行规定。
制定编制主体
-/
def check_9d62371b0773_13 : Rule := ⟨"市政工程设施竣工移交的具体办法", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_9d62371b0773_13 (e : Evidence) :
    review check_9d62371b0773_13 e = .missing ↔ gap check_9d62371b0773_13 e :=
  gap_iff check_9d62371b0773_13 e
example : tests check_9d62371b0773_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市建筑垃圾处置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042142a6e4fe7
原文节选
第五十五条（节选）　本市建筑垃圾运输企业备案和名录公布、记分以及建筑垃圾处置凭证管理的具体办法，由市城市管理行政主管部门另行制定。
制定编制主体
-/
def check_56daf865b7ca_55 : Rule := ⟨"本市建筑垃圾运输企业备案和名录公布、记分以及建筑垃圾处置凭证管理的具体办法，", "市城市管理行政主管部门", .prepare, "制定", false, true⟩
theorem rule_56daf865b7ca_55 (e : Evidence) :
    review check_56daf865b7ca_55 e = .missing ↔ gap check_56daf865b7ca_55 e :=
  gap_iff check_56daf865b7ca_55 e
example : tests check_56daf865b7ca_55 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第六条（节选）　建设工程实行施工总承包的，由总承包单位负责对施工现场统一管理，
办理管理主体
-/
def check_d299359a93b4_6 : Rule := ⟨"建设工程实行施工总承包的，", "总承包单位", .administer, "负责对施工现场统一管理", false, false⟩
theorem rule_d299359a93b4_6 (e : Evidence) :
    review check_d299359a93b4_6 e = .missing ↔ gap check_d299359a93b4_6 e :=
  gap_iff check_d299359a93b4_6 e
example : tests check_d299359a93b4_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第四十九条（节选）　建（构）筑物拆除施工现场监督管理的具体办法，由市人民政府另行制定。
制定编制主体
-/
def check_d299359a93b4_49 : Rule := ⟨"建（构）筑物拆除施工现场监督管理的具体办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_d299359a93b4_49 (e : Evidence) :
    review check_d299359a93b4_49 e = .missing ↔ gap check_d299359a93b4_49 e :=
  gap_iff check_d299359a93b4_49 e
example : tests check_d299359a93b4_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第十三条（节选）　本市对户外广告公共载体使用权的出让，实行特许经营制度，具体管理办法由市人民政府另行制定。
制定编制主体
-/
def check_1d3a7abe210d_13 : Rule := ⟨"本市对户外广告公共载体使用权的出让，实行特许经营制度，具体管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_1d3a7abe210d_13 (e : Evidence) :
    review check_1d3a7abe210d_13 e = .missing ↔ gap check_1d3a7abe210d_13 e :=
  gap_iff check_1d3a7abe210d_13 e
example : tests check_1d3a7abe210d_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018caf92423e06fc
原文节选
第二十条（节选）　停车场的收费标准及其监管办法由市人民政府制定并向社会公布，
制定编制主体
-/
def check_7ec8d810156a_20 : Rule := ⟨"停车场的收费标准及其监管办法", "市人民政府", .prepare, "制定并向社会公布", false, false⟩
theorem rule_7ec8d810156a_20 (e : Evidence) :
    review check_7ec8d810156a_20 e = .missing ↔ gap check_7ec8d810156a_20 e :=
  gap_iff check_7ec8d810156a_20 e
example : tests check_7ec8d810156a_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第六条（节选）　具体工作办法由市人民政府制定。
制定编制主体
-/
def check_709a0cf85ff7_6 : Rule := ⟨"具体工作办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_709a0cf85ff7_6 (e : Evidence) :
    review check_709a0cf85ff7_6 e = .missing ↔ gap check_709a0cf85ff7_6 e :=
  gap_iff check_709a0cf85ff7_6 e
example : tests check_709a0cf85ff7_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第三十条（节选）　逾期仍未召开的，由镇人民政府、街道办事处组织召开。
组织实施主体
-/
def check_82d30cd49249_30 : Rule := ⟨"逾期仍未召开的，", "镇人民政府、街道办事处", .organize, "组织召开", false, false⟩
theorem rule_82d30cd49249_30 (e : Evidence) :
    review check_82d30cd49249_30 e = .missing ↔ gap check_82d30cd49249_30 e :=
  gap_iff check_82d30cd49249_30 e
example : tests check_82d30cd49249_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288560473d33
原文节选
第九条（节选）　具体奖励办法由市人民政府另行制定。
制定编制主体
-/
def check_dc9e860d555c_9 : Rule := ⟨"具体奖励办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_dc9e860d555c_9 (e : Evidence) :
    review check_dc9e860d555c_9 e = .missing ↔ gap check_dc9e860d555c_9 e :=
  gap_iff check_dc9e860d555c_9 e
example : tests check_dc9e860d555c_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde77ac06703a
原文节选
第十六条（节选）　鼓励老旧商业设施、闲置楼宇、存量工业房产转型为创新创业载体，具体办法由市人民政府另行规定。
制定编制主体
-/
def check_74e310a9e7a9_16 : Rule := ⟨"鼓励老旧商业设施、闲置楼宇、存量工业房产转型为创新创业载体，具体办法", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_74e310a9e7a9_16 (e : Evidence) :
    review check_74e310a9e7a9_16 e = .missing ↔ gap check_74e310a9e7a9_16 e :=
  gap_iff check_74e310a9e7a9_16 e
example : tests check_74e310a9e7a9_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第四十三条（节选）　具体规定由市人民政府另行制定。
制定编制主体
-/
def check_f0914e60044f_43 : Rule := ⟨"具体规定", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_f0914e60044f_43 (e : Evidence) :
    review check_f0914e60044f_43 e = .missing ↔ gap check_f0914e60044f_43 e :=
  gap_iff check_f0914e60044f_43 e
example : tests check_f0914e60044f_43 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822a85e649e
原文节选
第三十一条（节选）　本市鼓励和支持职业院校、企业共同开展校企合作，具体鼓励办法由市人民政府制定。
制定编制主体
-/
def check_76cf1a8fa0d1_31 : Rule := ⟨"本市鼓励和支持职业院校、企业共同开展校企合作，具体鼓励办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_76cf1a8fa0d1_31 (e : Evidence) :
    review check_76cf1a8fa0d1_31 e = .missing ↔ gap check_76cf1a8fa0d1_31 e :=
  gap_iff check_76cf1a8fa0d1_31 e
example : tests check_76cf1a8fa0d1_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第十五条（节选）　商品交易无现行规定的计量方式和允差，由市质量技术监督行政管理部门制定。
制定编制主体
-/
def check_0cf9e7f12707_15 : Rule := ⟨"商品交易无现行规定的计量方式和允差，", "市质量技术监督行政管理部门", .prepare, "制定", false, false⟩
theorem rule_0cf9e7f12707_15 (e : Evidence) :
    review check_0cf9e7f12707_15 e = .missing ↔ gap check_0cf9e7f12707_15 e :=
  gap_iff check_0cf9e7f12707_15 e
example : tests check_0cf9e7f12707_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第十六条（节选）　用能计量结算办法，由市人民政府另行规定。
制定编制主体
-/
def check_0cf9e7f12707_16 : Rule := ⟨"用能计量结算办法，", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_0cf9e7f12707_16 (e : Evidence) :
    review check_0cf9e7f12707_16 e = .missing ↔ gap check_0cf9e7f12707_16 e :=
  gap_iff check_0cf9e7f12707_16 e
example : tests check_0cf9e7f12707_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第十三条（节选）　本市锦江区、青羊区、金牛区、武侯区、成华区和市人民政府确定的特定区域的饮用水水源保护区的划定，由市人民政府提出方案，
制定编制主体
-/
def check_316db6803b46_13 : Rule := ⟨"本市锦江区、青羊区、金牛区、武侯区、成华区和市人民政府确定的特定区域的饮用水水源保护区的划定，", "市人民政府", .prepare, "提出方案", false, false⟩
theorem rule_316db6803b46_13 (e : Evidence) :
    review check_316db6803b46_13 e = .missing ↔ gap check_316db6803b46_13 e :=
  gap_iff check_316db6803b46_13 e
example : tests check_316db6803b46_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第八条（节选）　城市森林公园有关区域的控制性详细规划由城市森林公园管理机构和有关区（市）县规划主管部门共同组织编制，
制定编制主体
-/
def check_e581c3678186_8 : Rule := ⟨"城市森林公园有关区域的控制性详细规划", "城市森林公园管理机构和有关区（市）县规划主管部门共同组织", .prepare, "编制", false, false⟩
theorem rule_e581c3678186_8 (e : Evidence) :
    review check_e581c3678186_8 e = .missing ↔ gap check_e581c3678186_8 e :=
  gap_iff check_e581c3678186_8 e
example : tests check_e581c3678186_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《成都市龙泉山城市森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142d585c86
原文节选
第十五条（节选）　重点项目和其他项目详细名录由城市森林公园管理机构公布。
公告发布主体
-/
def check_e581c3678186_15 : Rule := ⟨"重点项目和其他项目详细名录", "城市森林公园管理机构", .publish, "公布", false, false⟩
theorem rule_e581c3678186_15 (e : Evidence) :
    review check_e581c3678186_15 e = .missing ↔ gap check_e581c3678186_15 e :=
  gap_iff check_e581c3678186_15 e
example : tests check_e581c3678186_15 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
