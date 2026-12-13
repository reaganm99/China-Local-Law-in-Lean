import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第二十二条（节选）　经审批或者核准的勘察、设计文件不得擅自修改，
首项明确行为的禁止行为
-/
def check_847767d81c15_22 : Rule :=
  ⟨"本条适用范围与共同条件", "经审批或者核准的勘察、设计文件", "", "擅自修改", .ban⟩
theorem rule_847767d81c15_22 (e : Evidence) :
    review check_847767d81c15_22 e = outcome check_847767d81c15_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_847767d81c15_22.context = .yes ∧ e.party check_847767d81c15_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_847767d81c15_22.action = .yes ∧ qualification check_847767d81c15_22 e = .yes :=
  review_iff check_847767d81c15_22 e
example : tests check_847767d81c15_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf036a27144c
原文节选
第二十五条（节选）　收到投诉、举报的部门应当依法及时处理并对投诉人、举报人的相关信息保密，
首项明确行为的履行义务
-/
def check_b9bc408a4d77_25 : Rule :=
  ⟨"本条适用范围与共同条件", "收到投诉、举报的部门", "依法及时", "处理并对投诉人、举报人的相关信息保密", .duty⟩
theorem rule_b9bc408a4d77_25 (e : Evidence) :
    review check_b9bc408a4d77_25 e = outcome check_b9bc408a4d77_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_b9bc408a4d77_25.context = .yes ∧ e.party check_b9bc408a4d77_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b9bc408a4d77_25.action = .yes ∧ qualification check_b9bc408a4d77_25 e = .yes :=
  review_iff check_b9bc408a4d77_25 e
example : tests check_b9bc408a4d77_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第四十条（节选）　省人民政府应当统筹推进数字政府建设，
首项明确行为的履行义务
-/
def check_dfdc5c01499e_40 : Rule :=
  ⟨"本条适用范围与共同条件", "省人民政府", "", "统筹推进数字政府建设", .duty⟩
theorem rule_dfdc5c01499e_40 (e : Evidence) :
    review check_dfdc5c01499e_40 e = outcome check_dfdc5c01499e_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_dfdc5c01499e_40.context = .yes ∧ e.party check_dfdc5c01499e_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dfdc5c01499e_40.action = .yes ∧ qualification check_dfdc5c01499e_40 e = .yes :=
  review_iff check_dfdc5c01499e_40 e
example : tests check_dfdc5c01499e_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4715c054a
原文节选
第十六条（节选）　民族乡一般不得撤销或者合并，
首项明确行为的禁止行为
-/
def check_35fdb7b54d77_16 : Rule :=
  ⟨"民族乡一般", "本分句依上下文确定的适用主体", "", "撤销或者合并", .ban⟩
theorem rule_35fdb7b54d77_16 (e : Evidence) :
    review check_35fdb7b54d77_16 e = outcome check_35fdb7b54d77_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_35fdb7b54d77_16.context = .yes ∧ e.party check_35fdb7b54d77_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_35fdb7b54d77_16.action = .yes ∧ qualification check_35fdb7b54d77_16 e = .yes :=
  review_iff check_35fdb7b54d77_16 e
example : tests check_35fdb7b54d77_16 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d084025a94
原文节选
第三十八条（节选）　公共图书馆应当做好文献信息的保存和保护工作，
首项明确行为的履行义务
-/
def check_3b1abaed1961_38 : Rule :=
  ⟨"公共图书馆", "本分句依上下文确定的适用主体", "", "做好文献信息的保存和保护工作", .duty⟩
theorem rule_3b1abaed1961_38 (e : Evidence) :
    review check_3b1abaed1961_38 e = outcome check_3b1abaed1961_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_3b1abaed1961_38.context = .yes ∧ e.party check_3b1abaed1961_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3b1abaed1961_38.action = .yes ∧ qualification check_3b1abaed1961_38 e = .yes :=
  review_iff check_3b1abaed1961_38 e
example : tests check_3b1abaed1961_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第二十二条（节选）　公证员办理公证，凭公证机构出具的专用介绍信和公证员执业证，有权就公证事项进行调查，
首项明确行为的行使权利
-/
def check_a9b8c7ab3dbf_22 : Rule :=
  ⟨"公证员办理公证，凭公证机构出具的专用介绍信和公证员执业证，", "本分句依上下文确定的适用主体", "", "就公证事项进行调查", .right⟩
theorem rule_a9b8c7ab3dbf_22 (e : Evidence) :
    review check_a9b8c7ab3dbf_22 e = outcome check_a9b8c7ab3dbf_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9b8c7ab3dbf_22.context = .yes ∧ e.party check_a9b8c7ab3dbf_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9b8c7ab3dbf_22.action = .yes ∧ qualification check_a9b8c7ab3dbf_22 e = .yes :=
  review_iff check_a9b8c7ab3dbf_22 e
example : tests check_a9b8c7ab3dbf_22 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第五十五条（节选）　用于公路监督检查的专用车辆应当按照国家规定设置统一标志和示警灯，
首项明确行为的履行义务
-/
def check_fe13ece2359a_55 : Rule :=
  ⟨"用于公路监督检查的专用车辆", "本分句依上下文确定的适用主体", "", "按照国家规定设置统一标志和示警灯", .duty⟩
theorem rule_fe13ece2359a_55 (e : Evidence) :
    review check_fe13ece2359a_55 e = outcome check_fe13ece2359a_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_fe13ece2359a_55.context = .yes ∧ e.party check_fe13ece2359a_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fe13ece2359a_55.action = .yes ∧ qualification check_fe13ece2359a_55 e = .yes :=
  review_iff check_fe13ece2359a_55 e
example : tests check_fe13ece2359a_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第十四条（节选）　乡镇人民政府、街道办事处（社区服务管理机构）应当充分利用社会治安综合治理工作机制，
首项明确行为的履行义务
-/
def check_3bca8d2c5830_14 : Rule :=
  ⟨"乡镇人民政府、街道办事处（社区服务管理机构）", "本分句依上下文确定的适用主体", "", "充分利用社会治安综合治理工作机制", .duty⟩
theorem rule_3bca8d2c5830_14 (e : Evidence) :
    review check_3bca8d2c5830_14 e = outcome check_3bca8d2c5830_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bca8d2c5830_14.context = .yes ∧ e.party check_3bca8d2c5830_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bca8d2c5830_14.action = .yes ∧ qualification check_3bca8d2c5830_14 e = .yes :=
  review_iff check_3bca8d2c5830_14 e
example : tests check_3bca8d2c5830_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172176a13c70692
原文节选
第二十六条（节选）　公安机关在实施告诫时，可以邀请村（居）民委员会、妇联等单位参加，
首项明确行为的选择办理
-/
def check_3bca8d2c5830_26 : Rule :=
  ⟨"公安机关在实施告诫时，", "本分句依上下文确定的适用主体", "", "邀请村（居）民委员会、妇联等单位参加", .choice⟩
theorem rule_3bca8d2c5830_26 (e : Evidence) :
    review check_3bca8d2c5830_26 e = outcome check_3bca8d2c5830_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_3bca8d2c5830_26.context = .yes ∧ e.party check_3bca8d2c5830_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3bca8d2c5830_26.action = .yes ∧ qualification check_3bca8d2c5830_26 e = .yes :=
  review_iff check_3bca8d2c5830_26 e
example : tests check_3bca8d2c5830_26 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第二十二条（节选）　建筑物安装使用空调器、冷却塔、抽风机、发电机、水泵以及住宅区域的配电、供排水等公用设施、设备，应当合理设置，
首项明确行为的履行义务
-/
def check_b581e6e7ef0b_22 : Rule :=
  ⟨"建筑物安装使用空调器、冷却塔、抽风机、发电机、水泵以及住宅区域的配电、供排水等公用设施、设备，", "本分句依上下文确定的适用主体", "", "合理设置", .duty⟩
theorem rule_b581e6e7ef0b_22 (e : Evidence) :
    review check_b581e6e7ef0b_22 e = outcome check_b581e6e7ef0b_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b581e6e7ef0b_22.context = .yes ∧ e.party check_b581e6e7ef0b_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b581e6e7ef0b_22.action = .yes ∧ qualification check_b581e6e7ef0b_22 e = .yes :=
  review_iff check_b581e6e7ef0b_22 e
example : tests check_b581e6e7ef0b_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省国有林场条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301699e463e6e6964
原文节选
第十七条（节选）　县级以上人民政府林业主管部门应当运用大数据等信息技术建立国有林场森林资源数据监测管理体系，
首项明确行为的履行义务
-/
def check_d2f6205bd09d_17 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府林业主管部门", "", "运用大数据等信息技术建立国有林场森林资源数据监测管理体系", .duty⟩
theorem rule_d2f6205bd09d_17 (e : Evidence) :
    review check_d2f6205bd09d_17 e = outcome check_d2f6205bd09d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2f6205bd09d_17.context = .yes ∧ e.party check_d2f6205bd09d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2f6205bd09d_17.action = .yes ∧ qualification check_d2f6205bd09d_17 e = .yes :=
  review_iff check_d2f6205bd09d_17 e
example : tests check_d2f6205bd09d_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第二十三条（节选）　向省人民代表大会常务委员会提出法规案，提案人应当在常务委员会会议召开的三十日前将法规案提交省人民代表大会常务委员会，
首项明确行为的履行义务
-/
def check_3f94a88eb82f_23 : Rule :=
  ⟨"向省人民代表大会常务委员会提出法规案，提案人", "本分句依上下文确定的适用主体", "", "在常务委员会会议召开的三十日前将法规案提交省人民代表大会常务委员会", .duty⟩
theorem rule_3f94a88eb82f_23 (e : Evidence) :
    review check_3f94a88eb82f_23 e = outcome check_3f94a88eb82f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_3f94a88eb82f_23.context = .yes ∧ e.party check_3f94a88eb82f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3f94a88eb82f_23.action = .yes ∧ qualification check_3f94a88eb82f_23 e = .yes :=
  review_iff check_3f94a88eb82f_23 e
example : tests check_3f94a88eb82f_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第五条（节选）　大数据安全保障工作应当围绕国家大数据战略和省大数据战略行动实施，
首项明确行为的履行义务
-/
def check_a29264758ec6_5 : Rule :=
  ⟨"本条适用范围与共同条件", "大数据安全保障工作", "", "围绕国家大数据战略和省大数据战略行动实施", .duty⟩
theorem rule_a29264758ec6_5 (e : Evidence) :
    review check_a29264758ec6_5 e = outcome check_a29264758ec6_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_a29264758ec6_5.context = .yes ∧ e.party check_a29264758ec6_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a29264758ec6_5.action = .yes ∧ qualification check_a29264758ec6_5 e = .yes :=
  review_iff check_a29264758ec6_5 e
example : tests check_a29264758ec6_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第十二条（节选）　自然资源、水行政部门应当对学校及其周边进行地质灾害、洪涝灾害危险性评估，
首项明确行为的履行义务
-/
def check_df810be7c986_12 : Rule :=
  ⟨"本条适用范围与共同条件", "自然资源、水行政部门", "", "对学校及其周边进行地质灾害、洪涝灾害危险性评估", .duty⟩
theorem rule_df810be7c986_12 (e : Evidence) :
    review check_df810be7c986_12 e = outcome check_df810be7c986_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_df810be7c986_12.context = .yes ∧ e.party check_df810be7c986_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df810be7c986_12.action = .yes ∧ qualification check_df810be7c986_12 e = .yes :=
  review_iff check_df810be7c986_12 e
example : tests check_df810be7c986_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c8a36846f8
原文节选
第二十八条（节选）　学生人身伤害事故纠纷调解委员会在调解学生人身伤害纠纷过程中，发现纠纷有可能激化的，应当采取相应的预防措施，
首项明确行为的履行义务
-/
def check_df810be7c986_28 : Rule :=
  ⟨"学生人身伤害事故纠纷调解委员会在调解学生人身伤害纠纷过程中，发现纠纷有可能激化的，", "本分句依上下文确定的适用主体", "", "采取相应的预防措施", .duty⟩
theorem rule_df810be7c986_28 (e : Evidence) :
    review check_df810be7c986_28 e = outcome check_df810be7c986_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_df810be7c986_28.context = .yes ∧ e.party check_df810be7c986_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df810be7c986_28.action = .yes ∧ qualification check_df810be7c986_28 e = .yes :=
  review_iff check_df810be7c986_28 e
example : tests check_df810be7c986_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6b87f3a5b60
原文节选
第三十八条（节选）　从业人员发现事故隐患应当停止操作、采取措施解决，
首项明确行为的履行义务
-/
def check_440172a91365_38 : Rule :=
  ⟨"从业人员发现事故隐患", "本分句依上下文确定的适用主体", "", "停止操作、采取措施解决", .duty⟩
theorem rule_440172a91365_38 (e : Evidence) :
    review check_440172a91365_38 e = outcome check_440172a91365_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_440172a91365_38.context = .yes ∧ e.party check_440172a91365_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_440172a91365_38.action = .yes ∧ qualification check_440172a91365_38 e = .yes :=
  review_iff check_440172a91365_38 e
example : tests check_440172a91365_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第二十四条（节选）　上级国家机关应当帮助民族自治地方制定防灾救灾应急预案，
首项明确行为的履行义务
-/
def check_3c5c2a096c79_24 : Rule :=
  ⟨"本条适用范围与共同条件", "上级国家机关", "", "帮助民族自治地方制定防灾救灾应急预案", .duty⟩
theorem rule_3c5c2a096c79_24 (e : Evidence) :
    review check_3c5c2a096c79_24 e = outcome check_3c5c2a096c79_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c5c2a096c79_24.context = .yes ∧ e.party check_3c5c2a096c79_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c5c2a096c79_24.action = .yes ∧ qualification check_3c5c2a096c79_24 e = .yes :=
  review_iff check_3c5c2a096c79_24 e
example : tests check_3c5c2a096c79_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae0dd2614d6
原文节选
第十六条（节选）　开采矿藏或者建设地下工程，对水资源造成破坏的，采矿单位或者建设单位应当采取补救措施，
首项明确行为的履行义务
-/
def check_76fa98a93921_16 : Rule :=
  ⟨"开采矿藏或者建设地下工程，对水资源造成破坏的", "采矿单位或者建设单位", "", "采取补救措施", .duty⟩
theorem rule_76fa98a93921_16 (e : Evidence) :
    review check_76fa98a93921_16 e = outcome check_76fa98a93921_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_76fa98a93921_16.context = .yes ∧ e.party check_76fa98a93921_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76fa98a93921_16.action = .yes ∧ qualification check_76fa98a93921_16 e = .yes :=
  review_iff check_76fa98a93921_16 e
example : tests check_76fa98a93921_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第五十五条（节选）　建设工程承包人应当采取措施保护施工现场范围内的公共设施和毗邻建筑物、构筑物，
首项明确行为的履行义务
-/
def check_314e16b7b217_55 : Rule :=
  ⟨"本条适用范围与共同条件", "建设工程承包人", "", "采取措施保护施工现场范围内的公共设施和毗邻建筑物、构筑物", .duty⟩
theorem rule_314e16b7b217_55 (e : Evidence) :
    review check_314e16b7b217_55 e = outcome check_314e16b7b217_55.mode true ↔ e.sameEvent = true ∧
    e.applies check_314e16b7b217_55.context = .yes ∧ e.party check_314e16b7b217_55.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_314e16b7b217_55.action = .yes ∧ qualification check_314e16b7b217_55 e = .yes :=
  review_iff check_314e16b7b217_55 e
example : tests check_314e16b7b217_55 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第十二条（节选）　依法应当进行招标的项目，
首项明确行为的履行义务
-/
def check_f3c80488bb5b_12 : Rule :=
  ⟨"依法", "本分句依上下文确定的适用主体", "", "进行招标的项目", .duty⟩
theorem rule_f3c80488bb5b_12 (e : Evidence) :
    review check_f3c80488bb5b_12 e = outcome check_f3c80488bb5b_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3c80488bb5b_12.context = .yes ∧ e.party check_f3c80488bb5b_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3c80488bb5b_12.action = .yes ∧ qualification check_f3c80488bb5b_12 e = .yes :=
  review_iff check_f3c80488bb5b_12 e
example : tests check_f3c80488bb5b_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017842d9f0535ad7
原文节选
第十二条（节选）　行政机关应当对本部门共享开放数据设置标识，
首项明确行为的履行义务
-/
def check_edf5d9e01731_12 : Rule :=
  ⟨"本条适用范围与共同条件", "行政机关", "", "对本部门共享开放数据设置标识", .duty⟩
theorem rule_edf5d9e01731_12 (e : Evidence) :
    review check_edf5d9e01731_12 e = outcome check_edf5d9e01731_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_edf5d9e01731_12.context = .yes ∧ e.party check_edf5d9e01731_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_edf5d9e01731_12.action = .yes ∧ qualification check_edf5d9e01731_12 e = .yes :=
  review_iff check_edf5d9e01731_12 e
example : tests check_edf5d9e01731_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf57dcd64c6d
原文节选
第三十条（节选）　经营者应当在森林公园管理组织的指导下，
首项明确行为的履行义务
-/
def check_3449659e2555_30 : Rule :=
  ⟨"本条适用范围与共同条件", "经营者", "", "在森林公园管理组织的指导下", .duty⟩
theorem rule_3449659e2555_30 (e : Evidence) :
    review check_3449659e2555_30 e = outcome check_3449659e2555_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_3449659e2555_30.context = .yes ∧ e.party check_3449659e2555_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3449659e2555_30.action = .yes ∧ qualification check_3449659e2555_30 e = .yes :=
  review_iff check_3449659e2555_30 e
example : tests check_3449659e2555_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第四条（节选）　各级人民政府应当逐级签订森林防火责任书，
首项明确行为的履行义务
-/
def check_ac5a545a3520_4 : Rule :=
  ⟨"本条适用范围与共同条件", "各级人民政府", "逐级", "签订森林防火责任书", .duty⟩
theorem rule_ac5a545a3520_4 (e : Evidence) :
    review check_ac5a545a3520_4 e = outcome check_ac5a545a3520_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac5a545a3520_4.context = .yes ∧ e.party check_ac5a545a3520_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac5a545a3520_4.action = .yes ∧ qualification check_ac5a545a3520_4 e = .yes :=
  review_iff check_ac5a545a3520_4 e
example : tests check_ac5a545a3520_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第二十五条（节选）　铁路、电力线路、通信线路、石油天然气管道的森林防火责任单位，应当在森林火灾危险地段设置固定的森林防火安全警示标志，
首项明确行为的履行义务
-/
def check_ac5a545a3520_25 : Rule :=
  ⟨"铁路、电力线路、通信线路、石油天然气管道的森林防火责任单位，", "本分句依上下文确定的适用主体", "", "在森林火灾危险地段设置固定的森林防火安全警示标志", .duty⟩
theorem rule_ac5a545a3520_25 (e : Evidence) :
    review check_ac5a545a3520_25 e = outcome check_ac5a545a3520_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ac5a545a3520_25.context = .yes ∧ e.party check_ac5a545a3520_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ac5a545a3520_25.action = .yes ∧ qualification check_ac5a545a3520_25 e = .yes :=
  review_iff check_ac5a545a3520_25 e
example : tests check_ac5a545a3520_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省民族乡保护和发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b75056e72
原文节选
第七条（节选）　民族乡一般不得撤销或者合并，
首项明确行为的禁止行为
-/
def check_ed8ac5f24ffd_7 : Rule :=
  ⟨"民族乡一般", "本分句依上下文确定的适用主体", "", "撤销或者合并", .ban⟩
theorem rule_ed8ac5f24ffd_7 (e : Evidence) :
    review check_ed8ac5f24ffd_7 e = outcome check_ed8ac5f24ffd_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed8ac5f24ffd_7.context = .yes ∧ e.party check_ed8ac5f24ffd_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed8ac5f24ffd_7.action = .yes ∧ qualification check_ed8ac5f24ffd_7 e = .yes :=
  review_iff check_ed8ac5f24ffd_7 e
example : tests check_ed8ac5f24ffd_7 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第十二条（节选）　经营者应当采用通俗易懂的方式，
首项明确行为的履行义务
-/
def check_e89378e5bdcf_12 : Rule :=
  ⟨"本条适用范围与共同条件", "经营者", "", "采用通俗易懂的方式", .duty⟩
theorem rule_e89378e5bdcf_12 (e : Evidence) :
    review check_e89378e5bdcf_12 e = outcome check_e89378e5bdcf_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_e89378e5bdcf_12.context = .yes ∧ e.party check_e89378e5bdcf_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e89378e5bdcf_12.action = .yes ∧ qualification check_e89378e5bdcf_12 e = .yes :=
  review_iff check_e89378e5bdcf_12 e
example : tests check_e89378e5bdcf_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第三十条（节选）　美容、美发、美体、保健经营者，应当使用、销售符合国家有关产品质量和安全卫生规定、标准的材料和用品，
首项明确行为的履行义务
-/
def check_e89378e5bdcf_30 : Rule :=
  ⟨"美容、美发、美体、保健经营者，", "本分句依上下文确定的适用主体", "", "使用、销售符合国家有关产品质量和安全卫生规定、标准的材料和用品", .duty⟩
theorem rule_e89378e5bdcf_30 (e : Evidence) :
    review check_e89378e5bdcf_30 e = outcome check_e89378e5bdcf_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_e89378e5bdcf_30.context = .yes ∧ e.party check_e89378e5bdcf_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e89378e5bdcf_30.action = .yes ∧ qualification check_e89378e5bdcf_30 e = .yes :=
  review_iff check_e89378e5bdcf_30 e
example : tests check_e89378e5bdcf_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第十九条（节选）　机关、团体、企业、事业等单位应当坚持安全自查、隐患自改、责任自负，
首项明确行为的履行义务
-/
def check_662daf1c56b6_19 : Rule :=
  ⟨"本条适用范围与共同条件", "机关、团体、企业、事业等单位", "", "坚持安全自查、隐患自改、责任自负", .duty⟩
theorem rule_662daf1c56b6_19 (e : Evidence) :
    review check_662daf1c56b6_19 e = outcome check_662daf1c56b6_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_662daf1c56b6_19.context = .yes ∧ e.party check_662daf1c56b6_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_662daf1c56b6_19.action = .yes ∧ qualification check_662daf1c56b6_19 e = .yes :=
  review_iff check_662daf1c56b6_19 e
example : tests check_662daf1c56b6_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第三十五条（节选）　城乡自建房用作生产、经营用途的，居住区域与生产、经营区域应当实施防火分隔，
首项明确行为的履行义务
-/
def check_662daf1c56b6_35 : Rule :=
  ⟨"城乡自建房用作生产、经营用途的，居住区域与生产、经营区域", "本分句依上下文确定的适用主体", "", "实施防火分隔", .duty⟩
theorem rule_662daf1c56b6_35 (e : Evidence) :
    review check_662daf1c56b6_35 e = outcome check_662daf1c56b6_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_662daf1c56b6_35.context = .yes ∧ e.party check_662daf1c56b6_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_662daf1c56b6_35.action = .yes ∧ qualification check_662daf1c56b6_35 e = .yes :=
  review_iff check_662daf1c56b6_35 e
example : tests check_662daf1c56b6_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05adc7d1b5e9c
原文节选
第二十六条（节选）　县级以上人民政府林业、农业等有关行政主管部门应当对批准引进的外来生物物种、生物新品种进行跟踪监测，
首项明确行为的履行义务
-/
def check_e9596a42e5c3_26 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上人民政府林业、农业等有关行政主管部门", "", "对批准引进的外来生物物种、生物新品种进行跟踪监测", .duty⟩
theorem rule_e9596a42e5c3_26 (e : Evidence) :
    review check_e9596a42e5c3_26 e = outcome check_e9596a42e5c3_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_e9596a42e5c3_26.context = .yes ∧ e.party check_e9596a42e5c3_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e9596a42e5c3_26.action = .yes ∧ qualification check_e9596a42e5c3_26 e = .yes :=
  review_iff check_e9596a42e5c3_26 e
example : tests check_e9596a42e5c3_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第十条（节选）　畜禽定点屠宰场（点）的选址，应当符合国土空间规划，
首项明确行为的履行义务
-/
def check_a05095de9da9_10 : Rule :=
  ⟨"畜禽定点屠宰场（点）的选址，", "本分句依上下文确定的适用主体", "", "符合国土空间规划", .duty⟩
theorem rule_a05095de9da9_10 (e : Evidence) :
    review check_a05095de9da9_10 e = outcome check_a05095de9da9_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_a05095de9da9_10.context = .yes ∧ e.party check_a05095de9da9_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a05095de9da9_10.action = .yes ∧ qualification check_a05095de9da9_10 e = .yes :=
  review_iff check_a05095de9da9_10 e
example : tests check_a05095de9da9_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第三十六条（节选）　工作中发现的有关矛盾纠纷化解涉及的社会治理问题，人民法院可以通过依法提出司法建议，
首项明确行为的选择办理
-/
def check_5c30ecbae853_36 : Rule :=
  ⟨"工作中发现的有关矛盾纠纷化解涉及的社会治理问题", "人民法院", "", "通过依法提出司法建议", .choice⟩
theorem rule_5c30ecbae853_36 (e : Evidence) :
    review check_5c30ecbae853_36 e = outcome check_5c30ecbae853_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c30ecbae853_36.context = .yes ∧ e.party check_5c30ecbae853_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c30ecbae853_36.action = .yes ∧ qualification check_5c30ecbae853_36 e = .yes :=
  review_iff check_5c30ecbae853_36 e
example : tests check_5c30ecbae853_36 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第七条（节选）　主流媒体应当每年安排一定版面或者时段免费刊登、播放禁毒公益广告，
首项明确行为的履行义务
-/
def check_e776f1680922_7 : Rule :=
  ⟨"主流媒体", "本分句依上下文确定的适用主体", "", "每年安排一定版面或者时段免费刊登、播放禁毒公益广告", .duty⟩
theorem rule_e776f1680922_7 (e : Evidence) :
    review check_e776f1680922_7 e = outcome check_e776f1680922_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_e776f1680922_7.context = .yes ∧ e.party check_e776f1680922_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e776f1680922_7.action = .yes ∧ qualification check_e776f1680922_7 e = .yes :=
  review_iff check_e776f1680922_7 e
example : tests check_e776f1680922_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第三十二条（节选）　娱乐场所及餐饮、住宿、洗浴、会所等服务业的经营者、管理者应当加强对本单位员工的禁毒教育，
首项明确行为的履行义务
-/
def check_e776f1680922_32 : Rule :=
  ⟨"娱乐场所及餐饮、住宿、洗浴、会所等服务业的经营者、管理者", "本分句依上下文确定的适用主体", "", "加强对本单位员工的禁毒教育", .duty⟩
theorem rule_e776f1680922_32 (e : Evidence) :
    review check_e776f1680922_32 e = outcome check_e776f1680922_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_e776f1680922_32.context = .yes ∧ e.party check_e776f1680922_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e776f1680922_32.action = .yes ∧ qualification check_e776f1680922_32 e = .yes :=
  review_iff check_e776f1680922_32 e
example : tests check_e776f1680922_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第三十三条（节选）　货物托运、提取的单据及验视、登记的记录应当留存90日备查，
首项明确行为的履行义务
-/
def check_e776f1680922_33 : Rule :=
  ⟨"本条适用范围与共同条件", "货物托运、提取的单据及验视、登记的记录", "", "留存90日备查", .duty⟩
theorem rule_e776f1680922_33 (e : Evidence) :
    review check_e776f1680922_33 e = outcome check_e776f1680922_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_e776f1680922_33.context = .yes ∧ e.party check_e776f1680922_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e776f1680922_33.action = .yes ∧ qualification check_e776f1680922_33 e = .yes :=
  review_iff check_e776f1680922_33 e
example : tests check_e776f1680922_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第二十六条（节选）　县级以上人民政府统计机构、有关部门及其委托开展统计调查的社会调查机构和其他社会力量，应当执行国家有关统计资料保密管理的规定，
首项明确行为的履行义务
-/
def check_5cb2b48239ab_26 : Rule :=
  ⟨"县级以上人民政府统计机构、有关部门及其委托开展统计调查的社会调查机构和其他社会力量，", "本分句依上下文确定的适用主体", "", "执行国家有关统计资料保密管理的规定", .duty⟩
theorem rule_5cb2b48239ab_26 (e : Evidence) :
    review check_5cb2b48239ab_26 e = outcome check_5cb2b48239ab_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_5cb2b48239ab_26.context = .yes ∧ e.party check_5cb2b48239ab_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5cb2b48239ab_26.action = .yes ∧ qualification check_5cb2b48239ab_26 e = .yes :=
  review_iff check_5cb2b48239ab_26 e
example : tests check_5cb2b48239ab_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第五十九条（节选）　新建的工程项目选址，应当符合灾后恢复重建规划和抗灾设防要求，
首项明确行为的履行义务
-/
def check_46c6e8b741f1_59 : Rule :=
  ⟨"新建的工程项目选址，", "本分句依上下文确定的适用主体", "", "符合灾后恢复重建规划和抗灾设防要求", .duty⟩
theorem rule_46c6e8b741f1_59 (e : Evidence) :
    review check_46c6e8b741f1_59 e = outcome check_46c6e8b741f1_59.mode true ↔ e.sameEvent = true ∧
    e.applies check_46c6e8b741f1_59.context = .yes ∧ e.party check_46c6e8b741f1_59.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_46c6e8b741f1_59.action = .yes ∧ qualification check_46c6e8b741f1_59 e = .yes :=
  review_iff check_46c6e8b741f1_59 e
example : tests check_46c6e8b741f1_59 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第十四条（节选）　供水单位应当对计量设施定期检查、维护和轮换，
首项明确行为的履行义务
-/
def check_ee156d4894e9_14 : Rule :=
  ⟨"本条适用范围与共同条件", "供水单位", "", "对计量设施定期检查、维护和轮换", .duty⟩
theorem rule_ee156d4894e9_14 (e : Evidence) :
    review check_ee156d4894e9_14 e = outcome check_ee156d4894e9_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_ee156d4894e9_14.context = .yes ∧ e.party check_ee156d4894e9_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ee156d4894e9_14.action = .yes ∧ qualification check_ee156d4894e9_14 e = .yes :=
  review_iff check_ee156d4894e9_14 e
example : tests check_ee156d4894e9_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第三十一条（节选）　地震灾区异地新建的城镇、乡村和重建工程的选址，应当符合恢复重建规划和抗震设防、防灾减灾要求，
首项明确行为的履行义务
-/
def check_b1002372d816_31 : Rule :=
  ⟨"地震灾区异地新建的城镇、乡村和重建工程的选址，", "本分句依上下文确定的适用主体", "", "符合恢复重建规划和抗震设防、防灾减灾要求", .duty⟩
theorem rule_b1002372d816_31 (e : Evidence) :
    review check_b1002372d816_31 e = outcome check_b1002372d816_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1002372d816_31.context = .yes ∧ e.party check_b1002372d816_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1002372d816_31.action = .yes ∧ qualification check_b1002372d816_31 e = .yes :=
  review_iff check_b1002372d816_31 e
example : tests check_b1002372d816_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
