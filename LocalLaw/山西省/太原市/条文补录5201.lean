import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《太原市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281385e75417
原文节选
第二十一条（节选）　住房公积金本息，按照国家有关规定，免缴个人所得税。
单类引用要求核对
-/
def check_9910a0d76cfa_21 : Rule :=
  ⟨"住房公积金本息，", "按照国家有关规定", .national, none, "免缴个人所得税"⟩
theorem rule_9910a0d76cfa_21 (e : Evidence) :
    review check_9910a0d76cfa_21 e = .conforms ↔ aligned check_9910a0d76cfa_21 e :=
  aligned_iff check_9910a0d76cfa_21 e
example : tests check_9910a0d76cfa_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第十五条（节选）　鼓励企业及其他组织增加研究开发和技术创新的投入，其研究开发费用按照国家规定计入成本，并享受相应的优惠政策。
单类引用要求核对
-/
def check_1a7ec86dc159_15 : Rule :=
  ⟨"鼓励企业及其他组织增加研究开发和技术创新的投入，其研究开发费用", "按照国家规定", .national, none, "计入成本，并享受相应的优惠政策"⟩
theorem rule_1a7ec86dc159_15 (e : Evidence) :
    review check_1a7ec86dc159_15 e = .conforms ↔ aligned check_1a7ec86dc159_15 e :=
  aligned_iff check_1a7ec86dc159_15 e
example : tests check_1a7ec86dc159_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第四十三条（节选）　任何单位和个人利用农村自建房从事违法经营活动的，由查处部门计入信用记录，并依据相关法律法规规定予以公示。
两类引用要求核对
-/
def check_76cfd516c917_43 : Rule :=
  ⟨"任何单位和个人利用农村自建房从事违法经营活动的，由查处部门计入信用记录，并", "依据相关法律法规规定", .laws, (some .regulations), "予以公示"⟩
theorem rule_76cfd516c917_43 (e : Evidence) :
    review check_76cfd516c917_43 e = .conforms ↔ aligned check_76cfd516c917_43 e :=
  aligned_iff check_76cfd516c917_43 e
example : tests check_76cfd516c917_43 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第二十一条（节选）　境外机构、个人利用城乡建设档案的，按照有关法律规定办理。
单类引用要求核对
-/
def check_3241ce50f9c9_21 : Rule :=
  ⟨"境外机构、个人利用城乡建设档案的，", "按照有关法律规定", .laws, none, "办理"⟩
theorem rule_3241ce50f9c9_21 (e : Evidence) :
    review check_3241ce50f9c9_21 e = .conforms ↔ aligned check_3241ce50f9c9_21 e :=
  aligned_iff check_3241ce50f9c9_21 e
example : tests check_3241ce50f9c9_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第三十一条（节选）　房产权属档案的管理，按照国家有关规定执行。
单类引用要求核对
-/
def check_3241ce50f9c9_31 : Rule :=
  ⟨"房产权属档案的管理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_3241ce50f9c9_31 (e : Evidence) :
    review check_3241ce50f9c9_31 e = .conforms ↔ aligned check_3241ce50f9c9_31 e :=
  aligned_iff check_3241ce50f9c9_31 e
example : tests check_3241ce50f9c9_31 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第四十七条（节选）　房地产中介服务从业人员，应当按照国家有关规定，取得相应的执业资格证书，在申请注册后，方可从事中介服务活动。
单类引用要求核对
-/
def check_e25811167d23_47 : Rule :=
  ⟨"房地产中介服务从业人员，应当", "按照国家有关规定", .national, none, "取得相应的执业资格证书，在申请注册后，方可从事中介服务活动"⟩
theorem rule_e25811167d23_47 (e : Evidence) :
    review check_e25811167d23_47 e = .conforms ↔ aligned check_e25811167d23_47 e :=
  aligned_iff check_e25811167d23_47 e
example : tests check_e25811167d23_47 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第十九条（节选）　城市污水集中处理设施的运营单位按照国家规定向排污者提供污水处理的有偿服务，收取污水处理费用。
单类引用要求核对
-/
def check_67c417e9b154_19 : Rule :=
  ⟨"城市污水集中处理设施的运营单位", "按照国家规定", .national, none, "向排污者提供污水处理的有偿服务，收取污水处理费用"⟩
theorem rule_67c417e9b154_19 (e : Evidence) :
    review check_67c417e9b154_19 e = .conforms ↔ aligned check_67c417e9b154_19 e :=
  aligned_iff check_67c417e9b154_19 e
example : tests check_67c417e9b154_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第十五条（节选）　因见义勇为负伤符合评残条件的,由民政部门按照国家有关规定报批,并按国家有关规定给予抚恤。
单类引用要求核对
-/
def check_86a89776543f_15 : Rule :=
  ⟨"因见义勇为负伤符合评残条件的,由民政部门", "按照国家有关规定", .national, none, "报批,并按国家有关规定给予抚恤"⟩
theorem rule_86a89776543f_15 (e : Evidence) :
    review check_86a89776543f_15 e = .conforms ↔ aligned check_86a89776543f_15 e :=
  aligned_iff check_86a89776543f_15 e
example : tests check_86a89776543f_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第二十八条（节选）　学前教育机构的举办者应当按照国家规定为工作人员缴纳社会保险费。
单类引用要求核对
-/
def check_b700a3725558_28 : Rule :=
  ⟨"学前教育机构的举办者应当", "按照国家规定", .national, none, "为工作人员缴纳社会保险费"⟩
theorem rule_b700a3725558_28 (e : Evidence) :
    review check_b700a3725558_28 e = .conforms ↔ aligned check_b700a3725558_28 e :=
  aligned_iff check_b700a3725558_28 e
example : tests check_b700a3725558_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第一条（节选）　为了加强崛山围山景区的建设和管理，合理开发利用景区资源，建设国家级风景名胜区，根据有关法律、法规的规定，结合我市实际，制定本办法。
两类引用要求核对
-/
def check_bf479d4cf2c6_1 : Rule :=
  ⟨"为了加强崛山围山景区的建设和管理，合理开发利用景区资源，建设国家级风景名胜区，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合我市实际，制定本办法"⟩
theorem rule_bf479d4cf2c6_1 (e : Evidence) :
    review check_bf479d4cf2c6_1 e = .conforms ↔ aligned check_bf479d4cf2c6_1 e :=
  aligned_iff check_bf479d4cf2c6_1 e
example : tests check_bf479d4cf2c6_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第一条（节选）　为了规范本市户外广告设施的设置和管理，提高城市管理水平，根据有关法律、法规的规定，结合本市实际，制定本办法。
两类引用要求核对
-/
def check_ade98f2ce3fb_1 : Rule :=
  ⟨"为了规范本市户外广告设施的设置和管理，提高城市管理水平，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际，制定本办法"⟩
theorem rule_ade98f2ce3fb_1 (e : Evidence) :
    review check_ade98f2ce3fb_1 e = .conforms ↔ aligned check_ade98f2ce3fb_1 e :=
  aligned_iff check_ade98f2ce3fb_1 e
example : tests check_ade98f2ce3fb_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第二十七条（节选）　工程质量的验收按照国家有关规定执行。
单类引用要求核对
-/
def check_ade98f2ce3fb_27 : Rule :=
  ⟨"工程质量的验收", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_ade98f2ce3fb_27 (e : Evidence) :
    review check_ade98f2ce3fb_27 e = .conforms ↔ aligned check_ade98f2ce3fb_27 e :=
  aligned_iff check_ade98f2ce3fb_27 e
example : tests check_ade98f2ce3fb_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第二十八条（节选）　森林火灾信息由市、县（市、区）人民政府森林防火指挥机构或者林业主管部门依照法律法规的规定向社会发布。
两类引用要求核对
-/
def check_79e935a19015_28 : Rule :=
  ⟨"森林火灾信息由市、县（市、区）人民政府森林防火指挥机构或者林业主管部门", "依照法律法规的规定", .laws, (some .regulations), "向社会发布"⟩
theorem rule_79e935a19015_28 (e : Evidence) :
    review check_79e935a19015_28 e = .conforms ↔ aligned check_79e935a19015_28 e :=
  aligned_iff check_79e935a19015_28 e
example : tests check_79e935a19015_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《太原市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c5ce35d83
原文节选
第九条（节选）　鼓励社会组织和公民为法律援助事业提供捐助，捐助人按照国家有关规定享受税收优惠政策。
单类引用要求核对
-/
def check_7b021c09fea8_9 : Rule :=
  ⟨"鼓励社会组织和公民为法律援助事业提供捐助，捐助人", "按照国家有关规定", .national, none, "享受税收优惠政策"⟩
theorem rule_7b021c09fea8_9 (e : Evidence) :
    review check_7b021c09fea8_9 e = .conforms ↔ aligned check_7b021c09fea8_9 e :=
  aligned_iff check_7b021c09fea8_9 e
example : tests check_7b021c09fea8_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第四十一条（节选）　外国人、无国籍人和香港、澳门特别行政区居民、台湾地区居民按照国家有关规定办理。
单类引用要求核对
-/
def check_66864027d765_41 : Rule :=
  ⟨"外国人、无国籍人和香港、澳门特别行政区居民、台湾地区居民", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_66864027d765_41 (e : Evidence) :
    review check_66864027d765_41 e = .conforms ↔ aligned check_66864027d765_41 e :=
  aligned_iff check_66864027d765_41 e
example : tests check_66864027d765_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
