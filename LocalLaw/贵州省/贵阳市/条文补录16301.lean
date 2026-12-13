import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第十八条（节选）　对违反本规定的有关机关、市人民代表大会选举及其常委会任命的人员，市人大常委会可以根据情况作出下列处理：（一）通报批评；（二）责成书面检查；
按引导语核对前两项的归属
-/
def check_632d27a5ca05_18 : Rule :=
  ⟨"对违反本规定的有关机关、市人民代表大会选举及其常委会任命的人员，市人大常委会可以根据情况作出下列处理", .member, "通报批评", "责成书面检查"⟩
theorem rule_632d27a5ca05_18 (e : Evidence) (i : Position) :
    review check_632d27a5ca05_18 e i = .listed ↔
    e.applies check_632d27a5ca05_18 i (words check_632d27a5ca05_18 i) = .yes ∧
    e.fact check_632d27a5ca05_18 i (words check_632d27a5ca05_18 i) = .yes :=
  positive_iff check_632d27a5ca05_18 e i
example : tests check_632d27a5ca05_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第三十五条（节选）　禁止下列影响城市轨道交通运营秩序和环境卫生的行为：（一）在车站或者其他设施内擅自停放车辆、堆放杂物、摆设摊点或者派发印刷品；（二）在车站、车厢或者其他设施内吸烟（含电子烟）、随地吐痰、便溺、乱吐口香糖、乱扔果皮、纸屑等废弃物，躺卧或踩踏座席；
按引导语核对前两项禁止事项
-/
def check_eb030e4753ed_35 : Rule :=
  ⟨"禁止下列影响城市轨道交通运营秩序和环境卫生的行为", .ban, "在车站或者其他设施内擅自停放车辆、堆放杂物、摆设摊点或者派发印刷品", "在车站、车厢或者其他设施内吸烟（含电子烟）、随地吐痰、便溺、乱吐口香糖、乱扔果皮、纸屑等废弃物，躺卧或踩踏座席"⟩
theorem rule_eb030e4753ed_35 (e : Evidence) (i : Position) :
    review check_eb030e4753ed_35 e i = .prohibited ↔
    e.applies check_eb030e4753ed_35 i (words check_eb030e4753ed_35 i) = .yes ∧
    e.fact check_eb030e4753ed_35 i (words check_eb030e4753ed_35 i) = .yes :=
  positive_iff check_eb030e4753ed_35 e i
example : tests check_eb030e4753ed_35 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《贵阳市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b
原文节选
第六条（节选）　除法律、法规另有规定外，国家机关的下列公务用语应当使用普通话：（一）会议用语；（二）接待用语；
按引导语核对前两项的归属
-/
def check_85adbc4b9672_6 : Rule :=
  ⟨"除法律、法规另有规定外，国家机关的下列公务用语应当使用普通话", .member, "会议用语", "接待用语"⟩
theorem rule_85adbc4b9672_6 (e : Evidence) (i : Position) :
    review check_85adbc4b9672_6 e i = .listed ↔
    e.applies check_85adbc4b9672_6 i (words check_85adbc4b9672_6 i) = .yes ∧
    e.fact check_85adbc4b9672_6 i (words check_85adbc4b9672_6 i) = .yes :=
  positive_iff check_85adbc4b9672_6 e i
example : tests check_85adbc4b9672_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b
原文节选
第十四条（节选）　除法律、法规另有规定外，社会公共用字不得出现以下情形：（一）异体字、繁体字；（二）旧字形；
按引导语核对前两项的归属
-/
def check_85adbc4b9672_14 : Rule :=
  ⟨"除法律、法规另有规定外，社会公共用字不得出现以下情形", .member, "异体字、繁体字", "旧字形"⟩
theorem rule_85adbc4b9672_14 (e : Evidence) (i : Position) :
    review check_85adbc4b9672_14 e i = .listed ↔
    e.applies check_85adbc4b9672_14 i (words check_85adbc4b9672_14 i) = .yes ∧
    e.fact check_85adbc4b9672_14 i (words check_85adbc4b9672_14 i) = .yes :=
  positive_iff check_85adbc4b9672_14 e i
example : tests check_85adbc4b9672_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第三十条（节选）　本办法下列用语的含义是：（一）抗震设防，是指各类工程结构按照规定的可靠性要求，针对可能遭遇的地震危害性所采取的工程和非工程措施，以有效减轻地震灾害的行为。（二）抗震设防要求，是指建设工程抗御地震破坏的准则和在一定风险水准下抗震设计采用的地震烈度或者地震动参数。
按引导语核对前两项的归属
-/
def check_d8e6ea65a6e3_30 : Rule :=
  ⟨"本办法下列用语的含义是", .member, "抗震设防，是指各类工程结构按照规定的可靠性要求，针对可能遭遇的地震危害性所采取的工程和非工程措施，以有效减轻地震灾害的行为", "抗震设防要求，是指建设工程抗御地震破坏的准则和在一定风险水准下抗震设计采用的地震烈度或者地震动参数"⟩
theorem rule_d8e6ea65a6e3_30 (e : Evidence) (i : Position) :
    review check_d8e6ea65a6e3_30 e i = .listed ↔
    e.applies check_d8e6ea65a6e3_30 i (words check_d8e6ea65a6e3_30 i) = .yes ∧
    e.fact check_d8e6ea65a6e3_30 i (words check_d8e6ea65a6e3_30 i) = .yes :=
  positive_iff check_d8e6ea65a6e3_30 e i
example : tests check_d8e6ea65a6e3_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第十九条（节选）　房屋共用设施设备维修、更新、改造的范围包括下列情形：（一）电梯或者其部件需要维修或者更换的；（二）避雷设施设备不能满足安全要求的；
按引导语核对前两项的归属
-/
def check_cc57744a5e67_19 : Rule :=
  ⟨"房屋共用设施设备维修、更新、改造的范围包括下列情形", .member, "电梯或者其部件需要维修或者更换的", "避雷设施设备不能满足安全要求的"⟩
theorem rule_cc57744a5e67_19 (e : Evidence) (i : Position) :
    review check_cc57744a5e67_19 e i = .listed ↔
    e.applies check_cc57744a5e67_19 i (words check_cc57744a5e67_19 i) = .yes ∧
    e.fact check_cc57744a5e67_19 i (words check_cc57744a5e67_19 i) = .yes :=
  positive_iff check_cc57744a5e67_19 e i
example : tests check_cc57744a5e67_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第二十八条（节选）　下列资金应当转入维修资金滚存使用：（一）维修资金的存储利息；（二）利用维修资金购买国债的增值收益；
按引导语核对前两项的归属
-/
def check_cc57744a5e67_28 : Rule :=
  ⟨"下列资金应当转入维修资金滚存使用", .member, "维修资金的存储利息", "利用维修资金购买国债的增值收益"⟩
theorem rule_cc57744a5e67_28 (e : Evidence) (i : Position) :
    review check_cc57744a5e67_28 e i = .listed ↔
    e.applies check_cc57744a5e67_28 i (words check_cc57744a5e67_28 i) = .yes ∧
    e.fact check_cc57744a5e67_28 i (words check_cc57744a5e67_28 i) = .yes :=
  positive_iff check_cc57744a5e67_28 e i
example : tests check_cc57744a5e67_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市政府数据共享开放条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d40e7279f2
原文节选
第十八条（节选）　行政机关应当向社会开放下列情形以外的政府数据：（一）涉及国家秘密的；（二）涉及商业秘密的；
按引导语核对前两项的归属
-/
def check_d1a988b059d1_18 : Rule :=
  ⟨"行政机关应当向社会开放下列情形以外的政府数据", .member, "涉及国家秘密的", "涉及商业秘密的"⟩
theorem rule_d1a988b059d1_18 (e : Evidence) (i : Position) :
    review check_d1a988b059d1_18 e i = .listed ↔
    e.applies check_d1a988b059d1_18 i (words check_d1a988b059d1_18 i) = .yes ∧
    e.fact check_d1a988b059d1_18 i (words check_d1a988b059d1_18 i) = .yes :=
  positive_iff check_d1a988b059d1_18 e i
example : tests check_d1a988b059d1_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018488c0f8457283
原文节选
第二十条（节选）　人员密集场所应当在醒目位置设置提示牌，向公众提示该场所下列消防安全事项：（一）火灾危险性；（二）安全逃生的线路、安全出口的位置；
按引导语核对前两项的归属
-/
def check_cf892b4be120_20 : Rule :=
  ⟨"人员密集场所应当在醒目位置设置提示牌，向公众提示该场所下列消防安全事项", .member, "火灾危险性", "安全逃生的线路、安全出口的位置"⟩
theorem rule_cf892b4be120_20 (e : Evidence) (i : Position) :
    review check_cf892b4be120_20 e i = .listed ↔
    e.applies check_cf892b4be120_20 i (words check_cf892b4be120_20 i) = .yes ∧
    e.fact check_cf892b4be120_20 i (words check_cf892b4be120_20 i) = .yes :=
  positive_iff check_cf892b4be120_20 e i
example : tests check_cf892b4be120_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市统计监督管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3ae6d7692
原文节选
第八条（节选）　作为统计调查对象的国家机关、企业事业单位、其他组织，应当遵守下列规定：（一）按照规定设置原始记录和统计台账;（二）按照规定时限报送统计资料；
按引导语核对前两项义务
-/
def check_92c84456dc13_8 : Rule :=
  ⟨"作为统计调查对象的国家机关、企业事业单位、其他组织，应当遵守下列规定", .must, "按照规定设置原始记录和统计台账", "按照规定时限报送统计资料"⟩
theorem rule_92c84456dc13_8 (e : Evidence) (i : Position) :
    review check_92c84456dc13_8 e i = .fulfilled ↔
    e.applies check_92c84456dc13_8 i (words check_92c84456dc13_8 i) = .yes ∧
    e.fact check_92c84456dc13_8 i (words check_92c84456dc13_8 i) = .yes :=
  positive_iff check_92c84456dc13_8 e i
example : tests check_92c84456dc13_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第七条（节选）　街道办事处应当履行下列职责:（一）组织开展与辖区生产生活密切相关的公共服务，落实有关责任和措施；（二）组织实施辖区有关城市管理的综合性管理工作；
按引导语核对前两项义务
-/
def check_84d00649208b_7 : Rule :=
  ⟨"街道办事处应当履行下列职责", .must, "组织开展与辖区生产生活密切相关的公共服务，落实有关责任和措施", "组织实施辖区有关城市管理的综合性管理工作"⟩
theorem rule_84d00649208b_7 (e : Evidence) (i : Position) :
    review check_84d00649208b_7 e i = .fulfilled ↔
    e.applies check_84d00649208b_7 i (words check_84d00649208b_7 i) = .yes ∧
    e.fact check_84d00649208b_7 i (words check_84d00649208b_7 i) = .yes :=
  positive_iff check_84d00649208b_7 e i
example : tests check_84d00649208b_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第五十六条（节选）　违反本条例规定，驾驶非机动车有下列行为之一的，由公安交通主管部门责令改正，处以20元罚款：（一）改装或者改动电动自行车的电动机、限速装置、脚踏骑行设备，或者加装其他动力装置的；（二）行经人行横道时未减速慢行，或者遇有行人正在通过人行横道时未停车让行的；
按引导语核对前两项的归属
-/
def check_ff29260a9f8b_56 : Rule :=
  ⟨"违反本条例规定，驾驶非机动车有下列行为之一的，由公安交通主管部门责令改正，处以20元罚款", .member, "改装或者改动电动自行车的电动机、限速装置、脚踏骑行设备，或者加装其他动力装置的", "行经人行横道时未减速慢行，或者遇有行人正在通过人行横道时未停车让行的"⟩
theorem rule_ff29260a9f8b_56 (e : Evidence) (i : Position) :
    review check_ff29260a9f8b_56 e i = .listed ↔
    e.applies check_ff29260a9f8b_56 i (words check_ff29260a9f8b_56 i) = .yes ∧
    e.fact check_ff29260a9f8b_56 i (words check_ff29260a9f8b_56 i) = .yes :=
  positive_iff check_ff29260a9f8b_56 e i
example : tests check_ff29260a9f8b_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳市非公有制经济组织工会规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a
原文节选
第九条（节选）　非公有制经济组织工会的经费来源：（一）会员交纳的会费；（二）非公有制经济组织按照每月全部职工工资总额的2%向工会拨缴的经费，拨缴经费在税前列支；
按引导语核对前两项的归属
-/
def check_ff41234132fb_9 : Rule :=
  ⟨"非公有制经济组织工会的经费来源", .member, "会员交纳的会费", "非公有制经济组织按照每月全部职工工资总额的2%向工会拨缴的经费，拨缴经费在税前列支"⟩
theorem rule_ff41234132fb_9 (e : Evidence) (i : Position) :
    review check_ff41234132fb_9 e i = .listed ↔
    e.applies check_ff41234132fb_9 i (words check_ff41234132fb_9 i) = .yes ∧
    e.fact check_ff41234132fb_9 i (words check_ff41234132fb_9 i) = .yes :=
  positive_iff check_ff41234132fb_9 e i
example : tests check_ff41234132fb_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第四条（节选）　贵阳国家高新技术产业开发区管理委员会（以下简称高新区管委会）是市人民政府的派出机构，按照市人民政府授予的职权，在高新区内行使市级经济管理和行政管理权限，履行下列职责：（一）贯彻国家、省、市实施高新技术产业发展的法律、法规和各项方针政策，制定和实施高新区各项管理制度和规定，建立完善服务体系，创造和维护良好的投资环境；（二）根据贵阳市国土空间总体规划，会同自然资源和规划主管部门组织编制高新区详细规划，编制高新区产业发展规划，经批准后组织实施；
按引导语核对前两项的归属
-/
def check_fbb5fd33cf3d_4 : Rule :=
  ⟨"贵阳国家高新技术产业开发区管理委员会（以下简称高新区管委会）是市人民政府的派出机构，按照市人民政府授予的职权，在高新区内行使市级经济管理和行政管理权限，履行下列职责", .member, "贯彻国家、省、市实施高新技术产业发展的法律、法规和各项方针政策，制定和实施高新区各项管理制度和规定，建立完善服务体系，创造和维护良好的投资环境", "根据贵阳市国土空间总体规划，会同自然资源和规划主管部门组织编制高新区详细规划，编制高新区产业发展规划，经批准后组织实施"⟩
theorem rule_fbb5fd33cf3d_4 (e : Evidence) (i : Position) :
    review check_fbb5fd33cf3d_4 e i = .listed ↔
    e.applies check_fbb5fd33cf3d_4 i (words check_fbb5fd33cf3d_4 i) = .yes ∧
    e.fact check_fbb5fd33cf3d_4 i (words check_fbb5fd33cf3d_4 i) = .yes :=
  positive_iff check_fbb5fd33cf3d_4 e i
example : tests check_fbb5fd33cf3d_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
