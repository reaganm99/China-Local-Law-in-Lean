import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《上海市中小学校外实践教育促进规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275498c0f6d2a
原文节选
第十四条（节选）　学校和校外实践教育场所应当按照有关规定客观真实记录学生参加校外实践教育情况。
明示办理依据核对
-/
def check_528fa7c693c3_14 : Rule :=
  ⟨"学校和校外实践教育场所应当", false, "按照有关规定", "客观真实记录学生参加校外实践教育情况", .rules, false⟩
theorem rule_528fa7c693c3_14 (e : Evidence) :
    review check_528fa7c693c3_14 e = .met ↔ observed check_528fa7c693c3_14 e :=
  met_iff check_528fa7c693c3_14 e
example : tests check_528fa7c693c3_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第三十二条（节选）　供电企业应当按照规定，对相关集体土地所有权人、土地承包经营权人或者建设用地使用权人给予一次性经济补偿。
明示办理依据核对
-/
def check_bcdf40d25b74_32 : Rule :=
  ⟨"供电企业应当", false, "按照规定", "对相关集体土地所有权人、土地承包经营权人或者建设用地使用权人给予一次性经济补偿", .rules, false⟩
theorem rule_bcdf40d25b74_32 (e : Evidence) :
    review check_bcdf40d25b74_32 e = .met ↔ observed check_bcdf40d25b74_32 e :=
  met_iff check_bcdf40d25b74_32 e
example : tests check_bcdf40d25b74_32 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第十一条（节选）　国家机关、企业事业单位和社会组织应当按照各自职责开展法治宣传教育，
明示办理依据核对
-/
def check_6fc2556db1f8_11 : Rule :=
  ⟨"国家机关、企业事业单位和社会组织应当", false, "按照各自职责", "开展法治宣传教育", .division, false⟩
theorem rule_6fc2556db1f8_11 (e : Evidence) :
    review check_6fc2556db1f8_11 e = .met ↔ observed check_6fc2556db1f8_11 e :=
  met_iff check_6fc2556db1f8_11 e
example : tests check_6fc2556db1f8_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第十八条（节选）　管理单位获得的奖励资金和服务收入可以按照规定用于大型科学仪器设施的运行维护，
可选办理依据核对
-/
def check_3530722c2e52_18 : Rule :=
  ⟨"管理单位获得的奖励资金和服务收入可以", true, "按照规定", "用于大型科学仪器设施的运行维护", .rules, false⟩
theorem rule_3530722c2e52_18 (e : Evidence) :
    review check_3530722c2e52_18 e = .met ↔ observed check_3530722c2e52_18 e :=
  met_iff check_3530722c2e52_18 e
example : tests check_3530722c2e52_18 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第三十条（节选）　经营者应当按照规定向市运输管理处或者区运输管理机构填报客运服务统计报表。
明示办理依据核对
-/
def check_b73823c17155_30 : Rule :=
  ⟨"经营者应当", false, "按照规定", "向市运输管理处或者区运输管理机构填报客运服务统计报表", .rules, false⟩
theorem rule_b73823c17155_30 (e : Evidence) :
    review check_b73823c17155_30 e = .met ↔ observed check_b73823c17155_30 e :=
  met_iff check_b73823c17155_30 e
example : tests check_b73823c17155_30 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997a87f64e48ca
原文节选
第三十条（节选）　发展规划动态监测材料应当按照规定送本级人民代表大会财政经济委员会。
明示办理依据核对
-/
def check_0cdb7b1f3301_30 : Rule :=
  ⟨"发展规划动态监测材料应当", false, "按照规定", "送本级人民代表大会财政经济委员会", .rules, false⟩
theorem rule_0cdb7b1f3301_30 (e : Evidence) :
    review check_0cdb7b1f3301_30 e = .met ↔ observed check_0cdb7b1f3301_30 e :=
  met_iff check_0cdb7b1f3301_30 e
example : tests check_0cdb7b1f3301_30 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第六条（节选）　市建设行政管理部门和区、县市政工程管理部门应当按照职责分工，根据城市道路规划，
明示办理依据核对
-/
def check_228b198d9dc6_6 : Rule :=
  ⟨"市建设行政管理部门和区、县市政工程管理部门应当", false, "按照职责分工", "根据城市道路规划", .division, false⟩
theorem rule_228b198d9dc6_6 (e : Evidence) :
    review check_228b198d9dc6_6 e = .met ↔ observed check_228b198d9dc6_6 e :=
  met_iff check_228b198d9dc6_6 e
example : tests check_228b198d9dc6_6 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第十八条（节选）　本市将学前教育与托育服务设施建设作为城市更新的重要内容，在保障公共利益、符合更新目标和安全要求的前提下，可以按照规定对用地性质、容积率、建筑高度等指标予以优化。
可选办理依据核对
-/
def check_c1af9d7fab8a_18 : Rule :=
  ⟨"本市将学前教育与托育服务设施建设作为城市更新的重要内容，在保障公共利益、符合更新目标和安全要求的前提下，可以", true, "按照规定", "对用地性质、容积率、建筑高度等指标予以优化", .rules, false⟩
theorem rule_c1af9d7fab8a_18 (e : Evidence) :
    review check_c1af9d7fab8a_18 e = .met ↔ observed check_c1af9d7fab8a_18 e :=
  met_iff check_c1af9d7fab8a_18 e
example : tests check_c1af9d7fab8a_18 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac9c0c35217b9
原文节选
第十七条（节选）　市、区人民代表大会代表十人以上联名，乡、镇人民代表大会代表五人以上联名，可以按照规定对列入会议议程的议案或者准备交付大会表决的决议草案书面提出修正案。
可选办理依据核对
-/
def check_862463fa6200_17 : Rule :=
  ⟨"市、区人民代表大会代表十人以上联名，乡、镇人民代表大会代表五人以上联名，可以", true, "按照规定", "对列入会议议程的议案或者准备交付大会表决的决议草案书面提出修正案", .rules, false⟩
theorem rule_862463fa6200_17 (e : Evidence) :
    review check_862463fa6200_17 e = .met ↔ observed check_862463fa6200_17 e :=
  met_iff check_862463fa6200_17 e
example : tests check_862463fa6200_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
原文节选
第二十四条（节选）　农业技术推广机构以及村级农业服务组织，在保证搞好农业技术推广与服务工作的前提下，可以按照有关规定，兴办为农服务的企业，
可选办理依据核对
-/
def check_ddc7d9b8d56c_24 : Rule :=
  ⟨"农业技术推广机构以及村级农业服务组织，在保证搞好农业技术推广与服务工作的前提下，可以", true, "按照有关规定", "兴办为农服务的企业", .rules, false⟩
theorem rule_ddc7d9b8d56c_24 (e : Evidence) :
    review check_ddc7d9b8d56c_24 e = .met ↔ observed check_ddc7d9b8d56c_24 e :=
  met_iff check_ddc7d9b8d56c_24 e
example : tests check_ddc7d9b8d56c_24 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第二十八条（节选）　出境定居的，其领取的社会保险金、住房公积金、离职费，可以按照规定兑换外汇汇出或者携带出境。
可选办理依据核对
-/
def check_ddbce27c6e02_28 : Rule :=
  ⟨"出境定居的，其领取的社会保险金、住房公积金、离职费，可以", true, "按照规定", "兑换外汇汇出或者携带出境", .rules, false⟩
theorem rule_ddbce27c6e02_28 (e : Evidence) :
    review check_ddbce27c6e02_28 e = .met ↔ observed check_ddbce27c6e02_28 e :=
  met_iff check_ddbce27c6e02_28 e
example : tests check_ddbce27c6e02_28 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第四十条（节选）　接到投诉的部门应当按照规定程序进行调查、核实，
明示办理依据核对
-/
def check_35b03af98b37_40 : Rule :=
  ⟨"接到投诉的部门应当", false, "按照规定程序", "进行调查、核实", .process, false⟩
theorem rule_35b03af98b37_40 (e : Evidence) :
    review check_35b03af98b37_40 e = .met ↔ observed check_35b03af98b37_40 e :=
  met_iff check_35b03af98b37_40 e
example : tests check_35b03af98b37_40 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《上海市无废城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef0c5833659bf
原文节选
第二十九条（节选）　电器电子、铅蓄电池、车用动力电池等产品的生产者应当按照规定，以自建或者委托等方式建立与产品销售量相匹配的废旧产品回收体系，
明示办理依据核对
-/
def check_041a6a6c507b_29 : Rule :=
  ⟨"电器电子、铅蓄电池、车用动力电池等产品的生产者应当", false, "按照规定", "以自建或者委托等方式建立与产品销售量相匹配的废旧产品回收体系", .rules, false⟩
theorem rule_041a6a6c507b_29 (e : Evidence) :
    review check_041a6a6c507b_29 e = .met ↔ observed check_041a6a6c507b_29 e :=
  met_iff check_041a6a6c507b_29 e
example : tests check_041a6a6c507b_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第三十五条（节选）　市、区标准化行政主管部门和有关行政管理部门应当依照法定职责，对团体标准和企业标准的制定和实施进行事中事后监管，
明示办理依据核对
-/
def check_d4b3f4024383_35 : Rule :=
  ⟨"市、区标准化行政主管部门和有关行政管理部门应当", false, "依照法定职责", "对团体标准和企业标准的制定和实施进行事中事后监管", .division, false⟩
theorem rule_d4b3f4024383_35 (e : Evidence) :
    review check_d4b3f4024383_35 e = .met ↔ observed check_d4b3f4024383_35 e :=
  met_iff check_d4b3f4024383_35 e
example : tests check_d4b3f4024383_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第四十二条（节选）　网络游戏经营者应当按照规定，通过电子身份认证等技术，
明示办理依据核对
-/
def check_f4f5dee5a30b_42 : Rule :=
  ⟨"网络游戏经营者应当", false, "按照规定", "通过电子身份认证等技术", .rules, false⟩
theorem rule_f4f5dee5a30b_42 (e : Evidence) :
    review check_f4f5dee5a30b_42 e = .met ↔ observed check_f4f5dee5a30b_42 e :=
  met_iff check_f4f5dee5a30b_42 e
example : tests check_f4f5dee5a30b_42 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市社区公共文化服务规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f789cc3811
原文节选
第二十七条（节选）　接到投诉的部门应当按照规定程序进行调查、核实，
明示办理依据核对
-/
def check_4634fbdddd88_27 : Rule :=
  ⟨"接到投诉的部门应当", false, "按照规定程序", "进行调查、核实", .process, false⟩
theorem rule_4634fbdddd88_27 (e : Evidence) :
    review check_4634fbdddd88_27 e = .met ↔ observed check_4634fbdddd88_27 e :=
  met_iff check_4634fbdddd88_27 e
example : tests check_4634fbdddd88_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第十六条（节选）　本市新建建筑应当按照规定采用装配式建造方式，
明示办理依据核对
-/
def check_83b95ecc25f1_16 : Rule :=
  ⟨"本市新建建筑应当", false, "按照规定", "采用装配式建造方式", .rules, false⟩
theorem rule_83b95ecc25f1_16 (e : Evidence) :
    review check_83b95ecc25f1_16 e = .met ↔ observed check_83b95ecc25f1_16 e :=
  met_iff check_83b95ecc25f1_16 e
example : tests check_83b95ecc25f1_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第三十一条（节选）　从事船舶燃料以及液化天然气等新燃料供应作业的单位应当按照规定，向船舶污染防治主管部门备案。
明示办理依据核对
-/
def check_9a97b3fe4cc8_31 : Rule :=
  ⟨"从事船舶燃料以及液化天然气等新燃料供应作业的单位应当", false, "按照规定", "向船舶污染防治主管部门备案", .rules, false⟩
theorem rule_9a97b3fe4cc8_31 (e : Evidence) :
    review check_9a97b3fe4cc8_31 e = .met ↔ observed check_9a97b3fe4cc8_31 e :=
  met_iff check_9a97b3fe4cc8_31 e
example : tests check_9a97b3fe4cc8_31 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第二十六条（节选）　滨水公共空间内的公共绿地可以按照规定配建一定的公共服务设施，
可选办理依据核对
-/
def check_4eb9d9312d05_26 : Rule :=
  ⟨"滨水公共空间内的公共绿地可以", true, "按照规定", "配建一定的公共服务设施", .rules, false⟩
theorem rule_4eb9d9312d05_26 (e : Evidence) :
    review check_4eb9d9312d05_26 e = .met ↔ observed check_4eb9d9312d05_26 e :=
  met_iff check_4eb9d9312d05_26 e
example : tests check_4eb9d9312d05_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
