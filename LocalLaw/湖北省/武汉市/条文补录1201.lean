import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第十三条（节选）　风景区管委会应当及时公开经批准的风景区总体规划、详细规划等信息，
及时办理
-/
def check_423e666bec29_13 : Rule := ⟨.time, "风景区管委会", "及时", "公开经批准的风景区总体规划、详细规划等信息"⟩
theorem rule_423e666bec29_13 (e : Evidence) :
    review check_423e666bec29_13 e = .complete ↔ fulfilled check_423e666bec29_13 e :=
  complete_iff check_423e666bec29_13 e
example : tests check_423e666bec29_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第三十七条（节选）　发生突发事件，学校应当立即组织学生避险自救，
立即办理
-/
def check_7833e3d77cd0_37 : Rule := ⟨.time, "发生突发事件，学校", "立即", "组织学生避险自救"⟩
theorem rule_7833e3d77cd0_37 (e : Evidence) :
    review check_7833e3d77cd0_37 e = .complete ↔ fulfilled check_7833e3d77cd0_37 e :=
  complete_iff check_7833e3d77cd0_37 e
example : tests check_7833e3d77cd0_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第二十八条（节选）　求职者应当如实提供与应聘岗位直接相关的知识、技能、工作经历等个人信息以及相关基本情况。
如实提供
-/
def check_c217686a9158_28 : Rule := ⟨.truthful, "求职者", "如实", "提供与应聘岗位直接相关的知识、技能、工作经历等个人信息以及相关基本情况"⟩
theorem rule_c217686a9158_28 (e : Evidence) :
    review check_c217686a9158_28 e = .complete ↔ fulfilled check_c217686a9158_28 e :=
  complete_iff check_c217686a9158_28 e
example : tests check_c217686a9158_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市人民防空条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fffed6e6a36
原文节选
第九条（节选）　人民防空工程建设规划确定的人民防空工程口部和出入通道，规划部门应当按照国家和省有关规定予以预留。
依指定依据办理
-/
def check_5ddc593e2fa8_9 : Rule := ⟨.basis, "人民防空工程建设规划确定的人民防空工程口部和出入通道，规划部门", "按照国家和省有关规定", "予以预留"⟩
theorem rule_5ddc593e2fa8_9 (e : Evidence) :
    review check_5ddc593e2fa8_9 e = .complete ↔ fulfilled check_5ddc593e2fa8_9 e :=
  complete_iff check_5ddc593e2fa8_9 e
example : tests check_5ddc593e2fa8_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市企业和企业经营者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982fff63406a1e
原文节选
第三十二条（节选）　对于虚假或者失实报道，新闻媒体应当及时予以澄清，
及时办理
-/
def check_eea03cf3f952_32 : Rule := ⟨.time, "对于虚假或者失实报道，新闻媒体", "及时", "予以澄清"⟩
theorem rule_eea03cf3f952_32 (e : Evidence) :
    review check_eea03cf3f952_32 e = .complete ↔ fulfilled check_eea03cf3f952_32 e :=
  complete_iff check_eea03cf3f952_32 e
example : tests check_eea03cf3f952_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第八条（节选）　市、区水行政主管部门应当会同有关部门根据国民经济和社会发展规划、国土空间规划，
会同办理
-/
def check_91bbf04d9f30_8 : Rule := ⟨.joint, "市、区水行政主管部门", "会同有关部门", "根据国民经济和社会发展规划、国土空间规划"⟩
theorem rule_91bbf04d9f30_8 (e : Evidence) :
    review check_91bbf04d9f30_8 e = .complete ↔ fulfilled check_91bbf04d9f30_8 e :=
  complete_iff check_91bbf04d9f30_8 e
example : tests check_91bbf04d9f30_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第二十四条（节选）　本市公共体育场所的空旷地带和市人民政府确定公布的公园等其他公共场所的空旷地带，应当免费接纳公民进行健身活动。
免费办理
-/
def check_bb68b8c52b37_24 : Rule := ⟨.free, "本市公共体育场所的空旷地带和市人民政府确定公布的公园等其他公共场所的空旷地带，", "免费", "接纳公民进行健身活动"⟩
theorem rule_bb68b8c52b37_24 (e : Evidence) :
    review check_bb68b8c52b37_24 e = .complete ↔ fulfilled check_bb68b8c52b37_24 e :=
  complete_iff check_bb68b8c52b37_24 e
example : tests check_bb68b8c52b37_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第二十七条（节选）　本市体育彩票公益金应当按照国家规定安排一定比例用于街道、乡（镇）、社区、村的全民健身设施的建设、维护和市民体质监测。
依指定依据办理
-/
def check_bb68b8c52b37_27 : Rule := ⟨.basis, "本市体育彩票公益金", "按照国家规定", "安排一定比例用于街道、乡（镇）、社区、村的全民健身设施的建设、维护和市民体质监测"⟩
theorem rule_bb68b8c52b37_27 (e : Evidence) :
    review check_bb68b8c52b37_27 e = .complete ↔ fulfilled check_bb68b8c52b37_27 e :=
  complete_iff check_bb68b8c52b37_27 e
example : tests check_bb68b8c52b37_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第二十八条（节选）　犬只伤害他人的，养犬人或者携犬人应当立即采取措施制止，
立即办理
-/
def check_c6901a439bd2_28 : Rule := ⟨.time, "犬只伤害他人的，养犬人或者携犬人", "立即", "采取措施制止"⟩
theorem rule_c6901a439bd2_28 (e : Evidence) :
    review check_c6901a439bd2_28 e = .complete ↔ fulfilled check_c6901a439bd2_28 e :=
  complete_iff check_c6901a439bd2_28 e
example : tests check_c6901a439bd2_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第二十九条（节选）　犬只病死的，养犬人、犬只经营机构和犬只收容、留检场所应当按照国家、省有关规定做好犬只尸体无害化处理，
依指定依据办理
-/
def check_c6901a439bd2_29 : Rule := ⟨.basis, "犬只病死的，养犬人、犬只经营机构和犬只收容、留检场所", "按照国家、省有关规定", "做好犬只尸体无害化处理"⟩
theorem rule_c6901a439bd2_29 (e : Evidence) :
    review check_c6901a439bd2_29 e = .complete ↔ fulfilled check_c6901a439bd2_29 e :=
  complete_iff check_c6901a439bd2_29 e
example : tests check_c6901a439bd2_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a2f70949a0106
原文节选
第六条（节选）　人大街道工委应当每年召开一次或者两次有辖区内区人大代表、单位和选民代表参加的会议，
逐年办理
-/
def check_e756dbbe1a81_6 : Rule := ⟨.period, "人大街道工委", "每年", "召开一次或者两次有辖区内区人大代表、单位和选民代表参加的会议"⟩
theorem rule_e756dbbe1a81_6 (e : Evidence) :
    review check_e756dbbe1a81_6 e = .complete ↔ fulfilled check_e756dbbe1a81_6 e :=
  complete_iff check_e756dbbe1a81_6 e
example : tests check_e756dbbe1a81_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a2f70949a0106
原文节选
第七条（节选）　建议、意见的研究处理情况，街道办事处、区国家机关派驻街道工作机构应当书面报送人大街道工委，
书面方式
-/
def check_e756dbbe1a81_7 : Rule := ⟨.written, "建议、意见的研究处理情况，街道办事处、区国家机关派驻街道工作机构", "书面", "报送人大街道工委"⟩
theorem rule_e756dbbe1a81_7 (e : Evidence) :
    review check_e756dbbe1a81_7 e = .complete ↔ fulfilled check_e756dbbe1a81_7 e :=
  complete_iff check_e756dbbe1a81_7 e
example : tests check_e756dbbe1a81_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第三十四条（节选）　区房屋主管部门应当定期对本行政区域内优秀历史建筑的保护和使用情况进行巡查，
周期办理
-/
def check_a8199ea501d2_34 : Rule := ⟨.period, "区房屋主管部门", "定期", "对本行政区域内优秀历史建筑的保护和使用情况进行巡查"⟩
theorem rule_a8199ea501d2_34 (e : Evidence) :
    review check_a8199ea501d2_34 e = .complete ↔ fulfilled check_a8199ea501d2_34 e :=
  complete_iff check_a8199ea501d2_34 e
example : tests check_a8199ea501d2_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第十七条（节选）　古树、名木和古树后续资源受害或者长势衰弱，养护责任人应当及时报告古树名木行政主管部门。
及时办理
-/
def check_c600f3dcce7b_17 : Rule := ⟨.time, "古树、名木和古树后续资源受害或者长势衰弱，养护责任人", "及时", "报告古树名木行政主管部门"⟩
theorem rule_c600f3dcce7b_17 (e : Evidence) :
    review check_c600f3dcce7b_17 e = .complete ↔ fulfilled check_c600f3dcce7b_17 e :=
  complete_iff check_c600f3dcce7b_17 e
example : tests check_c600f3dcce7b_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866eb0b25af
原文节选
第二十二条（节选）　在古树、名木和古树后续资源保护范围周边从事建设活动，可能影响古树、名木和古树后续资源正常生长的，养护责任人应当及时向古树名木行政主管部门报告。
及时办理
-/
def check_c600f3dcce7b_22 : Rule := ⟨.time, "在古树、名木和古树后续资源保护范围周边从事建设活动，可能影响古树、名木和古树后续资源正常生长的，养护责任人", "及时", "向古树名木行政主管部门报告"⟩
theorem rule_c600f3dcce7b_22 (e : Evidence) :
    review check_c600f3dcce7b_22 e = .complete ↔ fulfilled check_c600f3dcce7b_22 e :=
  complete_iff check_c600f3dcce7b_22 e
example : tests check_c600f3dcce7b_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第三十四条（节选）　公园管理机构对公园内的无主或者养犬人弃养的犬只应当及时予以收容，
及时办理
-/
def check_2312fd1bb6b7_34 : Rule := ⟨.time, "公园管理机构对公园内的无主或者养犬人弃养的犬只", "及时", "予以收容"⟩
theorem rule_2312fd1bb6b7_34 (e : Evidence) :
    review check_2312fd1bb6b7_34 e = .complete ↔ fulfilled check_2312fd1bb6b7_34 e :=
  complete_iff check_2312fd1bb6b7_34 e
example : tests check_2312fd1bb6b7_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第九条（节选）　市、区人民政府应当定期组织开展城市体检工作，
周期办理
-/
def check_88e8154fb0b1_9 : Rule := ⟨.period, "市、区人民政府", "定期", "组织开展城市体检工作"⟩
theorem rule_88e8154fb0b1_9 (e : Evidence) :
    review check_88e8154fb0b1_9 e = .complete ↔ fulfilled check_88e8154fb0b1_9 e :=
  complete_iff check_88e8154fb0b1_9 e
example : tests check_88e8154fb0b1_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第二十五条（节选）　城市桥梁、隧道出现较重病害，遭遇地震、洪涝等自然灾害或者车船撞击等事故后，养护人应当及时进行专项安全检测评估。
及时办理
-/
def check_3bfa5491c2b0_25 : Rule := ⟨.time, "城市桥梁、隧道出现较重病害，遭遇地震、洪涝等自然灾害或者车船撞击等事故后，养护人", "及时", "进行专项安全检测评估"⟩
theorem rule_3bfa5491c2b0_25 (e : Evidence) :
    review check_3bfa5491c2b0_25 e = .complete ↔ fulfilled check_3bfa5491c2b0_25 e :=
  complete_iff check_3bfa5491c2b0_25 e
example : tests check_3bfa5491c2b0_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第四十条（节选）　市、区人民政府应当每年向同级人民代表大会常务委员会报告基本生态控制线管理工作情况。
逐年办理
-/
def check_2d0221cc7fc0_40 : Rule := ⟨.period, "市、区人民政府", "每年", "向同级人民代表大会常务委员会报告基本生态控制线管理工作情况"⟩
theorem rule_2d0221cc7fc0_40 (e : Evidence) :
    review check_2d0221cc7fc0_40 e = .complete ↔ fulfilled check_2d0221cc7fc0_40 e :=
  complete_iff check_2d0221cc7fc0_40 e
example : tests check_2d0221cc7fc0_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af805297c
原文节选
第二十六条（节选）　跨省举行超过宗教活动场所容纳规模的大型宗教活动或者在宗教活动场所外举行大型宗教活动，宗教团体或者宗教活动场所应当按照国家有关规定报省人民政府宗教事务部门审批。
依指定依据办理
-/
def check_95f689ff31a6_26 : Rule := ⟨.basis, "跨省举行超过宗教活动场所容纳规模的大型宗教活动或者在宗教活动场所外举行大型宗教活动，宗教团体或者宗教活动场所", "按照国家有关规定", "报省人民政府宗教事务部门审批"⟩
theorem rule_95f689ff31a6_26 (e : Evidence) :
    review check_95f689ff31a6_26 e = .complete ↔ fulfilled check_95f689ff31a6_26 e :=
  complete_iff check_95f689ff31a6_26 e
example : tests check_95f689ff31a6_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第十一条（节选）　市、区财政部门应当按照国家规定对中小企业信用担保机构进行财务监管，
依指定依据办理
-/
def check_c73a0e131120_11 : Rule := ⟨.basis, "市、区财政部门", "按照国家规定", "对中小企业信用担保机构进行财务监管"⟩
theorem rule_c73a0e131120_11 (e : Evidence) :
    review check_c73a0e131120_11 e = .complete ↔ fulfilled check_c73a0e131120_11 e :=
  complete_iff check_c73a0e131120_11 e
example : tests check_c73a0e131120_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第十八条（节选）　红十字会应当及时聘请依法设立的独立第三方机构对捐赠款物的收入和使用情况进行审计，
及时办理
-/
def check_40b5b63a820c_18 : Rule := ⟨.time, "红十字会", "及时", "聘请依法设立的独立第三方机构对捐赠款物的收入和使用情况进行审计"⟩
theorem rule_40b5b63a820c_18 (e : Evidence) :
    review check_40b5b63a820c_18 e = .complete ↔ fulfilled check_40b5b63a820c_18 e :=
  complete_iff check_40b5b63a820c_18 e
example : tests check_40b5b63a820c_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第十一条（节选）　达到报废标准的机动车，其所有人必须及时办理注销登记。
及时办理
-/
def check_d0d85bf6baa2_11 : Rule := ⟨.time, "达到报废标准的机动车，其所有人", "及时", "办理注销登记"⟩
theorem rule_d0d85bf6baa2_11 (e : Evidence) :
    review check_d0d85bf6baa2_11 e = .complete ↔ fulfilled check_d0d85bf6baa2_11 e :=
  complete_iff check_d0d85bf6baa2_11 e
example : tests check_d0d85bf6baa2_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第四十条（节选）　车辆发生故障或者在道路上散落物品，妨碍其他车辆正常通行的，当事人应当及时排除妨碍，
及时办理
-/
def check_d0d85bf6baa2_40 : Rule := ⟨.time, "车辆发生故障或者在道路上散落物品，妨碍其他车辆正常通行的，当事人", "及时", "排除妨碍"⟩
theorem rule_d0d85bf6baa2_40 (e : Evidence) :
    review check_d0d85bf6baa2_40 e = .complete ↔ fulfilled check_d0d85bf6baa2_40 e :=
  complete_iff check_d0d85bf6baa2_40 e
example : tests check_d0d85bf6baa2_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第四十二条（节选）　公安交管部门应当会同城市管理部门制定并公布限速装置安装、使用规范和行驶速度标准。
会同办理
-/
def check_d0d85bf6baa2_42 : Rule := ⟨.joint, "公安交管部门", "会同城市管理部门", "制定并公布限速装置安装、使用规范和行驶速度标准"⟩
theorem rule_d0d85bf6baa2_42 (e : Evidence) :
    review check_d0d85bf6baa2_42 e = .complete ↔ fulfilled check_d0d85bf6baa2_42 e :=
  complete_iff check_d0d85bf6baa2_42 e
example : tests check_d0d85bf6baa2_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市工会审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804f0f04699
原文节选
第二十五条（节选）　工会经审会应当每年向同级工会委员会报告审计结果和整改落实情况。
逐年办理
-/
def check_c6bac84f89d1_25 : Rule := ⟨.period, "工会经审会", "每年", "向同级工会委员会报告审计结果和整改落实情况"⟩
theorem rule_c6bac84f89d1_25 (e : Evidence) :
    review check_c6bac84f89d1_25 e = .complete ↔ fulfilled check_c6bac84f89d1_25 e :=
  complete_iff check_c6bac84f89d1_25 e
example : tests check_c6bac84f89d1_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第二十八条（节选）　对申请劳动争议仲裁或者提起诉讼的，工会应当及时提供法律帮助。
及时办理
-/
def check_045fd4103b9f_28 : Rule := ⟨.time, "对申请劳动争议仲裁或者提起诉讼的，工会", "及时", "提供法律帮助"⟩
theorem rule_045fd4103b9f_28 (e : Evidence) :
    review check_045fd4103b9f_28 e = .complete ↔ fulfilled check_045fd4103b9f_28 e :=
  complete_iff check_045fd4103b9f_28 e
example : tests check_045fd4103b9f_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第三十七条（节选）　进行水面漂浮物打捞和船舶垃圾、粪便接收作业的，应当及时清运至指定场所，
及时办理
-/
def check_9ac0f760eb03_37 : Rule := ⟨.time, "进行水面漂浮物打捞和船舶垃圾、粪便接收作业的，", "及时", "清运至指定场所"⟩
theorem rule_9ac0f760eb03_37 (e : Evidence) :
    review check_9ac0f760eb03_37 e = .complete ↔ fulfilled check_9ac0f760eb03_37 e :=
  complete_iff check_9ac0f760eb03_37 e
example : tests check_9ac0f760eb03_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市建筑节能与新型墙体材料应用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d92ed387d
原文节选
第九条（节选）　市建设主管部门应当及时公开鼓励推广应用的建筑节能技术与产品目录。
及时办理
-/
def check_72b048b017f6_9 : Rule := ⟨.time, "市建设主管部门", "及时", "公开鼓励推广应用的建筑节能技术与产品目录"⟩
theorem rule_72b048b017f6_9 (e : Evidence) :
    review check_72b048b017f6_9 e = .complete ↔ fulfilled check_72b048b017f6_9 e :=
  complete_iff check_72b048b017f6_9 e
example : tests check_72b048b017f6_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第二十九条（节选）　市、区房屋主管部门应当定期对危险房屋进行巡查，
周期办理
-/
def check_de65460be91e_29 : Rule := ⟨.period, "市、区房屋主管部门", "定期", "对危险房屋进行巡查"⟩
theorem rule_de65460be91e_29 (e : Evidence) :
    review check_de65460be91e_29 e = .complete ↔ fulfilled check_de65460be91e_29 e :=
  complete_iff check_de65460be91e_29 e
example : tests check_de65460be91e_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第三十二条（节选）　房屋安全责任人发现房屋出现险情，可能危及公共安全的，应当立即设置明显的警示标志，
立即办理
-/
def check_de65460be91e_32 : Rule := ⟨.time, "房屋安全责任人发现房屋出现险情，可能危及公共安全的，", "立即", "设置明显的警示标志"⟩
theorem rule_de65460be91e_32 (e : Evidence) :
    review check_de65460be91e_32 e = .complete ↔ fulfilled check_de65460be91e_32 e :=
  complete_iff check_de65460be91e_32 e
example : tests check_de65460be91e_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2283f98a06e1
原文节选
第二十五条（节选）　市、区控制吸烟工作联席会议应当定期召开会议。
周期办理
-/
def check_a55396d5dbd2_25 : Rule := ⟨.period, "市、区控制吸烟工作联席会议", "定期", "召开会议"⟩
theorem rule_a55396d5dbd2_25 (e : Evidence) :
    review check_a55396d5dbd2_25 e = .complete ↔ fulfilled check_a55396d5dbd2_25 e :=
  complete_iff check_a55396d5dbd2_25 e
example : tests check_a55396d5dbd2_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第二十四条（节选）　市、区科技创新、财政部门应当会同有关部门加强对利用财政性资金设立的科技项目的统筹管理，
会同办理
-/
def check_0a33ebb02b22_24 : Rule := ⟨.joint, "市、区科技创新、财政部门", "会同有关部门", "加强对利用财政性资金设立的科技项目的统筹管理"⟩
theorem rule_0a33ebb02b22_24 (e : Evidence) :
    review check_0a33ebb02b22_24 e = .complete ↔ fulfilled check_0a33ebb02b22_24 e :=
  complete_iff check_0a33ebb02b22_24 e
example : tests check_0a33ebb02b22_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198162cc61a58d5
原文节选
第五十条（节选）　对于利用财政性资金购置、建设形成的科技创新资源，资源管理单位在保证自身使用需求的前提下，应当按照有关规定向社会开放共享资源。
依指定依据办理
-/
def check_0a33ebb02b22_50 : Rule := ⟨.basis, "对于利用财政性资金购置、建设形成的科技创新资源，资源管理单位在保证自身使用需求的前提下，", "按照有关规定", "向社会开放共享资源"⟩
theorem rule_0a33ebb02b22_50 (e : Evidence) :
    review check_0a33ebb02b22_50 e = .complete ↔ fulfilled check_0a33ebb02b22_50 e :=
  complete_iff check_0a33ebb02b22_50 e
example : tests check_0a33ebb02b22_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第三十四条（节选）　对发现的不文明行为应当及时予以劝阻、制止。
及时办理
-/
def check_5d0326d43d71_34 : Rule := ⟨.time, "对发现的不文明行为", "及时", "予以劝阻、制止"⟩
theorem rule_5d0326d43d71_34 (e : Evidence) :
    review check_5d0326d43d71_34 e = .complete ↔ fulfilled check_5d0326d43d71_34 e :=
  complete_iff check_5d0326d43d71_34 e
example : tests check_5d0326d43d71_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市文物保护若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867ce302685
原文节选
第二十条（节选）　市属国有博物馆、纪念馆利用本馆收藏文物举办的陈列展览，应当免费向社会开放。
免费办理
-/
def check_11341d9b6433_20 : Rule := ⟨.free, "市属国有博物馆、纪念馆利用本馆收藏文物举办的陈列展览，", "免费", "向社会开放"⟩
theorem rule_11341d9b6433_20 (e : Evidence) :
    review check_11341d9b6433_20 e = .complete ↔ fulfilled check_11341d9b6433_20 e :=
  complete_iff check_11341d9b6433_20 e
example : tests check_11341d9b6433_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第四条（节选）　旅游景区（点）所在地的乡（镇）人民政府和街道办事处应当会同有关部门做好本行政区域旅游资源保护与开发利用、旅游产业发展、旅游安全监管、旅游环境秩序维护和文明旅游宣传等工作。
会同办理
-/
def check_8ae7d6606ffe_4 : Rule := ⟨.joint, "旅游景区（点）所在地的乡（镇）人民政府和街道办事处", "会同有关部门", "做好本行政区域旅游资源保护与开发利用、旅游产业发展、旅游安全监管、旅游环境秩序维护和文明旅游宣传等工作"⟩
theorem rule_8ae7d6606ffe_4 (e : Evidence) :
    review check_8ae7d6606ffe_4 e = .complete ↔ fulfilled check_8ae7d6606ffe_4 e :=
  complete_iff check_8ae7d6606ffe_4 e
example : tests check_8ae7d6606ffe_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第十条（节选）　旅游景区（点）、旅游集散中心、机场、车站、码头、旅游饭店应当根据有关规定建设和维护无障碍设施，
依指定依据办理
-/
def check_8ae7d6606ffe_10 : Rule := ⟨.basis, "旅游景区（点）、旅游集散中心、机场、车站、码头、旅游饭店", "根据有关规定", "建设和维护无障碍设施"⟩
theorem rule_8ae7d6606ffe_10 (e : Evidence) :
    review check_8ae7d6606ffe_10 e = .complete ↔ fulfilled check_8ae7d6606ffe_10 e :=
  complete_iff check_8ae7d6606ffe_10 e
example : tests check_8ae7d6606ffe_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第二十条（节选）　市旅游主管部门应当会同有关部门建立旅游项目库，
会同办理
-/
def check_8ae7d6606ffe_20 : Rule := ⟨.joint, "市旅游主管部门", "会同有关部门", "建立旅游项目库"⟩
theorem rule_8ae7d6606ffe_20 (e : Evidence) :
    review check_8ae7d6606ffe_20 e = .complete ↔ fulfilled check_8ae7d6606ffe_20 e :=
  complete_iff check_8ae7d6606ffe_20 e
example : tests check_8ae7d6606ffe_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019487a8b5db616c
原文节选
第三十六条（节选）　不配备驾驶人或者随车安全员的智能网联汽车发生道路交通事故时，车辆所有人、管理人应当立即采取停车措施，
立即办理
-/
def check_b436d893e56e_36 : Rule := ⟨.time, "不配备驾驶人或者随车安全员的智能网联汽车发生道路交通事故时，车辆所有人、管理人", "立即", "采取停车措施"⟩
theorem rule_b436d893e56e_36 (e : Evidence) :
    review check_b436d893e56e_36 e = .complete ↔ fulfilled check_b436d893e56e_36 e :=
  complete_iff check_b436d893e56e_36 e
example : tests check_b436d893e56e_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第四十八条（节选）　网络服务提供者应当根据相关规定对网络信息内容、网络游戏、网络提供时间进行技术规范和改造。
依指定依据办理
-/
def check_486b456528a5_48 : Rule := ⟨.basis, "网络服务提供者", "根据相关规定", "对网络信息内容、网络游戏、网络提供时间进行技术规范和改造"⟩
theorem rule_486b456528a5_48 (e : Evidence) :
    review check_486b456528a5_48 e = .complete ↔ fulfilled check_486b456528a5_48 e :=
  complete_iff check_486b456528a5_48 e
example : tests check_486b456528a5_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第六十三条（节选）　任何组织或者个人发现弃婴（儿）、被拐卖未成年人，应当及时向公安机关、民政部门报告。
及时办理
-/
def check_486b456528a5_63 : Rule := ⟨.time, "任何组织或者个人发现弃婴（儿）、被拐卖未成年人，", "及时", "向公安机关、民政部门报告"⟩
theorem rule_486b456528a5_63 (e : Evidence) :
    review check_486b456528a5_63 e = .complete ↔ fulfilled check_486b456528a5_63 e :=
  complete_iff check_486b456528a5_63 e
example : tests check_486b456528a5_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第十条（节选）　车载排放诊断系统报警后应当及时对机动车进行维修，
及时办理
-/
def check_3e1c0df76e8c_10 : Rule := ⟨.time, "车载排放诊断系统报警后", "及时", "对机动车进行维修"⟩
theorem rule_3e1c0df76e8c_10 (e : Evidence) :
    review check_3e1c0df76e8c_10 e = .complete ↔ fulfilled check_3e1c0df76e8c_10 e :=
  complete_iff check_3e1c0df76e8c_10 e
example : tests check_3e1c0df76e8c_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第十一条（节选）　在本市使用的非道路移动机械应当按照国家、省有关规定进行备案登记。
依指定依据办理
-/
def check_3e1c0df76e8c_11 : Rule := ⟨.basis, "在本市使用的非道路移动机械", "按照国家、省有关规定", "进行备案登记"⟩
theorem rule_3e1c0df76e8c_11 (e : Evidence) :
    review check_3e1c0df76e8c_11 e = .complete ↔ fulfilled check_3e1c0df76e8c_11 e :=
  complete_iff check_3e1c0df76e8c_11 e
example : tests check_3e1c0df76e8c_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff8f345317
原文节选
第二十条（节选）　气象主管机构开展人工影响天气工作，应当会同相关部门编制人工影响天气工作计划，
会同办理
-/
def check_319b0441d5e1_20 : Rule := ⟨.joint, "气象主管机构开展人工影响天气工作，", "会同相关部门", "编制人工影响天气工作计划"⟩
theorem rule_319b0441d5e1_20 (e : Evidence) :
    review check_319b0441d5e1_20 e = .complete ↔ fulfilled check_319b0441d5e1_20 e :=
  complete_iff check_319b0441d5e1_20 e
example : tests check_319b0441d5e1_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文节选
第九条（节选）　公安机关和有关部门应当按照国家有关危险货物运输管理等规定予以处理。
依指定依据办理
-/
def check_8cc97f50a3f3_9 : Rule := ⟨.basis, "公安机关和有关部门", "按照国家有关危险货物运输管理等规定", "予以处理"⟩
theorem rule_8cc97f50a3f3_9 (e : Evidence) :
    review check_8cc97f50a3f3_9 e = .complete ↔ fulfilled check_8cc97f50a3f3_9 e :=
  complete_iff check_8cc97f50a3f3_9 e
example : tests check_8cc97f50a3f3_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市水上治安管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2629018223720ce823c5
原文节选
第十六条（节选）　公安机关对水上发现的尸体，应当及时进行勘验鉴定，
及时办理
-/
def check_8cc97f50a3f3_16 : Rule := ⟨.time, "公安机关对水上发现的尸体，", "及时", "进行勘验鉴定"⟩
theorem rule_8cc97f50a3f3_16 (e : Evidence) :
    review check_8cc97f50a3f3_16 e = .complete ↔ fulfilled check_8cc97f50a3f3_16 e :=
  complete_iff check_8cc97f50a3f3_16 e
example : tests check_8cc97f50a3f3_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d26080744
原文节选
第三十条（节选）　被检查单位应当如实提供有关文件、证照和资料。
如实提供
-/
def check_41e768e84e07_30 : Rule := ⟨.truthful, "被检查单位", "如实", "提供有关文件、证照和资料"⟩
theorem rule_41e768e84e07_30 (e : Evidence) :
    review check_41e768e84e07_30 e = .complete ↔ fulfilled check_41e768e84e07_30 e :=
  complete_iff check_41e768e84e07_30 e
example : tests check_41e768e84e07_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第十三条（节选）　对公安机关、人民检察院、人民法院通知为犯罪嫌疑人、被告人提供辩护的案件，以及人民法院通知为强制医疗案件的被申请人或者被告人提供代理的案件，法律援助机构应当按照《中华人民共和国刑事诉讼法》和《法律援助条例》的规定提供法律援助。
依指定依据办理
-/
def check_f08b8d734dc0_13 : Rule := ⟨.basis, "对公安机关、人民检察院、人民法院通知为犯罪嫌疑人、被告人提供辩护的案件，以及人民法院通知为强制医疗案件的被申请人或者被告人提供代理的案件，法律援助机构", "按照《中华人民共和国刑事诉讼法》和《法律援助条例》的规定", "提供法律援助"⟩
theorem rule_f08b8d734dc0_13 (e : Evidence) :
    review check_f08b8d734dc0_13 e = .complete ↔ fulfilled check_f08b8d734dc0_13 e :=
  complete_iff check_f08b8d734dc0_13 e
example : tests check_f08b8d734dc0_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第二十四条（节选）　在本市承担测绘项目的测绘单位，应当按照国家和本省有关规定办理测绘项目登记。
依指定依据办理
-/
def check_b34aa2023799_24 : Rule := ⟨.basis, "在本市承担测绘项目的测绘单位，", "按照国家和本省有关规定", "办理测绘项目登记"⟩
theorem rule_b34aa2023799_24 (e : Evidence) :
    review check_b34aa2023799_24 e = .complete ↔ fulfilled check_b34aa2023799_24 e :=
  complete_iff check_b34aa2023799_24 e
example : tests check_b34aa2023799_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第十三条（节选）　建设单位经依法批准在湖泊规划控制范围内从事建设活动的，工程完工后，应当及时清除施工便道、施工围堰以及施工产生的废弃物。
及时办理
-/
def check_5f86a9b1f830_13 : Rule := ⟨.time, "建设单位经依法批准在湖泊规划控制范围内从事建设活动的，工程完工后，", "及时", "清除施工便道、施工围堰以及施工产生的废弃物"⟩
theorem rule_5f86a9b1f830_13 (e : Evidence) :
    review check_5f86a9b1f830_13 e = .complete ↔ fulfilled check_5f86a9b1f830_13 e :=
  complete_iff check_5f86a9b1f830_13 e
example : tests check_5f86a9b1f830_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第二十五条（节选）　市燃气管理机构应当向社会公布并及时更新备案信息。
社会公开
-/
def check_6d4f35d209c5_25 : Rule := ⟨.publicNotice, "市燃气管理机构", "向社会", "公布并及时更新备案信息"⟩
theorem rule_6d4f35d209c5_25 (e : Evidence) :
    review check_6d4f35d209c5_25 e = .complete ↔ fulfilled check_6d4f35d209c5_25 e :=
  complete_iff check_6d4f35d209c5_25 e
example : tests check_6d4f35d209c5_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第八十条（节选）　其他执法主体应当及时向房屋主管部门通报行政处罚信息。
及时办理
-/
def check_e20e554c4e88_80 : Rule := ⟨.time, "其他执法主体", "及时", "向房屋主管部门通报行政处罚信息"⟩
theorem rule_e20e554c4e88_80 (e : Evidence) :
    review check_e20e554c4e88_80 e = .complete ↔ fulfilled check_e20e554c4e88_80 e :=
  complete_iff check_e20e554c4e88_80 e
example : tests check_e20e554c4e88_80 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第十三条（节选）　献血者应当如实提供与献血相关的个人信息以及健康状况信息。
如实提供
-/
def check_6e3473c9354e_13 : Rule := ⟨.truthful, "献血者", "如实", "提供与献血相关的个人信息以及健康状况信息"⟩
theorem rule_6e3473c9354e_13 (e : Evidence) :
    review check_6e3473c9354e_13 e = .complete ↔ fulfilled check_6e3473c9354e_13 e :=
  complete_iff check_6e3473c9354e_13 e
example : tests check_6e3473c9354e_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第十八条（节选）　武汉血液中心应当向社会公开献血点的地址、服务时间、联系方式和采供血信息、减免用血费用流程、无偿献血褒扬和优待政策的实施情况等。
社会公开
-/
def check_6e3473c9354e_18 : Rule := ⟨.publicNotice, "武汉血液中心", "向社会", "公开献血点的地址、服务时间、联系方式和采供血信息、减免用血费用流程、无偿献血褒扬和优待政策的实施情况等"⟩
theorem rule_6e3473c9354e_18 (e : Evidence) :
    review check_6e3473c9354e_18 e = .complete ↔ fulfilled check_6e3473c9354e_18 e :=
  complete_iff check_6e3473c9354e_18 e
example : tests check_6e3473c9354e_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第二十一条（节选）　武汉血液中心应当按照国家规定对采集的血液进行检测，
依指定依据办理
-/
def check_6e3473c9354e_21 : Rule := ⟨.basis, "武汉血液中心", "按照国家规定", "对采集的血液进行检测"⟩
theorem rule_6e3473c9354e_21 (e : Evidence) :
    review check_6e3473c9354e_21 e = .complete ↔ fulfilled check_6e3473c9354e_21 e :=
  complete_iff check_6e3473c9354e_21 e
example : tests check_6e3473c9354e_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第十七条（节选）　知识产权主管部门应当会同有关部门推进数据知识产权登记证书在数据要素市场化配置、价值实现等工作中的运用。
会同办理
-/
def check_be4e22bd5afe_17 : Rule := ⟨.joint, "知识产权主管部门", "会同有关部门", "推进数据知识产权登记证书在数据要素市场化配置、价值实现等工作中的运用"⟩
theorem rule_be4e22bd5afe_17 (e : Evidence) :
    review check_be4e22bd5afe_17 e = .complete ↔ fulfilled check_be4e22bd5afe_17 e :=
  complete_iff check_be4e22bd5afe_17 e
example : tests check_be4e22bd5afe_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第三十七条（节选）　市科学技术主管部门应当会同有关部门建立科技研发经费投入绩效评估机制，
会同办理
-/
def check_7255433f243b_37 : Rule := ⟨.joint, "市科学技术主管部门", "会同有关部门", "建立科技研发经费投入绩效评估机制"⟩
theorem rule_7255433f243b_37 (e : Evidence) :
    review check_7255433f243b_37 e = .complete ↔ fulfilled check_7255433f243b_37 e :=
  complete_iff check_7255433f243b_37 e
example : tests check_7255433f243b_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第十条（节选）　卫生行政部门应当会同人事等行政部门加强对精神卫生专业人员的培训，
会同办理
-/
def check_61745e5b11f8_10 : Rule := ⟨.joint, "卫生行政部门", "会同人事等行政部门", "加强对精神卫生专业人员的培训"⟩
theorem rule_61745e5b11f8_10 (e : Evidence) :
    review check_61745e5b11f8_10 e = .complete ↔ fulfilled check_61745e5b11f8_10 e :=
  complete_iff check_61745e5b11f8_10 e
example : tests check_61745e5b11f8_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第四十三条（节选）　需要精神障碍者参与医学科研活动或者接受新药、新治疗方法的临床试验时，医疗机构或科研机构应当按照有关法律、法规规定办理相关手续，
依指定依据办理
-/
def check_61745e5b11f8_43 : Rule := ⟨.basis, "需要精神障碍者参与医学科研活动或者接受新药、新治疗方法的临床试验时，医疗机构或科研机构", "按照有关法律、法规规定", "办理相关手续"⟩
theorem rule_61745e5b11f8_43 (e : Evidence) :
    review check_61745e5b11f8_43 e = .complete ↔ fulfilled check_61745e5b11f8_43 e :=
  complete_iff check_61745e5b11f8_43 e
example : tests check_61745e5b11f8_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市蔬菜农药残留监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6
原文节选
第十二条（节选）　蔬菜农药残留检测机构应当如实出具检测证明。
如实提供
-/
def check_640f15fe7b1d_12 : Rule := ⟨.truthful, "蔬菜农药残留检测机构", "如实", "出具检测证明"⟩
theorem rule_640f15fe7b1d_12 (e : Evidence) :
    review check_640f15fe7b1d_12 e = .complete ↔ fulfilled check_640f15fe7b1d_12 e :=
  complete_iff check_640f15fe7b1d_12 e
example : tests check_640f15fe7b1d_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市蔬菜农药残留监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862415bec09f6
原文节选
第十五条（节选）　本市实行蔬菜生产单位、经营单位蔬菜质量安全评价制度，评价标准和规范由市农业行政主管部门征求市场监督管理部门的意见后制定，评价结果应当定期向社会公布。
周期办理
-/
def check_640f15fe7b1d_15 : Rule := ⟨.period, "本市实行蔬菜生产单位、经营单位蔬菜质量安全评价制度，评价标准和规范由市农业行政主管部门征求市场监督管理部门的意见后制定，评价结果", "定期", "向社会公布"⟩
theorem rule_640f15fe7b1d_15 (e : Evidence) :
    review check_640f15fe7b1d_15 e = .complete ↔ fulfilled check_640f15fe7b1d_15 e :=
  complete_iff check_640f15fe7b1d_15 e
example : tests check_640f15fe7b1d_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第十七条（节选）　平安建设主管机关应当会同见义勇为社会组织建立、完善对见义勇为人员的回访制度和长期跟踪服务制度，
会同办理
-/
def check_1de8a7f27c28_17 : Rule := ⟨.joint, "平安建设主管机关", "会同见义勇为社会组织", "建立、完善对见义勇为人员的回访制度和长期跟踪服务制度"⟩
theorem rule_1de8a7f27c28_17 (e : Evidence) :
    review check_1de8a7f27c28_17 e = .complete ↔ fulfilled check_1de8a7f27c28_17 e :=
  complete_iff check_1de8a7f27c28_17 e
example : tests check_1de8a7f27c28_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第三十四条（节选）　轨道交通运营单位应当定期向市交通运输主管部门报送运行情况和统计数据；
周期办理
-/
def check_172e9ad8f38b_34 : Rule := ⟨.period, "轨道交通运营单位", "定期", "向市交通运输主管部门报送运行情况和统计数据"⟩
theorem rule_172e9ad8f38b_34 (e : Evidence) :
    review check_172e9ad8f38b_34 e = .complete ↔ fulfilled check_172e9ad8f38b_34 e :=
  complete_iff check_172e9ad8f38b_34 e
example : tests check_172e9ad8f38b_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第五十九条（节选）　因节假日、大型群众活动等原因造成客流量上升的，轨道交通运营单位应当及时增加运力，
及时办理
-/
def check_172e9ad8f38b_59 : Rule := ⟨.time, "因节假日、大型群众活动等原因造成客流量上升的，轨道交通运营单位", "及时", "增加运力"⟩
theorem rule_172e9ad8f38b_59 (e : Evidence) :
    review check_172e9ad8f38b_59 e = .complete ↔ fulfilled check_172e9ad8f38b_59 e :=
  complete_iff check_172e9ad8f38b_59 e
example : tests check_172e9ad8f38b_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223752d4e23cd
原文节选
第八条（节选）　登记机构应当向社会公布其名称、地址、联系方式和工作时间。
社会公开
-/
def check_40e4c52f193b_8 : Rule := ⟨.publicNotice, "登记机构", "向社会", "公布其名称、地址、联系方式和工作时间"⟩
theorem rule_40e4c52f193b_8 (e : Evidence) :
    review check_40e4c52f193b_8 e = .complete ↔ fulfilled check_40e4c52f193b_8 e :=
  complete_iff check_40e4c52f193b_8 e
example : tests check_40e4c52f193b_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第十七条（节选）　急救中心和急救站应当按照国家有关规定配备急救指挥车和救护车等急救车辆，
依指定依据办理
-/
def check_be3d90d59304_17 : Rule := ⟨.basis, "急救中心和急救站", "按照国家有关规定", "配备急救指挥车和救护车等急救车辆"⟩
theorem rule_be3d90d59304_17 (e : Evidence) :
    review check_be3d90d59304_17 e = .complete ↔ fulfilled check_be3d90d59304_17 e :=
  complete_iff check_be3d90d59304_17 e
example : tests check_be3d90d59304_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第二十四条（节选）　市、区卫生主管部门应当向社会公布院前医疗急救服务监督电话，
社会公开
-/
def check_be3d90d59304_24 : Rule := ⟨.publicNotice, "市、区卫生主管部门", "向社会", "公布院前医疗急救服务监督电话"⟩
theorem rule_be3d90d59304_24 (e : Evidence) :
    review check_be3d90d59304_24 e = .complete ↔ fulfilled check_be3d90d59304_24 e :=
  complete_iff check_be3d90d59304_24 e
example : tests check_be3d90d59304_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第十九条（节选）　市、区文化主管部门应当会同商务等主管部门对本市老字号企业的传统技艺的存续状态开展调查，
会同办理
-/
def check_4d444733aee1_19 : Rule := ⟨.joint, "市、区文化主管部门", "会同商务等主管部门", "对本市老字号企业的传统技艺的存续状态开展调查"⟩
theorem rule_4d444733aee1_19 (e : Evidence) :
    review check_4d444733aee1_19 e = .complete ↔ fulfilled check_4d444733aee1_19 e :=
  complete_iff check_4d444733aee1_19 e
example : tests check_4d444733aee1_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第六条（节选）　市财政部门应当每年向财政经济委员会、预算工作委员会报告预算绩效管理情况。
逐年办理
-/
def check_335eeeeaddca_6 : Rule := ⟨.period, "市财政部门", "每年", "向财政经济委员会、预算工作委员会报告预算绩效管理情况"⟩
theorem rule_335eeeeaddca_6 (e : Evidence) :
    review check_335eeeeaddca_6 e = .complete ↔ fulfilled check_335eeeeaddca_6 e :=
  complete_iff check_335eeeeaddca_6 e
example : tests check_335eeeeaddca_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第二十条（节选）　对市人大代表提出的意见，市财政等相关部门应当及时予以反馈。
及时办理
-/
def check_335eeeeaddca_20 : Rule := ⟨.time, "对市人大代表提出的意见，市财政等相关部门", "及时", "予以反馈"⟩
theorem rule_335eeeeaddca_20 (e : Evidence) :
    review check_335eeeeaddca_20 e = .complete ↔ fulfilled check_335eeeeaddca_20 e :=
  complete_iff check_335eeeeaddca_20 e
example : tests check_335eeeeaddca_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第二十五条（节选）　市人民政府应当按照相关规定向市人大常委会书面报告审议意见的研究处理情况。
依指定依据办理
-/
def check_335eeeeaddca_25 : Rule := ⟨.basis, "市人民政府", "按照相关规定", "向市人大常委会书面报告审议意见的研究处理情况"⟩
theorem rule_335eeeeaddca_25 (e : Evidence) :
    review check_335eeeeaddca_25 e = .complete ↔ fulfilled check_335eeeeaddca_25 e :=
  complete_iff check_335eeeeaddca_25 e
example : tests check_335eeeeaddca_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第二十六条（节选）　市人民政府相关部门应当定期向财政经济委员会、预算工作委员会报送预算执行分析情况、社会保险基金运行管理情况、政府债务管理情况、国有资产管理情况，
周期办理
-/
def check_335eeeeaddca_26 : Rule := ⟨.period, "市人民政府相关部门", "定期", "向财政经济委员会、预算工作委员会报送预算执行分析情况、社会保险基金运行管理情况、政府债务管理情况、国有资产管理情况"⟩
theorem rule_335eeeeaddca_26 (e : Evidence) :
    review check_335eeeeaddca_26 e = .complete ↔ fulfilled check_335eeeeaddca_26 e :=
  complete_iff check_335eeeeaddca_26 e
example : tests check_335eeeeaddca_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第四十八条（节选）　市人民政府应当按照相关规定向市人大常委会书面报告审议意见的研究处理情况。
依指定依据办理
-/
def check_335eeeeaddca_48 : Rule := ⟨.basis, "市人民政府", "按照相关规定", "向市人大常委会书面报告审议意见的研究处理情况"⟩
theorem rule_335eeeeaddca_48 (e : Evidence) :
    review check_335eeeeaddca_48 e = .complete ↔ fulfilled check_335eeeeaddca_48 e :=
  complete_iff check_335eeeeaddca_48 e
example : tests check_335eeeeaddca_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第五十二条（节选）　市人大常委会开展预算审查监督工作发现的问题，市人民政府及市财政、审计等相关部门应当及时研究处理，
及时办理
-/
def check_335eeeeaddca_52 : Rule := ⟨.time, "市人大常委会开展预算审查监督工作发现的问题，市人民政府及市财政、审计等相关部门", "及时", "研究处理"⟩
theorem rule_335eeeeaddca_52 (e : Evidence) :
    review check_335eeeeaddca_52 e = .complete ↔ fulfilled check_335eeeeaddca_52 e :=
  complete_iff check_335eeeeaddca_52 e
example : tests check_335eeeeaddca_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
