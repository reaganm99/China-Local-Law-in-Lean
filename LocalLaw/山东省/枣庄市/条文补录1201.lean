import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第十三条（节选）　公安机关接到举报或者发现以上行为，应当及时采取措施，
及时办理
-/
def check_97450335b7fc_13 : Rule := ⟨.time, "公安机关接到举报或者发现以上行为，", "及时", "采取措施"⟩
theorem rule_97450335b7fc_13 (e : Evidence) :
    review check_97450335b7fc_13 e = .complete ↔ fulfilled check_97450335b7fc_13 e :=
  complete_iff check_97450335b7fc_13 e
example : tests check_97450335b7fc_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文节选
第三十三条（节选）　市场监督管理部门应当定期开展学校周边食品安全检查，
周期办理
-/
def check_97450335b7fc_33 : Rule := ⟨.period, "市场监督管理部门", "定期", "开展学校周边食品安全检查"⟩
theorem rule_97450335b7fc_33 (e : Evidence) :
    review check_97450335b7fc_33 e = .complete ↔ fulfilled check_97450335b7fc_33 e :=
  complete_iff check_97450335b7fc_33 e
example : tests check_97450335b7fc_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文节选
第二十八条（节选）　企业实施技术改造项目申请财政、税收、融资等政策优惠，应当如实提供信息资料，
如实提供
-/
def check_0d83127593f6_28 : Rule := ⟨.truthful, "企业实施技术改造项目申请财政、税收、融资等政策优惠，", "如实", "提供信息资料"⟩
theorem rule_0d83127593f6_28 (e : Evidence) :
    review check_0d83127593f6_28 e = .complete ↔ fulfilled check_0d83127593f6_28 e :=
  complete_iff check_0d83127593f6_28 e
example : tests check_0d83127593f6_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文节选
第十七条（节选）　供水、供电、供气、供热、通信、排水与污水处理等公用企业，应当向社会公开服务标准、服务流程、办理时限、资费标准、投诉监督电话等信息，
社会公开
-/
def check_41a42e14d482_17 : Rule := ⟨.publicNotice, "供水、供电、供气、供热、通信、排水与污水处理等公用企业，", "向社会", "公开服务标准、服务流程、办理时限、资费标准、投诉监督电话等信息"⟩
theorem rule_41a42e14d482_17 (e : Evidence) :
    review check_41a42e14d482_17 e = .complete ↔ fulfilled check_41a42e14d482_17 e :=
  complete_iff check_41a42e14d482_17 e
example : tests check_41a42e14d482_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文节选
第三十一条（节选）　区（市）住房和城乡建设部门应当定期组织有关部门对传统村落保护和利用工作开展检查与评估，
周期办理
-/
def check_0d3a89d2005b_31 : Rule := ⟨.period, "区（市）住房和城乡建设部门", "定期", "组织有关部门对传统村落保护和利用工作开展检查与评估"⟩
theorem rule_0d3a89d2005b_31 (e : Evidence) :
    review check_0d3a89d2005b_31 e = .complete ↔ fulfilled check_0d3a89d2005b_31 e :=
  complete_iff check_0d3a89d2005b_31 e
example : tests check_0d3a89d2005b_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文节选
第十四条（节选）　设置和调整情况应当及时向社会公布。
及时办理
-/
def check_69a74300a38c_14 : Rule := ⟨.time, "设置和调整情况", "及时", "向社会公布"⟩
theorem rule_69a74300a38c_14 (e : Evidence) :
    review check_69a74300a38c_14 e = .complete ↔ fulfilled check_69a74300a38c_14 e :=
  complete_iff check_69a74300a38c_14 e
example : tests check_69a74300a38c_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市地名管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f7a8bf30dc5
原文节选
第八条（节选）　市、区（市）民政部门应当会同相关部门对本行政区域内具有重要历史文化价值、体现中华历史文脉的地名进行普查，
会同办理
-/
def check_5d1fd4a28513_8 : Rule := ⟨.joint, "市、区（市）民政部门", "会同相关部门", "对本行政区域内具有重要历史文化价值、体现中华历史文脉的地名进行普查"⟩
theorem rule_5d1fd4a28513_8 (e : Evidence) :
    review check_5d1fd4a28513_8 e = .complete ↔ fulfilled check_5d1fd4a28513_8 e :=
  complete_iff check_5d1fd4a28513_8 e
example : tests check_5d1fd4a28513_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市地名管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f7a8bf30dc5
原文节选
第九条（节选）　市、区（市）民政部门和其他有关部门在监督检查中发现地名的命名、更名、使用、文化保护存在问题的，应当及时提出整改建议，
及时办理
-/
def check_5d1fd4a28513_9 : Rule := ⟨.time, "市、区（市）民政部门和其他有关部门在监督检查中发现地名的命名、更名、使用、文化保护存在问题的，", "及时", "提出整改建议"⟩
theorem rule_5d1fd4a28513_9 (e : Evidence) :
    review check_5d1fd4a28513_9 e = .complete ↔ fulfilled check_5d1fd4a28513_9 e :=
  complete_iff check_5d1fd4a28513_9 e
example : tests check_5d1fd4a28513_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第九条（节选）　市、区（市）人民政府对在城市绿化工作中做出显著成绩的单位和个人应当按照有关规定给予表彰奖励。
依指定依据办理
-/
def check_51c709f4ad2e_9 : Rule := ⟨.basis, "市、区（市）人民政府对在城市绿化工作中做出显著成绩的单位和个人", "按照有关规定", "给予表彰奖励"⟩
theorem rule_51c709f4ad2e_9 (e : Evidence) :
    review check_51c709f4ad2e_9 e = .complete ↔ fulfilled check_51c709f4ad2e_9 e :=
  complete_iff check_51c709f4ad2e_9 e
example : tests check_51c709f4ad2e_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第十六条（节选）　任何单位和个人发现疑似大运河文化遗产，应当及时向文化和旅游部门报告。
及时办理
-/
def check_fbddfb168f8a_16 : Rule := ⟨.time, "任何单位和个人发现疑似大运河文化遗产，", "及时", "向文化和旅游部门报告"⟩
theorem rule_fbddfb168f8a_16 (e : Evidence) :
    review check_fbddfb168f8a_16 e = .complete ↔ fulfilled check_fbddfb168f8a_16 e :=
  complete_iff check_fbddfb168f8a_16 e
example : tests check_fbddfb168f8a_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第十七条（节选）　因见义勇为受到人身伤害，确有困难需要救助的，应当按照有关规定给予救助。
依指定依据办理
-/
def check_47f0f1481999_17 : Rule := ⟨.basis, "因见义勇为受到人身伤害，确有困难需要救助的，", "按照有关规定", "给予救助"⟩
theorem rule_47f0f1481999_17 (e : Evidence) :
    review check_47f0f1481999_17 e = .complete ↔ fulfilled check_47f0f1481999_17 e :=
  complete_iff check_47f0f1481999_17 e
example : tests check_47f0f1481999_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文节选
第二十一条（节选）　市、区（市）社会工作部门应当会同有关部门建立志愿服务组织和志愿者的注册、记录评价等保障激励制度。
会同办理
-/
def check_47f0f1481999_21 : Rule := ⟨.joint, "市、区（市）社会工作部门", "会同有关部门", "建立志愿服务组织和志愿者的注册、记录评价等保障激励制度"⟩
theorem rule_47f0f1481999_21 (e : Evidence) :
    review check_47f0f1481999_21 e = .complete ↔ fulfilled check_47f0f1481999_21 e :=
  complete_iff check_47f0f1481999_21 e
example : tests check_47f0f1481999_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第三十八条（节选）　发挥网格化社会治理机制在燃气安全管理中的作用，发现燃气安全隐患的，应当及时提醒并向相关部门报告。
及时办理
-/
def check_82a418a2be96_38 : Rule := ⟨.time, "发挥网格化社会治理机制在燃气安全管理中的作用，发现燃气安全隐患的，", "及时", "提醒并向相关部门报告"⟩
theorem rule_82a418a2be96_38 (e : Evidence) :
    review check_82a418a2be96_38 e = .complete ↔ fulfilled check_82a418a2be96_38 e :=
  complete_iff check_82a418a2be96_38 e
example : tests check_82a418a2be96_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第四十六条（节选）　任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，应当立即告知燃气经营企业，
立即办理
-/
def check_82a418a2be96_46 : Rule := ⟨.time, "任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，", "立即", "告知燃气经营企业"⟩
theorem rule_82a418a2be96_46 (e : Evidence) :
    review check_82a418a2be96_46 e = .complete ↔ fulfilled check_82a418a2be96_46 e :=
  complete_iff check_82a418a2be96_46 e
example : tests check_82a418a2be96_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文节选
第四十七条（节选）　燃气安全事故发生后，燃气经营企业应当立即启动本单位燃气安全事故应急预案，
立即办理
-/
def check_82a418a2be96_47 : Rule := ⟨.time, "燃气安全事故发生后，燃气经营企业", "立即", "启动本单位燃气安全事故应急预案"⟩
theorem rule_82a418a2be96_47 (e : Evidence) :
    review check_82a418a2be96_47 e = .complete ↔ fulfilled check_82a418a2be96_47 e :=
  complete_iff check_82a418a2be96_47 e
example : tests check_82a418a2be96_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第十五条（节选）　环城绿道维护单位应当按照相关规定对环城绿道进行维护，
依指定依据办理
-/
def check_dfeeb3f234f6_15 : Rule := ⟨.basis, "环城绿道维护单位", "按照相关规定", "对环城绿道进行维护"⟩
theorem rule_dfeeb3f234f6_15 (e : Evidence) :
    review check_dfeeb3f234f6_15 e = .complete ↔ fulfilled check_dfeeb3f234f6_15 e :=
  complete_iff check_dfeeb3f234f6_15 e
example : tests check_dfeeb3f234f6_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市环城绿道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b6299a67f0a62
原文节选
第二十一条（节选）　健身、科普教育等公益性设施应当免费向公众开放。
免费办理
-/
def check_dfeeb3f234f6_21 : Rule := ⟨.free, "健身、科普教育等公益性设施", "免费", "向公众开放"⟩
theorem rule_dfeeb3f234f6_21 (e : Evidence) :
    review check_dfeeb3f234f6_21 e = .complete ↔ fulfilled check_dfeeb3f234f6_21 e :=
  complete_iff check_dfeeb3f234f6_21 e
example : tests check_dfeeb3f234f6_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第四十二条（节选）　使用单位应当立即启动应急专项预案，
立即办理
-/
def check_89b9dfa76827_42 : Rule := ⟨.time, "使用单位", "立即", "启动应急专项预案"⟩
theorem rule_89b9dfa76827_42 (e : Evidence) :
    review check_89b9dfa76827_42 e = .complete ↔ fulfilled check_89b9dfa76827_42 e :=
  complete_iff check_89b9dfa76827_42 e
example : tests check_89b9dfa76827_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第四十四条（节选）　发生电梯事故的，使用单位应当立即启动应急专项预案，
立即办理
-/
def check_89b9dfa76827_44 : Rule := ⟨.time, "发生电梯事故的，使用单位", "立即", "启动应急专项预案"⟩
theorem rule_89b9dfa76827_44 (e : Evidence) :
    review check_89b9dfa76827_44 e = .complete ↔ fulfilled check_89b9dfa76827_44 e :=
  complete_iff check_89b9dfa76827_44 e
example : tests check_89b9dfa76827_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第四十五条（节选）　特种设备安全监督管理部门接到电梯事故报告后，应当立即赶赴现场，
立即办理
-/
def check_89b9dfa76827_45 : Rule := ⟨.time, "特种设备安全监督管理部门接到电梯事故报告后，", "立即", "赶赴现场"⟩
theorem rule_89b9dfa76827_45 (e : Evidence) :
    review check_89b9dfa76827_45 e = .complete ↔ fulfilled check_89b9dfa76827_45 e :=
  complete_iff check_89b9dfa76827_45 e
example : tests check_89b9dfa76827_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文节选
第二十八条（节选）　农业农村、市场监督管理部门和林业主管部门应当定期对石榴及其制品进行抽样检验。
周期办理
-/
def check_48e95e2d42da_28 : Rule := ⟨.period, "农业农村、市场监督管理部门和林业主管部门", "定期", "对石榴及其制品进行抽样检验"⟩
theorem rule_48e95e2d42da_28 (e : Evidence) :
    review check_48e95e2d42da_28 e = .complete ↔ fulfilled check_48e95e2d42da_28 e :=
  complete_iff check_48e95e2d42da_28 e
example : tests check_48e95e2d42da_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第三十五条（节选）　发现问题，应当及时采取措施并向有关主管部门报告。
及时办理
-/
def check_c4070f56d359_35 : Rule := ⟨.time, "发现问题，", "及时", "采取措施并向有关主管部门报告"⟩
theorem rule_c4070f56d359_35 (e : Evidence) :
    review check_c4070f56d359_35 e = .complete ↔ fulfilled check_c4070f56d359_35 e :=
  complete_iff check_c4070f56d359_35 e
example : tests check_c4070f56d359_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
