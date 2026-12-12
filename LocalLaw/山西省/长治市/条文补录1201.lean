import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第二十条（节选）　犬只伤害他人的，携犬人应当立即将被伤害人送至医疗机构诊治，
立即办理
-/
def check_9dc1ad2a1490_20 : Rule := ⟨.time, "犬只伤害他人的，携犬人", "立即", "将被伤害人送至医疗机构诊治"⟩
theorem rule_9dc1ad2a1490_20 (e : Evidence) :
    review check_9dc1ad2a1490_20 e = .complete ↔ fulfilled check_9dc1ad2a1490_20 e :=
  complete_iff check_9dc1ad2a1490_20 e
example : tests check_9dc1ad2a1490_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第二十一条（节选）　养犬人在养犬过程中发现饲养的犬只感染或者疑似感染狂犬病的，应当立即采取隔离等控制措施，
立即办理
-/
def check_9dc1ad2a1490_21 : Rule := ⟨.time, "养犬人在养犬过程中发现饲养的犬只感染或者疑似感染狂犬病的，", "立即", "采取隔离等控制措施"⟩
theorem rule_9dc1ad2a1490_21 (e : Evidence) :
    review check_9dc1ad2a1490_21 e = .complete ↔ fulfilled check_9dc1ad2a1490_21 e :=
  complete_iff check_9dc1ad2a1490_21 e
example : tests check_9dc1ad2a1490_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第六十二条（节选）　市人民代表大会及其常务委员会制定的法规和对法规作出的立法解释公布后，法规文本以及草案说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报、长治日报、长治人大网上刊载。
及时办理
-/
def check_ff67299ea24b_62 : Rule := ⟨.time, "市人民代表大会及其常务委员会制定的法规和对法规作出的立法解释公布后，法规文本以及草案说明、审议结果报告等，", "及时", "在市人民代表大会常务委员会公报、长治日报、长治人大网上刊载"⟩
theorem rule_ff67299ea24b_62 (e : Evidence) :
    review check_ff67299ea24b_62 e = .complete ↔ fulfilled check_ff67299ea24b_62 e :=
  complete_iff check_ff67299ea24b_62 e
example : tests check_ff67299ea24b_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第四十五条（节选）　12345政府服务热线应当及时接受市民反映的不文明现象和文明城市创建难点、焦点问题，
及时办理
-/
def check_44829883b391_45 : Rule := ⟨.time, "12345政府服务热线", "及时", "接受市民反映的不文明现象和文明城市创建难点、焦点问题"⟩
theorem rule_44829883b391_45 (e : Evidence) :
    review check_44829883b391_45 e = .complete ↔ fulfilled check_44829883b391_45 e :=
  complete_iff check_44829883b391_45 e
example : tests check_44829883b391_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第五十七条（节选）　市、县（区）精神文明建设工作机构应当会同有关主管部门建立健全文明行为表彰、奖励制度，
会同办理
-/
def check_44829883b391_57 : Rule := ⟨.joint, "市、县（区）精神文明建设工作机构", "会同有关主管部门", "建立健全文明行为表彰、奖励制度"⟩
theorem rule_44829883b391_57 (e : Evidence) :
    review check_44829883b391_57 e = .complete ↔ fulfilled check_44829883b391_57 e :=
  complete_iff check_44829883b391_57 e
example : tests check_44829883b391_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第九条（节选）　市、县（区）人民政府住房和城乡建设主管部门应当会同规划和自然资源、生态环境、水行政等主管部门编制海绵城市专项规划，
会同办理
-/
def check_f0ec535b201b_9 : Rule := ⟨.joint, "市、县（区）人民政府住房和城乡建设主管部门", "会同规划和自然资源、生态环境、水行政等主管部门", "编制海绵城市专项规划"⟩
theorem rule_f0ec535b201b_9 (e : Evidence) :
    review check_f0ec535b201b_9 e = .complete ↔ fulfilled check_f0ec535b201b_9 e :=
  complete_iff check_f0ec535b201b_9 e
example : tests check_f0ec535b201b_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第二十七条（节选）　市、县（区）生态环境主管部门应当会同农业农村、水利等主管部门根据相关法律划定畜禽、鱼类等养殖禁养区，
会同办理
-/
def check_c4f8107887d8_27 : Rule := ⟨.joint, "市、县（区）生态环境主管部门", "会同农业农村、水利等主管部门", "根据相关法律划定畜禽、鱼类等养殖禁养区"⟩
theorem rule_c4f8107887d8_27 (e : Evidence) :
    review check_c4f8107887d8_27 e = .complete ↔ fulfilled check_c4f8107887d8_27 e :=
  complete_iff check_c4f8107887d8_27 e
example : tests check_c4f8107887d8_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第三十条（节选）　市、县（区）人民政府水行政主管部门应当会同发展和改革、规划和自然资源（林草）、能源等部门加强地下水超采区综合治理，
会同办理
-/
def check_c4f8107887d8_30 : Rule := ⟨.joint, "市、县（区）人民政府水行政主管部门", "会同发展和改革、规划和自然资源（林草）、能源等部门", "加强地下水超采区综合治理"⟩
theorem rule_c4f8107887d8_30 (e : Evidence) :
    review check_c4f8107887d8_30 e = .complete ↔ fulfilled check_c4f8107887d8_30 e :=
  complete_iff check_c4f8107887d8_30 e
example : tests check_c4f8107887d8_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长治市漳河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860b075c3b2b8a
原文节选
第四十五条（节选）　市、县（区）人民政府应当定期向本级人民代表大会或者其常务委员会报告流域生态修复与保护目标完成情况。
周期办理
-/
def check_c4f8107887d8_45 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "向本级人民代表大会或者其常务委员会报告流域生态修复与保护目标完成情况"⟩
theorem rule_c4f8107887d8_45 (e : Evidence) :
    review check_c4f8107887d8_45 e = .complete ↔ fulfilled check_c4f8107887d8_45 e :=
  complete_iff check_c4f8107887d8_45 e
example : tests check_c4f8107887d8_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第四十八条（节选）　市、县（区）生活垃圾分类管理部门应当向社会公开选聘生活垃圾分类社会监督员，
社会公开
-/
def check_49cfae28f287_48 : Rule := ⟨.publicNotice, "市、县（区）生活垃圾分类管理部门", "向社会", "公开选聘生活垃圾分类社会监督员"⟩
theorem rule_49cfae28f287_48 (e : Evidence) :
    review check_49cfae28f287_48 e = .complete ↔ fulfilled check_49cfae28f287_48 e :=
  complete_iff check_49cfae28f287_48 e
example : tests check_49cfae28f287_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长治市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017810aff4ce2c23
原文节选
第四十九条（节选）　市、县（区）生活垃圾分类管理部门应当会同有关部门制定生活垃圾管理应急预案，
会同办理
-/
def check_49cfae28f287_49 : Rule := ⟨.joint, "市、县（区）生活垃圾分类管理部门", "会同有关部门", "制定生活垃圾管理应急预案"⟩
theorem rule_49cfae28f287_49 (e : Evidence) :
    review check_49cfae28f287_49 e = .complete ↔ fulfilled check_49cfae28f287_49 e :=
  complete_iff check_49cfae28f287_49 e
example : tests check_49cfae28f287_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第十条（节选）　有关部门应当向社会公布接受投诉举报的方式，
社会公开
-/
def check_f3ddab4cf500_10 : Rule := ⟨.publicNotice, "有关部门", "向社会", "公布接受投诉举报的方式"⟩
theorem rule_f3ddab4cf500_10 (e : Evidence) :
    review check_f3ddab4cf500_10 e = .complete ↔ fulfilled check_f3ddab4cf500_10 e :=
  complete_iff check_f3ddab4cf500_10 e
example : tests check_f3ddab4cf500_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第三十二条（节选）　见义勇为人员家庭生活困难，符合最低生活保障救助、特困救助和临时救助条件的，民政部门应当及时给予救助。
及时办理
-/
def check_510a1c28f8af_32 : Rule := ⟨.time, "见义勇为人员家庭生活困难，符合最低生活保障救助、特困救助和临时救助条件的，民政部门", "及时", "给予救助"⟩
theorem rule_510a1c28f8af_32 (e : Evidence) :
    review check_510a1c28f8af_32 e = .complete ↔ fulfilled check_510a1c28f8af_32 e :=
  complete_iff check_510a1c28f8af_32 e
example : tests check_510a1c28f8af_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第三十一条（节选）　财政主管部门应当每年安排专项资金用于辛安泉饮用水水源地和辛安泉域水资源、水环境保护工作，
逐年办理
-/
def check_2d76088cec0c_31 : Rule := ⟨.period, "财政主管部门", "每年", "安排专项资金用于辛安泉饮用水水源地和辛安泉域水资源、水环境保护工作"⟩
theorem rule_2d76088cec0c_31 (e : Evidence) :
    review check_2d76088cec0c_31 e = .complete ↔ fulfilled check_2d76088cec0c_31 e :=
  complete_iff check_2d76088cec0c_31 e
example : tests check_2d76088cec0c_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
