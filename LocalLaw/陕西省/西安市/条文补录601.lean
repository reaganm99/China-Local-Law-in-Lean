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

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第三十一条（节选）　保护责任人发生变更的，应当及时调整。
分句条件义务
-/
def check_d27836e9ba4b_31 : Branch := ⟨.d, "保护责任人发生变更的", "", "及时调整", ""⟩
theorem rule_d27836e9ba4b_31 (e) :
    evaluate check_d27836e9ba4b_31 e = .opposed ↔ Violated check_d27836e9ba4b_31 e :=
  conflict_iff _ _
example : tests check_d27836e9ba4b_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第八条（节选）　有关部门接到举报后，应当及时处理，并将处理结果告知举报人。
条件下的两项义务
-/
def check_01dfc3440344_8 : Branch := ⟨.dd, "有关部门接到举报后", "", "及时处理", "将处理结果告知举报人"⟩
theorem rule_01dfc3440344_8 (e) :
    evaluate check_01dfc3440344_8 e = .opposed ↔ Violated check_01dfc3440344_8 e :=
  conflict_iff _ _
example : tests check_01dfc3440344_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第三十八条（节选）　发现不可移动文物的，应当采取保护措施并及时通知文物行政部门或者开发区管理委员会。
分句条件义务
-/
def check_01dfc3440344_38 : Branch := ⟨.d, "发现不可移动文物的", "", "采取保护措施并及时通知文物行政部门或者开发区管理委员会", ""⟩
theorem rule_01dfc3440344_38 (e) :
    evaluate check_01dfc3440344_38 e = .opposed ↔ Violated check_01dfc3440344_38 e :=
  conflict_iff _ _
example : tests check_01dfc3440344_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第二十一条（节选）　教育行政部门接到报告后，应当按照规定向本级人民政府和上一级教育行政部门报告，并及时派人指导、协助事故处理。
条件下的两项义务
-/
def check_143a44566586_21 : Branch := ⟨.dd, "教育行政部门接到报告后", "", "按照规定向本级人民政府和上一级教育行政部门报告", "及时派人指导、协助事故处理"⟩
theorem rule_143a44566586_21 (e) :
    evaluate check_143a44566586_21 e = .opposed ↔ Violated check_143a44566586_21 e :=
  conflict_iff _ _
example : tests check_143a44566586_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第二十二条（节选）　学生伤害事故发生后，学校应当及时调查伤害事故原因；
分句条件义务
-/
def check_143a44566586_22 : Branch := ⟨.d, "学生伤害事故发生后", "学校", "及时调查伤害事故原因", ""⟩
theorem rule_143a44566586_22 (e) :
    evaluate check_143a44566586_22 e = .opposed ↔ Violated check_143a44566586_22 e :=
  conflict_iff _ _
example : tests check_143a44566586_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第三十七条（节选）　企业尚未建立工会的，应当由在上级工会指导下产生的职工一方首席代表签署书面意见。
分句条件义务
-/
def check_fbb1087d55a0_37 : Branch := ⟨.d, "企业尚未建立工会的", "", "由在上级工会指导下产生的职工一方首席代表签署书面意见", ""⟩
theorem rule_fbb1087d55a0_37 (e) :
    evaluate check_fbb1087d55a0_37 e = .opposed ↔ Violated check_fbb1087d55a0_37 e :=
  conflict_iff _ _
example : tests check_fbb1087d55a0_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第十六条（节选）　职工与原单位终止劳动关系后被新单位录用的，原单位应当自劳动关系终止之日起30日内，将职工住房公积金账户转移到新单位。
分句条件义务
-/
def check_aa3fb0c3dd9d_16 : Branch := ⟨.d, "职工与原单位终止劳动关系后被新单位录用的", "原单位", "自劳动关系终止之日起30日内，将职工住房公积金账户转移到新单位", ""⟩
theorem rule_aa3fb0c3dd9d_16 (e) :
    evaluate check_aa3fb0c3dd9d_16 e = .opposed ↔ Violated check_aa3fb0c3dd9d_16 e :=
  conflict_iff _ _
example : tests check_aa3fb0c3dd9d_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第二十条（节选）　单位应当按月、足额缴存住房公积金，不得逾期缴存或者少缴。
义务与禁止
-/
def check_aa3fb0c3dd9d_20 : Branch := ⟨.db, "", "单位", "按月、足额缴存住房公积金", "逾期缴存或者少缴"⟩
theorem rule_aa3fb0c3dd9d_20 (e) :
    evaluate check_aa3fb0c3dd9d_20 e = .opposed ↔ Violated check_aa3fb0c3dd9d_20 e :=
  conflict_iff _ _
example : tests check_aa3fb0c3dd9d_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第二十八条（节选）　办理住房公积金贷款时，应当签订借款合同，并提供担保。
条件下的两项义务
-/
def check_aa3fb0c3dd9d_28 : Branch := ⟨.dd, "办理住房公积金贷款时", "", "签订借款合同", "提供担保"⟩
theorem rule_aa3fb0c3dd9d_28 (e) :
    evaluate check_aa3fb0c3dd9d_28 e = .opposed ↔ Violated check_aa3fb0c3dd9d_28 e :=
  conflict_iff _ _
example : tests check_aa3fb0c3dd9d_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f79add58a5ca3
原文节选
第八条（节选）　经营高危险性体育项目的，应当向所在区、县体育行政主管部门提出申请，取得《体育经营许可证》。
分句条件义务
-/
def check_70f79fc066e5_8 : Branch := ⟨.d, "经营高危险性体育项目的", "", "向所在区、县体育行政主管部门提出申请，取得《体育经营许可证》", ""⟩
theorem rule_70f79fc066e5_8 (e) :
    evaluate check_70f79fc066e5_8 e = .opposed ↔ Violated check_70f79fc066e5_8 e :=
  conflict_iff _ _
example : tests check_70f79fc066e5_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第十一条（节选）　行业协会应当指导、规范本行业的经营者依法生产经营，不得作出损害消费者合法权益的规定。
义务与禁止
-/
def check_7193f0a2cdcc_11 : Branch := ⟨.db, "", "行业协会", "指导、规范本行业的经营者依法生产经营", "作出损害消费者合法权益的规定"⟩
theorem rule_7193f0a2cdcc_11 (e) :
    evaluate check_7193f0a2cdcc_11 e = .opposed ↔ Violated check_7193f0a2cdcc_11 e :=
  conflict_iff _ _
example : tests check_7193f0a2cdcc_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第十九条（节选）　医疗医药单位应当严格执行药品质量、价格规定和医疗收费标准，不得销售以日用品包装的药品或者将日用品作为药品推销。
义务与禁止
-/
def check_7193f0a2cdcc_19 : Branch := ⟨.db, "", "医疗医药单位", "严格执行药品质量、价格规定和医疗收费标准", "销售以日用品包装的药品或者将日用品作为药品推销"⟩
theorem rule_7193f0a2cdcc_19 (e) :
    evaluate check_7193f0a2cdcc_19 e = .opposed ↔ Violated check_7193f0a2cdcc_19 e :=
  conflict_iff _ _
example : tests check_7193f0a2cdcc_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第十五条（节选）　新建、改建、扩建城市道路时，应当根据公共汽车客运发展规划设置公共汽车客运服务设施；
分句条件义务
-/
def check_deb1de553f84_15 : Branch := ⟨.d, "新建、改建、扩建城市道路时", "", "根据公共汽车客运发展规划设置公共汽车客运服务设施", ""⟩
theorem rule_deb1de553f84_15 (e) :
    evaluate check_deb1de553f84_15 e = .opposed ↔ Violated check_deb1de553f84_15 e :=
  conflict_iff _ _
example : tests check_deb1de553f84_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第二十四条（节选）　从事公共汽车客运线路运营的，应当取得交通运输主管部门授予的公共汽车线路运营权，并与交通运输主管部门签订线路特许经营协议。
条件下的两项义务
-/
def check_deb1de553f84_24 : Branch := ⟨.dd, "从事公共汽车客运线路运营的", "", "取得交通运输主管部门授予的公共汽车线路运营权", "与交通运输主管部门签订线路特许经营协议"⟩
theorem rule_deb1de553f84_24 (e) :
    evaluate check_deb1de553f84_24 e = .opposed ↔ Violated check_deb1de553f84_24 e :=
  conflict_iff _ _
example : tests check_deb1de553f84_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第三十一条（节选）　运营企业应当按照确定的线路、站点、时间运营，不得擅自调整。
义务与禁止
-/
def check_deb1de553f84_31 : Branch := ⟨.db, "", "运营企业", "按照确定的线路、站点、时间运营", "擅自调整"⟩
theorem rule_deb1de553f84_31 (e) :
    evaluate check_deb1de553f84_31 e = .opposed ↔ Violated check_deb1de553f84_31 e :=
  conflict_iff _ _
example : tests check_deb1de553f84_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第五十条（节选）　运营企业从业人员接到报告或者发现上述行为时，应当及时制止；
分句条件义务
-/
def check_deb1de553f84_50 : Branch := ⟨.d, "运营企业从业人员接到报告或者发现上述行为时", "", "及时制止", ""⟩
theorem rule_deb1de553f84_50 (e) :
    evaluate check_deb1de553f84_50 e = .opposed ↔ Violated check_deb1de553f84_50 e :=
  conflict_iff _ _
example : tests check_deb1de553f84_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第二十二条（节选）　新设置游乐设施属于船舶的，应当经船舶检验部门检验合格，并向海事管理机构登记。
条件下的两项义务
-/
def check_429505fb179b_22 : Branch := ⟨.dd, "新设置游乐设施属于船舶的", "", "经船舶检验部门检验合格", "向海事管理机构登记"⟩
theorem rule_429505fb179b_22 (e) :
    evaluate check_429505fb179b_22 e = .opposed ↔ Violated check_429505fb179b_22 e :=
  conflict_iff _ _
example : tests check_429505fb179b_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第二十五条（节选）　任何单位和个人不得侵占公园用地，不得擅自改变用地性质。
两项禁止
-/
def check_429505fb179b_25 : Branch := ⟨.bb, "", "任何单位和个人", "侵占公园用地", "擅自改变用地性质"⟩
theorem rule_429505fb179b_25 (e) :
    evaluate check_429505fb179b_25 e = .opposed ↔ Violated check_429505fb179b_25 e :=
  conflict_iff _ _
example : tests check_429505fb179b_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第四十条（节选）　举办大型活动的，应当依法取得行政许可，并与公园管理单位签订协议。
条件下的两项义务
-/
def check_429505fb179b_40 : Branch := ⟨.dd, "举办大型活动的", "", "依法取得行政许可", "与公园管理单位签订协议"⟩
theorem rule_429505fb179b_40 (e) :
    evaluate check_429505fb179b_40 e = .opposed ↔ Violated check_429505fb179b_40 e :=
  conflict_iff _ _
example : tests check_429505fb179b_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第四十一条（节选）　公园管理单位不得擅自改变公园管理用房的使用性质，不得擅自将其改作经营性用房或者出租、出借给他人使用。
两项禁止
-/
def check_429505fb179b_41 : Branch := ⟨.bb, "", "公园管理单位", "擅自改变公园管理用房的使用性质", "擅自将其改作经营性用房或者出租、出借给他人使用"⟩
theorem rule_429505fb179b_41 (e) :
    evaluate check_429505fb179b_41 e = .opposed ↔ Violated check_429505fb179b_41 e :=
  conflict_iff _ _
example : tests check_429505fb179b_41 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第四十五条（节选）　可能影响游客游览安全的，应当采取有效的安全保障措施，并设置安全警示标志。
条件下的两项义务
-/
def check_429505fb179b_45 : Branch := ⟨.dd, "可能影响游客游览安全的", "", "采取有效的安全保障措施", "设置安全警示标志"⟩
theorem rule_429505fb179b_45 (e) :
    evaluate check_429505fb179b_45 e = .opposed ↔ Violated check_429505fb179b_45 e :=
  conflict_iff _ _
example : tests check_429505fb179b_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第三十五条（节选）　损坏或者遗失的，应当及时向出租汽车行业管理机构报告，并按规定补办。
条件下的两项义务
-/
def check_64a2967834fa_35 : Branch := ⟨.dd, "损坏或者遗失的", "", "及时向出租汽车行业管理机构报告", "按规定补办"⟩
theorem rule_64a2967834fa_35 (e) :
    evaluate check_64a2967834fa_35 e = .opposed ↔ Violated check_64a2967834fa_35 e :=
  conflict_iff _ _
example : tests check_64a2967834fa_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第二十六条（节选）　情节严重的，应当停止提供信息服务。
分句条件义务
-/
def check_c8d13dc5f9ba_26 : Branch := ⟨.d, "情节严重的", "", "停止提供信息服务", ""⟩
theorem rule_c8d13dc5f9ba_26 (e) :
    evaluate check_c8d13dc5f9ba_26 e = .opposed ↔ Violated check_c8d13dc5f9ba_26 e :=
  conflict_iff _ _
example : tests check_c8d13dc5f9ba_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第十九条（节选）　发现树木生长有异常或者环境状况影响树木生长的，应当先行采取抢救措施，并立即向市古树名木保护行政管理部门报告。
条件下的两项义务
-/
def check_61d81efdf0f2_19 : Branch := ⟨.dd, "发现树木生长有异常或者环境状况影响树木生长的", "", "先行采取抢救措施", "立即向市古树名木保护行政管理部门报告"⟩
theorem rule_61d81efdf0f2_19 (e) :
    evaluate check_61d81efdf0f2_19 e = .opposed ↔ Violated check_61d81efdf0f2_19 e :=
  conflict_iff _ _
example : tests check_61d81efdf0f2_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市周丰镐、秦阿房宫、汉长安城和唐大明宫遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ffa476af922c4
原文节选
第十九条（节选）　在遗址保护范围内发现出土文物的，必须移交文物行政部门；
分句条件义务
-/
def check_ae25c5f531da_19 : Branch := ⟨.d, "在遗址保护范围内发现出土文物的", "", "移交文物行政部门", ""⟩
theorem rule_ae25c5f531da_19 (e) :
    evaluate check_ae25c5f531da_19 e = .opposed ↔ Violated check_ae25c5f531da_19 e :=
  conflict_iff _ _
example : tests check_ae25c5f531da_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第十七条（节选）　取水工程建成并试运行满三十日的，取用地下水的单位和个人应当向取水许可审批机关申请取水验收，同时报送取水工程及其设施试运行情况等相关资料；
分句条件义务
-/
def check_c565a1d273ee_17 : Branch := ⟨.d, "取水工程建成并试运行满三十日的", "取用地下水的单位和个人", "向取水许可审批机关申请取水验收，同时报送取水工程及其设施试运行情况等相关资料", ""⟩
theorem rule_c565a1d273ee_17 (e) :
    evaluate check_c565a1d273ee_17 e = .opposed ↔ Violated check_c565a1d273ee_17 e :=
  conflict_iff _ _
example : tests check_c565a1d273ee_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第二十一条（节选）　取用地热水、矿泉水的单位和个人应当按照批准的用途使用地热水、矿泉水，不得转供或者擅自改变用途。
义务与禁止
-/
def check_c565a1d273ee_21 : Branch := ⟨.db, "", "取用地热水、矿泉水的单位和个人", "按照批准的用途使用地热水、矿泉水", "转供或者擅自改变用途"⟩
theorem rule_c565a1d273ee_21 (e) :
    evaluate check_c565a1d273ee_21 e = .opposed ↔ Violated check_c565a1d273ee_21 e :=
  conflict_iff _ _
example : tests check_c565a1d273ee_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第二十六条（节选）　已经造成地下水串层污染的，应当按照封填井技术要求限期回填串层开采井，并对造成的地下水污染进行治理和修复。
条件下的两项义务
-/
def check_c565a1d273ee_26 : Branch := ⟨.dd, "已经造成地下水串层污染的", "", "按照封填井技术要求限期回填串层开采井", "对造成的地下水污染进行治理和修复"⟩
theorem rule_c565a1d273ee_26 (e) :
    evaluate check_c565a1d273ee_26 e = .opposed ↔ Violated check_c565a1d273ee_26 e :=
  conflict_iff _ _
example : tests check_c565a1d273ee_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第十七条（节选）　进行第三方评估和社会稳定风险评估的，应当提供评估报告；
分句条件义务
-/
def check_3c64ec771c33_17 : Branch := ⟨.d, "进行第三方评估和社会稳定风险评估的", "", "提供评估报告", ""⟩
theorem rule_3c64ec771c33_17 (e) :
    evaluate check_3c64ec771c33_17 e = .opposed ↔ Violated check_3c64ec771c33_17 e :=
  conflict_iff _ _
example : tests check_3c64ec771c33_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第四十九条（节选）　报请省人民代表大会常务委员会批准地方性法规时，应当提交书面报告、法规文本及其说明，并提供必要的参阅资料。
条件下的两项义务
-/
def check_3c64ec771c33_49 : Branch := ⟨.dd, "报请省人民代表大会常务委员会批准地方性法规时", "", "提交书面报告、法规文本及其说明", "提供必要的参阅资料"⟩
theorem rule_3c64ec771c33_49 (e) :
    evaluate check_3c64ec771c33_49 e = .opposed ↔ Violated check_3c64ec771c33_49 e :=
  conflict_iff _ _
example : tests check_3c64ec771c33_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第二十二条（节选）　结构和平面布局改变的，应当重新编制工程档案，并向城建档案馆报送。
条件下的两项义务
-/
def check_9c186aef0df5_22 : Branch := ⟨.dd, "结构和平面布局改变的", "", "重新编制工程档案", "向城建档案馆报送"⟩
theorem rule_9c186aef0df5_22 (e) :
    evaluate check_9c186aef0df5_22 e = .opposed ↔ Violated check_9c186aef0df5_22 e :=
  conflict_iff _ _
example : tests check_9c186aef0df5_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第二十七条（节选）　地下管线迁移、变更或者废弃的，产权或者管理单位应当将迁移、变更、废弃部分的地下管线工程档案修改、补充到本单位地下专业管线图上，并将修改后的地下专业管线图及有关档案向城建档案馆报送。
条件下的两项义务
-/
def check_9c186aef0df5_27 : Branch := ⟨.dd, "地下管线迁移、变更或者废弃的", "产权或者管理单位", "将迁移、变更、废弃部分的地下管线工程档案修改、补充到本单位地下专业管线图上", "将修改后的地下专业管线图及有关档案向城建档案馆报送"⟩
theorem rule_9c186aef0df5_27 (e) :
    evaluate check_9c186aef0df5_27 e = .opposed ↔ Violated check_9c186aef0df5_27 e :=
  conflict_iff _ _
example : tests check_9c186aef0df5_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第二十四条（节选）　以出让方式提供国有土地使用权的，规划行政管理部门应当在出让前，依据控制性详细规划提出规划条件。
分句条件义务
-/
def check_c9ea1e6622f2_24 : Branch := ⟨.d, "以出让方式提供国有土地使用权的", "规划行政管理部门", "在出让前，依据控制性详细规划提出规划条件", ""⟩
theorem rule_c9ea1e6622f2_24 (e) :
    evaluate check_c9ea1e6622f2_24 e = .opposed ↔ Violated check_c9ea1e6622f2_24 e :=
  conflict_iff _ _
example : tests check_c9ea1e6622f2_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第二十五条（节选）　以出让方式提供公共开敞空间的地下空间使用权的，规划行政管理部门应当在出让前，提出利用地下空间的规划条件。
分句条件义务
-/
def check_c9ea1e6622f2_25 : Branch := ⟨.d, "以出让方式提供公共开敞空间的地下空间使用权的", "规划行政管理部门", "在出让前，提出利用地下空间的规划条件", ""⟩
theorem rule_c9ea1e6622f2_25 (e) :
    evaluate check_c9ea1e6622f2_25 e = .opposed ↔ Violated check_c9ea1e6622f2_25 e :=
  conflict_iff _ _
example : tests check_c9ea1e6622f2_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第五十九条（节选）　被监督检查的单位或者个人应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_c9ea1e6622f2_59 : Branch := ⟨.db, "", "被监督检查的单位或者个人", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_c9ea1e6622f2_59 (e) :
    evaluate check_c9ea1e6622f2_59 e = .opposed ↔ Violated check_c9ea1e6622f2_59 e :=
  conflict_iff _ _
example : tests check_c9ea1e6622f2_59 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第十八条（节选）　非城市公共供水单位建设的供水管网接入城市公共供水管网的，应当经城市公共供水企业同意，并在管道连接处采取必要的防护措施。
条件下的两项义务
-/
def check_ae05c865e4a8_18 : Branch := ⟨.dd, "非城市公共供水单位建设的供水管网接入城市公共供水管网的", "", "经城市公共供水企业同意", "在管道连接处采取必要的防护措施"⟩
theorem rule_ae05c865e4a8_18 (e) :
    evaluate check_ae05c865e4a8_18 e = .opposed ↔ Violated check_ae05c865e4a8_18 e :=
  conflict_iff _ _
example : tests check_ae05c865e4a8_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第二十一条（节选）　管线入廊后，管线单位应当拆除废弃的管线；
分句条件义务
-/
def check_917b78c19c03_21 : Branch := ⟨.d, "管线入廊后", "管线单位", "拆除废弃的管线", ""⟩
theorem rule_917b78c19c03_21 (e) :
    evaluate check_917b78c19c03_21 e = .opposed ↔ Violated check_917b78c19c03_21 e :=
  conflict_iff _ _
example : tests check_917b78c19c03_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第十八条（节选）　属居民住宅的，应当向物业服务企业或者居民委员会登记。
分句条件义务
-/
def check_6308d9e71cf0_18 : Branch := ⟨.d, "属居民住宅的", "", "向物业服务企业或者居民委员会登记", ""⟩
theorem rule_6308d9e71cf0_18 (e) :
    evaluate check_6308d9e71cf0_18 e = .opposed ↔ Violated check_6308d9e71cf0_18 e :=
  conflict_iff _ _
example : tests check_6308d9e71cf0_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第二十一条（节选）　因施工造成房屋损害的，施工单位应当予以治理、修复，并依法承担赔偿责任。
条件下的两项义务
-/
def check_6308d9e71cf0_21 : Branch := ⟨.dd, "因施工造成房屋损害的", "施工单位", "予以治理、修复", "依法承担赔偿责任"⟩
theorem rule_6308d9e71cf0_21 (e) :
    evaluate check_6308d9e71cf0_21 e = .opposed ↔ Violated check_6308d9e71cf0_21 e :=
  conflict_iff _ _
example : tests check_6308d9e71cf0_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第三十四条（节选）　经鉴定属于危险房屋的，区县房屋使用安全行政主管部门或者开发区管理委员会应当向房屋使用安全责任人发出《危险房屋治理通知书》，督促、指导房屋使用安全责任人采取相应治理措施。
分句条件义务
-/
def check_6308d9e71cf0_34 : Branch := ⟨.d, "经鉴定属于危险房屋的", "区县房屋使用安全行政主管部门或者开发区管理委员会", "向房屋使用安全责任人发出《危险房屋治理通知书》，督促、指导房屋使用安全责任人采取相应治理措施", ""⟩
theorem rule_6308d9e71cf0_34 (e) :
    evaluate check_6308d9e71cf0_34 e = .opposed ↔ Violated check_6308d9e71cf0_34 e :=
  conflict_iff _ _
example : tests check_6308d9e71cf0_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第三十八条（节选）　因治理危险房屋、排除房屋险情需要合理利用房屋共用部位、共用设施设备或者迁移、拆除危险房屋上的搁置物、悬挂物及妨碍危险房屋治理的其他设施设备的，相关权利人应当协助、配合，不得拒绝、阻挠。
条件下的义务与禁止
-/
def check_6308d9e71cf0_38 : Branch := ⟨.db, "因治理危险房屋、排除房屋险情需要合理利用房屋共用部位、共用设施设备或者迁移、拆除危险房屋上的搁置物、悬挂物及妨碍危险房屋治理的其他设施设备的", "相关权利人", "协助、配合", "拒绝、阻挠"⟩
theorem rule_6308d9e71cf0_38 (e) :
    evaluate check_6308d9e71cf0_38 e = .opposed ↔ Violated check_6308d9e71cf0_38 e :=
  conflict_iff _ _
example : tests check_6308d9e71cf0_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第四十一条（节选）　经鉴定为成片危险房屋的，区县人民政府和开发区管理委员会应当将其纳入旧城区改造范围，有计划地组织实施危旧房屋改造。
分句条件义务
-/
def check_6308d9e71cf0_41 : Branch := ⟨.d, "经鉴定为成片危险房屋的", "区县人民政府和开发区管理委员会", "将其纳入旧城区改造范围，有计划地组织实施危旧房屋改造", ""⟩
theorem rule_6308d9e71cf0_41 (e) :
    evaluate check_6308d9e71cf0_41 e = .opposed ↔ Violated check_6308d9e71cf0_41 e :=
  conflict_iff _ _
example : tests check_6308d9e71cf0_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第十五条（节选）　在房屋租赁期限内出租人死亡或者依法变更的，其继承人或者变更后的出租人应当继续履行原租赁合同；
分句条件义务
-/
def check_43c3ff0b4ddb_15 : Branch := ⟨.d, "在房屋租赁期限内出租人死亡或者依法变更的", "其继承人或者变更后的出租人", "继续履行原租赁合同", ""⟩
theorem rule_43c3ff0b4ddb_15 (e) :
    evaluate check_43c3ff0b4ddb_15 e = .opposed ↔ Violated check_43c3ff0b4ddb_15 e :=
  conflict_iff _ _
example : tests check_43c3ff0b4ddb_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第三条（节选）　城管执法部门不得以罚款作为经费来源和创收途径，不得以罚款指标作为考核依据。
两项禁止
-/
def check_48651fa8bb4e_3 : Branch := ⟨.bb, "", "城管执法部门", "以罚款作为经费来源和创收途径", "以罚款指标作为考核依据"⟩
theorem rule_48651fa8bb4e_3 (e) :
    evaluate check_48651fa8bb4e_3 e = .opposed ↔ Violated check_48651fa8bb4e_3 e :=
  conflict_iff _ _
example : tests check_48651fa8bb4e_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第二十四条（节选）　城管执法部门作出法律、法规规定要求听证的行政处罚决定之前，应当告知当事人有要求举行听证的权利；
分句条件义务
-/
def check_48651fa8bb4e_24 : Branch := ⟨.d, "城管执法部门作出法律、法规规定要求听证的行政处罚决定之前", "", "告知当事人有要求举行听证的权利", ""⟩
theorem rule_48651fa8bb4e_24 (e) :
    evaluate check_48651fa8bb4e_24 e = .opposed ↔ Violated check_48651fa8bb4e_24 e :=
  conflict_iff _ _
example : tests check_48651fa8bb4e_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第十一条（节选）　市规划行政管理部门在规划城市轨道交通车站周边用地时，应当根据客流量、乘客换乘需要，预留换乘枢纽、机动车和非机动车停车场等公共设施和紧急疏散用地。
分句条件义务
-/
def check_8b2372de0ece_11 : Branch := ⟨.d, "市规划行政管理部门在规划城市轨道交通车站周边用地时", "", "根据客流量、乘客换乘需要，预留换乘枢纽、机动车和非机动车停车场等公共设施和紧急疏散用地", ""⟩
theorem rule_8b2372de0ece_11 (e) :
    evaluate check_8b2372de0ece_11 e = .opposed ↔ Violated check_8b2372de0ece_11 e :=
  conflict_iff _ _
example : tests check_8b2372de0ece_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第三十条（节选）　在保护区内施工可能影响城市轨道交通设施安全的，施工单位应当会同城市轨道交通管理机构对设计施工方案进行专项评估，并制定相应的安全防护方案。
条件下的两项义务
-/
def check_8b2372de0ece_30 : Branch := ⟨.dd, "在保护区内施工可能影响城市轨道交通设施安全的", "施工单位", "会同城市轨道交通管理机构对设计施工方案进行专项评估", "制定相应的安全防护方案"⟩
theorem rule_8b2372de0ece_30 (e) :
    evaluate check_8b2372de0ece_30 e = .opposed ↔ Violated check_8b2372de0ece_30 e :=
  conflict_iff _ _
example : tests check_8b2372de0ece_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第三十条（节选）　企业事业单位造成污染事故时，必须立即切断污染源，并向所在地生态环境行政主管部门和市生态环境行政主管部门报告。
条件下的两项义务
-/
def check_db0e6432d667_30 : Branch := ⟨.dd, "企业事业单位造成污染事故时", "", "立即切断污染源", "向所在地生态环境行政主管部门和市生态环境行政主管部门报告"⟩
theorem rule_db0e6432d667_30 (e) :
    evaluate check_db0e6432d667_30 e = .opposed ↔ Violated check_db0e6432d667_30 e :=
  conflict_iff _ _
example : tests check_db0e6432d667_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第十条（节选）　企业有会员二十五人以上的，应当建立基层工会委员会；
分句条件义务
-/
def check_8c883f548e4a_10 : Branch := ⟨.d, "企业有会员二十五人以上的", "", "建立基层工会委员会", ""⟩
theorem rule_8c883f548e4a_10 (e) :
    evaluate check_8c883f548e4a_10 e = .opposed ↔ Violated check_8c883f548e4a_10 e :=
  conflict_iff _ _
example : tests check_8c883f548e4a_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第二十条（节选）　行政决策可能对大气环境造成严重污染的，作出决策的人民政府或者有关部门应当通过论证会、听证会等方式，事先听取社会公众的意见。
分句条件义务
-/
def check_cb6296618fdc_20 : Branch := ⟨.d, "行政决策可能对大气环境造成严重污染的", "作出决策的人民政府或者有关部门", "通过论证会、听证会等方式，事先听取社会公众的意见", ""⟩
theorem rule_cb6296618fdc_20 (e) :
    evaluate check_cb6296618fdc_20 e = .opposed ↔ Violated check_cb6296618fdc_20 e :=
  conflict_iff _ _
example : tests check_cb6296618fdc_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第四十七条（节选）　无法密闭的，应当采取有效措施减少废气排放。
分句条件义务
-/
def check_cb6296618fdc_47 : Branch := ⟨.d, "无法密闭的", "", "采取有效措施减少废气排放", ""⟩
theorem rule_cb6296618fdc_47 (e) :
    evaluate check_cb6296618fdc_47 e = .opposed ↔ Violated check_cb6296618fdc_47 e :=
  conflict_iff _ _
example : tests check_cb6296618fdc_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第十七条（节选）　出租居民住宅的，应当以原设计为居住空间的房间为最小出租单位，确保房屋符合规定的单间租住人数、人均最低租住面积以及其他消防安全要求。
分句条件义务
-/
def check_077758eb21d3_17 : Branch := ⟨.d, "出租居民住宅的", "", "以原设计为居住空间的房间为最小出租单位，确保房屋符合规定的单间租住人数、人均最低租住面积以及其他消防安全要求", ""⟩
theorem rule_077758eb21d3_17 (e) :
    evaluate check_077758eb21d3_17 e = .opposed ↔ Violated check_077758eb21d3_17 e :=
  conflict_iff _ _
example : tests check_077758eb21d3_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市居民住宅区消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cf4cb8fd265be
原文节选
第十九条（节选）　居民住宅区因客观条件无法设置电动车集中停放场所和配置充电设施的，区县人民政府应当在周边公共区域规划建设电动车集中停放场所，组织配置充电设施。
分句条件义务
-/
def check_077758eb21d3_19 : Branch := ⟨.d, "居民住宅区因客观条件无法设置电动车集中停放场所和配置充电设施的", "区县人民政府", "在周边公共区域规划建设电动车集中停放场所，组织配置充电设施", ""⟩
theorem rule_077758eb21d3_19 (e) :
    evaluate check_077758eb21d3_19 e = .opposed ↔ Violated check_077758eb21d3_19 e :=
  conflict_iff _ _
example : tests check_077758eb21d3_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第二十一条（节选）　经批准占用城市道路的，应当悬挂占用许可证，并在现场设置明显标志和安全防围设施。
条件下的两项义务
-/
def check_138cc67b1861_21 : Branch := ⟨.dd, "经批准占用城市道路的", "", "悬挂占用许可证", "在现场设置明显标志和安全防围设施"⟩
theorem rule_138cc67b1861_21 (e) :
    evaluate check_138cc67b1861_21 e = .opposed ↔ Violated check_138cc67b1861_21 e :=
  conflict_iff _ _
example : tests check_138cc67b1861_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第二十四条（节选）　因紧急抢修施工需要挖掘城市道路、桥涵的，应当通知市政工程设施管理部门和公安交通管理部门，并在二十四小时内补办挖掘手续。
条件下的两项义务
-/
def check_138cc67b1861_24 : Branch := ⟨.dd, "因紧急抢修施工需要挖掘城市道路、桥涵的", "", "通知市政工程设施管理部门和公安交通管理部门", "在二十四小时内补办挖掘手续"⟩
theorem rule_138cc67b1861_24 (e) :
    evaluate check_138cc67b1861_24 e = .opposed ↔ Violated check_138cc67b1861_24 e :=
  conflict_iff _ _
example : tests check_138cc67b1861_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第二十七条（节选）　需要移动位置、扩大面积、延长时间、改变用途的，应当提前办理变更许可手续；
分句条件义务
-/
def check_138cc67b1861_27 : Branch := ⟨.d, "需要移动位置、扩大面积、延长时间、改变用途的", "", "提前办理变更许可手续", ""⟩
theorem rule_138cc67b1861_27 (e) :
    evaluate check_138cc67b1861_27 e = .opposed ↔ Violated check_138cc67b1861_27 e :=
  conflict_iff _ _
example : tests check_138cc67b1861_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第四十条（节选）　从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户等排水用户向城市排水设施排放污水的，应当向市政工程设施管理部门申请领取污水排入排水管网许可证，并按污水排入排水管网许可证的要求排放。
条件下的两项义务
-/
def check_138cc67b1861_40 : Branch := ⟨.dd, "从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户等排水用户向城市排水设施排放污水的", "", "向市政工程设施管理部门申请领取污水排入排水管网许可证", "按污水排入排水管网许可证的要求排放"⟩
theorem rule_138cc67b1861_40 (e) :
    evaluate check_138cc67b1861_40 e = .opposed ↔ Violated check_138cc67b1861_40 e :=
  conflict_iff _ _
example : tests check_138cc67b1861_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第四十六条（节选）　城市污水处理单位不得擅自停运污水处理设施，不得利用城市排水管网蓄滞污水。
两项禁止
-/
def check_138cc67b1861_46 : Branch := ⟨.bb, "", "城市污水处理单位", "擅自停运污水处理设施", "利用城市排水管网蓄滞污水"⟩
theorem rule_138cc67b1861_46 (e) :
    evaluate check_138cc67b1861_46 e = .opposed ↔ Violated check_138cc67b1861_46 e :=
  conflict_iff _ _
example : tests check_138cc67b1861_46 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第五十条（节选）　因施工建设、交通事故等其他人为原因造成照明设施损坏的，责任人应当配合抢修，并承担赔偿责任。
条件下的两项义务
-/
def check_138cc67b1861_50 : Branch := ⟨.dd, "因施工建设、交通事故等其他人为原因造成照明设施损坏的", "责任人", "配合抢修", "承担赔偿责任"⟩
theorem rule_138cc67b1861_50 (e) :
    evaluate check_138cc67b1861_50 e = .opposed ↔ Violated check_138cc67b1861_50 e :=
  conflict_iff _ _
example : tests check_138cc67b1861_50 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第九条（节选）　依法需要具备相应资格的，应当取得相应资格，并在资格等级范围内从事建筑装饰装修活动。
条件下的两项义务
-/
def check_f4013dba9c85_9 : Branch := ⟨.dd, "依法需要具备相应资格的", "", "取得相应资格", "在资格等级范围内从事建筑装饰装修活动"⟩
theorem rule_f4013dba9c85_9 (e) :
    evaluate check_f4013dba9c85_9 e = .opposed ↔ Violated check_f4013dba9c85_9 e :=
  conflict_iff _ _
example : tests check_f4013dba9c85_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第三十六条（节选）　住宅装饰装修活动造成共用部位和设施设备损坏或者相邻权利人的墙体损坏、管道堵塞、渗漏水、停水停电、物品毁坏等的，应当及时修复；
分句条件义务
-/
def check_f4013dba9c85_36 : Branch := ⟨.d, "住宅装饰装修活动造成共用部位和设施设备损坏或者相邻权利人的墙体损坏、管道堵塞、渗漏水、停水停电、物品毁坏等的", "", "及时修复", ""⟩
theorem rule_f4013dba9c85_36 (e) :
    evaluate check_f4013dba9c85_36 e = .opposed ↔ Violated check_f4013dba9c85_36 e :=
  conflict_iff _ _
example : tests check_f4013dba9c85_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d663e1e278d
原文节选
第九条（节选）　未受聘于建设工程勘察、设计单位的，不得从事建设工程勘察、设计活动。
分句条件禁止
-/
def check_09679902a487_9 : Branch := ⟨.b, "未受聘于建设工程勘察、设计单位的", "", "从事建设工程勘察、设计活动", ""⟩
theorem rule_09679902a487_9 (e) :
    evaluate check_09679902a487_9 e = .opposed ↔ Violated check_09679902a487_9 e :=
  conflict_iff _ _
example : tests check_09679902a487_9 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第十条（节选）　确需修改的，应当按照原审批程序进行。
分句条件义务
-/
def check_99a294d7202d_10 : Branch := ⟨.d, "确需修改的", "", "按照原审批程序进行", ""⟩
theorem rule_99a294d7202d_10 (e) :
    evaluate check_99a294d7202d_10 e = .opposed ↔ Violated check_99a294d7202d_10 e :=
  conflict_iff _ _
example : tests check_99a294d7202d_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第二十七条（节选）　户外广告设置行政主管部门作出准予行政许可的决定后，应当将许可信息予以公布，并书面告知市场监管、公安、交通等相关部门。
条件下的两项义务
-/
def check_99a294d7202d_27 : Branch := ⟨.dd, "户外广告设置行政主管部门作出准予行政许可的决定后", "", "将许可信息予以公布", "书面告知市场监管、公安、交通等相关部门"⟩
theorem rule_99a294d7202d_27 (e) :
    evaluate check_99a294d7202d_27 e = .opposed ↔ Violated check_99a294d7202d_27 e :=
  conflict_iff _ _
example : tests check_99a294d7202d_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第二十四条（节选）　道路路面严重破损的，管理单位应当采取限制载重车辆通行或限制机动车辆通行速度等防尘措施，并及时修复破损路面。
条件下的两项义务
-/
def check_725e4391ea74_24 : Branch := ⟨.dd, "道路路面严重破损的", "管理单位", "采取限制载重车辆通行或限制机动车辆通行速度等防尘措施", "及时修复破损路面"⟩
theorem rule_725e4391ea74_24 (e) :
    evaluate check_725e4391ea74_24 e = .opposed ↔ Violated check_725e4391ea74_24 e :=
  conflict_iff _ _
example : tests check_725e4391ea74_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市改革创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796b75db7dc9
原文节选
第十五条（节选）　改革创新方案通过后，有关单位应当向社会公布并及时组织实施；
分句条件义务
-/
def check_9d14d03d1de7_15 : Branch := ⟨.d, "改革创新方案通过后", "有关单位", "向社会公布并及时组织实施", ""⟩
theorem rule_9d14d03d1de7_15 (e) :
    evaluate check_9d14d03d1de7_15 e = .opposed ↔ Violated check_9d14d03d1de7_15 e :=
  conflict_iff _ _
example : tests check_9d14d03d1de7_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第十六条（节选）　装载预拌混凝土、预拌砂浆的专用车辆发生交通违法行为及交通事故时，公安交通管理部门应当及时处理；
分句条件义务
-/
def check_dda4074896c1_16 : Branch := ⟨.d, "装载预拌混凝土、预拌砂浆的专用车辆发生交通违法行为及交通事故时", "公安交通管理部门", "及时处理", ""⟩
theorem rule_dda4074896c1_16 (e) :
    evaluate check_dda4074896c1_16 e = .opposed ↔ Violated check_dda4074896c1_16 e :=
  conflict_iff _ _
example : tests check_dda4074896c1_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第十三条（节选）　遇有警车、消防车、救护车、工程救险车执行紧急任务时，应当主动让行；
分句条件义务
-/
def check_b941546247ee_13 : Branch := ⟨.d, "遇有警车、消防车、救护车、工程救险车执行紧急任务时", "", "主动让行", ""⟩
theorem rule_b941546247ee_13 (e) :
    evaluate check_b941546247ee_13 e = .opposed ↔ Violated check_b941546247ee_13 e :=
  conflict_iff _ _
example : tests check_b941546247ee_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684f2f8e8c0c04
原文节选
第四十五条（节选）　对其中属于违法行为的，应当及时告知有关行政管理部门并协助取证。
分句条件义务
-/
def check_b941546247ee_45 : Branch := ⟨.d, "对其中属于违法行为的", "", "及时告知有关行政管理部门并协助取证", ""⟩
theorem rule_b941546247ee_45 (e) :
    evaluate check_b941546247ee_45 e = .opposed ↔ Violated check_b941546247ee_45 e :=
  conflict_iff _ _
example : tests check_b941546247ee_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第十五条（节选）　建筑物功能发生改变的，应当按照停车位配建标准重新核算停车配建指标，并足额配建。
条件下的两项义务
-/
def check_e298ba20766e_15 : Branch := ⟨.dd, "建筑物功能发生改变的", "", "按照停车位配建标准重新核算停车配建指标", "足额配建"⟩
theorem rule_e298ba20766e_15 (e) :
    evaluate check_e298ba20766e_15 e = .opposed ↔ Violated check_e298ba20766e_15 e :=
  conflict_iff _ _
example : tests check_e298ba20766e_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第二十八条（节选）　机动车监督抽测结果不符合排放标准的，机动车所有人或者使用人应当在规定的检验期限内进行维修治理，并到检验机构复检。
条件下的两项义务
-/
def check_ae33cec9d551_28 : Branch := ⟨.dd, "机动车监督抽测结果不符合排放标准的", "机动车所有人或者使用人", "在规定的检验期限内进行维修治理", "到检验机构复检"⟩
theorem rule_ae33cec9d551_28 (e) :
    evaluate check_ae33cec9d551_28 e = .opposed ↔ Violated check_ae33cec9d551_28 e :=
  conflict_iff _ _
example : tests check_ae33cec9d551_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第二十三条（节选）　建设工程质量检测机构对民用建筑工程及建筑节能材料、产品进行节能检测时，应当执行民用建筑节能强制性标准和相应规范，不得出具虚假报告。
条件下的义务与禁止
-/
def check_954c46650cc6_23 : Branch := ⟨.db, "建设工程质量检测机构对民用建筑工程及建筑节能材料、产品进行节能检测时", "", "执行民用建筑节能强制性标准和相应规范", "出具虚假报告"⟩
theorem rule_954c46650cc6_23 (e) :
    evaluate check_954c46650cc6_23 e = .opposed ↔ Violated check_954c46650cc6_23 e :=
  conflict_iff _ _
example : tests check_954c46650cc6_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第二十六条（节选）　房地产开发企业在销售商品房时，应当按照国家规定向购买人公示所销售房屋的建筑节能信息，并在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明。
条件下的两项义务
-/
def check_954c46650cc6_26 : Branch := ⟨.dd, "房地产开发企业在销售商品房时", "", "按照国家规定向购买人公示所销售房屋的建筑节能信息", "在商品房买卖合同和住宅质量保证书、住宅使用说明书中载明"⟩
theorem rule_954c46650cc6_26 (e) :
    evaluate check_954c46650cc6_26 e = .opposed ↔ Violated check_954c46650cc6_26 e :=
  conflict_iff _ _
example : tests check_954c46650cc6_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第二十七条（节选）　临时征用房屋、运输工具和通信设备的，应当给予补偿；
分句条件义务
-/
def check_d54a50f9525d_27 : Branch := ⟨.d, "临时征用房屋、运输工具和通信设备的", "", "给予补偿", ""⟩
theorem rule_d54a50f9525d_27 (e) :
    evaluate check_d54a50f9525d_27 e = .opposed ↔ Violated check_d54a50f9525d_27 e :=
  conflict_iff _ _
example : tests check_d54a50f9525d_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第八条（节选）　市、区县人民政府每年在向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时，应当报告水环境质量限期达标规划执行情况和排污设施建设情况，并向社会公开。
条件下的两项义务
-/
def check_13c7196527c7_8 : Branch := ⟨.dd, "市、区县人民政府每年在向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时", "", "报告水环境质量限期达标规划执行情况和排污设施建设情况", "向社会公开"⟩
theorem rule_13c7196527c7_8 (e) :
    evaluate check_13c7196527c7_8 e = .opposed ↔ Violated check_13c7196527c7_8 e :=
  conflict_iff _ _
example : tests check_13c7196527c7_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第二十五条（节选）　生态环境主管部门接到报告后，应当及时向本级人民政府报告，并通报相关部门。
条件下的两项义务
-/
def check_13c7196527c7_25 : Branch := ⟨.dd, "生态环境主管部门接到报告后", "", "及时向本级人民政府报告", "通报相关部门"⟩
theorem rule_13c7196527c7_25 (e) :
    evaluate check_13c7196527c7_25 e = .opposed ↔ Violated check_13c7196527c7_25 e :=
  conflict_iff _ _
example : tests check_13c7196527c7_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第四十一条（节选）　城镇污水集中处理设施的运营单位应当保证污水集中处理设施正常运行，不得擅自停运污水集中处理设施或者利用城镇排水管网蓄滞污水。
义务与禁止
-/
def check_13c7196527c7_41 : Branch := ⟨.db, "", "城镇污水集中处理设施的运营单位", "保证污水集中处理设施正常运行", "擅自停运污水集中处理设施或者利用城镇排水管网蓄滞污水"⟩
theorem rule_13c7196527c7_41 (e) :
    evaluate check_13c7196527c7_41 e = .opposed ↔ Violated check_13c7196527c7_41 e :=
  conflict_iff _ _
example : tests check_13c7196527c7_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第五十七条（节选）　造成水土流失的，应当负责治理。
分句条件义务
-/
def check_13c7196527c7_57 : Branch := ⟨.d, "造成水土流失的", "", "负责治理", ""⟩
theorem rule_13c7196527c7_57 (e) :
    evaluate check_13c7196527c7_57 e = .opposed ↔ Violated check_13c7196527c7_57 e :=
  conflict_iff _ _
example : tests check_13c7196527c7_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第十七条（节选）　市、区县人民政府及有关部门应当严格执行湿地保护规划，不得违反规划批准建设项目或者从事其他开发建设活动。
义务与禁止
-/
def check_216763adea20_17 : Branch := ⟨.db, "", "市、区县人民政府及有关部门", "严格执行湿地保护规划", "违反规划批准建设项目或者从事其他开发建设活动"⟩
theorem rule_216763adea20_17 (e) :
    evaluate check_216763adea20_17 e = .opposed ↔ Violated check_216763adea20_17 e :=
  conflict_iff _ _
example : tests check_216763adea20_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第三十三条（节选）　因湿地保护和恢复需要使用农村集体土地的，应当在平等协商、自愿有偿的原则下，依法与土地所有者、承包者、经营者签订相关协议。
分句条件义务
-/
def check_216763adea20_33 : Branch := ⟨.d, "因湿地保护和恢复需要使用农村集体土地的", "", "在平等协商、自愿有偿的原则下，依法与土地所有者、承包者、经营者签订相关协议", ""⟩
theorem rule_216763adea20_33 (e) :
    evaluate check_216763adea20_33 e = .opposed ↔ Violated check_216763adea20_33 e :=
  conflict_iff _ _
example : tests check_216763adea20_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第三十五条（节选）　原已批准修建但不再利用的，应当按照湿地保护行政主管部门及有关部门的要求，及时进行生态修复。
分句条件义务
-/
def check_216763adea20_35 : Branch := ⟨.d, "原已批准修建但不再利用的", "", "按照湿地保护行政主管部门及有关部门的要求，及时进行生态修复", ""⟩
theorem rule_216763adea20_35 (e) :
    evaluate check_216763adea20_35 e = .opposed ↔ Violated check_216763adea20_35 e :=
  conflict_iff _ _
example : tests check_216763adea20_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第四十二条（节选）　没有条件恢复、重建的，应当缴纳湿地恢复费。
分句条件义务
-/
def check_216763adea20_42 : Branch := ⟨.d, "没有条件恢复、重建的", "", "缴纳湿地恢复费", ""⟩
theorem rule_216763adea20_42 (e) :
    evaluate check_216763adea20_42 e = .opposed ↔ Violated check_216763adea20_42 e :=
  conflict_iff _ _
example : tests check_216763adea20_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第二十四条（节选）　管道燃气经营企业受理燃气管网覆盖范围内符合用气条件的燃气用户的供气申请后，应当按照服务承诺的时限进行验收，并及时供气。
条件下的两项义务
-/
def check_4e370f67cd8c_24 : Branch := ⟨.dd, "管道燃气经营企业受理燃气管网覆盖范围内符合用气条件的燃气用户的供气申请后", "", "按照服务承诺的时限进行验收", "及时供气"⟩
theorem rule_4e370f67cd8c_24 (e) :
    evaluate check_4e370f67cd8c_24 e = .opposed ↔ Violated check_4e370f67cd8c_24 e :=
  conflict_iff _ _
example : tests check_4e370f67cd8c_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第二十五条（节选）　因管道燃气设施施工、检修等原因需要降压或者停气的，管道燃气经营企业应当在三日前通知用户，并按通知规定的时间恢复供气；
条件下的两项义务
-/
def check_4e370f67cd8c_25 : Branch := ⟨.dd, "因管道燃气设施施工、检修等原因需要降压或者停气的", "管道燃气经营企业", "在三日前通知用户", "按通知规定的时间恢复供气"⟩
theorem rule_4e370f67cd8c_25 (e) :
    evaluate check_4e370f67cd8c_25 e = .opposed ↔ Violated check_4e370f67cd8c_25 e :=
  conflict_iff _ _
example : tests check_4e370f67cd8c_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第四十八条（节选）　有关单位和个人应当配合监督检查，不得拒绝、妨碍监督检查人员依法履行职责。
义务与禁止
-/
def check_4e370f67cd8c_48 : Branch := ⟨.db, "", "有关单位和个人", "配合监督检查", "拒绝、妨碍监督检查人员依法履行职责"⟩
theorem rule_4e370f67cd8c_48 (e) :
    evaluate check_4e370f67cd8c_48 e = .opposed ↔ Violated check_4e370f67cd8c_48 e :=
  conflict_iff _ _
example : tests check_4e370f67cd8c_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第十八条（节选）　无法送达的，应当在物业管理区域内显著位置公告。
分句条件义务
-/
def check_299bd6a0a564_18 : Branch := ⟨.d, "无法送达的", "", "在物业管理区域内显著位置公告", ""⟩
theorem rule_299bd6a0a564_18 (e) :
    evaluate check_299bd6a0a564_18 e = .opposed ↔ Violated check_299bd6a0a564_18 e :=
  conflict_iff _ _
example : tests check_299bd6a0a564_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第六十三条（节选）　物业服务企业不得以部分业主拖欠物业服务费、不配合管理等为由减少服务内容或者降低服务质量，不得采取中断供水、供电、供气、供热等方式限制或者变相限制专业服务。
两项禁止
-/
def check_299bd6a0a564_63 : Branch := ⟨.bb, "", "物业服务企业", "以部分业主拖欠物业服务费、不配合管理等为由减少服务内容或者降低服务质量", "采取中断供水、供电、供气、供热等方式限制或者变相限制专业服务"⟩
theorem rule_299bd6a0a564_63 (e) :
    evaluate check_299bd6a0a564_63 e = .opposed ↔ Violated check_299bd6a0a564_63 e :=
  conflict_iff _ _
example : tests check_299bd6a0a564_63 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第六十五条（节选）　实行酬金制收费方式的，物业服务企业应当按照规定对物业服务各项资金的收支建立台账，并接受业主委员会核查。
条件下的两项义务
-/
def check_299bd6a0a564_65 : Branch := ⟨.dd, "实行酬金制收费方式的", "物业服务企业", "按照规定对物业服务各项资金的收支建立台账", "接受业主委员会核查"⟩
theorem rule_299bd6a0a564_65 (e) :
    evaluate check_299bd6a0a564_65 e = .opposed ↔ Violated check_299bd6a0a564_65 e :=
  conflict_iff _ _
example : tests check_299bd6a0a564_65 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第七十条（节选）　专业经营单位不得强制物业服务企业代收费用，不得因物业服务企业拒绝代收有关费用而停止向最终用户提供服务。
两项禁止
-/
def check_299bd6a0a564_70 : Branch := ⟨.bb, "", "专业经营单位", "强制物业服务企业代收费用", "因物业服务企业拒绝代收有关费用而停止向最终用户提供服务"⟩
theorem rule_299bd6a0a564_70 (e) :
    evaluate check_299bd6a0a564_70 e = .opposed ↔ Violated check_299bd6a0a564_70 e :=
  conflict_iff _ _
example : tests check_299bd6a0a564_70 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e4347f0c87f4e
原文节选
第十七条（节选）　暂不具备传输条件的，应当按照公安机关的规定定期报送。
分句条件义务
-/
def check_89ac5b2ca3da_17 : Branch := ⟨.d, "暂不具备传输条件的", "", "按照公安机关的规定定期报送", ""⟩
theorem rule_89ac5b2ca3da_17 (e) :
    evaluate check_89ac5b2ca3da_17 e = .opposed ↔ Violated check_89ac5b2ca3da_17 e :=
  conflict_iff _ _
example : tests check_89ac5b2ca3da_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第六条（节选）　劝阻无效的，应当及时向生态环境或者公安、城管部门报告。
分句条件义务
-/
def check_0ca721803c3d_6 : Branch := ⟨.d, "劝阻无效的", "", "及时向生态环境或者公安、城管部门报告", ""⟩
theorem rule_0ca721803c3d_6 (e) :
    evaluate check_0ca721803c3d_6 e = .opposed ↔ Violated check_0ca721803c3d_6 e :=
  conflict_iff _ _
example : tests check_0ca721803c3d_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第十一条（节选）　市人民政府及其有关部门组织编制城乡统筹、城市功能与空间布局、城市综合交通等专项规划时，应当依据声环境质量标准、环境影响评价结论等，提出环境噪声污染技术目标。
分句条件义务
-/
def check_0ca721803c3d_11 : Branch := ⟨.d, "市人民政府及其有关部门组织编制城乡统筹、城市功能与空间布局、城市综合交通等专项规划时", "", "依据声环境质量标准、环境影响评价结论等，提出环境噪声污染技术目标", ""⟩
theorem rule_0ca721803c3d_11 (e) :
    evaluate check_0ca721803c3d_11 e = .opposed ↔ Violated check_0ca721803c3d_11 e :=
  conflict_iff _ _
example : tests check_0ca721803c3d_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第十四条（节选）　商业经营活动中使用空调器、冷却塔、抽风机、发电机、水泵等产生噪声的设备、设施的，应当按规定配置有效的防噪、防振设施，确保产生噪声不超过国家规定的排放标准。
分句条件义务
-/
def check_0ca721803c3d_14 : Branch := ⟨.d, "商业经营活动中使用空调器、冷却塔、抽风机、发电机、水泵等产生噪声的设备、设施的", "", "按规定配置有效的防噪、防振设施，确保产生噪声不超过国家规定的排放标准", ""⟩
theorem rule_0ca721803c3d_14 (e) :
    evaluate check_0ca721803c3d_14 e = .opposed ↔ Violated check_0ca721803c3d_14 e :=
  conflict_iff _ _
example : tests check_0ca721803c3d_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第十七条（节选）　劝阻无效的，应当及时向城市管理综合执法主管部门报告。
分句条件义务
-/
def check_0ca721803c3d_17 : Branch := ⟨.d, "劝阻无效的", "", "及时向城市管理综合执法主管部门报告", ""⟩
theorem rule_0ca721803c3d_17 (e) :
    evaluate check_0ca721803c3d_17 e = .opposed ↔ Violated check_0ca721803c3d_17 e :=
  conflict_iff _ _
example : tests check_0ca721803c3d_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第三十条（节选）　在此期间遇有抢修、抢险、应急作业的，应当采取有效噪声防护措施，并向生态环境主管部门报告。
条件下的两项义务
-/
def check_0ca721803c3d_30 : Branch := ⟨.dd, "在此期间遇有抢修、抢险、应急作业的", "", "采取有效噪声防护措施", "向生态环境主管部门报告"⟩
theorem rule_0ca721803c3d_30 (e) :
    evaluate check_0ca721803c3d_30 e = .opposed ↔ Violated check_0ca721803c3d_30 e :=
  conflict_iff _ _
example : tests check_0ca721803c3d_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第四十四条（节选）　经依法批准销售的新建居民住宅可能受到工业、交通运输、住宅小区附属设备等噪声污染的，房地产开发经营者应当在销售场所公示所销售住宅的建筑隔声设计、可能受到的噪声污染情况以及采取的防治措施，并在售房合同中予以明确。
条件下的两项义务
-/
def check_0ca721803c3d_44 : Branch := ⟨.dd, "经依法批准销售的新建居民住宅可能受到工业、交通运输、住宅小区附属设备等噪声污染的", "房地产开发经营者", "在销售场所公示所销售住宅的建筑隔声设计、可能受到的噪声污染情况以及采取的防治措施", "在售房合同中予以明确"⟩
theorem rule_0ca721803c3d_44 (e) :
    evaluate check_0ca721803c3d_44 e = .opposed ↔ Violated check_0ca721803c3d_44 e :=
  conflict_iff _ _
example : tests check_0ca721803c3d_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f989f1ca8
原文节选
第四十五条（节选）　实施现场检查时，应当有两名以上行政执法人员，并出示行政执法证件。
条件下的两项义务
-/
def check_0ca721803c3d_45 : Branch := ⟨.dd, "实施现场检查时", "", "有两名以上行政执法人员", "出示行政执法证件"⟩
theorem rule_0ca721803c3d_45 (e) :
    evaluate check_0ca721803c3d_45 e = .opposed ↔ Violated check_0ca721803c3d_45 e :=
  conflict_iff _ _
example : tests check_0ca721803c3d_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第二十条（节选）　确需关闭、闲置或者拆除的，应当经市、所在地区县城市管理部门商生态环境管理部门同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_bd90f033091b_20 : Branch := ⟨.dd, "确需关闭、闲置或者拆除的", "", "经市、所在地区县城市管理部门商生态环境管理部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_bd90f033091b_20 (e) :
    evaluate check_bd90f033091b_20 e = .opposed ↔ Violated check_bd90f033091b_20 e :=
  conflict_iff _ _
example : tests check_bd90f033091b_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第五十七条（节选）　不具备修缮能力的，市、相关区县人民政府应当给予帮助。
分句条件义务
-/
def check_d3c2dd0ec7f5_57 : Branch := ⟨.d, "不具备修缮能力的", "市、相关区县人民政府", "给予帮助", ""⟩
theorem rule_d3c2dd0ec7f5_57 (e) :
    evaluate check_d3c2dd0ec7f5_57 e = .opposed ↔ Violated check_d3c2dd0ec7f5_57 e :=
  conflict_iff _ _
example : tests check_d3c2dd0ec7f5_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第七十四条（节选）　活动结束后，拍摄单位和举办单位应当按照环境保护方案，恢复环境。
分句条件义务
-/
def check_d3c2dd0ec7f5_74 : Branch := ⟨.d, "活动结束后", "拍摄单位和举办单位", "按照环境保护方案，恢复环境", ""⟩
theorem rule_d3c2dd0ec7f5_74 (e) :
    evaluate check_d3c2dd0ec7f5_74 e = .opposed ↔ Violated check_d3c2dd0ec7f5_74 e :=
  conflict_iff _ _
example : tests check_d3c2dd0ec7f5_74 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e224572110
原文节选
第二十六条（节选）　发现被审计、检查单位有税收违法行为的，税务机关应当根据决定，依法征收税款、滞纳金。
分句条件义务
-/
def check_a364d2d0eba5_26 : Branch := ⟨.d, "发现被审计、检查单位有税收违法行为的", "税务机关", "根据决定，依法征收税款、滞纳金", ""⟩
theorem rule_a364d2d0eba5_26 (e) :
    evaluate check_a364d2d0eba5_26 e = .opposed ↔ Violated check_a364d2d0eba5_26 e :=
  conflict_iff _ _
example : tests check_a364d2d0eba5_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第二十条（节选）　任何单位和个人不得侵占、损毁、擅自移动用水计量设施，不得干扰用水计量。
两项禁止
-/
def check_4cd559c5f47e_20 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损毁、擅自移动用水计量设施", "干扰用水计量"⟩
theorem rule_4cd559c5f47e_20 (e) :
    evaluate check_4cd559c5f47e_20 e = .opposed ↔ Violated check_4cd559c5f47e_20 e :=
  conflict_iff _ _
example : tests check_4cd559c5f47e_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第十七条（节选）　在与蔬菜基地相邻地带进行建设的，应当负责保护蔬菜基地的动力、排灌、道路等生产设施，不得影响菜田的生产。
条件下的义务与禁止
-/
def check_3b62a3db8c7f_17 : Branch := ⟨.db, "在与蔬菜基地相邻地带进行建设的", "", "负责保护蔬菜基地的动力、排灌、道路等生产设施", "影响菜田的生产"⟩
theorem rule_3b62a3db8c7f_17 (e) :
    evaluate check_3b62a3db8c7f_17 e = .opposed ↔ Violated check_3b62a3db8c7f_17 e :=
  conflict_iff _ _
example : tests check_3b62a3db8c7f_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd
原文节选
第四条（节选）　没有依据的，不得作为办理行政审批的条件。
分句条件禁止
-/
def check_9e51e4e5653c_4 : Branch := ⟨.b, "没有依据的", "", "作为办理行政审批的条件", ""⟩
theorem rule_9e51e4e5653c_4 (e) :
    evaluate check_9e51e4e5653c_4 e = .opposed ↔ Violated check_9e51e4e5653c_4 e :=
  conflict_iff _ _
example : tests check_9e51e4e5653c_4 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第十二条（节选）　任何单位和个人不得擅自改装机动车辆，不得驾驶擅自改装的机动车上道路行驶。
两项禁止
-/
def check_7a974c3dd5b4_12 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改装机动车辆", "驾驶擅自改装的机动车上道路行驶"⟩
theorem rule_7a974c3dd5b4_12 (e) :
    evaluate check_7a974c3dd5b4_12 e = .opposed ↔ Violated check_7a974c3dd5b4_12 e :=
  conflict_iff _ _
example : tests check_7a974c3dd5b4_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第二十三条（节选）　道路施工需要车辆绕行的，施工单位应当在进入该作业路段路口的显著位置，设置清晰、醒目的车辆分流引导标志。
分句条件义务
-/
def check_7a974c3dd5b4_23 : Branch := ⟨.d, "道路施工需要车辆绕行的", "施工单位", "在进入该作业路段路口的显著位置，设置清晰、醒目的车辆分流引导标志", ""⟩
theorem rule_7a974c3dd5b4_23 (e) :
    evaluate check_7a974c3dd5b4_23 e = .opposed ↔ Violated check_7a974c3dd5b4_23 e :=
  conflict_iff _ _
example : tests check_7a974c3dd5b4_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第二十五条（节选）　犬只死亡的，养犬人、养犬单位或者相关人员应当将犬只尸体送至指定的无害化处理场所，不得自行掩埋或者乱扔犬只尸体。
条件下的义务与禁止
-/
def check_763c0c26e42b_25 : Branch := ⟨.db, "犬只死亡的", "养犬人、养犬单位或者相关人员", "将犬只尸体送至指定的无害化处理场所", "自行掩埋或者乱扔犬只尸体"⟩
theorem rule_763c0c26e42b_25 (e) :
    evaluate check_763c0c26e42b_25 e = .opposed ↔ Violated check_763c0c26e42b_25 e :=
  conflict_iff _ _
example : tests check_763c0c26e42b_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第十三条（节选）　已建成使用的，应当按照城市发展规划和有利于集中供热、节能环保的原则予以改造，并逐步并入集中供热。
条件下的两项义务
-/
def check_e4c0864c3966_13 : Branch := ⟨.dd, "已建成使用的", "", "按照城市发展规划和有利于集中供热、节能环保的原则予以改造", "逐步并入集中供热"⟩
theorem rule_e4c0864c3966_13 (e) :
    evaluate check_e4c0864c3966_13 e = .opposed ↔ Violated check_e4c0864c3966_13 e :=
  conflict_iff _ _
example : tests check_e4c0864c3966_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第十五条（节选）　因穿越施工造成相关建筑或者设施损坏的，建设单位应当及时修复；
分句条件义务
-/
def check_e4c0864c3966_15 : Branch := ⟨.d, "因穿越施工造成相关建筑或者设施损坏的", "建设单位", "及时修复", ""⟩
theorem rule_e4c0864c3966_15 (e) :
    evaluate check_e4c0864c3966_15 e = .opposed ↔ Violated check_e4c0864c3966_15 e :=
  conflict_iff _ _
example : tests check_e4c0864c3966_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第三十四条（节选）　具备分户用热计量条件的，供热企业应当按照用热量收费，热费按照基本热价和计量热价相结合的方式核算；
分句条件义务
-/
def check_e4c0864c3966_34 : Branch := ⟨.d, "具备分户用热计量条件的", "供热企业", "按照用热量收费，热费按照基本热价和计量热价相结合的方式核算", ""⟩
theorem rule_e4c0864c3966_34 (e) :
    evaluate check_e4c0864c3966_34 e = .opposed ↔ Violated check_e4c0864c3966_34 e :=
  conflict_iff _ _
example : tests check_e4c0864c3966_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西安市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49
原文节选
第十一条（节选）　接到请求的组织和单位应当积极救助，不得拒绝、推诿。
义务与禁止
-/
def check_0e210d04a60f_11 : Branch := ⟨.db, "", "接到请求的组织和单位", "积极救助", "拒绝、推诿"⟩
theorem rule_0e210d04a60f_11 (e) :
    evaluate check_0e210d04a60f_11 e = .opposed ↔ Violated check_0e210d04a60f_11 e :=
  conflict_iff _ _
example : tests check_0e210d04a60f_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西安市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49
原文节选
第十二条（节选）　社区居民委员会、村民委员会、企事业单位发现正在实施家庭暴力的，应当及时予以劝阻制止；
分句条件义务
-/
def check_0e210d04a60f_12 : Branch := ⟨.d, "社区居民委员会、村民委员会、企事业单位发现正在实施家庭暴力的", "", "及时予以劝阻制止", ""⟩
theorem rule_0e210d04a60f_12 (e) :
    evaluate check_0e210d04a60f_12 e = .opposed ↔ Violated check_0e210d04a60f_12 e :=
  conflict_iff _ _
example : tests check_0e210d04a60f_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
