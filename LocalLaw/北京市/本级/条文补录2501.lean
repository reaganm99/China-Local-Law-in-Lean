import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第五条（节选）　北京国际科技创新中心建设应当充分发挥各类创新主体的作用，
办理程度核对
-/
def check_a06ed38236a5_5 : Rule := ⟨"北京国际科技创新中心建设", .quality, "充分", "发挥各类创新主体的作用"⟩
theorem rule_a06ed38236a5_5 (e : Evidence) :
    review check_a06ed38236a5_5 e = .met ↔ fulfilled check_a06ed38236a5_5 e :=
  met_iff check_a06ed38236a5_5 e
example : tests check_a06ed38236a5_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第五十八条（节选）　市、区人民政府及其有关部门制定科技规划、重大政策，确定重大科技项目，应当充分听取企业、科研机构、高等学校、社会组织、科技智库的意见。
办理程度核对
-/
def check_a06ed38236a5_58 : Rule := ⟨"市、区人民政府及其有关部门制定科技规划、重大政策，确定重大科技项目，", .quality, "充分", "听取企业、科研机构、高等学校、社会组织、科技智库的意见"⟩
theorem rule_a06ed38236a5_58 (e : Evidence) :
    review check_a06ed38236a5_58 e = .met ↔ fulfilled check_a06ed38236a5_58 e :=
  met_iff check_a06ed38236a5_58 e
example : tests check_a06ed38236a5_58 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京城市副中心条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9d18ff8136de
原文节选
第八条（节选）　涉及城市副中心的重大决策应当依法听取社会公众意见，
行动合法性核对
-/
def check_a6bfe7439702_8 : Rule := ⟨"涉及城市副中心的重大决策", .lawful, "依法", "听取社会公众意见"⟩
theorem rule_a6bfe7439702_8 (e : Evidence) :
    review check_a6bfe7439702_8 e = .met ↔ fulfilled check_a6bfe7439702_8 e :=
  met_iff check_a6bfe7439702_8 e
example : tests check_a6bfe7439702_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第四十四条（节选）　专利中介服务机构及其执业人员应当依法提供服务，
行动合法性核对
-/
def check_a8bf81800eda_44 : Rule := ⟨"专利中介服务机构及其执业人员", .lawful, "依法", "提供服务"⟩
theorem rule_a8bf81800eda_44 (e : Evidence) :
    review check_a8bf81800eda_44 e = .met ↔ fulfilled check_a8bf81800eda_44 e :=
  met_iff check_a8bf81800eda_44 e
example : tests check_a8bf81800eda_44 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第三十九条（节选）　市、区人民政府制定人才评价和激励政策应当充分考虑中医药特点，
办理程度核对
-/
def check_45fd5cbb52ca_39 : Rule := ⟨"市、区人民政府制定人才评价和激励政策", .quality, "充分", "考虑中医药特点"⟩
theorem rule_45fd5cbb52ca_39 (e : Evidence) :
    review check_45fd5cbb52ca_39 e = .met ↔ fulfilled check_45fd5cbb52ca_39 e :=
  met_iff check_45fd5cbb52ca_39 e
example : tests check_45fd5cbb52ca_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第二十二条（节选）　事故责任人应当依法承担损害赔偿责任。
行动合法性核对
-/
def check_d83eea7a6cd1_22 : Rule := ⟨"事故责任人", .lawful, "依法", "承担损害赔偿责任"⟩
theorem rule_d83eea7a6cd1_22 (e : Evidence) :
    review check_d83eea7a6cd1_22 e = .met ↔ fulfilled check_d83eea7a6cd1_22 e :=
  met_iff check_d83eea7a6cd1_22 e
example : tests check_d83eea7a6cd1_22 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第二十条（节选）　对于代表建议、批评和意见集中反映的同类问题，应当统一研究办理措施。
办理程度核对
-/
def check_c744bcdb48a6_20 : Rule := ⟨"对于代表建议、批评和意见集中反映的同类问题，", .quality, "统一", "研究办理措施"⟩
theorem rule_c744bcdb48a6_20 (e : Evidence) :
    review check_c744bcdb48a6_20 e = .met ↔ fulfilled check_c744bcdb48a6_20 e :=
  met_iff check_c744bcdb48a6_20 e
example : tests check_c744bcdb48a6_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
原文节选
第十三条（节选）　常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_69b9fa6a7fff_13 : Rule := ⟨"常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_69b9fa6a7fff_13 (e : Evidence) :
    review check_69b9fa6a7fff_13 e = .met ↔ fulfilled check_69b9fa6a7fff_13 e :=
  met_iff check_69b9fa6a7fff_13 e
example : tests check_69b9fa6a7fff_13 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第十五条（节选）　支持企业和产业发展的科技、商业、文化等其他专项资金，应当优先支持符合专项资金条件的中小企业。
行动优先性核对
-/
def check_6c2c6488da41_15 : Rule := ⟨"支持企业和产业发展的科技、商业、文化等其他专项资金，", .priority, "优先", "支持符合专项资金条件的中小企业"⟩
theorem rule_6c2c6488da41_15 (e : Evidence) :
    review check_6c2c6488da41_15 e = .met ↔ fulfilled check_6c2c6488da41_15 e :=
  met_iff check_6c2c6488da41_15 e
example : tests check_6c2c6488da41_15 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第十八条（节选）　银行业金融机构应当按照国家有关规定完善内部考核激励机制，
行动与明示依据核对
-/
def check_6c2c6488da41_18 : Rule := ⟨"银行业金融机构", .reference, "按照国家有关规定", "完善内部考核激励机制"⟩
theorem rule_6c2c6488da41_18 (e : Evidence) :
    review check_6c2c6488da41_18 e = .met ↔ fulfilled check_6c2c6488da41_18 e :=
  met_iff check_6c2c6488da41_18 e
example : tests check_6c2c6488da41_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128306abc73f1
原文节选
第十五条（节选）　市、区人民政府应当按照本市公共体育设施规划和居住公共服务设施配置指标的要求建设公共体育设施。
行动与明示依据核对
-/
def check_a0ef8dd9b933_15 : Rule := ⟨"市、区人民政府", .reference, "按照本市公共体育设施规划和居住公共服务设施配置指标的要求", "建设公共体育设施"⟩
theorem rule_a0ef8dd9b933_15 (e : Evidence) :
    review check_a0ef8dd9b933_15 e = .met ↔ fulfilled check_a0ef8dd9b933_15 e :=
  met_iff check_a0ef8dd9b933_15 e
example : tests check_a0ef8dd9b933_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183f41bbb253c81
原文节选
第二十一条（节选）　各级人民政府及其有关部门应当充分利用公共文化设施，
办理程度核对
-/
def check_70b7445c1a91_21 : Rule := ⟨"各级人民政府及其有关部门", .quality, "充分", "利用公共文化设施"⟩
theorem rule_70b7445c1a91_21 (e : Evidence) :
    review check_70b7445c1a91_21 e = .met ↔ fulfilled check_70b7445c1a91_21 e :=
  met_iff check_70b7445c1a91_21 e
example : tests check_70b7445c1a91_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第十条（节选）　本市应当积极保护、利用历史名园，
办理程度核对
-/
def check_ddf273c16e37_10 : Rule := ⟨"本市", .quality, "积极", "保护、利用历史名园"⟩
theorem rule_ddf273c16e37_10 (e : Evidence) :
    review check_ddf273c16e37_10 e = .met ↔ fulfilled check_ddf273c16e37_10 e :=
  met_iff check_ddf273c16e37_10 e
example : tests check_ddf273c16e37_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第九条（节选）　公路建设项目应当按照国家和本市固定资产投资程序履行相关批准手续。
行动与明示依据核对
-/
def check_45c91a7b44e6_9 : Rule := ⟨"公路建设项目", .reference, "按照国家和本市固定资产投资程序", "履行相关批准手续"⟩
theorem rule_45c91a7b44e6_9 (e : Evidence) :
    review check_45c91a7b44e6_9 e = .met ↔ fulfilled check_45c91a7b44e6_9 e :=
  met_iff check_45c91a7b44e6_9 e
example : tests check_45c91a7b44e6_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第三条（节选）　老年人的成年子女以及其他负有赡养、扶养义务的人员，应当依法履行对老年人的赡养、扶养义务。
行动合法性核对
-/
def check_a5d1e412c3da_3 : Rule := ⟨"老年人的成年子女以及其他负有赡养、扶养义务的人员，", .lawful, "依法", "履行对老年人的赡养、扶养义务"⟩
theorem rule_a5d1e412c3da_3 (e : Evidence) :
    review check_a5d1e412c3da_3 e = .met ↔ fulfilled check_a5d1e412c3da_3 e :=
  met_iff check_a5d1e412c3da_3 e
example : tests check_a5d1e412c3da_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第十九条（节选）　市民政、规划和自然资源、住房城乡建设等部门应当科学确定养老服务设施建筑消防、防洪、抗震等标准，
办理程度核对
-/
def check_a5d1e412c3da_19 : Rule := ⟨"市民政、规划和自然资源、住房城乡建设等部门", .quality, "科学", "确定养老服务设施建筑消防、防洪、抗震等标准"⟩
theorem rule_a5d1e412c3da_19 (e : Evidence) :
    review check_a5d1e412c3da_19 e = .met ↔ fulfilled check_a5d1e412c3da_19 e :=
  met_iff check_a5d1e412c3da_19 e
example : tests check_a5d1e412c3da_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第二十六条（节选）　图书馆应当依法保护馆藏文献信息资源的知识产权。
行动合法性核对
-/
def check_f4d13b260f20_26 : Rule := ⟨"图书馆", .lawful, "依法", "保护馆藏文献信息资源的知识产权"⟩
theorem rule_f4d13b260f20_26 (e : Evidence) :
    review check_f4d13b260f20_26 e = .met ↔ fulfilled check_f4d13b260f20_26 e :=
  met_iff check_f4d13b260f20_26 e
example : tests check_f4d13b260f20_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第二十七条（节选）　图书馆应当逐步配置计算机与网络设备，
办理程度核对
-/
def check_f4d13b260f20_27 : Rule := ⟨"图书馆", .quality, "逐步", "配置计算机与网络设备"⟩
theorem rule_f4d13b260f20_27 (e : Evidence) :
    review check_f4d13b260f20_27 e = .met ↔ fulfilled check_f4d13b260f20_27 e :=
  met_iff check_f4d13b260f20_27 e
example : tests check_f4d13b260f20_27 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市图书馆条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
原文节选
第三十七条（节选）　图书馆应当逐步建立文献信息资源目录数据库，
办理程度核对
-/
def check_f4d13b260f20_37 : Rule := ⟨"图书馆", .quality, "逐步", "建立文献信息资源目录数据库"⟩
theorem rule_f4d13b260f20_37 (e : Evidence) :
    review check_f4d13b260f20_37 e = .met ↔ fulfilled check_f4d13b260f20_37 e :=
  met_iff check_f4d13b260f20_37 e
example : tests check_f4d13b260f20_37 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第六条（节选）　任何组织和个人都有保护土壤、防止土壤污染的义务，对所造成的土壤污染应当依法承担责任。
行动合法性核对
-/
def check_d51425112e1d_6 : Rule := ⟨"任何组织和个人都有保护土壤、防止土壤污染的义务，对所造成的土壤污染", .lawful, "依法", "承担责任"⟩
theorem rule_d51425112e1d_6 (e : Evidence) :
    review check_d51425112e1d_6 e = .met ↔ fulfilled check_d51425112e1d_6 e :=
  met_iff check_d51425112e1d_6 e
example : tests check_d51425112e1d_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第五十二条（节选）　控制性详细规划、建设工程规划许可证附图在修改过程中，依照法律规定需要征求利害关系人意见的，应当依法征求意见。
行动合法性核对
-/
def check_6265f046b122_52 : Rule := ⟨"控制性详细规划、建设工程规划许可证附图在修改过程中，依照法律规定需要征求利害关系人意见的，", .lawful, "依法", "征求意见"⟩
theorem rule_6265f046b122_52 (e : Evidence) :
    review check_6265f046b122_52 e = .met ↔ fulfilled check_6265f046b122_52 e :=
  met_iff check_6265f046b122_52 e
example : tests check_6265f046b122_52 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第五十五条（节选）　市、区人民政府及其有关部门在实施城市更新过程中，应当依法履行重大行政决策程序，
行动合法性核对
-/
def check_491eeed24ef3_55 : Rule := ⟨"市、区人民政府及其有关部门在实施城市更新过程中，", .lawful, "依法", "履行重大行政决策程序"⟩
theorem rule_491eeed24ef3_55 (e : Evidence) :
    review check_491eeed24ef3_55 e = .met ↔ fulfilled check_491eeed24ef3_55 e :=
  met_iff check_491eeed24ef3_55 e
example : tests check_491eeed24ef3_55 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d854f1174c
原文节选
第十五条（节选）　征收、占用基本农田的单位，必须依法支付征地费。
行动合法性核对
-/
def check_afff081e271e_15 : Rule := ⟨"征收、占用基本农田的单位，", .lawful, "依法", "支付征地费"⟩
theorem rule_afff081e271e_15 (e : Evidence) :
    review check_afff081e271e_15 e = .met ↔ fulfilled check_afff081e271e_15 e :=
  met_iff check_afff081e271e_15 e
example : tests check_afff081e271e_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第八十三条（节选）　运输垃圾、渣土、砂石、土方、灰浆等散装、流体物料的，应当依法使用符合条件的车辆，
行动合法性核对
-/
def check_070b03337fb1_83 : Rule := ⟨"运输垃圾、渣土、砂石、土方、灰浆等散装、流体物料的，", .lawful, "依法", "使用符合条件的车辆"⟩
theorem rule_070b03337fb1_83 (e : Evidence) :
    review check_070b03337fb1_83 e = .met ↔ fulfilled check_070b03337fb1_83 e :=
  met_iff check_070b03337fb1_83 e
example : tests check_070b03337fb1_83 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第八条（节选）　村民委员会、居民委员会应当依法协助人民政府管理宗教事务，
行动合法性核对
-/
def check_30bb351ee42a_8 : Rule := ⟨"村民委员会、居民委员会", .lawful, "依法", "协助人民政府管理宗教事务"⟩
theorem rule_30bb351ee42a_8 (e : Evidence) :
    review check_30bb351ee42a_8 e = .met ↔ fulfilled check_30bb351ee42a_8 e :=
  met_iff check_30bb351ee42a_8 e
example : tests check_30bb351ee42a_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第二十一条（节选）　宗教事务部门应当规范引导宗教团体以租赁、购买等方式，
办理程度核对
-/
def check_30bb351ee42a_21 : Rule := ⟨"宗教事务部门", .quality, "规范", "引导宗教团体以租赁、购买等方式"⟩
theorem rule_30bb351ee42a_21 (e : Evidence) :
    review check_30bb351ee42a_21 e = .met ↔ fulfilled check_30bb351ee42a_21 e :=
  met_iff check_30bb351ee42a_21 e
example : tests check_30bb351ee42a_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第五条（节选）　市和区、县人民政府应当合理配置教育资源，
办理程度核对
-/
def check_92bcc0147d61_5 : Rule := ⟨"市和区、县人民政府", .quality, "合理", "配置教育资源"⟩
theorem rule_92bcc0147d61_5 (e : Evidence) :
    review check_92bcc0147d61_5 e = .met ↔ fulfilled check_92bcc0147d61_5 e :=
  met_iff check_92bcc0147d61_5 e
example : tests check_92bcc0147d61_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第十三条（节选）　市和区、县人民政府应当依法保障外地来京务工农民子女中的适龄儿童、少年接受义务教育，
行动合法性核对
-/
def check_92bcc0147d61_13 : Rule := ⟨"市和区、县人民政府", .lawful, "依法", "保障外地来京务工农民子女中的适龄儿童、少年接受义务教育"⟩
theorem rule_92bcc0147d61_13 (e : Evidence) :
    review check_92bcc0147d61_13 e = .met ↔ fulfilled check_92bcc0147d61_13 e :=
  met_iff check_92bcc0147d61_13 e
example : tests check_92bcc0147d61_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第三十五条（节选）　教师应当按照规定履行教育教学职责。
行动与明示依据核对
-/
def check_92bcc0147d61_35 : Rule := ⟨"教师", .reference, "按照规定", "履行教育教学职责"⟩
theorem rule_92bcc0147d61_35 (e : Evidence) :
    review check_92bcc0147d61_35 e = .met ↔ fulfilled check_92bcc0147d61_35 e :=
  met_iff check_92bcc0147d61_35 e
example : tests check_92bcc0147d61_35 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第二十九条（节选）　对生活有特殊困难的缺乏劳动能力的妇女，分配遗产时，应当依法予以照顾。
行动合法性核对
-/
def check_608c67bfe4b5_29 : Rule := ⟨"对生活有特殊困难的缺乏劳动能力的妇女，分配遗产时，", .lawful, "依法", "予以照顾"⟩
theorem rule_608c67bfe4b5_29 (e : Evidence) :
    review check_608c67bfe4b5_29 e = .met ↔ fulfilled check_608c67bfe4b5_29 e :=
  met_iff check_608c67bfe4b5_29 e
example : tests check_608c67bfe4b5_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第十二条（节选）　各级总工会应当按照国家规定推动在平台企业、平台用工合作企业建立工会组织。
行动与明示依据核对
-/
def check_b6dee3f2f244_12 : Rule := ⟨"各级总工会", .reference, "按照国家规定", "推动在平台企业、平台用工合作企业建立工会组织"⟩
theorem rule_b6dee3f2f244_12 (e : Evidence) :
    review check_b6dee3f2f244_12 e = .met ↔ fulfilled check_b6dee3f2f244_12 e :=
  met_iff check_b6dee3f2f244_12 e
example : tests check_b6dee3f2f244_12 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第四十六条（节选）　具备社会团体法人资格的工会应当依法设立独立经费账户。
行动合法性核对
-/
def check_b6dee3f2f244_46 : Rule := ⟨"具备社会团体法人资格的工会", .lawful, "依法", "设立独立经费账户"⟩
theorem rule_b6dee3f2f244_46 (e : Evidence) :
    review check_b6dee3f2f244_46 e = .met ↔ fulfilled check_b6dee3f2f244_46 e :=
  met_iff check_b6dee3f2f244_46 e
example : tests check_b6dee3f2f244_46 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9d05f0ae2935
原文节选
第五十条（节选）　市人民政府及有关部门在制定老年人优待政策时，应当充分考虑老年残疾人的特殊需要，
办理程度核对
-/
def check_d4c0b22ca88a_50 : Rule := ⟨"市人民政府及有关部门在制定老年人优待政策时，", .quality, "充分", "考虑老年残疾人的特殊需要"⟩
theorem rule_d4c0b22ca88a_50 (e : Evidence) :
    review check_d4c0b22ca88a_50 e = .met ↔ fulfilled check_d4c0b22ca88a_50 e :=
  met_iff check_d4c0b22ca88a_50 e
example : tests check_d4c0b22ca88a_50 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第十七条（节选）　医疗保健机构应当按照规定建立儿童保健手册制度。
行动与明示依据核对
-/
def check_2d953da17fac_17 : Rule := ⟨"医疗保健机构", .reference, "按照规定", "建立儿童保健手册制度"⟩
theorem rule_2d953da17fac_17 (e : Evidence) :
    review check_2d953da17fac_17 e = .met ↔ fulfilled check_2d953da17fac_17 e :=
  met_iff check_2d953da17fac_17 e
example : tests check_2d953da17fac_17 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第十条（节选）　市和区、县人民政府及其相关部门应当依法保障民办学校的办学自主权，
行动合法性核对
-/
def check_637859406bb9_10 : Rule := ⟨"市和区、县人民政府及其相关部门", .lawful, "依法", "保障民办学校的办学自主权"⟩
theorem rule_637859406bb9_10 (e : Evidence) :
    review check_637859406bb9_10 e = .met ↔ fulfilled check_637859406bb9_10 e :=
  met_iff check_637859406bb9_10 e
example : tests check_637859406bb9_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第三十四条（节选）　城乡规划、重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目应当依法进行气候可行性论证。
行动合法性核对
-/
def check_de0bb4aa3ade_34 : Rule := ⟨"城乡规划、重点建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目", .lawful, "依法", "进行气候可行性论证"⟩
theorem rule_de0bb4aa3ade_34 (e : Evidence) :
    review check_de0bb4aa3ade_34 e = .met ↔ fulfilled check_de0bb4aa3ade_34 e :=
  met_iff check_de0bb4aa3ade_34 e
example : tests check_de0bb4aa3ade_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第三十八条（节选）　公用设施、公共场所的照明和大型建筑物装饰性景观照明及其控制系统应当优先使用节电的技术、产品和新能源，
行动优先性核对
-/
def check_5f0023bddd78_38 : Rule := ⟨"公用设施、公共场所的照明和大型建筑物装饰性景观照明及其控制系统", .priority, "优先", "使用节电的技术、产品和新能源"⟩
theorem rule_5f0023bddd78_38 (e : Evidence) :
    review check_5f0023bddd78_38 e = .met ↔ fulfilled check_5f0023bddd78_38 e :=
  met_iff check_5f0023bddd78_38 e
example : tests check_5f0023bddd78_38 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第三条（节选）　公民行使集会、游行、示威的权利，各级人民政府应当依法予以保障。
行动合法性核对
-/
def check_9b2965b41970_3 : Rule := ⟨"公民行使集会、游行、示威的权利，各级人民政府", .lawful, "依法", "予以保障"⟩
theorem rule_9b2965b41970_3 (e : Evidence) :
    review check_9b2965b41970_3 e = .met ↔ fulfilled check_9b2965b41970_3 e :=
  met_iff check_9b2965b41970_3 e
example : tests check_9b2965b41970_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c81e9f8d73352
原文节选
第十四条（节选）　市容环境卫生事业应当逐步实现环境卫生设施建设和专业作业服务的市场化、社会化。
办理程度核对
-/
def check_eece1816ecf7_14 : Rule := ⟨"市容环境卫生事业", .quality, "逐步", "实现环境卫生设施建设和专业作业服务的市场化、社会化"⟩
theorem rule_eece1816ecf7_14 (e : Evidence) :
    review check_eece1816ecf7_14 e = .met ↔ fulfilled check_eece1816ecf7_14 e :=
  met_iff check_eece1816ecf7_14 e
example : tests check_eece1816ecf7_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第二十六条（节选）　供电、供气、供热、供水等单位应当按照规定报送纳入能源资源消耗统计对象的民用建筑的用电、用气、用热、用水等结算数据。
行动与明示依据核对
-/
def check_869b4067cc8c_26 : Rule := ⟨"供电、供气、供热、供水等单位", .reference, "按照规定", "报送纳入能源资源消耗统计对象的民用建筑的用电、用气、用热、用水等结算数据"⟩
theorem rule_869b4067cc8c_26 (e : Evidence) :
    review check_869b4067cc8c_26 e = .met ↔ fulfilled check_869b4067cc8c_26 e :=
  met_iff check_869b4067cc8c_26 e
example : tests check_869b4067cc8c_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第三十九条（节选）　处置费用应当按照规定纳入建筑工程概预算。
行动与明示依据核对
-/
def check_869b4067cc8c_39 : Rule := ⟨"处置费用", .reference, "按照规定", "纳入建筑工程概预算"⟩
theorem rule_869b4067cc8c_39 (e : Evidence) :
    review check_869b4067cc8c_39 e = .met ↔ fulfilled check_869b4067cc8c_39 e :=
  met_iff check_869b4067cc8c_39 e
example : tests check_869b4067cc8c_39 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c8323dd86381e
原文节选
第二十六条（节选）　街道办事处、乡镇人民政府在接诉即办工作中应当充分发挥网格化管理作用，
办理程度核对
-/
def check_d0b8878945dc_26 : Rule := ⟨"街道办事处、乡镇人民政府在接诉即办工作中", .quality, "充分", "发挥网格化管理作用"⟩
theorem rule_d0b8878945dc_26 (e : Evidence) :
    review check_d0b8878945dc_26 e = .met ↔ fulfilled check_d0b8878945dc_26 e :=
  met_iff check_d0b8878945dc_26 e
example : tests check_d0b8878945dc_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c832a646e3831
原文节选
第十八条（节选）　旅馆、酒店应当按照无障碍设施工程建设标准配置一定比例的无障碍客房。
行动与明示依据核对
-/
def check_79c697495497_18 : Rule := ⟨"旅馆、酒店", .reference, "按照无障碍设施工程建设标准", "配置一定比例的无障碍客房"⟩
theorem rule_79c697495497_18 (e : Evidence) :
    review check_79c697495497_18 e = .met ↔ fulfilled check_79c697495497_18 e :=
  met_iff check_79c697495497_18 e
example : tests check_79c697495497_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第二十五条（节选）　市生态环境部门应当按照国家和本市要求建立本市非道路移动机械信息管理平台，
行动与明示依据核对
-/
def check_bb673a918136_25 : Rule := ⟨"市生态环境部门", .reference, "按照国家和本市要求", "建立本市非道路移动机械信息管理平台"⟩
theorem rule_bb673a918136_25 (e : Evidence) :
    review check_bb673a918136_25 e = .met ↔ fulfilled check_bb673a918136_25 e :=
  met_iff check_bb673a918136_25 e
example : tests check_bb673a918136_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016998ce77cf67fc
原文节选
第十九条（节选）　在制定供水、排水、供热、燃气、道路、桥梁、轨道交通、电力、通信等基础设施和其他建筑物、构筑物及其附属设施的工程建设标准和技术规范时，制定部门应当充分考虑气象灾害可能造成的影响，
办理程度核对
-/
def check_3672cad15814_19 : Rule := ⟨"在制定供水、排水、供热、燃气、道路、桥梁、轨道交通、电力、通信等基础设施和其他建筑物、构筑物及其附属设施的工程建设标准和技术规范时，制定部门", .quality, "充分", "考虑气象灾害可能造成的影响"⟩
theorem rule_3672cad15814_19 (e : Evidence) :
    review check_3672cad15814_19 e = .met ↔ fulfilled check_3672cad15814_19 e :=
  met_iff check_3672cad15814_19 e
example : tests check_3672cad15814_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第六十五条（节选）　市规划和自然资源部门和市水务部门应当依法加强监督管理和指导。
行动合法性核对
-/
def check_c07088b7d566_65 : Rule := ⟨"市规划和自然资源部门和市水务部门", .lawful, "依法", "加强监督管理和指导"⟩
theorem rule_c07088b7d566_65 (e : Evidence) :
    review check_c07088b7d566_65 e = .met ↔ fulfilled check_c07088b7d566_65 e :=
  met_iff check_c07088b7d566_65 e
example : tests check_c07088b7d566_65 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第七十二条（节选）　市、区水务部门应当按照管理权限组织编制排水和再生水规划，
行动与明示依据核对
-/
def check_c07088b7d566_72 : Rule := ⟨"市、区水务部门", .reference, "按照管理权限", "组织编制排水和再生水规划"⟩
theorem rule_c07088b7d566_72 (e : Evidence) :
    review check_c07088b7d566_72 e = .met ↔ fulfilled check_c07088b7d566_72 e :=
  met_iff check_c07088b7d566_72 e
example : tests check_c07088b7d566_72 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3dd12d4363
原文节选
第二十六条（节选）　河湖生态环境用水应当充分利用雨水和再生水。
办理程度核对
-/
def check_67ba9cb96090_26 : Rule := ⟨"河湖生态环境用水", .quality, "充分", "利用雨水和再生水"⟩
theorem rule_67ba9cb96090_26 (e : Evidence) :
    review check_67ba9cb96090_26 e = .met ↔ fulfilled check_67ba9cb96090_26 e :=
  met_iff check_67ba9cb96090_26 e
example : tests check_67ba9cb96090_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第七条（节选）　机关、团体、企业、事业等单位应当依法履行法律、法规规定的单位消防安全职责，
行动合法性核对
-/
def check_e9ae54ac125c_7 : Rule := ⟨"机关、团体、企业、事业等单位", .lawful, "依法", "履行法律、法规规定的单位消防安全职责"⟩
theorem rule_e9ae54ac125c_7 (e : Evidence) :
    review check_e9ae54ac125c_7 e = .met ↔ fulfilled check_e9ae54ac125c_7 e :=
  met_iff check_e9ae54ac125c_7 e
example : tests check_e9ae54ac125c_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市生态涵养区生态保护和绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017964b9440b255a
原文节选
第四十条（节选）　市规划和自然资源部门制定土地利用年度计划，应当优先保障生态涵养区公益事业、市政基础设施、乡村产业、险村险户搬迁等项目的建设用地需求。
行动优先性核对
-/
def check_3c0366df0d92_40 : Rule := ⟨"市规划和自然资源部门制定土地利用年度计划，", .priority, "优先", "保障生态涵养区公益事业、市政基础设施、乡村产业、险村险户搬迁等项目的建设用地需求"⟩
theorem rule_3c0366df0d92_40 (e : Evidence) :
    review check_3c0366df0d92_40 e = .met ↔ fulfilled check_3c0366df0d92_40 e :=
  met_iff check_3c0366df0d92_40 e
example : tests check_3c0366df0d92_40 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第八条（节选）　产生生活垃圾的单位和个人应当按照规定缴纳生活垃圾处理费。
行动与明示依据核对
-/
def check_1cbc7a1b3f49_8 : Rule := ⟨"产生生活垃圾的单位和个人", .reference, "按照规定", "缴纳生活垃圾处理费"⟩
theorem rule_1cbc7a1b3f49_8 (e : Evidence) :
    review check_1cbc7a1b3f49_8 e = .met ↔ fulfilled check_1cbc7a1b3f49_8 e :=
  met_iff check_1cbc7a1b3f49_8 e
example : tests check_1cbc7a1b3f49_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第四十条（节选）　生活垃圾分类管理责任人应当依法办理渣土消纳许可。
行动合法性核对
-/
def check_1cbc7a1b3f49_40 : Rule := ⟨"生活垃圾分类管理责任人", .lawful, "依法", "办理渣土消纳许可"⟩
theorem rule_1cbc7a1b3f49_40 (e : Evidence) :
    review check_1cbc7a1b3f49_40 e = .met ↔ fulfilled check_1cbc7a1b3f49_40 e :=
  met_iff check_1cbc7a1b3f49_40 e
example : tests check_1cbc7a1b3f49_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101801b5771cb069e
原文节选
第三十条（节选）　大型文化体育活动的主办方、承办方，应当依法加强知识产权保护，
行动合法性核对
-/
def check_37cf4ece56e5_30 : Rule := ⟨"大型文化体育活动的主办方、承办方，", .lawful, "依法", "加强知识产权保护"⟩
theorem rule_37cf4ece56e5_30 (e : Evidence) :
    review check_37cf4ece56e5_30 e = .met ↔ fulfilled check_37cf4ece56e5_30 e :=
  met_iff check_37cf4ece56e5_30 e
example : tests check_37cf4ece56e5_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第七条（节选）　勘查矿产资源应当依法缴纳探矿权使用费和探矿权价款；
行动合法性核对
-/
def check_d3a0e77d33e0_7 : Rule := ⟨"勘查矿产资源", .lawful, "依法", "缴纳探矿权使用费和探矿权价款"⟩
theorem rule_d3a0e77d33e0_7 (e : Evidence) :
    review check_d3a0e77d33e0_7 e = .met ↔ fulfilled check_d3a0e77d33e0_7 e :=
  met_iff check_d3a0e77d33e0_7 e
example : tests check_d3a0e77d33e0_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e47252c85
原文节选
第二十四条（节选）　对被破坏的生态环境，应当依照相关恢复标准进行生态恢复。
行动与明示依据核对
-/
def check_d3a0e77d33e0_24 : Rule := ⟨"对被破坏的生态环境，", .reference, "依照相关恢复标准", "进行生态恢复"⟩
theorem rule_d3a0e77d33e0_24 (e : Evidence) :
    review check_d3a0e77d33e0_24 e = .met ↔ fulfilled check_d3a0e77d33e0_24 e :=
  met_iff check_d3a0e77d33e0_24 e
example : tests check_d3a0e77d33e0_24 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a0e9521c
原文节选
第二十三条（节选）　天文馆、自然科学类博物馆、科技馆、青少年科技馆（活动中心）等专业科普场所，应当充分发挥科普教育功能，
办理程度核对
-/
def check_d02355c26278_23 : Rule := ⟨"天文馆、自然科学类博物馆、科技馆、青少年科技馆（活动中心）等专业科普场所，", .quality, "充分", "发挥科普教育功能"⟩
theorem rule_d02355c26278_23 (e : Evidence) :
    review check_d02355c26278_23 e = .met ↔ fulfilled check_d02355c26278_23 e :=
  met_iff check_d02355c26278_23 e
example : tests check_d02355c26278_23 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第四十八条（节选）　森林和野生动物类型自然保护区的保护，应当科学确定适宜的保护范围，
办理程度核对
-/
def check_0073d439641f_48 : Rule := ⟨"森林和野生动物类型自然保护区的保护，", .quality, "科学", "确定适宜的保护范围"⟩
theorem rule_0073d439641f_48 (e : Evidence) :
    review check_0073d439641f_48 e = .met ↔ fulfilled check_0073d439641f_48 e :=
  met_iff check_0073d439641f_48 e
example : tests check_0073d439641f_48 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第三十一条（节选）　报刊、广播、电视、电影等部门，应当积极宣传敬老、养老的传统美德，
办理程度核对
-/
def check_e5aafec255f5_31 : Rule := ⟨"报刊、广播、电视、电影等部门，", .quality, "积极", "宣传敬老、养老的传统美德"⟩
theorem rule_e5aafec255f5_31 (e : Evidence) :
    review check_e5aafec255f5_31 e = .met ↔ fulfilled check_e5aafec255f5_31 e :=
  met_iff check_e5aafec255f5_31 e
example : tests check_e5aafec255f5_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市自动驾驶汽车条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944eefd46737e1
原文节选
第十六条（节选）　市、区人民政府及其有关部门制定自动驾驶汽车政策措施应当充分听取自动驾驶汽车相关企业和专业机构意见，
办理程度核对
-/
def check_ef82b6b0f7fb_16 : Rule := ⟨"市、区人民政府及其有关部门制定自动驾驶汽车政策措施", .quality, "充分", "听取自动驾驶汽车相关企业和专业机构意见"⟩
theorem rule_ef82b6b0f7fb_16 (e : Evidence) :
    review check_ef82b6b0f7fb_16 e = .met ↔ fulfilled check_ef82b6b0f7fb_16 e :=
  met_iff check_ef82b6b0f7fb_16 e
example : tests check_ef82b6b0f7fb_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bed89c50cce
原文节选
第三十五条（节选）　区人民政府和街道办事处应当依法保障居民委员会办公用房和社区服务设施，
行动合法性核对
-/
def check_bb64a57ec8c1_35 : Rule := ⟨"区人民政府和街道办事处", .lawful, "依法", "保障居民委员会办公用房和社区服务设施"⟩
theorem rule_bb64a57ec8c1_35 (e : Evidence) :
    review check_bb64a57ec8c1_35 e = .met ↔ fulfilled check_bb64a57ec8c1_35 e :=
  met_iff check_bb64a57ec8c1_35 e
example : tests check_bb64a57ec8c1_35 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第四条（节选）　为轨道交通提供电力、供水、排水、供热、供气、通信等服务的单位，应当优先保障轨道交通运营安全的需要。
行动优先性核对
-/
def check_74c873796ae2_4 : Rule := ⟨"为轨道交通提供电力、供水、排水、供热、供气、通信等服务的单位，", .priority, "优先", "保障轨道交通运营安全的需要"⟩
theorem rule_74c873796ae2_4 (e : Evidence) :
    review check_74c873796ae2_4 e = .met ↔ fulfilled check_74c873796ae2_4 e :=
  met_iff check_74c873796ae2_4 e
example : tests check_74c873796ae2_4 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第七条（节选）　市、区人民政府及其有关部门、新闻媒体、学校应当积极组织开展野生动物保护和公共卫生安全宣传、教育，
办理程度核对
-/
def check_57c160480a31_7 : Rule := ⟨"市、区人民政府及其有关部门、新闻媒体、学校", .quality, "积极", "组织开展野生动物保护和公共卫生安全宣传、教育"⟩
theorem rule_57c160480a31_7 (e : Evidence) :
    review check_57c160480a31_7 e = .met ↔ fulfilled check_57c160480a31_7 e :=
  met_iff check_57c160480a31_7 e
example : tests check_57c160480a31_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《北京市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b564019aed9f612439f8
原文节选
第十六条（节选）　在长城的保护范围和建设控制地带内，任何单位和个人应当依法保护长城周边山体、水体和植被等生态环境，
行动合法性核对
-/
def check_d89de885c8e2_16 : Rule := ⟨"在长城的保护范围和建设控制地带内，任何单位和个人", .lawful, "依法", "保护长城周边山体、水体和植被等生态环境"⟩
theorem rule_d89de885c8e2_16 (e : Evidence) :
    review check_d89de885c8e2_16 e = .met ↔ fulfilled check_d89de885c8e2_16 e :=
  met_iff check_d89de885c8e2_16 e
example : tests check_d89de885c8e2_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
