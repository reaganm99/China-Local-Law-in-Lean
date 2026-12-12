import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第二十二条（节选）　自贸试验区依法制定外商投资促进和便利化政策措施，积极吸引外商投资，支持外国投资者全面参与自贸试验区建设，保护外国投资者和外商投资企业合法权益，外国投资者可以按照规定自由转移其合法投资收益。
可选办理依据核对
-/
def check_ad3144615eaa_22 : Rule :=
  ⟨"自贸试验区依法制定外商投资促进和便利化政策措施，积极吸引外商投资，支持外国投资者全面参与自贸试验区建设，保护外国投资者和外商投资企业合法权益，外国投资者可以", true, "按照规定", "自由转移其合法投资收益", .rules, false⟩
theorem rule_ad3144615eaa_22 (e : Evidence) :
    review check_ad3144615eaa_22 e = .met ↔ observed check_ad3144615eaa_22 e :=
  met_iff check_ad3144615eaa_22 e
example : tests check_ad3144615eaa_22 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国农业技术推广法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128130e655398
原文节选
第十三条（节选）　自治县、民族乡和国家确定的连片特困地区，可以按规定聘用具有农业技术推广相关专业的中专及以上学历人员。
可选办理依据核对
-/
def check_ad07597c7608_13 : Rule :=
  ⟨"自治县、民族乡和国家确定的连片特困地区，可以", true, "按规定", "聘用具有农业技术推广相关专业的中专及以上学历人员", .rules, false⟩
theorem rule_ad07597c7608_13 (e : Evidence) :
    review check_ad07597c7608_13 e = .met ↔ observed check_ad07597c7608_13 e :=
  met_iff check_ad07597c7608_13 e
example : tests check_ad07597c7608_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第五十八条（节选）　地质灾害危害得到控制或者消除后，当地县级以上地方人民政府应当按照有关规定宣布解除应急响应，
明示办理依据核对
-/
def check_8e7ec063d542_58 : Rule :=
  ⟨"地质灾害危害得到控制或者消除后，当地县级以上地方人民政府应当", false, "按照有关规定", "宣布解除应急响应", .rules, false⟩
theorem rule_8e7ec063d542_58 (e : Evidence) :
    review check_8e7ec063d542_58 e = .met ↔ observed check_8e7ec063d542_58 e :=
  met_iff check_8e7ec063d542_58 e
example : tests check_8e7ec063d542_58 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第十二条（节选）　实行排污许可管理的企业事业单位和其他生产经营者应当按照规定取得排污许可证，
明示办理依据核对
-/
def check_f8489137bad8_12 : Rule :=
  ⟨"实行排污许可管理的企业事业单位和其他生产经营者应当", false, "按照规定", "取得排污许可证", .rules, false⟩
theorem rule_f8489137bad8_12 (e : Evidence) :
    review check_f8489137bad8_12 e = .met ↔ observed check_f8489137bad8_12 e :=
  met_iff check_f8489137bad8_12 e
example : tests check_f8489137bad8_12 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第三十七条（节选）　生产经营单位使用的场内机动车辆、船舶和其他机械应当按规定检测检验合格，
明示办理依据核对
-/
def check_57de30009e03_37 : Rule :=
  ⟨"生产经营单位使用的场内机动车辆、船舶和其他机械应当", false, "按规定", "检测检验合格", .rules, false⟩
theorem rule_57de30009e03_37 (e : Evidence) :
    review check_57de30009e03_37 e = .met ↔ observed check_57de30009e03_37 e :=
  met_iff check_57de30009e03_37 e
example : tests check_57de30009e03_37 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第四十六条（节选）　大型宗教活动和跨行政区域的宗教活动举办地的乡（镇）人民政府或者街道办事处和县级以上地方人民政府有关部门应当按照各自的职责依法管理，
明示办理依据核对
-/
def check_41b71eea06fb_46 : Rule :=
  ⟨"大型宗教活动和跨行政区域的宗教活动举办地的乡（镇）人民政府或者街道办事处和县级以上地方人民政府有关部门应当", false, "按照各自的职责", "依法管理", .division, false⟩
theorem rule_41b71eea06fb_46 (e : Evidence) :
    review check_41b71eea06fb_46 e = .met ↔ observed check_41b71eea06fb_46 e :=
  met_iff check_41b71eea06fb_46 e
example : tests check_41b71eea06fb_46 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第三十二条（节选）　教育督导机构应当按照相关规定将专项督导报告、综合督导报告、年度督导报告、评估监测报告、公众参与教育督导情况等通过政府网站、报刊、广播、电视等方式向社会公布，
明示办理依据核对
-/
def check_caffaa55116a_32 : Rule :=
  ⟨"教育督导机构应当", false, "按照相关规定", "将专项督导报告、综合督导报告、年度督导报告、评估监测报告、公众参与教育督导情况等通过政府网站、报刊、广播、电视等方式向社会公布", .rules, false⟩
theorem rule_caffaa55116a_32 (e : Evidence) :
    review check_caffaa55116a_32 e = .met ↔ observed check_caffaa55116a_32 e :=
  met_iff check_caffaa55116a_32 e
example : tests check_caffaa55116a_32 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第三十八条（节选）　水利工程供水范围内的用水单位，应当按照有关规定，向水利工程管理单位报送年度用水计划。
明示办理依据核对
-/
def check_1ef748246169_38 : Rule :=
  ⟨"水利工程供水范围内的用水单位，应当", false, "按照有关规定", "向水利工程管理单位报送年度用水计划", .rules, false⟩
theorem rule_1ef748246169_38 (e : Evidence) :
    review check_1ef748246169_38 e = .met ↔ observed check_1ef748246169_38 e :=
  met_iff check_1ef748246169_38 e
example : tests check_1ef748246169_38 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128856ee83d4e
原文节选
第三十三条（节选）　船舶进出港口，必须按规定到港口所在地的航务管理机构办理船舶进出港口签证。
明示办理依据核对
-/
def check_5395ba9b949f_33 : Rule :=
  ⟨"船舶进出港口，必须", false, "按规定", "到港口所在地的航务管理机构办理船舶进出港口签证", .rules, false⟩
theorem rule_5395ba9b949f_33 (e : Evidence) :
    review check_5395ba9b949f_33 e = .met ↔ observed check_5395ba9b949f_33 e :=
  met_iff check_5395ba9b949f_33 e
example : tests check_5395ba9b949f_33 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第四十三条（节选）　有关地方人民政府应当依照相关规定，在饮用水水源保护区的边界设立明确的地理界标、明显的警示标志和隔离设施。
明示办理依据核对
-/
def check_faf4e3e98b56_43 : Rule :=
  ⟨"有关地方人民政府应当", false, "依照相关规定", "在饮用水水源保护区的边界设立明确的地理界标、明显的警示标志和隔离设施", .rules, false⟩
theorem rule_faf4e3e98b56_43 (e : Evidence) :
    review check_faf4e3e98b56_43 e = .met ↔ observed check_faf4e3e98b56_43 e :=
  met_iff check_faf4e3e98b56_43 e
example : tests check_faf4e3e98b56_43 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第三十条（节选）　河道采砂作业结束后，从事河道采砂的单位或者个人应当按照规定对作业现场进行清理、平整。
明示办理依据核对
-/
def check_eed328498255_30 : Rule :=
  ⟨"河道采砂作业结束后，从事河道采砂的单位或者个人应当", false, "按照规定", "对作业现场进行清理、平整", .rules, false⟩
theorem rule_eed328498255_30 (e : Evidence) :
    review check_eed328498255_30 e = .met ↔ observed check_eed328498255_30 e :=
  met_iff check_eed328498255_30 e
example : tests check_eed328498255_30 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第八十九条（节选）　地方各级人民政府环境保护主管部门及其他负有环境保护监督管理职责的部门发现生态环境损害追责情形的，必须按照职责依法对相关问题进行调查，
明示办理依据核对
-/
def check_e344322d1fe5_89 : Rule :=
  ⟨"地方各级人民政府环境保护主管部门及其他负有环境保护监督管理职责的部门发现生态环境损害追责情形的，必须", false, "按照职责", "依法对相关问题进行调查", .division, false⟩
theorem rule_e344322d1fe5_89 (e : Evidence) :
    review check_e344322d1fe5_89 e = .met ↔ observed check_e344322d1fe5_89 e :=
  met_iff check_e344322d1fe5_89 e
example : tests check_e344322d1fe5_89 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《四川省社会保障卡一卡通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b326554275b2
原文节选
第十一条（节选）　持卡人可以按照规定凭社会保障卡享受旅游景区入园游览等便利服务。
可选办理依据核对
-/
def check_8b2d32049fc0_11 : Rule :=
  ⟨"持卡人可以", true, "按照规定", "凭社会保障卡享受旅游景区入园游览等便利服务", .rules, false⟩
theorem rule_8b2d32049fc0_11 (e : Evidence) :
    review check_8b2d32049fc0_11 e = .met ↔ observed check_8b2d32049fc0_11 e :=
  met_iff check_8b2d32049fc0_11 e
example : tests check_8b2d32049fc0_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第二十七条（节选）　审计机关实施审计或者专项审计调查后，应当依照法定程序，书面征求被审计单位意见，
明示办理依据核对
-/
def check_1efee7485f97_27 : Rule :=
  ⟨"审计机关实施审计或者专项审计调查后，应当", false, "依照法定程序", "书面征求被审计单位意见", .process, false⟩
theorem rule_1efee7485f97_27 (e : Evidence) :
    review check_1efee7485f97_27 e = .met ↔ observed check_1efee7485f97_27 e :=
  met_iff check_1efee7485f97_27 e
example : tests check_1efee7485f97_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第三十五条（节选）　县级以上地方人民政府农业农村、财政、审计等主管部门应当按照各自职责，加强对高标准农田建设资金全过程绩效管理，
明示办理依据核对
-/
def check_fb28649ae4bb_35 : Rule :=
  ⟨"县级以上地方人民政府农业农村、财政、审计等主管部门应当", false, "按照各自职责", "加强对高标准农田建设资金全过程绩效管理", .division, false⟩
theorem rule_fb28649ae4bb_35 (e : Evidence) :
    review check_fb28649ae4bb_35 e = .met ↔ observed check_fb28649ae4bb_35 e :=
  met_iff check_fb28649ae4bb_35 e
example : tests check_fb28649ae4bb_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
