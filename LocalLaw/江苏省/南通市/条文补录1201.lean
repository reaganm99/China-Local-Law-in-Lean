import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第六十条（节选）　落实行政行为自我纠正制度，行政机关发现行政行为确有错误的，应当及时自行纠正，
及时办理
-/
def check_2def7840c361_60 : Rule := ⟨.time, "落实行政行为自我纠正制度，行政机关发现行政行为确有错误的，", "及时", "自行纠正"⟩
theorem rule_2def7840c361_60 (e : Evidence) :
    review check_2def7840c361_60 e = .complete ↔ fulfilled check_2def7840c361_60 e :=
  complete_iff check_2def7840c361_60 e
example : tests check_2def7840c361_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第六十六条（节选）　市、县（市、区）人民政府应当定期向同级人民代表大会常务委员会报告优化营商环境工作。
周期办理
-/
def check_2def7840c361_66 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "向同级人民代表大会常务委员会报告优化营商环境工作"⟩
theorem rule_2def7840c361_66 (e : Evidence) :
    review check_2def7840c361_66 e = .complete ↔ fulfilled check_2def7840c361_66 e :=
  complete_iff check_2def7840c361_66 e
example : tests check_2def7840c361_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185850e05c411a9
原文节选
第十八条（节选）　业主委员会在任期届满三个月前，应当书面告知街道办事处（镇人民政府）和居（村）民委员会。
书面方式
-/
def check_2af68e9d832a_18 : Rule := ⟨.written, "业主委员会在任期届满三个月前，", "书面", "告知街道办事处（镇人民政府）和居（村）民委员会"⟩
theorem rule_2af68e9d832a_18 (e : Evidence) :
    review check_2af68e9d832a_18 e = .complete ↔ fulfilled check_2af68e9d832a_18 e :=
  complete_iff check_2af68e9d832a_18 e
example : tests check_2af68e9d832a_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第十一条（节选）　旅游主管部门应当会同民政、自然资源和规划、生态环境、住房和城乡建设、农业农村、退役军人事务等部门对旅游资源进行普查、评估，
会同办理
-/
def check_b5ae21e98051_11 : Rule := ⟨.joint, "旅游主管部门", "会同民政、自然资源和规划、生态环境、住房和城乡建设、农业农村、退役军人事务等部门", "对旅游资源进行普查、评估"⟩
theorem rule_b5ae21e98051_11 (e : Evidence) :
    review check_b5ae21e98051_11 e = .complete ↔ fulfilled check_b5ae21e98051_11 e :=
  complete_iff check_b5ae21e98051_11 e
example : tests check_b5ae21e98051_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第十二条（节选）　市、县级人民政府应当按照有关规定定期编制文旅产业投资项目目录，
依指定依据办理
-/
def check_b5ae21e98051_12 : Rule := ⟨.basis, "市、县级人民政府", "按照有关规定", "定期编制文旅产业投资项目目录"⟩
theorem rule_b5ae21e98051_12 (e : Evidence) :
    review check_b5ae21e98051_12 e = .complete ↔ fulfilled check_b5ae21e98051_12 e :=
  complete_iff check_b5ae21e98051_12 e
example : tests check_b5ae21e98051_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86a32624939
原文节选
第二十九条（节选）　教育主管部门应当会同有关部门制定中小学生研学旅游的相关政策。
会同办理
-/
def check_b5ae21e98051_29 : Rule := ⟨.joint, "教育主管部门", "会同有关部门", "制定中小学生研学旅游的相关政策"⟩
theorem rule_b5ae21e98051_29 (e : Evidence) :
    review check_b5ae21e98051_29 e = .complete ↔ fulfilled check_b5ae21e98051_29 e :=
  complete_iff check_b5ae21e98051_29 e
example : tests check_b5ae21e98051_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ac217b1670c
原文节选
第四十一条（节选）　市、县级人民政府民政部门应当会同教育、人力资源社会保障、卫生健康、医疗保障等部门建立健全养老服务人才培养、使用、评价和激励机制。
会同办理
-/
def check_0b0128ef2a8e_41 : Rule := ⟨.joint, "市、县级人民政府民政部门", "会同教育、人力资源社会保障、卫生健康、医疗保障等部门", "建立健全养老服务人才培养、使用、评价和激励机制"⟩
theorem rule_0b0128ef2a8e_41 (e : Evidence) :
    review check_0b0128ef2a8e_41 e = .complete ↔ fulfilled check_0b0128ef2a8e_41 e :=
  complete_iff check_0b0128ef2a8e_41 e
example : tests check_0b0128ef2a8e_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第六十八条（节选）　地方性法规施行后上位法制定、修改或者废止的，法规规定的市有关主管机关应当及时提出是否修改或者废止地方性法规的意见和建议。
及时办理
-/
def check_87603b381bc0_68 : Rule := ⟨.time, "地方性法规施行后上位法制定、修改或者废止的，法规规定的市有关主管机关", "及时", "提出是否修改或者废止地方性法规的意见和建议"⟩
theorem rule_87603b381bc0_68 (e : Evidence) :
    review check_87603b381bc0_68 e = .complete ↔ fulfilled check_87603b381bc0_68 e :=
  complete_iff check_87603b381bc0_68 e
example : tests check_87603b381bc0_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第四条（节选）　市人民政府应当按照有关规定制定建筑垃圾分类处理制度、分类方案和收运体系规范，
依指定依据办理
-/
def check_3024b1473153_4 : Rule := ⟨.basis, "市人民政府", "按照有关规定", "制定建筑垃圾分类处理制度、分类方案和收运体系规范"⟩
theorem rule_3024b1473153_4 (e : Evidence) :
    review check_3024b1473153_4 e = .complete ↔ fulfilled check_3024b1473153_4 e :=
  complete_iff check_3024b1473153_4 e
example : tests check_3024b1473153_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a21adc37ccb
原文节选
第三十六条（节选）　发生突发事件后，应当立即采取措施控制事态发展，
立即办理
-/
def check_3024b1473153_36 : Rule := ⟨.time, "发生突发事件后，", "立即", "采取措施控制事态发展"⟩
theorem rule_3024b1473153_36 (e : Evidence) :
    review check_3024b1473153_36 e = .complete ↔ fulfilled check_3024b1473153_36 e :=
  complete_iff check_3024b1473153_36 e
example : tests check_3024b1473153_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第十三条（节选）　对表现突出的无偿献血者和自愿捐献者，市、县（市、区）人民政府、卫生健康主管部门、红十字会应当按照有关规定给予表扬、奖励。
依指定依据办理
-/
def check_1aff33edb91e_13 : Rule := ⟨.basis, "对表现突出的无偿献血者和自愿捐献者，市、县（市、区）人民政府、卫生健康主管部门、红十字会", "按照有关规定", "给予表扬、奖励"⟩
theorem rule_1aff33edb91e_13 (e : Evidence) :
    review check_1aff33edb91e_13 e = .complete ↔ fulfilled check_1aff33edb91e_13 e :=
  complete_iff check_1aff33edb91e_13 e
example : tests check_1aff33edb91e_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第二十三条（节选）　市精神文明建设指导委员会工作机构应当定期对重点治理工作进行评估，
周期办理
-/
def check_1aff33edb91e_23 : Rule := ⟨.period, "市精神文明建设指导委员会工作机构", "定期", "对重点治理工作进行评估"⟩
theorem rule_1aff33edb91e_23 (e : Evidence) :
    review check_1aff33edb91e_23 e = .complete ↔ fulfilled check_1aff33edb91e_23 e :=
  complete_iff check_1aff33edb91e_23 e
example : tests check_1aff33edb91e_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第四十六条（节选）　对违反停车管理法律、法规的行为，应当及时采取合理措施制止、向有关部门报告并协助处理。
及时办理
-/
def check_ce0b4a0c23b1_46 : Rule := ⟨.time, "对违反停车管理法律、法规的行为，", "及时", "采取合理措施制止、向有关部门报告并协助处理"⟩
theorem rule_ce0b4a0c23b1_46 (e : Evidence) :
    review check_ce0b4a0c23b1_46 e = .complete ↔ fulfilled check_ce0b4a0c23b1_46 e :=
  complete_iff check_ce0b4a0c23b1_46 e
example : tests check_ce0b4a0c23b1_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第二十六条（节选）　大型发电厂、民用机场、主要港口、生产储存易燃易爆危险品的大型企业、储备可燃重要物资的大型仓库基地、被列为全国重点文物保护单位的古建筑群等单位，应当按照国家和省有关规定建立单位专职消防队。
依指定依据办理
-/
def check_499aab650e6e_26 : Rule := ⟨.basis, "大型发电厂、民用机场、主要港口、生产储存易燃易爆危险品的大型企业、储备可燃重要物资的大型仓库基地、被列为全国重点文物保护单位的古建筑群等单位，", "按照国家和省有关规定", "建立单位专职消防队"⟩
theorem rule_499aab650e6e_26 (e : Evidence) :
    review check_499aab650e6e_26 e = .complete ↔ fulfilled check_499aab650e6e_26 e :=
  complete_iff check_499aab650e6e_26 e
example : tests check_499aab650e6e_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第二十条（节选）　经确认的风景名胜资源应当按照风景区规划和有关规定进行保护和利用。
依指定依据办理
-/
def check_a3db6795d574_20 : Rule := ⟨.basis, "经确认的风景名胜资源", "按照风景区规划和有关规定", "进行保护和利用"⟩
theorem rule_a3db6795d574_20 (e : Evidence) :
    review check_a3db6795d574_20 e = .complete ↔ fulfilled check_a3db6795d574_20 e :=
  complete_iff check_a3db6795d574_20 e
example : tests check_a3db6795d574_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市濠河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d018193897dac1e02
原文节选
第二十四条（节选）　依据规划，风景区建设确需利用水体、水面的，风景区管理机构应当会同有关部门组织听证、论证，
会同办理
-/
def check_a3db6795d574_24 : Rule := ⟨.joint, "依据规划，风景区建设确需利用水体、水面的，风景区管理机构", "会同有关部门", "组织听证、论证"⟩
theorem rule_a3db6795d574_24 (e : Evidence) :
    review check_a3db6795d574_24 e = .complete ↔ fulfilled check_a3db6795d574_24 e :=
  complete_iff check_a3db6795d574_24 e
example : tests check_a3db6795d574_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0841013fa05ac
原文节选
第十条（节选）　畜禽养殖专业户、畜禽散养户应当及时对畜禽粪便、污水、尸体等废弃物进行收集、贮存、清运、无害化处理和资源化利用，
及时办理
-/
def check_e4888f7058ec_10 : Rule := ⟨.time, "畜禽养殖专业户、畜禽散养户", "及时", "对畜禽粪便、污水、尸体等废弃物进行收集、贮存、清运、无害化处理和资源化利用"⟩
theorem rule_e4888f7058ec_10 (e : Evidence) :
    review check_e4888f7058ec_10 e = .complete ↔ fulfilled check_e4888f7058ec_10 e :=
  complete_iff check_e4888f7058ec_10 e
example : tests check_e4888f7058ec_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第四十五条（节选）　市、县（市、区）人民政府应当会同司法机关加强知识产权保护，
会同办理
-/
def check_84f95c50e780_45 : Rule := ⟨.joint, "市、县（市、区）人民政府", "会同司法机关", "加强知识产权保护"⟩
theorem rule_84f95c50e780_45 (e : Evidence) :
    review check_84f95c50e780_45 e = .complete ↔ fulfilled check_84f95c50e780_45 e :=
  complete_iff check_84f95c50e780_45 e
example : tests check_84f95c50e780_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4257b173c47
原文节选
第五十二条（节选）　市、县（市、区）科技行政主管部门应当会同相关部门加强科技活动全流程的诚信管理，
会同办理
-/
def check_84f95c50e780_52 : Rule := ⟨.joint, "市、县（市、区）科技行政主管部门", "会同相关部门", "加强科技活动全流程的诚信管理"⟩
theorem rule_84f95c50e780_52 (e : Evidence) :
    review check_84f95c50e780_52 e = .complete ↔ fulfilled check_84f95c50e780_52 e :=
  complete_iff check_84f95c50e780_52 e
example : tests check_84f95c50e780_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市网络餐饮服务食品安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941ac6588463f8
原文节选
第十条（节选）　县级食品安全监督管理部门应当定期向第三方平台提供者推送餐饮服务经营者的相关信息和食品安全量化分级信息。
周期办理
-/
def check_c4a38278fade_10 : Rule := ⟨.period, "县级食品安全监督管理部门", "定期", "向第三方平台提供者推送餐饮服务经营者的相关信息和食品安全量化分级信息"⟩
theorem rule_c4a38278fade_10 (e : Evidence) :
    review check_c4a38278fade_10 e = .complete ↔ fulfilled check_c4a38278fade_10 e :=
  complete_iff check_c4a38278fade_10 e
example : tests check_c4a38278fade_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第十八条（节选）　轨道交通工程完工后，轨道交通经营单位应当及时做好施工造成的道路开挖、河道占用、管线和绿化迁移等的恢复工作，
及时办理
-/
def check_512384e65fdf_18 : Rule := ⟨.time, "轨道交通工程完工后，轨道交通经营单位", "及时", "做好施工造成的道路开挖、河道占用、管线和绿化迁移等的恢复工作"⟩
theorem rule_512384e65fdf_18 (e : Evidence) :
    review check_512384e65fdf_18 e = .complete ↔ fulfilled check_512384e65fdf_18 e :=
  complete_iff check_512384e65fdf_18 e
example : tests check_512384e65fdf_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第四十七条（节选）　轨道交通经营单位应当按照有关规定制定轨道交通建设、运营突发事件应急处置方案，
依指定依据办理
-/
def check_512384e65fdf_47 : Rule := ⟨.basis, "轨道交通经营单位", "按照有关规定", "制定轨道交通建设、运营突发事件应急处置方案"⟩
theorem rule_512384e65fdf_47 (e : Evidence) :
    review check_512384e65fdf_47 e = .complete ↔ fulfilled check_512384e65fdf_47 e :=
  complete_iff check_512384e65fdf_47 e
example : tests check_512384e65fdf_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第四十九条（节选）　轨道交通建设、运营发生突发事件的，轨道交通经营单位应当立即启动应急预案，
立即办理
-/
def check_512384e65fdf_49 : Rule := ⟨.time, "轨道交通建设、运营发生突发事件的，轨道交通经营单位", "立即", "启动应急预案"⟩
theorem rule_512384e65fdf_49 (e : Evidence) :
    review check_512384e65fdf_49 e = .complete ↔ fulfilled check_512384e65fdf_49 e :=
  complete_iff check_512384e65fdf_49 e
example : tests check_512384e65fdf_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
