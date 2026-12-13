import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第十二条（节选）　县级以上人民政府可以根据疫病防控、环境保护等需要，决定在本辖区特定区域、特定时段，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d2738782f38e_12 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府", "", "根据疫病防控、环境保护等需要，决定在本辖区特定区域、特定时段", .choice⟩
theorem rule_d2738782f38e_12 (e : Evidence) :
    review check_d2738782f38e_12 e = outcome check_d2738782f38e_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2738782f38e_12.context = .yes ∧ e.party check_d2738782f38e_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2738782f38e_12.action = .yes ∧ qualification check_d2738782f38e_12 e = .yes :=
  review_iff check_d2738782f38e_12 e
example : tests check_d2738782f38e_12 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第二十条（节选）　未成年人的监护人应当以文明的方式进行家庭教育，依法履行监护和教育职责，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_861fa29a8974_20 : Rule :=
  ⟨"未成年人的监护人", "本分句依上下文确定的适用主体", "", "以文明的方式进行家庭教育，依法履行监护和教育职责", .duty⟩
theorem rule_861fa29a8974_20 (e : Evidence) :
    review check_861fa29a8974_20 e = outcome check_861fa29a8974_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_861fa29a8974_20.context = .yes ∧ e.party check_861fa29a8974_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_861fa29a8974_20.action = .yes ∧ qualification check_861fa29a8974_20 e = .yes :=
  review_iff check_861fa29a8974_20 e
example : tests check_861fa29a8974_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第十条（节选）　既对上位法规定内容进行细化、提出保障实施措施，同时又对上位法未规定内容进行补充的实施性地方性法规，也可以采用条例形式；
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_32091514bb1a_10 : Rule :=
  ⟨"既对上位法规定内容进行细化、提出保障实施措施，同时又对上位法未规定内容进行补充的实施性地方性法规，也", "本分句依上下文确定的适用主体", "", "采用条例形式", .choice⟩
theorem rule_32091514bb1a_10 (e : Evidence) :
    review check_32091514bb1a_10 e = outcome check_32091514bb1a_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_32091514bb1a_10.context = .yes ∧ e.party check_32091514bb1a_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_32091514bb1a_10.action = .yes ∧ qualification check_32091514bb1a_10 e = .yes :=
  review_iff check_32091514bb1a_10 e
example : tests check_32091514bb1a_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第十六条（节选）　代表参加本级人民代表大会表决，可以表示赞成，
完整引文语境下的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_261e897a005c_16 : Rule :=
  ⟨"代表参加本级人民代表大会表决，", "本分句依上下文确定的适用主体", "", "表示赞成", .choice⟩
theorem rule_261e897a005c_16 (e : Evidence) :
    review check_261e897a005c_16 e = outcome check_261e897a005c_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_261e897a005c_16.context = .yes ∧ e.party check_261e897a005c_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_261e897a005c_16.action = .yes ∧ qualification check_261e897a005c_16 e = .yes :=
  review_iff check_261e897a005c_16 e
example : tests check_261e897a005c_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第三十三条（节选）　各政党、各人民团体单独或者联合推荐的代表候选人人数，以及代表或者选民十人以上联名推荐的代表候选人人数，均不得超过本选区或者选举单位应选代表的名额。
完整引文语境下的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c41837ddbaee_33 : Rule :=
  ⟨"各政党、各人民团体单独或者联合推荐的代表候选人人数，以及代表或者选民十人以上联名推荐的代表候选人人数，均", "本分句依上下文确定的适用主体", "", "超过本选区或者选举单位应选代表的名额", .ban⟩
theorem rule_c41837ddbaee_33 (e : Evidence) :
    review check_c41837ddbaee_33 e = outcome check_c41837ddbaee_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_c41837ddbaee_33.context = .yes ∧ e.party check_c41837ddbaee_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c41837ddbaee_33.action = .yes ∧ qualification check_c41837ddbaee_33 e = .yes :=
  review_iff check_c41837ddbaee_33 e
example : tests check_c41837ddbaee_33 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第十五条（节选）　归侨、侨眷及其在境外的亲友兴办公益事业的意愿应当得到尊重，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0bada2df6129_15 : Rule :=
  ⟨"归侨、侨眷及其在境外的亲友兴办公益事业的意愿", "本分句依上下文确定的适用主体", "", "得到尊重", .duty⟩
theorem rule_0bada2df6129_15 (e : Evidence) :
    review check_0bada2df6129_15 e = outcome check_0bada2df6129_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bada2df6129_15.context = .yes ∧ e.party check_0bada2df6129_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bada2df6129_15.action = .yes ∧ qualification check_0bada2df6129_15 e = .yes :=
  review_iff check_0bada2df6129_15 e
example : tests check_0bada2df6129_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第三十一条（节选）　因适用前款规定，可能导致居民委员会中没有妇女成员的，应当保留妇女成员的职务。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_844369fb9bf6_31 : Rule :=
  ⟨"因适用前款规定，可能导致居民委员会中没有妇女成员的，", "本分句依上下文确定的适用主体", "", "保留妇女成员的职务", .duty⟩
theorem rule_844369fb9bf6_31 (e : Evidence) :
    review check_844369fb9bf6_31 e = outcome check_844369fb9bf6_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_844369fb9bf6_31.context = .yes ∧ e.party check_844369fb9bf6_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_844369fb9bf6_31.action = .yes ∧ qualification check_844369fb9bf6_31 e = .yes :=
  review_iff check_844369fb9bf6_31 e
example : tests check_844369fb9bf6_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第二十六条（节选）　司法行政、公安、卫生健康、民政等部门，应当加强对社区矫正对象、刑满释放人员、社区戒毒和社区康复人员、严重精神障碍患者、流浪乞讨人员等的服务与管理，建立健全政府、社会、家庭三位一体的服务管理体系，落实教育矫正、安置帮教、职业培训、就业指导、困难帮扶、医疗救助、心理疏导等措施，预防和减少违法犯罪发生。
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_977271dc10d2_26 : Rule :=
  ⟨"司法行政、公安、卫生健康、民政等部门，", "本分句依上下文确定的适用主体", "", "加强对社区矫正对象、刑满释放人员、社区戒毒和社区康复人员、严重精神障碍患者、流浪乞讨人员等的服务与管理，建立健全政府、社会、家庭三位一体的服务管理体系，落实教育矫正、安置帮教、职业培训、就业指导、困难帮扶、医疗救助、心理疏导等措施，预防和减少违法犯罪发生", .duty⟩
theorem rule_977271dc10d2_26 (e : Evidence) :
    review check_977271dc10d2_26 e = outcome check_977271dc10d2_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_977271dc10d2_26.context = .yes ∧ e.party check_977271dc10d2_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_977271dc10d2_26.action = .yes ∧ qualification check_977271dc10d2_26 e = .yes :=
  review_iff check_977271dc10d2_26 e
example : tests check_977271dc10d2_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第二十九条（节选）　网络使用者应当遵守法律法规的规定，遵守公共秩序，尊重社会公德，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_977271dc10d2_29 : Rule :=
  ⟨"本条适用范围与共同条件", "网络使用者", "", "遵守法律法规的规定，遵守公共秩序，尊重社会公德", .duty⟩
theorem rule_977271dc10d2_29 (e : Evidence) :
    review check_977271dc10d2_29 e = outcome check_977271dc10d2_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_977271dc10d2_29.context = .yes ∧ e.party check_977271dc10d2_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_977271dc10d2_29.action = .yes ∧ qualification check_977271dc10d2_29 e = .yes :=
  review_iff check_977271dc10d2_29 e
example : tests check_977271dc10d2_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第六条（节选）　任何单位和个人对危害消防安全的行为，都有权劝阻、制止或者向应急管理部门、消防救援机构投诉、举报。
完整引文语境下的行使权利
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_94c68ecf1065_6 : Rule :=
  ⟨"任何单位和个人对危害消防安全的行为，都", "本分句依上下文确定的适用主体", "", "劝阻、制止或者向应急管理部门、消防救援机构投诉、举报", .right⟩
theorem rule_94c68ecf1065_6 (e : Evidence) :
    review check_94c68ecf1065_6 e = outcome check_94c68ecf1065_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_94c68ecf1065_6.context = .yes ∧ e.party check_94c68ecf1065_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_94c68ecf1065_6.action = .yes ∧ qualification check_94c68ecf1065_6 e = .yes :=
  review_iff check_94c68ecf1065_6 e
example : tests check_94c68ecf1065_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第三十七条（节选）　被监督检查单位应当予以配合，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_793aa82f8cb6_37 : Rule :=
  ⟨"本条适用范围与共同条件", "被监督检查单位", "", "予以配合", .duty⟩
theorem rule_793aa82f8cb6_37 (e : Evidence) :
    review check_793aa82f8cb6_37 e = outcome check_793aa82f8cb6_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_793aa82f8cb6_37.context = .yes ∧ e.party check_793aa82f8cb6_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_793aa82f8cb6_37.action = .yes ∧ qualification check_793aa82f8cb6_37 e = .yes :=
  review_iff check_793aa82f8cb6_37 e
example : tests check_793aa82f8cb6_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《甘肃省统计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b62fa6b952171
原文节选
第七条（节选）　国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象，应当真实、准确、完整、及时地提供统计调查所需的资料，拒绝、抵制弄虚作假等违法行为，
完整引文语境下的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2072d20e77dd_7 : Rule :=
  ⟨"国家机关、企业事业单位和其他组织以及个体工商户和个人等统计调查对象，", "本分句依上下文确定的适用主体", "", "真实、准确、完整、及时地提供统计调查所需的资料，拒绝、抵制弄虚作假等违法行为", .duty⟩
theorem rule_2072d20e77dd_7 (e : Evidence) :
    review check_2072d20e77dd_7 e = outcome check_2072d20e77dd_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_2072d20e77dd_7.context = .yes ∧ e.party check_2072d20e77dd_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2072d20e77dd_7.action = .yes ∧ qualification check_2072d20e77dd_7 e = .yes :=
  review_iff check_2072d20e77dd_7 e
example : tests check_2072d20e77dd_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
