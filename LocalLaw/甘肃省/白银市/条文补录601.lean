import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第十二条（节选）　因故不能按期送审的，承担组织起草法规草案的单位、提请审议机关和常务委员会有关工作机构应当向常务委员会主任会议说明原因。
分句条件义务
-/
def check_e4ca6d605263_12 : Branch := ⟨.d, "因故不能按期送审的", "承担组织起草法规草案的单位、提请审议机关和常务委员会有关工作机构", "向常务委员会主任会议说明原因", ""⟩
theorem rule_e4ca6d605263_12 (e) :
    evaluate check_e4ca6d605263_12 e = .opposed ↔ Violated check_e4ca6d605263_12 e :=
  conflict_iff _ _
example : tests check_e4ca6d605263_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第二十四条（节选）　管廊内发生安全事故时，管廊运营管理单位和管线单位应当按照各自职责联合开展管廊和管线应急抢险工作，并按相关法律、法规的规定及时向所在地有关行政管理部门和人民政府报告。
条件下的两项义务
-/
def check_f63c41f8068a_24 : Branch := ⟨.dd, "管廊内发生安全事故时", "管廊运营管理单位和管线单位", "按照各自职责联合开展管廊和管线应急抢险工作", "按相关法律、法规的规定及时向所在地有关行政管理部门和人民政府报告"⟩
theorem rule_f63c41f8068a_24 (e) :
    evaluate check_f63c41f8068a_24 e = .opposed ↔ Violated check_f63c41f8068a_24 e :=
  conflict_iff _ _
example : tests check_f63c41f8068a_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白银市城市地下综合管廊管理办法》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172a6878d3606c4
原文节选
第二十八条（节选）　城市其他建设工程毗邻管廊设施的，应当严格执行安全保护区规定，并接受建设行政主管部门的监督。
条件下的两项义务
-/
def check_f63c41f8068a_28 : Branch := ⟨.dd, "城市其他建设工程毗邻管廊设施的", "", "严格执行安全保护区规定", "接受建设行政主管部门的监督"⟩
theorem rule_f63c41f8068a_28 (e) :
    evaluate check_f63c41f8068a_28 e = .opposed ↔ Violated check_f63c41f8068a_28 e :=
  conflict_iff _ _
example : tests check_f63c41f8068a_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第二十三条（节选）　当事人拒绝签名、盖章或者不在现场的，应当由无利害关系的见证人签名或者盖章；
分句条件义务
-/
def check_8915c30b0427_23 : Branch := ⟨.d, "当事人拒绝签名、盖章或者不在现场的", "", "由无利害关系的见证人签名或者盖章", ""⟩
theorem rule_8915c30b0427_23 (e) :
    evaluate check_8915c30b0427_23 e = .opposed ↔ Violated check_8915c30b0427_23 e :=
  conflict_iff _ _
example : tests check_8915c30b0427_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第二十二条（节选）　养护管理责任人发生变更的，应当办理移交手续；
分句条件义务
-/
def check_096385870b5a_22 : Branch := ⟨.d, "养护管理责任人发生变更的", "", "办理移交手续", ""⟩
theorem rule_096385870b5a_22 (e) :
    evaluate check_096385870b5a_22 e = .opposed ↔ Violated check_096385870b5a_22 e :=
  conflict_iff _ _
example : tests check_096385870b5a_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第二十三条（节选）　城市绿地内的树木生长对电力、通讯、架空管线、交通信号等公共设施安全构成影响的，相关权属管理单位应当向城市园林绿化部门提出处置申请，按照兼顾管线安全和树木正常生长的原则依法予以处置。
分句条件义务
-/
def check_096385870b5a_23 : Branch := ⟨.d, "城市绿地内的树木生长对电力、通讯、架空管线、交通信号等公共设施安全构成影响的", "相关权属管理单位", "向城市园林绿化部门提出处置申请，按照兼顾管线安全和树木正常生长的原则依法予以处置", ""⟩
theorem rule_096385870b5a_23 (e) :
    evaluate check_096385870b5a_23 e = .opposed ↔ Violated check_096385870b5a_23 e :=
  conflict_iff _ _
example : tests check_096385870b5a_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白银市城市绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd220154b5d2f
原文节选
第二十六条（节选）　经批准许可迁移、砍伐城市绿地内树木的，施工单位应当在施工现场设立告示牌，向社会公示。
分句条件义务
-/
def check_096385870b5a_26 : Branch := ⟨.d, "经批准许可迁移、砍伐城市绿地内树木的", "施工单位", "在施工现场设立告示牌，向社会公示", ""⟩
theorem rule_096385870b5a_26 (e) :
    evaluate check_096385870b5a_26 e = .opposed ↔ Violated check_096385870b5a_26 e :=
  conflict_iff _ _
example : tests check_096385870b5a_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第十一条（节选）　改建、扩建项目具备条件的，应当同步建设；
分句条件义务
-/
def check_fb37517ae2c8_11 : Branch := ⟨.d, "改建、扩建项目具备条件的", "", "同步建设", ""⟩
theorem rule_fb37517ae2c8_11 (e) :
    evaluate check_fb37517ae2c8_11 e = .opposed ↔ Violated check_fb37517ae2c8_11 e :=
  conflict_iff _ _
example : tests check_fb37517ae2c8_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第十三条（节选）　现有污水集中处理设施未配套再生水利用设施的，工业园区（开发区）管理机构应当制定计划逐步配套完善。
分句条件义务
-/
def check_fb37517ae2c8_13 : Branch := ⟨.d, "现有污水集中处理设施未配套再生水利用设施的", "工业园区（开发区）管理机构", "制定计划逐步配套完善", ""⟩
theorem rule_fb37517ae2c8_13 (e) :
    evaluate check_fb37517ae2c8_13 e = .opposed ↔ Violated check_fb37517ae2c8_13 e :=
  conflict_iff _ _
example : tests check_fb37517ae2c8_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第二十五条（节选）　因施工需要临时移动标识的，应当经设施管理单位同意，并在施工完成后立即恢复原状。
条件下的两项义务
-/
def check_fb37517ae2c8_25 : Branch := ⟨.dd, "因施工需要临时移动标识的", "", "经设施管理单位同意", "在施工完成后立即恢复原状"⟩
theorem rule_fb37517ae2c8_25 (e) :
    evaluate check_fb37517ae2c8_25 e = .opposed ↔ Violated check_fb37517ae2c8_25 e :=
  conflict_iff _ _
example : tests check_fb37517ae2c8_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白银市城镇再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3453d0da1d79
原文节选
第二十七条（节选）　被监督检查的单位和个人应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_fb37517ae2c8_27 : Branch := ⟨.db, "", "被监督检查的单位和个人", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_fb37517ae2c8_27 (e) :
    evaluate check_fb37517ae2c8_27 e = .opposed ↔ Violated check_fb37517ae2c8_27 e :=
  conflict_iff _ _
example : tests check_fb37517ae2c8_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第十条（节选）　平台在接到诉求后，应当按照咨询、求助、投诉、建议和举报等类型分类登记，并告知诉求人诉求受理情况及处理途径和程序。
条件下的两项义务
-/
def check_6a8630801f77_10 : Branch := ⟨.dd, "平台在接到诉求后", "", "按照咨询、求助、投诉、建议和举报等类型分类登记", "告知诉求人诉求受理情况及处理途径和程序"⟩
theorem rule_6a8630801f77_10 (e) :
    evaluate check_6a8630801f77_10 e = .opposed ↔ Violated check_6a8630801f77_10 e :=
  conflict_iff _ _
example : tests check_6a8630801f77_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第十八条（节选）　不能按期办结的，应当说明理由并提交阶段性办理情况。
分句条件义务
-/
def check_6a8630801f77_18 : Branch := ⟨.d, "不能按期办结的", "", "说明理由并提交阶段性办理情况", ""⟩
theorem rule_6a8630801f77_18 (e) :
    evaluate check_6a8630801f77_18 e = .opposed ↔ Violated check_6a8630801f77_18 e :=
  conflict_iff _ _
example : tests check_6a8630801f77_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第二十条（节选）　平台或者承办单位在诉求办理过程中发现可能发生突发事件或者紧急情况的，应当在职责范围内依法及时采取措施，同时向有关单位发出风险预警。
分句条件义务
-/
def check_6a8630801f77_20 : Branch := ⟨.d, "平台或者承办单位在诉求办理过程中发现可能发生突发事件或者紧急情况的", "", "在职责范围内依法及时采取措施，同时向有关单位发出风险预警", ""⟩
theorem rule_6a8630801f77_20 (e) :
    evaluate check_6a8630801f77_20 e = .opposed ↔ Violated check_6a8630801f77_20 e :=
  conflict_iff _ _
example : tests check_6a8630801f77_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白银市烟花爆竹燃放管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042667d4a0d9d
原文节选
第十一条（节选）　举办焰火晚会或者其他大型焰火燃放活动的，主办单位应当按照分级管理规定向公安部门提出申请，取得《焰火燃放许可证》。
分句条件义务
-/
def check_94a975a4974d_11 : Branch := ⟨.d, "举办焰火晚会或者其他大型焰火燃放活动的", "主办单位", "按照分级管理规定向公安部门提出申请，取得《焰火燃放许可证》", ""⟩
theorem rule_94a975a4974d_11 (e) :
    evaluate check_94a975a4974d_11 e = .opposed ↔ Violated check_94a975a4974d_11 e :=
  conflict_iff _ _
example : tests check_94a975a4974d_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第七条（节选）　市人民政府、祖厉河流域县级人民政府每年在向本级人民代表大会或者其常务委员会报告年度环境状况和环境保护目标完成情况时，应当报告祖厉河流域水环境保护情况，并向社会公开。
条件下的两项义务
-/
def check_0dfddc58cb18_7 : Branch := ⟨.dd, "市人民政府、祖厉河流域县级人民政府每年在向本级人民代表大会或者其常务委员会报告年度环境状况和环境保护目标完成情况时", "", "报告祖厉河流域水环境保护情况", "向社会公开"⟩
theorem rule_0dfddc58cb18_7 (e) :
    evaluate check_0dfddc58cb18_7 e = .opposed ↔ Violated check_0dfddc58cb18_7 e :=
  conflict_iff _ _
example : tests check_0dfddc58cb18_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《白银市黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a587dae03faf
原文节选
第五十二条（节选）　有关部门接到投诉、举报后，应当依法及时处理，并对投诉、举报人的个人信息保密。
条件下的两项义务
-/
def check_4f6fbe856662_52 : Branch := ⟨.dd, "有关部门接到投诉、举报后", "", "依法及时处理", "对投诉、举报人的个人信息保密"⟩
theorem rule_4f6fbe856662_52 (e) :
    evaluate check_4f6fbe856662_52 e = .opposed ↔ Violated check_4f6fbe856662_52 e :=
  conflict_iff _ _
example : tests check_4f6fbe856662_52 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
