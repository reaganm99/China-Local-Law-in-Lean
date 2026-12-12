import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文节选
第十六条（节选）　经核查不符合相关要求的,应当及时制止其经营活动，
及时办理
-/
def check_853157b2be41_16 : Rule := ⟨.time, "经核查不符合相关要求的,", "及时", "制止其经营活动"⟩
theorem rule_853157b2be41_16 (e : Evidence) :
    review check_853157b2be41_16 e = .complete ↔ fulfilled check_853157b2be41_16 e :=
  complete_iff check_853157b2be41_16 e
example : tests check_853157b2be41_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第六条（节选）　市、县（区）城市供水行政主管部门应当会同应急管理、卫生健康、水行政等部门编制城市供水应急预案，
会同办理
-/
def check_f00cbfab531b_6 : Rule := ⟨.joint, "市、县（区）城市供水行政主管部门", "会同应急管理、卫生健康、水行政等部门", "编制城市供水应急预案"⟩
theorem rule_f00cbfab531b_6 (e : Evidence) :
    review check_f00cbfab531b_6 e = .complete ↔ fulfilled check_f00cbfab531b_6 e :=
  complete_iff check_f00cbfab531b_6 e
example : tests check_f00cbfab531b_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第十二条（节选）　价格主管部门制定或者调整供水价格，应当按照有关规定开展听证，
依指定依据办理
-/
def check_f00cbfab531b_12 : Rule := ⟨.basis, "价格主管部门制定或者调整供水价格，", "按照有关规定", "开展听证"⟩
theorem rule_f00cbfab531b_12 (e : Evidence) :
    review check_f00cbfab531b_12 e = .complete ↔ fulfilled check_f00cbfab531b_12 e :=
  complete_iff check_f00cbfab531b_12 e
example : tests check_f00cbfab531b_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第三十七条（节选）　畜禽养殖场、养殖小区、屠宰场、畜产品加工厂、畜禽交易市场应当及时对污水、畜禽粪便和尸体等进行收集、贮存、清运和无害化处理，
及时办理
-/
def check_e7df511470a1_37 : Rule := ⟨.time, "畜禽养殖场、养殖小区、屠宰场、畜产品加工厂、畜禽交易市场", "及时", "对污水、畜禽粪便和尸体等进行收集、贮存、清运和无害化处理"⟩
theorem rule_e7df511470a1_37 (e : Evidence) :
    review check_e7df511470a1_37 e = .complete ↔ fulfilled check_e7df511470a1_37 e :=
  complete_iff check_e7df511470a1_37 e
example : tests check_e7df511470a1_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第七条（节选）　开展智能网联汽车道路测试、示范应用和示范运营，应当按照国家有关规定向省、市人民政府相关主管部门提交安全性自我声明和相应方案。
依指定依据办理
-/
def check_682d85304e29_7 : Rule := ⟨.basis, "开展智能网联汽车道路测试、示范应用和示范运营，", "按照国家有关规定", "向省、市人民政府相关主管部门提交安全性自我声明和相应方案"⟩
theorem rule_682d85304e29_7 (e : Evidence) :
    review check_682d85304e29_7 e = .complete ↔ fulfilled check_682d85304e29_7 e :=
  complete_iff check_682d85304e29_7 e
example : tests check_682d85304e29_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市智能网联汽车管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce7f027466b2
原文节选
第二十五条（节选）　车路协同基础设施中涉及通信技术的设施设备，应当按照有关规定办理型号核准和进网许可。
依指定依据办理
-/
def check_682d85304e29_25 : Rule := ⟨.basis, "车路协同基础设施中涉及通信技术的设施设备，", "按照有关规定", "办理型号核准和进网许可"⟩
theorem rule_682d85304e29_25 (e : Evidence) :
    review check_682d85304e29_25 e = .complete ↔ fulfilled check_682d85304e29_25 e :=
  complete_iff check_682d85304e29_25 e
example : tests check_682d85304e29_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第十七条（节选）　非道路移动机械所有人或者使用人应当定期对作业机械进行排放检验和维修养护。
周期办理
-/
def check_206f65518703_17 : Rule := ⟨.period, "非道路移动机械所有人或者使用人", "定期", "对作业机械进行排放检验和维修养护"⟩
theorem rule_206f65518703_17 (e : Evidence) :
    review check_206f65518703_17 e = .complete ↔ fulfilled check_206f65518703_17 e :=
  complete_iff check_206f65518703_17 e
example : tests check_206f65518703_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819e841e1efa
原文节选
第十九条（节选）　市交通运输主管部门、生态环境主管部门应当向社会公布机动车维修单位、机动车和非道路移动机械排放检验机构的基本信息，
社会公开
-/
def check_206f65518703_19 : Rule := ⟨.publicNotice, "市交通运输主管部门、生态环境主管部门", "向社会", "公布机动车维修单位、机动车和非道路移动机械排放检验机构的基本信息"⟩
theorem rule_206f65518703_19 (e : Evidence) :
    review check_206f65518703_19 e = .complete ↔ fulfilled check_206f65518703_19 e :=
  complete_iff check_206f65518703_19 e
example : tests check_206f65518703_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第二十五条（节选）　学校、医院等单位应当定期开展烟草烟雾危害和控制吸烟的宣传教育活动。
周期办理
-/
def check_3ae52e018cc5_25 : Rule := ⟨.period, "学校、医院等单位", "定期", "开展烟草烟雾危害和控制吸烟的宣传教育活动"⟩
theorem rule_3ae52e018cc5_25 (e : Evidence) :
    review check_3ae52e018cc5_25 e = .complete ↔ fulfilled check_3ae52e018cc5_25 e :=
  complete_iff check_3ae52e018cc5_25 e
example : tests check_3ae52e018cc5_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第二十七条（节选）　爱卫会应当向社会公布本行政区域爱国卫生工作监督考核结果，
社会公开
-/
def check_3ae52e018cc5_27 : Rule := ⟨.publicNotice, "爱卫会", "向社会", "公布本行政区域爱国卫生工作监督考核结果"⟩
theorem rule_3ae52e018cc5_27 (e : Evidence) :
    review check_3ae52e018cc5_27 e = .complete ↔ fulfilled check_3ae52e018cc5_27 e :=
  complete_iff check_3ae52e018cc5_27 e
example : tests check_3ae52e018cc5_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451a86dc00f2c
原文节选
第三十条（节选）　爱卫办应当及时受理、调查举报事项，
及时办理
-/
def check_3ae52e018cc5_30 : Rule := ⟨.time, "爱卫办", "及时", "受理、调查举报事项"⟩
theorem rule_3ae52e018cc5_30 (e : Evidence) :
    review check_3ae52e018cc5_30 e = .complete ↔ fulfilled check_3ae52e018cc5_30 e :=
  complete_iff check_3ae52e018cc5_30 e
example : tests check_3ae52e018cc5_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第二十八条（节选）　工作经费的收支情况，应当定期在物业管理区域内显著位置公示，
周期办理
-/
def check_464a96bedbd1_28 : Rule := ⟨.period, "工作经费的收支情况，", "定期", "在物业管理区域内显著位置公示"⟩
theorem rule_464a96bedbd1_28 (e : Evidence) :
    review check_464a96bedbd1_28 e = .complete ↔ fulfilled check_464a96bedbd1_28 e :=
  complete_iff check_464a96bedbd1_28 e
example : tests check_464a96bedbd1_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93ed62a77176
原文节选
第四十四条（节选）　公安机关交通管理部门扣留电动自行车，应当当场出具凭证，
当场办理
-/
def check_6d4f4192b9b5_44 : Rule := ⟨.time, "公安机关交通管理部门扣留电动自行车，", "当场", "出具凭证"⟩
theorem rule_6d4f4192b9b5_44 (e : Evidence) :
    review check_6d4f4192b9b5_44 e = .complete ↔ fulfilled check_6d4f4192b9b5_44 e :=
  complete_iff check_6d4f4192b9b5_44 e
example : tests check_6d4f4192b9b5_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第二十条（节选）　因道路规划设计或者道路设施设置不合理，易导致交通拥堵或者事故的，公安机关交通管理部门应当及时提出改进建议，
及时办理
-/
def check_aaa2613985c0_20 : Rule := ⟨.time, "因道路规划设计或者道路设施设置不合理，易导致交通拥堵或者事故的，公安机关交通管理部门", "及时", "提出改进建议"⟩
theorem rule_aaa2613985c0_20 (e : Evidence) :
    review check_aaa2613985c0_20 e = .complete ↔ fulfilled check_aaa2613985c0_20 e :=
  complete_iff check_aaa2613985c0_20 e
example : tests check_aaa2613985c0_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163eda6dafb6dd5
原文节选
第四十三条（节选）　公安机关交通管理部门依照相关规定依法扣留车辆，应当当场出具凭证，
当场办理
-/
def check_aaa2613985c0_43 : Rule := ⟨.time, "公安机关交通管理部门依照相关规定依法扣留车辆，", "当场", "出具凭证"⟩
theorem rule_aaa2613985c0_43 (e : Evidence) :
    review check_aaa2613985c0_43 e = .complete ↔ fulfilled check_aaa2613985c0_43 e :=
  complete_iff check_aaa2613985c0_43 e
example : tests check_aaa2613985c0_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cbbdf0a152da4
原文节选
第八条（节选）　对检查中发现的火灾隐患，市、县（区）人民政府林业主管部门应当及时向有关单位下达森林火灾隐患整改通知书，
及时办理
-/
def check_f817f495db3f_8 : Rule := ⟨.time, "对检查中发现的火灾隐患，市、县（区）人民政府林业主管部门", "及时", "向有关单位下达森林火灾隐患整改通知书"⟩
theorem rule_f817f495db3f_8 (e : Evidence) :
    review check_f817f495db3f_8 e = .complete ↔ fulfilled check_f817f495db3f_8 e :=
  complete_iff check_f817f495db3f_8 e
example : tests check_f817f495db3f_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《阳泉市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1819381391f60
原文节选
第二十条（节选）　市、县（区）人民政府文化和旅游主管部门应当定期组织非物质文化遗产代表性项目保护单位、代表性传承人等开展非物质文化遗产保护培训工作。
周期办理
-/
def check_3fc70492ab2d_20 : Rule := ⟨.period, "市、县（区）人民政府文化和旅游主管部门", "定期", "组织非物质文化遗产代表性项目保护单位、代表性传承人等开展非物质文化遗产保护培训工作"⟩
theorem rule_3fc70492ab2d_20 (e : Evidence) :
    review check_3fc70492ab2d_20 e = .complete ↔ fulfilled check_3fc70492ab2d_20 e :=
  complete_iff check_3fc70492ab2d_20 e
example : tests check_3fc70492ab2d_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
