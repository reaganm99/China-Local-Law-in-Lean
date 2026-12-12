import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《广州国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd8313ad26930
原文节选
第四条（节选）　仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构应当依照《中华人民共和国仲裁法》及相关法律、法规的规定规范运作，
行动与明示依据核对
-/
def check_30f6a0731878_4 : Rule := ⟨"仲裁机构以及境内外仲裁机构在本市设立的分支机构、业务机构", .reference, "依照《中华人民共和国仲裁法》及相关法律、法规的规定", "规范运作"⟩
theorem rule_30f6a0731878_4 (e : Evidence) :
    review check_30f6a0731878_4 e = .met ↔ fulfilled check_30f6a0731878_4 e :=
  met_iff check_30f6a0731878_4 e
example : tests check_30f6a0731878_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第三十四条（节选）　市、区人民政府各部门应当按照有关规定将政务服务事项纳入政务服务大厅管理。
行动与明示依据核对
-/
def check_0b518ae15e59_34 : Rule := ⟨"市、区人民政府各部门", .reference, "按照有关规定", "将政务服务事项纳入政务服务大厅管理"⟩
theorem rule_0b518ae15e59_34 (e : Evidence) :
    review check_0b518ae15e59_34 e = .met ↔ fulfilled check_0b518ae15e59_34 e :=
  met_iff check_0b518ae15e59_34 e
example : tests check_0b518ae15e59_34 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第五十六条（节选）　市、区人民政府及其相关部门应当充分运用现代科技手段，
办理程度核对
-/
def check_0b518ae15e59_56 : Rule := ⟨"市、区人民政府及其相关部门", .quality, "充分", "运用现代科技手段"⟩
theorem rule_0b518ae15e59_56 (e : Evidence) :
    review check_0b518ae15e59_56 e = .met ↔ fulfilled check_0b518ae15e59_56 e :=
  met_iff check_0b518ae15e59_56 e
example : tests check_0b518ae15e59_56 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第九条（节选）　交通运输、港务等部门应当按照职责分工推动有条件的交通站场、码头、公交站场、高速公路服务区、公园、体育场馆、商业中心等建设地面配套基础设施。
行动与明示依据核对
-/
def check_565ba11932a5_9 : Rule := ⟨"交通运输、港务等部门", .reference, "按照职责分工", "推动有条件的交通站场、码头、公交站场、高速公路服务区、公园、体育场馆、商业中心等建设地面配套基础设施"⟩
theorem rule_565ba11932a5_9 (e : Evidence) :
    review check_565ba11932a5_9 e = .met ↔ fulfilled check_565ba11932a5_9 e :=
  met_iff check_565ba11932a5_9 e
example : tests check_565ba11932a5_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第八条（节选）　市、区人民政府行政管理部门和承担行政管理职能的组织应当依法编制权责清单，
行动合法性核对
-/
def check_d6ee9170b8fc_8 : Rule := ⟨"市、区人民政府行政管理部门和承担行政管理职能的组织", .lawful, "依法", "编制权责清单"⟩
theorem rule_d6ee9170b8fc_8 (e : Evidence) :
    review check_d6ee9170b8fc_8 e = .met ↔ fulfilled check_d6ee9170b8fc_8 e :=
  met_iff check_d6ee9170b8fc_8 e
example : tests check_d6ee9170b8fc_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第三十八条（节选）　行政执法主体应当严格遵守法律、法规、规章规定的行政执法办理期限，
办理程度核对
-/
def check_d6ee9170b8fc_38 : Rule := ⟨"行政执法主体", .quality, "严格", "遵守法律、法规、规章规定的行政执法办理期限"⟩
theorem rule_d6ee9170b8fc_38 (e : Evidence) :
    review check_d6ee9170b8fc_38 e = .met ↔ fulfilled check_d6ee9170b8fc_38 e :=
  met_iff check_d6ee9170b8fc_38 e
example : tests check_d6ee9170b8fc_38 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第四十九条（节选）　对于督察发现的问题，各级人民政府及其行政管理部门应当按照要求落实整改并及时报告整改情况。
行动与明示依据核对
-/
def check_d6ee9170b8fc_49 : Rule := ⟨"对于督察发现的问题，各级人民政府及其行政管理部门", .reference, "按照要求", "落实整改并及时报告整改情况"⟩
theorem rule_d6ee9170b8fc_49 (e : Evidence) :
    review check_d6ee9170b8fc_49 e = .met ↔ fulfilled check_d6ee9170b8fc_49 e :=
  met_iff check_d6ee9170b8fc_49 e
example : tests check_d6ee9170b8fc_49 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851fdde11b4
原文节选
第二十九条（节选）　市、区人民政府各行政管理部门、企事业单位和社会团体应当按照要求提供相关数据。
行动与明示依据核对
-/
def check_ee33a9bef93f_29 : Rule := ⟨"市、区人民政府各行政管理部门、企事业单位和社会团体", .reference, "按照要求", "提供相关数据"⟩
theorem rule_ee33a9bef93f_29 (e : Evidence) :
    review check_ee33a9bef93f_29 e = .met ↔ fulfilled check_ee33a9bef93f_29 e :=
  met_iff check_ee33a9bef93f_29 e
example : tests check_ee33a9bef93f_29 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第十六条（节选）　劳动者与用人单位应当依法开展集体协商。
行动合法性核对
-/
def check_a711f98c7327_16 : Rule := ⟨"劳动者与用人单位", .lawful, "依法", "开展集体协商"⟩
theorem rule_a711f98c7327_16 (e : Evidence) :
    review check_a711f98c7327_16 e = .met ↔ fulfilled check_a711f98c7327_16 e :=
  met_iff check_a711f98c7327_16 e
example : tests check_a711f98c7327_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第四条（节选）　南沙新区应当按照以人为本、高端发展、改革创新的原则进行建设和发展，
行动与明示依据核对
-/
def check_2779f59e98d6_4 : Rule := ⟨"南沙新区", .reference, "按照以人为本、高端发展、改革创新的原则", "进行建设和发展"⟩
theorem rule_2779f59e98d6_4 (e : Evidence) :
    review check_2779f59e98d6_4 e = .met ↔ fulfilled check_2779f59e98d6_4 e :=
  met_iff check_2779f59e98d6_4 e
example : tests check_2779f59e98d6_4 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第十四条（节选）　历史文化名镇、历史文化名村、历史文化街区、历史风貌区和传统村落核心保护范围内，应当合理控制人口密度和商业地产开发比例，
办理程度核对
-/
def check_f9130055c8cc_14 : Rule := ⟨"历史文化名镇、历史文化名村、历史文化街区、历史风貌区和传统村落核心保护范围内，", .quality, "合理", "控制人口密度和商业地产开发比例"⟩
theorem rule_f9130055c8cc_14 (e : Evidence) :
    review check_f9130055c8cc_14 e = .met ↔ fulfilled check_f9130055c8cc_14 e :=
  met_iff check_f9130055c8cc_14 e
example : tests check_f9130055c8cc_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第十条（节选）　国家机关、群团组织、事业单位、国有企业应当严格执行相关公务活动的用餐管理规定，
办理程度核对
-/
def check_dda2d2695802_10 : Rule := ⟨"国家机关、群团组织、事业单位、国有企业", .quality, "严格", "执行相关公务活动的用餐管理规定"⟩
theorem rule_dda2d2695802_10 (e : Evidence) :
    review check_dda2d2695802_10 e = .met ↔ fulfilled check_dda2d2695802_10 e :=
  met_iff check_dda2d2695802_10 e
example : tests check_dda2d2695802_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第三十五条（节选）　涉及海岸带地区的国土空间规划应当严格落实海岸建筑退缩线管控措施。
办理程度核对
-/
def check_394abda6a156_35 : Rule := ⟨"涉及海岸带地区的国土空间规划", .quality, "严格", "落实海岸建筑退缩线管控措施"⟩
theorem rule_394abda6a156_35 (e : Evidence) :
    review check_394abda6a156_35 e = .met ↔ fulfilled check_394abda6a156_35 e :=
  met_iff check_394abda6a156_35 e
example : tests check_394abda6a156_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第三十一条（节选）　市人民政府应当积极推动粤港澳大湾区轨道交通的互联互通，
办理程度核对
-/
def check_bd6d64d17615_31 : Rule := ⟨"市人民政府", .quality, "积极", "推动粤港澳大湾区轨道交通的互联互通"⟩
theorem rule_bd6d64d17615_31 (e : Evidence) :
    review check_bd6d64d17615_31 e = .met ↔ fulfilled check_bd6d64d17615_31 e :=
  met_iff check_bd6d64d17615_31 e
example : tests check_bd6d64d17615_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第二十七条（节选）　施工总承包单位和分包单位应当依法设立工人工资支付专用账户，
行动合法性核对
-/
def check_139a36455d9b_27 : Rule := ⟨"施工总承包单位和分包单位", .lawful, "依法", "设立工人工资支付专用账户"⟩
theorem rule_139a36455d9b_27 (e : Evidence) :
    review check_139a36455d9b_27 e = .met ↔ fulfilled check_139a36455d9b_27 e :=
  met_iff check_139a36455d9b_27 e
example : tests check_139a36455d9b_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第三十七条（节选）　排放单位和个人、施工单位、运输单位、消纳场经营单位、综合利用项目经营单位应当按照要求使用联单。
行动与明示依据核对
-/
def check_a50098e4f01b_37 : Rule := ⟨"排放单位和个人、施工单位、运输单位、消纳场经营单位、综合利用项目经营单位", .reference, "按照要求", "使用联单"⟩
theorem rule_a50098e4f01b_37 (e : Evidence) :
    review check_a50098e4f01b_37 e = .met ↔ fulfilled check_a50098e4f01b_37 e :=
  met_iff check_a50098e4f01b_37 e
example : tests check_a50098e4f01b_37 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第四条（节选）　本市广播、电视、报纸、期刊等媒体以及社区公共宣传栏应当积极开展多种形式的吸烟和被动吸烟有害健康的宣传教育活动，
办理程度核对
-/
def check_6da637f67460_4 : Rule := ⟨"本市广播、电视、报纸、期刊等媒体以及社区公共宣传栏", .quality, "积极", "开展多种形式的吸烟和被动吸烟有害健康的宣传教育活动"⟩
theorem rule_6da637f67460_4 (e : Evidence) :
    review check_6da637f67460_4 e = .met ↔ fulfilled check_6da637f67460_4 e :=
  met_iff check_6da637f67460_4 e
example : tests check_6da637f67460_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第十条（节选）　缴纳增值税、消费税的单位和个人，应当按国家、省的有关规定缴纳教育费附加和地方教育附加。
行动与明示依据核对
-/
def check_82e2f0530a7e_10 : Rule := ⟨"缴纳增值税、消费税的单位和个人，", .reference, "按国家、省的有关规定", "缴纳教育费附加和地方教育附加"⟩
theorem rule_82e2f0530a7e_10 (e : Evidence) :
    review check_82e2f0530a7e_10 e = .met ↔ fulfilled check_82e2f0530a7e_10 e :=
  met_iff check_82e2f0530a7e_10 e
example : tests check_82e2f0530a7e_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e8422760265
原文节选
第六条（节选）　市发展改革、科技、政务服务数据管理、市场监管、统计等部门应当按照职责分工做好数字经济发展相关工作。
行动与明示依据核对
-/
def check_7fd2a85a6232_6 : Rule := ⟨"市发展改革、科技、政务服务数据管理、市场监管、统计等部门", .reference, "按照职责分工", "做好数字经济发展相关工作"⟩
theorem rule_7fd2a85a6232_6 (e : Evidence) :
    review check_7fd2a85a6232_6 e = .met ↔ fulfilled check_7fd2a85a6232_6 e :=
  met_iff check_7fd2a85a6232_6 e
example : tests check_7fd2a85a6232_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第二十一条（节选）　旅游发展规划应当充分发挥区域经贸旅游业合作发展的综合优势，
办理程度核对
-/
def check_f7b9a5611aae_21 : Rule := ⟨"旅游发展规划", .quality, "充分", "发挥区域经贸旅游业合作发展的综合优势"⟩
theorem rule_f7b9a5611aae_21 (e : Evidence) :
    review check_f7b9a5611aae_21 e = .met ↔ fulfilled check_f7b9a5611aae_21 e :=
  met_iff check_f7b9a5611aae_21 e
example : tests check_f7b9a5611aae_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第四十条（节选）　达到国家标准、行业标准和地方标准并取得服务质量资质等级证书的旅游经营者，应当按照相应的标准提供服务。
行动与明示依据核对
-/
def check_f7b9a5611aae_40 : Rule := ⟨"达到国家标准、行业标准和地方标准并取得服务质量资质等级证书的旅游经营者，", .reference, "按照相应的标准", "提供服务"⟩
theorem rule_f7b9a5611aae_40 (e : Evidence) :
    review check_f7b9a5611aae_40 e = .met ↔ fulfilled check_f7b9a5611aae_40 e :=
  met_iff check_f7b9a5611aae_40 e
example : tests check_f7b9a5611aae_40 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第五十五条（节选）　旅游区（点）应当根据国家标准设置供水、供电、通讯、停车场、公共卫生间、垃圾收集装置等旅游配套服务设施和环境保护配套设施。
行动与明示依据核对
-/
def check_f7b9a5611aae_55 : Rule := ⟨"旅游区（点）", .reference, "根据国家标准", "设置供水、供电、通讯、停车场、公共卫生间、垃圾收集装置等旅游配套服务设施和环境保护配套设施"⟩
theorem rule_f7b9a5611aae_55 (e : Evidence) :
    review check_f7b9a5611aae_55 e = .met ↔ fulfilled check_f7b9a5611aae_55 e :=
  met_iff check_f7b9a5611aae_55 e
example : tests check_f7b9a5611aae_55 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第三十六条（节选）　新建、改建、扩建学校的教学和生活设施，建设单位应当按照国家无障碍设施工程建设标准建设无障碍设施，
行动与明示依据核对
-/
def check_d166b0c88325_36 : Rule := ⟨"新建、改建、扩建学校的教学和生活设施，建设单位", .reference, "按照国家无障碍设施工程建设标准", "建设无障碍设施"⟩
theorem rule_d166b0c88325_36 (e : Evidence) :
    review check_d166b0c88325_36 e = .met ↔ fulfilled check_d166b0c88325_36 e :=
  met_iff check_d166b0c88325_36 e
example : tests check_d166b0c88325_36 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市残疾人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b95c8a377acf
原文节选
第四十五条（节选）　对符合法律援助条件的残疾人，本市法律援助机构应当优先给予法律援助，
行动优先性核对
-/
def check_44d37c6babfb_45 : Rule := ⟨"对符合法律援助条件的残疾人，本市法律援助机构", .priority, "优先", "给予法律援助"⟩
theorem rule_44d37c6babfb_45 (e : Evidence) :
    review check_44d37c6babfb_45 e = .met ↔ fulfilled check_44d37c6babfb_45 e :=
  met_iff check_44d37c6babfb_45 e
example : tests check_44d37c6babfb_45 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第四十三条（节选）　流溪河流域水资源应当优先满足居民生活用水，
行动优先性核对
-/
def check_d74ff28c1361_43 : Rule := ⟨"流溪河流域水资源", .priority, "优先", "满足居民生活用水"⟩
theorem rule_d74ff28c1361_43 (e : Evidence) :
    review check_d74ff28c1361_43 e = .met ↔ fulfilled check_d74ff28c1361_43 e :=
  met_iff check_d74ff28c1361_43 e
example : tests check_d74ff28c1361_43 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第三十四条（节选）　湿地生态补水应当充分利用雨水、再生水。
办理程度核对
-/
def check_67d15eb20b3b_34 : Rule := ⟨"湿地生态补水", .quality, "充分", "利用雨水、再生水"⟩
theorem rule_67d15eb20b3b_34 (e : Evidence) :
    review check_67d15eb20b3b_34 e = .met ↔ fulfilled check_67d15eb20b3b_34 e :=
  met_iff check_67d15eb20b3b_34 e
example : tests check_67d15eb20b3b_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b978ff867bba
原文节选
第四十四条（节选）　海珠湿地应当严格落实土地用途管制要求，
办理程度核对
-/
def check_67d15eb20b3b_44 : Rule := ⟨"海珠湿地", .quality, "严格", "落实土地用途管制要求"⟩
theorem rule_67d15eb20b3b_44 (e : Evidence) :
    review check_67d15eb20b3b_44 e = .met ↔ fulfilled check_67d15eb20b3b_44 e :=
  met_iff check_67d15eb20b3b_44 e
example : tests check_67d15eb20b3b_44 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第二十四条（节选）　市残疾人联合会应当依法组织有关销售机构，
行动合法性核对
-/
def check_670724c0a563_24 : Rule := ⟨"市残疾人联合会", .lawful, "依法", "组织有关销售机构"⟩
theorem rule_670724c0a563_24 (e : Evidence) :
    review check_670724c0a563_24 e = .met ↔ fulfilled check_670724c0a563_24 e :=
  met_iff check_670724c0a563_24 e
example : tests check_670724c0a563_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第七条（节选）　餐饮场所应当按照规定使用燃气、电、太阳能等清洁能源，
行动与明示依据核对
-/
def check_daa0d0b27457_7 : Rule := ⟨"餐饮场所", .reference, "按照规定", "使用燃气、电、太阳能等清洁能源"⟩
theorem rule_daa0d0b27457_7 (e : Evidence) :
    review check_daa0d0b27457_7 e = .met ↔ fulfilled check_daa0d0b27457_7 e :=
  met_iff check_daa0d0b27457_7 e
example : tests check_daa0d0b27457_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第九条（节选）　美食街区应当根据管理要求建设专门的油烟、污水集中处理设施。
行动与明示依据核对
-/
def check_daa0d0b27457_9 : Rule := ⟨"美食街区", .reference, "根据管理要求", "建设专门的油烟、污水集中处理设施"⟩
theorem rule_daa0d0b27457_9 (e : Evidence) :
    review check_daa0d0b27457_9 e = .met ↔ fulfilled check_daa0d0b27457_9 e :=
  met_iff check_daa0d0b27457_9 e
example : tests check_daa0d0b27457_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第六条（节选）　各级河长湖长应当按照规定履行饮用水水源污染防治工作相关职责。
行动与明示依据核对
-/
def check_3f6dbab5c7fe_6 : Rule := ⟨"各级河长湖长", .reference, "按照规定", "履行饮用水水源污染防治工作相关职责"⟩
theorem rule_3f6dbab5c7fe_6 (e : Evidence) :
    review check_3f6dbab5c7fe_6 e = .met ↔ fulfilled check_3f6dbab5c7fe_6 e :=
  met_iff check_3f6dbab5c7fe_6 e
example : tests check_3f6dbab5c7fe_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
