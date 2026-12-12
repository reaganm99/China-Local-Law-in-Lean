import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第十九条（节选）　海关、边检、金融、税务等中央驻滇单位应当全面支持自贸试验区改革创新，
办理程度核对
-/
def check_91637a509686_19 : Rule := ⟨"海关、边检、金融、税务等中央驻滇单位", .quality, "全面", "支持自贸试验区改革创新"⟩
theorem rule_91637a509686_19 (e : Evidence) :
    review check_91637a509686_19 e = .met ↔ fulfilled check_91637a509686_19 e :=
  met_iff check_91637a509686_19 e
example : tests check_91637a509686_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1e7971176
原文节选
第十五条（节选）　各部门、各单位应当按专业技术人员管理权限进行登记，
行动与明示依据核对
-/
def check_8d91c83b2b61_15 : Rule := ⟨"各部门、各单位", .reference, "按专业技术人员管理权限", "进行登记"⟩
theorem rule_8d91c83b2b61_15 (e : Evidence) :
    review check_8d91c83b2b61_15 e = .met ↔ fulfilled check_8d91c83b2b61_15 e :=
  met_iff check_8d91c83b2b61_15 e
example : tests check_8d91c83b2b61_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第十四条（节选）　各级财政用于支持企业发展的其他专项资金，应当平等支持符合条件的中小企业。
办理程度核对
-/
def check_4c7f832d92d2_14 : Rule := ⟨"各级财政用于支持企业发展的其他专项资金，", .quality, "平等", "支持符合条件的中小企业"⟩
theorem rule_4c7f832d92d2_14 (e : Evidence) :
    review check_4c7f832d92d2_14 e = .met ↔ fulfilled check_4c7f832d92d2_14 e :=
  met_iff check_4c7f832d92d2_14 e
example : tests check_4c7f832d92d2_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第十七条（节选）　有关委员会应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_97c3cc85b930_17 : Rule := ⟨"有关委员会", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_97c3cc85b930_17 (e : Evidence) :
    review check_97c3cc85b930_17 e = .met ↔ fulfilled check_97c3cc85b930_17 e :=
  met_iff check_97c3cc85b930_17 e
example : tests check_97c3cc85b930_17 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第五条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_3160e2171dd0_5 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_3160e2171dd0_5 (e : Evidence) :
    review check_3160e2171dd0_5 e = .met ↔ fulfilled check_3160e2171dd0_5 e :=
  met_iff check_3160e2171dd0_5 e
example : tests check_3160e2171dd0_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第二十九条（节选）　省人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_b8a7c30951b7_29 : Rule := ⟨"省人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_b8a7c30951b7_29 (e : Evidence) :
    review check_b8a7c30951b7_29 e = .met ↔ fulfilled check_b8a7c30951b7_29 e :=
  met_iff check_b8a7c30951b7_29 e
example : tests check_b8a7c30951b7_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第十四条（节选）　发展改革、财政、工业和信息化、住房城乡建设、自然资源、交通运输、水利、商务、市场监管等有关部门应当按照职责分工加强招标投标和政府采购监管，
行动与明示依据核对
-/
def check_dbcf27b4b922_14 : Rule := ⟨"发展改革、财政、工业和信息化、住房城乡建设、自然资源、交通运输、水利、商务、市场监管等有关部门", .reference, "按照职责分工", "加强招标投标和政府采购监管"⟩
theorem rule_dbcf27b4b922_14 (e : Evidence) :
    review check_dbcf27b4b922_14 e = .met ↔ fulfilled check_dbcf27b4b922_14 e :=
  met_iff check_dbcf27b4b922_14 e
example : tests check_dbcf27b4b922_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第六条（节选）　省级国家机关，企业、事业单位，社会团体都应当积极帮助民族自治地方发展科学技术事业。
办理程度核对
-/
def check_7a5747c9611a_6 : Rule := ⟨"省级国家机关，企业、事业单位，社会团体都", .quality, "积极", "帮助民族自治地方发展科学技术事业"⟩
theorem rule_7a5747c9611a_6 (e : Evidence) :
    review check_7a5747c9611a_6 e = .met ↔ fulfilled check_7a5747c9611a_6 e :=
  met_iff check_7a5747c9611a_6 e
example : tests check_7a5747c9611a_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第十三条（节选）　省人民政府、民族自治地方的人民政府应当积极发展教育，
办理程度核对
-/
def check_7a5747c9611a_13 : Rule := ⟨"省人民政府、民族自治地方的人民政府", .quality, "积极", "发展教育"⟩
theorem rule_7a5747c9611a_13 (e : Evidence) :
    review check_7a5747c9611a_13 e = .met ↔ fulfilled check_7a5747c9611a_13 e :=
  met_iff check_7a5747c9611a_13 e
example : tests check_7a5747c9611a_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第十二条（节选）　实行牌证管理的农业机械的驾驶、操作人员必须按规定参加审验。
行动与明示依据核对
-/
def check_20cb3e65ad13_12 : Rule := ⟨"实行牌证管理的农业机械的驾驶、操作人员", .reference, "按规定", "参加审验"⟩
theorem rule_20cb3e65ad13_12 (e : Evidence) :
    review check_20cb3e65ad13_12 e = .met ↔ fulfilled check_20cb3e65ad13_12 e :=
  met_iff check_20cb3e65ad13_12 e
example : tests check_20cb3e65ad13_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第十五条（节选）　农村公路建设项目符合法定招标条件的，应当依法进行招标，
行动合法性核对
-/
def check_d68e3d3cfcfe_15 : Rule := ⟨"农村公路建设项目符合法定招标条件的，", .lawful, "依法", "进行招标"⟩
theorem rule_d68e3d3cfcfe_15 (e : Evidence) :
    review check_d68e3d3cfcfe_15 e = .met ↔ fulfilled check_d68e3d3cfcfe_15 e :=
  met_iff check_d68e3d3cfcfe_15 e
example : tests check_d68e3d3cfcfe_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第二十三条（节选）　县级以上人民政府应当严格执行水环境质量、水污染物排放等标准，
办理程度核对
-/
def check_289c28b8adbc_23 : Rule := ⟨"县级以上人民政府", .quality, "严格", "执行水环境质量、水污染物排放等标准"⟩
theorem rule_289c28b8adbc_23 (e : Evidence) :
    review check_289c28b8adbc_23 e = .met ↔ fulfilled check_289c28b8adbc_23 e :=
  met_iff check_289c28b8adbc_23 e
example : tests check_289c28b8adbc_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第十二条（节选）　妇女联合会、工会、共产主义青年团、残疾人联合会应当充分利用维权服务热线、基层维权站点、网络等公共服务平台，
办理程度核对
-/
def check_169c35ea7c19_12 : Rule := ⟨"妇女联合会、工会、共产主义青年团、残疾人联合会", .quality, "充分", "利用维权服务热线、基层维权站点、网络等公共服务平台"⟩
theorem rule_169c35ea7c19_12 (e : Evidence) :
    review check_169c35ea7c19_12 e = .met ↔ fulfilled check_169c35ea7c19_12 e :=
  met_iff check_169c35ea7c19_12 e
example : tests check_169c35ea7c19_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第十四条（节选）　各类涉及土地利用的规划和可能造成土壤污染的建设项目，应当依法进行生态环境影响评价。
行动合法性核对
-/
def check_ab2f3d2a2ddd_14 : Rule := ⟨"各类涉及土地利用的规划和可能造成土壤污染的建设项目，", .lawful, "依法", "进行生态环境影响评价"⟩
theorem rule_ab2f3d2a2ddd_14 (e : Evidence) :
    review check_ab2f3d2a2ddd_14 e = .met ↔ fulfilled check_ab2f3d2a2ddd_14 e :=
  met_iff check_ab2f3d2a2ddd_14 e
example : tests check_ab2f3d2a2ddd_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第四十三条（节选）　用途变更为居住、公共管理与公共服务用地的，变更前应当按照规定进行土壤污染状况调查。
行动与明示依据核对
-/
def check_ab2f3d2a2ddd_43 : Rule := ⟨"用途变更为居住、公共管理与公共服务用地的，变更前", .reference, "按照规定", "进行土壤污染状况调查"⟩
theorem rule_ab2f3d2a2ddd_43 (e : Evidence) :
    review check_ab2f3d2a2ddd_43 e = .met ↔ fulfilled check_ab2f3d2a2ddd_43 e :=
  met_iff check_ab2f3d2a2ddd_43 e
example : tests check_ab2f3d2a2ddd_43 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第十一条（节选）　城市人民政府对下岗的少数民族职工，应当优先安排技能培训，
行动优先性核对
-/
def check_68a1d5296313_11 : Rule := ⟨"城市人民政府对下岗的少数民族职工，", .priority, "优先", "安排技能培训"⟩
theorem rule_68a1d5296313_11 (e : Evidence) :
    review check_68a1d5296313_11 e = .met ↔ fulfilled check_68a1d5296313_11 e :=
  met_iff check_68a1d5296313_11 e
example : tests check_68a1d5296313_11 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第二十四条（节选）　对有清真饮食习惯的少数民族职工，其所在单位应当按规定发放清真伙食补贴。
行动与明示依据核对
-/
def check_68a1d5296313_24 : Rule := ⟨"对有清真饮食习惯的少数民族职工，其所在单位", .reference, "按规定", "发放清真伙食补贴"⟩
theorem rule_68a1d5296313_24 (e : Evidence) :
    review check_68a1d5296313_24 e = .met ↔ fulfilled check_68a1d5296313_24 e :=
  met_iff check_68a1d5296313_24 e
example : tests check_68a1d5296313_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第三十三条（节选）　各类教育机构（学校）应当依法维护外来投资者子女受教育的权利。
行动合法性核对
-/
def check_29ddc9b31494_33 : Rule := ⟨"各类教育机构（学校）", .lawful, "依法", "维护外来投资者子女受教育的权利"⟩
theorem rule_29ddc9b31494_33 (e : Evidence) :
    review check_29ddc9b31494_33 e = .met ↔ fulfilled check_29ddc9b31494_33 e :=
  met_iff check_29ddc9b31494_33 e
example : tests check_29ddc9b31494_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fb45a030d0
原文节选
第十六条（节选）　重要农业基地和区域性农业建设项目，应当按有关规定安排农业技术推广项目所需的资金。
行动与明示依据核对
-/
def check_793b1d32662b_16 : Rule := ⟨"重要农业基地和区域性农业建设项目，", .reference, "按有关规定", "安排农业技术推广项目所需的资金"⟩
theorem rule_793b1d32662b_16 (e : Evidence) :
    review check_793b1d32662b_16 e = .met ↔ fulfilled check_793b1d32662b_16 e :=
  met_iff check_793b1d32662b_16 e
example : tests check_793b1d32662b_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第八条（节选）　归国华侨联合会应当依法参与同级人民代表大会归侨、侨眷代表和同级政治协商会议归侨、侨眷委员的名额协商与人选推荐。
行动合法性核对
-/
def check_e50a3e8d0d6a_8 : Rule := ⟨"归国华侨联合会", .lawful, "依法", "参与同级人民代表大会归侨、侨眷代表和同级政治协商会议归侨、侨眷委员的名额协商与人选推荐"⟩
theorem rule_e50a3e8d0d6a_8 (e : Evidence) :
    review check_e50a3e8d0d6a_8 e = .met ↔ fulfilled check_e50a3e8d0d6a_8 e :=
  met_iff check_e50a3e8d0d6a_8 e
example : tests check_e50a3e8d0d6a_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第十四条（节选）　学校应当科学合理安排教学，
办理程度核对
-/
def check_56303d26da9f_14 : Rule := ⟨"学校", .quality, "科学合理", "安排教学"⟩
theorem rule_56303d26da9f_14 (e : Evidence) :
    review check_56303d26da9f_14 e = .met ↔ fulfilled check_56303d26da9f_14 e :=
  met_iff check_56303d26da9f_14 e
example : tests check_56303d26da9f_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第四十五条（节选）　新闻媒体及网络新媒体平台采访报道涉及未成年人事件侵犯未成年人的名誉、隐私和其他合法权益的，应当依法承担侵权责任，
行动合法性核对
-/
def check_56303d26da9f_45 : Rule := ⟨"新闻媒体及网络新媒体平台采访报道涉及未成年人事件侵犯未成年人的名誉、隐私和其他合法权益的，", .lawful, "依法", "承担侵权责任"⟩
theorem rule_56303d26da9f_45 (e : Evidence) :
    review check_56303d26da9f_45 e = .met ↔ fulfilled check_56303d26da9f_45 e :=
  met_iff check_56303d26da9f_45 e
example : tests check_56303d26da9f_45 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第二十七条（节选）　省人民政府经济综合、建设、农业和水行政主管部门应当按照各自职责制订行业用水定额，
行动与明示依据核对
-/
def check_69744c08ff10_27 : Rule := ⟨"省人民政府经济综合、建设、农业和水行政主管部门", .reference, "按照各自职责", "制订行业用水定额"⟩
theorem rule_69744c08ff10_27 (e : Evidence) :
    review check_69744c08ff10_27 e = .met ↔ fulfilled check_69744c08ff10_27 e :=
  met_iff check_69744c08ff10_27 e
example : tests check_69744c08ff10_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第十四条（节选）　广播电台、电视台播放商业广告应当按《中华人民共和国广告法》的规定进行审查，
行动与明示依据核对
-/
def check_729dd2e81900_14 : Rule := ⟨"广播电台、电视台播放商业广告", .reference, "按《中华人民共和国广告法》的规定", "进行审查"⟩
theorem rule_729dd2e81900_14 (e : Evidence) :
    review check_729dd2e81900_14 e = .met ↔ fulfilled check_729dd2e81900_14 e :=
  met_iff check_729dd2e81900_14 e
example : tests check_729dd2e81900_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第二十六条（节选）　从事建筑经营活动的发包方、承包方、中介服务机构之间应当依法签订书面合同。
行动合法性核对
-/
def check_5ef6de54a6c4_26 : Rule := ⟨"从事建筑经营活动的发包方、承包方、中介服务机构之间", .lawful, "依法", "签订书面合同"⟩
theorem rule_5ef6de54a6c4_26 (e : Evidence) :
    review check_5ef6de54a6c4_26 e = .met ↔ fulfilled check_5ef6de54a6c4_26 e :=
  met_iff check_5ef6de54a6c4_26 e
example : tests check_5ef6de54a6c4_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第二十八条（节选）　签订建设工程承包、分包合同，必须严格执行国家和省有关工期、价格、质量的规定，
办理程度核对
-/
def check_5ef6de54a6c4_28 : Rule := ⟨"签订建设工程承包、分包合同，", .quality, "严格", "执行国家和省有关工期、价格、质量的规定"⟩
theorem rule_5ef6de54a6c4_28 (e : Evidence) :
    review check_5ef6de54a6c4_28 e = .met ↔ fulfilled check_5ef6de54a6c4_28 e :=
  met_iff check_5ef6de54a6c4_28 e
example : tests check_5ef6de54a6c4_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第二十条（节选）　新建、扩建、改建的建设工程，必须按照抗震设防标准进行设计。
行动与明示依据核对
-/
def check_6f45621a6835_20 : Rule := ⟨"新建、扩建、改建的建设工程，", .reference, "按照抗震设防标准", "进行设计"⟩
theorem rule_6f45621a6835_20 (e : Evidence) :
    review check_6f45621a6835_20 e = .met ↔ fulfilled check_6f45621a6835_20 e :=
  met_iff check_6f45621a6835_20 e
example : tests check_6f45621a6835_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第三十四条（节选）　农村的公共设施及3层以上的各类房屋建筑工程，应当按照工程建设强制性标准进行抗震设防。
行动与明示依据核对
-/
def check_6f45621a6835_34 : Rule := ⟨"农村的公共设施及3层以上的各类房屋建筑工程，", .reference, "按照工程建设强制性标准", "进行抗震设防"⟩
theorem rule_6f45621a6835_34 (e : Evidence) :
    review check_6f45621a6835_34 e = .met ↔ fulfilled check_6f45621a6835_34 e :=
  met_iff check_6f45621a6835_34 e
example : tests check_6f45621a6835_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第二十四条（节选）　参加政治审查的工作人员，应当严格执行国家有关征兵政治审查的规定。
办理程度核对
-/
def check_4cf538d97d2c_24 : Rule := ⟨"参加政治审查的工作人员，", .quality, "严格", "执行国家有关征兵政治审查的规定"⟩
theorem rule_4cf538d97d2c_24 (e : Evidence) :
    review check_4cf538d97d2c_24 e = .met ↔ fulfilled check_4cf538d97d2c_24 e :=
  met_iff check_4cf538d97d2c_24 e
example : tests check_4cf538d97d2c_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第三十五条（节选）　运送计划确定后，州（市）、县（市、区）人民政府征兵办公室和接兵部队，应当按照运送计划组织新兵起运。
行动与明示依据核对
-/
def check_4cf538d97d2c_35 : Rule := ⟨"运送计划确定后，州（市）、县（市、区）人民政府征兵办公室和接兵部队，", .reference, "按照运送计划", "组织新兵起运"⟩
theorem rule_4cf538d97d2c_35 (e : Evidence) :
    review check_4cf538d97d2c_35 e = .met ↔ fulfilled check_4cf538d97d2c_35 e :=
  met_iff check_4cf538d97d2c_35 e
example : tests check_4cf538d97d2c_35 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第四条（节选）　抗旱工作应当优先保障城乡生活用水安全，
行动优先性核对
-/
def check_a6530fa5b52f_4 : Rule := ⟨"抗旱工作", .priority, "优先", "保障城乡生活用水安全"⟩
theorem rule_a6530fa5b52f_4 (e : Evidence) :
    review check_a6530fa5b52f_4 e = .met ↔ fulfilled check_a6530fa5b52f_4 e :=
  met_iff check_a6530fa5b52f_4 e
example : tests check_a6530fa5b52f_4 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第十二条（节选）　气象、水利、农业、城建等部门应当按照同级人民政府防汛抗旱指挥机构的要求报送气象、水情、工情、农情、供水和用水等信息。
行动与明示依据核对
-/
def check_a6530fa5b52f_12 : Rule := ⟨"气象、水利、农业、城建等部门", .reference, "按照同级人民政府防汛抗旱指挥机构的要求", "报送气象、水情、工情、农情、供水和用水等信息"⟩
theorem rule_a6530fa5b52f_12 (e : Evidence) :
    review check_a6530fa5b52f_12 e = .met ↔ fulfilled check_a6530fa5b52f_12 e :=
  met_iff check_a6530fa5b52f_12 e
example : tests check_a6530fa5b52f_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第四十六条（节选）　星云湖流域应当严格落实耕地保护制度，
办理程度核对
-/
def check_ca9129c41251_46 : Rule := ⟨"星云湖流域", .quality, "严格", "落实耕地保护制度"⟩
theorem rule_ca9129c41251_46 (e : Evidence) :
    review check_ca9129c41251_46 e = .met ↔ fulfilled check_ca9129c41251_46 e :=
  met_iff check_ca9129c41251_46 e
example : tests check_ca9129c41251_46 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第十二条（节选）　使用水库供水的单位和个人都应当按规定缴纳水费。
行动与明示依据核对
-/
def check_bd7f344690f6_12 : Rule := ⟨"使用水库供水的单位和个人都", .reference, "按规定", "缴纳水费"⟩
theorem rule_bd7f344690f6_12 (e : Evidence) :
    review check_bd7f344690f6_12 e = .met ↔ fulfilled check_bd7f344690f6_12 e :=
  met_iff check_bd7f344690f6_12 e
example : tests check_bd7f344690f6_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第十条（节选）　城市建成区已建的架空管线应当逐步改造入地。
办理程度核对
-/
def check_9374027db797_10 : Rule := ⟨"城市建成区已建的架空管线", .quality, "逐步", "改造入地"⟩
theorem rule_9374027db797_10 (e : Evidence) :
    review check_9374027db797_10 e = .met ↔ fulfilled check_9374027db797_10 e :=
  met_iff check_9374027db797_10 e
example : tests check_9374027db797_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第三十四条（节选）　从事车辆修理、洗车、材料加工等经营活动的，经营场所应当按照规定配备污水、污泥处理设施及垃圾收集容器，
行动与明示依据核对
-/
def check_9374027db797_34 : Rule := ⟨"从事车辆修理、洗车、材料加工等经营活动的，经营场所", .reference, "按照规定", "配备污水、污泥处理设施及垃圾收集容器"⟩
theorem rule_9374027db797_34 (e : Evidence) :
    review check_9374027db797_34 e = .met ↔ fulfilled check_9374027db797_34 e :=
  met_iff check_9374027db797_34 e
example : tests check_9374027db797_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第四十七条（节选）　市、区人民政府应当优先发展城市公共交通，
行动优先性核对
-/
def check_9374027db797_47 : Rule := ⟨"市、区人民政府", .priority, "优先", "发展城市公共交通"⟩
theorem rule_9374027db797_47 (e : Evidence) :
    review check_9374027db797_47 e = .met ↔ fulfilled check_9374027db797_47 e :=
  met_iff check_9374027db797_47 e
example : tests check_9374027db797_47 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b12c889e2d8e
原文节选
第七条（节选）　县级以上人民代表大会常务委员会和乡级人民代表大会，应当依法加强对村民委员会换届选举工作的监督。
行动合法性核对
-/
def check_b17795a7fa49_7 : Rule := ⟨"县级以上人民代表大会常务委员会和乡级人民代表大会，", .lawful, "依法", "加强对村民委员会换届选举工作的监督"⟩
theorem rule_b17795a7fa49_7 (e : Evidence) :
    review check_b17795a7fa49_7 e = .met ↔ fulfilled check_b17795a7fa49_7 e :=
  met_iff check_b17795a7fa49_7 e
example : tests check_b17795a7fa49_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第二十四条（节选）　绿色发展区应当科学确定人口和城镇建设规模，
办理程度核对
-/
def check_3987c82b6028_24 : Rule := ⟨"绿色发展区", .quality, "科学", "确定人口和城镇建设规模"⟩
theorem rule_3987c82b6028_24 (e : Evidence) :
    review check_3987c82b6028_24 e = .met ↔ fulfilled check_3987c82b6028_24 e :=
  met_iff check_3987c82b6028_24 e
example : tests check_3987c82b6028_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第三十二条（节选）　玉溪市人民政府应当严格控制排污总量。
办理程度核对
-/
def check_3987c82b6028_32 : Rule := ⟨"玉溪市人民政府", .quality, "严格", "控制排污总量"⟩
theorem rule_3987c82b6028_32 (e : Evidence) :
    review check_3987c82b6028_32 e = .met ↔ fulfilled check_3987c82b6028_32 e :=
  met_iff check_3987c82b6028_32 e
example : tests check_3987c82b6028_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第四十七条（节选）　杞麓湖流域应当严格落实耕地保护制度，
办理程度核对
-/
def check_3987c82b6028_47 : Rule := ⟨"杞麓湖流域", .quality, "严格", "落实耕地保护制度"⟩
theorem rule_3987c82b6028_47 (e : Evidence) :
    review check_3987c82b6028_47 e = .met ↔ fulfilled check_3987c82b6028_47 e :=
  met_iff check_3987c82b6028_47 e
example : tests check_3987c82b6028_47 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第六条（节选）　县级人民政府应当根据可持续发展的原则制定森林分类区划，
行动与明示依据核对
-/
def check_92400f06f3dc_6 : Rule := ⟨"县级人民政府", .reference, "根据可持续发展的原则", "制定森林分类区划"⟩
theorem rule_92400f06f3dc_6 (e : Evidence) :
    review check_92400f06f3dc_6 e = .met ↔ fulfilled check_92400f06f3dc_6 e :=
  met_iff check_92400f06f3dc_6 e
example : tests check_92400f06f3dc_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第三十四条（节选）　扑救森林火灾时应当优先保护人民生命财产安全，
行动优先性核对
-/
def check_329dec0875f5_34 : Rule := ⟨"扑救森林火灾时", .priority, "优先", "保护人民生命财产安全"⟩
theorem rule_329dec0875f5_34 (e : Evidence) :
    review check_329dec0875f5_34 e = .met ↔ fulfilled check_329dec0875f5_34 e :=
  met_iff check_329dec0875f5_34 e
example : tests check_329dec0875f5_34 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第二十二条（节选）　自治州、自治县的人民政府的其他组成人员，应当合理配备实行区域自治的民族和其他少数民族的人员。
办理程度核对
-/
def check_2591f34581ed_22 : Rule := ⟨"自治州、自治县的人民政府的其他组成人员，", .quality, "合理", "配备实行区域自治的民族和其他少数民族的人员"⟩
theorem rule_2591f34581ed_22 (e : Evidence) :
    review check_2591f34581ed_22 e = .met ↔ fulfilled check_2591f34581ed_22 e :=
  met_iff check_2591f34581ed_22 e
example : tests check_2591f34581ed_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第四十一条（节选）　泸沽湖流域应当严格落实耕地保护制度，
办理程度核对
-/
def check_73344a18beca_41 : Rule := ⟨"泸沽湖流域", .quality, "严格", "落实耕地保护制度"⟩
theorem rule_73344a18beca_41 (e : Evidence) :
    review check_73344a18beca_41 e = .met ↔ fulfilled check_73344a18beca_41 e :=
  met_iff check_73344a18beca_41 e
example : tests check_73344a18beca_41 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第十三条（节选）　对具有推广价值的清洁生产科技项目，应当优先列入重点科技发展计划给予支持。
行动优先性核对
-/
def check_a63e96a1814e_13 : Rule := ⟨"对具有推广价值的清洁生产科技项目，", .priority, "优先", "列入重点科技发展计划给予支持"⟩
theorem rule_a63e96a1814e_13 (e : Evidence) :
    review check_a63e96a1814e_13 e = .met ↔ fulfilled check_a63e96a1814e_13 e :=
  met_iff check_a63e96a1814e_13 e
example : tests check_a63e96a1814e_13 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284750d10666
原文节选
第二十三条（节选）　从事捕捞作业的单位和个人应当依法申请办理捕捞许可证，
行动合法性核对
-/
def check_2d2efe5c1d31_23 : Rule := ⟨"从事捕捞作业的单位和个人", .lawful, "依法", "申请办理捕捞许可证"⟩
theorem rule_2d2efe5c1d31_23 (e : Evidence) :
    review check_2d2efe5c1d31_23 e = .met ↔ fulfilled check_2d2efe5c1d31_23 e :=
  met_iff check_2d2efe5c1d31_23 e
example : tests check_2d2efe5c1d31_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第二十八条（节选）　县级以上人民政府林业草原、农业农村、生态环境等有关部门应当按照职责分工对外来物种进行动态监测，
行动与明示依据核对
-/
def check_bef07a7c59a9_28 : Rule := ⟨"县级以上人民政府林业草原、农业农村、生态环境等有关部门", .reference, "按照职责分工", "对外来物种进行动态监测"⟩
theorem rule_bef07a7c59a9_28 (e : Evidence) :
    review check_bef07a7c59a9_28 e = .met ↔ fulfilled check_bef07a7c59a9_28 e :=
  met_iff check_bef07a7c59a9_28 e
example : tests check_bef07a7c59a9_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第三十三条（节选）　县级以上人民政府组织开展湿地保护与修复，应当充分考虑水资源禀赋条件和承载能力，
办理程度核对
-/
def check_bef07a7c59a9_33 : Rule := ⟨"县级以上人民政府组织开展湿地保护与修复，", .quality, "充分", "考虑水资源禀赋条件和承载能力"⟩
theorem rule_bef07a7c59a9_33 (e : Evidence) :
    review check_bef07a7c59a9_33 e = .met ↔ fulfilled check_bef07a7c59a9_33 e :=
  met_iff check_bef07a7c59a9_33 e
example : tests check_bef07a7c59a9_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第三十九条（节选）　推动城镇污水管网向农村延伸覆盖，将农村生活污水接入城镇管网，不能纳入城镇管网的应当按照相关处理标准建设集中式处理设施，
行动与明示依据核对
-/
def check_d6c95ee6fdca_39 : Rule := ⟨"推动城镇污水管网向农村延伸覆盖，将农村生活污水接入城镇管网，不能纳入城镇管网的", .reference, "按照相关处理标准", "建设集中式处理设施"⟩
theorem rule_d6c95ee6fdca_39 (e : Evidence) :
    review check_d6c95ee6fdca_39 e = .met ↔ fulfilled check_d6c95ee6fdca_39 e :=
  met_iff check_d6c95ee6fdca_39 e
example : tests check_d6c95ee6fdca_39 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第五十四条（节选）　滇池流域应当严格落实耕地保护制度，
办理程度核对
-/
def check_d6c95ee6fdca_54 : Rule := ⟨"滇池流域", .quality, "严格", "落实耕地保护制度"⟩
theorem rule_d6c95ee6fdca_54 (e : Evidence) :
    review check_d6c95ee6fdca_54 e = .met ↔ fulfilled check_d6c95ee6fdca_54 e :=
  met_iff check_d6c95ee6fdca_54 e
example : tests check_d6c95ee6fdca_54 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第五十一条（节选）　燃气经营企业应当全面实施安全生产标准化建设，
办理程度核对
-/
def check_945afbc0a546_51 : Rule := ⟨"燃气经营企业", .quality, "全面", "实施安全生产标准化建设"⟩
theorem rule_945afbc0a546_51 (e : Evidence) :
    review check_945afbc0a546_51 e = .met ↔ fulfilled check_945afbc0a546_51 e :=
  met_iff check_945afbc0a546_51 e
example : tests check_945afbc0a546_51 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第五十八条（节选）　县级以上人民政府发展改革、工业和信息化等有关主管部门在制定产业政策时应当充分考虑生态环境保护的需要，
办理程度核对
-/
def check_7c44ac69deaa_58 : Rule := ⟨"县级以上人民政府发展改革、工业和信息化等有关主管部门在制定产业政策时", .quality, "充分", "考虑生态环境保护的需要"⟩
theorem rule_7c44ac69deaa_58 (e : Evidence) :
    review check_7c44ac69deaa_58 e = .met ↔ fulfilled check_7c44ac69deaa_58 e :=
  met_iff check_7c44ac69deaa_58 e
example : tests check_7c44ac69deaa_58 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第七条（节选）　国家机关、人民团体、企业事业单位、新闻媒体等应当按照各自职责开展法治宣传教育，
行动与明示依据核对
-/
def check_107e7062defb_7 : Rule := ⟨"国家机关、人民团体、企业事业单位、新闻媒体等", .reference, "按照各自职责", "开展法治宣传教育"⟩
theorem rule_107e7062defb_7 (e : Evidence) :
    review check_107e7062defb_7 e = .met ↔ fulfilled check_107e7062defb_7 e :=
  met_iff check_107e7062defb_7 e
example : tests check_107e7062defb_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第十八条（节选）　工会、共产主义青年团、妇女联合会、工商业联合会等人民团体应当根据各自职责参与矛盾纠纷化解工作。
行动与明示依据核对
-/
def check_107e7062defb_18 : Rule := ⟨"工会、共产主义青年团、妇女联合会、工商业联合会等人民团体", .reference, "根据各自职责", "参与矛盾纠纷化解工作"⟩
theorem rule_107e7062defb_18 (e : Evidence) :
    review check_107e7062defb_18 e = .met ↔ fulfilled check_107e7062defb_18 e :=
  met_iff check_107e7062defb_18 e
example : tests check_107e7062defb_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第四条（节选）　勘查、开采矿产资源，必须依法申请登记，
行动合法性核对
-/
def check_6f9021159113_4 : Rule := ⟨"勘查、开采矿产资源，", .lawful, "依法", "申请登记"⟩
theorem rule_6f9021159113_4 (e : Evidence) :
    review check_6f9021159113_4 e = .met ↔ fulfilled check_6f9021159113_4 e :=
  met_iff check_6f9021159113_4 e
example : tests check_6f9021159113_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第二十三条（节选）　绿色发展区应当科学确定城镇建设规模和城镇开发边界，
办理程度核对
-/
def check_aa0082819e1f_23 : Rule := ⟨"绿色发展区", .quality, "科学", "确定城镇建设规模和城镇开发边界"⟩
theorem rule_aa0082819e1f_23 (e : Evidence) :
    review check_aa0082819e1f_23 e = .met ↔ fulfilled check_aa0082819e1f_23 e :=
  met_iff check_aa0082819e1f_23 e
example : tests check_aa0082819e1f_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第四十七条（节选）　程海流域应当严格落实耕地保护制度，
办理程度核对
-/
def check_aa0082819e1f_47 : Rule := ⟨"程海流域", .quality, "严格", "落实耕地保护制度"⟩
theorem rule_aa0082819e1f_47 (e : Evidence) :
    review check_aa0082819e1f_47 e = .met ↔ fulfilled check_aa0082819e1f_47 e :=
  met_iff check_aa0082819e1f_47 e
example : tests check_aa0082819e1f_47 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第六条（节选）　公民、法人和其他组织应当积极参与应急知识、技能的培训和演练，
办理程度核对
-/
def check_52075afc5d6d_6 : Rule := ⟨"公民、法人和其他组织", .quality, "积极", "参与应急知识、技能的培训和演练"⟩
theorem rule_52075afc5d6d_6 (e : Evidence) :
    review check_52075afc5d6d_6 e = .met ↔ fulfilled check_52075afc5d6d_6 e :=
  met_iff check_52075afc5d6d_6 e
example : tests check_52075afc5d6d_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第十四条（节选）　县级以上红十字会应当依法参与、推动无偿献血的宣传动员和表彰奖励工作。
行动合法性核对
-/
def check_73c3d006b287_14 : Rule := ⟨"县级以上红十字会", .lawful, "依法", "参与、推动无偿献血的宣传动员和表彰奖励工作"⟩
theorem rule_73c3d006b287_14 (e : Evidence) :
    review check_73c3d006b287_14 e = .met ↔ fulfilled check_73c3d006b287_14 e :=
  met_iff check_73c3d006b287_14 e
example : tests check_73c3d006b287_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec58e10a317c7
原文节选
第十五条（节选）　县级以上红十字会应当依法参与、推动遗体和人体器官捐献的宣传动员、意愿登记、捐献见证、缅怀纪念、人道关怀等工作。
行动合法性核对
-/
def check_73c3d006b287_15 : Rule := ⟨"县级以上红十字会", .lawful, "依法", "参与、推动遗体和人体器官捐献的宣传动员、意愿登记、捐献见证、缅怀纪念、人道关怀等工作"⟩
theorem rule_73c3d006b287_15 (e : Evidence) :
    review check_73c3d006b287_15 e = .met ↔ fulfilled check_73c3d006b287_15 e :=
  met_iff check_73c3d006b287_15 e
example : tests check_73c3d006b287_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省纳西族东巴文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162ef1a6c3240
原文节选
第十一条（节选）　报刊、广播、电视和网络等媒体应当积极宣传纳西族东巴文化，
办理程度核对
-/
def check_74fbb3b67dc7_11 : Rule := ⟨"报刊、广播、电视和网络等媒体", .quality, "积极", "宣传纳西族东巴文化"⟩
theorem rule_74fbb3b67dc7_11 (e : Evidence) :
    review check_74fbb3b67dc7_11 e = .met ↔ fulfilled check_74fbb3b67dc7_11 e :=
  met_iff check_74fbb3b67dc7_11 e
example : tests check_74fbb3b67dc7_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01d35607d331c
原文节选
第十三条（节选）　县级以上人民政府及其有关部门编制有关规划应当严格落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单等要求。
办理程度核对
-/
def check_b8ffb56a6d1d_13 : Rule := ⟨"县级以上人民政府及其有关部门编制有关规划", .quality, "严格", "落实生态保护红线、环境质量底线、资源利用上线和生态环境准入清单等要求"⟩
theorem rule_b8ffb56a6d1d_13 (e : Evidence) :
    review check_b8ffb56a6d1d_13 e = .met ↔ fulfilled check_b8ffb56a6d1d_13 e :=
  met_iff check_b8ffb56a6d1d_13 e
example : tests check_b8ffb56a6d1d_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第五十二条（节选）　在高速公路上施工、救援、清障作业，应当按照规定设置安全警示标志和采取必要的安全措施。
行动与明示依据核对
-/
def check_3448b42a8954_52 : Rule := ⟨"在高速公路上施工、救援、清障作业，", .reference, "按照规定", "设置安全警示标志和采取必要的安全措施"⟩
theorem rule_3448b42a8954_52 (e : Evidence) :
    review check_3448b42a8954_52 e = .met ↔ fulfilled check_3448b42a8954_52 e :=
  met_iff check_3448b42a8954_52 e
example : tests check_3448b42a8954_52 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第四条（节选）　铁路监管部门和实施铁路安全监督检查的人员应当依法履行铁路安全监督检查工作职责。
行动合法性核对
-/
def check_89d26a5e34bd_4 : Rule := ⟨"铁路监管部门和实施铁路安全监督检查的人员", .lawful, "依法", "履行铁路安全监督检查工作职责"⟩
theorem rule_89d26a5e34bd_4 (e : Evidence) :
    review check_89d26a5e34bd_4 e = .met ↔ fulfilled check_89d26a5e34bd_4 e :=
  met_iff check_89d26a5e34bd_4 e
example : tests check_89d26a5e34bd_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第二十一条（节选）　在汛期，江河、湖泊、水库的管理机构必须按照规定对水工程进行巡查，
行动与明示依据核对
-/
def check_2ad8874db37a_21 : Rule := ⟨"在汛期，江河、湖泊、水库的管理机构", .reference, "按照规定", "对水工程进行巡查"⟩
theorem rule_2ad8874db37a_21 (e : Evidence) :
    review check_2ad8874db37a_21 e = .met ↔ fulfilled check_2ad8874db37a_21 e :=
  met_iff check_2ad8874db37a_21 e
example : tests check_2ad8874db37a_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第三十一条（节选）　昆明市人民政府应当严格控制排污总量。
办理程度核对
-/
def check_a6c1c93fcfac_31 : Rule := ⟨"昆明市人民政府", .quality, "严格", "控制排污总量"⟩
theorem rule_a6c1c93fcfac_31 (e : Evidence) :
    review check_a6c1c93fcfac_31 e = .met ↔ fulfilled check_a6c1c93fcfac_31 e :=
  met_iff check_a6c1c93fcfac_31 e
example : tests check_a6c1c93fcfac_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第四十八条（节选）　阳宗海保护区应当严格落实耕地保护制度，
办理程度核对
-/
def check_a6c1c93fcfac_48 : Rule := ⟨"阳宗海保护区", .quality, "严格", "落实耕地保护制度"⟩
theorem rule_a6c1c93fcfac_48 (e : Evidence) :
    review check_a6c1c93fcfac_48 e = .met ↔ fulfilled check_a6c1c93fcfac_48 e :=
  met_iff check_a6c1c93fcfac_48 e
example : tests check_a6c1c93fcfac_48 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第八条（节选）　非税收入应当依法征收、应收尽收，
行动合法性核对
-/
def check_177328e32259_8 : Rule := ⟨"非税收入", .lawful, "依法", "征收、应收尽收"⟩
theorem rule_177328e32259_8 (e : Evidence) :
    review check_177328e32259_8 e = .met ↔ fulfilled check_177328e32259_8 e :=
  met_iff check_177328e32259_8 e
example : tests check_177328e32259_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
