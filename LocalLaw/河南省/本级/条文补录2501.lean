import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第九条（节选）　自贸试验区应当依法完善统计工作体系和监测制度。
行动合法性核对
-/
def check_47349151b751_9 : Rule := ⟨"自贸试验区", .lawful, "依法", "完善统计工作体系和监测制度"⟩
theorem rule_47349151b751_9 (e : Evidence) :
    review check_47349151b751_9 e = .met ↔ fulfilled check_47349151b751_9 e :=
  met_iff check_47349151b751_9 e
example : tests check_47349151b751_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第十七条（节选）　自贸试验区应当全面开展证照分离改革，
办理程度核对
-/
def check_47349151b751_17 : Rule := ⟨"自贸试验区", .quality, "全面", "开展证照分离改革"⟩
theorem rule_47349151b751_17 (e : Evidence) :
    review check_47349151b751_17 e = .met ↔ fulfilled check_47349151b751_17 e :=
  met_iff check_47349151b751_17 e
example : tests check_47349151b751_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第十一条（节选）　国家金融管理部门派驻河南管理机构、地方金融管理部门应当按照国家要求推进普惠金融发展，
行动与明示依据核对
-/
def check_5c94361fb9ef_11 : Rule := ⟨"国家金融管理部门派驻河南管理机构、地方金融管理部门", .reference, "按照国家要求", "推进普惠金融发展"⟩
theorem rule_5c94361fb9ef_11 (e : Evidence) :
    review check_5c94361fb9ef_11 e = .met ↔ fulfilled check_5c94361fb9ef_11 e :=
  met_iff check_5c94361fb9ef_11 e
example : tests check_5c94361fb9ef_11 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第七条（节选）　云台山景区管理委员会应当按照国家规定参与编制景区总体规划和详细规划，
行动与明示依据核对
-/
def check_9d14d090eaf7_7 : Rule := ⟨"云台山景区管理委员会", .reference, "按照国家规定", "参与编制景区总体规划和详细规划"⟩
theorem rule_9d14d090eaf7_7 (e : Evidence) :
    review check_9d14d090eaf7_7 e = .met ↔ fulfilled check_9d14d090eaf7_7 e :=
  met_iff check_9d14d090eaf7_7 e
example : tests check_9d14d090eaf7_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第二十六条（节选）　生产者应当严格执行产品出厂检验制度。
办理程度核对
-/
def check_b58a1ca4ad30_26 : Rule := ⟨"生产者", .quality, "严格", "执行产品出厂检验制度"⟩
theorem rule_b58a1ca4ad30_26 (e : Evidence) :
    review check_b58a1ca4ad30_26 e = .met ↔ fulfilled check_b58a1ca4ad30_26 e :=
  met_iff check_b58a1ca4ad30_26 e
example : tests check_b58a1ca4ad30_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第五十条（节选）　省人大常委会任命的地方国家机关工作人员，应当严格遵守宪法、法律和法规，
办理程度核对
-/
def check_a3d9d05d8c08_50 : Rule := ⟨"省人大常委会任命的地方国家机关工作人员，", .quality, "严格", "遵守宪法、法律和法规"⟩
theorem rule_a3d9d05d8c08_50 (e : Evidence) :
    review check_a3d9d05d8c08_50 e = .met ↔ fulfilled check_a3d9d05d8c08_50 e :=
  met_iff check_a3d9d05d8c08_50 e
example : tests check_a3d9d05d8c08_50 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0164d44e9d030788
原文节选
第十六条（节选）　常委会组成人员在外事活动中，应当严格遵守外事纪律，
办理程度核对
-/
def check_f5dfc67c0671_16 : Rule := ⟨"常委会组成人员在外事活动中，", .quality, "严格", "遵守外事纪律"⟩
theorem rule_f5dfc67c0671_16 (e : Evidence) :
    review check_f5dfc67c0671_16 e = .met ↔ fulfilled check_f5dfc67c0671_16 e :=
  met_iff check_f5dfc67c0671_16 e
example : tests check_f5dfc67c0671_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第六条（节选）　省人大常委会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_eeb93629a5ec_6 : Rule := ⟨"省人大常委会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_eeb93629a5ec_6 (e : Evidence) :
    review check_eeb93629a5ec_6 e = .met ↔ fulfilled check_eeb93629a5ec_6 e :=
  met_iff check_eeb93629a5ec_6 e
example : tests check_eeb93629a5ec_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第二十三条（节选）　省人民代表大会举行会议，应当合理安排会期和会议日程，
办理程度核对
-/
def check_f58f26040028_23 : Rule := ⟨"省人民代表大会举行会议，", .quality, "合理", "安排会期和会议日程"⟩
theorem rule_f58f26040028_23 (e : Evidence) :
    review check_f58f26040028_23 e = .met ↔ fulfilled check_f58f26040028_23 e :=
  met_iff check_f58f26040028_23 e
example : tests check_f58f26040028_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第四十条（节选）　价格监督检查机构及其价格检查人员违法行使职权、泄露当事人商业秘密，给当事人合法权益造成损害的，应当依法予以赔偿。
行动合法性核对
-/
def check_36cc2c82e290_40 : Rule := ⟨"价格监督检查机构及其价格检查人员违法行使职权、泄露当事人商业秘密，给当事人合法权益造成损害的，", .lawful, "依法", "予以赔偿"⟩
theorem rule_36cc2c82e290_40 (e : Evidence) :
    review check_36cc2c82e290_40 e = .met ↔ fulfilled check_36cc2c82e290_40 e :=
  met_iff check_36cc2c82e290_40 e
example : tests check_36cc2c82e290_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第三十九条（节选）　住房公积金管理中心及其负责人应当依法接受审计监督。
行动合法性核对
-/
def check_df76a975640b_39 : Rule := ⟨"住房公积金管理中心及其负责人", .lawful, "依法", "接受审计监督"⟩
theorem rule_df76a975640b_39 (e : Evidence) :
    review check_df76a975640b_39 e = .met ↔ fulfilled check_df76a975640b_39 e :=
  met_iff check_df76a975640b_39 e
example : tests check_df76a975640b_39 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第二十八条（节选）　在国家政策许可范围内，产业集聚区内的高新技术企业的研究开发活动和生产经营所需土地应当优先安排审批。
行动优先性核对
-/
def check_5e5278600723_28 : Rule := ⟨"在国家政策许可范围内，产业集聚区内的高新技术企业的研究开发活动和生产经营所需土地", .priority, "优先", "安排审批"⟩
theorem rule_5e5278600723_28 (e : Evidence) :
    review check_5e5278600723_28 e = .met ↔ fulfilled check_5e5278600723_28 e :=
  met_iff check_5e5278600723_28 e
example : tests check_5e5278600723_28 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第四十一条（节选）　专项资金的使用和管理应当严格执行有关法律、法规和规章的规定，
办理程度核对
-/
def check_5e5278600723_41 : Rule := ⟨"专项资金的使用和管理", .quality, "严格", "执行有关法律、法规和规章的规定"⟩
theorem rule_5e5278600723_41 (e : Evidence) :
    review check_5e5278600723_41 e = .met ↔ fulfilled check_5e5278600723_41 e :=
  met_iff check_5e5278600723_41 e
example : tests check_5e5278600723_41 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第二十八条（节选）　已经建成的专用网络，应当按照规划和标准进行调整，
行动与明示依据核对
-/
def check_87e005b3f4a7_28 : Rule := ⟨"已经建成的专用网络，", .reference, "按照规划和标准", "进行调整"⟩
theorem rule_87e005b3f4a7_28 (e : Evidence) :
    review check_87e005b3f4a7_28 e = .met ↔ fulfilled check_87e005b3f4a7_28 e :=
  met_iff check_87e005b3f4a7_28 e
example : tests check_87e005b3f4a7_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0dfe41389b
原文节选
第十六条（节选）　施工单位必须按设计要求保证公路施工质量；
行动与明示依据核对
-/
def check_23b4da955db5_16 : Rule := ⟨"施工单位", .reference, "按设计要求", "保证公路施工质量"⟩
theorem rule_23b4da955db5_16 (e : Evidence) :
    review check_23b4da955db5_16 e = .met ↔ fulfilled check_23b4da955db5_16 e :=
  met_iff check_23b4da955db5_16 e
example : tests check_23b4da955db5_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第二十六条（节选）　从事居家社区养老服务的组织，应当依法办理登记手续，
行动合法性核对
-/
def check_6c7ad6bbc85f_26 : Rule := ⟨"从事居家社区养老服务的组织，", .lawful, "依法", "办理登记手续"⟩
theorem rule_6c7ad6bbc85f_26 (e : Evidence) :
    review check_6c7ad6bbc85f_26 e = .met ↔ fulfilled check_6c7ad6bbc85f_26 e :=
  met_iff check_6c7ad6bbc85f_26 e
example : tests check_6c7ad6bbc85f_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第二十一条（节选）　已建成的码头工程和水上服务区应当逐步设置岸基供电设施。
办理程度核对
-/
def check_35f68b6191dd_21 : Rule := ⟨"已建成的码头工程和水上服务区", .quality, "逐步", "设置岸基供电设施"⟩
theorem rule_35f68b6191dd_21 (e : Evidence) :
    review check_35f68b6191dd_21 e = .met ↔ fulfilled check_35f68b6191dd_21 e :=
  met_iff check_35f68b6191dd_21 e
example : tests check_35f68b6191dd_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第五十七条（节选）　依照法律、行政法规的规定，需要经其他有关部门审批的，还应当依法办理有关审批手续。
行动合法性核对
-/
def check_35f68b6191dd_57 : Rule := ⟨"依照法律、行政法规的规定，需要经其他有关部门审批的，还", .lawful, "依法", "办理有关审批手续"⟩
theorem rule_35f68b6191dd_57 (e : Evidence) :
    review check_35f68b6191dd_57 e = .met ↔ fulfilled check_35f68b6191dd_57 e :=
  met_iff check_35f68b6191dd_57 e
example : tests check_35f68b6191dd_57 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第十三条（节选）　农村公路应当按照国家有关标准设置交通标志、标线、防护等安全设施。
行动与明示依据核对
-/
def check_9104310cc12f_13 : Rule := ⟨"农村公路", .reference, "按照国家有关标准", "设置交通标志、标线、防护等安全设施"⟩
theorem rule_9104310cc12f_13 (e : Evidence) :
    review check_9104310cc12f_13 e = .met ↔ fulfilled check_9104310cc12f_13 e :=
  met_iff check_9104310cc12f_13 e
example : tests check_9104310cc12f_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第十五条（节选）　农民专业合作社应当依法制定章程，
行动合法性核对
-/
def check_7d6005b5c16f_15 : Rule := ⟨"农民专业合作社", .lawful, "依法", "制定章程"⟩
theorem rule_7d6005b5c16f_15 (e : Evidence) :
    review check_7d6005b5c16f_15 e = .met ↔ fulfilled check_7d6005b5c16f_15 e :=
  met_iff check_7d6005b5c16f_15 e
example : tests check_7d6005b5c16f_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省各级人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0d9aca388b
原文节选
第十条（节选）　代表应当积极参加集中视察，
办理程度核对
-/
def check_79487aff9e8d_10 : Rule := ⟨"代表", .quality, "积极", "参加集中视察"⟩
theorem rule_79487aff9e8d_10 (e : Evidence) :
    review check_79487aff9e8d_10 e = .met ↔ fulfilled check_79487aff9e8d_10 e :=
  met_iff check_79487aff9e8d_10 e
example : tests check_79487aff9e8d_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第四十条（节选）　商品生产者、销售者应当严格执行国家限制产品过度包装的强制性规定，
办理程度核对
-/
def check_044d9136fc0b_40 : Rule := ⟨"商品生产者、销售者", .quality, "严格", "执行国家限制产品过度包装的强制性规定"⟩
theorem rule_044d9136fc0b_40 (e : Evidence) :
    review check_044d9136fc0b_40 e = .met ↔ fulfilled check_044d9136fc0b_40 e :=
  met_iff check_044d9136fc0b_40 e
example : tests check_044d9136fc0b_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第十六条（节选）　各类涉及土地利用的规划和可能造成土壤污染的建设项目，应当依法进行生态环境影响评价。
行动合法性核对
-/
def check_e299141fd178_16 : Rule := ⟨"各类涉及土地利用的规划和可能造成土壤污染的建设项目，", .lawful, "依法", "进行生态环境影响评价"⟩
theorem rule_e299141fd178_16 (e : Evidence) :
    review check_e299141fd178_16 e = .met ↔ fulfilled check_e299141fd178_16 e :=
  met_iff check_e299141fd178_16 e
example : tests check_e299141fd178_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第二十条（节选）　生态环境主管部门、县级以上人民政府自然资源主管部门应当依法加强对矿产资源开发区域土壤污染防治的监督管理，
行动合法性核对
-/
def check_e299141fd178_20 : Rule := ⟨"生态环境主管部门、县级以上人民政府自然资源主管部门", .lawful, "依法", "加强对矿产资源开发区域土壤污染防治的监督管理"⟩
theorem rule_e299141fd178_20 (e : Evidence) :
    review check_e299141fd178_20 e = .met ↔ fulfilled check_e299141fd178_20 e :=
  met_iff check_e299141fd178_20 e
example : tests check_e299141fd178_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第四十七条（节选）　用途变更为居住、公共管理与公共服务用地的，变更前应当按照规定进行土壤污染状况调查。
行动与明示依据核对
-/
def check_e299141fd178_47 : Rule := ⟨"用途变更为居住、公共管理与公共服务用地的，变更前", .reference, "按照规定", "进行土壤污染状况调查"⟩
theorem rule_e299141fd178_47 (e : Evidence) :
    review check_e299141fd178_47 e = .met ↔ fulfilled check_e299141fd178_47 e :=
  met_iff check_e299141fd178_47 e
example : tests check_e299141fd178_47 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第三十九条（节选）　常务委员会会议审议地方性法规案时，应当合理安排审议时间，
办理程度核对
-/
def check_8f72b9c1c125_39 : Rule := ⟨"常务委员会会议审议地方性法规案时，", .quality, "合理", "安排审议时间"⟩
theorem rule_8f72b9c1c125_39 (e : Evidence) :
    review check_8f72b9c1c125_39 e = .met ↔ fulfilled check_8f72b9c1c125_39 e :=
  met_iff check_8f72b9c1c125_39 e
example : tests check_8f72b9c1c125_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第十条（节选）　编制和实施国土空间规划以及矿产资源、水利、交通、旅游、能源等规划，应当充分考虑地质环境保护要求，
办理程度核对
-/
def check_c9dd69faef50_10 : Rule := ⟨"编制和实施国土空间规划以及矿产资源、水利、交通、旅游、能源等规划，", .quality, "充分", "考虑地质环境保护要求"⟩
theorem rule_c9dd69faef50_10 (e : Evidence) :
    review check_c9dd69faef50_10 e = .met ↔ fulfilled check_c9dd69faef50_10 e :=
  met_iff check_c9dd69faef50_10 e
example : tests check_c9dd69faef50_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第三十五条（节选）　省、市人民政府生态环境主管部门应当依法对经预处理后排入污水管网的污水水质和城镇污水处理设施的出水水质和水量进行监督检查。
行动合法性核对
-/
def check_3cca5c803ff5_35 : Rule := ⟨"省、市人民政府生态环境主管部门", .lawful, "依法", "对经预处理后排入污水管网的污水水质和城镇污水处理设施的出水水质和水量进行监督检查"⟩
theorem rule_3cca5c803ff5_35 (e : Evidence) :
    review check_3cca5c803ff5_35 e = .met ↔ fulfilled check_3cca5c803ff5_35 e :=
  met_iff check_3cca5c803ff5_35 e
example : tests check_3cca5c803ff5_35 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第三十五条（节选）　鼓励生产、进口、销售、使用低毒、低挥发性有机物含量的原辅材料和产品，工业涂装企业等应当按照规定使用低挥发性有机物含量的原辅材料和产品。
行动与明示依据核对
-/
def check_770015c23e98_35 : Rule := ⟨"鼓励生产、进口、销售、使用低毒、低挥发性有机物含量的原辅材料和产品，工业涂装企业等", .reference, "按照规定", "使用低挥发性有机物含量的原辅材料和产品"⟩
theorem rule_770015c23e98_35 (e : Evidence) :
    review check_770015c23e98_35 e = .met ↔ fulfilled check_770015c23e98_35 e :=
  met_iff check_770015c23e98_35 e
example : tests check_770015c23e98_35 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第六十二条（节选）　省人民政府有关部门在实施产业转移的承接与合作时，应当严格执行国家和本省有关产业结构调整规定和准入标准，
办理程度核对
-/
def check_770015c23e98_62 : Rule := ⟨"省人民政府有关部门在实施产业转移的承接与合作时，", .quality, "严格", "执行国家和本省有关产业结构调整规定和准入标准"⟩
theorem rule_770015c23e98_62 (e : Evidence) :
    review check_770015c23e98_62 e = .met ↔ fulfilled check_770015c23e98_62 e :=
  met_iff check_770015c23e98_62 e
example : tests check_770015c23e98_62 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第二十三条（节选）　安阳市人民政府和安阳殷墟所在地县级人民政府、乡镇人民政府（街道办事处）应当严格落实文物安全责任制，
办理程度核对
-/
def check_76fb7f13717f_23 : Rule := ⟨"安阳市人民政府和安阳殷墟所在地县级人民政府、乡镇人民政府（街道办事处）", .quality, "严格", "落实文物安全责任制"⟩
theorem rule_76fb7f13717f_23 (e : Evidence) :
    review check_76fb7f13717f_23 e = .met ↔ fulfilled check_76fb7f13717f_23 e :=
  met_iff check_76fb7f13717f_23 e
example : tests check_76fb7f13717f_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第十七条（节选）　宗教活动场所建设应当依法办理相关手续。
行动合法性核对
-/
def check_8ac7202f8442_17 : Rule := ⟨"宗教活动场所建设", .lawful, "依法", "办理相关手续"⟩
theorem rule_8ac7202f8442_17 (e : Evidence) :
    review check_8ac7202f8442_17 e = .met ↔ fulfilled check_8ac7202f8442_17 e :=
  met_iff check_8ac7202f8442_17 e
example : tests check_8ac7202f8442_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第五十八条（节选）　宗教团体、宗教院校、宗教活动场所应当依法办理税务登记。
行动合法性核对
-/
def check_8ac7202f8442_58 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", .lawful, "依法", "办理税务登记"⟩
theorem rule_8ac7202f8442_58 (e : Evidence) :
    review check_8ac7202f8442_58 e = .met ↔ fulfilled check_8ac7202f8442_58 e :=
  met_iff check_8ac7202f8442_58 e
example : tests check_8ac7202f8442_58 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第十条（节选）　制定城乡规划，应当科学确定城市、镇、村庄的功能定位，
办理程度核对
-/
def check_dfa23be1148e_10 : Rule := ⟨"制定城乡规划，", .quality, "科学", "确定城市、镇、村庄的功能定位"⟩
theorem rule_dfa23be1148e_10 (e : Evidence) :
    review check_dfa23be1148e_10 e = .met ↔ fulfilled check_dfa23be1148e_10 e :=
  met_iff check_dfa23be1148e_10 e
example : tests check_dfa23be1148e_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第二十五条（节选）　父母、学校、幼儿园及其他对女性未成年人负有监护责任的单位及人员应当依法履行对女性未成年人的监护职责。
行动合法性核对
-/
def check_cdbfca7e26ee_25 : Rule := ⟨"父母、学校、幼儿园及其他对女性未成年人负有监护责任的单位及人员", .lawful, "依法", "履行对女性未成年人的监护职责"⟩
theorem rule_cdbfca7e26ee_25 (e : Evidence) :
    review check_cdbfca7e26ee_25 e = .met ↔ fulfilled check_cdbfca7e26ee_25 e :=
  met_iff check_cdbfca7e26ee_25 e
example : tests check_cdbfca7e26ee_25 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第十条（节选）　用人单位和归侨、侨眷应当依法参加社会保险，
行动合法性核对
-/
def check_89606e9ec8ea_10 : Rule := ⟨"用人单位和归侨、侨眷", .lawful, "依法", "参加社会保险"⟩
theorem rule_89606e9ec8ea_10 (e : Evidence) :
    review check_89606e9ec8ea_10 e = .met ↔ fulfilled check_89606e9ec8ea_10 e :=
  met_iff check_89606e9ec8ea_10 e
example : tests check_89606e9ec8ea_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第六条（节选）　各级人民政府及其教育行政部门、各有关部门、学校和其他教育机构应当切实保障教师依法享有的权利。
办理程度核对
-/
def check_4b1068a9293d_6 : Rule := ⟨"各级人民政府及其教育行政部门、各有关部门、学校和其他教育机构", .quality, "切实", "保障教师依法享有的权利"⟩
theorem rule_4b1068a9293d_6 (e : Evidence) :
    review check_4b1068a9293d_6 e = .met ↔ fulfilled check_4b1068a9293d_6 e :=
  met_iff check_4b1068a9293d_6 e
example : tests check_4b1068a9293d_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第七条（节选）　当事人应当依法办理抵押登记。
行动合法性核对
-/
def check_e22dfacb51db_7 : Rule := ⟨"当事人", .lawful, "依法", "办理抵押登记"⟩
theorem rule_e22dfacb51db_7 (e : Evidence) :
    review check_e22dfacb51db_7 e = .met ↔ fulfilled check_e22dfacb51db_7 e :=
  met_iff check_e22dfacb51db_7 e
example : tests check_e22dfacb51db_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第二十一条（节选）　教育部门、家庭和社会应当积极采取措施，
办理程度核对
-/
def check_69a281abd2c7_21 : Rule := ⟨"教育部门、家庭和社会", .quality, "积极", "采取措施"⟩
theorem rule_69a281abd2c7_21 (e : Evidence) :
    review check_69a281abd2c7_21 e = .met ↔ fulfilled check_69a281abd2c7_21 e :=
  met_iff check_69a281abd2c7_21 e
example : tests check_69a281abd2c7_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第四十三条（节选）　对两地分居的残疾人夫妻，应当优先解决其两地分居问题。
行动优先性核对
-/
def check_69a281abd2c7_43 : Rule := ⟨"对两地分居的残疾人夫妻，", .priority, "优先", "解决其两地分居问题"⟩
theorem rule_69a281abd2c7_43 (e : Evidence) :
    review check_69a281abd2c7_43 e = .met ↔ fulfilled check_69a281abd2c7_43 e :=
  met_iff check_69a281abd2c7_43 e
example : tests check_69a281abd2c7_43 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第二十四条（节选）　在城市公共供水管网覆盖的区域内，应当严格控制取用地下水。
办理程度核对
-/
def check_3241d34b8d9a_24 : Rule := ⟨"在城市公共供水管网覆盖的区域内，", .quality, "严格", "控制取用地下水"⟩
theorem rule_3241d34b8d9a_24 (e : Evidence) :
    review check_3241d34b8d9a_24 e = .met ↔ fulfilled check_3241d34b8d9a_24 e :=
  met_iff check_3241d34b8d9a_24 e
example : tests check_3241d34b8d9a_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第九十二条（节选）　黄河流域各级人民政府及有关部门应当依法做好突发环境事件的风险控制、应急准备、应急处置和事后恢复等工作。
行动合法性核对
-/
def check_4cc19201a494_92 : Rule := ⟨"黄河流域各级人民政府及有关部门", .lawful, "依法", "做好突发环境事件的风险控制、应急准备、应急处置和事后恢复等工作"⟩
theorem rule_4cc19201a494_92 (e : Evidence) :
    review check_4cc19201a494_92 e = .met ↔ fulfilled check_4cc19201a494_92 e :=
  met_iff check_4cc19201a494_92 e
example : tests check_4cc19201a494_92 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第十九条（节选）　开采矿产资源，应当依法申请登记，
行动合法性核对
-/
def check_82a48a07c49f_19 : Rule := ⟨"开采矿产资源，", .lawful, "依法", "申请登记"⟩
theorem rule_82a48a07c49f_19 (e : Evidence) :
    review check_82a48a07c49f_19 e = .met ↔ fulfilled check_82a48a07c49f_19 e :=
  met_iff check_82a48a07c49f_19 e
example : tests check_82a48a07c49f_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第二十七条（节选）　各级人力资源行政部门应当依法加强对企业裁员行为的监管。
行动合法性核对
-/
def check_c4e74e50d9c5_27 : Rule := ⟨"各级人力资源行政部门", .lawful, "依法", "加强对企业裁员行为的监管"⟩
theorem rule_c4e74e50d9c5_27 (e : Evidence) :
    review check_c4e74e50d9c5_27 e = .met ↔ fulfilled check_c4e74e50d9c5_27 e :=
  met_iff check_c4e74e50d9c5_27 e
example : tests check_c4e74e50d9c5_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第二十四条（节选）　建设单位应当依法提供工程款支付担保，
行动合法性核对
-/
def check_7e283fb819b8_24 : Rule := ⟨"建设单位", .lawful, "依法", "提供工程款支付担保"⟩
theorem rule_7e283fb819b8_24 (e : Evidence) :
    review check_7e283fb819b8_24 e = .met ↔ fulfilled check_7e283fb819b8_24 e :=
  met_iff check_7e283fb819b8_24 e
example : tests check_7e283fb819b8_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第二十一条（节选）　设区的市、县（市、区）人民政府应当科学制定开发区管理机构领导班子任期目标和年度目标，
办理程度核对
-/
def check_1674a4dea68b_21 : Rule := ⟨"设区的市、县（市、区）人民政府", .quality, "科学", "制定开发区管理机构领导班子任期目标和年度目标"⟩
theorem rule_1674a4dea68b_21 (e : Evidence) :
    review check_1674a4dea68b_21 e = .met ↔ fulfilled check_1674a4dea68b_21 e :=
  met_iff check_1674a4dea68b_21 e
example : tests check_1674a4dea68b_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第六十三条（节选）　县级以上人民政府行政执法机关应当依法规范执法，
行动合法性核对
-/
def check_1674a4dea68b_63 : Rule := ⟨"县级以上人民政府行政执法机关", .lawful, "依法", "规范执法"⟩
theorem rule_1674a4dea68b_63 (e : Evidence) :
    review check_1674a4dea68b_63 e = .met ↔ fulfilled check_1674a4dea68b_63 e :=
  met_iff check_1674a4dea68b_63 e
example : tests check_1674a4dea68b_63 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第四十二条（节选）　机关、团体、企业事业组织应当依法开展拥军优属活动，
行动合法性核对
-/
def check_84b20201eed3_42 : Rule := ⟨"机关、团体、企业事业组织", .lawful, "依法", "开展拥军优属活动"⟩
theorem rule_84b20201eed3_42 (e : Evidence) :
    review check_84b20201eed3_42 e = .met ↔ fulfilled check_84b20201eed3_42 e :=
  met_iff check_84b20201eed3_42 e
example : tests check_84b20201eed3_42 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第四十二条（节选）　广播、电视、报刊、网络等媒体应当积极开展志愿服务公益宣传活动，
办理程度核对
-/
def check_e57ef731a3a7_42 : Rule := ⟨"广播、电视、报刊、网络等媒体", .quality, "积极", "开展志愿服务公益宣传活动"⟩
theorem rule_e57ef731a3a7_42 (e : Evidence) :
    review check_e57ef731a3a7_42 e = .met ↔ fulfilled check_e57ef731a3a7_42 e :=
  met_iff check_e57ef731a3a7_42 e
example : tests check_e57ef731a3a7_42 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第四十五条（节选）　项目实施用工应当优先安排贫困户劳动力。
行动优先性核对
-/
def check_67d22869f36d_45 : Rule := ⟨"项目实施用工", .priority, "优先", "安排贫困户劳动力"⟩
theorem rule_67d22869f36d_45 (e : Evidence) :
    review check_67d22869f36d_45 e = .met ↔ fulfilled check_67d22869f36d_45 e :=
  met_iff check_67d22869f36d_45 e
example : tests check_67d22869f36d_45 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第二十三条（节选）　进行技术贸易，应当统一使用税务部门监制的技术贸易专用发票。
办理程度核对
-/
def check_d08c58887238_23 : Rule := ⟨"进行技术贸易，", .quality, "统一", "使用税务部门监制的技术贸易专用发票"⟩
theorem rule_d08c58887238_23 (e : Evidence) :
    review check_d08c58887238_23 e = .met ↔ fulfilled check_d08c58887238_23 e :=
  met_iff check_d08c58887238_23 e
example : tests check_d08c58887238_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第三十六条（节选）　报刊、广播、电视、网络平台和手机客户端等大众传播媒介应当积极宣传文明行为促进工作，
办理程度核对
-/
def check_ac54bbdeaf28_36 : Rule := ⟨"报刊、广播、电视、网络平台和手机客户端等大众传播媒介", .quality, "积极", "宣传文明行为促进工作"⟩
theorem rule_ac54bbdeaf28_36 (e : Evidence) :
    review check_ac54bbdeaf28_36 e = .met ↔ fulfilled check_ac54bbdeaf28_36 e :=
  met_iff check_ac54bbdeaf28_36 e
example : tests check_ac54bbdeaf28_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第十八条（节选）　各级机关应当合理使用办公用房，
办理程度核对
-/
def check_adac27b83a11_18 : Rule := ⟨"各级机关", .quality, "合理", "使用办公用房"⟩
theorem rule_adac27b83a11_18 (e : Evidence) :
    review check_adac27b83a11_18 e = .met ↔ fulfilled check_adac27b83a11_18 e :=
  met_iff check_adac27b83a11_18 e
example : tests check_adac27b83a11_18 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第十五条（节选）　档案馆和机关、团体、企业事业单位以及其他组织应当依法建立档案管理工作机制，
行动合法性核对
-/
def check_072672fd3846_15 : Rule := ⟨"档案馆和机关、团体、企业事业单位以及其他组织", .lawful, "依法", "建立档案管理工作机制"⟩
theorem rule_072672fd3846_15 (e : Evidence) :
    review check_072672fd3846_15 e = .met ↔ fulfilled check_072672fd3846_15 e :=
  met_iff check_072672fd3846_15 e
example : tests check_072672fd3846_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第五十二条（节选）　机关、团体、企业事业单位和其他组织应当积极推进与办公自动化系统、业务系统等相互衔接的电子档案管理信息系统建设，
办理程度核对
-/
def check_072672fd3846_52 : Rule := ⟨"机关、团体、企业事业单位和其他组织", .quality, "积极", "推进与办公自动化系统、业务系统等相互衔接的电子档案管理信息系统建设"⟩
theorem rule_072672fd3846_52 (e : Evidence) :
    review check_072672fd3846_52 e = .met ↔ fulfilled check_072672fd3846_52 e :=
  met_iff check_072672fd3846_52 e
example : tests check_072672fd3846_52 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第三条（节选）　水污染防治应当优先保护饮用水水源、保障饮用水安全，
行动优先性核对
-/
def check_59572cad7cb7_3 : Rule := ⟨"水污染防治", .priority, "优先", "保护饮用水水源、保障饮用水安全"⟩
theorem rule_59572cad7cb7_3 (e : Evidence) :
    review check_59572cad7cb7_3 e = .met ↔ fulfilled check_59572cad7cb7_3 e :=
  met_iff check_59572cad7cb7_3 e
example : tests check_59572cad7cb7_3 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第四十七条（节选）　船舶应当按照国家有关规定配置相应的防污设备和器材。
行动与明示依据核对
-/
def check_59572cad7cb7_47 : Rule := ⟨"船舶", .reference, "按照国家有关规定", "配置相应的防污设备和器材"⟩
theorem rule_59572cad7cb7_47 (e : Evidence) :
    review check_59572cad7cb7_47 e = .met ↔ fulfilled check_59572cad7cb7_47 e :=
  met_iff check_59572cad7cb7_47 e
example : tests check_59572cad7cb7_47 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第五十四条（节选）　县级以上人民政府应当合理安排、布局农村饮用水水源；
办理程度核对
-/
def check_59572cad7cb7_54 : Rule := ⟨"县级以上人民政府", .quality, "合理", "安排、布局农村饮用水水源"⟩
theorem rule_59572cad7cb7_54 (e : Evidence) :
    review check_59572cad7cb7_54 e = .met ↔ fulfilled check_59572cad7cb7_54 e :=
  met_iff check_59572cad7cb7_54 e
example : tests check_59572cad7cb7_54 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第二十三条（节选）　摄影、摄像、冲印、光盘刻录经营者，应当妥善保管消费者的胶卷、底片、磁带、存储卡及其存储的数据资料；
办理程度核对
-/
def check_c45a9b0f604d_23 : Rule := ⟨"摄影、摄像、冲印、光盘刻录经营者，", .quality, "妥善", "保管消费者的胶卷、底片、磁带、存储卡及其存储的数据资料"⟩
theorem rule_c45a9b0f604d_23 (e : Evidence) :
    review check_c45a9b0f604d_23 e = .met ↔ fulfilled check_c45a9b0f604d_23 e :=
  met_iff check_c45a9b0f604d_23 e
example : tests check_c45a9b0f604d_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第十二条（节选）　煤矿建设工程项目的设计、施工、监理，应当依法实行公开招标投标。
行动合法性核对
-/
def check_8ea8d7d183af_12 : Rule := ⟨"煤矿建设工程项目的设计、施工、监理，", .lawful, "依法", "实行公开招标投标"⟩
theorem rule_8ea8d7d183af_12 (e : Evidence) :
    review check_8ea8d7d183af_12 e = .met ↔ fulfilled check_8ea8d7d183af_12 e :=
  met_iff check_8ea8d7d183af_12 e
example : tests check_8ea8d7d183af_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第四十三条（节选）　建设工程涉及燃气设施的，在立项、规划、设计、建设、验收等环节，应当严格执行国家强制性标准中关于安全距离的要求。
办理程度核对
-/
def check_1132a22bf4fd_43 : Rule := ⟨"建设工程涉及燃气设施的，在立项、规划、设计、建设、验收等环节，", .quality, "严格", "执行国家强制性标准中关于安全距离的要求"⟩
theorem rule_1132a22bf4fd_43 (e : Evidence) :
    review check_1132a22bf4fd_43 e = .met ↔ fulfilled check_1132a22bf4fd_43 e :=
  met_iff check_1132a22bf4fd_43 e
example : tests check_1132a22bf4fd_43 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第五十七条（节选）　实施自行管理的小区，应当主动接受街道办事处、社区居民委员会的指导监督。
办理程度核对
-/
def check_f97e84ca3def_57 : Rule := ⟨"实施自行管理的小区，", .quality, "主动", "接受街道办事处、社区居民委员会的指导监督"⟩
theorem rule_f97e84ca3def_57 (e : Evidence) :
    review check_f97e84ca3def_57 e = .met ↔ fulfilled check_f97e84ca3def_57 e :=
  met_iff check_f97e84ca3def_57 e
example : tests check_f97e84ca3def_57 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第八条（节选）　人民法院应当充分发挥审判职能在多元预防化解矛盾纠纷中的重要作用，
办理程度核对
-/
def check_2b4ffb3c0643_8 : Rule := ⟨"人民法院", .quality, "充分", "发挥审判职能在多元预防化解矛盾纠纷中的重要作用"⟩
theorem rule_2b4ffb3c0643_8 (e : Evidence) :
    review check_2b4ffb3c0643_8 e = .met ↔ fulfilled check_2b4ffb3c0643_8 e :=
  met_iff check_2b4ffb3c0643_8 e
example : tests check_2b4ffb3c0643_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第十二条（节选）　国家机关、人民团体、企业事业单位和其他社会组织应当按照各自职责开展法治宣传教育，
行动与明示依据核对
-/
def check_2b4ffb3c0643_12 : Rule := ⟨"国家机关、人民团体、企业事业单位和其他社会组织", .reference, "按照各自职责", "开展法治宣传教育"⟩
theorem rule_2b4ffb3c0643_12 (e : Evidence) :
    review check_2b4ffb3c0643_12 e = .met ↔ fulfilled check_2b4ffb3c0643_12 e :=
  met_iff check_2b4ffb3c0643_12 e
example : tests check_2b4ffb3c0643_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第六十九条（节选）　在社会信用信息记录、采集、归集、共享、披露、查询和使用等过程中，损害信用主体合法权益的，应当依法承担民事责任。
行动合法性核对
-/
def check_d26d6050f7b1_69 : Rule := ⟨"在社会信用信息记录、采集、归集、共享、披露、查询和使用等过程中，损害信用主体合法权益的，", .lawful, "依法", "承担民事责任"⟩
theorem rule_d26d6050f7b1_69 (e : Evidence) :
    review check_d26d6050f7b1_69 e = .met ↔ fulfilled check_d26d6050f7b1_69 e :=
  met_iff check_d26d6050f7b1_69 e
example : tests check_d26d6050f7b1_69 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第九条（节选）　省、设区的市、县（市）、区应当依法建立科学技术协会。
行动合法性核对
-/
def check_4fce27b38f0f_9 : Rule := ⟨"省、设区的市、县（市）、区", .lawful, "依法", "建立科学技术协会"⟩
theorem rule_4fce27b38f0f_9 (e : Evidence) :
    review check_4fce27b38f0f_9 e = .met ↔ fulfilled check_4fce27b38f0f_9 e :=
  met_iff check_4fce27b38f0f_9 e
example : tests check_4fce27b38f0f_9 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ad57d573753
原文节选
第三十二条（节选）　科学技术协会应当依法建立经费收支、财产管理和资助捐赠等专项财务制度，
行动合法性核对
-/
def check_4fce27b38f0f_32 : Rule := ⟨"科学技术协会", .lawful, "依法", "建立经费收支、财产管理和资助捐赠等专项财务制度"⟩
theorem rule_4fce27b38f0f_32 (e : Evidence) :
    review check_4fce27b38f0f_32 e = .met ↔ fulfilled check_4fce27b38f0f_32 e :=
  met_iff check_4fce27b38f0f_32 e
example : tests check_4fce27b38f0f_32 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1afbc1149
原文节选
第十七条（节选）　科技馆、博物馆、图书馆、文化馆、群艺馆、青少年宫和其他科普基地，应当充分发挥科普教育功能，
办理程度核对
-/
def check_0f80bf35f19a_17 : Rule := ⟨"科技馆、博物馆、图书馆、文化馆、群艺馆、青少年宫和其他科普基地，", .quality, "充分", "发挥科普教育功能"⟩
theorem rule_0f80bf35f19a_17 (e : Evidence) :
    review check_0f80bf35f19a_17 e = .met ↔ fulfilled check_0f80bf35f19a_17 e :=
  met_iff check_0f80bf35f19a_17 e
example : tests check_0f80bf35f19a_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第十四条（节选）　设计单位应当按照绿色建筑等级和标准进行设计，
行动与明示依据核对
-/
def check_9e22f5844bb1_14 : Rule := ⟨"设计单位", .reference, "按照绿色建筑等级和标准", "进行设计"⟩
theorem rule_9e22f5844bb1_14 (e : Evidence) :
    review check_9e22f5844bb1_14 e = .met ↔ fulfilled check_9e22f5844bb1_14 e :=
  met_iff check_9e22f5844bb1_14 e
example : tests check_9e22f5844bb1_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第十二条（节选）　赡养人应当依法履行对老年人经济上供养、生活上照料和精神上慰藉的义务，
行动合法性核对
-/
def check_74d5716a033c_12 : Rule := ⟨"赡养人", .lawful, "依法", "履行对老年人经济上供养、生活上照料和精神上慰藉的义务"⟩
theorem rule_74d5716a033c_12 (e : Evidence) :
    review check_74d5716a033c_12 e = .met ↔ fulfilled check_74d5716a033c_12 e :=
  met_iff check_74d5716a033c_12 e
example : tests check_74d5716a033c_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第十六条（节选）　用人单位应当按照国家有关规定保障赡养人探亲休假的权利。
行动与明示依据核对
-/
def check_74d5716a033c_16 : Rule := ⟨"用人单位", .reference, "按照国家有关规定", "保障赡养人探亲休假的权利"⟩
theorem rule_74d5716a033c_16 (e : Evidence) :
    review check_74d5716a033c_16 e = .met ↔ fulfilled check_74d5716a033c_16 e :=
  met_iff check_74d5716a033c_16 e
example : tests check_74d5716a033c_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第九条（节选）　县级以上人民政府有关部门以及有关媒体应当积极开展职业教育宣传工作，
办理程度核对
-/
def check_c0c90a627d25_9 : Rule := ⟨"县级以上人民政府有关部门以及有关媒体", .quality, "积极", "开展职业教育宣传工作"⟩
theorem rule_c0c90a627d25_9 (e : Evidence) :
    review check_c0c90a627d25_9 e = .met ↔ fulfilled check_c0c90a627d25_9 e :=
  met_iff check_c0c90a627d25_9 e
example : tests check_c0c90a627d25_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第三十七条（节选）　上级人民政府对下级人民政府、人民政府对其工作部门、县级以上人民政府工作部门对下级人民政府工作部门的行政执法工作应当依法实施监督。
行动合法性核对
-/
def check_65b80b004d44_37 : Rule := ⟨"上级人民政府对下级人民政府、人民政府对其工作部门、县级以上人民政府工作部门对下级人民政府工作部门的行政执法工作", .lawful, "依法", "实施监督"⟩
theorem rule_65b80b004d44_37 (e : Evidence) :
    review check_65b80b004d44_37 e = .met ↔ fulfilled check_65b80b004d44_37 e :=
  met_iff check_65b80b004d44_37 e
example : tests check_65b80b004d44_37 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第四十一条（节选）　被监督的行政执法机关及其行政执法人员应当主动接受监督，
办理程度核对
-/
def check_65b80b004d44_41 : Rule := ⟨"被监督的行政执法机关及其行政执法人员", .quality, "主动", "接受监督"⟩
theorem rule_65b80b004d44_41 (e : Evidence) :
    review check_65b80b004d44_41 e = .met ↔ fulfilled check_65b80b004d44_41 e :=
  met_iff check_65b80b004d44_41 e
example : tests check_65b80b004d44_41 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017670c405f076ac
原文节选
第三十条（节选）　辅警履行职责应当依法接受监督。
行动合法性核对
-/
def check_7a31d4aad759_30 : Rule := ⟨"辅警履行职责", .lawful, "依法", "接受监督"⟩
theorem rule_7a31d4aad759_30 (e : Evidence) :
    review check_7a31d4aad759_30 e = .met ↔ fulfilled check_7a31d4aad759_30 e :=
  met_iff check_7a31d4aad759_30 e
example : tests check_7a31d4aad759_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第四十条（节选）　务工人员户籍所在地人民政府及有关行政主管部门和村民委员会应当依法维护农村土地承包关系，
行动合法性核对
-/
def check_22cf6d0080c0_40 : Rule := ⟨"务工人员户籍所在地人民政府及有关行政主管部门和村民委员会", .lawful, "依法", "维护农村土地承包关系"⟩
theorem rule_22cf6d0080c0_40 (e : Evidence) :
    review check_22cf6d0080c0_40 e = .met ↔ fulfilled check_22cf6d0080c0_40 e :=
  met_iff check_22cf6d0080c0_40 e
example : tests check_22cf6d0080c0_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第三十一条（节选）　道路货物运输经营者载运不可解体物品超限运输的，应当依法申请超限运输许可，
行动合法性核对
-/
def check_aaf8dcfed04b_31 : Rule := ⟨"道路货物运输经营者载运不可解体物品超限运输的，", .lawful, "依法", "申请超限运输许可"⟩
theorem rule_aaf8dcfed04b_31 (e : Evidence) :
    review check_aaf8dcfed04b_31 e = .met ↔ fulfilled check_aaf8dcfed04b_31 e :=
  met_iff check_aaf8dcfed04b_31 e
example : tests check_aaf8dcfed04b_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第七条（节选）　在革命老区振兴发展中，应当充分发挥各级老区建设促进会党政高参、推动发展的重要作用。
办理程度核对
-/
def check_55b46a71c163_7 : Rule := ⟨"在革命老区振兴发展中，", .quality, "充分", "发挥各级老区建设促进会党政高参、推动发展的重要作用"⟩
theorem rule_55b46a71c163_7 (e : Evidence) :
    review check_55b46a71c163_7 e = .met ↔ fulfilled check_55b46a71c163_7 e :=
  met_iff check_55b46a71c163_7 e
example : tests check_55b46a71c163_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第二十一条（节选）　省人民政府应当优先支持革命老区产业园区提质增效，
行动优先性核对
-/
def check_55b46a71c163_21 : Rule := ⟨"省人民政府", .priority, "优先", "支持革命老区产业园区提质增效"⟩
theorem rule_55b46a71c163_21 (e : Evidence) :
    review check_55b46a71c163_21 e = .met ↔ fulfilled check_55b46a71c163_21 e :=
  met_iff check_55b46a71c163_21 e
example : tests check_55b46a71c163_21 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第四十四条（节选）　各级人民政府应当严格落实国家税收优惠政策；
办理程度核对
-/
def check_55b46a71c163_44 : Rule := ⟨"各级人民政府", .quality, "严格", "落实国家税收优惠政策"⟩
theorem rule_55b46a71c163_44 (e : Evidence) :
    review check_55b46a71c163_44 e = .met ↔ fulfilled check_55b46a71c163_44 e :=
  met_iff check_55b46a71c163_44 e
example : tests check_55b46a71c163_44 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第五十五条（节选）　县级以上人民政府设立的各类开发区应当依法编制预算决算草案，
行动合法性核对
-/
def check_cf2a0aa1c7dd_55 : Rule := ⟨"县级以上人民政府设立的各类开发区", .lawful, "依法", "编制预算决算草案"⟩
theorem rule_cf2a0aa1c7dd_55 (e : Evidence) :
    review check_cf2a0aa1c7dd_55 e = .met ↔ fulfilled check_cf2a0aa1c7dd_55 e :=
  met_iff check_cf2a0aa1c7dd_55 e
example : tests check_cf2a0aa1c7dd_55 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第十一条（节选）　规划高标准粮田应当合理确定百亩方、千亩方、万亩方的规模，
办理程度核对
-/
def check_5a858afb2679_11 : Rule := ⟨"规划高标准粮田", .quality, "合理", "确定百亩方、千亩方、万亩方的规模"⟩
theorem rule_5a858afb2679_11 (e : Evidence) :
    review check_5a858afb2679_11 e = .met ↔ fulfilled check_5a858afb2679_11 e :=
  met_iff check_5a858afb2679_11 e
example : tests check_5a858afb2679_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河南省高标准粮田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4d53b23dc
原文节选
第十六条（节选）　高标准粮田项目建设应当严格遵守国家和省规定的项目建设程序和建设管理制度，
办理程度核对
-/
def check_5a858afb2679_16 : Rule := ⟨"高标准粮田项目建设", .quality, "严格", "遵守国家和省规定的项目建设程序和建设管理制度"⟩
theorem rule_5a858afb2679_16 (e : Evidence) :
    review check_5a858afb2679_16 e = .met ↔ fulfilled check_5a858afb2679_16 e :=
  met_iff check_5a858afb2679_16 e
example : tests check_5a858afb2679_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第四十五条（节选）　实验区应当充分发挥开放门户功能和引领带动作用，
办理程度核对
-/
def check_06a9b1e47c9b_45 : Rule := ⟨"实验区", .quality, "充分", "发挥开放门户功能和引领带动作用"⟩
theorem rule_06a9b1e47c9b_45 (e : Evidence) :
    review check_06a9b1e47c9b_45 e = .met ↔ fulfilled check_06a9b1e47c9b_45 e :=
  met_iff check_06a9b1e47c9b_45 e
example : tests check_06a9b1e47c9b_45 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
