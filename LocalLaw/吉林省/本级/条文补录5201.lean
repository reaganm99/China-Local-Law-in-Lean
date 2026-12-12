import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第七十三条（节选）　有关部门应当完善具体措施，按照国家有关规定为境外人员入境住宿、出行、支付等提供便利。
单类引用要求核对
-/
def check_f3f86511181f_73 : Rule :=
  ⟨"有关部门应当完善具体措施，", "按照国家有关规定", .national, none, "为境外人员入境住宿、出行、支付等提供便利"⟩
theorem rule_f3f86511181f_73 (e : Evidence) :
    review check_f3f86511181f_73 e = .conforms ↔ aligned check_f3f86511181f_73 e :=
  aligned_iff check_f3f86511181f_73 e
example : tests check_f3f86511181f_73 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821a1d7636c
原文节选
第八条（节选）　省人民政府对在全民阅读促进工作中做出突出贡献的组织、家庭和个人，按照国家和省的有关规定，给予表彰奖励。
两类引用要求核对
-/
def check_e2c4a707c4fe_8 : Rule :=
  ⟨"省人民政府对在全民阅读促进工作中做出突出贡献的组织、家庭和个人，", "按照国家和省的有关规定", .national, (some .provincial), "给予表彰奖励"⟩
theorem rule_e2c4a707c4fe_8 (e : Evidence) :
    review check_e2c4a707c4fe_8 e = .conforms ↔ aligned check_e2c4a707c4fe_8 e :=
  aligned_iff check_e2c4a707c4fe_8 e
example : tests check_e2c4a707c4fe_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省兵役工作若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8905427d1
原文节选
第十九条（节选）　农村的民兵、预备役人员训练费用，实行费改税的，按照国家和省有关规定执行；
两类引用要求核对
-/
def check_d11e8bc92dbf_19 : Rule :=
  ⟨"农村的民兵、预备役人员训练费用，实行费改税的，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_d11e8bc92dbf_19 (e : Evidence) :
    review check_d11e8bc92dbf_19 e = .conforms ↔ aligned check_d11e8bc92dbf_19 e :=
  aligned_iff check_d11e8bc92dbf_19 e
example : tests check_d11e8bc92dbf_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第十二条（节选）　对养老服务工作成绩显著的单位、组织和个人，县级以上人民政府和有关部门按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_7b8e5a0b6768_12 : Rule :=
  ⟨"对养老服务工作成绩显著的单位、组织和个人，县级以上人民政府和有关部门", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_7b8e5a0b6768_12 (e : Evidence) :
    review check_7b8e5a0b6768_12 e = .conforms ↔ aligned check_7b8e5a0b6768_12 e :=
  aligned_iff check_7b8e5a0b6768_12 e
example : tests check_7b8e5a0b6768_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f051e9425ed0
原文节选
第五十四条（节选）　对与养老服务机构有关的行政事业性收费，按照国家和省有关规定予以减免。
两类引用要求核对
-/
def check_7b8e5a0b6768_54 : Rule :=
  ⟨"对与养老服务机构有关的行政事业性收费，", "按照国家和省有关规定", .national, (some .provincial), "予以减免"⟩
theorem rule_7b8e5a0b6768_54 (e : Evidence) :
    review check_7b8e5a0b6768_54 e = .conforms ↔ aligned check_7b8e5a0b6768_54 e :=
  aligned_iff check_7b8e5a0b6768_54 e
example : tests check_7b8e5a0b6768_54 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第三十九条（节选）　农业机械安全事故责任的认定以及损害赔偿等，按照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_5659c0141131_39 : Rule :=
  ⟨"农业机械安全事故责任的认定以及损害赔偿等，", "按照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_5659c0141131_39 (e : Evidence) :
    review check_5659c0141131_39 e = .conforms ↔ aligned check_5659c0141131_39 e :=
  aligned_iff check_5659c0141131_39 e
example : tests check_5659c0141131_39 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285859fc17af
原文节选
第十二条（节选）　调解不成的，按照有关法律、法规的规定处理。
两类引用要求核对
-/
def check_4837add5bd72_12 : Rule :=
  ⟨"调解不成的，", "按照有关法律、法规的规定", .laws, (some .regulations), "处理"⟩
theorem rule_4837add5bd72_12 (e : Evidence) :
    review check_4837add5bd72_12 e = .conforms ↔ aligned check_4837add5bd72_12 e :=
  aligned_iff check_4837add5bd72_12 e
example : tests check_4837add5bd72_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第八条（节选）　依法设立博物馆或者向博物馆提供捐赠的，按照国家有关规定享受税收优惠。
单类引用要求核对
-/
def check_c585ace03d55_8 : Rule :=
  ⟨"依法设立博物馆或者向博物馆提供捐赠的，", "按照国家有关规定", .national, none, "享受税收优惠"⟩
theorem rule_c585ace03d55_8 (e : Evidence) :
    review check_c585ace03d55_8 e = .conforms ↔ aligned check_c585ace03d55_8 e :=
  aligned_iff check_c585ace03d55_8 e
example : tests check_c585ace03d55_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第八条（节选）　申报国家历史文化名城以及中国历史文化名镇、名村，按照国家有关规定执行。
单类引用要求核对
-/
def check_cb72b751a051_8 : Rule :=
  ⟨"申报国家历史文化名城以及中国历史文化名镇、名村，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_cb72b751a051_8 (e : Evidence) :
    review check_cb72b751a051_8 e = .conforms ↔ aligned check_cb72b751a051_8 e :=
  aligned_iff check_cb72b751a051_8 e
example : tests check_cb72b751a051_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第十条（节选）　符合条件的镇、村庄，可以按照国家和省有关规定申报历史文化名镇、名村。
两类引用要求核对
-/
def check_cb72b751a051_10 : Rule :=
  ⟨"符合条件的镇、村庄，可以", "按照国家和省有关规定", .national, (some .provincial), "申报历史文化名镇、名村"⟩
theorem rule_cb72b751a051_10 (e : Evidence) :
    review check_cb72b751a051_10 e = .conforms ↔ aligned check_cb72b751a051_10 e :=
  aligned_iff check_cb72b751a051_10 e
example : tests check_cb72b751a051_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第十一条（节选）　保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的区域，可以按照国家和省有关规定划定为历史文化街区。
两类引用要求核对
-/
def check_cb72b751a051_11 : Rule :=
  ⟨"保存文物特别丰富、历史建筑集中成片、能够较完整和真实地体现传统格局和历史风貌，并具有一定规模的区域，可以", "按照国家和省有关规定", .national, (some .provincial), "划定为历史文化街区"⟩
theorem rule_cb72b751a051_11 (e : Evidence) :
    review check_cb72b751a051_11 e = .conforms ↔ aligned check_cb72b751a051_11 e :=
  aligned_iff check_cb72b751a051_11 e
example : tests check_cb72b751a051_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第十九条（节选）　实行耕地保护补偿激励制度，具体按照国家和省有关规定执行。
两类引用要求核对
-/
def check_818527fe48c0_19 : Rule :=
  ⟨"实行耕地保护补偿激励制度，具体", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_818527fe48c0_19 (e : Evidence) :
    review check_818527fe48c0_19 e = .conforms ↔ aligned check_818527fe48c0_19 e :=
  aligned_iff check_818527fe48c0_19 e
example : tests check_818527fe48c0_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
原文节选
第二十条（节选）　组织编纂的地方志工作机构依照国家有关规定付给编纂人员适当的稿酬或者报酬，具体办法由省人民政府制定。
单类引用要求核对
-/
def check_c89f8631037f_20 : Rule :=
  ⟨"组织编纂的地方志工作机构", "依照国家有关规定", .national, none, "付给编纂人员适当的稿酬或者报酬，具体办法由省人民政府制定"⟩
theorem rule_c89f8631037f_20 (e : Evidence) :
    review check_c89f8631037f_20 e = .conforms ↔ aligned check_c89f8631037f_20 e :=
  aligned_iff check_c89f8631037f_20 e
example : tests check_c89f8631037f_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285188621143
原文节选
第三十七条（节选）　地质灾害治理工程的勘查、设计、施工和监理单位的资质审批按照国家有关规定执行。
单类引用要求核对
-/
def check_2d8205710ad5_37 : Rule :=
  ⟨"地质灾害治理工程的勘查、设计、施工和监理单位的资质审批", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_2d8205710ad5_37 (e : Evidence) :
    review check_2d8205710ad5_37 e = .conforms ↔ aligned check_2d8205710ad5_37 e :=
  aligned_iff check_2d8205710ad5_37 e
example : tests check_2d8205710ad5_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第十一条（节选）　城镇饮用水水源地的核准公布，由省人民政府水行政主管部门按照国家有关规定执行。
单类引用要求核对
-/
def check_38d11e89674b_11 : Rule :=
  ⟨"城镇饮用水水源地的核准公布，由省人民政府水行政主管部门", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_38d11e89674b_11 (e : Evidence) :
    review check_38d11e89674b_11 e = .conforms ↔ aligned check_38d11e89674b_11 e :=
  aligned_iff check_38d11e89674b_11 e
example : tests check_38d11e89674b_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省大数据条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a31c6946943
原文节选
第七十五条（节选）　符合条件的大数据企事业单位，按照国家和省有关规定享受电价优惠政策；
两类引用要求核对
-/
def check_d64efb7df639_75 : Rule :=
  ⟨"符合条件的大数据企事业单位，", "按照国家和省有关规定", .national, (some .provincial), "享受电价优惠政策"⟩
theorem rule_d64efb7df639_75 (e : Evidence) :
    review check_d64efb7df639_75 e = .conforms ↔ aligned check_d64efb7df639_75 e :=
  aligned_iff check_d64efb7df639_75 e
example : tests check_d64efb7df639_75 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第十四条（节选）　人事部门和农业技术推广行政管理部门，对农业技术推广机构的专业技术人员，要按照国家和省有关规定考核评定专业技术职称。
两类引用要求核对
-/
def check_d713a09afa9a_14 : Rule :=
  ⟨"人事部门和农业技术推广行政管理部门，对农业技术推广机构的专业技术人员，要", "按照国家和省有关规定", .national, (some .provincial), "考核评定专业技术职称"⟩
theorem rule_d713a09afa9a_14 (e : Evidence) :
    review check_d713a09afa9a_14 e = .conforms ↔ aligned check_d713a09afa9a_14 e :=
  aligned_iff check_d713a09afa9a_14 e
example : tests check_d713a09afa9a_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第十四条（节选）　国有企业职工代表大会是企业实行民主管理的基本形式，是职工行使民主管理权力的机构，依照法律规定行使职权。
单类引用要求核对
-/
def check_bef7a32f49c4_14 : Rule :=
  ⟨"国有企业职工代表大会是企业实行民主管理的基本形式，是职工行使民主管理权力的机构，", "依照法律规定", .laws, none, "行使职权"⟩
theorem rule_bef7a32f49c4_14 (e : Evidence) :
    review check_bef7a32f49c4_14 e = .conforms ↔ aligned check_bef7a32f49c4_14 e :=
  aligned_iff check_bef7a32f49c4_14 e
example : tests check_bef7a32f49c4_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第六条（节选）　对来本省定居的华侨，按照国家有关规定给予安置。
单类引用要求核对
-/
def check_76896c41a232_6 : Rule :=
  ⟨"对来本省定居的华侨，", "按照国家有关规定", .national, none, "给予安置"⟩
theorem rule_76896c41a232_6 (e : Evidence) :
    review check_76896c41a232_6 e = .conforms ↔ aligned check_76896c41a232_6 e :=
  aligned_iff check_76896c41a232_6 e
example : tests check_76896c41a232_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第二十二条（节选）　以上费用可以按照国家有关规定兑换成外币汇出或者携带出境。
单类引用要求核对
-/
def check_76896c41a232_22 : Rule :=
  ⟨"以上费用可以", "按照国家有关规定", .national, none, "兑换成外币汇出或者携带出境"⟩
theorem rule_76896c41a232_22 (e : Evidence) :
    review check_76896c41a232_22 e = .conforms ↔ aligned check_76896c41a232_22 e :=
  aligned_iff check_76896c41a232_22 e
example : tests check_76896c41a232_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第二十五条（节选）　取水许可的具体实施按照国家和省有关规定执行。
两类引用要求核对
-/
def check_417957edae3a_25 : Rule :=
  ⟨"取水许可的具体实施", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_417957edae3a_25 (e : Evidence) :
    review check_417957edae3a_25 e = .conforms ↔ aligned check_417957edae3a_25 e :=
  aligned_iff check_417957edae3a_25 e
example : tests check_417957edae3a_25 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第二十七条（节选）　水资源费征收和使用管理，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_417957edae3a_27 : Rule :=
  ⟨"水资源费征收和使用管理，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_417957edae3a_27 (e : Evidence) :
    review check_417957edae3a_27 e = .conforms ↔ aligned check_417957edae3a_27 e :=
  aligned_iff check_417957edae3a_27 e
example : tests check_417957edae3a_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第三十七条（节选）　矿山伤亡事故调查处理，按照国家和省有关规定进行。
两类引用要求核对
-/
def check_6661b50fcd3a_37 : Rule :=
  ⟨"矿山伤亡事故调查处理，", "按照国家和省有关规定", .national, (some .provincial), "进行"⟩
theorem rule_6661b50fcd3a_37 (e : Evidence) :
    review check_6661b50fcd3a_37 e = .conforms ↔ aligned check_6661b50fcd3a_37 e :=
  aligned_iff check_6661b50fcd3a_37 e
example : tests check_6661b50fcd3a_37 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第四十二条（节选）　矿山企业和个体采矿者，对在矿山事故中伤亡的职工，按照国家规定给予抚恤或者补偿。
单类引用要求核对
-/
def check_6661b50fcd3a_42 : Rule :=
  ⟨"矿山企业和个体采矿者，对在矿山事故中伤亡的职工，", "按照国家规定", .national, none, "给予抚恤或者补偿"⟩
theorem rule_6661b50fcd3a_42 (e : Evidence) :
    review check_6661b50fcd3a_42 e = .conforms ↔ aligned check_6661b50fcd3a_42 e :=
  aligned_iff check_6661b50fcd3a_42 e
example : tests check_6661b50fcd3a_42 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省少数民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea618829dd
原文节选
第九条（节选）　流入地教育行政部门和少数民族学校，要按照国家和省有关规定安排和接收其入学。
两类引用要求核对
-/
def check_6fad89b6f5e2_9 : Rule :=
  ⟨"流入地教育行政部门和少数民族学校，要", "按照国家和省有关规定", .national, (some .provincial), "安排和接收其入学"⟩
theorem rule_6fad89b6f5e2_9 (e : Evidence) :
    review check_6fad89b6f5e2_9 e = .conforms ↔ aligned check_6fad89b6f5e2_9 e :=
  aligned_iff check_6fad89b6f5e2_9 e
example : tests check_6fad89b6f5e2_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第七条（节选）　施工员、质量员、安全员、材料员、资料员、劳务员、标准员、机械员等施工现场管理人员，应当按照国家和省有关规定经过岗位培训合格后方可上岗作业。
两类引用要求核对
-/
def check_251b2e9bf458_7 : Rule :=
  ⟨"施工员、质量员、安全员、材料员、资料员、劳务员、标准员、机械员等施工现场管理人员，应当", "按照国家和省有关规定", .national, (some .provincial), "经过岗位培训合格后方可上岗作业"⟩
theorem rule_251b2e9bf458_7 (e : Evidence) :
    review check_251b2e9bf458_7 e = .conforms ↔ aligned check_251b2e9bf458_7 e :=
  aligned_iff check_251b2e9bf458_7 e
example : tests check_251b2e9bf458_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a4f6d7c56d9
原文节选
第三十八条（节选）　勘察设计单位、施工图审查机构应当按照国家、省的规定，及时向住房和城乡建设主管部门提供本单位真实、准确、完整的统计报表。
两类引用要求核对
-/
def check_35b941641280_38 : Rule :=
  ⟨"勘察设计单位、施工图审查机构应当", "按照国家、省的规定", .national, (some .provincial), "及时向住房和城乡建设主管部门提供本单位真实、准确、完整的统计报表"⟩
theorem rule_35b941641280_38 (e : Evidence) :
    review check_35b941641280_38 e = .conforms ↔ aligned check_35b941641280_38 e :=
  aligned_iff check_35b941641280_38 e
example : tests check_35b941641280_38 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省性病防治管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fd8de7f56
原文节选
第十二条（节选）　县以上卫生行政部门，要根据国家和省的有关规定，对特定人群进行相应的性病预防性体检和监测。
两类引用要求核对
-/
def check_6af593f55ae3_12 : Rule :=
  ⟨"县以上卫生行政部门，要", "根据国家和省的有关规定", .national, (some .provincial), "对特定人群进行相应的性病预防性体检和监测"⟩
theorem rule_6af593f55ae3_12 (e : Evidence) :
    review check_6af593f55ae3_12 e = .conforms ↔ aligned check_6af593f55ae3_12 e :=
  aligned_iff check_6af593f55ae3_12 e
example : tests check_6af593f55ae3_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6293556fe6
原文节选
第三十三条（节选）　造成文物损坏的，按照法律、法规的规定处理。
两类引用要求核对
-/
def check_79b0a8d5c013_33 : Rule :=
  ⟨"造成文物损坏的，", "按照法律、法规的规定", .laws, (some .regulations), "处理"⟩
theorem rule_79b0a8d5c013_33 (e : Evidence) :
    review check_79b0a8d5c013_33 e = .conforms ↔ aligned check_79b0a8d5c013_33 e :=
  aligned_iff check_79b0a8d5c013_33 e
example : tests check_79b0a8d5c013_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第十八条（节选）　省人民政府畜牧兽医主管部门根据国家规定制定全省规定动物疫病强制免疫计划，实施强制免疫。
单类引用要求核对
-/
def check_788e56ce49a4_18 : Rule :=
  ⟨"省人民政府畜牧兽医主管部门", "根据国家规定", .national, none, "制定全省规定动物疫病强制免疫计划，实施强制免疫"⟩
theorem rule_788e56ce49a4_18 (e : Evidence) :
    review check_788e56ce49a4_18 e = .conforms ↔ aligned check_788e56ce49a4_18 e :=
  aligned_iff check_788e56ce49a4_18 e
example : tests check_788e56ce49a4_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第六十八条（节选）　对在动物疫病预防、控制、净化、消灭过程中强制扑杀的动物、销毁的动物产品和相关物品，县级以上人民政府按照国家规定给予补偿。
单类引用要求核对
-/
def check_788e56ce49a4_68 : Rule :=
  ⟨"对在动物疫病预防、控制、净化、消灭过程中强制扑杀的动物、销毁的动物产品和相关物品，县级以上人民政府", "按照国家规定", .national, none, "给予补偿"⟩
theorem rule_788e56ce49a4_68 (e : Evidence) :
    review check_788e56ce49a4_68 e = .conforms ↔ aligned check_788e56ce49a4_68 e :=
  aligned_iff check_788e56ce49a4_68 e
example : tests check_788e56ce49a4_68 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第二十三条（节选）　占用或者征收林地定额的使用和管理，按照国家有关规定执行。
单类引用要求核对
-/
def check_ab302f4a14e9_23 : Rule :=
  ⟨"占用或者征收林地定额的使用和管理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_ab302f4a14e9_23 (e : Evidence) :
    review check_ab302f4a14e9_23 e = .conforms ↔ aligned check_ab302f4a14e9_23 e :=
  aligned_iff check_ab302f4a14e9_23 e
example : tests check_ab302f4a14e9_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第二十六条（节选）　团体标准、企业标准的制定按照国家有关规定执行。
单类引用要求核对
-/
def check_ba6f621dd53e_26 : Rule :=
  ⟨"团体标准、企业标准的制定", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_ba6f621dd53e_26 (e : Evidence) :
    review check_ba6f621dd53e_26 e = .conforms ↔ aligned check_ba6f621dd53e_26 e :=
  aligned_iff check_ba6f621dd53e_26 e
example : tests check_ba6f621dd53e_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第九条（节选）　林地所有者以外的其他单位和个人，可按照国家规定或协议，享有林地使用权，不具有林地所有权。
单类引用要求核对
-/
def check_686679d1da66_9 : Rule :=
  ⟨"林地所有者以外的其他单位和个人，可", "按照国家规定", .national, none, "或协议，享有林地使用权，不具有林地所有权"⟩
theorem rule_686679d1da66_9 (e : Evidence) :
    review check_686679d1da66_9 e = .conforms ↔ aligned check_686679d1da66_9 e :=
  aligned_iff check_686679d1da66_9 e
example : tests check_686679d1da66_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c10ceeb9049f
原文节选
第四十八条（节选）　死亡并且符合革命烈士评定条件的，由当地县级以上人民政府依照国家有关规定报请省人民政府批准为革命烈士。
单类引用要求核对
-/
def check_016e878c4211_48 : Rule :=
  ⟨"死亡并且符合革命烈士评定条件的，由当地县级以上人民政府", "依照国家有关规定", .national, none, "报请省人民政府批准为革命烈士"⟩
theorem rule_016e878c4211_48 (e : Evidence) :
    review check_016e878c4211_48 e = .conforms ↔ aligned check_016e878c4211_48 e :=
  aligned_iff check_016e878c4211_48 e
example : tests check_016e878c4211_48 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第十七条（节选）　对在民族团结进步事业中做出突出贡献的集体和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_a981f432ac65_17 : Rule :=
  ⟨"对在民族团结进步事业中做出突出贡献的集体和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_a981f432ac65_17 (e : Evidence) :
    review check_a981f432ac65_17 e = .conforms ↔ aligned check_a981f432ac65_17 e :=
  aligned_iff check_a981f432ac65_17 e
example : tests check_a981f432ac65_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省民用建筑节能与发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a52442c6d52
原文节选
第七条（节选）　具体期限、批次和步骤按照国家和省规定执行。
两类引用要求核对
-/
def check_c31abd5f85ef_7 : Rule :=
  ⟨"具体期限、批次和步骤", "按照国家和省规定", .national, (some .provincial), "执行"⟩
theorem rule_c31abd5f85ef_7 (e : Evidence) :
    review check_c31abd5f85ef_7 e = .conforms ↔ aligned check_c31abd5f85ef_7 e :=
  aligned_iff check_c31abd5f85ef_7 e
example : tests check_c31abd5f85ef_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第十三条（节选）　机场内的供水、供电、供气、通信、道路等基础设施，由机场建设项目法人按照国家和省的有关规定建设；
两类引用要求核对
-/
def check_91b31d7a41ce_13 : Rule :=
  ⟨"机场内的供水、供电、供气、通信、道路等基础设施，由机场建设项目法人", "按照国家和省的有关规定", .national, (some .provincial), "建设"⟩
theorem rule_91b31d7a41ce_13 (e : Evidence) :
    review check_91b31d7a41ce_13 e = .conforms ↔ aligned check_91b31d7a41ce_13 e :=
  aligned_iff check_91b31d7a41ce_13 e
example : tests check_91b31d7a41ce_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第二十六条（节选）　防雷装置检测资质认定，按照国家规定执行。
单类引用要求核对
-/
def check_9f629c603d43_26 : Rule :=
  ⟨"防雷装置检测资质认定，", "按照国家规定", .national, none, "执行"⟩
theorem rule_9f629c603d43_26 (e : Evidence) :
    review check_9f629c603d43_26 e = .conforms ↔ aligned check_9f629c603d43_26 e :=
  aligned_iff check_9f629c603d43_26 e
example : tests check_9f629c603d43_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665c0d9467107
原文节选
第十四条（节选）　对在气象灾害防御工作中做出突出贡献的组织和个人，按照国家有关规定给予表彰、奖励。
单类引用要求核对
-/
def check_fa80754e2ce7_14 : Rule :=
  ⟨"对在气象灾害防御工作中做出突出贡献的组织和个人，", "按照国家有关规定", .national, none, "给予表彰、奖励"⟩
theorem rule_fa80754e2ce7_14 (e : Evidence) :
    review check_fa80754e2ce7_14 e = .conforms ↔ aligned check_fa80754e2ce7_14 e :=
  aligned_iff check_fa80754e2ce7_14 e
example : tests check_fa80754e2ce7_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第二十四条（节选）　开发利用水能资源应当采用先进的技术、工艺和设备，提高水能资源的利用率，按照国家有关规定逐步淘汰落后的、效率低下的技术、工艺和设备。
单类引用要求核对
-/
def check_a85a2dc4d327_24 : Rule :=
  ⟨"开发利用水能资源应当采用先进的技术、工艺和设备，提高水能资源的利用率，", "按照国家有关规定", .national, none, "逐步淘汰落后的、效率低下的技术、工艺和设备"⟩
theorem rule_a85a2dc4d327_24 (e : Evidence) :
    review check_a85a2dc4d327_24 e = .conforms ↔ aligned check_a85a2dc4d327_24 e :=
  aligned_iff check_a85a2dc4d327_24 e
example : tests check_a85a2dc4d327_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第十条（节选）　承担政府要求的运输任务的，按照国家和省的有关规定给予补偿。
两类引用要求核对
-/
def check_b768892dad70_10 : Rule :=
  ⟨"承担政府要求的运输任务的，", "按照国家和省的有关规定", .national, (some .provincial), "给予补偿"⟩
theorem rule_b768892dad70_10 (e : Evidence) :
    review check_b768892dad70_10 e = .conforms ↔ aligned check_b768892dad70_10 e :=
  aligned_iff check_b768892dad70_10 e
example : tests check_b768892dad70_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第十七条（节选）　航道技术等级的具体划分标准，依据国家和省的有关规定确定。
两类引用要求核对
-/
def check_b768892dad70_17 : Rule :=
  ⟨"航道技术等级的具体划分标准，", "依据国家和省的有关规定", .national, (some .provincial), "确定"⟩
theorem rule_b768892dad70_17 (e : Evidence) :
    review check_b768892dad70_17 e = .conforms ↔ aligned check_b768892dad70_17 e :=
  aligned_iff check_b768892dad70_17 e
example : tests check_b768892dad70_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第十二条（节选）　各级总河长、副总河长、河湖长的确定依照国家和本省有关规定执行。
两类引用要求核对
-/
def check_9a0e18412545_12 : Rule :=
  ⟨"各级总河长、副总河长、河湖长的确定", "依照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_9a0e18412545_12 (e : Evidence) :
    review check_9a0e18412545_12 e = .conforms ↔ aligned check_9a0e18412545_12 e :=
  aligned_iff check_9a0e18412545_12 e
example : tests check_9a0e18412545_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c3b474dd0b74
原文节选
第十九条（节选）　测绘资质实行分级管理制度，分级标准按照国家有关规定执行。
单类引用要求核对
-/
def check_6d08c8f9923f_19 : Rule :=
  ⟨"测绘资质实行分级管理制度，分级标准", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_6d08c8f9923f_19 (e : Evidence) :
    review check_6d08c8f9923f_19 e = .conforms ↔ aligned check_6d08c8f9923f_19 e :=
  aligned_iff check_6d08c8f9923f_19 e
example : tests check_6d08c8f9923f_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第十九条（节选）　省人民政府及其有关部门依照国家有关规定，根据湿地保护规划和湿地保护需要，依法将湿地纳入国家公园、自然保护区或者自然公园，加强湿地资源保护。
单类引用要求核对
-/
def check_09d8848d4898_19 : Rule :=
  ⟨"省人民政府及其有关部门", "依照国家有关规定", .national, none, "根据湿地保护规划和湿地保护需要，依法将湿地纳入国家公园、自然保护区或者自然公园，加强湿地资源保护"⟩
theorem rule_09d8848d4898_19 (e : Evidence) :
    review check_09d8848d4898_19 e = .conforms ↔ aligned check_09d8848d4898_19 e :=
  aligned_iff check_09d8848d4898_19 e
example : tests check_09d8848d4898_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a007f00c14a3c
原文节选
第三十五条（节选）　县级以上农业综合行政执法机构依照有关法律法规的规定开展畜禽屠宰执法工作，对畜禽屠宰经营者进行日常执法检查。
两类引用要求核对
-/
def check_4345d502c9a6_35 : Rule :=
  ⟨"县级以上农业综合行政执法机构", "依照有关法律法规的规定", .laws, (some .regulations), "开展畜禽屠宰执法工作，对畜禽屠宰经营者进行日常执法检查"⟩
theorem rule_4345d502c9a6_35 (e : Evidence) :
    review check_4345d502c9a6_35 e = .conforms ↔ aligned check_4345d502c9a6_35 e :=
  aligned_iff check_4345d502c9a6_35 e
example : tests check_4345d502c9a6_35 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第十一条（节选）　矿产资源的勘查根据国家有关规定实行统一的区块登记管理制度。
单类引用要求核对
-/
def check_14d6367da2ce_11 : Rule :=
  ⟨"矿产资源的勘查", "根据国家有关规定", .national, none, "实行统一的区块登记管理制度"⟩
theorem rule_14d6367da2ce_11 (e : Evidence) :
    review check_14d6367da2ce_11 e = .conforms ↔ aligned check_14d6367da2ce_11 e :=
  aligned_iff check_14d6367da2ce_11 e
example : tests check_14d6367da2ce_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省矿产资源勘查开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d284118c
原文节选
第四十一条（节选）　探矿权人之间、采矿权人之间或者探矿权人与采矿权人之间因勘查作业区范围和采矿区范围发生争议的，由当事人协商解决，协商不成的，按照国家和省的有关规定处理。
两类引用要求核对
-/
def check_14d6367da2ce_41 : Rule :=
  ⟨"探矿权人之间、采矿权人之间或者探矿权人与采矿权人之间因勘查作业区范围和采矿区范围发生争议的，由当事人协商解决，协商不成的，", "按照国家和省的有关规定", .national, (some .provincial), "处理"⟩
theorem rule_14d6367da2ce_41 (e : Evidence) :
    review check_14d6367da2ce_41 e = .conforms ↔ aligned check_14d6367da2ce_41 e :=
  aligned_iff check_14d6367da2ce_41 e
example : tests check_14d6367da2ce_41 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851d8081191
原文节选
第二十八条（节选）　各级人民政府鼓励和支持科协兴办与其宗旨相符的社会公益性事业和进行科学技术有偿服务活动，依照国家和省有关规定，享受优惠待遇。
两类引用要求核对
-/
def check_574836463789_28 : Rule :=
  ⟨"各级人民政府鼓励和支持科协兴办与其宗旨相符的社会公益性事业和进行科学技术有偿服务活动，", "依照国家和省有关规定", .national, (some .provincial), "享受优惠待遇"⟩
theorem rule_574836463789_28 (e : Evidence) :
    review check_574836463789_28 e = .conforms ↔ aligned check_574836463789_28 e :=
  aligned_iff check_574836463789_28 e
example : tests check_574836463789_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第四十三条（节选）　县级以上人民政府市场监督管理部门依照有关法律、法规的规定，对粮食经营活动中的扰乱市场秩序行为、违法交易行为以及价格违法行为进行监督检查。
两类引用要求核对
-/
def check_48e77c1b2f4f_43 : Rule :=
  ⟨"县级以上人民政府市场监督管理部门", "依照有关法律、法规的规定", .laws, (some .regulations), "对粮食经营活动中的扰乱市场秩序行为、违法交易行为以及价格违法行为进行监督检查"⟩
theorem rule_48e77c1b2f4f_43 (e : Evidence) :
    review check_48e77c1b2f4f_43 e = .conforms ↔ aligned check_48e77c1b2f4f_43 e :=
  aligned_iff check_48e77c1b2f4f_43 e
example : tests check_48e77c1b2f4f_43 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191741e5ff6769f
原文节选
第四十六条（节选）　超标粮食流入口粮市场或者用于食品加工的，按照有关法律、法规规定处罚。
两类引用要求核对
-/
def check_48e77c1b2f4f_46 : Rule :=
  ⟨"超标粮食流入口粮市场或者用于食品加工的，", "按照有关法律、法规规定", .laws, (some .regulations), "处罚"⟩
theorem rule_48e77c1b2f4f_46 (e : Evidence) :
    review check_48e77c1b2f4f_46 e = .conforms ↔ aligned check_48e77c1b2f4f_46 e :=
  aligned_iff check_48e77c1b2f4f_46 e
example : tests check_48e77c1b2f4f_46 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a2cb10068b8
原文节选
第二十二条（节选）　属于档案、可移动文物的红色资源，按照有关法律、法规规定，实施保护管理；
两类引用要求核对
-/
def check_72d025b3457e_22 : Rule :=
  ⟨"属于档案、可移动文物的红色资源，", "按照有关法律、法规规定", .laws, (some .regulations), "实施保护管理"⟩
theorem rule_72d025b3457e_22 (e : Evidence) :
    review check_72d025b3457e_22 e = .conforms ↔ aligned check_72d025b3457e_22 e :=
  aligned_iff check_72d025b3457e_22 e
example : tests check_72d025b3457e_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166beb46d9d09a0
原文节选
第三十七条（节选）　依法认定的严重统计失信企业及其法定代表人、直接负责的主管人员和其他直接责任人员,由县级以上人民政府统计机构按照国家有关规定通过政府门户网站、企业信用信息公示平台等渠道向社会公示失信信息,并会同有关部门对失信企业和责任人员实施联合惩戒。
单类引用要求核对
-/
def check_b0296096f321_37 : Rule :=
  ⟨"依法认定的严重统计失信企业及其法定代表人、直接负责的主管人员和其他直接责任人员,由县级以上人民政府统计机构", "按照国家有关规定", .national, none, "通过政府门户网站、企业信用信息公示平台等渠道向社会公示失信信息,并会同有关部门对失信企业和责任人员实施联合惩戒"⟩
theorem rule_b0296096f321_37 (e : Evidence) :
    review check_b0296096f321_37 e = .conforms ↔ aligned check_b0296096f321_37 e :=
  aligned_iff check_b0296096f321_37 e
example : tests check_b0296096f321_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第十二条（节选）　绿色建筑按照国家规定实行等级管理。
单类引用要求核对
-/
def check_f4c0d6af6ef0_12 : Rule :=
  ⟨"绿色建筑", "按照国家规定", .national, none, "实行等级管理"⟩
theorem rule_f4c0d6af6ef0_12 (e : Evidence) :
    review check_f4c0d6af6ef0_12 e = .conforms ↔ aligned check_f4c0d6af6ef0_12 e :=
  aligned_iff check_f4c0d6af6ef0_12 e
example : tests check_f4c0d6af6ef0_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第二十七条（节选）　绿色建筑按照国家规定实行标识制度。
单类引用要求核对
-/
def check_f4c0d6af6ef0_27 : Rule :=
  ⟨"绿色建筑", "按照国家规定", .national, none, "实行标识制度"⟩
theorem rule_f4c0d6af6ef0_27 (e : Evidence) :
    review check_f4c0d6af6ef0_27 e = .conforms ↔ aligned check_f4c0d6af6ef0_27 e :=
  aligned_iff check_f4c0d6af6ef0_27 e
example : tests check_f4c0d6af6ef0_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8a614260f39
原文节选
第四十三条（节选）　研发绿色建筑新技术、新工艺、新材料和新设备的，按照国家规定享受税收优惠。
单类引用要求核对
-/
def check_f4c0d6af6ef0_43 : Rule :=
  ⟨"研发绿色建筑新技术、新工艺、新材料和新设备的，", "按照国家规定", .national, none, "享受税收优惠"⟩
theorem rule_f4c0d6af6ef0_43 (e : Evidence) :
    review check_f4c0d6af6ef0_43 e = .conforms ↔ aligned check_f4c0d6af6ef0_43 e :=
  aligned_iff check_f4c0d6af6ef0_43 e
example : tests check_f4c0d6af6ef0_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第二十七条（节选）　对举办学校或者接收学校师生实践实习的企业，政府按照国家和省有关规定给予表彰奖励和相应政策支持。
两类引用要求核对
-/
def check_0cf2fb8e93ea_27 : Rule :=
  ⟨"对举办学校或者接收学校师生实践实习的企业，政府", "按照国家和省有关规定", .national, (some .provincial), "给予表彰奖励和相应政策支持"⟩
theorem rule_0cf2fb8e93ea_27 (e : Evidence) :
    review check_0cf2fb8e93ea_27 e = .conforms ↔ aligned check_0cf2fb8e93ea_27 e :=
  aligned_iff check_0cf2fb8e93ea_27 e
example : tests check_0cf2fb8e93ea_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第二十三条（节选）　各级人民政府按照国家规定征收的用于教育的地方附加费，可以专项或者安排一定的比例用于职业教育。
单类引用要求核对
-/
def check_828c7e744b38_23 : Rule :=
  ⟨"各级人民政府", "按照国家规定", .national, none, "征收的用于教育的地方附加费，可以专项或者安排一定的比例用于职业教育"⟩
theorem rule_828c7e744b38_23 (e : Evidence) :
    review check_828c7e744b38_23 e = .conforms ↔ aligned check_828c7e744b38_23 e :=
  aligned_iff check_828c7e744b38_23 e
example : tests check_828c7e744b38_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第六条（节选）　县级以上人民政府对捐赠见义勇为基金的应当给予鼓励，捐赠款按照国家有关规定减免各种税费。
单类引用要求核对
-/
def check_3fee857051a3_6 : Rule :=
  ⟨"县级以上人民政府对捐赠见义勇为基金的应当给予鼓励，捐赠款", "按照国家有关规定", .national, none, "减免各种税费"⟩
theorem rule_3fee857051a3_6 (e : Evidence) :
    review check_3fee857051a3_6 e = .conforms ↔ aligned check_3fee857051a3_6 e :=
  aligned_iff check_3fee857051a3_6 e
example : tests check_3fee857051a3_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第二十二条（节选）　投诉、举报事项已经进入司法程序、行政复议程序、仲裁程序的，按照国家和省有关规定予以处理。
两类引用要求核对
-/
def check_1dc403572e10_22 : Rule :=
  ⟨"投诉、举报事项已经进入司法程序、行政复议程序、仲裁程序的，", "按照国家和省有关规定", .national, (some .provincial), "予以处理"⟩
theorem rule_1dc403572e10_22 (e : Evidence) :
    review check_1dc403572e10_22 e = .conforms ↔ aligned check_1dc403572e10_22 e :=
  aligned_iff check_1dc403572e10_22 e
example : tests check_1dc403572e10_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第七条（节选）　省人民政府和边境地区县级以上人民政府对在边境管理工作中做出突出贡献的组织和个人按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_002ece5ef011_7 : Rule :=
  ⟨"省人民政府和边境地区县级以上人民政府对在边境管理工作中做出突出贡献的组织和个人", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_002ece5ef011_7 (e : Evidence) :
    review check_002ece5ef011_7 e = .conforms ↔ aligned check_002ece5ef011_7 e :=
  aligned_iff check_002ece5ef011_7 e
example : tests check_002ece5ef011_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第三十七条（节选）　边境管理工作中涉及边防部队、武警部队边境防务的，按照国家有关规定执行。
单类引用要求核对
-/
def check_002ece5ef011_37 : Rule :=
  ⟨"边境管理工作中涉及边防部队、武警部队边境防务的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_002ece5ef011_37 (e : Evidence) :
    review check_002ece5ef011_37 e = .conforms ↔ aligned check_002ece5ef011_37 e :=
  aligned_iff check_002ece5ef011_37 e
example : tests check_002ece5ef011_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第十九条（节选）　省人民政府按照国家有关规定确定四平市、辽源市和公主岭市重点水污染物排放总量。
单类引用要求核对
-/
def check_219ff7648ca9_19 : Rule :=
  ⟨"省人民政府", "按照国家有关规定", .national, none, "确定四平市、辽源市和公主岭市重点水污染物排放总量"⟩
theorem rule_219ff7648ca9_19 (e : Evidence) :
    review check_219ff7648ca9_19 e = .conforms ↔ aligned check_219ff7648ca9_19 e :=
  aligned_iff check_219ff7648ca9_19 e
example : tests check_219ff7648ca9_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第十七条（节选）　河道清障和对壅水、阻水严重的桥梁、引道、码头和其他跨河工程设施的改建或者拆除工作依照国家、省有关规定执行。
两类引用要求核对
-/
def check_b7f3355d82a7_17 : Rule :=
  ⟨"河道清障和对壅水、阻水严重的桥梁、引道、码头和其他跨河工程设施的改建或者拆除工作", "依照国家、省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_b7f3355d82a7_17 (e : Evidence) :
    review check_b7f3355d82a7_17 e = .conforms ↔ aligned check_b7f3355d82a7_17 e :=
  aligned_iff check_b7f3355d82a7_17 e
example : tests check_b7f3355d82a7_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第四十二条（节选）　防御特大洪水的经费管理，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_b7f3355d82a7_42 : Rule :=
  ⟨"防御特大洪水的经费管理，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_b7f3355d82a7_42 (e : Evidence) :
    review check_b7f3355d82a7_42 e = .conforms ↔ aligned check_b7f3355d82a7_42 e :=
  aligned_iff check_b7f3355d82a7_42 e
example : tests check_b7f3355d82a7_42 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第八条（节选）　高速公路养护工程按照国家有关规定实行招标投标制度、法人负责制度、合同管理制度和工程监理制度。
单类引用要求核对
-/
def check_b7611b55c640_8 : Rule :=
  ⟨"高速公路养护工程", "按照国家有关规定", .national, none, "实行招标投标制度、法人负责制度、合同管理制度和工程监理制度"⟩
theorem rule_b7611b55c640_8 (e : Evidence) :
    review check_b7611b55c640_8 e = .conforms ↔ aligned check_b7611b55c640_8 e :=
  aligned_iff check_b7611b55c640_8 e
example : tests check_b7611b55c640_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第十一条（节选）　合作区内土地的审批权，依照法律法规规定执行。
两类引用要求核对
-/
def check_5f28983519d0_11 : Rule :=
  ⟨"合作区内土地的审批权，", "依照法律法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_5f28983519d0_11 (e : Evidence) :
    review check_5f28983519d0_11 e = .conforms ↔ aligned check_5f28983519d0_11 e :=
  aligned_iff check_5f28983519d0_11 e
example : tests check_5f28983519d0_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第十三条（节选）　中外投资者在合作区内投资兴办企业及各项事业，需要核准、备案的，按照国家有关规定执行。
单类引用要求核对
-/
def check_5f28983519d0_13 : Rule :=
  ⟨"中外投资者在合作区内投资兴办企业及各项事业，需要核准、备案的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_5f28983519d0_13 (e : Evidence) :
    review check_5f28983519d0_13 e = .conforms ↔ aligned check_5f28983519d0_13 e :=
  aligned_iff check_5f28983519d0_13 e
example : tests check_5f28983519d0_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第十九条（节选）　开发区内的企业可依照国家有关规定，自主决定生产经营；
单类引用要求核对
-/
def check_5cb5a7048bcc_19 : Rule :=
  ⟨"开发区内的企业可", "依照国家有关规定", .national, none, "自主决定生产经营"⟩
theorem rule_5cb5a7048bcc_19 (e : Evidence) :
    review check_5cb5a7048bcc_19 e = .conforms ↔ aligned check_5cb5a7048bcc_19 e :=
  aligned_iff check_5cb5a7048bcc_19 e
example : tests check_5cb5a7048bcc_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第二十六条（节选）　长春市人民政府可根据国家和省的规定，结合实际情况，制定鼓励、扶持开发区发展的优惠政策。
两类引用要求核对
-/
def check_5cb5a7048bcc_26 : Rule :=
  ⟨"长春市人民政府可", "根据国家和省的规定", .national, (some .provincial), "结合实际情况，制定鼓励、扶持开发区发展的优惠政策"⟩
theorem rule_5cb5a7048bcc_26 (e : Evidence) :
    review check_5cb5a7048bcc_26 e = .conforms ↔ aligned check_5cb5a7048bcc_26 e :=
  aligned_iff check_5cb5a7048bcc_26 e
example : tests check_5cb5a7048bcc_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
