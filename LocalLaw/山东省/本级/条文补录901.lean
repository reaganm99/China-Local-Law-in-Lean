import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第二十二条（节选）　协商不成的，可以依法提起仲裁或者诉讼。
条件许可行为
-/
def check_b2caf5d37421_22 : Rule := ⟨.may, some "协商不成的", none, "依法提起仲裁或者诉讼"⟩
theorem rule_b2caf5d37421_22 (x : Request) :
    basis check_b2caf5d37421_22 x = .allowed ↔ established check_b2caf5d37421_22 x :=
  basis_iff check_b2caf5d37421_22 x
example : tests check_b2caf5d37421_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第二十一条（节选）　达成调解协议的当事人可以依法申请人民法院司法确认。
主体许可行为
-/
def check_e0c05f06098e_21 : Rule := ⟨.may, none, some "达成调解协议的当事人", "依法申请人民法院司法确认"⟩
theorem rule_e0c05f06098e_21 (x : Request) :
    basis check_e0c05f06098e_21 x = .allowed ↔ established check_e0c05f06098e_21 x :=
  basis_iff check_e0c05f06098e_21 x
example : tests check_e0c05f06098e_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe289282922
原文节选
第二十四条（节选）　专利权人或者利害关系人发现参展者侵犯其专利权的，可以向展会所在地的专利行政部门申请行政裁决。
条件许可行为
-/
def check_e0c05f06098e_24 : Rule := ⟨.may, some "专利权人或者利害关系人发现参展者侵犯其专利权的", none, "向展会所在地的专利行政部门申请行政裁决"⟩
theorem rule_e0c05f06098e_24 (x : Request) :
    basis check_e0c05f06098e_24 x = .allowed ↔ established check_e0c05f06098e_24 x :=
  basis_iff check_e0c05f06098e_24 x
example : tests check_e0c05f06098e_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8d43609ab
原文节选
第十六条（节选）　拟开展劳务派遣业务的，可以依法一并提交劳务派遣许可申请和相关材料。
条件许可行为
-/
def check_f5bceec54f28_16 : Rule := ⟨.may, some "拟开展劳务派遣业务的", none, "依法一并提交劳务派遣许可申请和相关材料"⟩
theorem rule_f5bceec54f28_16 (x : Request) :
    basis check_f5bceec54f28_16 x = .allowed ↔ established check_f5bceec54f28_16 x :=
  basis_iff check_f5bceec54f28_16 x
example : tests check_f5bceec54f28_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第十一条（节选）　公民、法人和其他组织可以按照公告规定报名参加立法听证会。
主体许可行为
-/
def check_a853768c455c_11 : Rule := ⟨.may, none, some "公民、法人和其他组织", "按照公告规定报名参加立法听证会"⟩
theorem rule_a853768c455c_11 (x : Request) :
    basis check_a853768c455c_11 x = .allowed ↔ established check_a853768c455c_11 x :=
  basis_iff check_a853768c455c_11 x
example : tests check_a853768c455c_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第二十五条（节选）　运用网络等信息技术手段进行立法听证的，可以参照适用简易程序。
条件许可行为
-/
def check_a853768c455c_25 : Rule := ⟨.may, some "运用网络等信息技术手段进行立法听证的", none, "参照适用简易程序"⟩
theorem rule_a853768c455c_25 (x : Request) :
    basis check_a853768c455c_25 x = .allowed ↔ established check_a853768c455c_25 x :=
  basis_iff check_a853768c455c_25 x
example : tests check_a853768c455c_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682c4bd9b80656
原文节选
第十九条（节选）　对不执行决议、决定或者执行不力造成严重后果的，常务委员会可以通过询问、质询、特定问题调查等方式加强监督。
条件许可行为
-/
def check_015d39ae1895_19 : Rule := ⟨.may, some "对不执行决议、决定或者执行不力造成严重后果的", some "常务委员会", "通过询问、质询、特定问题调查等方式加强监督"⟩
theorem rule_015d39ae1895_19 (x : Request) :
    basis check_015d39ae1895_19 x = .allowed ↔ established check_015d39ae1895_19 x :=
  basis_iff check_015d39ae1895_19 x
example : tests check_015d39ae1895_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3b781933bee
原文节选
第三十四条（节选）　经会议主持人或者召集人同意的，可以延长发言时间。
条件许可行为
-/
def check_0328901fc30f_34 : Rule := ⟨.may, some "经会议主持人或者召集人同意的", none, "延长发言时间"⟩
theorem rule_0328901fc30f_34 (x : Request) :
    basis check_0328901fc30f_34 x = .allowed ↔ established check_0328901fc30f_34 x :=
  basis_iff check_0328901fc30f_34 x
example : tests check_0328901fc30f_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第四十四条（节选）　不同选举单位选出的代表可以酝酿、联合提出候选人。
主体许可行为
-/
def check_54d1c01650ec_44 : Rule := ⟨.may, none, some "不同选举单位选出的代表", "酝酿、联合提出候选人"⟩
theorem rule_54d1c01650ec_44 (x : Request) :
    basis check_54d1c01650ec_44 x = .allowed ↔ established check_54d1c01650ec_44 x :=
  basis_iff check_54d1c01650ec_44 x
example : tests check_54d1c01650ec_44 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第六十二条（节选）　省人民代表大会可以组织关于特定问题的调查委员会。
主体许可行为
-/
def check_54d1c01650ec_62 : Rule := ⟨.may, none, some "省人民代表大会", "组织关于特定问题的调查委员会"⟩
theorem rule_54d1c01650ec_62 (x : Request) :
    basis check_54d1c01650ec_62 x = .allowed ↔ established check_54d1c01650ec_62 x :=
  basis_iff check_54d1c01650ec_62 x
example : tests check_54d1c01650ec_62 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第六十三条（节选）　调查委员会可以聘请专家参加调查工作。
主体许可行为
-/
def check_54d1c01650ec_63 : Rule := ⟨.may, none, some "调查委员会", "聘请专家参加调查工作"⟩
theorem rule_54d1c01650ec_63 (x : Request) :
    basis check_54d1c01650ec_63 x = .allowed ↔ established check_54d1c01650ec_63 x :=
  basis_iff check_54d1c01650ec_63 x
example : tests check_54d1c01650ec_63 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282418f9664b
原文节选
第二十二条（节选）　任何单位和个人有权投诉、举报侵害企业合法权益的行为。
主体权利行使
-/
def check_369c706ad985_22 : Rule := ⟨.right, none, some "任何单位和个人", "投诉、举报侵害企业合法权益的行为"⟩
theorem rule_369c706ad985_22 (x : Request) :
    basis check_369c706ad985_22 x = .entitled ↔ established check_369c706ad985_22 x :=
  basis_iff check_369c706ad985_22 x
example : tests check_369c706ad985_22 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第十二条（节选）　选举单位的职工有权监督和罢免本单位的职工代表。
主体权利行使
-/
def check_fcd91a0acfee_12 : Rule := ⟨.right, none, some "选举单位的职工", "监督和罢免本单位的职工代表"⟩
theorem rule_fcd91a0acfee_12 (x : Request) :
    basis check_fcd91a0acfee_12 x = .entitled ↔ established check_fcd91a0acfee_12 x :=
  basis_iff check_fcd91a0acfee_12 x
example : tests check_fcd91a0acfee_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第二十九条（节选）　做出突出贡献的，可以破格聘用聘任。
条件许可行为
-/
def check_e048484a5eee_29 : Rule := ⟨.may, some "做出突出贡献的", none, "破格聘用聘任"⟩
theorem rule_e048484a5eee_29 (x : Request) :
    basis check_e048484a5eee_29 x = .allowed ↔ established check_e048484a5eee_29 x :=
  basis_iff check_e048484a5eee_29 x
example : tests check_e048484a5eee_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第三十三条（节选）　科技成果完成单位可以规定或者与成果研发团队、完成人约定科技成果转化奖励和报酬的方式、数额和时限。
主体许可行为
-/
def check_e048484a5eee_33 : Rule := ⟨.may, none, some "科技成果完成单位", "规定或者与成果研发团队、完成人约定科技成果转化奖励和报酬的方式、数额和时限"⟩
theorem rule_e048484a5eee_33 (x : Request) :
    basis check_e048484a5eee_33 x = .allowed ↔ established check_e048484a5eee_33 x :=
  basis_iff check_e048484a5eee_33 x
example : tests check_e048484a5eee_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第二十五条（节选）　传统产业企业应用信息技术所产生的技术开发费用达到一定比例的，可以按照国家和省有关规定享受税收优惠政策。
条件许可行为
-/
def check_e32593167a61_25 : Rule := ⟨.may, some "传统产业企业应用信息技术所产生的技术开发费用达到一定比例的", none, "按照国家和省有关规定享受税收优惠政策"⟩
theorem rule_e32593167a61_25 (x : Request) :
    basis check_e32593167a61_25 x = .allowed ↔ established check_e32593167a61_25 x :=
  basis_iff check_e32593167a61_25 x
example : tests check_e32593167a61_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e7946bb8
原文节选
第二十七条（节选）　企业、个体工商户依法办理营业登记并取得经营高危险性体育项目行政许可的，可以经营游泳、滑雪、潜水、攀岩等高危险性体育项目。
条件许可行为
-/
def check_e295a5e49ce0_27 : Rule := ⟨.may, some "企业、个体工商户依法办理营业登记并取得经营高危险性体育项目行政许可的", none, "经营游泳、滑雪、潜水、攀岩等高危险性体育项目"⟩
theorem rule_e295a5e49ce0_27 (x : Request) :
    basis check_e295a5e49ce0_27 x = .allowed ↔ established check_e295a5e49ce0_27 x :=
  basis_iff check_e295a5e49ce0_27 x
example : tests check_e295a5e49ce0_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第三十三条（节选）　符合志愿服务条件的，可以录入全国志愿服务信息系统。
条件许可行为
-/
def check_ff516fa19743_33 : Rule := ⟨.may, some "符合志愿服务条件的", none, "录入全国志愿服务信息系统"⟩
theorem rule_ff516fa19743_33 (x : Request) :
    basis check_ff516fa19743_33 x = .allowed ↔ established check_ff516fa19743_33 x :=
  basis_iff check_ff516fa19743_33 x
example : tests check_ff516fa19743_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第三十五条（节选）　公务员考录、事业单位招聘法律工作人员时，可以将志愿提供公共法律服务的情况纳入考察内容。
条件许可行为
-/
def check_ff516fa19743_35 : Rule := ⟨.may, some "公务员考录、事业单位招聘法律工作人员时", none, "将志愿提供公共法律服务的情况纳入考察内容"⟩
theorem rule_ff516fa19743_35 (x : Request) :
    basis check_ff516fa19743_35 x = .allowed ↔ established check_ff516fa19743_35 x :=
  basis_iff check_ff516fa19743_35 x
example : tests check_ff516fa19743_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第四十一条（节选）　逾期未改正的，交通运输主管部门可以依法吊销其许可证。
条件许可行为
-/
def check_2dc39b38b2df_41 : Rule := ⟨.may, some "逾期未改正的", some "交通运输主管部门", "依法吊销其许可证"⟩
theorem rule_2dc39b38b2df_41 (x : Request) :
    basis check_2dc39b38b2df_41 x = .allowed ↔ established check_2dc39b38b2df_41 x :=
  basis_iff check_2dc39b38b2df_41 x
example : tests check_2dc39b38b2df_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b83f6acb4c31
原文节选
第十七条（节选）　农业机械新产品在正式投入生产前，生产单位可以委托农业机械试验鉴定机构进行适用性、安全性和可靠性鉴定。
条件许可行为
-/
def check_5717aae8232a_17 : Rule := ⟨.may, some "农业机械新产品在正式投入生产前", some "生产单位", "委托农业机械试验鉴定机构进行适用性、安全性和可靠性鉴定"⟩
theorem rule_5717aae8232a_17 (x : Request) :
    basis check_5717aae8232a_17 x = .allowed ↔ established check_5717aae8232a_17 x :=
  basis_iff check_5717aae8232a_17 x
example : tests check_5717aae8232a_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第十一条（节选）　没有国家、行业或者地方标准的，生产企业可以制定企业标准。
条件许可行为
-/
def check_32692cda7987_11 : Rule := ⟨.may, some "没有国家、行业或者地方标准的", some "生产企业", "制定企业标准"⟩
theorem rule_32692cda7987_11 (x : Request) :
    basis check_32692cda7987_11 x = .allowed ↔ established check_32692cda7987_11 x :=
  basis_iff check_32692cda7987_11 x
example : tests check_32692cda7987_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第十七条（节选）　成员总数二十人以下的，可以有一个企业、事业单位或者社会团体成员；
条件许可行为
-/
def check_902dd3cdc014_17 : Rule := ⟨.may, some "成员总数二十人以下的", none, "有一个企业、事业单位或者社会团体成员"⟩
theorem rule_902dd3cdc014_17 (x : Request) :
    basis check_902dd3cdc014_17 x = .allowed ↔ established check_902dd3cdc014_17 x :=
  basis_iff check_902dd3cdc014_17 x
example : tests check_902dd3cdc014_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第二十三条（节选）　农民专业合作社成员超过一百五十人的，可以依照章程规定设立成员代表大会。
条件许可行为
-/
def check_902dd3cdc014_23 : Rule := ⟨.may, some "农民专业合作社成员超过一百五十人的", none, "依照章程规定设立成员代表大会"⟩
theorem rule_902dd3cdc014_23 (x : Request) :
    basis check_902dd3cdc014_23 x = .allowed ↔ established check_902dd3cdc014_23 x :=
  basis_iff check_902dd3cdc014_23 x
example : tests check_902dd3cdc014_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c8936a8d
原文节选
第三十四条（节选）　一方当事人逾期不履行的，另一方当事人可以依法向人民法院申请执行。
条件许可行为
-/
def check_ad20becafe1b_34 : Rule := ⟨.may, some "一方当事人逾期不履行的", some "另一方当事人", "依法向人民法院申请执行"⟩
theorem rule_ad20becafe1b_34 (x : Request) :
    basis check_ad20becafe1b_34 x = .allowed ↔ established check_ad20becafe1b_34 x :=
  basis_iff check_ad20becafe1b_34 x
example : tests check_ad20becafe1b_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第三十九条（节选）　经协商未达成一致意见或者出现意外情形时，可以中止协商。
条件许可行为
-/
def check_7912c8cb29ce_39 : Rule := ⟨.may, some "经协商未达成一致意见或者出现意外情形时", none, "中止协商"⟩
theorem rule_7912c8cb29ce_39 (x : Request) :
    basis check_7912c8cb29ce_39 x = .allowed ↔ established check_7912c8cb29ce_39 x :=
  basis_iff check_7912c8cb29ce_39 x
example : tests check_7912c8cb29ce_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第十九条（节选）　华侨领取基本养老金后出国定居的，可以按照国家和省有关规定继续领取基本养老金。
条件许可行为
-/
def check_bd37acf5fbc1_19 : Rule := ⟨.may, some "华侨领取基本养老金后出国定居的", none, "按照国家和省有关规定继续领取基本养老金"⟩
theorem rule_bd37acf5fbc1_19 (x : Request) :
    basis check_bd37acf5fbc1_19 x = .allowed ↔ established check_bd37acf5fbc1_19 x :=
  basis_iff check_bd37acf5fbc1_19 x
example : tests check_bd37acf5fbc1_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第二十六条（节选）　华侨投资企业有权拒绝任何形式的摊派和强制捐赠。
主体权利行使
-/
def check_bd37acf5fbc1_26 : Rule := ⟨.right, none, some "华侨投资企业", "拒绝任何形式的摊派和强制捐赠"⟩
theorem rule_bd37acf5fbc1_26 (x : Request) :
    basis check_bd37acf5fbc1_26 x = .entitled ↔ established check_bd37acf5fbc1_26 x :=
  basis_iff check_bd37acf5fbc1_26 x
example : tests check_bd37acf5fbc1_26 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fe590f1e76
原文节选
第二十九条（节选）　华侨在本省居住期间因年老、疾病或者丧失劳动能力等符合救助条件的，可以依法申请社会救助。
条件许可行为
-/
def check_bd37acf5fbc1_29 : Rule := ⟨.may, some "华侨在本省居住期间因年老、疾病或者丧失劳动能力等符合救助条件的", none, "依法申请社会救助"⟩
theorem rule_bd37acf5fbc1_29 (x : Request) :
    basis check_bd37acf5fbc1_29 x = .allowed ↔ established check_bd37acf5fbc1_29 x :=
  basis_iff check_bd37acf5fbc1_29 x
example : tests check_bd37acf5fbc1_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省南四湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a546a72250f
原文节选
第三十条（节选）　致使国家利益或者社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。
条件许可行为
-/
def check_00050e7e710a_30 : Rule := ⟨.may, some "致使国家利益或者社会公共利益受到侵害的", some "人民检察院", "依法提起公益诉讼"⟩
theorem rule_00050e7e710a_30 (x : Request) :
    basis check_00050e7e710a_30 x = .allowed ↔ established check_00050e7e710a_30 x :=
  basis_iff check_00050e7e710a_30 x
example : tests check_00050e7e710a_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第四十条（节选）　县级以上人民政府可以从保护资金中对历史建筑的维护和修缮给予补助。
主体许可行为
-/
def check_0e7762a63ea7_40 : Rule := ⟨.may, none, some "县级以上人民政府", "从保护资金中对历史建筑的维护和修缮给予补助"⟩
theorem rule_0e7762a63ea7_40 (x : Request) :
    basis check_0e7762a63ea7_40 x = .allowed ↔ established check_0e7762a63ea7_40 x :=
  basis_iff check_0e7762a63ea7_40 x
example : tests check_0e7762a63ea7_40 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第四十三条（节选）　选民如果是文盲或者因残疾不能写选票的，可以委托他信任的人代写。
条件许可行为
-/
def check_1e09e07284c3_43 : Rule := ⟨.may, some "选民如果是文盲或者因残疾不能写选票的", none, "委托他信任的人代写"⟩
theorem rule_1e09e07284c3_43 (x : Request) :
    basis check_1e09e07284c3_43 x = .allowed ↔ established check_1e09e07284c3_43 x :=
  basis_iff check_1e09e07284c3_43 x
example : tests check_1e09e07284c3_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第五十五条（节选）　乡、民族乡、镇的人民代表大会代表可以向本级人民代表大会书面提出辞职。
主体许可行为
-/
def check_1e09e07284c3_55 : Rule := ⟨.may, none, some "乡、民族乡、镇的人民代表大会代表", "向本级人民代表大会书面提出辞职"⟩
theorem rule_1e09e07284c3_55 (x : Request) :
    basis check_1e09e07284c3_55 x = .allowed ↔ established check_1e09e07284c3_55 x :=
  basis_iff check_1e09e07284c3_55 x
example : tests check_1e09e07284c3_55 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016854b8eccd0d2b
原文节选
第四十二条（节选）　申请人可以以书面形式撤回人身安全保护令申请。
主体许可行为
-/
def check_056e36bc6b07_42 : Rule := ⟨.may, none, some "申请人", "以书面形式撤回人身安全保护令申请"⟩
theorem rule_056e36bc6b07_42 (x : Request) :
    basis check_056e36bc6b07_42 x = .allowed ↔ established check_056e36bc6b07_42 x :=
  basis_iff check_056e36bc6b07_42 x
example : tests check_056e36bc6b07_42 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第十三条（节选）　台湾同胞投资企业可以依法在本省设立小额贷款公司、民间融资机构和创业投资机构。
主体许可行为
-/
def check_78a160f67446_13 : Rule := ⟨.may, none, some "台湾同胞投资企业", "依法在本省设立小额贷款公司、民间融资机构和创业投资机构"⟩
theorem rule_78a160f67446_13 (x : Request) :
    basis check_78a160f67446_13 x = .allowed ↔ established check_78a160f67446_13 x :=
  basis_iff check_78a160f67446_13 x
example : tests check_78a160f67446_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第十九条（节选）　台湾地区知识产权在本省运用的，可以参照执行本省知识产权激励政策。
条件许可行为
-/
def check_78a160f67446_19 : Rule := ⟨.may, some "台湾地区知识产权在本省运用的", none, "参照执行本省知识产权激励政策"⟩
theorem rule_78a160f67446_19 (x : Request) :
    basis check_78a160f67446_19 x = .allowed ↔ established check_78a160f67446_19 x :=
  basis_iff check_78a160f67446_19 x
example : tests check_78a160f67446_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第二十七条（节选）　台湾同胞投资者和台湾同胞投资企业中的台湾同胞职工在本省期间，可以凭在台湾地区或者其他国家、地区取得的有效机动车驾驶证申请换领同类型机动车驾驶证。
条件许可行为
-/
def check_78a160f67446_27 : Rule := ⟨.may, some "台湾同胞投资者和台湾同胞投资企业中的台湾同胞职工在本省期间", none, "凭在台湾地区或者其他国家、地区取得的有效机动车驾驶证申请换领同类型机动车驾驶证"⟩
theorem rule_78a160f67446_27 (x : Request) :
    basis check_78a160f67446_27 x = .allowed ↔ established check_78a160f67446_27 x :=
  basis_iff check_78a160f67446_27 x
example : tests check_78a160f67446_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省台湾同胞投资保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854dccda00d9f
原文节选
第二十九条（节选）　人民法院、仲裁机构和有关部门在处理涉及台湾同胞投资的纠纷、投诉时，可以邀请台湾同胞投资企业协会和相关机构、组织予以协助。
条件许可行为
-/
def check_78a160f67446_29 : Rule := ⟨.may, some "人民法院、仲裁机构和有关部门在处理涉及台湾同胞投资的纠纷、投诉时", none, "邀请台湾同胞投资企业协会和相关机构、组织予以协助"⟩
theorem rule_78a160f67446_29 (x : Request) :
    basis check_78a160f67446_29 x = .allowed ↔ established check_78a160f67446_29 x :=
  basis_iff check_78a160f67446_29 x
example : tests check_78a160f67446_29 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第三十四条（节选）　委托人不按照司法鉴定协议书约定交纳鉴定费用的，司法鉴定机构可以中止鉴定并书面告知委托人；
条件许可行为
-/
def check_980f8451f170_34 : Rule := ⟨.may, some "委托人不按照司法鉴定协议书约定交纳鉴定费用的", some "司法鉴定机构", "中止鉴定并书面告知委托人"⟩
theorem rule_980f8451f170_34 (x : Request) :
    basis check_980f8451f170_34 x = .allowed ↔ established check_980f8451f170_34 x :=
  basis_iff check_980f8451f170_34 x
example : tests check_980f8451f170_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f775e0215e96
原文节选
第四十三条（节选）　有条件的，可以推动成立备案审查专家委员会和备案审查研究服务基地。
条件许可行为
-/
def check_3e603cd6703c_43 : Rule := ⟨.may, some "有条件的", none, "推动成立备案审查专家委员会和备案审查研究服务基地"⟩
theorem rule_3e603cd6703c_43 (x : Request) :
    basis check_3e603cd6703c_43 x = .allowed ↔ established check_3e603cd6703c_43 x :=
  basis_iff check_3e603cd6703c_43 x
example : tests check_3e603cd6703c_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第十七条（节选）　跨设区的市行政区域擅自倾倒、堆放、丢弃、遗撒固体废物的，省人民政府生态环境主管部门可以直接调查处理。
条件许可行为
-/
def check_0655d78b77ae_17 : Rule := ⟨.may, some "跨设区的市行政区域擅自倾倒、堆放、丢弃、遗撒固体废物的", some "省人民政府生态环境主管部门", "直接调查处理"⟩
theorem rule_0655d78b77ae_17 (x : Request) :
    basis check_0655d78b77ae_17 x = .allowed ↔ established check_0655d78b77ae_17 x :=
  basis_iff check_0655d78b77ae_17 x
example : tests check_0655d78b77ae_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第五条（节选）　房屋征收部门可以委托房屋征收实施单位承担房屋征收与补偿的具体工作。
主体许可行为
-/
def check_344b89e5164a_5 : Rule := ⟨.may, none, some "房屋征收部门", "委托房屋征收实施单位承担房屋征收与补偿的具体工作"⟩
theorem rule_344b89e5164a_5 (x : Request) :
    basis check_344b89e5164a_5 x = .allowed ↔ established check_344b89e5164a_5 x :=
  basis_iff check_344b89e5164a_5 x
example : tests check_344b89e5164a_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第七条（节选）　房屋征收部门或者房屋征收实施单位可以委托具备相应资质或者能力的单位承担测绘、预评估、房屋拆除、法律服务等专业性工作。
主体许可行为
-/
def check_344b89e5164a_7 : Rule := ⟨.may, none, some "房屋征收部门或者房屋征收实施单位", "委托具备相应资质或者能力的单位承担测绘、预评估、房屋拆除、法律服务等专业性工作"⟩
theorem rule_344b89e5164a_7 (x : Request) :
    basis check_344b89e5164a_7 x = .allowed ↔ established check_344b89e5164a_7 x :=
  basis_iff check_344b89e5164a_7 x
example : tests check_344b89e5164a_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed8dc6f410e
原文节选
第六十五条（节选）　现场检查时，执法人员可以采取勘察、询问、现场监测、取样、查阅和复制有关资料等措施。
条件许可行为
-/
def check_3bab600ae07f_65 : Rule := ⟨.may, some "现场检查时", some "执法人员", "采取勘察、询问、现场监测、取样、查阅和复制有关资料等措施"⟩
theorem rule_3bab600ae07f_65 (x : Request) :
    basis check_3bab600ae07f_65 x = .allowed ↔ established check_3bab600ae07f_65 x :=
  basis_iff check_3bab600ae07f_65 x
example : tests check_3bab600ae07f_65 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第九条（节选）　地方史志编纂机构可以对资料内容进行查阅、摘抄、复制。
主体许可行为
-/
def check_c0ce3d3cc229_9 : Rule := ⟨.may, none, some "地方史志编纂机构", "对资料内容进行查阅、摘抄、复制"⟩
theorem rule_c0ce3d3cc229_9 (x : Request) :
    basis check_c0ce3d3cc229_9 x = .allowed ↔ established check_c0ce3d3cc229_9 x :=
  basis_iff check_c0ce3d3cc229_9 x
example : tests check_c0ce3d3cc229_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第三十四条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_0a3ad8d73c99_34 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_0a3ad8d73c99_34 (x : Request) :
    basis check_0a3ad8d73c99_34 x = .allowed ↔ established check_0a3ad8d73c99_34 x :=
  basis_iff check_0a3ad8d73c99_34 x
example : tests check_0a3ad8d73c99_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省地方金融条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c950a60a2f
原文节选
第三十一条（节选）　地方金融组织可以建立行业自律组织。
主体许可行为
-/
def check_071ecaa0feff_31 : Rule := ⟨.may, none, some "地方金融组织", "建立行业自律组织"⟩
theorem rule_071ecaa0feff_31 (x : Request) :
    basis check_071ecaa0feff_31 x = .allowed ↔ established check_071ecaa0feff_31 x :=
  basis_iff check_071ecaa0feff_31 x
example : tests check_071ecaa0feff_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第三十六条（节选）　城市建设主管部门和城市建设管理执法人员对城市建设活动实施监督检查时，可以进行现场检查。
条件许可行为
-/
def check_64e2ab4459f9_36 : Rule := ⟨.may, some "城市建设主管部门和城市建设管理执法人员对城市建设活动实施监督检查时", none, "进行现场检查"⟩
theorem rule_64e2ab4459f9_36 (x : Request) :
    basis check_64e2ab4459f9_36 x = .allowed ↔ established check_64e2ab4459f9_36 x :=
  basis_iff check_64e2ab4459f9_36 x
example : tests check_64e2ab4459f9_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第二十三条（节选）　经调解达成调解协议的，调解组织可以制作调解协议书。
条件许可行为
-/
def check_9c7edd3960be_23 : Rule := ⟨.may, some "经调解达成调解协议的", some "调解组织", "制作调解协议书"⟩
theorem rule_9c7edd3960be_23 (x : Request) :
    basis check_9c7edd3960be_23 x = .allowed ↔ established check_9c7edd3960be_23 x :=
  basis_iff check_9c7edd3960be_23 x
example : tests check_9c7edd3960be_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第十条（节选）　妇女和妇女组织有权向各级国家机关提出妇女权益保障方面的意见和建议。
主体权利行使
-/
def check_4a21d4f72ac0_10 : Rule := ⟨.right, none, some "妇女和妇女组织", "向各级国家机关提出妇女权益保障方面的意见和建议"⟩
theorem rule_4a21d4f72ac0_10 (x : Request) :
    basis check_4a21d4f72ac0_10 x = .entitled ↔ established check_4a21d4f72ac0_10 x :=
  basis_iff check_4a21d4f72ac0_10 x
example : tests check_4a21d4f72ac0_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第十八条（节选）　妇女遭受上述侵害或者面临上述侵害现实危险的，可以向人民法院申请人身安全保护令。
条件许可行为
-/
def check_4a21d4f72ac0_18 : Rule := ⟨.may, some "妇女遭受上述侵害或者面临上述侵害现实危险的", none, "向人民法院申请人身安全保护令"⟩
theorem rule_4a21d4f72ac0_18 (x : Request) :
    basis check_4a21d4f72ac0_18 x = .allowed ↔ established check_4a21d4f72ac0_18 x :=
  basis_iff check_4a21d4f72ac0_18 x
example : tests check_4a21d4f72ac0_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第三十九条（节选）　女职工在孕期或者哺乳期从事原工作有困难的，可以与用人单位协商调整该期间的工作岗位或者改善相应的工作条件。
条件许可行为
-/
def check_4a21d4f72ac0_39 : Rule := ⟨.may, some "女职工在孕期或者哺乳期从事原工作有困难的", none, "与用人单位协商调整该期间的工作岗位或者改善相应的工作条件"⟩
theorem rule_4a21d4f72ac0_39 (x : Request) :
    basis check_4a21d4f72ac0_39 x = .allowed ↔ established check_4a21d4f72ac0_39 x :=
  basis_iff check_4a21d4f72ac0_39 x
example : tests check_4a21d4f72ac0_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第五十四条（节选）　女方因抚育子女、照顾老人、协助男方工作等负担较多义务的，有权在离婚时要求男方依法予以补偿。
条件权利行使
-/
def check_4a21d4f72ac0_54 : Rule := ⟨.right, some "女方因抚育子女、照顾老人、协助男方工作等负担较多义务的", none, "在离婚时要求男方依法予以补偿"⟩
theorem rule_4a21d4f72ac0_54 (x : Request) :
    basis check_4a21d4f72ac0_54 x = .entitled ↔ established check_4a21d4f72ac0_54 x :=
  basis_iff check_4a21d4f72ac0_54 x
example : tests check_4a21d4f72ac0_54 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第六十三条（节选）　符合法定情形的，检察机关可以依法提起公益诉讼。
条件许可行为
-/
def check_4a21d4f72ac0_63 : Rule := ⟨.may, some "符合法定情形的", some "检察机关", "依法提起公益诉讼"⟩
theorem rule_4a21d4f72ac0_63 (x : Request) :
    basis check_4a21d4f72ac0_63 x = .allowed ↔ established check_4a21d4f72ac0_63 x :=
  basis_iff check_4a21d4f72ac0_63 x
example : tests check_4a21d4f72ac0_63 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第四十八条（节选）　县级以上人民政府有关部门可以依法组织对宗教团体、宗教院校、宗教活动场所的财务、资产检查和审计。
主体许可行为
-/
def check_7c497a7af6eb_48 : Rule := ⟨.may, none, some "县级以上人民政府有关部门", "依法组织对宗教团体、宗教院校、宗教活动场所的财务、资产检查和审计"⟩
theorem rule_7c497a7af6eb_48 (x : Request) :
    basis check_7c497a7af6eb_48 x = .allowed ↔ established check_7c497a7af6eb_48 x :=
  basis_iff check_7c497a7af6eb_48 x
example : tests check_7c497a7af6eb_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第十六条（节选）　生产、销售的产品有严重质量问题的，有关部门可以公布其企业名称和产品名称、违法事实和处理结果。
条件许可行为
-/
def check_cc2341f87d88_16 : Rule := ⟨.may, some "生产、销售的产品有严重质量问题的", some "有关部门", "公布其企业名称和产品名称、违法事实和处理结果"⟩
theorem rule_cc2341f87d88_16 (x : Request) :
    basis check_cc2341f87d88_16 x = .allowed ↔ established check_cc2341f87d88_16 x :=
  basis_iff check_cc2341f87d88_16 x
example : tests check_cc2341f87d88_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128240f03663d
原文节选
第四十三条（节选）　当事人对行政处罚和其他具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼；
条件许可行为
-/
def check_ff7f1656ee46_43 : Rule := ⟨.may, some "当事人对行政处罚和其他具体行政行为不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_ff7f1656ee46_43 (x : Request) :
    basis check_ff7f1656ee46_43 x = .allowed ↔ established check_ff7f1656ee46_43 x :=
  basis_iff check_ff7f1656ee46_43 x
example : tests check_ff7f1656ee46_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第十六条（节选）　表示反对的，可以另选他人。
条件许可行为
-/
def check_23bea56af515_16 : Rule := ⟨.may, some "表示反对的", none, "另选他人"⟩
theorem rule_23bea56af515_16 (x : Request) :
    basis check_23bea56af515_16 x = .allowed ↔ established check_23bea56af515_16 x :=
  basis_iff check_23bea56af515_16 x
example : tests check_23bea56af515_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第十八条（节选）　代表在审议议案和报告时，可以向本级有关国家机关提出询问。
条件许可行为
-/
def check_23bea56af515_18 : Rule := ⟨.may, some "代表在审议议案和报告时", none, "向本级有关国家机关提出询问"⟩
theorem rule_23bea56af515_18 (x : Request) :
    basis check_23bea56af515_18 x = .allowed ↔ established check_23bea56af515_18 x :=
  basis_iff check_23bea56af515_18 x
example : tests check_23bea56af515_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第二十三条（节选）　代表有权向本级人民代表大会提出对各方面工作的建议、批评和意见。
主体权利行使
-/
def check_23bea56af515_23 : Rule := ⟨.right, none, some "代表", "向本级人民代表大会提出对各方面工作的建议、批评和意见"⟩
theorem rule_23bea56af515_23 (x : Request) :
    basis check_23bea56af515_23 x = .entitled ↔ established check_23bea56af515_23 x :=
  basis_iff check_23bea56af515_23 x
example : tests check_23bea56af515_23 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第二十五条（节选）　代表可以通过多种方式听取、反映原选区选民或者原选举单位的意见和要求。
主体许可行为
-/
def check_23bea56af515_25 : Rule := ⟨.may, none, some "代表", "通过多种方式听取、反映原选区选民或者原选举单位的意见和要求"⟩
theorem rule_23bea56af515_25 (x : Request) :
    basis check_23bea56af515_25 x = .allowed ↔ established check_23bea56af515_25 x :=
  basis_iff check_23bea56af515_25 x
example : tests check_23bea56af515_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第二十九条（节选）　代表可以持代表证就地进行视察。
主体许可行为
-/
def check_23bea56af515_29 : Rule := ⟨.may, none, some "代表", "持代表证就地进行视察"⟩
theorem rule_23bea56af515_29 (x : Request) :
    basis check_23bea56af515_29 x = .allowed ↔ established check_23bea56af515_29 x :=
  basis_iff check_23bea56af515_29 x
example : tests check_23bea56af515_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第三十四条（节选）　县级人民代表大会代表可以列席原选区所在的乡、民族乡、镇的人民代表大会会议。
主体许可行为
-/
def check_23bea56af515_34 : Rule := ⟨.may, none, some "县级人民代表大会代表", "列席原选区所在的乡、民族乡、镇的人民代表大会会议"⟩
theorem rule_23bea56af515_34 (x : Request) :
    basis check_23bea56af515_34 x = .allowed ↔ established check_23bea56af515_34 x :=
  basis_iff check_23bea56af515_34 x
example : tests check_23bea56af515_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第三十六条（节选）　代表在本级人民代表大会闭会期间，有权向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见。
条件权利行使
-/
def check_23bea56af515_36 : Rule := ⟨.right, some "代表在本级人民代表大会闭会期间", none, "向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团提出对各方面工作的建议、批评和意见"⟩
theorem rule_23bea56af515_36 (x : Request) :
    basis check_23bea56af515_36 x = .entitled ↔ established check_23bea56af515_36 x :=
  basis_iff check_23bea56af515_36 x
example : tests check_23bea56af515_36 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第六十一条（节选）　选民或者选举单位有权依法罢免自己选出的代表。
主体权利行使
-/
def check_23bea56af515_61 : Rule := ⟨.right, none, some "选民或者选举单位", "依法罢免自己选出的代表"⟩
theorem rule_23bea56af515_61 (x : Request) :
    basis check_23bea56af515_61 x = .entitled ↔ established check_23bea56af515_61 x :=
  basis_iff check_23bea56af515_61 x
example : tests check_23bea56af515_61 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第二十五条（节选）　土地经营权流转期限为五年以上的，当事人可以依法向登记机构申请土地经营权登记。
条件许可行为
-/
def check_8d42223c7d3d_25 : Rule := ⟨.may, some "土地经营权流转期限为五年以上的", some "当事人", "依法向登记机构申请土地经营权登记"⟩
theorem rule_8d42223c7d3d_25 (x : Request) :
    basis check_8d42223c7d3d_25 x = .allowed ↔ established check_8d42223c7d3d_25 x :=
  basis_iff check_8d42223c7d3d_25 x
example : tests check_8d42223c7d3d_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第三十一条（节选）　县级以上人民政府农业农村、林业主管部门依法实施监督检查时，有权要求被检查单位或者个人提供与土地承包有关的文件或者资料。
条件权利行使
-/
def check_8d42223c7d3d_31 : Rule := ⟨.right, some "县级以上人民政府农业农村、林业主管部门依法实施监督检查时", none, "要求被检查单位或者个人提供与土地承包有关的文件或者资料"⟩
theorem rule_8d42223c7d3d_31 (x : Request) :
    basis check_8d42223c7d3d_31 x = .entitled ↔ established check_8d42223c7d3d_31 x :=
  basis_iff check_8d42223c7d3d_31 x
example : tests check_8d42223c7d3d_31 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第六条（节选）　设区的市人民政府可以对市辖区内的国有土地和农民集体所有的土地实行统一登记。
主体许可行为
-/
def check_feb9c044a4c4_6 : Rule := ⟨.may, none, some "设区的市人民政府", "对市辖区内的国有土地和农民集体所有的土地实行统一登记"⟩
theorem rule_feb9c044a4c4_6 (x : Request) :
    basis check_feb9c044a4c4_6 x = .allowed ↔ established check_feb9c044a4c4_6 x :=
  basis_iff check_feb9c044a4c4_6 x
example : tests check_feb9c044a4c4_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128272ec669e4
原文节选
第六条（节选）　师范院校毕业生到学校或者其他教育机构任教的，可以直接认定相应的教师资格；
条件许可行为
-/
def check_cf515eb8c550_6 : Rule := ⟨.may, some "师范院校毕业生到学校或者其他教育机构任教的", none, "直接认定相应的教师资格"⟩
theorem rule_cf515eb8c550_6 (x : Request) :
    basis check_cf515eb8c550_6 x = .allowed ↔ established check_cf515eb8c550_6 x :=
  basis_iff check_cf515eb8c550_6 x
example : tests check_cf515eb8c550_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第十条（节选）　村民委员会成员具备从事会计工作所需要的专业能力的，可以兼任村财会人员。
条件许可行为
-/
def check_6b19ac689f38_10 : Rule := ⟨.may, some "村民委员会成员具备从事会计工作所需要的专业能力的", none, "兼任村财会人员"⟩
theorem rule_6b19ac689f38_10 (x : Request) :
    basis check_6b19ac689f38_10 x = .allowed ↔ established check_6b19ac689f38_10 x :=
  basis_iff check_6b19ac689f38_10 x
example : tests check_6b19ac689f38_10 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第八条（节选）　县级以上人民政府渔业行政主管部门和渔业执法人员有权对从事渔业活动及与渔业有关活动的单位和个人进行监督检查。
主体权利行使
-/
def check_18009cbf8e22_8 : Rule := ⟨.right, none, some "县级以上人民政府渔业行政主管部门和渔业执法人员", "对从事渔业活动及与渔业有关活动的单位和个人进行监督检查"⟩
theorem rule_18009cbf8e22_8 (x : Request) :
    basis check_18009cbf8e22_8 x = .entitled ↔ established check_18009cbf8e22_8 x :=
  basis_iff check_18009cbf8e22_8 x
example : tests check_18009cbf8e22_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a196040db
原文节选
第三十四条（节选）　职业中介机构提供公益性就业服务的，可以按照规定享受补贴。
条件许可行为
-/
def check_b44000a27e24_34 : Rule := ⟨.may, some "职业中介机构提供公益性就业服务的", none, "按照规定享受补贴"⟩
theorem rule_b44000a27e24_34 (x : Request) :
    basis check_b44000a27e24_34 x = .allowed ↔ established check_b44000a27e24_34 x :=
  basis_iff check_b44000a27e24_34 x
example : tests check_b44000a27e24_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第三十三条（节选）　属于小型建设工程范围的，可以适当合并；
条件许可行为
-/
def check_a1f0a083c243_33 : Rule := ⟨.may, some "属于小型建设工程范围的", none, "适当合并"⟩
theorem rule_a1f0a083c243_33 (x : Request) :
    basis check_a1f0a083c243_33 x = .allowed ↔ established check_a1f0a083c243_33 x :=
  basis_iff check_a1f0a083c243_33 x
example : tests check_a1f0a083c243_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019512e163a062b8
原文节选
第十七条（节选）　符合国家规定条件的，可以改为行政区。
条件许可行为
-/
def check_18d6218f977b_17 : Rule := ⟨.may, some "符合国家规定条件的", none, "改为行政区"⟩
theorem rule_18d6218f977b_17 (x : Request) :
    basis check_18d6218f977b_17 x = .allowed ↔ established check_18d6218f977b_17 x :=
  basis_iff check_18d6218f977b_17 x
example : tests check_18d6218f977b_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第十四条（节选）　志愿服务组织可以依法采取社会团体、社会服务机构、基金会等组织形式。
主体许可行为
-/
def check_bc1e5508ad48_14 : Rule := ⟨.may, none, some "志愿服务组织", "依法采取社会团体、社会服务机构、基金会等组织形式"⟩
theorem rule_bc1e5508ad48_14 (x : Request) :
    basis check_bc1e5508ad48_14 x = .allowed ↔ established check_bc1e5508ad48_14 x :=
  basis_iff check_bc1e5508ad48_14 x
example : tests check_bc1e5508ad48_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第二十五条（节选）　具有公开募捐资格的慈善组织放弃公开募捐资格的，可以向其登记的民政部门或者其他部门申请注销公开募捐资格。
条件许可行为
-/
def check_5f75e283cdf8_25 : Rule := ⟨.may, some "具有公开募捐资格的慈善组织放弃公开募捐资格的", none, "向其登记的民政部门或者其他部门申请注销公开募捐资格"⟩
theorem rule_5f75e283cdf8_25 (x : Request) :
    basis check_5f75e283cdf8_25 x = .allowed ↔ established check_5f75e283cdf8_25 x :=
  basis_iff check_5f75e283cdf8_25 x
example : tests check_5f75e283cdf8_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第二十八条（节选）　开展群众性互助互济活动的，可以依法委托慈善组织进行财产和项目管理或者依法设立慈善信托。
条件许可行为
-/
def check_5f75e283cdf8_28 : Rule := ⟨.may, some "开展群众性互助互济活动的", none, "依法委托慈善组织进行财产和项目管理或者依法设立慈善信托"⟩
theorem rule_5f75e283cdf8_28 (x : Request) :
    basis check_5f75e283cdf8_28 x = .allowed ↔ established check_5f75e283cdf8_28 x :=
  basis_iff check_5f75e283cdf8_28 x
example : tests check_5f75e283cdf8_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第三十五条（节选）　自然人以遗嘱方式将个人财产捐赠给慈善组织的，可以明确捐赠清单、捐赠方式、交付时间等事项。
条件许可行为
-/
def check_5f75e283cdf8_35 : Rule := ⟨.may, some "自然人以遗嘱方式将个人财产捐赠给慈善组织的", none, "明确捐赠清单、捐赠方式、交付时间等事项"⟩
theorem rule_5f75e283cdf8_35 (x : Request) :
    basis check_5f75e283cdf8_35 x = .allowed ↔ established check_5f75e283cdf8_35 x :=
  basis_iff check_5f75e283cdf8_35 x
example : tests check_5f75e283cdf8_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第十条（节选）　自然人、法人和其他组织可以自行或者委托技术贸易机构进行技术交易活动。
主体许可行为
-/
def check_65ecae6791f3_10 : Rule := ⟨.may, none, some "自然人、法人和其他组织", "自行或者委托技术贸易机构进行技术交易活动"⟩
theorem rule_65ecae6791f3_10 (x : Request) :
    basis check_65ecae6791f3_10 x = .allowed ↔ established check_65ecae6791f3_10 x :=
  basis_iff check_65ecae6791f3_10 x
example : tests check_65ecae6791f3_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第十六条（节选）　以技术成果作价出资的，可以协商作价或者评估作价；
条件许可行为
-/
def check_65ecae6791f3_16 : Rule := ⟨.may, some "以技术成果作价出资的", none, "协商作价或者评估作价"⟩
theorem rule_65ecae6791f3_16 (x : Request) :
    basis check_65ecae6791f3_16 x = .allowed ↔ established check_65ecae6791f3_16 x :=
  basis_iff check_65ecae6791f3_16 x
example : tests check_65ecae6791f3_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第二十三条（节选）　当事人可以通过和解或者调解解决技术合同争议。
主体许可行为
-/
def check_65ecae6791f3_23 : Rule := ⟨.may, none, some "当事人", "通过和解或者调解解决技术合同争议"⟩
theorem rule_65ecae6791f3_23 (x : Request) :
    basis check_65ecae6791f3_23 x = .allowed ↔ established check_65ecae6791f3_23 x :=
  basis_iff check_65ecae6791f3_23 x
example : tests check_65ecae6791f3_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830cad67459
原文节选
第三十三条（节选）　当事人认为行政机关和行使行政职权的其他组织在实施技术市场管理过程中侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_65ecae6791f3_33 : Rule := ⟨.may, some "当事人认为行政机关和行使行政职权的其他组织在实施技术市场管理过程中侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_65ecae6791f3_33 (x : Request) :
    basis check_65ecae6791f3_33 x = .allowed ↔ established check_65ecae6791f3_33 x :=
  basis_iff check_65ecae6791f3_33 x
example : tests check_65ecae6791f3_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第二十二条（节选）　对非国有不可移动文物进行保养、修缮的，县级以上人民政府可以予以补助。
条件许可行为
-/
def check_bf4fbe9dcf81_22 : Rule := ⟨.may, some "对非国有不可移动文物进行保养、修缮的", some "县级以上人民政府", "予以补助"⟩
theorem rule_bf4fbe9dcf81_22 (x : Request) :
    basis check_bf4fbe9dcf81_22 x = .allowed ↔ established check_bf4fbe9dcf81_22 x :=
  basis_iff check_bf4fbe9dcf81_22 x
example : tests check_bf4fbe9dcf81_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第三十四条（节选）　县级以上人民政府可以通过适当方式对考古调查、勘探、发掘工作给予支持。
主体许可行为
-/
def check_bf4fbe9dcf81_34 : Rule := ⟨.may, none, some "县级以上人民政府", "通过适当方式对考古调查、勘探、发掘工作给予支持"⟩
theorem rule_bf4fbe9dcf81_34 (x : Request) :
    basis check_bf4fbe9dcf81_34 x = .allowed ↔ established check_bf4fbe9dcf81_34 x :=
  basis_iff check_bf4fbe9dcf81_34 x
example : tests check_bf4fbe9dcf81_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128364e5e7626
原文节选
第九条（节选）　旅游经营者和旅游从业人员可以依法成立或者参加行业组织。
主体许可行为
-/
def check_09bd5585ebde_9 : Rule := ⟨.may, none, some "旅游经营者和旅游从业人员", "依法成立或者参加行业组织"⟩
theorem rule_09bd5585ebde_9 (x : Request) :
    basis check_09bd5585ebde_9 x = .allowed ↔ established check_09bd5585ebde_9 x :=
  basis_iff check_09bd5585ebde_9 x
example : tests check_09bd5585ebde_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第十六条（节选）　无法消除的，可以责令其暂停发射。
条件许可行为
-/
def check_64bbfdf49564_16 : Rule := ⟨.may, some "无法消除的", none, "责令其暂停发射"⟩
theorem rule_64bbfdf49564_16 (x : Request) :
    basis check_64bbfdf49564_16 x = .allowed ↔ established check_64bbfdf49564_16 x :=
  basis_iff check_64bbfdf49564_16 x
example : tests check_64bbfdf49564_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第十三条（节选）　未成年人发现人身权益以及其他合法权益遭受侵害的，可以向公安、民政、教育等有关部门以及所在学校、居民委员会、村民委员会、共产主义青年团、妇女联合会等单位投诉、反映或者求助。
条件许可行为
-/
def check_bb709dcc5de3_13 : Rule := ⟨.may, some "未成年人发现人身权益以及其他合法权益遭受侵害的", none, "向公安、民政、教育等有关部门以及所在学校、居民委员会、村民委员会、共产主义青年团、妇女联合会等单位投诉、反映或者求助"⟩
theorem rule_bb709dcc5de3_13 (x : Request) :
    basis check_bb709dcc5de3_13 x = .allowed ↔ established check_bb709dcc5de3_13 x :=
  basis_iff check_bb709dcc5de3_13 x
example : tests check_bb709dcc5de3_13 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第四十三条（节选）　遭受网络欺凌的未成年人及其父母或者其他监护人有权通知网络服务提供者采取删除、屏蔽、断开链接等措施。
主体权利行使
-/
def check_bb709dcc5de3_43 : Rule := ⟨.right, none, some "遭受网络欺凌的未成年人及其父母或者其他监护人", "通知网络服务提供者采取删除、屏蔽、断开链接等措施"⟩
theorem rule_bb709dcc5de3_43 (x : Request) :
    basis check_bb709dcc5de3_43 x = .entitled ↔ established check_bb709dcc5de3_43 x :=
  basis_iff check_bb709dcc5de3_43 x
example : tests check_bb709dcc5de3_43 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第十七条（节选）　社会团体可以协调相关市场主体共同制定团体标准。
主体许可行为
-/
def check_9a2c971c9263_17 : Rule := ⟨.may, none, some "社会团体", "协调相关市场主体共同制定团体标准"⟩
theorem rule_9a2c971c9263_17 (x : Request) :
    basis check_9a2c971c9263_17 x = .allowed ↔ established check_9a2c971c9263_17 x :=
  basis_iff check_9a2c971c9263_17 x
example : tests check_9a2c971c9263_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第十八条（节选）　企业可以根据生产经营活动的需要自行制定企业标准。
主体许可行为
-/
def check_9a2c971c9263_18 : Rule := ⟨.may, none, some "企业", "根据生产经营活动的需要自行制定企业标准"⟩
theorem rule_9a2c971c9263_18 (x : Request) :
    basis check_9a2c971c9263_18 x = .allowed ↔ established check_9a2c971c9263_18 x :=
  basis_iff check_9a2c971c9263_18 x
example : tests check_9a2c971c9263_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第二十三条（节选）　有清真饮食习惯的少数民族人员较多的学校、企业、养老机构等单位提供集体就餐的，可以设置清真餐厅或者清真窗口。
条件许可行为
-/
def check_a9a5c0a9a0a5_23 : Rule := ⟨.may, some "有清真饮食习惯的少数民族人员较多的学校、企业、养老机构等单位提供集体就餐的", none, "设置清真餐厅或者清真窗口"⟩
theorem rule_a9a5c0a9a0a5_23 (x : Request) :
    basis check_a9a5c0a9a0a5_23 x = .allowed ↔ established check_a9a5c0a9a0a5_23 x :=
  basis_iff check_a9a5c0a9a0a5_23 x
example : tests check_a9a5c0a9a0a5_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第六十五条（节选）　有条件的，可以开展区域联网供水。
条件许可行为
-/
def check_8979e7549857_65 : Rule := ⟨.may, some "有条件的", none, "开展区域联网供水"⟩
theorem rule_8979e7549857_65 (x : Request) :
    basis check_8979e7549857_65 x = .allowed ↔ established check_8979e7549857_65 x :=
  basis_iff check_8979e7549857_65 x
example : tests check_8979e7549857_65 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第二十三条（节选）　县级以上人民政府交通运输主管部门和公安机关可以在公路或者公路出入口、车辆停放场所等地开展流动执法检查；
主体许可行为
-/
def check_766ff4c17d8e_23 : Rule := ⟨.may, none, some "县级以上人民政府交通运输主管部门和公安机关", "在公路或者公路出入口、车辆停放场所等地开展流动执法检查"⟩
theorem rule_766ff4c17d8e_23 (x : Request) :
    basis check_766ff4c17d8e_23 x = .allowed ↔ established check_766ff4c17d8e_23 x :=
  basis_iff check_766ff4c17d8e_23 x
example : tests check_766ff4c17d8e_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第六条（节选）　省自然资源主管部门可以制定省测绘地理信息技术规范。
主体许可行为
-/
def check_c01ec17fe3ce_6 : Rule := ⟨.may, none, some "省自然资源主管部门", "制定省测绘地理信息技术规范"⟩
theorem rule_c01ec17fe3ce_6 (x : Request) :
    basis check_c01ec17fe3ce_6 x = .allowed ↔ established check_c01ec17fe3ce_6 x :=
  basis_iff check_c01ec17fe3ce_6 x
example : tests check_c01ec17fe3ce_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702d5f474f483a
原文节选
第二十二条（节选）　工程建设项目涉及多项测绘服务的，建设单位可以一并委托具备相应资质的单位进行综合测绘；
条件许可行为
-/
def check_c01ec17fe3ce_22 : Rule := ⟨.may, some "工程建设项目涉及多项测绘服务的", some "建设单位", "一并委托具备相应资质的单位进行综合测绘"⟩
theorem rule_c01ec17fe3ce_22 (x : Request) :
    basis check_c01ec17fe3ce_22 x = .allowed ↔ established check_c01ec17fe3ce_22 x :=
  basis_iff check_c01ec17fe3ce_22 x
example : tests check_c01ec17fe3ce_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第七条（节选）　消费者有权要求经营者提供安全的消费场所和环境。
主体权利行使
-/
def check_4ff885f9e29d_7 : Rule := ⟨.right, none, some "消费者", "要求经营者提供安全的消费场所和环境"⟩
theorem rule_4ff885f9e29d_7 (x : Request) :
    basis check_4ff885f9e29d_7 x = .entitled ↔ established check_4ff885f9e29d_7 x :=
  basis_iff check_4ff885f9e29d_7 x
example : tests check_4ff885f9e29d_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第九条（节选）　消费者有权拒绝经营者的强制交易行为。
主体权利行使
-/
def check_4ff885f9e29d_9 : Rule := ⟨.right, none, some "消费者", "拒绝经营者的强制交易行为"⟩
theorem rule_4ff885f9e29d_9 (x : Request) :
    basis check_4ff885f9e29d_9 x = .entitled ↔ established check_4ff885f9e29d_9 x :=
  basis_iff check_4ff885f9e29d_9 x
example : tests check_4ff885f9e29d_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第十三条（节选）　消费者有权依法成立维护自身合法权益的社会组织。
主体权利行使
-/
def check_4ff885f9e29d_13 : Rule := ⟨.right, none, some "消费者", "依法成立维护自身合法权益的社会组织"⟩
theorem rule_4ff885f9e29d_13 (x : Request) :
    basis check_4ff885f9e29d_13 x = .entitled ↔ established check_4ff885f9e29d_13 x :=
  basis_iff check_4ff885f9e29d_13 x
example : tests check_4ff885f9e29d_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第十四条（节选）　消费者有权对国家机关及其工作人员保护消费者权益的工作提出批评和建议。
主体权利行使
-/
def check_4ff885f9e29d_14 : Rule := ⟨.right, none, some "消费者", "对国家机关及其工作人员保护消费者权益的工作提出批评和建议"⟩
theorem rule_4ff885f9e29d_14 (x : Request) :
    basis check_4ff885f9e29d_14 x = .entitled ↔ established check_4ff885f9e29d_14 x :=
  basis_iff check_4ff885f9e29d_14 x
example : tests check_4ff885f9e29d_14 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第六十七条（节选）　投诉事项涉及商品和服务质量问题的，可以委托具备资格的鉴定人进行鉴定或者提请有关部门和单位作出处理；
条件许可行为
-/
def check_4ff885f9e29d_67 : Rule := ⟨.may, some "投诉事项涉及商品和服务质量问题的", none, "委托具备资格的鉴定人进行鉴定或者提请有关部门和单位作出处理"⟩
theorem rule_4ff885f9e29d_67 (x : Request) :
    basis check_4ff885f9e29d_67 x = .allowed ↔ established check_4ff885f9e29d_67 x :=
  basis_iff check_4ff885f9e29d_67 x
example : tests check_4ff885f9e29d_67 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第七十二条（节选）　广告经营者、发布者不能提供经营者真实名称、地址和有效联系方式的，可以向广告经营者、发布者要求赔偿。
条件许可行为
-/
def check_4ff885f9e29d_72 : Rule := ⟨.may, some "广告经营者、发布者不能提供经营者真实名称、地址和有效联系方式的", none, "向广告经营者、发布者要求赔偿"⟩
theorem rule_4ff885f9e29d_72 (x : Request) :
    basis check_4ff885f9e29d_72 x = .allowed ↔ established check_4ff885f9e29d_72 x :=
  basis_iff check_4ff885f9e29d_72 x
example : tests check_4ff885f9e29d_72 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第七十七条（节选）　经消费者协会或者其他消费者组织、有关部门调解达成协议的，有关当事人可以依法共同向人民法院申请确认其法律效力。
条件许可行为
-/
def check_4ff885f9e29d_77 : Rule := ⟨.may, some "经消费者协会或者其他消费者组织、有关部门调解达成协议的", some "有关当事人", "依法共同向人民法院申请确认其法律效力"⟩
theorem rule_4ff885f9e29d_77 (x : Request) :
    basis check_4ff885f9e29d_77 x = .allowed ↔ established check_4ff885f9e29d_77 x :=
  basis_iff check_4ff885f9e29d_77 x
example : tests check_4ff885f9e29d_77 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第三十四条（节选）　学校、科研机构以及其他组织可以利用湿地资源开展湿地科学知识普及、现场教学和学术交流等活动。
主体许可行为
-/
def check_e416b85a7b66_34 : Rule := ⟨.may, none, some "学校、科研机构以及其他组织", "利用湿地资源开展湿地科学知识普及、现场教学和学术交流等活动"⟩
theorem rule_e416b85a7b66_34 (x : Request) :
    basis check_e416b85a7b66_34 x = .allowed ↔ established check_e416b85a7b66_34 x :=
  basis_iff check_e416b85a7b66_34 x
example : tests check_e416b85a7b66_34 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed3cb5c57ff
原文节选
第五十条（节选）　致使国家利益或者社会公共利益受到侵害的，人民检察院可以依法提起公益诉讼。
条件许可行为
-/
def check_e416b85a7b66_50 : Rule := ⟨.may, some "致使国家利益或者社会公共利益受到侵害的", some "人民检察院", "依法提起公益诉讼"⟩
theorem rule_e416b85a7b66_50 (x : Request) :
    basis check_e416b85a7b66_50 x = .allowed ↔ established check_e416b85a7b66_50 x :=
  basis_iff check_e416b85a7b66_50 x
example : tests check_e416b85a7b66_50 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第八条（节选）　机关、团体、企业事业单位及其他组织可以根据实际情况设立爱国卫生组织或者指定人员负责爱国卫生日常工作。
主体许可行为
-/
def check_ed99be269c28_8 : Rule := ⟨.may, none, some "机关、团体、企业事业单位及其他组织", "根据实际情况设立爱国卫生组织或者指定人员负责爱国卫生日常工作"⟩
theorem rule_ed99be269c28_8 (x : Request) :
    basis check_ed99be269c28_8 x = .allowed ↔ established check_ed99be269c28_8 x :=
  basis_iff check_ed99be269c28_8 x
example : tests check_ed99be269c28_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第八条（节选）　配套设施设备能够分割并独立使用的，可以划定为不同的物业服务区域。
条件许可行为
-/
def check_4a45af942e52_8 : Rule := ⟨.may, some "配套设施设备能够分割并独立使用的", none, "划定为不同的物业服务区域"⟩
theorem rule_4a45af942e52_8 (x : Request) :
    basis check_4a45af942e52_8 x = .allowed ↔ established check_4a45af942e52_8 x :=
  basis_iff check_4a45af942e52_8 x
example : tests check_4a45af942e52_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第六十八条（节选）　业主可以将其委托给物业服务人承担。
主体许可行为
-/
def check_4a45af942e52_68 : Rule := ⟨.may, none, some "业主", "将其委托给物业服务人承担"⟩
theorem rule_4a45af942e52_68 (x : Request) :
    basis check_4a45af942e52_68 x = .allowed ↔ established check_4a45af942e52_68 x :=
  basis_iff check_4a45af942e52_68 x
example : tests check_4a45af942e52_68 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第二十一条（节选）　特殊需要儿童、青少年的父母或者其他监护人与学校就入学、转学安排发生争议的，可以向学校的主管教育行政部门申请处理。
条件许可行为
-/
def check_8055cd1bac91_21 : Rule := ⟨.may, some "特殊需要儿童、青少年的父母或者其他监护人与学校就入学、转学安排发生争议的", none, "向学校的主管教育行政部门申请处理"⟩
theorem rule_8055cd1bac91_21 (x : Request) :
    basis check_8055cd1bac91_21 x = .allowed ↔ established check_8055cd1bac91_21 x :=
  basis_iff check_8055cd1bac91_21 x
example : tests check_8055cd1bac91_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第三十九条（节选）　县级以上人民政府教育、人力资源社会保障部门可以对特殊教育教师职称评审等工作实行单独评价；
主体许可行为
-/
def check_8055cd1bac91_39 : Rule := ⟨.may, none, some "县级以上人民政府教育、人力资源社会保障部门", "对特殊教育教师职称评审等工作实行单独评价"⟩
theorem rule_8055cd1bac91_39 (x : Request) :
    basis check_8055cd1bac91_39 x = .allowed ↔ established check_8055cd1bac91_39 x :=
  basis_iff check_8055cd1bac91_39 x
example : tests check_8055cd1bac91_39 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第二十五条（节选）　就地预处理达到排放标准的，可以依法排入市政污水管网。
条件许可行为
-/
def check_199caf521fb5_25 : Rule := ⟨.may, some "就地预处理达到排放标准的", none, "依法排入市政污水管网"⟩
theorem rule_199caf521fb5_25 (x : Request) :
    basis check_199caf521fb5_25 x = .allowed ↔ established check_199caf521fb5_25 x :=
  basis_iff check_199caf521fb5_25 x
example : tests check_199caf521fb5_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3d8ceff7acb
原文节选
第二十三条（节选）　不及时修剪或者砍伐的，电力设施产权人可以依法修剪或者砍伐。
条件许可行为
-/
def check_eb386d22c9e8_23 : Rule := ⟨.may, some "不及时修剪或者砍伐的", some "电力设施产权人", "依法修剪或者砍伐"⟩
theorem rule_eb386d22c9e8_23 (x : Request) :
    basis check_eb386d22c9e8_23 x = .allowed ↔ established check_eb386d22c9e8_23 x :=
  basis_iff check_eb386d22c9e8_23 x
example : tests check_eb386d22c9e8_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10423de63e6
原文节选
第二十七条（节选）　当事人达成知识产权纠纷调解协议的，可以依法向人民法院申请司法确认。
条件许可行为
-/
def check_b7e696fad17c_27 : Rule := ⟨.may, some "当事人达成知识产权纠纷调解协议的", none, "依法向人民法院申请司法确认"⟩
theorem rule_b7e696fad17c_27 (x : Request) :
    basis check_b7e696fad17c_27 x = .allowed ↔ established check_b7e696fad17c_27 x :=
  basis_iff check_b7e696fad17c_27 x
example : tests check_b7e696fad17c_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第二十六条（节选）　社区矫正对象有丧偶、离异、失业、患严重疾病或者其他可能影响心理健康情形的，可以根据需要对其进行心理辅导。
条件许可行为
-/
def check_510e976a94a3_26 : Rule := ⟨.may, some "社区矫正对象有丧偶、离异、失业、患严重疾病或者其他可能影响心理健康情形的", none, "根据需要对其进行心理辅导"⟩
theorem rule_510e976a94a3_26 (x : Request) :
    basis check_510e976a94a3_26 x = .allowed ↔ established check_510e976a94a3_26 x :=
  basis_iff check_510e976a94a3_26 x
example : tests check_510e976a94a3_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省社区矫正工作条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c3ad10d47971
原文节选
第四十一条（节选）　社区矫正对象无其他基本医疗保障的，可以按照规定参加所在地的城乡居民基本医疗保险。
条件许可行为
-/
def check_510e976a94a3_41 : Rule := ⟨.may, some "社区矫正对象无其他基本医疗保障的", none, "按照规定参加所在地的城乡居民基本医疗保险"⟩
theorem rule_510e976a94a3_41 (x : Request) :
    basis check_510e976a94a3_41 x = .allowed ↔ established check_510e976a94a3_41 x :=
  basis_iff check_510e976a94a3_41 x
example : tests check_510e976a94a3_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文节选
第二十二条（节选）　公民、法人和其他组织有权向县级以上人民政府人口和计划生育、卫生、食品药品监督管理等行政部门检举违反本规定的行为。
主体权利行使
-/
def check_5dbd15b1fc65_22 : Rule := ⟨.right, none, some "公民、法人和其他组织", "向县级以上人民政府人口和计划生育、卫生、食品药品监督管理等行政部门检举违反本规定的行为"⟩
theorem rule_5dbd15b1fc65_22 (x : Request) :
    basis check_5dbd15b1fc65_22 x = .entitled ↔ established check_5dbd15b1fc65_22 x :=
  basis_iff check_5dbd15b1fc65_22 x
example : tests check_5dbd15b1fc65_22 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文节选
第二十五条（节选）　公民、法人和其他组织认为行政机关在实施本规定过程中侵犯其合法权益的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_5dbd15b1fc65_25 : Rule := ⟨.may, some "公民、法人和其他组织认为行政机关在实施本规定过程中侵犯其合法权益的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_5dbd15b1fc65_25 (x : Request) :
    basis check_5dbd15b1fc65_25 x = .allowed ↔ established check_5dbd15b1fc65_25 x :=
  basis_iff check_5dbd15b1fc65_25 x
example : tests check_5dbd15b1fc65_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第三十七条（节选）　因技术原因认定有困难的，可以委托具有资质的戒毒医疗机构进行认定。
条件许可行为
-/
def check_6858842852fa_37 : Rule := ⟨.may, some "因技术原因认定有困难的", none, "委托具有资质的戒毒医疗机构进行认定"⟩
theorem rule_6858842852fa_37 (x : Request) :
    basis check_6858842852fa_37 x = .allowed ↔ established check_6858842852fa_37 x :=
  basis_iff check_6858842852fa_37 x
example : tests check_6858842852fa_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第三十九条（节选）　经认证合格的，可以在包装上使用认证标识。
条件许可行为
-/
def check_d9e5e12fe0d8_39 : Rule := ⟨.may, some "经认证合格的", none, "在包装上使用认证标识"⟩
theorem rule_d9e5e12fe0d8_39 (x : Request) :
    basis check_d9e5e12fe0d8_39 x = .allowed ↔ established check_d9e5e12fe0d8_39 x :=
  basis_iff check_d9e5e12fe0d8_39 x
example : tests check_d9e5e12fe0d8_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第五十四条（节选）　农业农村主管部门在调解、处理种子质量纠纷时，可以根据需要组织进行田间现场鉴定；
条件许可行为
-/
def check_d9e5e12fe0d8_54 : Rule := ⟨.may, some "农业农村主管部门在调解、处理种子质量纠纷时", none, "根据需要组织进行田间现场鉴定"⟩
theorem rule_d9e5e12fe0d8_54 (x : Request) :
    basis check_d9e5e12fe0d8_54 x = .allowed ↔ established check_d9e5e12fe0d8_54 x :=
  basis_iff check_d9e5e12fe0d8_54 x
example : tests check_d9e5e12fe0d8_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第六十一条（节选）　省人民政府林业主管部门可以在国务院林业主管部门确定的主要林木之外确定其他八种以下的主要林木；
主体许可行为
-/
def check_d9e5e12fe0d8_61 : Rule := ⟨.may, none, some "省人民政府林业主管部门", "在国务院林业主管部门确定的主要林木之外确定其他八种以下的主要林木"⟩
theorem rule_d9e5e12fe0d8_61 (x : Request) :
    basis check_d9e5e12fe0d8_61 x = .allowed ↔ established check_d9e5e12fe0d8_61 x :=
  basis_iff check_d9e5e12fe0d8_61 x
example : tests check_d9e5e12fe0d8_61 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第三十条（节选）　科学技术工作者因合法权益受到侵害依法向仲裁机构申请仲裁或者向人民法院起诉的，科学技术协会可以提供必要的支持和帮助。
条件许可行为
-/
def check_cdb8732df41e_30 : Rule := ⟨.may, some "科学技术工作者因合法权益受到侵害依法向仲裁机构申请仲裁或者向人民法院起诉的", some "科学技术协会", "提供必要的支持和帮助"⟩
theorem rule_cdb8732df41e_30 (x : Request) :
    basis check_cdb8732df41e_30 x = .allowed ↔ established check_cdb8732df41e_30 x :=
  basis_iff check_cdb8732df41e_30 x
example : tests check_cdb8732df41e_30 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f048d30f052f2
原文节选
第五十一条（节选）　对达到国际先进水平、有重大市场应用前景的，可以制定专项扶持政策。
条件许可行为
-/
def check_4b91f803c4ce_51 : Rule := ⟨.may, some "对达到国际先进水平、有重大市场应用前景的", none, "制定专项扶持政策"⟩
theorem rule_4b91f803c4ce_51 (x : Request) :
    basis check_4b91f803c4ce_51 x = .allowed ↔ established check_4b91f803c4ce_51 x :=
  basis_iff check_4b91f803c4ce_51 x
example : tests check_4b91f803c4ce_51 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第二十八条（节选）　突发事件发生后，应急指挥机构可以设立现场指挥部。
条件许可行为
-/
def check_b3e14f148fa0_28 : Rule := ⟨.may, some "突发事件发生后", some "应急指挥机构", "设立现场指挥部"⟩
theorem rule_b3e14f148fa0_28 (x : Request) :
    basis check_b3e14f148fa0_28 x = .allowed ↔ established check_b3e14f148fa0_28 x :=
  basis_iff check_b3e14f148fa0_28 x
example : tests check_b3e14f148fa0_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第八条（节选）　乡镇、街道、村、社区和学校、医疗机构、企业等单位可以建立红十字会基层组织。
主体许可行为
-/
def check_4a2b9f1a077d_8 : Rule := ⟨.may, none, some "乡镇、街道、村、社区和学校、医疗机构、企业等单位", "建立红十字会基层组织"⟩
theorem rule_4a2b9f1a077d_8 (x : Request) :
    basis check_4a2b9f1a077d_8 x = .allowed ↔ established check_4a2b9f1a077d_8 x :=
  basis_iff check_4a2b9f1a077d_8 x
example : tests check_4a2b9f1a077d_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第二十五条（节选）　列入保护名录的红色文化遗存保护责任人不具备修缮、修复能力的，可以向县级以上人民政府申请支持。
条件许可行为
-/
def check_da4d6a09815e_25 : Rule := ⟨.may, some "列入保护名录的红色文化遗存保护责任人不具备修缮、修复能力的", none, "向县级以上人民政府申请支持"⟩
theorem rule_da4d6a09815e_25 (x : Request) :
    basis check_da4d6a09815e_25 x = .allowed ↔ established check_da4d6a09815e_25 x :=
  basis_iff check_da4d6a09815e_25 x
example : tests check_da4d6a09815e_25 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第二十条（节选）　有关主管部门或单位在接到统计机构处理建议通知书之日起二个月未作处理或处理不当的，统计机构可以报请同级人民政府处理或纠正。
条件许可行为
-/
def check_4a8782d81a4a_20 : Rule := ⟨.may, some "有关主管部门或单位在接到统计机构处理建议通知书之日起二个月未作处理或处理不当的", some "统计机构", "报请同级人民政府处理或纠正"⟩
theorem rule_4a8782d81a4a_20 (x : Request) :
    basis check_4a8782d81a4a_20 x = .allowed ↔ established check_4a8782d81a4a_20 x :=
  basis_iff check_4a8782d81a4a_20 x
example : tests check_4a8782d81a4a_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第十五条（节选）　不能亲自照料护理的，可以按照老年人的意愿委托他人或者养老机构等照料护理。
条件许可行为
-/
def check_e3e16226b9ab_15 : Rule := ⟨.may, some "不能亲自照料护理的", none, "按照老年人的意愿委托他人或者养老机构等照料护理"⟩
theorem rule_e3e16226b9ab_15 (x : Request) :
    basis check_e3e16226b9ab_15 x = .allowed ↔ established check_e3e16226b9ab_15 x :=
  basis_iff check_e3e16226b9ab_15 x
example : tests check_e3e16226b9ab_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第十八条（节选）　老年人对赡养内容自愿公开的，所在基层群众性自治组织、老年人组织可以以适当方式公开。
条件许可行为
-/
def check_e3e16226b9ab_18 : Rule := ⟨.may, some "老年人对赡养内容自愿公开的", some "所在基层群众性自治组织、老年人组织", "以适当方式公开"⟩
theorem rule_e3e16226b9ab_18 (x : Request) :
    basis check_e3e16226b9ab_18 x = .allowed ↔ established check_e3e16226b9ab_18 x :=
  basis_iff check_e3e16226b9ab_18 x
example : tests check_e3e16226b9ab_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第五十三条（节选）　老年人和老年人组织有权向国家机关提出老年人权益保障、老龄事业发展等方面的意见和建议。
主体权利行使
-/
def check_e3e16226b9ab_53 : Rule := ⟨.right, none, some "老年人和老年人组织", "向国家机关提出老年人权益保障、老龄事业发展等方面的意见和建议"⟩
theorem rule_e3e16226b9ab_53 (x : Request) :
    basis check_e3e16226b9ab_53 x = .entitled ↔ established check_e3e16226b9ab_53 x :=
  basis_iff check_e3e16226b9ab_53 x
example : tests check_e3e16226b9ab_53 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第十四条（节选）　老年大学、老年学校可以利用自身优质教育资源举办分校或者与社会力量联合办学。
主体许可行为
-/
def check_eee2441a15a0_14 : Rule := ⟨.may, none, some "老年大学、老年学校", "利用自身优质教育资源举办分校或者与社会力量联合办学"⟩
theorem rule_eee2441a15a0_14 (x : Request) :
    basis check_eee2441a15a0_14 x = .allowed ↔ established check_eee2441a15a0_14 x :=
  basis_iff check_eee2441a15a0_14 x
example : tests check_eee2441a15a0_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb104cb34f9a
原文节选
第三十一条（节选）　老年教育机构可以按照有关规定收取学费。
主体许可行为
-/
def check_eee2441a15a0_31 : Rule := ⟨.may, none, some "老年教育机构", "按照有关规定收取学费"⟩
theorem rule_eee2441a15a0_31 (x : Request) :
    basis check_eee2441a15a0_31 x = .allowed ↔ established check_eee2441a15a0_31 x :=
  basis_iff check_eee2441a15a0_31 x
example : tests check_eee2441a15a0_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8185d890658
原文节选
第十八条（节选）　符合条件的中等职业学校可以与专科层次高等职业学校合作实施专科层次的职业教育。
主体许可行为
-/
def check_e10d17b81038_18 : Rule := ⟨.may, none, some "符合条件的中等职业学校", "与专科层次高等职业学校合作实施专科层次的职业教育"⟩
theorem rule_e10d17b81038_18 (x : Request) :
    basis check_e10d17b81038_18 x = .allowed ↔ established check_e10d17b81038_18 x :=
  basis_iff check_e10d17b81038_18 x
example : tests check_e10d17b81038_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第二十四条（节选）　当事人对职业病诊断结果有异议的，可以向省职业病诊断鉴定委员会申请鉴定；
条件许可行为
-/
def check_35c975c35eb8_24 : Rule := ⟨.may, some "当事人对职业病诊断结果有异议的", none, "向省职业病诊断鉴定委员会申请鉴定"⟩
theorem rule_35c975c35eb8_24 (x : Request) :
    basis check_35c975c35eb8_24 x = .allowed ↔ established check_35c975c35eb8_24 x :=
  basis_iff check_35c975c35eb8_24 x
example : tests check_35c975c35eb8_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128895a724039
原文节选
第四十二条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_35c975c35eb8_42 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_35c975c35eb8_42 (x : Request) :
    basis check_35c975c35eb8_42 x = .allowed ↔ established check_35c975c35eb8_42 x :=
  basis_iff check_35c975c35eb8_42 x
example : tests check_35c975c35eb8_42 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第十五条（节选）　著作权人和与著作权有关的权利人可以授权著作权集体管理组织行使著作权或者与著作权有关的权利。
主体许可行为
-/
def check_db26ec271489_15 : Rule := ⟨.may, none, some "著作权人和与著作权有关的权利人", "授权著作权集体管理组织行使著作权或者与著作权有关的权利"⟩
theorem rule_db26ec271489_15 (x : Request) :
    basis check_db26ec271489_15 x = .allowed ↔ established check_db26ec271489_15 x :=
  basis_iff check_db26ec271489_15 x
example : tests check_db26ec271489_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第三十六条（节选）　当事人对行政处罚决定不服的，可以在收到行政处罚决定书之日起三个月内向人民法院起诉。
条件许可行为
-/
def check_db26ec271489_36 : Rule := ⟨.may, some "当事人对行政处罚决定不服的", none, "在收到行政处罚决定书之日起三个月内向人民法院起诉"⟩
theorem rule_db26ec271489_36 (x : Request) :
    basis check_db26ec271489_36 x = .allowed ↔ established check_db26ec271489_36 x :=
  basis_iff check_db26ec271489_36 x
example : tests check_db26ec271489_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a812ef46695b
原文节选
第六条（节选）　公民、法人和其他组织认为行政执法机关及其工作人员的行政执法行为违法或者不当的，可以依法向县级以上人民政府和有关部门投诉、举报。
条件许可行为
-/
def check_127d0f78f220_6 : Rule := ⟨.may, some "公民、法人和其他组织认为行政执法机关及其工作人员的行政执法行为违法或者不当的", none, "依法向县级以上人民政府和有关部门投诉、举报"⟩
theorem rule_127d0f78f220_6 (x : Request) :
    basis check_127d0f78f220_6 x = .allowed ↔ established check_127d0f78f220_6 x :=
  basis_iff check_127d0f78f220_6 x
example : tests check_127d0f78f220_6 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第十九条（节选）　使用非强制检定计量器具的，可以通过计量检定或者校准保证计量器具的量值准确。
条件许可行为
-/
def check_aa7b921a7565_19 : Rule := ⟨.may, some "使用非强制检定计量器具的", none, "通过计量检定或者校准保证计量器具的量值准确"⟩
theorem rule_aa7b921a7565_19 (x : Request) :
    basis check_aa7b921a7565_19 x = .allowed ↔ established check_aa7b921a7565_19 x :=
  basis_iff check_aa7b921a7565_19 x
example : tests check_aa7b921a7565_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第二十一条（节选）　购买者对量值有异议的，有权要求经营者重新计量；
条件权利行使
-/
def check_aa7b921a7565_21 : Rule := ⟨.right, some "购买者对量值有异议的", none, "要求经营者重新计量"⟩
theorem rule_aa7b921a7565_21 (x : Request) :
    basis check_aa7b921a7565_21 x = .entitled ↔ established check_aa7b921a7565_21 x :=
  basis_iff check_aa7b921a7565_21 x
example : tests check_aa7b921a7565_21 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《山东省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7c9ee08a1
原文节选
第二十四条（节选）　被监督主体认为财政监督人员与监督检查事项有利害关系的，有权申请财政监督人员回避。
条件权利行使
-/
def check_cd437c1825a7_24 : Rule := ⟨.right, some "被监督主体认为财政监督人员与监督检查事项有利害关系的", none, "申请财政监督人员回避"⟩
theorem rule_cd437c1825a7_24 (x : Request) :
    basis check_cd437c1825a7_24 x = .entitled ↔ established check_cd437c1825a7_24 x :=
  basis_iff check_cd437c1825a7_24 x
example : tests check_cd437c1825a7_24 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
