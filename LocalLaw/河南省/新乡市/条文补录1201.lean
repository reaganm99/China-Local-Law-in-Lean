import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第十条（节选）　市、县（市、区）文物行政主管部门应当定期组织开展不可移动文物普查，
周期办理
-/
def check_0b76e1a64b9a_10 : Rule := ⟨.period, "市、县（市、区）文物行政主管部门", "定期", "组织开展不可移动文物普查"⟩
theorem rule_0b76e1a64b9a_10 (e : Evidence) :
    review check_0b76e1a64b9a_10 e = .complete ↔ fulfilled check_0b76e1a64b9a_10 e :=
  complete_iff check_0b76e1a64b9a_10 e
example : tests check_0b76e1a64b9a_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新乡市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3d5463f4f5a
原文节选
第十二条（节选）　县（市、区）文物行政主管部门应当每年更新完善文物保护单位记录档案。
逐年办理
-/
def check_0b76e1a64b9a_12 : Rule := ⟨.period, "县（市、区）文物行政主管部门", "每年", "更新完善文物保护单位记录档案"⟩
theorem rule_0b76e1a64b9a_12 (e : Evidence) :
    review check_0b76e1a64b9a_12 e = .complete ↔ fulfilled check_0b76e1a64b9a_12 e :=
  complete_iff check_0b76e1a64b9a_12 e
example : tests check_0b76e1a64b9a_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新乡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd1534938a4
原文节选
第十九条（节选）　确因传统村落保护需要，无法按照标准和规范设置的，县（市）、区消防救援机构应当会同住房城乡建设、自然资源和规划部门制定相应的防火安全保障方案。
会同办理
-/
def check_1cb0576e86c9_19 : Rule := ⟨.joint, "确因传统村落保护需要，无法按照标准和规范设置的，县（市）、区消防救援机构", "会同住房城乡建设、自然资源和规划部门", "制定相应的防火安全保障方案"⟩
theorem rule_1cb0576e86c9_19 (e : Evidence) :
    review check_1cb0576e86c9_19 e = .complete ↔ fulfilled check_1cb0576e86c9_19 e :=
  complete_iff check_1cb0576e86c9_19 e
example : tests check_1cb0576e86c9_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第二十条（节选）　市、卫河流域县级人民政府水行政主管部门应当会同生态环境主管部门按照国家、省确定的卫河流域生态流量目标，
会同办理
-/
def check_83843349cb10_20 : Rule := ⟨.joint, "市、卫河流域县级人民政府水行政主管部门", "会同生态环境主管部门", "按照国家、省确定的卫河流域生态流量目标"⟩
theorem rule_83843349cb10_20 (e : Evidence) :
    review check_83843349cb10_20 e = .complete ↔ fulfilled check_83843349cb10_20 e :=
  complete_iff check_83843349cb10_20 e
example : tests check_83843349cb10_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f45f6b6146aa9
原文节选
第二十五条（节选）　主要街道两侧和重点区域的建（构）筑物和公共设施应当按照市、县（市）人民政府的规定设置景观灯光设施。
依指定依据办理
-/
def check_c7acdcf67786_25 : Rule := ⟨.basis, "主要街道两侧和重点区域的建（构）筑物和公共设施", "按照市、县（市）人民政府的规定", "设置景观灯光设施"⟩
theorem rule_c7acdcf67786_25 (e : Evidence) :
    review check_c7acdcf67786_25 e = .complete ↔ fulfilled check_c7acdcf67786_25 e :=
  complete_iff check_c7acdcf67786_25 e
example : tests check_c7acdcf67786_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新乡市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f4e586046b4
原文节选
第十六条（节选）　建筑垃圾的运输、综合利用等活动实行特许经营的，市、县（市）、区人民政府城市管理主管部门应当按照有关规定进行监督管理，
依指定依据办理
-/
def check_fc7c392e9bd1_16 : Rule := ⟨.basis, "建筑垃圾的运输、综合利用等活动实行特许经营的，市、县（市）、区人民政府城市管理主管部门", "按照有关规定", "进行监督管理"⟩
theorem rule_fc7c392e9bd1_16 (e : Evidence) :
    review check_fc7c392e9bd1_16 e = .complete ↔ fulfilled check_fc7c392e9bd1_16 e :=
  complete_iff check_fc7c392e9bd1_16 e
example : tests check_fc7c392e9bd1_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第六条（节选）　任何单位和有劳动能力的个人，应当依照国家和省、市有关规定履行植树或者其他城市绿化义务。
依指定依据办理
-/
def check_bb090d543ca6_6 : Rule := ⟨.basis, "任何单位和有劳动能力的个人，", "依照国家和省、市有关规定", "履行植树或者其他城市绿化义务"⟩
theorem rule_bb090d543ca6_6 (e : Evidence) :
    review check_bb090d543ca6_6 e = .complete ↔ fulfilled check_bb090d543ca6_6 e :=
  complete_iff check_bb090d543ca6_6 e
example : tests check_bb090d543ca6_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新乡市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
原文节选
第二十四条（节选）　改变其他绿地性质和用途的，市、县（市）自然资源和规划部门应当会同城市绿化行政主管部门提出意见，
会同办理
-/
def check_bb090d543ca6_24 : Rule := ⟨.joint, "改变其他绿地性质和用途的，市、县（市）自然资源和规划部门", "会同城市绿化行政主管部门", "提出意见"⟩
theorem rule_bb090d543ca6_24 (e : Evidence) :
    review check_bb090d543ca6_24 e = .complete ↔ fulfilled check_bb090d543ca6_24 e :=
  complete_iff check_bb090d543ca6_24 e
example : tests check_bb090d543ca6_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第十三条（节选）　重污染天气应对响应结束后，市、县（市、区）人民政府应当及时开展应对预案实施情况的评估，
及时办理
-/
def check_91996095d3f3_13 : Rule := ⟨.time, "重污染天气应对响应结束后，市、县（市、区）人民政府", "及时", "开展应对预案实施情况的评估"⟩
theorem rule_91996095d3f3_13 (e : Evidence) :
    review check_91996095d3f3_13 e = .complete ↔ fulfilled check_91996095d3f3_13 e :=
  complete_iff check_91996095d3f3_13 e
example : tests check_91996095d3f3_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新乡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f49d1c623c0
原文节选
第十四条（节选）　市、县（市、区）人民政府发展改革部门应当会同工业和信息化、生态环境等部门根据上一级煤炭消费总量控制规划和削减目标，
会同办理
-/
def check_91996095d3f3_14 : Rule := ⟨.joint, "市、县（市、区）人民政府发展改革部门", "会同工业和信息化、生态环境等部门", "根据上一级煤炭消费总量控制规划和削减目标"⟩
theorem rule_91996095d3f3_14 (e : Evidence) :
    review check_91996095d3f3_14 e = .complete ↔ fulfilled check_91996095d3f3_14 e :=
  complete_iff check_91996095d3f3_14 e
example : tests check_91996095d3f3_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第二十四条（节选）　共用消防设施损坏需要维修、更新、改造的，物业服务企业或者管理单位应当立即组织应急维修，
立即办理
-/
def check_589576e42ca4_24 : Rule := ⟨.time, "共用消防设施损坏需要维修、更新、改造的，物业服务企业或者管理单位", "立即", "组织应急维修"⟩
theorem rule_589576e42ca4_24 (e : Evidence) :
    review check_589576e42ca4_24 e = .complete ↔ fulfilled check_589576e42ca4_24 e :=
  complete_iff check_589576e42ca4_24 e
example : tests check_589576e42ca4_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第二十九条（节选）　负有消防安全管理职责的部门在监督检查中发现火灾隐患、消防安全违法行为需要由其他有关部门处理的，应当及时移送其他有关部门并记录备查，
及时办理
-/
def check_589576e42ca4_29 : Rule := ⟨.time, "负有消防安全管理职责的部门在监督检查中发现火灾隐患、消防安全违法行为需要由其他有关部门处理的，", "及时", "移送其他有关部门并记录备查"⟩
theorem rule_589576e42ca4_29 (e : Evidence) :
    review check_589576e42ca4_29 e = .complete ↔ fulfilled check_589576e42ca4_29 e :=
  complete_iff check_589576e42ca4_29 e
example : tests check_589576e42ca4_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第二十三条（节选）　依法修建的非河道工程建筑物及其他设施，其产权单位或者管理单位应当定期检查、维护，
周期办理
-/
def check_1804721f0bae_23 : Rule := ⟨.period, "依法修建的非河道工程建筑物及其他设施，其产权单位或者管理单位", "定期", "检查、维护"⟩
theorem rule_1804721f0bae_23 (e : Evidence) :
    review check_1804721f0bae_23 e = .complete ↔ fulfilled check_1804721f0bae_23 e :=
  complete_iff check_1804721f0bae_23 e
example : tests check_1804721f0bae_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新乡市河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec2ec5bf59c8
原文节选
第二十八条（节选）　市、县（市）、区水行政主管部门应当定期监测河道淤积情况，
周期办理
-/
def check_1804721f0bae_28 : Rule := ⟨.period, "市、县（市）、区水行政主管部门", "定期", "监测河道淤积情况"⟩
theorem rule_1804721f0bae_28 (e : Evidence) :
    review check_1804721f0bae_28 e = .complete ↔ fulfilled check_1804721f0bae_28 e :=
  complete_iff check_1804721f0bae_28 e
example : tests check_1804721f0bae_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新乡市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b5cbb0b6413
原文节选
第八条（节选）　网格的划分、调整和编码变更情况应当及时向市网格化服务管理主管部门备案。
及时办理
-/
def check_b000c7a555cc_8 : Rule := ⟨.time, "网格的划分、调整和编码变更情况", "及时", "向市网格化服务管理主管部门备案"⟩
theorem rule_b000c7a555cc_8 (e : Evidence) :
    review check_b000c7a555cc_8 e = .complete ↔ fulfilled check_b000c7a555cc_8 e :=
  complete_iff check_b000c7a555cc_8 e
example : tests check_b000c7a555cc_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《新乡市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192acce80fc5a87
原文节选
第二十七条（节选）　市、县（市）、区人民政府应当按照有关规定对集中供热覆盖区域内的重点优抚对象、享受居民最低生活保障待遇的家庭和其他特殊困难群体等，
依指定依据办理
-/
def check_31d9dd2d0ee7_27 : Rule := ⟨.basis, "市、县（市）、区人民政府", "按照有关规定", "对集中供热覆盖区域内的重点优抚对象、享受居民最低生活保障待遇的家庭和其他特殊困难群体等"⟩
theorem rule_31d9dd2d0ee7_27 (e : Evidence) :
    review check_31d9dd2d0ee7_27 e = .complete ↔ fulfilled check_31d9dd2d0ee7_27 e :=
  complete_iff check_31d9dd2d0ee7_27 e
example : tests check_31d9dd2d0ee7_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
