import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第十二条（节选）　中小学校的建设用地面积标准，按照国家、省的有关规定执行。
两类引用要求核对
-/
def check_ac34d7313b31_12 : Rule :=
  ⟨"中小学校的建设用地面积标准，", "按照国家、省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_ac34d7313b31_12 (e : Evidence) :
    review check_ac34d7313b31_12 e = .conforms ↔ aligned check_ac34d7313b31_12 e :=
  aligned_iff check_ac34d7313b31_12 e
example : tests check_ac34d7313b31_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第十三条（节选）　新建、扩建中小学校的用地，应当按照国家有关规定优先供给。
单类引用要求核对
-/
def check_ac34d7313b31_13 : Rule :=
  ⟨"新建、扩建中小学校的用地，应当", "按照国家有关规定", .national, none, "优先供给"⟩
theorem rule_ac34d7313b31_13 (e : Evidence) :
    review check_ac34d7313b31_13 e = .conforms ↔ aligned check_ac34d7313b31_13 e :=
  aligned_iff check_ac34d7313b31_13 e
example : tests check_ac34d7313b31_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市商品流通市场建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da59671942
原文节选
第十七条（节选）　设立期货等形式交易市场依照国家、省有关规定办理。
两类引用要求核对
-/
def check_6334d38d8d0a_17 : Rule :=
  ⟨"设立期货等形式交易市场", "依照国家、省有关规定", .national, (some .provincial), "办理"⟩
theorem rule_6334d38d8d0a_17 (e : Evidence) :
    review check_6334d38d8d0a_17 e = .conforms ↔ aligned check_6334d38d8d0a_17 e :=
  aligned_iff check_6334d38d8d0a_17 e
example : tests check_6334d38d8d0a_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第十九条（节选）　使用集体经营性建设用地开发利用地下空间的，按照国家有关规定办理。
单类引用要求核对
-/
def check_6ec6308781b3_19 : Rule :=
  ⟨"使用集体经营性建设用地开发利用地下空间的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_6ec6308781b3_19 (e : Evidence) :
    review check_6ec6308781b3_19 e = .conforms ↔ aligned check_6ec6308781b3_19 e :=
  aligned_iff check_6ec6308781b3_19 e
example : tests check_6ec6308781b3_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市城市公有房产管理暂行办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128479ed806b4
原文节选
第十二条（节选）　房产所有权单位和房产经营单位，依法可以将房产出租、出售或用房产与国内其他经济组织合资经营工业、商业和服务业等，也可以依照法律的规定，用房产与外国企业及其他经济组织或个人进行各种形式的经济合作。
单类引用要求核对
-/
def check_4b8f453a6c21_12 : Rule :=
  ⟨"房产所有权单位和房产经营单位，依法可以将房产出租、出售或用房产与国内其他经济组织合资经营工业、商业和服务业等，也可以", "依照法律的规定", .laws, none, "用房产与外国企业及其他经济组织或个人进行各种形式的经济合作"⟩
theorem rule_4b8f453a6c21_12 (e : Evidence) :
    review check_4b8f453a6c21_12 e = .conforms ↔ aligned check_4b8f453a6c21_12 e :=
  aligned_iff check_4b8f453a6c21_12 e
example : tests check_4b8f453a6c21_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第二条（节选）　森林、林地、林木的管理，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_12abdb80a507_2 : Rule :=
  ⟨"森林、林地、林木的管理，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_12abdb80a507_2 (e : Evidence) :
    review check_12abdb80a507_2 e = .conforms ↔ aligned check_12abdb80a507_2 e :=
  aligned_iff check_12abdb80a507_2 e
example : tests check_12abdb80a507_2 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第三十三条（节选）　对古树名木的保护，依照国家和本市的有关规定执行。
两类引用要求核对
-/
def check_12abdb80a507_33 : Rule :=
  ⟨"对古树名木的保护，", "依照国家和本市的有关规定", .national, (some .municipal), "执行"⟩
theorem rule_12abdb80a507_33 (e : Evidence) :
    review check_12abdb80a507_33 e = .conforms ↔ aligned check_12abdb80a507_33 e :=
  aligned_iff check_12abdb80a507_33 e
example : tests check_12abdb80a507_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第十五条（节选）　确需修改的，按照有关法律、法规的规定进行。
两类引用要求核对
-/
def check_f8e0212388ad_15 : Rule :=
  ⟨"确需修改的，", "按照有关法律、法规的规定", .laws, (some .regulations), "进行"⟩
theorem rule_f8e0212388ad_15 (e : Evidence) :
    review check_f8e0212388ad_15 e = .conforms ↔ aligned check_f8e0212388ad_15 e :=
  aligned_iff check_f8e0212388ad_15 e
example : tests check_f8e0212388ad_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a19520904
原文节选
第十三条（节选）　被依法没收的其他烟草专卖品应当公开拍卖或者交由指定的烟草公司按照国家规定价格收购,拍卖款、收购款由原没收部门上缴国库。
单类引用要求核对
-/
def check_0c68bfe09d54_13 : Rule :=
  ⟨"被依法没收的其他烟草专卖品应当公开拍卖或者交由指定的烟草公司", "按照国家规定", .national, none, "价格收购,拍卖款、收购款由原没收部门上缴国库"⟩
theorem rule_0c68bfe09d54_13 (e : Evidence) :
    review check_0c68bfe09d54_13 e = .conforms ↔ aligned check_0c68bfe09d54_13 e :=
  aligned_iff check_0c68bfe09d54_13 e
example : tests check_0c68bfe09d54_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市审计监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe05dab703d
原文节选
第十一条（节选）　按照国家、省有关规定，市审计机关经批准可以对本地法人金融机构、金融组织的财务收支依法进行审计监督。
两类引用要求核对
-/
def check_f4da8b1917eb_11 : Rule :=
  ⟨"", "按照国家、省有关规定", .national, (some .provincial), "市审计机关经批准可以对本地法人金融机构、金融组织的财务收支依法进行审计监督"⟩
theorem rule_f4da8b1917eb_11 (e : Evidence) :
    review check_f4da8b1917eb_11 e = .conforms ↔ aligned check_f4da8b1917eb_11 e :=
  aligned_iff check_f4da8b1917eb_11 e
example : tests check_f4da8b1917eb_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第三十六条（节选）　为保护、利用风景名胜资源，确需征收、征用集体所有的土地、山林或者个人所有的林木、房屋等财产的，应当按照法律、法规的规定进行，并应当依法给予补偿。
两类引用要求核对
-/
def check_2825c2053589_36 : Rule :=
  ⟨"为保护、利用风景名胜资源，确需征收、征用集体所有的土地、山林或者个人所有的林木、房屋等财产的，应当", "按照法律、法规的规定", .laws, (some .regulations), "进行，并应当依法给予补偿"⟩
theorem rule_2825c2053589_36 (e : Evidence) :
    review check_2825c2053589_36 e = .conforms ↔ aligned check_2825c2053589_36 e :=
  aligned_iff check_2825c2053589_36 e
example : tests check_2825c2053589_36 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第十八条（节选）　以建筑废弃物为原料从事生产经营活动的，按照国家有关规定享受税收优惠政策。
单类引用要求核对
-/
def check_47a0a6bebe7d_18 : Rule :=
  ⟨"以建筑废弃物为原料从事生产经营活动的，", "按照国家有关规定", .national, none, "享受税收优惠政策"⟩
theorem rule_47a0a6bebe7d_18 (e : Evidence) :
    review check_47a0a6bebe7d_18 e = .conforms ↔ aligned check_47a0a6bebe7d_18 e :=
  aligned_iff check_47a0a6bebe7d_18 e
example : tests check_47a0a6bebe7d_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市无规定动物疫病区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3e9a633f0
原文节选
第二十七条（节选）　对在动物疫病预防和控制、扑灭过程中强制扑杀的动物、销毁的动物产品和相关物品，按照国家规定给予补偿。
单类引用要求核对
-/
def check_628777519e11_27 : Rule :=
  ⟨"对在动物疫病预防和控制、扑灭过程中强制扑杀的动物、销毁的动物产品和相关物品，", "按照国家规定", .national, none, "给予补偿"⟩
theorem rule_628777519e11_27 (e : Evidence) :
    review check_628777519e11_27 e = .conforms ↔ aligned check_628777519e11_27 e :=
  aligned_iff check_628777519e11_27 e
example : tests check_628777519e11_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4234b5013f
原文节选
第五十条（节选）　拖拉机、联合收割机驾驶员培训经营及其管理按照国家有关规定执行。
单类引用要求核对
-/
def check_9b9ed1827e16_50 : Rule :=
  ⟨"拖拉机、联合收割机驾驶员培训经营及其管理", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_9b9ed1827e16_50 (e : Evidence) :
    review check_9b9ed1827e16_50 e = .conforms ↔ aligned check_9b9ed1827e16_50 e :=
  aligned_iff check_9b9ed1827e16_50 e
example : tests check_9b9ed1827e16_50 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第十四条（节选）　具体按照国家、省有关规定执行。
两类引用要求核对
-/
def check_f571ba7bf12b_14 : Rule :=
  ⟨"具体", "按照国家、省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_f571ba7bf12b_14 (e : Evidence) :
    review check_f571ba7bf12b_14 e = .conforms ↔ aligned check_f571ba7bf12b_14 e :=
  aligned_iff check_f571ba7bf12b_14 e
example : tests check_f571ba7bf12b_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c28914086c
原文节选
第三十五条（节选）　沿河（海）、跨河（海）、穿河（海）、穿堤的管道燃气设施安全保护范围根据国家有关规定确定。
单类引用要求核对
-/
def check_802428894222_35 : Rule :=
  ⟨"沿河（海）、跨河（海）、穿河（海）、穿堤的管道燃气设施安全保护范围", "根据国家有关规定", .national, none, "确定"⟩
theorem rule_802428894222_35 (e : Evidence) :
    review check_802428894222_35 e = .conforms ↔ aligned check_802428894222_35 e :=
  aligned_iff check_802428894222_35 e
example : tests check_802428894222_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第三条（节选）　突发事件的等级和分级标准按照国家有关规定执行。
单类引用要求核对
-/
def check_4cd48f082797_3 : Rule :=
  ⟨"突发事件的等级和分级标准", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_4cd48f082797_3 (e : Evidence) :
    review check_4cd48f082797_3 e = .conforms ↔ aligned check_4cd48f082797_3 e :=
  aligned_iff check_4cd48f082797_3 e
example : tests check_4cd48f082797_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第三十二条（节选）　有关重大事实不清，需要开展特定问题调查的，依照相关法律规定进行。
单类引用要求核对
-/
def check_b6efe121ab1a_32 : Rule :=
  ⟨"有关重大事实不清，需要开展特定问题调查的，", "依照相关法律规定", .laws, none, "进行"⟩
theorem rule_b6efe121ab1a_32 (e : Evidence) :
    review check_b6efe121ab1a_32 e = .conforms ↔ aligned check_b6efe121ab1a_32 e :=
  aligned_iff check_b6efe121ab1a_32 e
example : tests check_b6efe121ab1a_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
