import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《广西壮族自治区乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dae31f19c3
原文节选
第十六条（节选）　村民委员会、村民小组应当定期组织开展村屯公共区域、庭院卫生整治和公益卫生活动，
周期办理
-/
def check_72bb4eca39cd_16 : Rule := ⟨.period, "村民委员会、村民小组", "定期", "组织开展村屯公共区域、庭院卫生整治和公益卫生活动"⟩
theorem rule_72bb4eca39cd_16 (e : Evidence) :
    review check_72bb4eca39cd_16 e = .complete ↔ fulfilled check_72bb4eca39cd_16 e :=
  complete_iff check_72bb4eca39cd_16 e
example : tests check_72bb4eca39cd_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第三十七条（节选）　财政经济委员会初步审查后，应当及时将初步审查意见交自治区人民政府有关主管部门研究处理，
及时办理
-/
def check_b0c84ee8f95e_37 : Rule := ⟨.time, "财政经济委员会初步审查后，", "及时", "将初步审查意见交自治区人民政府有关主管部门研究处理"⟩
theorem rule_b0c84ee8f95e_37 (e : Evidence) :
    review check_b0c84ee8f95e_37 e = .complete ↔ fulfilled check_b0c84ee8f95e_37 e :=
  complete_iff check_b0c84ee8f95e_37 e
example : tests check_b0c84ee8f95e_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第三十八条（节选）　有关的专门委员会的审查意见应当及时印发会议。
及时办理
-/
def check_b0c84ee8f95e_38 : Rule := ⟨.time, "有关的专门委员会的审查意见", "及时", "印发会议"⟩
theorem rule_b0c84ee8f95e_38 (e : Evidence) :
    review check_b0c84ee8f95e_38 e = .complete ↔ fulfilled check_b0c84ee8f95e_38 e :=
  complete_iff check_b0c84ee8f95e_38 e
example : tests check_b0c84ee8f95e_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第七十一条（节选）　自治区人民代表大会通过的地方性法规、决议、决定和发布的公告等，应当及时在自治区人民代表大会常务委员会公报上刊载，
及时办理
-/
def check_b0c84ee8f95e_71 : Rule := ⟨.time, "自治区人民代表大会通过的地方性法规、决议、决定和发布的公告等，", "及时", "在自治区人民代表大会常务委员会公报上刊载"⟩
theorem rule_b0c84ee8f95e_71 (e : Evidence) :
    review check_b0c84ee8f95e_71 e = .complete ↔ fulfilled check_b0c84ee8f95e_71 e :=
  complete_iff check_b0c84ee8f95e_71 e
example : tests check_b0c84ee8f95e_71 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第五十一条（节选）　畜禽养殖专业户、蚕养殖经营者应当及时对畜禽粪便、废水和蚕沙进行收集、贮存、清运，
及时办理
-/
def check_3d2ad24e5d8b_51 : Rule := ⟨.time, "畜禽养殖专业户、蚕养殖经营者", "及时", "对畜禽粪便、废水和蚕沙进行收集、贮存、清运"⟩
theorem rule_3d2ad24e5d8b_51 (e : Evidence) :
    review check_3d2ad24e5d8b_51 e = .complete ↔ fulfilled check_3d2ad24e5d8b_51 e :=
  complete_iff check_3d2ad24e5d8b_51 e
example : tests check_3d2ad24e5d8b_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第五十八条（节选）　相关人民政府及其主管部门应当及时整顿或者依法关闭对地下水影响大、环境管理水平差的矿山。
及时办理
-/
def check_3d2ad24e5d8b_58 : Rule := ⟨.time, "相关人民政府及其主管部门", "及时", "整顿或者依法关闭对地下水影响大、环境管理水平差的矿山"⟩
theorem rule_3d2ad24e5d8b_58 (e : Evidence) :
    review check_3d2ad24e5d8b_58 e = .complete ↔ fulfilled check_3d2ad24e5d8b_58 e :=
  complete_iff check_3d2ad24e5d8b_58 e
example : tests check_3d2ad24e5d8b_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第六十七条（节选）　自治区人民政府生态环境主管部门加强对跨省（区）江河、湖泊、水库的水质监测，发现水质异常或者发生水污染事故的，应当及时排查原因、采取应急措施，
及时办理
-/
def check_3d2ad24e5d8b_67 : Rule := ⟨.time, "自治区人民政府生态环境主管部门加强对跨省（区）江河、湖泊、水库的水质监测，发现水质异常或者发生水污染事故的，", "及时", "排查原因、采取应急措施"⟩
theorem rule_3d2ad24e5d8b_67 (e : Evidence) :
    review check_3d2ad24e5d8b_67 e = .complete ↔ fulfilled check_3d2ad24e5d8b_67 e :=
  complete_iff check_3d2ad24e5d8b_67 e
example : tests check_3d2ad24e5d8b_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7833878f1705
原文节选
第六十四条（节选）　接受举报的部门应当及时调查核实，
及时办理
-/
def check_d8d4949f1a9a_64 : Rule := ⟨.time, "接受举报的部门", "及时", "调查核实"⟩
theorem rule_d8d4949f1a9a_64 (e : Evidence) :
    review check_d8d4949f1a9a_64 e = .complete ↔ fulfilled check_d8d4949f1a9a_64 e :=
  complete_iff check_d8d4949f1a9a_64 e
example : tests check_d8d4949f1a9a_64 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第八十一条（节选）　自治区人民代表大会及其常务委员会通过或者批准的地方性法规、自治条例、单行条例，应当及时在自治区人民代表大会常务委员会公报和中国人大网、广西人大网以及《广西日报》刊载。
及时办理
-/
def check_0c4bde179be1_81 : Rule := ⟨.time, "自治区人民代表大会及其常务委员会通过或者批准的地方性法规、自治条例、单行条例，", "及时", "在自治区人民代表大会常务委员会公报和中国人大网、广西人大网以及《广西日报》刊载"⟩
theorem rule_0c4bde179be1_81 (e : Evidence) :
    review check_0c4bde179be1_81 e = .complete ↔ fulfilled check_0c4bde179be1_81 e :=
  complete_iff check_0c4bde179be1_81 e
example : tests check_0c4bde179be1_81 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第二十六条（节选）　食品相关产品应当按照法律、法规和食品安全标准的规定进行包装，
依指定依据办理
-/
def check_17b6ffb4d880_26 : Rule := ⟨.basis, "食品相关产品", "按照法律、法规和食品安全标准的规定", "进行包装"⟩
theorem rule_17b6ffb4d880_26 (e : Evidence) :
    review check_17b6ffb4d880_26 e = .complete ↔ fulfilled check_17b6ffb4d880_26 e :=
  complete_iff check_17b6ffb4d880_26 e
example : tests check_17b6ffb4d880_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第三十八条（节选）　学校、托幼机构的主管部门应当会同食品安全监督管理部门对学校、托幼机构履行食品安全责任情况进行年度考评。
会同办理
-/
def check_17b6ffb4d880_38 : Rule := ⟨.joint, "学校、托幼机构的主管部门", "会同食品安全监督管理部门", "对学校、托幼机构履行食品安全责任情况进行年度考评"⟩
theorem rule_17b6ffb4d880_38 (e : Evidence) :
    review check_17b6ffb4d880_38 e = .complete ↔ fulfilled check_17b6ffb4d880_38 e :=
  complete_iff check_17b6ffb4d880_38 e
example : tests check_17b6ffb4d880_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第六十二条（节选）　县级以上人民政府食品安全监督管理部门和其他有关部门发现虚假标注认证标志或者不符合认证标准的无公害农产品、绿色食品、有机产品、农产品地理标志产品，应当及时通报认证认可监督管理部门，
及时办理
-/
def check_17b6ffb4d880_62 : Rule := ⟨.time, "县级以上人民政府食品安全监督管理部门和其他有关部门发现虚假标注认证标志或者不符合认证标准的无公害农产品、绿色食品、有机产品、农产品地理标志产品，", "及时", "通报认证认可监督管理部门"⟩
theorem rule_17b6ffb4d880_62 (e : Evidence) :
    review check_17b6ffb4d880_62 e = .complete ↔ fulfilled check_17b6ffb4d880_62 e :=
  complete_iff check_17b6ffb4d880_62 e
example : tests check_17b6ffb4d880_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
