import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第十三条（节选）　禁止违反净月潭风景区规划，在净月潭风景区内建设宾馆、培训中心、疗（休）养院、养老院、度假山庄、会所、住宅以及与生态环境保护无关的建筑物、构筑物。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_af72032b615f_13 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "违反净月潭风景区规划，在净月潭风景区内建设宾馆、培训中心、疗（休）养院、养老院、度假山庄、会所、住宅以及与生态环境保护无关的建筑物、构筑物", .ban⟩
theorem rule_af72032b615f_13 (e : Evidence) :
    review check_af72032b615f_13 e = outcome check_af72032b615f_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_af72032b615f_13.context = .yes ∧ e.party check_af72032b615f_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af72032b615f_13.action = .yes ∧ qualification check_af72032b615f_13 e = .yes :=
  review_iff check_af72032b615f_13 e
example : tests check_af72032b615f_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第二十七条（节选）　禁止在净月潭风景区内进行开山、采石、开矿等破坏景观、植被和地形地貌的活动；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_af72032b615f_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在净月潭风景区内进行开山、采石、开矿等破坏景观、植被和地形地貌的活动", .ban⟩
theorem rule_af72032b615f_27 (e : Evidence) :
    review check_af72032b615f_27 e = outcome check_af72032b615f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_af72032b615f_27.context = .yes ∧ e.party check_af72032b615f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_af72032b615f_27.action = .yes ∧ qualification check_af72032b615f_27 e = .yes :=
  review_iff check_af72032b615f_27 e
example : tests check_af72032b615f_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长春市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128175b9257ed
原文节选
第二十二条（节选）　市专利管理部门应当在收到请求书之日起7日内，作出是否立案受理的书面决定并送达请求人；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d78400280e99_22 : Rule :=
  ⟨"本条适用范围与共同条件", "市专利管理部门", "", "在收到请求书之日起7日内，作出是否立案受理的书面决定并送达请求人", .duty⟩
theorem rule_d78400280e99_22 (e : Evidence) :
    review check_d78400280e99_22 e = outcome check_d78400280e99_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_d78400280e99_22.context = .yes ∧ e.party check_d78400280e99_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d78400280e99_22.action = .yes ∧ qualification check_d78400280e99_22 e = .yes :=
  review_iff check_d78400280e99_22 e
example : tests check_d78400280e99_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市保护老年人合法权益条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282258096443
原文节选
第十八条（节选）　对农村老年人应当免除义务工和统筹提留款项，免除部分由社会劳动人口共同分担。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_80470668d3a0_18 : Rule :=
  ⟨"对农村老年人", "本分句依上下文确定的适用主体", "", "免除义务工和统筹提留款项，免除部分由社会劳动人口共同分担", .duty⟩
theorem rule_80470668d3a0_18 (e : Evidence) :
    review check_80470668d3a0_18 e = outcome check_80470668d3a0_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_80470668d3a0_18.context = .yes ∧ e.party check_80470668d3a0_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80470668d3a0_18.action = .yes ∧ qualification check_80470668d3a0_18 e = .yes :=
  review_iff check_80470668d3a0_18 e
example : tests check_80470668d3a0_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第十九条（节选）　未经法定程序，任何组织和个人不得擅自改变养老服务设施建设用地用途，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1f7058b70cb9_19 : Rule :=
  ⟨"未经法定程序", "任何组织和个人", "", "擅自改变养老服务设施建设用地用途", .ban⟩
theorem rule_1f7058b70cb9_19 (e : Evidence) :
    review check_1f7058b70cb9_19 e = outcome check_1f7058b70cb9_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_1f7058b70cb9_19.context = .yes ∧ e.party check_1f7058b70cb9_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1f7058b70cb9_19.action = .yes ∧ qualification check_1f7058b70cb9_19 e = .yes :=
  review_iff check_1f7058b70cb9_19 e
example : tests check_1f7058b70cb9_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第三十三条（节选）　产生环境噪声的生产、施工、营业场所以及公园、广场等公共场所的边界噪声排放应当符合国家和地方标准;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0b4d06f02c98_33 : Rule :=
  ⟨"产生环境噪声的生产、施工、营业场所以及公园、广场等公共场所的边界噪声排放", "本分句依上下文确定的适用主体", "", "符合国家和地方标准", .duty⟩
theorem rule_0b4d06f02c98_33 (e : Evidence) :
    review check_0b4d06f02c98_33 e = outcome check_0b4d06f02c98_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b4d06f02c98_33.context = .yes ∧ e.party check_0b4d06f02c98_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b4d06f02c98_33.action = .yes ∧ qualification check_0b4d06f02c98_33 e = .yes :=
  review_iff check_0b4d06f02c98_33 e
example : tests check_0b4d06f02c98_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第二条（节选）　在城市规划区内使用市政供水和自建设施供水的单位和个人（农业生产使用自建设施供水的除外），必须遵守本条例。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fcab172d4a99_2 : Rule :=
  ⟨"在城市规划区内使用市政供水和自建设施供水的单位和个人（农业生产使用自建设施供水的除外），", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_fcab172d4a99_2 (e : Evidence) :
    review check_fcab172d4a99_2 e = outcome check_fcab172d4a99_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_fcab172d4a99_2.context = .yes ∧ e.party check_fcab172d4a99_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fcab172d4a99_2.action = .yes ∧ qualification check_fcab172d4a99_2 e = .yes :=
  review_iff check_fcab172d4a99_2 e
example : tests check_fcab172d4a99_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第三十五条（节选）　市、县（市）区人民政府应当提供免费婚检服务，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9f45e7c83c59_35 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市）区人民政府", "", "提供免费婚检服务", .duty⟩
theorem rule_9f45e7c83c59_35 (e : Evidence) :
    review check_9f45e7c83c59_35 e = outcome check_9f45e7c83c59_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f45e7c83c59_35.context = .yes ∧ e.party check_9f45e7c83c59_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f45e7c83c59_35.action = .yes ∧ qualification check_9f45e7c83c59_35 e = .yes :=
  review_iff check_9f45e7c83c59_35 e
example : tests check_9f45e7c83c59_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第七十九条（节选）　因当事人隐瞒有关情况，提交错误、虚假材料，或者唆使他人冒充权利人申请登记，给他人造成损害的，应当依法承担赔偿责任;
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d00e61dcbfa1_79 : Rule :=
  ⟨"因当事人隐瞒有关情况，提交错误、虚假材料，或者唆使他人冒充权利人申请登记，给他人造成损害的，", "本分句依上下文确定的适用主体", "", "依法承担赔偿责任", .duty⟩
theorem rule_d00e61dcbfa1_79 (e : Evidence) :
    review check_d00e61dcbfa1_79 e = outcome check_d00e61dcbfa1_79.mode true ↔ e.sameEvent = true ∧
    e.applies check_d00e61dcbfa1_79.context = .yes ∧ e.party check_d00e61dcbfa1_79.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d00e61dcbfa1_79.action = .yes ∧ qualification check_d00e61dcbfa1_79 e = .yes :=
  review_iff check_d00e61dcbfa1_79 e
example : tests check_d00e61dcbfa1_79 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文节选
第十一条（节选）　畜牧兽医主管部门应当定期对应急处理预备队进行技术培训和应急演练。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_415d0b1a74dd_11 : Rule :=
  ⟨"本条适用范围与共同条件", "畜牧兽医主管部门", "", "定期对应急处理预备队进行技术培训和应急演练", .duty⟩
theorem rule_415d0b1a74dd_11 (e : Evidence) :
    review check_415d0b1a74dd_11 e = outcome check_415d0b1a74dd_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_415d0b1a74dd_11.context = .yes ∧ e.party check_415d0b1a74dd_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_415d0b1a74dd_11.action = .yes ∧ qualification check_415d0b1a74dd_11 e = .yes :=
  review_iff check_415d0b1a74dd_11 e
example : tests check_415d0b1a74dd_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第二十三条（节选）　取水人日取水量三十立方米以上（农业取水和临时取水除外）的，应当对用水情况进行水平衡测试，定期进行复测，并如实向水行政主管部门提供有关资料。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_16ca5008cc00_23 : Rule :=
  ⟨"取水人日取水量三十立方米以上（农业取水和临时取水除外）的，", "本分句依上下文确定的适用主体", "", "对用水情况进行水平衡测试，定期进行复测，并如实向水行政主管部门提供有关资料", .duty⟩
theorem rule_16ca5008cc00_23 (e : Evidence) :
    review check_16ca5008cc00_23 e = outcome check_16ca5008cc00_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_16ca5008cc00_23.context = .yes ∧ e.party check_16ca5008cc00_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_16ca5008cc00_23.action = .yes ∧ qualification check_16ca5008cc00_23 e = .yes :=
  review_iff check_16ca5008cc00_23 e
example : tests check_16ca5008cc00_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第三十七条（节选）　有关单位和个人对野生动物保护主管部门及其行政执法人员依法进行的检查，应当给予支持和配合，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0c94c44f86b9_37 : Rule :=
  ⟨"有关单位和个人对野生动物保护主管部门及其行政执法人员依法进行的检查，", "本分句依上下文确定的适用主体", "", "给予支持和配合", .duty⟩
theorem rule_0c94c44f86b9_37 (e : Evidence) :
    review check_0c94c44f86b9_37 e = outcome check_0c94c44f86b9_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_0c94c44f86b9_37.context = .yes ∧ e.party check_0c94c44f86b9_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0c94c44f86b9_37.action = .yes ∧ qualification check_0c94c44f86b9_37 e = .yes :=
  review_iff check_0c94c44f86b9_37 e
example : tests check_0c94c44f86b9_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文节选
第十九条（节选）　公安机关不得以告诫代替治安管理处罚或者刑事处罚。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b285b05dbf89_19 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "以告诫代替治安管理处罚或者刑事处罚", .ban⟩
theorem rule_b285b05dbf89_19 (e : Evidence) :
    review check_b285b05dbf89_19 e = outcome check_b285b05dbf89_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b285b05dbf89_19.context = .yes ∧ e.party check_b285b05dbf89_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b285b05dbf89_19.action = .yes ∧ qualification check_b285b05dbf89_19 e = .yes :=
  review_iff check_b285b05dbf89_19 e
example : tests check_b285b05dbf89_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《长春莲花山生态旅游度假区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bbb8a4e5276c
原文节选
第三十条（节选）　度假区管委会可以在度假区范围内相对集中行使行政处罚权。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1be11c7ab170_30 : Rule :=
  ⟨"度假区管委会", "本分句依上下文确定的适用主体", "", "在度假区范围内相对集中行使行政处罚权", .choice⟩
theorem rule_1be11c7ab170_30 (e : Evidence) :
    review check_1be11c7ab170_30 e = outcome check_1be11c7ab170_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_1be11c7ab170_30.context = .yes ∧ e.party check_1be11c7ab170_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1be11c7ab170_30.action = .yes ∧ qualification check_1be11c7ab170_30 e = .yes :=
  review_iff check_1be11c7ab170_30 e
example : tests check_1be11c7ab170_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
