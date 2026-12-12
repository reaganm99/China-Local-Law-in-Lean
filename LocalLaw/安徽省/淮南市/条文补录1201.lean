import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第十六条（节选）　联系方式变更时应当及时通知学校。
及时办理
-/
def check_328fb01f80c8_16 : Rule := ⟨.time, "联系方式变更时", "及时", "通知学校"⟩
theorem rule_328fb01f80c8_16 (e : Evidence) :
    review check_328fb01f80c8_16 e = .complete ↔ fulfilled check_328fb01f80c8_16 e :=
  complete_iff check_328fb01f80c8_16 e
example : tests check_328fb01f80c8_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第十八条（节选）　发生学生人身伤害事故，学校应当立即采取措施救助受伤害学生，
立即办理
-/
def check_328fb01f80c8_18 : Rule := ⟨.time, "发生学生人身伤害事故，学校", "立即", "采取措施救助受伤害学生"⟩
theorem rule_328fb01f80c8_18 (e : Evidence) :
    review check_328fb01f80c8_18 e = .complete ↔ fulfilled check_328fb01f80c8_18 e :=
  complete_iff check_328fb01f80c8_18 e
example : tests check_328fb01f80c8_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第十九条（节选）　发生重大学生人身伤害事故，学校应当立即报告教育和其他有关行政部门；
立即办理
-/
def check_328fb01f80c8_19 : Rule := ⟨.time, "发生重大学生人身伤害事故，学校", "立即", "报告教育和其他有关行政部门"⟩
theorem rule_328fb01f80c8_19 (e : Evidence) :
    review check_328fb01f80c8_19 e = .complete ↔ fulfilled check_328fb01f80c8_19 e :=
  complete_iff check_328fb01f80c8_19 e
example : tests check_328fb01f80c8_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第二十一条（节选）　保险公司接到学生人身伤害事故的通知后，应当及时指派专人参与事故调查处理，
及时办理
-/
def check_328fb01f80c8_21 : Rule := ⟨.time, "保险公司接到学生人身伤害事故的通知后，", "及时", "指派专人参与事故调查处理"⟩
theorem rule_328fb01f80c8_21 (e : Evidence) :
    review check_328fb01f80c8_21 e = .complete ↔ fulfilled check_328fb01f80c8_21 e :=
  complete_iff check_328fb01f80c8_21 e
example : tests check_328fb01f80c8_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第三十八条（节选）　市、县住房和城乡建设管理部门应当会同同级财政部门建立健全专项维修资金的使用、管理和监督制度。
会同办理
-/
def check_07db8bafcc31_38 : Rule := ⟨.joint, "市、县住房和城乡建设管理部门", "会同同级财政部门", "建立健全专项维修资金的使用、管理和监督制度"⟩
theorem rule_07db8bafcc31_38 (e : Evidence) :
    review check_07db8bafcc31_38 e = .complete ↔ fulfilled check_07db8bafcc31_38 e :=
  complete_iff check_07db8bafcc31_38 e
example : tests check_07db8bafcc31_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第二十条（节选）　因见义勇为行为引起诉讼或者纠纷的，见义勇为人员或其亲属请求法律援助的，法律援助机构应当免费提供法律服务。
免费办理
-/
def check_9043f43d9c55_20 : Rule := ⟨.free, "因见义勇为行为引起诉讼或者纠纷的，见义勇为人员或其亲属请求法律援助的，法律援助机构", "免费", "提供法律服务"⟩
theorem rule_9043f43d9c55_20 (e : Evidence) :
    review check_9043f43d9c55_20 e = .complete ↔ fulfilled check_9043f43d9c55_20 e :=
  complete_iff check_9043f43d9c55_20 e
example : tests check_9043f43d9c55_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第十六条（节选）　活动结束后，应当及时清理场地，
及时办理
-/
def check_418d09fd4e43_16 : Rule := ⟨.time, "活动结束后，", "及时", "清理场地"⟩
theorem rule_418d09fd4e43_16 (e : Evidence) :
    review check_418d09fd4e43_16 e = .complete ↔ fulfilled check_418d09fd4e43_16 e :=
  complete_iff check_418d09fd4e43_16 e
example : tests check_418d09fd4e43_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb247a151a6c
原文节选
第二十条（节选）　犬只伤害他人的，养犬人应当立即将受害人送至医疗机构诊治，
立即办理
-/
def check_78121957ff9c_20 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将受害人送至医疗机构诊治"⟩
theorem rule_78121957ff9c_20 (e : Evidence) :
    review check_78121957ff9c_20 e = .complete ↔ fulfilled check_78121957ff9c_20 e :=
  complete_iff check_78121957ff9c_20 e
example : tests check_78121957ff9c_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a77542eb8
原文节选
第十五条（节选）　因自然灾害、突发事故等特殊原因影响正常供水时，公用事业行政主管部门、供水企业应当及时通知用户，
及时办理
-/
def check_62594e7cd1ca_15 : Rule := ⟨.time, "因自然灾害、突发事故等特殊原因影响正常供水时，公用事业行政主管部门、供水企业", "及时", "通知用户"⟩
theorem rule_62594e7cd1ca_15 (e : Evidence) :
    review check_62594e7cd1ca_15 e = .complete ↔ fulfilled check_62594e7cd1ca_15 e :=
  complete_iff check_62594e7cd1ca_15 e
example : tests check_62594e7cd1ca_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第十一条（节选）　保障性住房的地段、户型、面积、价格、交付期限以及供给对象等信息应当及时向社会公布。
及时办理
-/
def check_9e2aeb89dcff_11 : Rule := ⟨.time, "保障性住房的地段、户型、面积、价格、交付期限以及供给对象等信息", "及时", "向社会公布"⟩
theorem rule_9e2aeb89dcff_11 (e : Evidence) :
    review check_9e2aeb89dcff_11 e = .complete ↔ fulfilled check_9e2aeb89dcff_11 e :=
  complete_iff check_9e2aeb89dcff_11 e
example : tests check_9e2aeb89dcff_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第十七条（节选）　市价格行政主管部门应当会同市房地产部门制定房屋租金标准和销售价格，
会同办理
-/
def check_9e2aeb89dcff_17 : Rule := ⟨.joint, "市价格行政主管部门", "会同市房地产部门", "制定房屋租金标准和销售价格"⟩
theorem rule_9e2aeb89dcff_17 (e : Evidence) :
    review check_9e2aeb89dcff_17 e = .complete ↔ fulfilled check_9e2aeb89dcff_17 e :=
  complete_iff check_9e2aeb89dcff_17 e
example : tests check_9e2aeb89dcff_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第四十五条（节选）　公共厕所应当定期清掏、消毒，
周期办理
-/
def check_8c9f6a70c9f2_45 : Rule := ⟨.period, "公共厕所", "定期", "清掏、消毒"⟩
theorem rule_8c9f6a70c9f2_45 (e : Evidence) :
    review check_8c9f6a70c9f2_45 e = .complete ↔ fulfilled check_8c9f6a70c9f2_45 e :=
  complete_iff check_8c9f6a70c9f2_45 e
example : tests check_8c9f6a70c9f2_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第二十七条（节选）　市城市建设档案管理机构应当免费提供查阅城市建设档案，
免费办理
-/
def check_55060b2510ec_27 : Rule := ⟨.free, "市城市建设档案管理机构", "免费", "提供查阅城市建设档案"⟩
theorem rule_55060b2510ec_27 (e : Evidence) :
    review check_55060b2510ec_27 e = .complete ↔ fulfilled check_55060b2510ec_27 e :=
  complete_iff check_55060b2510ec_27 e
example : tests check_55060b2510ec_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第十条（节选）　移送案件的处理情况或者结果，应当及时告知移送部门。
及时办理
-/
def check_d5683fd7101c_10 : Rule := ⟨.time, "移送案件的处理情况或者结果，", "及时", "告知移送部门"⟩
theorem rule_d5683fd7101c_10 (e : Evidence) :
    review check_d5683fd7101c_10 e = .complete ↔ fulfilled check_d5683fd7101c_10 e :=
  complete_iff check_d5683fd7101c_10 e
example : tests check_d5683fd7101c_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第二十六条（节选）　发生重大供热事故时，供热行政主管部门、供热企业应当立即启动应急预案，
立即办理
-/
def check_3915041743a0_26 : Rule := ⟨.time, "发生重大供热事故时，供热行政主管部门、供热企业", "立即", "启动应急预案"⟩
theorem rule_3915041743a0_26 (e : Evidence) :
    review check_3915041743a0_26 e = .complete ↔ fulfilled check_3915041743a0_26 e :=
  complete_iff check_3915041743a0_26 e
example : tests check_3915041743a0_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第二十七条（节选）　供热企业在供热设施抢修过程中，确需挖掘道路、移动管线、迁移林木的，应当及时报告相关部门和单位，
及时办理
-/
def check_3915041743a0_27 : Rule := ⟨.time, "供热企业在供热设施抢修过程中，确需挖掘道路、移动管线、迁移林木的，", "及时", "报告相关部门和单位"⟩
theorem rule_3915041743a0_27 (e : Evidence) :
    review check_3915041743a0_27 e = .complete ↔ fulfilled check_3915041743a0_27 e :=
  complete_iff check_3915041743a0_27 e
example : tests check_3915041743a0_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市寿州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855b0433151e
原文节选
第十五条（节选）　寿县人民政府文物、住建、林业等部门应当定期普查历史文化资源，
周期办理
-/
def check_946d9b13395d_15 : Rule := ⟨.period, "寿县人民政府文物、住建、林业等部门", "定期", "普查历史文化资源"⟩
theorem rule_946d9b13395d_15 (e : Evidence) :
    review check_946d9b13395d_15 e = .complete ↔ fulfilled check_946d9b13395d_15 e :=
  complete_iff check_946d9b13395d_15 e
example : tests check_946d9b13395d_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第二十一条（节选）　因交通事故损坏市政设施的，负责处理交通事故的公安机关交通管理部门应当及时通知管理者或者所有人；
及时办理
-/
def check_060a05c4725d_21 : Rule := ⟨.time, "因交通事故损坏市政设施的，负责处理交通事故的公安机关交通管理部门", "及时", "通知管理者或者所有人"⟩
theorem rule_060a05c4725d_21 (e : Evidence) :
    review check_060a05c4725d_21 e = .complete ↔ fulfilled check_060a05c4725d_21 e :=
  complete_iff check_060a05c4725d_21 e
example : tests check_060a05c4725d_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第二十三条（节选）　出现破损、移位或者丢失时，产权单位应当及时修复、正位或者补缺，
及时办理
-/
def check_060a05c4725d_23 : Rule := ⟨.time, "出现破损、移位或者丢失时，产权单位", "及时", "修复、正位或者补缺"⟩
theorem rule_060a05c4725d_23 (e : Evidence) :
    review check_060a05c4725d_23 e = .complete ↔ fulfilled check_060a05c4725d_23 e :=
  complete_iff check_060a05c4725d_23 e
example : tests check_060a05c4725d_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612843e7f30362
原文节选
第三十三条（节选）　承担安排退役士兵工作任务的单位应当按时完成所在地人民政府下达的安排退役士兵工作任务，
按时办理
-/
def check_1733519e77a0_33 : Rule := ⟨.time, "承担安排退役士兵工作任务的单位", "按时", "完成所在地人民政府下达的安排退役士兵工作任务"⟩
theorem rule_1733519e77a0_33 (e : Evidence) :
    review check_1733519e77a0_33 e = .complete ↔ fulfilled check_1733519e77a0_33 e :=
  complete_iff check_1733519e77a0_33 e
example : tests check_1733519e77a0_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第三十条（节选）　市和县、区精神文明建设工作机构应当会同有关部门建立不文明行为记录平台，
会同办理
-/
def check_8331c10064b1_30 : Rule := ⟨.joint, "市和县、区精神文明建设工作机构", "会同有关部门", "建立不文明行为记录平台"⟩
theorem rule_8331c10064b1_30 (e : Evidence) :
    review check_8331c10064b1_30 e = .complete ↔ fulfilled check_8331c10064b1_30 e :=
  complete_iff check_8331c10064b1_30 e
example : tests check_8331c10064b1_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d8b5a5e5e26
原文节选
第八条（节选）　市生态环境和其他相关行政管理部门应当及时将各类标准和相关规定向社会公布。
及时办理
-/
def check_f7d4b1485ddf_8 : Rule := ⟨.time, "市生态环境和其他相关行政管理部门", "及时", "将各类标准和相关规定向社会公布"⟩
theorem rule_f7d4b1485ddf_8 (e : Evidence) :
    review check_f7d4b1485ddf_8 e = .complete ↔ fulfilled check_f7d4b1485ddf_8 e :=
  complete_iff check_f7d4b1485ddf_8 e
example : tests check_f7d4b1485ddf_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0b2fa5688d
原文节选
第十九条（节选）　因排污而损坏水工程设施，排污单位应当及时采取处理措施，
及时办理
-/
def check_7faa80535d7c_19 : Rule := ⟨.time, "因排污而损坏水工程设施，排污单位", "及时", "采取处理措施"⟩
theorem rule_7faa80535d7c_19 (e : Evidence) :
    review check_7faa80535d7c_19 e = .complete ↔ fulfilled check_7faa80535d7c_19 e :=
  complete_iff check_7faa80535d7c_19 e
example : tests check_7faa80535d7c_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e700105d47c38
原文节选
第二十条（节选）　建筑物外立面带电使用的广告牌的所有人、管理人或者使用人应当定期对广告牌开展检查，
周期办理
-/
def check_27fbc8545fb0_20 : Rule := ⟨.period, "建筑物外立面带电使用的广告牌的所有人、管理人或者使用人", "定期", "对广告牌开展检查"⟩
theorem rule_27fbc8545fb0_20 (e : Evidence) :
    review check_27fbc8545fb0_20 e = .complete ↔ fulfilled check_27fbc8545fb0_20 e :=
  complete_iff check_27fbc8545fb0_20 e
example : tests check_27fbc8545fb0_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市淮南牛肉汤产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c454f16c35079
原文节选
第三十九条（节选）　文化和旅游部门应当按照有关规定定期认定淮南牛肉汤制作技艺代表性传承人。
依指定依据办理
-/
def check_ee3e9f77467a_39 : Rule := ⟨.basis, "文化和旅游部门", "按照有关规定", "定期认定淮南牛肉汤制作技艺代表性传承人"⟩
theorem rule_ee3e9f77467a_39 (e : Evidence) :
    review check_ee3e9f77467a_39 e = .complete ↔ fulfilled check_ee3e9f77467a_39 e :=
  complete_iff check_ee3e9f77467a_39 e
example : tests check_ee3e9f77467a_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第二十条（节选）　电梯发生困人事故时，使用单位应当立即启动事故应急预案，
立即办理
-/
def check_36bb9d6bc32e_20 : Rule := ⟨.time, "电梯发生困人事故时，使用单位", "立即", "启动事故应急预案"⟩
theorem rule_36bb9d6bc32e_20 (e : Evidence) :
    review check_36bb9d6bc32e_20 e = .complete ↔ fulfilled check_36bb9d6bc32e_20 e :=
  complete_iff check_36bb9d6bc32e_20 e
example : tests check_36bb9d6bc32e_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第六条（节选）　新闻出版、广播电视、网络媒体等单位应当无偿发布交通安全公益广告、交通管理信息以及影响道路交通安全的灾害性天气预警信息。
无偿办理
-/
def check_1310f342a142_6 : Rule := ⟨.free, "新闻出版、广播电视、网络媒体等单位", "无偿", "发布交通安全公益广告、交通管理信息以及影响道路交通安全的灾害性天气预警信息"⟩
theorem rule_1310f342a142_6 (e : Evidence) :
    review check_1310f342a142_6 e = .complete ↔ fulfilled check_1310f342a142_6 e :=
  complete_iff check_1310f342a142_6 e
example : tests check_1310f342a142_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第四十九条（节选）　道路交通事故仅造成财产损失、未造成人员伤亡，各方当事人对事故事实及成因无争议的，应当立即撤离现场再自行协商处理。
立即办理
-/
def check_1310f342a142_49 : Rule := ⟨.time, "道路交通事故仅造成财产损失、未造成人员伤亡，各方当事人对事故事实及成因无争议的，", "立即", "撤离现场再自行协商处理"⟩
theorem rule_1310f342a142_49 (e : Evidence) :
    review check_1310f342a142_49 e = .complete ↔ fulfilled check_1310f342a142_49 e :=
  complete_iff check_1310f342a142_49 e
example : tests check_1310f342a142_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
