import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第十九条（节选）　经营者发现或者有事实证明其提供的商品存在缺陷，即使正确使用仍可能对消费者造成人身、财产损害的，应当立即停止出售该商品；
立即办理
-/
def check_4ba3cd5029e6_19 : Rule := ⟨.time, "经营者发现或者有事实证明其提供的商品存在缺陷，即使正确使用仍可能对消费者造成人身、财产损害的，", "立即", "停止出售该商品"⟩
theorem rule_4ba3cd5029e6_19 (e : Evidence) :
    review check_4ba3cd5029e6_19 e = .complete ↔ fulfilled check_4ba3cd5029e6_19 e :=
  complete_iff check_4ba3cd5029e6_19 e
example : tests check_4ba3cd5029e6_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第四十五条（节选）　地方各级人民政府及其行政管理部门应当及时将涉及消费者合法权益的信息告知消费者，
及时办理
-/
def check_4ba3cd5029e6_45 : Rule := ⟨.time, "地方各级人民政府及其行政管理部门", "及时", "将涉及消费者合法权益的信息告知消费者"⟩
theorem rule_4ba3cd5029e6_45 (e : Evidence) :
    review check_4ba3cd5029e6_45 e = .complete ↔ fulfilled check_4ba3cd5029e6_45 e :=
  complete_iff check_4ba3cd5029e6_45 e
example : tests check_4ba3cd5029e6_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第四十九条（节选）　人民法院、仲裁机构对受理的消费纠纷案件，应当及时审理、仲裁，
及时办理
-/
def check_4ba3cd5029e6_49 : Rule := ⟨.time, "人民法院、仲裁机构对受理的消费纠纷案件，", "及时", "审理、仲裁"⟩
theorem rule_4ba3cd5029e6_49 (e : Evidence) :
    review check_4ba3cd5029e6_49 e = .complete ↔ fulfilled check_4ba3cd5029e6_49 e :=
  complete_iff check_4ba3cd5029e6_49 e
example : tests check_4ba3cd5029e6_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第十七条（节选）　火灾高危单位应当按照国家规定参加火灾公众责任保险。
依指定依据办理
-/
def check_f0d06874fe7c_17 : Rule := ⟨.basis, "火灾高危单位", "按照国家规定", "参加火灾公众责任保险"⟩
theorem rule_f0d06874fe7c_17 (e : Evidence) :
    review check_f0d06874fe7c_17 e = .complete ↔ fulfilled check_f0d06874fe7c_17 e :=
  complete_iff check_f0d06874fe7c_17 e
example : tests check_f0d06874fe7c_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第三十二条（节选）　高层民用建筑的业主、使用人、受委托的物业服务人对发现的火灾隐患，应当立即采取措施予以整改；
立即办理
-/
def check_f0d06874fe7c_32 : Rule := ⟨.time, "高层民用建筑的业主、使用人、受委托的物业服务人对发现的火灾隐患，", "立即", "采取措施予以整改"⟩
theorem rule_f0d06874fe7c_32 (e : Evidence) :
    review check_f0d06874fe7c_32 e = .complete ↔ fulfilled check_f0d06874fe7c_32 e :=
  complete_iff check_f0d06874fe7c_32 e
example : tests check_f0d06874fe7c_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第四十三条（节选）　各类学校应当定期组织师生开展消防安全专题宣传教育和应急疏散演练，
周期办理
-/
def check_f0d06874fe7c_43 : Rule := ⟨.period, "各类学校", "定期", "组织师生开展消防安全专题宣传教育和应急疏散演练"⟩
theorem rule_f0d06874fe7c_43 (e : Evidence) :
    review check_f0d06874fe7c_43 e = .complete ↔ fulfilled check_f0d06874fe7c_43 e :=
  complete_iff check_f0d06874fe7c_43 e
example : tests check_f0d06874fe7c_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第五条（节选）　对检举、协助查处烟草专卖违法案件的有功单位或者个人，烟草专卖行政主管部门应当依照有关规定给予奖励。
依指定依据办理
-/
def check_faf0861f09f6_5 : Rule := ⟨.basis, "对检举、协助查处烟草专卖违法案件的有功单位或者个人，烟草专卖行政主管部门", "依照有关规定", "给予奖励"⟩
theorem rule_faf0861f09f6_5 (e : Evidence) :
    review check_faf0861f09f6_5 e = .complete ↔ fulfilled check_faf0861f09f6_5 e :=
  complete_iff check_faf0861f09f6_5 e
example : tests check_faf0861f09f6_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第二十三条（节选）　燃气经营许可证有效期限为五年，许可证有效期届满三十日前，燃气经营企业应当按照相关规定向燃气管理部门申请延续燃气经营许可。
依指定依据办理
-/
def check_ce5c5d4d2554_23 : Rule := ⟨.basis, "燃气经营许可证有效期限为五年，许可证有效期届满三十日前，燃气经营企业", "按照相关规定", "向燃气管理部门申请延续燃气经营许可"⟩
theorem rule_ce5c5d4d2554_23 (e : Evidence) :
    review check_ce5c5d4d2554_23 e = .complete ↔ fulfilled check_ce5c5d4d2554_23 e :=
  complete_iff check_ce5c5d4d2554_23 e
example : tests check_ce5c5d4d2554_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第三十五条（节选）　瓶装燃气企业应当如实记录燃气用户基本信息、使用气瓶的数量、定期检验情况、报废期限和报废气瓶处理等情况。
如实提供
-/
def check_ce5c5d4d2554_35 : Rule := ⟨.truthful, "瓶装燃气企业", "如实", "记录燃气用户基本信息、使用气瓶的数量、定期检验情况、报废期限和报废气瓶处理等情况"⟩
theorem rule_ce5c5d4d2554_35 (e : Evidence) :
    review check_ce5c5d4d2554_35 e = .complete ↔ fulfilled check_ce5c5d4d2554_35 e :=
  complete_iff check_ce5c5d4d2554_35 e
example : tests check_ce5c5d4d2554_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第五十一条（节选）　因施工不当造成燃气设施损坏的，建设单位和施工单位应当立即采取应急措施，
立即办理
-/
def check_ce5c5d4d2554_51 : Rule := ⟨.time, "因施工不当造成燃气设施损坏的，建设单位和施工单位", "立即", "采取应急措施"⟩
theorem rule_ce5c5d4d2554_51 (e : Evidence) :
    review check_ce5c5d4d2554_51 e = .complete ↔ fulfilled check_ce5c5d4d2554_51 e :=
  complete_iff check_ce5c5d4d2554_51 e
example : tests check_ce5c5d4d2554_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第五十六条（节选）　检查中发现违法行为属于其他部门管辖的，应当及时通报有关部门，
及时办理
-/
def check_ce5c5d4d2554_56 : Rule := ⟨.time, "检查中发现违法行为属于其他部门管辖的，", "及时", "通报有关部门"⟩
theorem rule_ce5c5d4d2554_56 (e : Evidence) :
    review check_ce5c5d4d2554_56 e = .complete ↔ fulfilled check_ce5c5d4d2554_56 e :=
  complete_iff check_ce5c5d4d2554_56 e
example : tests check_ce5c5d4d2554_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第六十二条（节选）　发生燃气安全事故后，燃气企业应当立即启动企业燃气安全事故应急预案，
立即办理
-/
def check_ce5c5d4d2554_62 : Rule := ⟨.time, "发生燃气安全事故后，燃气企业", "立即", "启动企业燃气安全事故应急预案"⟩
theorem rule_ce5c5d4d2554_62 (e : Evidence) :
    review check_ce5c5d4d2554_62 e = .complete ↔ fulfilled check_ce5c5d4d2554_62 e :=
  complete_iff check_ce5c5d4d2554_62 e
example : tests check_ce5c5d4d2554_62 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第十五条（节选）　县级以上地方人民政府卫生健康主管部门应当会同有关部门建立健康信息监测机制，
会同办理
-/
def check_8e0aa98900ac_15 : Rule := ⟨.joint, "县级以上地方人民政府卫生健康主管部门", "会同有关部门", "建立健康信息监测机制"⟩
theorem rule_8e0aa98900ac_15 (e : Evidence) :
    review check_8e0aa98900ac_15 e = .complete ↔ fulfilled check_8e0aa98900ac_15 e :=
  complete_iff check_8e0aa98900ac_15 e
example : tests check_8e0aa98900ac_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第二十三条（节选）　省人民政府卫生健康主管部门、疾病预防控制主管部门应当定期组织开展居民营养与健康状况监测，
周期办理
-/
def check_8e0aa98900ac_23 : Rule := ⟨.period, "省人民政府卫生健康主管部门、疾病预防控制主管部门", "定期", "组织开展居民营养与健康状况监测"⟩
theorem rule_8e0aa98900ac_23 (e : Evidence) :
    review check_8e0aa98900ac_23 e = .complete ↔ fulfilled check_8e0aa98900ac_23 e :=
  complete_iff check_8e0aa98900ac_23 e
example : tests check_8e0aa98900ac_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第六十七条（节选）　物业服务区域内发生安全事故或者其他紧急情况时，物业服务人应当及时采取应急措施，
及时办理
-/
def check_c3961b007c34_67 : Rule := ⟨.time, "物业服务区域内发生安全事故或者其他紧急情况时，物业服务人", "及时", "采取应急措施"⟩
theorem rule_c3961b007c34_67 (e : Evidence) :
    review check_c3961b007c34_67 e = .complete ↔ fulfilled check_c3961b007c34_67 e :=
  complete_iff check_c3961b007c34_67 e
example : tests check_c3961b007c34_67 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第八十三条（节选）　街道办事处（乡镇人民政府）应当每年开展一次对共有资金使用和收支情况的检查，
逐年办理
-/
def check_c3961b007c34_83 : Rule := ⟨.period, "街道办事处（乡镇人民政府）", "每年", "开展一次对共有资金使用和收支情况的检查"⟩
theorem rule_c3961b007c34_83 (e : Evidence) :
    review check_c3961b007c34_83 e = .complete ↔ fulfilled check_c3961b007c34_83 e :=
  complete_iff check_c3961b007c34_83 e
example : tests check_c3961b007c34_83 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第二十四条（节选）　省人民政府应当定期对下级人民政府执行环境保护法律法规、贯彻落实生态文明建设和环境保护决策部署、解决突出环境问题、落实环境保护职责等情况进行督察。
周期办理
-/
def check_e344322d1fe5_24 : Rule := ⟨.period, "省人民政府", "定期", "对下级人民政府执行环境保护法律法规、贯彻落实生态文明建设和环境保护决策部署、解决突出环境问题、落实环境保护职责等情况进行督察"⟩
theorem rule_e344322d1fe5_24 (e : Evidence) :
    review check_e344322d1fe5_24 e = .complete ↔ fulfilled check_e344322d1fe5_24 e :=
  complete_iff check_e344322d1fe5_24 e
example : tests check_e344322d1fe5_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第二十八条（节选）　对重大环境事件的发生和处理情况应当及时向本级人民代表大会常务委员会报告，
及时办理
-/
def check_e344322d1fe5_28 : Rule := ⟨.time, "对重大环境事件的发生和处理情况", "及时", "向本级人民代表大会常务委员会报告"⟩
theorem rule_e344322d1fe5_28 (e : Evidence) :
    review check_e344322d1fe5_28 e = .complete ↔ fulfilled check_e344322d1fe5_28 e :=
  complete_iff check_e344322d1fe5_28 e
example : tests check_e344322d1fe5_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3ebe43a4
原文节选
第三十八条（节选）　企业事业单位造成或者可能造成突发环境事件时，应当立即启动突发环境事件应急预案，
立即办理
-/
def check_e344322d1fe5_38 : Rule := ⟨.time, "企业事业单位造成或者可能造成突发环境事件时，", "立即", "启动突发环境事件应急预案"⟩
theorem rule_e344322d1fe5_38 (e : Evidence) :
    review check_e344322d1fe5_38 e = .complete ↔ fulfilled check_e344322d1fe5_38 e :=
  complete_iff check_e344322d1fe5_38 e
example : tests check_e344322d1fe5_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第十三条（节选）　电信业务经营者新建、改建、扩建电信管道、移动通信基站、杆路、铁塔、室内分布系统等电信设施应当按照国家有关规定实行统一建设或者联合建设。
依指定依据办理
-/
def check_6a83c535926b_13 : Rule := ⟨.basis, "电信业务经营者新建、改建、扩建电信管道、移动通信基站、杆路、铁塔、室内分布系统等电信设施", "按照国家有关规定", "实行统一建设或者联合建设"⟩
theorem rule_6a83c535926b_13 (e : Evidence) :
    review check_6a83c535926b_13 e = .complete ↔ fulfilled check_6a83c535926b_13 e :=
  complete_iff check_6a83c535926b_13 e
example : tests check_6a83c535926b_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第二十四条（节选）　造成电力设施损坏的单位或者个人，应当及时通知电力设施产权人、管理人，
及时办理
-/
def check_3d0f2a230e2c_24 : Rule := ⟨.time, "造成电力设施损坏的单位或者个人，", "及时", "通知电力设施产权人、管理人"⟩
theorem rule_3d0f2a230e2c_24 (e : Evidence) :
    review check_3d0f2a230e2c_24 e = .complete ↔ fulfilled check_3d0f2a230e2c_24 e :=
  complete_iff check_3d0f2a230e2c_24 e
example : tests check_3d0f2a230e2c_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第三十七条（节选）　中止供电的原因消除后，供电人应当及时恢复供电。
及时办理
-/
def check_3d0f2a230e2c_37 : Rule := ⟨.time, "中止供电的原因消除后，供电人", "及时", "恢复供电"⟩
theorem rule_3d0f2a230e2c_37 (e : Evidence) :
    review check_3d0f2a230e2c_37 e = .complete ↔ fulfilled check_3d0f2a230e2c_37 e :=
  complete_iff check_3d0f2a230e2c_37 e
example : tests check_3d0f2a230e2c_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b0db3a83e40
原文节选
第七条（节选）　省盐业主管部门应当向社会公布本省食盐定点生产、批发企业名单。
社会公开
-/
def check_1e9cd5f54d14_7 : Rule := ⟨.publicNotice, "省盐业主管部门", "向社会", "公布本省食盐定点生产、批发企业名单"⟩
theorem rule_1e9cd5f54d14_7 (e : Evidence) :
    review check_1e9cd5f54d14_7 e = .complete ↔ fulfilled check_1e9cd5f54d14_7 e :=
  complete_iff check_1e9cd5f54d14_7 e
example : tests check_1e9cd5f54d14_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第三十四条（节选）　负责知识产权管理的部门应当定期发布知识产权保护典型案例。
周期办理
-/
def check_679f42f8e08b_34 : Rule := ⟨.period, "负责知识产权管理的部门", "定期", "发布知识产权保护典型案例"⟩
theorem rule_679f42f8e08b_34 (e : Evidence) :
    review check_679f42f8e08b_34 e = .complete ↔ fulfilled check_679f42f8e08b_34 e :=
  complete_iff check_679f42f8e08b_34 e
example : tests check_679f42f8e08b_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第四十八条（节选）　负责知识产权管理的部门应当会同行业主管部门指导专业市场开办者建立健全专业市场知识产权促进和保护、知识产权纠纷快速处理等机制。
会同办理
-/
def check_679f42f8e08b_48 : Rule := ⟨.joint, "负责知识产权管理的部门", "会同行业主管部门", "指导专业市场开办者建立健全专业市场知识产权促进和保护、知识产权纠纷快速处理等机制"⟩
theorem rule_679f42f8e08b_48 (e : Evidence) :
    review check_679f42f8e08b_48 e = .complete ↔ fulfilled check_679f42f8e08b_48 e :=
  complete_iff check_679f42f8e08b_48 e
example : tests check_679f42f8e08b_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第五十四条（节选）　对可能存在知识产权风险的重大产业规划以及利用财政性资金或者国有资本投资的重大经济科技项目，发展改革、经济和信息化、科技、商务等部门应当会同负责知识产权管理的部门按照国家和省有关规定组织或者引导相关单位开展知识产权分析评议，
会同办理
-/
def check_679f42f8e08b_54 : Rule := ⟨.joint, "对可能存在知识产权风险的重大产业规划以及利用财政性资金或者国有资本投资的重大经济科技项目，发展改革、经济和信息化、科技、商务等部门", "会同负责知识产权管理的部门", "按照国家和省有关规定组织或者引导相关单位开展知识产权分析评议"⟩
theorem rule_679f42f8e08b_54 (e : Evidence) :
    review check_679f42f8e08b_54 e = .complete ↔ fulfilled check_679f42f8e08b_54 e :=
  complete_iff check_679f42f8e08b_54 e
example : tests check_679f42f8e08b_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ed70d10c48bf
原文节选
第四十一条（节选）　乡镇人民政府、街道办事处收到通知后，应当立即对生活不能自理人员进行妥善安置，
立即办理
-/
def check_7458e3c7f8a3_41 : Rule := ⟨.time, "乡镇人民政府、街道办事处收到通知后，", "立即", "对生活不能自理人员进行妥善安置"⟩
theorem rule_7458e3c7f8a3_41 (e : Evidence) :
    review check_7458e3c7f8a3_41 e = .complete ↔ fulfilled check_7458e3c7f8a3_41 e :=
  complete_iff check_7458e3c7f8a3_41 e
example : tests check_7458e3c7f8a3_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第十一条（节选）　卫生、人口和计划生育行政主管部门应当每年组织医务人员开展医疗保健咨询等服务，
逐年办理
-/
def check_25cf2ed37aa3_11 : Rule := ⟨.period, "卫生、人口和计划生育行政主管部门", "每年", "组织医务人员开展医疗保健咨询等服务"⟩
theorem rule_25cf2ed37aa3_11 (e : Evidence) :
    review check_25cf2ed37aa3_11 e = .complete ↔ fulfilled check_25cf2ed37aa3_11 e :=
  complete_iff check_25cf2ed37aa3_11 e
example : tests check_25cf2ed37aa3_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第五十六条（节选）　县级以上地方人民政府和相关行业主管部门应当按照国家相关规定落实科研诚信建设相关要求，
依指定依据办理
-/
def check_f741a7a60715_56 : Rule := ⟨.basis, "县级以上地方人民政府和相关行业主管部门", "按照国家相关规定", "落实科研诚信建设相关要求"⟩
theorem rule_f741a7a60715_56 (e : Evidence) :
    review check_f741a7a60715_56 e = .complete ↔ fulfilled check_f741a7a60715_56 e :=
  complete_iff check_f741a7a60715_56 e
example : tests check_f741a7a60715_56 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656b05ccb80843
原文节选
第二十一条（节选）　任何单位和个人发现正在发生的老年人遭受家庭暴力行为，应当及时劝阻并向公安机关报案。
及时办理
-/
def check_8a406e4094cf_21 : Rule := ⟨.time, "任何单位和个人发现正在发生的老年人遭受家庭暴力行为，", "及时", "劝阻并向公安机关报案"⟩
theorem rule_8a406e4094cf_21 (e : Evidence) :
    review check_8a406e4094cf_21 e = .complete ↔ fulfilled check_8a406e4094cf_21 e :=
  complete_iff check_8a406e4094cf_21 e
example : tests check_8a406e4094cf_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第十二条（节选）　水源所在地的市、县级地方人民政府应当每年向本级人民代表大会或者其常务委员会报告本级人民政府饮用水水源保护区的保护情况。
逐年办理
-/
def check_e9444439b58a_12 : Rule := ⟨.period, "水源所在地的市、县级地方人民政府", "每年", "向本级人民代表大会或者其常务委员会报告本级人民政府饮用水水源保护区的保护情况"⟩
theorem rule_e9444439b58a_12 (e : Evidence) :
    review check_e9444439b58a_12 e = .complete ↔ fulfilled check_e9444439b58a_12 e :=
  complete_iff check_e9444439b58a_12 e
example : tests check_e9444439b58a_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第十五条（节选）　成都市、资阳市人民政府应当依照国家和省有关规定对本行政区域内调水工程划定水利工程管理范围，
依指定依据办理
-/
def check_e9444439b58a_15 : Rule := ⟨.basis, "成都市、资阳市人民政府", "依照国家和省有关规定", "对本行政区域内调水工程划定水利工程管理范围"⟩
theorem rule_e9444439b58a_15 (e : Evidence) :
    review check_e9444439b58a_15 e = .complete ↔ fulfilled check_e9444439b58a_15 e :=
  complete_iff check_e9444439b58a_15 e
example : tests check_e9444439b58a_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第二十三条（节选）　成都市、资阳市以及水源所在地的县（市、区）人民政府林业草原主管部门应当会同自然资源主管部门对划入永久基本农田的25度以上坡耕地，
会同办理
-/
def check_e9444439b58a_23 : Rule := ⟨.joint, "成都市、资阳市以及水源所在地的县（市、区）人民政府林业草原主管部门", "会同自然资源主管部门", "对划入永久基本农田的25度以上坡耕地"⟩
theorem rule_e9444439b58a_23 (e : Evidence) :
    review check_e9444439b58a_23 e = .complete ↔ fulfilled check_e9444439b58a_23 e :=
  complete_iff check_e9444439b58a_23 e
example : tests check_e9444439b58a_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第二十八条（节选）　风险源档案内的企业事业单位应当定期开展风险排查，
周期办理
-/
def check_e9444439b58a_28 : Rule := ⟨.period, "风险源档案内的企业事业单位", "定期", "开展风险排查"⟩
theorem rule_e9444439b58a_28 (e : Evidence) :
    review check_e9444439b58a_28 e = .complete ↔ fulfilled check_e9444439b58a_28 e :=
  complete_iff check_e9444439b58a_28 e
example : tests check_e9444439b58a_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第四十一条（节选）　发生或者可能发生水源污染事故时，有关企事业单位应当立即启动应急预案，
立即办理
-/
def check_e9444439b58a_41 : Rule := ⟨.time, "发生或者可能发生水源污染事故时，有关企事业单位", "立即", "启动应急预案"⟩
theorem rule_e9444439b58a_41 (e : Evidence) :
    review check_e9444439b58a_41 e = .complete ↔ fulfilled check_e9444439b58a_41 e :=
  complete_iff check_e9444439b58a_41 e
example : tests check_e9444439b58a_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第二十五条（节选）　在自然保护区引种繁殖动植物或采集动植物标本、种源，应当按照国家有关规定办理审批手续。
依指定依据办理
-/
def check_b90efb018fd0_25 : Rule := ⟨.basis, "在自然保护区引种繁殖动植物或采集动植物标本、种源，", "按照国家有关规定", "办理审批手续"⟩
theorem rule_b90efb018fd0_25 (e : Evidence) :
    review check_b90efb018fd0_25 e = .complete ↔ fulfilled check_b90efb018fd0_25 e :=
  complete_iff check_b90efb018fd0_25 e
example : tests check_b90efb018fd0_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166beee68860a39
原文节选
第二十八条（节选）　县级以上环境保护行政主管部门或者有关自然保护区行政主管部门依法对自然保护区的管理进行监督检查时，被检查的单位应当如实反映情况，
如实提供
-/
def check_b90efb018fd0_28 : Rule := ⟨.truthful, "县级以上环境保护行政主管部门或者有关自然保护区行政主管部门依法对自然保护区的管理进行监督检查时，被检查的单位", "如实", "反映情况"⟩
theorem rule_b90efb018fd0_28 (e : Evidence) :
    review check_b90efb018fd0_28 e = .complete ↔ fulfilled check_b90efb018fd0_28 e :=
  complete_iff check_b90efb018fd0_28 e
example : tests check_b90efb018fd0_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第十五条（节选）　政府投资的航道建设工程，应当按照国家和省有关规定落实所需资金。
依指定依据办理
-/
def check_ffaa3a4b6ce0_15 : Rule := ⟨.basis, "政府投资的航道建设工程，", "按照国家和省有关规定", "落实所需资金"⟩
theorem rule_ffaa3a4b6ce0_15 (e : Evidence) :
    review check_ffaa3a4b6ce0_15 e = .complete ↔ fulfilled check_ffaa3a4b6ce0_15 e :=
  complete_iff check_ffaa3a4b6ce0_15 e
example : tests check_ffaa3a4b6ce0_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第二十一条（节选）　航道机构应当按照有关规定对航道进行巡查，
依指定依据办理
-/
def check_ffaa3a4b6ce0_21 : Rule := ⟨.basis, "航道机构", "按照有关规定", "对航道进行巡查"⟩
theorem rule_ffaa3a4b6ce0_21 (e : Evidence) :
    review check_ffaa3a4b6ce0_21 e = .complete ↔ fulfilled check_ffaa3a4b6ce0_21 e :=
  complete_iff check_ffaa3a4b6ce0_21 e
example : tests check_ffaa3a4b6ce0_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第三十七条（节选）　行政执法监督机关应当定期组织开展行政执法评议考核，
周期办理
-/
def check_1f564556526d_37 : Rule := ⟨.period, "行政执法监督机关", "定期", "组织开展行政执法评议考核"⟩
theorem rule_1f564556526d_37 (e : Evidence) :
    review check_1f564556526d_37 e = .complete ↔ fulfilled check_1f564556526d_37 e :=
  complete_iff check_1f564556526d_37 e
example : tests check_1f564556526d_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a74b3843906ee
原文节选
第三十八条（节选）　行政执法监督机关应当定期组织行政执法案卷评查，
周期办理
-/
def check_1f564556526d_38 : Rule := ⟨.period, "行政执法监督机关", "定期", "组织行政执法案卷评查"⟩
theorem rule_1f564556526d_38 (e : Evidence) :
    review check_1f564556526d_38 e = .complete ↔ fulfilled check_1f564556526d_38 e :=
  complete_iff check_1f564556526d_38 e
example : tests check_1f564556526d_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01d33c145376
原文节选
第十六条（节选）　计量检定机构应当定期将计量器具检定情况报计量行政部门备案。
周期办理
-/
def check_1cb93e0d50bb_16 : Rule := ⟨.period, "计量检定机构", "定期", "将计量器具检定情况报计量行政部门备案"⟩
theorem rule_1cb93e0d50bb_16 (e : Evidence) :
    review check_1cb93e0d50bb_16 e = .complete ↔ fulfilled check_1cb93e0d50bb_16 e :=
  complete_iff check_1cb93e0d50bb_16 e
example : tests check_1cb93e0d50bb_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第十一条（节选）　对在赤水河流域保护工作中做出突出贡献的单位和个人，赤水河流域县级以上地方人民政府及其有关部门应当按照国家和省有关规定予以表彰和奖励。
依指定依据办理
-/
def check_f328f43bb027_11 : Rule := ⟨.basis, "对在赤水河流域保护工作中做出突出贡献的单位和个人，赤水河流域县级以上地方人民政府及其有关部门", "按照国家和省有关规定", "予以表彰和奖励"⟩
theorem rule_f328f43bb027_11 (e : Evidence) :
    review check_f328f43bb027_11 e = .complete ↔ fulfilled check_f328f43bb027_11 e :=
  complete_iff check_f328f43bb027_11 e
example : tests check_f328f43bb027_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第二十三条（节选）　赤水河流域县级以上地方人民政府及其有关部门应当定期调查评估地下水资源状况，
周期办理
-/
def check_f328f43bb027_23 : Rule := ⟨.period, "赤水河流域县级以上地方人民政府及其有关部门", "定期", "调查评估地下水资源状况"⟩
theorem rule_f328f43bb027_23 (e : Evidence) :
    review check_f328f43bb027_23 e = .complete ↔ fulfilled check_f328f43bb027_23 e :=
  complete_iff check_f328f43bb027_23 e
example : tests check_f328f43bb027_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第四十三条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_a693e8884dc3_43 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_a693e8884dc3_43 (e : Evidence) :
    review check_a693e8884dc3_43 e = .complete ↔ fulfilled check_a693e8884dc3_43 e :=
  complete_iff check_a693e8884dc3_43 e
example : tests check_a693e8884dc3_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第二十条（节选）　通用机场应当按照国家有关规定实施运营管理，
依指定依据办理
-/
def check_1cce285f864f_20 : Rule := ⟨.basis, "通用机场", "按照国家有关规定", "实施运营管理"⟩
theorem rule_1cce285f864f_20 (e : Evidence) :
    review check_1cce285f864f_20 e = .complete ↔ fulfilled check_1cce285f864f_20 e :=
  complete_iff check_1cce285f864f_20 e
example : tests check_1cce285f864f_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第二十一条（节选）　通用机场应当按照国家有关规定制定机场突发事件应急预案，
依指定依据办理
-/
def check_1cce285f864f_21 : Rule := ⟨.basis, "通用机场", "按照国家有关规定", "制定机场突发事件应急预案"⟩
theorem rule_1cce285f864f_21 (e : Evidence) :
    review check_1cce285f864f_21 e = .complete ↔ fulfilled check_1cce285f864f_21 e :=
  complete_iff check_1cce285f864f_21 e
example : tests check_1cce285f864f_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第三十四条（节选）　通用航空无线电专用频率受到干扰时，地区民用航空管理机构应当立即采取排查措施，
立即办理
-/
def check_1cce285f864f_34 : Rule := ⟨.time, "通用航空无线电专用频率受到干扰时，地区民用航空管理机构", "立即", "采取排查措施"⟩
theorem rule_1cce285f864f_34 (e : Evidence) :
    review check_1cce285f864f_34 e = .complete ↔ fulfilled check_1cce285f864f_34 e :=
  complete_iff check_1cce285f864f_34 e
example : tests check_1cce285f864f_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194070036d6353a
原文节选
第三十二条（节选）　发生重大交通事故不能放行的，交通民警应当及时通知邮政企业，
及时办理
-/
def check_128215ca4c03_32 : Rule := ⟨.time, "发生重大交通事故不能放行的，交通民警", "及时", "通知邮政企业"⟩
theorem rule_128215ca4c03_32 (e : Evidence) :
    review check_128215ca4c03_32 e = .complete ↔ fulfilled check_128215ca4c03_32 e :=
  complete_iff check_128215ca4c03_32 e
example : tests check_128215ca4c03_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第二十一条（节选）　发现不能及时排除并且可能影响铁路安全的隐患，应当及时告知有关部门和所在地县级以上地方人民政府依法及时协调处理。
及时办理
-/
def check_48c372b2187b_21 : Rule := ⟨.time, "发现不能及时排除并且可能影响铁路安全的隐患，", "及时", "告知有关部门和所在地县级以上地方人民政府依法及时协调处理"⟩
theorem rule_48c372b2187b_21 (e : Evidence) :
    review check_48c372b2187b_21 e = .complete ↔ fulfilled check_48c372b2187b_21 e :=
  complete_iff check_48c372b2187b_21 e
example : tests check_48c372b2187b_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第十八条（节选）　非税收入代收银行应当及时收纳、清算、划解非税收入，
及时办理
-/
def check_9285a0a8458d_18 : Rule := ⟨.time, "非税收入代收银行", "及时", "收纳、清算、划解非税收入"⟩
theorem rule_9285a0a8458d_18 (e : Evidence) :
    review check_9285a0a8458d_18 e = .complete ↔ fulfilled check_9285a0a8458d_18 e :=
  complete_iff check_9285a0a8458d_18 e
example : tests check_9285a0a8458d_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第三十二条（节选）　执收单位发现财政票据遗失、损毁、失窃，应当依照国家有关规定报告原核发票据的财政部门并公告作废。
依指定依据办理
-/
def check_9285a0a8458d_32 : Rule := ⟨.basis, "执收单位发现财政票据遗失、损毁、失窃，", "依照国家有关规定", "报告原核发票据的财政部门并公告作废"⟩
theorem rule_9285a0a8458d_32 (e : Evidence) :
    review check_9285a0a8458d_32 e = .complete ↔ fulfilled check_9285a0a8458d_32 e :=
  complete_iff check_9285a0a8458d_32 e
example : tests check_9285a0a8458d_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第十二条（节选）　本级人民政府财政部门应当及时反馈研究处理情况。
及时办理
-/
def check_d224da2c6165_12 : Rule := ⟨.time, "本级人民政府财政部门", "及时", "反馈研究处理情况"⟩
theorem rule_d224da2c6165_12 (e : Evidence) :
    review check_d224da2c6165_12 e = .complete ↔ fulfilled check_d224da2c6165_12 e :=
  complete_iff check_d224da2c6165_12 e
example : tests check_d224da2c6165_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第二十七条（节选）　县级以上地方人民代表大会有关专门委员会、常务委员会有关工作机构在监督中提出的预算收支及政策执行、审计、国有资产管理及预算绩效管理等方面的建议意见，本级人民政府及有关部门应当及时研究处理并反馈研究处理情况。
及时办理
-/
def check_d224da2c6165_27 : Rule := ⟨.time, "县级以上地方人民代表大会有关专门委员会、常务委员会有关工作机构在监督中提出的预算收支及政策执行、审计、国有资产管理及预算绩效管理等方面的建议意见，本级人民政府及有关部门", "及时", "研究处理并反馈研究处理情况"⟩
theorem rule_d224da2c6165_27 (e : Evidence) :
    review check_d224da2c6165_27 e = .complete ↔ fulfilled check_d224da2c6165_27 e :=
  complete_iff check_d224da2c6165_27 e
example : tests check_d224da2c6165_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f08a8d794026
原文节选
第三十条（节选）　县级以上地方人民政府出台增加收入或者支出、减少收入的政策措施，需要进行预算调整的，本级人民政府财政部门应当及时向本级人民代表大会有关专门委员会或者常务委员会有关工作机构通报，
及时办理
-/
def check_d224da2c6165_30 : Rule := ⟨.time, "县级以上地方人民政府出台增加收入或者支出、减少收入的政策措施，需要进行预算调整的，本级人民政府财政部门", "及时", "向本级人民代表大会有关专门委员会或者常务委员会有关工作机构通报"⟩
theorem rule_d224da2c6165_30 (e : Evidence) :
    review check_d224da2c6165_30 e = .complete ↔ fulfilled check_d224da2c6165_30 e :=
  complete_iff check_d224da2c6165_30 e
example : tests check_d224da2c6165_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第三十五条（节选）　工程结束后应当及时清理场地，
及时办理
-/
def check_176ca4b79cef_35 : Rule := ⟨.time, "工程结束后", "及时", "清理场地"⟩
theorem rule_176ca4b79cef_35 (e : Evidence) :
    review check_176ca4b79cef_35 e = .complete ↔ fulfilled check_176ca4b79cef_35 e :=
  complete_iff check_176ca4b79cef_35 e
example : tests check_176ca4b79cef_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第四十四条（节选）　风景名胜区的门票收入和风景名胜资源有偿使用费应当依照有关法律法规规定实行收支两条线管理。
依指定依据办理
-/
def check_176ca4b79cef_44 : Rule := ⟨.basis, "风景名胜区的门票收入和风景名胜资源有偿使用费", "依照有关法律法规规定", "实行收支两条线管理"⟩
theorem rule_176ca4b79cef_44 (e : Evidence) :
    review check_176ca4b79cef_44 e = .complete ↔ fulfilled check_176ca4b79cef_44 e :=
  complete_iff check_176ca4b79cef_44 e
example : tests check_176ca4b79cef_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第七十七条（节选）　食品检验机构接受生产经营者或者消费者委托对食品、食品添加剂、食品相关产品进行检验时，发现存在添加违禁物质等食品安全问题时，应当及时向生产经营者所在地县级以上地方人民政府市场监督管理部门报告。
及时办理
-/
def check_d040942681ff_77 : Rule := ⟨.time, "食品检验机构接受生产经营者或者消费者委托对食品、食品添加剂、食品相关产品进行检验时，发现存在添加违禁物质等食品安全问题时，", "及时", "向生产经营者所在地县级以上地方人民政府市场监督管理部门报告"⟩
theorem rule_d040942681ff_77 (e : Evidence) :
    review check_d040942681ff_77 e = .complete ↔ fulfilled check_d040942681ff_77 e :=
  complete_iff check_d040942681ff_77 e
example : tests check_d040942681ff_77 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第七十八条（节选）　粮食经营者向食品生产经营者、消费者销售食用用途粮食时，应当按照食品安全标准及有关规定进行检验并出具检验报告，
依指定依据办理
-/
def check_d040942681ff_78 : Rule := ⟨.basis, "粮食经营者向食品生产经营者、消费者销售食用用途粮食时，", "按照食品安全标准及有关规定", "进行检验并出具检验报告"⟩
theorem rule_d040942681ff_78 (e : Evidence) :
    review check_d040942681ff_78 e = .complete ↔ fulfilled check_d040942681ff_78 e :=
  complete_iff check_d040942681ff_78 e
example : tests check_d040942681ff_78 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第八十条（节选）　省人民政府市场监督管理部门应当会同同级农业农村、粮食和储备等部门建立本省食品安全全程追溯协作机制，
会同办理
-/
def check_d040942681ff_80 : Rule := ⟨.joint, "省人民政府市场监督管理部门", "会同同级农业农村、粮食和储备等部门", "建立本省食品安全全程追溯协作机制"⟩
theorem rule_d040942681ff_80 (e : Evidence) :
    review check_d040942681ff_80 e = .complete ↔ fulfilled check_d040942681ff_80 e :=
  complete_iff check_d040942681ff_80 e
example : tests check_d040942681ff_80 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第三十四条（节选）　企业事业单位发生事故或者其他突发性事件，造成或者可能造成饮用水水源污染事故的，应当立即启动本单位的应急预案，
立即办理
-/
def check_9a7ad601dfb4_34 : Rule := ⟨.time, "企业事业单位发生事故或者其他突发性事件，造成或者可能造成饮用水水源污染事故的，", "立即", "启动本单位的应急预案"⟩
theorem rule_9a7ad601dfb4_34 (e : Evidence) :
    review check_9a7ad601dfb4_34 e = .complete ↔ fulfilled check_9a7ad601dfb4_34 e :=
  complete_iff check_9a7ad601dfb4_34 e
example : tests check_9a7ad601dfb4_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第十八条（节选）　省人民政府农业农村主管部门应当会同有关部门制定高标准农田管护具体办法。
会同办理
-/
def check_fb28649ae4bb_18 : Rule := ⟨.joint, "省人民政府农业农村主管部门", "会同有关部门", "制定高标准农田管护具体办法"⟩
theorem rule_fb28649ae4bb_18 (e : Evidence) :
    review check_fb28649ae4bb_18 e = .complete ↔ fulfilled check_fb28649ae4bb_18 e :=
  complete_iff check_fb28649ae4bb_18 e
example : tests check_fb28649ae4bb_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601940603cce22ec2
原文节选
第十九条（节选）　县（市、区）人民政府应当每年至少集中组织开展一次高标准农田设施专项维护，
逐年办理
-/
def check_fb28649ae4bb_19 : Rule := ⟨.period, "县（市、区）人民政府", "每年", "至少集中组织开展一次高标准农田设施专项维护"⟩
theorem rule_fb28649ae4bb_19 (e : Evidence) :
    review check_fb28649ae4bb_19 e = .complete ↔ fulfilled check_fb28649ae4bb_19 e :=
  complete_iff check_fb28649ae4bb_19 e
example : tests check_fb28649ae4bb_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第五十条（节选）　在高速公路上发生交通事故，仅造成财产损失、人员轻微受伤的，当事人应当立即将车辆移至就近服务区、收费站外等地点，
立即办理
-/
def check_e5669cdbddaf_50 : Rule := ⟨.time, "在高速公路上发生交通事故，仅造成财产损失、人员轻微受伤的，当事人", "立即", "将车辆移至就近服务区、收费站外等地点"⟩
theorem rule_e5669cdbddaf_50 (e : Evidence) :
    review check_e5669cdbddaf_50 e = .complete ↔ fulfilled check_e5669cdbddaf_50 e :=
  complete_iff check_e5669cdbddaf_50 e
example : tests check_e5669cdbddaf_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
