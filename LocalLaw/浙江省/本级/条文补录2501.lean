import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第六十六条（节选）　对属于国家安全审查范围的外商投资，应当依法申请国家安全审查。
行动合法性核对
-/
def check_908c937e56f6_66 : Rule := ⟨"对属于国家安全审查范围的外商投资，", .lawful, "依法", "申请国家安全审查"⟩
theorem rule_908c937e56f6_66 (e : Evidence) :
    review check_908c937e56f6_66 e = .met ↔ fulfilled check_908c937e56f6_66 e :=
  met_iff check_908c937e56f6_66 e
example : tests check_908c937e56f6_66 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1c5f53d7867
原文节选
第十二条（节选）　县级人民政府教育主管部门应当按照规定予以保障。
行动与明示依据核对
-/
def check_741d521c1464_12 : Rule := ⟨"县级人民政府教育主管部门", .reference, "按照规定", "予以保障"⟩
theorem rule_741d521c1464_12 (e : Evidence) :
    review check_741d521c1464_12 e = .met ↔ fulfilled check_741d521c1464_12 e :=
  met_iff check_741d521c1464_12 e
example : tests check_741d521c1464_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5190f353e
原文节选
第十八条（节选）　价格主管部门应当依据国家和省有关规定开展政府指导价、政府定价调查；
行动与明示依据核对
-/
def check_f86e7cb33047_18 : Rule := ⟨"价格主管部门", .reference, "依据国家和省有关规定", "开展政府指导价、政府定价调查"⟩
theorem rule_f86e7cb33047_18 (e : Evidence) :
    review check_f86e7cb33047_18 e = .met ↔ fulfilled check_f86e7cb33047_18 e :=
  met_iff check_f86e7cb33047_18 e
example : tests check_f86e7cb33047_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第四条（节选）　企业应当依据法律、法规和国家规定建立职工代表大会制度，
行动与明示依据核对
-/
def check_4bce3ffa604a_4 : Rule := ⟨"企业", .reference, "依据法律、法规和国家规定", "建立职工代表大会制度"⟩
theorem rule_4bce3ffa604a_4 (e : Evidence) :
    review check_4bce3ffa604a_4 e = .met ↔ fulfilled check_4bce3ffa604a_4 e :=
  met_iff check_4bce3ffa604a_4 e
example : tests check_4bce3ffa604a_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第六条（节选）　中小微企业的有关行业协会、商会应当依法依规开展活动，
行动合法性核对
-/
def check_11feac31dc92_6 : Rule := ⟨"中小微企业的有关行业协会、商会", .lawful, "依法依规", "开展活动"⟩
theorem rule_11feac31dc92_6 (e : Evidence) :
    review check_11feac31dc92_6 e = .met ↔ fulfilled check_11feac31dc92_6 e :=
  met_iff check_11feac31dc92_6 e
example : tests check_11feac31dc92_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第三十七条（节选）　国家金融管理部门派驻浙江管理机构、地方金融监督管理部门应当按照国家要求推进普惠金融发展，
行动与明示依据核对
-/
def check_11feac31dc92_37 : Rule := ⟨"国家金融管理部门派驻浙江管理机构、地方金融监督管理部门", .reference, "按照国家要求", "推进普惠金融发展"⟩
theorem rule_11feac31dc92_37 (e : Evidence) :
    review check_11feac31dc92_37 e = .met ↔ fulfilled check_11feac31dc92_37 e :=
  met_iff check_11feac31dc92_37 e
example : tests check_11feac31dc92_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第二十一条（节选）　示范区应当严格落实划定的永久基本农田保护红线、生态保护红线、城镇开发边界和文化保护控制线，
办理程度核对
-/
def check_e6b96dfa6709_21 : Rule := ⟨"示范区", .quality, "严格", "落实划定的永久基本农田保护红线、生态保护红线、城镇开发边界和文化保护控制线"⟩
theorem rule_e6b96dfa6709_21 (e : Evidence) :
    review check_e6b96dfa6709_21 e = .met ↔ fulfilled check_e6b96dfa6709_21 e :=
  met_iff check_e6b96dfa6709_21 e
example : tests check_e6b96dfa6709_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752ef78e87012e
原文节选
第四十一条（节选）　集体争议案件和因履行集体合同发生的争议案件，法律援助机构应当依法提供法律援助。
行动合法性核对
-/
def check_ab03911eb670_41 : Rule := ⟨"集体争议案件和因履行集体合同发生的争议案件，法律援助机构", .lawful, "依法", "提供法律援助"⟩
theorem rule_ab03911eb670_41 (e : Evidence) :
    review check_ab03911eb670_41 e = .met ↔ fulfilled check_ab03911eb670_41 e :=
  met_iff check_ab03911eb670_41 e
example : tests check_ab03911eb670_41 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第十条（节选）　劳动保障监察员履行法定职责和职权，必须严格遵守法定程序，
办理程度核对
-/
def check_6dd90267e2bc_10 : Rule := ⟨"劳动保障监察员履行法定职责和职权，", .quality, "严格", "遵守法定程序"⟩
theorem rule_6dd90267e2bc_10 (e : Evidence) :
    review check_6dd90267e2bc_10 e = .met ↔ fulfilled check_6dd90267e2bc_10 e :=
  met_iff check_6dd90267e2bc_10 e
example : tests check_6dd90267e2bc_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第十九条（节选）　司法鉴定机构从事司法鉴定业务的收费项目和收费标准，应当严格执行国家和省的有关规定。
办理程度核对
-/
def check_e4ea9ff0f7c0_19 : Rule := ⟨"司法鉴定机构从事司法鉴定业务的收费项目和收费标准，", .quality, "严格", "执行国家和省的有关规定"⟩
theorem rule_e4ea9ff0f7c0_19 (e : Evidence) :
    review check_e4ea9ff0f7c0_19 e = .met ↔ fulfilled check_e4ea9ff0f7c0_19 e :=
  met_iff check_e4ea9ff0f7c0_19 e
example : tests check_e4ea9ff0f7c0_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第十五条（节选）　人民代表大会常务委员会对审议的重大事项，认为需要提交人民代表大会讨论、决定的，应当依照法定程序提交人民代表大会讨论、决定。
行动与明示依据核对
-/
def check_3c66e5e410a9_15 : Rule := ⟨"人民代表大会常务委员会对审议的重大事项，认为需要提交人民代表大会讨论、决定的，", .reference, "依照法定程序", "提交人民代表大会讨论、决定"⟩
theorem rule_3c66e5e410a9_15 (e : Evidence) :
    review check_3c66e5e410a9_15 e = .met ↔ fulfilled check_3c66e5e410a9_15 e :=
  met_iff check_3c66e5e410a9_15 e
example : tests check_3c66e5e410a9_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省合同行为管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b3e95ae250763
原文节选
第二十条（节选）　市场监督管理部门和其他有关行政主管部门在依法查处利用合同违法行为时，发现该行为涉嫌构成犯罪的，应当依法将案件移送司法机关处理。
行动合法性核对
-/
def check_268cbc456468_20 : Rule := ⟨"市场监督管理部门和其他有关行政主管部门在依法查处利用合同违法行为时，发现该行为涉嫌构成犯罪的，", .lawful, "依法", "将案件移送司法机关处理"⟩
theorem rule_268cbc456468_20 (e : Evidence) :
    review check_268cbc456468_20 e = .met ↔ fulfilled check_268cbc456468_20 e :=
  met_iff check_268cbc456468_20 e
example : tests check_268cbc456468_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第三十二条（节选）　保护、开发、利用海洋空间应当严格落实生态保护红线的管控要求，
办理程度核对
-/
def check_60cad60d0f0b_32 : Rule := ⟨"保护、开发、利用海洋空间", .quality, "严格", "落实生态保护红线的管控要求"⟩
theorem rule_60cad60d0f0b_32 (e : Evidence) :
    review check_60cad60d0f0b_32 e = .met ↔ fulfilled check_60cad60d0f0b_32 e :=
  met_iff check_60cad60d0f0b_32 e
example : tests check_60cad60d0f0b_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752eef14be0634
原文节选
第十一条（节选）　国防教育的教学，应当充分发挥国防教育基地等场所的实地教学作用，
办理程度核对
-/
def check_f85d4123949c_11 : Rule := ⟨"国防教育的教学，", .quality, "充分", "发挥国防教育基地等场所的实地教学作用"⟩
theorem rule_f85d4123949c_11 (e : Evidence) :
    review check_f85d4123949c_11 e = .met ↔ fulfilled check_f85d4123949c_11 e :=
  met_iff check_f85d4123949c_11 e
example : tests check_f85d4123949c_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第十三条（节选）　有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作。
行动时效性核对
-/
def check_c36d7bfedabb_13 : Rule := ⟨"有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_c36d7bfedabb_13 (e : Evidence) :
    review check_c36d7bfedabb_13 e = .met ↔ fulfilled check_c36d7bfedabb_13 e :=
  met_iff check_c36d7bfedabb_13 e
example : tests check_c36d7bfedabb_13 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7bff33848
原文节选
第十一条（节选）　编制和实施土地利用总体规划、矿产资源规划以及水利、铁路、交通、能源等重大建设工程项目规划，应当充分考虑地质灾害防治要求，
办理程度核对
-/
def check_ae19cd47572f_11 : Rule := ⟨"编制和实施土地利用总体规划、矿产资源规划以及水利、铁路、交通、能源等重大建设工程项目规划，", .quality, "充分", "考虑地质灾害防治要求"⟩
theorem rule_ae19cd47572f_11 (e : Evidence) :
    review check_ae19cd47572f_11 e = .met ↔ fulfilled check_ae19cd47572f_11 e :=
  met_iff check_ae19cd47572f_11 e
example : tests check_ae19cd47572f_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第四十二条（节选）　市容环境卫生主管部门和其他有关主管部门及其工作人员，应当依法履行职责，
行动合法性核对
-/
def check_6d2c6d399ac6_42 : Rule := ⟨"市容环境卫生主管部门和其他有关主管部门及其工作人员，", .lawful, "依法", "履行职责"⟩
theorem rule_6d2c6d399ac6_42 (e : Evidence) :
    review check_6d2c6d399ac6_42 e = .met ↔ fulfilled check_6d2c6d399ac6_42 e :=
  met_iff check_6d2c6d399ac6_42 e
example : tests check_6d2c6d399ac6_42 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第十二条（节选）　环境质量低下、存在重大安全隐患、公共服务设施和配套基础设施严重缺失区域的更新项目，应当优先列入更新项目年度实施计划。
行动优先性核对
-/
def check_a369c3f6ba6e_12 : Rule := ⟨"环境质量低下、存在重大安全隐患、公共服务设施和配套基础设施严重缺失区域的更新项目，", .priority, "优先", "列入更新项目年度实施计划"⟩
theorem rule_a369c3f6ba6e_12 (e : Evidence) :
    review check_a369c3f6ba6e_12 e = .met ↔ fulfilled check_a369c3f6ba6e_12 e :=
  met_iff check_a369c3f6ba6e_12 e
example : tests check_a369c3f6ba6e_12 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第十五条（节选）　项目实施主体编制项目实施方案时，应当充分听取相关利害关系人的意见，
办理程度核对
-/
def check_a369c3f6ba6e_15 : Rule := ⟨"项目实施主体编制项目实施方案时，", .quality, "充分", "听取相关利害关系人的意见"⟩
theorem rule_a369c3f6ba6e_15 (e : Evidence) :
    review check_a369c3f6ba6e_15 e = .met ↔ fulfilled check_a369c3f6ba6e_15 e :=
  met_iff check_a369c3f6ba6e_15 e
example : tests check_a369c3f6ba6e_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第十九条（节选）　开发区（园区）的管理机构应当按照省生态环境主管部门的要求设置大气环境质量和特征污染物监测设施，
行动与明示依据核对
-/
def check_54f0da2e9810_19 : Rule := ⟨"开发区（园区）的管理机构", .reference, "按照省生态环境主管部门的要求", "设置大气环境质量和特征污染物监测设施"⟩
theorem rule_54f0da2e9810_19 (e : Evidence) :
    review check_54f0da2e9810_19 e = .met ↔ fulfilled check_54f0da2e9810_19 e :=
  met_iff check_54f0da2e9810_19 e
example : tests check_54f0da2e9810_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529bdab010116
原文节选
第十一条（节选）　建设单位应当按照批准的设计方案进行工程建设。
行动与明示依据核对
-/
def check_eba578d8fae2_11 : Rule := ⟨"建设单位", .reference, "按照批准的设计方案", "进行工程建设"⟩
theorem rule_eba578d8fae2_11 (e : Evidence) :
    review check_eba578d8fae2_11 e = .met ↔ fulfilled check_eba578d8fae2_11 e :=
  met_iff check_eba578d8fae2_11 e
example : tests check_eba578d8fae2_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第五条（节选）　省、设区的市、县（市、区）应当按照规定推进产业工人队伍建设改革，
行动与明示依据核对
-/
def check_685ed0246023_5 : Rule := ⟨"省、设区的市、县（市、区）", .reference, "按照规定", "推进产业工人队伍建设改革"⟩
theorem rule_685ed0246023_5 (e : Evidence) :
    review check_685ed0246023_5 e = .met ↔ fulfilled check_685ed0246023_5 e :=
  met_iff check_685ed0246023_5 e
example : tests check_685ed0246023_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第九条（节选）　地方各级归国华侨联合会应当依法做好推荐归侨、侨眷代表候选人的工作。
行动合法性核对
-/
def check_964c4b0f9b44_9 : Rule := ⟨"地方各级归国华侨联合会", .lawful, "依法", "做好推荐归侨、侨眷代表候选人的工作"⟩
theorem rule_964c4b0f9b44_9 (e : Evidence) :
    review check_964c4b0f9b44_9 e = .met ↔ fulfilled check_964c4b0f9b44_9 e :=
  met_iff check_964c4b0f9b44_9 e
example : tests check_964c4b0f9b44_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648062c26217a
原文节选
第十一条（节选）　慈善组织应当依法履行信息公开义务，
行动合法性核对
-/
def check_1d33ab4920b9_11 : Rule := ⟨"慈善组织", .lawful, "依法", "履行信息公开义务"⟩
theorem rule_1d33ab4920b9_11 (e : Evidence) :
    review check_1d33ab4920b9_11 e = .met ↔ fulfilled check_1d33ab4920b9_11 e :=
  met_iff check_1d33ab4920b9_11 e
example : tests check_1d33ab4920b9_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第十条（节选）　有关部门对工会组织的意见应当认真研究处理。
办理程度核对
-/
def check_faaa796157c7_10 : Rule := ⟨"有关部门对工会组织的意见", .quality, "认真", "研究处理"⟩
theorem rule_faaa796157c7_10 (e : Evidence) :
    review check_faaa796157c7_10 e = .met ↔ fulfilled check_faaa796157c7_10 e :=
  met_iff check_faaa796157c7_10 e
example : tests check_faaa796157c7_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第二十六条（节选）　乡镇集体矿山企业、私营矿山企业和个体采矿者应当严格遵守国家和省有关矿山安全的规定，
办理程度核对
-/
def check_faaa796157c7_26 : Rule := ⟨"乡镇集体矿山企业、私营矿山企业和个体采矿者", .quality, "严格", "遵守国家和省有关矿山安全的规定"⟩
theorem rule_faaa796157c7_26 (e : Evidence) :
    review check_faaa796157c7_26 e = .met ↔ fulfilled check_faaa796157c7_26 e :=
  met_iff check_faaa796157c7_26 e
example : tests check_faaa796157c7_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第十七条（节选）　实施区域节能评估制度的特定区域应当依法制定固定资产投资项目节能审查负面清单。
行动合法性核对
-/
def check_c8c53797ea94_17 : Rule := ⟨"实施区域节能评估制度的特定区域", .lawful, "依法", "制定固定资产投资项目节能审查负面清单"⟩
theorem rule_c8c53797ea94_17 (e : Evidence) :
    review check_c8c53797ea94_17 e = .met ↔ fulfilled check_c8c53797ea94_17 e :=
  met_iff check_c8c53797ea94_17 e
example : tests check_c8c53797ea94_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第十四条（节选）　县级以上人民政府及其财政、人力资源社会保障等部门应当合理安排就业专项资金，
办理程度核对
-/
def check_14fe127ce9b8_14 : Rule := ⟨"县级以上人民政府及其财政、人力资源社会保障等部门", .quality, "合理", "安排就业专项资金"⟩
theorem rule_14fe127ce9b8_14 (e : Evidence) :
    review check_14fe127ce9b8_14 e = .met ↔ fulfilled check_14fe127ce9b8_14 e :=
  met_iff check_14fe127ce9b8_14 e
example : tests check_14fe127ce9b8_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da058a954d9
原文节选
第六十二条（节选）　互联网平台经营者及其合作企业（以下统称平台企业）应当合理确定新就业形态劳动者的工作量、劳动强度和劳动报酬；
办理程度核对
-/
def check_14fe127ce9b8_62 : Rule := ⟨"互联网平台经营者及其合作企业（以下统称平台企业）", .quality, "合理", "确定新就业形态劳动者的工作量、劳动强度和劳动报酬"⟩
theorem rule_14fe127ce9b8_62 (e : Evidence) :
    review check_14fe127ce9b8_62 e = .met ↔ fulfilled check_14fe127ce9b8_62 e :=
  met_iff check_14fe127ce9b8_62 e
example : tests check_14fe127ce9b8_62 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第六条（节选）　支持见义勇为行为，对见义勇为人员应当按照有关法律法规予以奖励和保护。
行动与明示依据核对
-/
def check_444d655d7443_6 : Rule := ⟨"支持见义勇为行为，对见义勇为人员", .reference, "按照有关法律法规", "予以奖励和保护"⟩
theorem rule_444d655d7443_6 (e : Evidence) :
    review check_444d655d7443_6 e = .met ↔ fulfilled check_444d655d7443_6 e :=
  met_iff check_444d655d7443_6 e
example : tests check_444d655d7443_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第三十一条（节选）　在建筑业活动中，业主、承包商、中介服务机构之间必须依法签订书面合同。
行动合法性核对
-/
def check_f1f575bc8621_31 : Rule := ⟨"在建筑业活动中，业主、承包商、中介服务机构之间", .lawful, "依法", "签订书面合同"⟩
theorem rule_f1f575bc8621_31 (e : Evidence) :
    review check_f1f575bc8621_31 e = .met ↔ fulfilled check_f1f575bc8621_31 e :=
  met_iff check_f1f575bc8621_31 e
example : tests check_f1f575bc8621_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第十八条（节选）　负责体格检查工作的医务人员，应当严格执行国防部颁发的应征公民体格检查标准和有关规定，
办理程度核对
-/
def check_639556777e20_18 : Rule := ⟨"负责体格检查工作的医务人员，", .quality, "严格", "执行国防部颁发的应征公民体格检查标准和有关规定"⟩
theorem rule_639556777e20_18 (e : Evidence) :
    review check_639556777e20_18 e = .met ↔ fulfilled check_639556777e20_18 e :=
  met_iff check_639556777e20_18 e
example : tests check_639556777e20_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第二十六条（节选）　各级财政部门应当按照管理权限做好政府非税收入票据的发放、审验、核销、稽查等工作。
行动与明示依据核对
-/
def check_bfbeabfd8dc9_26 : Rule := ⟨"各级财政部门", .reference, "按照管理权限", "做好政府非税收入票据的发放、审验、核销、稽查等工作"⟩
theorem rule_bfbeabfd8dc9_26 (e : Evidence) :
    review check_bfbeabfd8dc9_26 e = .met ↔ fulfilled check_bfbeabfd8dc9_26 e :=
  met_iff check_bfbeabfd8dc9_26 e
example : tests check_bfbeabfd8dc9_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第十六条（节选）　新建、扩建建设工程，根据国土空间详细规划需要配套建设数字基础设施的，建设单位应当按照国家和省有关标准预留基站站址，
行动与明示依据核对
-/
def check_8874c67ea657_16 : Rule := ⟨"新建、扩建建设工程，根据国土空间详细规划需要配套建设数字基础设施的，建设单位", .reference, "按照国家和省有关标准", "预留基站站址"⟩
theorem rule_8874c67ea657_16 (e : Evidence) :
    review check_8874c67ea657_16 e = .met ↔ fulfilled check_8874c67ea657_16 e :=
  met_iff check_8874c67ea657_16 e
example : tests check_8874c67ea657_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第十条（节选）　绍兴市及流域有关县级人民政府生态环境、水行政主管部门应当按照各自职责加强对曹娥江流域水质、水量监测，
行动与明示依据核对
-/
def check_cd402b52b1fa_10 : Rule := ⟨"绍兴市及流域有关县级人民政府生态环境、水行政主管部门", .reference, "按照各自职责", "加强对曹娥江流域水质、水量监测"⟩
theorem rule_cd402b52b1fa_10 (e : Evidence) :
    review check_cd402b52b1fa_10 e = .met ↔ fulfilled check_cd402b52b1fa_10 e :=
  met_iff check_cd402b52b1fa_10 e
example : tests check_cd402b52b1fa_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a064eb450f5ecb
原文节选
第十四条（节选）　在本省注册登记的重型柴油车、重型燃气车应当按照规定配置远程排放管理车载终端，
行动与明示依据核对
-/
def check_77ad534b25e0_14 : Rule := ⟨"在本省注册登记的重型柴油车、重型燃气车", .reference, "按照规定", "配置远程排放管理车载终端"⟩
theorem rule_77ad534b25e0_14 (e : Evidence) :
    review check_77ad534b25e0_14 e = .met ↔ fulfilled check_77ad534b25e0_14 e :=
  met_iff check_77ad534b25e0_14 e
example : tests check_77ad534b25e0_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第二十二条（节选）　公墓建设应当严格控制规模。
办理程度核对
-/
def check_a5d48e7916ba_22 : Rule := ⟨"公墓建设", .quality, "严格", "控制规模"⟩
theorem rule_a5d48e7916ba_22 (e : Evidence) :
    review check_a5d48e7916ba_22 e = .met ↔ fulfilled check_a5d48e7916ba_22 e :=
  met_iff check_a5d48e7916ba_22 e
example : tests check_a5d48e7916ba_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第十条（节选）　设区的市、县（市、区）人民代表大会常务委员会有关工作机构和乡镇人民代表大会主席团应当主动参与民生实事候选项目征集工作，
办理程度核对
-/
def check_c7aa86c76a68_10 : Rule := ⟨"设区的市、县（市、区）人民代表大会常务委员会有关工作机构和乡镇人民代表大会主席团", .quality, "主动", "参与民生实事候选项目征集工作"⟩
theorem rule_c7aa86c76a68_10 (e : Evidence) :
    review check_c7aa86c76a68_10 e = .met ↔ fulfilled check_c7aa86c76a68_10 e :=
  met_iff check_c7aa86c76a68_10 e
example : tests check_c7aa86c76a68_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第八条（节选）　协会、商会应当依法依规开展活动，
行动合法性核对
-/
def check_e1daa62f07b2_8 : Rule := ⟨"协会、商会", .lawful, "依法依规", "开展活动"⟩
theorem rule_e1daa62f07b2_8 (e : Evidence) :
    review check_e1daa62f07b2_8 e = .met ↔ fulfilled check_e1daa62f07b2_8 e :=
  met_iff check_e1daa62f07b2_8 e
example : tests check_e1daa62f07b2_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第十二条（节选）　国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目，应当按照国家强制性评估的要求进行气候可行性论证。
行动与明示依据核对
-/
def check_97c2d006f5e4_12 : Rule := ⟨"国家重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目，", .reference, "按照国家强制性评估的要求", "进行气候可行性论证"⟩
theorem rule_97c2d006f5e4_12 (e : Evidence) :
    review check_97c2d006f5e4_12 e = .met ↔ fulfilled check_97c2d006f5e4_12 e :=
  met_iff check_97c2d006f5e4_12 e
example : tests check_97c2d006f5e4_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第十二条（节选）　以政府直接投资和投资补助、转贷、贷款贴息等方式建设的水土保持工程，负责实施的县级以上人民政府水行政主管部门应当按照国家和省有关技术标准组织验收，
行动与明示依据核对
-/
def check_db26658be02c_12 : Rule := ⟨"以政府直接投资和投资补助、转贷、贷款贴息等方式建设的水土保持工程，负责实施的县级以上人民政府水行政主管部门", .reference, "按照国家和省有关技术标准", "组织验收"⟩
theorem rule_db26658be02c_12 (e : Evidence) :
    review check_db26658be02c_12 e = .met ↔ fulfilled check_db26658be02c_12 e :=
  met_iff check_db26658be02c_12 e
example : tests check_db26658be02c_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第十六条（节选）　在二十五度以上的陡坡地，应当优先建设公益林；
行动优先性核对
-/
def check_db26658be02c_16 : Rule := ⟨"在二十五度以上的陡坡地，", .priority, "优先", "建设公益林"⟩
theorem rule_db26658be02c_16 (e : Evidence) :
    review check_db26658be02c_16 e = .met ↔ fulfilled check_db26658be02c_16 e :=
  met_iff check_db26658be02c_16 e
example : tests check_db26658be02c_16 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第二十四条（节选）　各类开发区、园区以及县级以上人民政府确定的其他区域，其管理机构应当依据详细规划统一编制水土保持方案报告书，
行动与明示依据核对
-/
def check_db26658be02c_24 : Rule := ⟨"各类开发区、园区以及县级以上人民政府确定的其他区域，其管理机构", .reference, "依据详细规划统一编制水土保持方案", "报告书"⟩
theorem rule_db26658be02c_24 (e : Evidence) :
    review check_db26658be02c_24 e = .met ↔ fulfilled check_db26658be02c_24 e :=
  met_iff check_db26658be02c_24 e
example : tests check_db26658be02c_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第二十八条（节选）　从事工程勘察、设计、施工、监理的单位和水土保持方案编制、水土保持监测的技术服务机构，应当严格执行水土保持法律、法规和国家有关技术标准，
办理程度核对
-/
def check_db26658be02c_28 : Rule := ⟨"从事工程勘察、设计、施工、监理的单位和水土保持方案编制、水土保持监测的技术服务机构，", .quality, "严格", "执行水土保持法律、法规和国家有关技术标准"⟩
theorem rule_db26658be02c_28 (e : Evidence) :
    review check_db26658be02c_28 e = .met ↔ fulfilled check_db26658be02c_28 e :=
  met_iff check_db26658be02c_28 e
example : tests check_db26658be02c_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文节选
第七条（节选）　洪水灾害频发河流、防洪重要城镇、大中型水库和水电站、大型水闸、重要引（退）水口应当按照水文站网建设规划要求设置水文测站。
行动与明示依据核对
-/
def check_611dfddf80fa_7 : Rule := ⟨"洪水灾害频发河流、防洪重要城镇、大中型水库和水电站、大型水闸、重要引（退）水口", .reference, "按照水文站网建设规划要求", "设置水文测站"⟩
theorem rule_611dfddf80fa_7 (e : Evidence) :
    review check_611dfddf80fa_7 e = .met ↔ fulfilled check_611dfddf80fa_7 e :=
  met_iff check_611dfddf80fa_7 e
example : tests check_611dfddf80fa_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第三十九条（节选）　水工程管理单位及其主管部门应当严格执行调度指令，
办理程度核对
-/
def check_0f4c5c2f849f_39 : Rule := ⟨"水工程管理单位及其主管部门", .quality, "严格", "执行调度指令"⟩
theorem rule_0f4c5c2f849f_39 (e : Evidence) :
    review check_0f4c5c2f849f_39 e = .met ↔ fulfilled check_0f4c5c2f849f_39 e :=
  met_iff check_0f4c5c2f849f_39 e
example : tests check_0f4c5c2f849f_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f11818fa41dd
原文节选
第三十四条（节选）　海域使用权终止的，海域使用权人应当依法办理注销登记。
行动合法性核对
-/
def check_9f30a973ea2c_34 : Rule := ⟨"海域使用权终止的，海域使用权人", .lawful, "依法", "办理注销登记"⟩
theorem rule_9f30a973ea2c_34 (e : Evidence) :
    review check_9f30a973ea2c_34 e = .met ↔ fulfilled check_9f30a973ea2c_34 e :=
  met_iff check_9f30a973ea2c_34 e
example : tests check_9f30a973ea2c_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第十三条（节选）　因公共利益需要，提前收回已确定给单位和个人使用的全民所有的水域、滩涂的，应当依法予以补偿。
行动合法性核对
-/
def check_1ff1733f35b3_13 : Rule := ⟨"因公共利益需要，提前收回已确定给单位和个人使用的全民所有的水域、滩涂的，", .lawful, "依法", "予以补偿"⟩
theorem rule_1ff1733f35b3_13 (e : Evidence) :
    review check_1ff1733f35b3_13 e = .met ↔ fulfilled check_1ff1733f35b3_13 e :=
  met_iff check_1ff1733f35b3_13 e
example : tests check_1ff1733f35b3_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省温州生态园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f1e0e109c5
原文节选
第十一条（节选）　省经济和信息化、发展改革、生态环境主管部门和其他有关部门应当按照职责采取措施，
行动与明示依据核对
-/
def check_6b589c75caf0_11 : Rule := ⟨"省经济和信息化、发展改革、生态环境主管部门和其他有关部门", .reference, "按照职责", "采取措施"⟩
theorem rule_6b589c75caf0_11 (e : Evidence) :
    review check_6b589c75caf0_11 e = .met ↔ fulfilled check_6b589c75caf0_11 e :=
  met_iff check_6b589c75caf0_11 e
example : tests check_6b589c75caf0_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第十四条（节选）　港口建设项目应当依法进行生态环境影响评价，
行动合法性核对
-/
def check_8c2858cb0fb8_14 : Rule := ⟨"港口建设项目", .lawful, "依法", "进行生态环境影响评价"⟩
theorem rule_8c2858cb0fb8_14 (e : Evidence) :
    review check_8c2858cb0fb8_14 e = .met ↔ fulfilled check_8c2858cb0fb8_14 e :=
  met_iff check_8c2858cb0fb8_14 e
example : tests check_8c2858cb0fb8_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第十八条（节选）　港口主管部门以及海事、海关等部门应当积极推进港口信息标准化建设，
办理程度核对
-/
def check_8c2858cb0fb8_18 : Rule := ⟨"港口主管部门以及海事、海关等部门", .quality, "积极", "推进港口信息标准化建设"⟩
theorem rule_8c2858cb0fb8_18 (e : Evidence) :
    review check_8c2858cb0fb8_18 e = .met ↔ fulfilled check_8c2858cb0fb8_18 e :=
  met_iff check_8c2858cb0fb8_18 e
example : tests check_8c2858cb0fb8_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第二十四条（节选）　建设单位应当按照湿地保护方案采取相应的保护措施。
行动与明示依据核对
-/
def check_bb778b941e24_24 : Rule := ⟨"建设单位", .reference, "按照湿地保护方案", "采取相应的保护措施"⟩
theorem rule_bb778b941e24_24 (e : Evidence) :
    review check_bb778b941e24_24 e = .met ↔ fulfilled check_bb778b941e24_24 e :=
  met_iff check_bb778b941e24_24 e
example : tests check_bb778b941e24_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第八条（节选）　编制矿产资源规划应当根据国民经济和社会发展规划以及当地的自然环境和资源条件进行科学论证。
行动与明示依据核对
-/
def check_92bb65534183_8 : Rule := ⟨"编制矿产资源规划", .reference, "根据国民经济和社会发展规划以及当地的自然环境和资源条件", "进行科学论证"⟩
theorem rule_92bb65534183_8 (e : Evidence) :
    review check_92bb65534183_8 e = .met ↔ fulfilled check_92bb65534183_8 e :=
  met_iff check_92bb65534183_8 e
example : tests check_92bb65534183_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第十八条（节选）　发展改革、经济和信息化、民政、财政、住房城乡建设、文化旅游、市场监督管理等部门，应当按照各自职责做好科普工作。
行动与明示依据核对
-/
def check_3d9c7892e2ec_18 : Rule := ⟨"发展改革、经济和信息化、民政、财政、住房城乡建设、文化旅游、市场监督管理等部门，", .reference, "按照各自职责", "做好科普工作"⟩
theorem rule_3d9c7892e2ec_18 (e : Evidence) :
    review check_3d9c7892e2ec_18 e = .met ↔ fulfilled check_3d9c7892e2ec_18 e :=
  met_iff check_3d9c7892e2ec_18 e
example : tests check_3d9c7892e2ec_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第四十五条（节选）　县级以上人民政府粮食行政主管部门和统计、市场监督管理等部门，应当按照各自职责对粮食生产、流通、消费环节和供需平衡情况进行统计调查。
行动与明示依据核对
-/
def check_eb63b04da706_45 : Rule := ⟨"县级以上人民政府粮食行政主管部门和统计、市场监督管理等部门，", .reference, "按照各自职责", "对粮食生产、流通、消费环节和供需平衡情况进行统计调查"⟩
theorem rule_eb63b04da706_45 (e : Evidence) :
    review check_eb63b04da706_45 e = .met ↔ fulfilled check_eb63b04da706_45 e :=
  met_iff check_eb63b04da706_45 e
example : tests check_eb63b04da706_45 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省绿色低碳转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064f170ea09b5
原文节选
第十一条（节选）　省经济和信息化、发展改革、生态环境主管部门和其他有关部门应当按照职责采取措施，
行动与明示依据核对
-/
def check_d7b78ac9e847_11 : Rule := ⟨"省经济和信息化、发展改革、生态环境主管部门和其他有关部门", .reference, "按照职责", "采取措施"⟩
theorem rule_d7b78ac9e847_11 (e : Evidence) :
    review check_d7b78ac9e847_11 e = .met ↔ fulfilled check_d7b78ac9e847_11 e :=
  met_iff check_d7b78ac9e847_11 e
example : tests check_d7b78ac9e847_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第四条（节选）　县级以上人民政府其他有关部门和航道沿线乡镇人民政府，应当按照各自职责做好航道管理的相关工作。
行动与明示依据核对
-/
def check_ca370df2a79b_4 : Rule := ⟨"县级以上人民政府其他有关部门和航道沿线乡镇人民政府，", .reference, "按照各自职责", "做好航道管理的相关工作"⟩
theorem rule_ca370df2a79b_4 (e : Evidence) :
    review check_ca370df2a79b_4 e = .met ↔ fulfilled check_ca370df2a79b_4 e :=
  met_iff check_ca370df2a79b_4 e
example : tests check_ca370df2a79b_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第三十二条（节选）　电信运营商应当依法配备和使用经检定合格的电话计时计费装置。
行动合法性核对
-/
def check_1bc26374fed5_32 : Rule := ⟨"电信运营商", .lawful, "依法", "配备和使用经检定合格的电话计时计费装置"⟩
theorem rule_1bc26374fed5_32 (e : Evidence) :
    review check_1bc26374fed5_32 e = .met ↔ fulfilled check_1bc26374fed5_32 e :=
  met_iff check_1bc26374fed5_32 e
example : tests check_1bc26374fed5_32 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第十一条（节选）　铁路运输企业以及从事铁路建设、设备制造维修等活动的单位，应当依法承担安全生产主体责任，
行动合法性核对
-/
def check_e87d283d2616_11 : Rule := ⟨"铁路运输企业以及从事铁路建设、设备制造维修等活动的单位，", .lawful, "依法", "承担安全生产主体责任"⟩
theorem rule_e87d283d2616_11 (e : Evidence) :
    review check_e87d283d2616_11 e = .met ↔ fulfilled check_e87d283d2616_11 e :=
  met_iff check_e87d283d2616_11 e
example : tests check_e87d283d2616_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第十五条（节选）　铁路线路规划控制线范围内应当严格控制新建、改建、扩建建筑物、构筑物。
办理程度核对
-/
def check_e87d283d2616_15 : Rule := ⟨"铁路线路规划控制线范围内", .quality, "严格", "控制新建、改建、扩建建筑物、构筑物"⟩
theorem rule_e87d283d2616_15 (e : Evidence) :
    review check_e87d283d2616_15 e = .met ↔ fulfilled check_e87d283d2616_15 e :=
  met_iff check_e87d283d2616_15 e
example : tests check_e87d283d2616_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第二十条（节选）　铁路线路两侧应当依照《铁路安全管理条例》规定设立铁路线路安全保护区。
行动与明示依据核对
-/
def check_e87d283d2616_20 : Rule := ⟨"铁路线路两侧", .reference, "依照《铁路安全管理条例》规定", "设立铁路线路安全保护区"⟩
theorem rule_e87d283d2616_20 (e : Evidence) :
    review check_e87d283d2616_20 e = .met ↔ fulfilled check_e87d283d2616_20 e :=
  met_iff check_e87d283d2616_20 e
example : tests check_e87d283d2616_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第十条（节选）　公民、法人和其他组织应当依法履行防汛防台抗旱义务，
行动合法性核对
-/
def check_95084866da84_10 : Rule := ⟨"公民、法人和其他组织", .lawful, "依法", "履行防汛防台抗旱义务"⟩
theorem rule_95084866da84_10 (e : Evidence) :
    review check_95084866da84_10 e = .met ↔ fulfilled check_95084866da84_10 e :=
  met_iff check_95084866da84_10 e
example : tests check_95084866da84_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第二十二条（节选）　新建乡村公共设施、统一建设的村民住宅、地震重点监视防御区内的村民住宅，应当按照抗震设防要求进行设计和施工。
行动与明示依据核对
-/
def check_3c5f1e60fb23_22 : Rule := ⟨"新建乡村公共设施、统一建设的村民住宅、地震重点监视防御区内的村民住宅，", .reference, "按照抗震设防要求", "进行设计和施工"⟩
theorem rule_3c5f1e60fb23_22 (e : Evidence) :
    review check_3c5f1e60fb23_22 e = .met ↔ fulfilled check_3c5f1e60fb23_22 e :=
  met_iff check_3c5f1e60fb23_22 e
example : tests check_3c5f1e60fb23_22 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第十四条（节选）　人民法院审理涉及家庭暴力的婚姻案件，对受害人请求损害赔偿的，应当依法予以支持；
行动合法性核对
-/
def check_87c4c658a4ee_14 : Rule := ⟨"人民法院审理涉及家庭暴力的婚姻案件，对受害人请求损害赔偿的，", .lawful, "依法", "予以支持"⟩
theorem rule_87c4c658a4ee_14 (e : Evidence) :
    review check_87c4c658a4ee_14 e = .met ↔ fulfilled check_87c4c658a4ee_14 e :=
  met_iff check_87c4c658a4ee_14 e
example : tests check_87c4c658a4ee_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第二十五条（节选）　饮用水水源地保洁责任单位应当按照责任范围和保洁要求做好保洁工作。
行动与明示依据核对
-/
def check_438db5583ffe_25 : Rule := ⟨"饮用水水源地保洁责任单位", .reference, "按照责任范围和保洁要求", "做好保洁工作"⟩
theorem rule_438db5583ffe_25 (e : Evidence) :
    review check_438db5583ffe_25 e = .met ↔ fulfilled check_438db5583ffe_25 e :=
  met_iff check_438db5583ffe_25 e
example : tests check_438db5583ffe_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
