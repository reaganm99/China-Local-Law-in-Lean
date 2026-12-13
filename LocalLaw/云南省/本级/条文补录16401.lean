import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第四十二条（节选）　开展医保支付方式改革时应当充分考虑中医药特色，对中医特色优势病种给予倾斜，探索符合中医药规律的医保支付方式。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e0158d0e7f7b_42 : Rule :=
  ⟨"开展医保支付方式改革时", "本分句依上下文确定的适用主体", "", "充分考虑中医药特色，对中医特色优势病种给予倾斜，探索符合中医药规律的医保支付方式", .duty⟩
theorem rule_e0158d0e7f7b_42 (e : Evidence) :
    review check_e0158d0e7f7b_42 e = outcome check_e0158d0e7f7b_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0158d0e7f7b_42.context = .yes ∧ e.party check_e0158d0e7f7b_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0158d0e7f7b_42.action = .yes ∧ qualification check_e0158d0e7f7b_42 e = .yes :=
  review_iff check_e0158d0e7f7b_42 e
example : tests check_e0158d0e7f7b_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第三十五条（节选）　企业工会的经费、财产和国家拨给工会使用的不动产受法律保护，任何组织和个人不得侵占、挪用和任意调拨，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7f8c9d6542a0_35 : Rule :=
  ⟨"企业工会的经费、财产和国家拨给工会使用的不动产受法律保护", "任何组织和个人", "", "侵占、挪用和任意调拨", .ban⟩
theorem rule_7f8c9d6542a0_35 (e : Evidence) :
    review check_7f8c9d6542a0_35 e = outcome check_7f8c9d6542a0_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_7f8c9d6542a0_35.context = .yes ∧ e.party check_7f8c9d6542a0_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7f8c9d6542a0_35.action = .yes ∧ qualification check_7f8c9d6542a0_35 e = .yes :=
  review_iff check_7f8c9d6542a0_35 e
example : tests check_7f8c9d6542a0_35 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd403c1c06
原文节选
第十三条（节选）　协商代表应当保守在工资集体协商过程中知悉的企业商业秘密，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0cffaca70271_13 : Rule :=
  ⟨"本条适用范围与共同条件", "协商代表", "", "保守在工资集体协商过程中知悉的企业商业秘密", .duty⟩
theorem rule_0cffaca70271_13 (e : Evidence) :
    review check_0cffaca70271_13 e = outcome check_0cffaca70271_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_0cffaca70271_13.context = .yes ∧ e.party check_0cffaca70271_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0cffaca70271_13.action = .yes ∧ qualification check_0cffaca70271_13 e = .yes :=
  review_iff check_0cffaca70271_13 e
example : tests check_0cffaca70271_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第十条（节选）　民族自治地方可以根据本地区科学技术进步的需要，加强乡镇科技管理，在乡、民族乡、镇人民政府配备专职科技助理，逐步选配科技副乡、镇长，负责乡、民族乡、镇科技管理工作。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_7a5747c9611a_10 : Rule :=
  ⟨"民族自治地方", "本分句依上下文确定的适用主体", "", "根据本地区科学技术进步的需要，加强乡镇科技管理，在乡、民族乡、镇人民政府配备专职科技助理，逐步选配科技副乡、镇长，负责乡、民族乡、镇科技管理工作", .choice⟩
theorem rule_7a5747c9611a_10 (e : Evidence) :
    review check_7a5747c9611a_10 e = outcome check_7a5747c9611a_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a5747c9611a_10.context = .yes ∧ e.party check_7a5747c9611a_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a5747c9611a_10.action = .yes ∧ qualification check_7a5747c9611a_10 e = .yes :=
  review_iff check_7a5747c9611a_10 e
example : tests check_7a5747c9611a_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第二十五条（节选）　具备条件的地区，可以逐步提高统筹层次。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_60583ffdd8c4_25 : Rule :=
  ⟨"具备条件的地区，", "本分句依上下文确定的适用主体", "", "逐步提高统筹层次", .choice⟩
theorem rule_60583ffdd8c4_25 (e : Evidence) :
    review check_60583ffdd8c4_25 e = outcome check_60583ffdd8c4_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_60583ffdd8c4_25.context = .yes ∧ e.party check_60583ffdd8c4_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60583ffdd8c4_25.action = .yes ∧ qualification check_60583ffdd8c4_25 e = .yes :=
  review_iff check_60583ffdd8c4_25 e
example : tests check_60583ffdd8c4_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第二十七条（节选）　新型农村合作医疗经办机构负责新型农村合作医疗的业务管理，其人员经费和工作经费应当列入同级财政预算，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_60583ffdd8c4_27 : Rule :=
  ⟨"新型农村合作医疗经办机构负责新型农村合作医疗的业务管理，其人员经费和工作经费", "本分句依上下文确定的适用主体", "", "列入同级财政预算", .duty⟩
theorem rule_60583ffdd8c4_27 (e : Evidence) :
    review check_60583ffdd8c4_27 e = outcome check_60583ffdd8c4_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_60583ffdd8c4_27.context = .yes ∧ e.party check_60583ffdd8c4_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_60583ffdd8c4_27.action = .yes ∧ qualification check_60583ffdd8c4_27 e = .yes :=
  review_iff check_60583ffdd8c4_27 e
example : tests check_60583ffdd8c4_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第二十四条（节选）　不得为未经本医疗机构医师（士）、助产人员亲自接产的婴儿出具出生医学证明。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eb51bd8a8dac_24 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "为未经本医疗机构医师（士）、助产人员亲自接产的婴儿出具出生医学证明", .ban⟩
theorem rule_eb51bd8a8dac_24 (e : Evidence) :
    review check_eb51bd8a8dac_24 e = outcome check_eb51bd8a8dac_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb51bd8a8dac_24.context = .yes ∧ e.party check_eb51bd8a8dac_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb51bd8a8dac_24.action = .yes ∧ qualification check_eb51bd8a8dac_24 e = .yes :=
  review_iff check_eb51bd8a8dac_24 e
example : tests check_eb51bd8a8dac_24 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第四十四条（节选）　被判处拘役、受拘留处罚的人也可以在选举日回原选区参加选举。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_dbd3652ddcc7_44 : Rule :=
  ⟨"被判处拘役、受拘留处罚的人也", "本分句依上下文确定的适用主体", "", "在选举日回原选区参加选举", .choice⟩
theorem rule_dbd3652ddcc7_44 (e : Evidence) :
    review check_dbd3652ddcc7_44 e = outcome check_dbd3652ddcc7_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbd3652ddcc7_44.context = .yes ∧ e.party check_dbd3652ddcc7_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbd3652ddcc7_44.action = .yes ∧ qualification check_dbd3652ddcc7_44 e = .yes :=
  review_iff check_dbd3652ddcc7_44 e
example : tests check_dbd3652ddcc7_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第十五条（节选）　承办单位研究办理代表建议、批评和意见，应当加强与代表的联系和沟通，坚持先协商后答复，通过调研、座谈、走访等多种方式，充分听取代表意见，并尽可能与代表面商；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e934690c6559_15 : Rule :=
  ⟨"承办单位研究办理代表建议、批评和意见，", "本分句依上下文确定的适用主体", "", "加强与代表的联系和沟通，坚持先协商后答复，通过调研、座谈、走访等多种方式，充分听取代表意见，并尽可能与代表面商", .duty⟩
theorem rule_e934690c6559_15 (e : Evidence) :
    review check_e934690c6559_15 e = outcome check_e934690c6559_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e934690c6559_15.context = .yes ∧ e.party check_e934690c6559_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e934690c6559_15.action = .yes ∧ qualification check_e934690c6559_15 e = .yes :=
  review_iff check_e934690c6559_15 e
example : tests check_e934690c6559_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第三十五条（节选）　中小学校、幼儿园应当在上学、放学、课间、集体活动等时段，在校内容易发生人群拥挤的通道，安排人员引导学生有序通行。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_97b28c9ae061_35 : Rule :=
  ⟨"中小学校、幼儿园", "本分句依上下文确定的适用主体", "", "在上学、放学、课间、集体活动等时段，在校内容易发生人群拥挤的通道，安排人员引导学生有序通行", .duty⟩
theorem rule_97b28c9ae061_35 (e : Evidence) :
    review check_97b28c9ae061_35 e = outcome check_97b28c9ae061_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_97b28c9ae061_35.context = .yes ∧ e.party check_97b28c9ae061_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97b28c9ae061_35.action = .yes ∧ qualification check_97b28c9ae061_35 e = .yes :=
  review_iff check_97b28c9ae061_35 e
example : tests check_97b28c9ae061_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第三十二条（节选）　生产经营单位应当关注从业人员的身体、心理状况和行为习惯，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2f23ad7f1a9c_32 : Rule :=
  ⟨"本条适用范围与共同条件", "生产经营单位", "", "关注从业人员的身体、心理状况和行为习惯", .duty⟩
theorem rule_2f23ad7f1a9c_32 (e : Evidence) :
    review check_2f23ad7f1a9c_32 e = outcome check_2f23ad7f1a9c_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_2f23ad7f1a9c_32.context = .yes ∧ e.party check_2f23ad7f1a9c_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2f23ad7f1a9c_32.action = .yes ∧ qualification check_2f23ad7f1a9c_32 e = .yes :=
  review_iff check_2f23ad7f1a9c_32 e
example : tests check_2f23ad7f1a9c_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第三条（节选）　必要时可以通过我国驻外国的外交代表机关、领事机关或者归国华侨联合会提供协助。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e50a3e8d0d6a_3 : Rule :=
  ⟨"必要时", "本分句依上下文确定的适用主体", "", "通过我国驻外国的外交代表机关、领事机关或者归国华侨联合会提供协助", .choice⟩
theorem rule_e50a3e8d0d6a_3 (e : Evidence) :
    review check_e50a3e8d0d6a_3 e = outcome check_e50a3e8d0d6a_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e50a3e8d0d6a_3.context = .yes ∧ e.party check_e50a3e8d0d6a_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e50a3e8d0d6a_3.action = .yes ∧ qualification check_e50a3e8d0d6a_3 e = .yes :=
  review_iff check_e50a3e8d0d6a_3 e
example : tests check_e50a3e8d0d6a_3 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第十一条（节选）　未成年人的父母或者其他监护人应当树立正确的家庭教育理念，承担家庭教育的主体责任，重视家庭建设，树立家庭美德，传承优良家风，创造良好、和睦、文明的家庭环境。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_56303d26da9f_11 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "树立正确的家庭教育理念，承担家庭教育的主体责任，重视家庭建设，树立家庭美德，传承优良家风，创造良好、和睦、文明的家庭环境", .duty⟩
theorem rule_56303d26da9f_11 (e : Evidence) :
    review check_56303d26da9f_11 e = outcome check_56303d26da9f_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_56303d26da9f_11.context = .yes ∧ e.party check_56303d26da9f_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_56303d26da9f_11.action = .yes ∧ qualification check_56303d26da9f_11 e = .yes :=
  review_iff check_56303d26da9f_11 e
example : tests check_56303d26da9f_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192940b6a7d3a87
原文节选
第三十条（节选）　省科学技术行政主管部门应当公示监督检查结果。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_401aef5601ea_30 : Rule :=
  ⟨"本条适用范围与共同条件", "省科学技术行政主管部门", "", "公示监督检查结果", .duty⟩
theorem rule_401aef5601ea_30 (e : Evidence) :
    review check_401aef5601ea_30 e = outcome check_401aef5601ea_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_401aef5601ea_30.context = .yes ∧ e.party check_401aef5601ea_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_401aef5601ea_30.action = .yes ∧ qualification check_401aef5601ea_30 e = .yes :=
  review_iff check_401aef5601ea_30 e
example : tests check_401aef5601ea_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第十五条（节选）　未成年人的父母或者其他监护人应当合理安排未成年人学习、休息、娱乐和体育锻炼的时间，避免加重未成年人学习负担，预防未成年人沉迷网络。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d0a85bb772f3_15 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "合理安排未成年人学习、休息、娱乐和体育锻炼的时间，避免加重未成年人学习负担，预防未成年人沉迷网络", .duty⟩
theorem rule_d0a85bb772f3_15 (e : Evidence) :
    review check_d0a85bb772f3_15 e = outcome check_d0a85bb772f3_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d0a85bb772f3_15.context = .yes ∧ e.party check_d0a85bb772f3_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d0a85bb772f3_15.action = .yes ∧ qualification check_d0a85bb772f3_15 e = .yes :=
  review_iff check_d0a85bb772f3_15 e
example : tests check_d0a85bb772f3_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第三十七条（节选）　罚款必须使用财政部门统一印制的专用凭证，罚没收入全部上缴同级财政。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5ef6de54a6c4_37 : Rule :=
  ⟨"罚款", "本分句依上下文确定的适用主体", "", "使用财政部门统一印制的专用凭证，罚没收入全部上缴同级财政", .duty⟩
theorem rule_5ef6de54a6c4_37 (e : Evidence) :
    review check_5ef6de54a6c4_37 e = outcome check_5ef6de54a6c4_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_5ef6de54a6c4_37.context = .yes ∧ e.party check_5ef6de54a6c4_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5ef6de54a6c4_37.action = .yes ∧ qualification check_5ef6de54a6c4_37 e = .yes :=
  review_iff check_5ef6de54a6c4_37 e
example : tests check_5ef6de54a6c4_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第十八条（节选）　抗震防灾规划中的抗震设防标准、建设用地的抗震评价与要求、抗震防灾措施，应当列为城乡总体规划的强制性内容，作为编制城乡详细规划的依据。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6f45621a6835_18 : Rule :=
  ⟨"抗震防灾规划中的抗震设防标准、建设用地的抗震评价与要求、抗震防灾措施，", "本分句依上下文确定的适用主体", "", "列为城乡总体规划的强制性内容，作为编制城乡详细规划的依据", .duty⟩
theorem rule_6f45621a6835_18 (e : Evidence) :
    review check_6f45621a6835_18 e = outcome check_6f45621a6835_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f45621a6835_18.context = .yes ∧ e.party check_6f45621a6835_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f45621a6835_18.action = .yes ∧ qualification check_6f45621a6835_18 e = .yes :=
  review_iff check_6f45621a6835_18 e
example : tests check_6f45621a6835_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第十一条（节选）　未经验评质量等级或者验评为不合格建设工程不得交付使用。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4b13c7f8c6f2_11 : Rule :=
  ⟨"未经验评质量等级或者验评为不合格建设工程", "本分句依上下文确定的适用主体", "", "交付使用", .ban⟩
theorem rule_4b13c7f8c6f2_11 (e : Evidence) :
    review check_4b13c7f8c6f2_11 e = outcome check_4b13c7f8c6f2_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_4b13c7f8c6f2_11.context = .yes ∧ e.party check_4b13c7f8c6f2_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4b13c7f8c6f2_11.action = .yes ∧ qualification check_4b13c7f8c6f2_11 e = .yes :=
  review_iff check_4b13c7f8c6f2_11 e
example : tests check_4b13c7f8c6f2_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第二十四条（节选）　经认定登记的技术合同，当事人可以凭认定登记证明，按国家规定申请办理减免税手续；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_082ac1a05497_24 : Rule :=
  ⟨"经认定登记的技术合同", "当事人", "", "凭认定登记证明，按国家规定申请办理减免税手续", .choice⟩
theorem rule_082ac1a05497_24 (e : Evidence) :
    review check_082ac1a05497_24 e = outcome check_082ac1a05497_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_082ac1a05497_24.context = .yes ∧ e.party check_082ac1a05497_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_082ac1a05497_24.action = .yes ∧ qualification check_082ac1a05497_24 e = .yes :=
  review_iff check_082ac1a05497_24 e
example : tests check_082ac1a05497_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第十八条（节选）　招标文件出售时间不得少于5日。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_9f542fa7761f_18 : Rule :=
  ⟨"招标文件出售时间", "本分句依上下文确定的适用主体", "", "少于5日", .ban⟩
theorem rule_9f542fa7761f_18 (e : Evidence) :
    review check_9f542fa7761f_18 e = outcome check_9f542fa7761f_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9f542fa7761f_18.context = .yes ∧ e.party check_9f542fa7761f_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9f542fa7761f_18.action = .yes ∧ qualification check_9f542fa7761f_18 e = .yes :=
  review_iff check_9f542fa7761f_18 e
example : tests check_9f542fa7761f_18 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第二十条（节选）　销售林木良种种子的还应当附有良种销售凭证。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_b940776861cd_20 : Rule :=
  ⟨"销售林木良种种子的还", "本分句依上下文确定的适用主体", "", "附有良种销售凭证", .duty⟩
theorem rule_b940776861cd_20 (e : Evidence) :
    review check_b940776861cd_20 e = outcome check_b940776861cd_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_b940776861cd_20.context = .yes ∧ e.party check_b940776861cd_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b940776861cd_20.action = .yes ∧ qualification check_b940776861cd_20 e = .yes :=
  review_iff check_b940776861cd_20 e
example : tests check_b940776861cd_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第二十二条（节选）　禁止在公共场所停放遗体、灵柩、搭设灵棚（堂）、游丧等妨碍公共秩序，侵害他人合法权益的殡葬行为。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4491ad461c80_22 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在公共场所停放遗体、灵柩、搭设灵棚（堂）、游丧等妨碍公共秩序，侵害他人合法权益的殡葬行为", .ban⟩
theorem rule_4491ad461c80_22 (e : Evidence) :
    review check_4491ad461c80_22 e = outcome check_4491ad461c80_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_4491ad461c80_22.context = .yes ∧ e.party check_4491ad461c80_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4491ad461c80_22.action = .yes ∧ qualification check_4491ad461c80_22 e = .yes :=
  review_iff check_4491ad461c80_22 e
example : tests check_4491ad461c80_22 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第四十条（节选）　机场、车站、港口、医院、商场、宾馆、旅游景区等公共场所，应当平等地向各民族公民提供公共服务，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2591f34581ed_40 : Rule :=
  ⟨"机场、车站、港口、医院、商场、宾馆、旅游景区等公共场所，", "本分句依上下文确定的适用主体", "", "平等地向各民族公民提供公共服务", .duty⟩
theorem rule_2591f34581ed_40 (e : Evidence) :
    review check_2591f34581ed_40 e = outcome check_2591f34581ed_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_2591f34581ed_40.context = .yes ∧ e.party check_2591f34581ed_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2591f34581ed_40.action = .yes ∧ qualification check_2591f34581ed_40 e = .yes :=
  review_iff check_2591f34581ed_40 e
example : tests check_2591f34581ed_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省民族团结进步示范区建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501692389cc0318b8
原文节选
第四十三条（节选）　民族事务、公安等部门接到举报后应当依法及时处理。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2591f34581ed_43 : Rule :=
  ⟨"民族事务、公安等部门接到举报后", "本分句依上下文确定的适用主体", "", "依法及时处理", .duty⟩
theorem rule_2591f34581ed_43 (e : Evidence) :
    review check_2591f34581ed_43 e = outcome check_2591f34581ed_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_2591f34581ed_43.context = .yes ∧ e.party check_2591f34581ed_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2591f34581ed_43.action = .yes ∧ qualification check_2591f34581ed_43 e = .yes :=
  review_iff check_2591f34581ed_43 e
example : tests check_2591f34581ed_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第四十条（节选）　赔偿后，销售者可以依法向生产者或者其他经营者追偿。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_213c6e873c81_40 : Rule :=
  ⟨"赔偿后，销售者", "本分句依上下文确定的适用主体", "", "依法向生产者或者其他经营者追偿", .choice⟩
theorem rule_213c6e873c81_40 (e : Evidence) :
    review check_213c6e873c81_40 e = outcome check_213c6e873c81_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_213c6e873c81_40.context = .yes ∧ e.party check_213c6e873c81_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_213c6e873c81_40.action = .yes ∧ qualification check_213c6e873c81_40 e = .yes :=
  review_iff check_213c6e873c81_40 e
example : tests check_213c6e873c81_40 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《云南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c6a07d4530af
原文节选
第二十七条（节选）　禁止破坏鸟类和水生生物的生存环境。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bef07a7c59a9_27 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "破坏鸟类和水生生物的生存环境", .ban⟩
theorem rule_bef07a7c59a9_27 (e : Evidence) :
    review check_bef07a7c59a9_27 e = outcome check_bef07a7c59a9_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_bef07a7c59a9_27.context = .yes ∧ e.party check_bef07a7c59a9_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bef07a7c59a9_27.action = .yes ∧ qualification check_bef07a7c59a9_27 e = .yes :=
  review_iff check_bef07a7c59a9_27 e
example : tests check_bef07a7c59a9_27 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文节选
第九条（节选）　禁止在划定的珍贵树种保护区、禁伐区内排放废水、废气，倾倒废渣，或者从事取土、堆物等破坏珍贵树种生存环境的活动。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_6f346e22ed29_9 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "在划定的珍贵树种保护区、禁伐区内排放废水、废气，倾倒废渣，或者从事取土、堆物等破坏珍贵树种生存环境的活动", .ban⟩
theorem rule_6f346e22ed29_9 (e : Evidence) :
    review check_6f346e22ed29_9 e = outcome check_6f346e22ed29_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_6f346e22ed29_9.context = .yes ∧ e.party check_6f346e22ed29_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6f346e22ed29_9.action = .yes ∧ qualification check_6f346e22ed29_9 e = .yes :=
  review_iff check_6f346e22ed29_9 e
example : tests check_6f346e22ed29_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第二十二条（节选）　造成损害的，应当依法赔偿。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_79a220f59bf1_22 : Rule :=
  ⟨"造成损害的，", "本分句依上下文确定的适用主体", "", "依法赔偿", .duty⟩
theorem rule_79a220f59bf1_22 (e : Evidence) :
    review check_79a220f59bf1_22 e = outcome check_79a220f59bf1_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_79a220f59bf1_22.context = .yes ∧ e.party check_79a220f59bf1_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79a220f59bf1_22.action = .yes ∧ qualification check_79a220f59bf1_22 e = .yes :=
  review_iff check_79a220f59bf1_22 e
example : tests check_79a220f59bf1_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第二十条（节选）　种植、加工工业大麻的单位和个人应当取得相关许可证，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_0b7bf317dc4a_20 : Rule :=
  ⟨"本条适用范围与共同条件", "种植、加工工业大麻的单位和个人", "", "取得相关许可证", .duty⟩
theorem rule_0b7bf317dc4a_20 (e : Evidence) :
    review check_0b7bf317dc4a_20 e = outcome check_0b7bf317dc4a_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_0b7bf317dc4a_20.context = .yes ∧ e.party check_0b7bf317dc4a_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0b7bf317dc4a_20.action = .yes ∧ qualification check_0b7bf317dc4a_20 e = .yes :=
  review_iff check_0b7bf317dc4a_20 e
example : tests check_0b7bf317dc4a_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c56c16f70
原文节选
第十一条（节选）　县级以上人民政府及其所属部门制定和发布规范性文件，涉及重大行政处罚、行政许可、行政收费以及成立行政执法组织的，事前应当由本级人民政府的法制工作机构或者本部门的法制工作机构提出是否合法的审查意见。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_c082dad216e7_11 : Rule :=
  ⟨"县级以上人民政府及其所属部门制定和发布规范性文件，涉及重大行政处罚、行政许可、行政收费以及成立行政执法组织的，事前", "本分句依上下文确定的适用主体", "", "由本级人民政府的法制工作机构或者本部门的法制工作机构提出是否合法的审查意见", .duty⟩
theorem rule_c082dad216e7_11 (e : Evidence) :
    review check_c082dad216e7_11 e = outcome check_c082dad216e7_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_c082dad216e7_11.context = .yes ∧ e.party check_c082dad216e7_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c082dad216e7_11.action = .yes ∧ qualification check_c082dad216e7_11 e = .yes :=
  review_iff check_c082dad216e7_11 e
example : tests check_c082dad216e7_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第三十七条（节选）　公安机关、人民检察院、人民法院办理未成年人刑事案件，应当遵循教育、感化、挽救的方针，坚持教育为主、惩罚为辅的原则；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ad2cf94bfbcd_37 : Rule :=
  ⟨"公安机关、人民检察院、人民法院办理未成年人刑事案件，", "本分句依上下文确定的适用主体", "", "遵循教育、感化、挽救的方针，坚持教育为主、惩罚为辅的原则", .duty⟩
theorem rule_ad2cf94bfbcd_37 (e : Evidence) :
    review check_ad2cf94bfbcd_37 e = outcome check_ad2cf94bfbcd_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad2cf94bfbcd_37.context = .yes ∧ e.party check_ad2cf94bfbcd_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad2cf94bfbcd_37.action = .yes ∧ qualification check_ad2cf94bfbcd_37 e = .yes :=
  review_iff check_ad2cf94bfbcd_37 e
example : tests check_ad2cf94bfbcd_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第四十六条（节选）　未成年人的父母或者其他监护人和学校、村（居）民委员会对接受社区矫正、刑满释放的未成年人，应当采取有效的帮教措施，协助司法机关以及有关部门做好安置帮教工作。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ad2cf94bfbcd_46 : Rule :=
  ⟨"未成年人的父母或者其他监护人和学校、村（居）民委员会对接受社区矫正、刑满释放的未成年人，", "本分句依上下文确定的适用主体", "", "采取有效的帮教措施，协助司法机关以及有关部门做好安置帮教工作", .duty⟩
theorem rule_ad2cf94bfbcd_46 (e : Evidence) :
    review check_ad2cf94bfbcd_46 e = outcome check_ad2cf94bfbcd_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_ad2cf94bfbcd_46.context = .yes ∧ e.party check_ad2cf94bfbcd_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ad2cf94bfbcd_46.action = .yes ∧ qualification check_ad2cf94bfbcd_46 e = .yes :=
  review_iff check_ad2cf94bfbcd_46 e
example : tests check_ad2cf94bfbcd_46 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第十七条（节选）　省级风景名胜区内的建设项目选址方案，应当报州（市）风景名胜区主管部门核准。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_4527826d65d0_17 : Rule :=
  ⟨"省级风景名胜区内的建设项目选址方案，", "本分句依上下文确定的适用主体", "", "报州（市）风景名胜区主管部门核准", .duty⟩
theorem rule_4527826d65d0_17 (e : Evidence) :
    review check_4527826d65d0_17 e = outcome check_4527826d65d0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_4527826d65d0_17.context = .yes ∧ e.party check_4527826d65d0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4527826d65d0_17.action = .yes ∧ qualification check_4527826d65d0_17 e = .yes :=
  review_iff check_4527826d65d0_17 e
example : tests check_4527826d65d0_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
