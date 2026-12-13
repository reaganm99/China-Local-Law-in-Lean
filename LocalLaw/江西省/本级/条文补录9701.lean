import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《江西省井冈山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d4763d0b1d
原文节选
第二十二条（节选）　吉安市人民政府及其井冈山管理局、井冈山市人民政府，应当扶持和帮助井冈山风景名胜区以及外围保护地带内的农村集体经济组织和农户，利用自然资源优势发展生态农业、生态林业和旅游服务业，改善生态环境，保护风景名胜资源。
应为事项正反记录核对
-/
def check_764ab554921e_22 : Rule :=
  ⟨"吉安市人民政府及其井冈山管理局、井冈山市人民政府，", .duty, "扶持和帮助井冈山风景名胜区以及外围保护地带内的农村集体经济组织和农户，利用自然资源优势发展生态农业、生态林业和旅游服务业，改善生态环境，保护风景名胜资源"⟩
theorem rule_764ab554921e_22 (e : Evidence) :
    (review check_764ab554921e_22 e = present check_764ab554921e_22.mode ↔ eligible check_764ab554921e_22 e ∧
      e.confirms check_764ab554921e_22.conduct = .yes ∧ e.refutes check_764ab554921e_22.conduct = .no) ∧
    (review check_764ab554921e_22 e = absent check_764ab554921e_22.mode ↔ eligible check_764ab554921e_22 e ∧
      e.confirms check_764ab554921e_22.conduct = .no ∧ e.refutes check_764ab554921e_22.conduct = .yes) ∧
    (review check_764ab554921e_22 e = .conflict ↔ eligible check_764ab554921e_22 e ∧
      e.confirms check_764ab554921e_22.conduct = .yes ∧ e.refutes check_764ab554921e_22.conduct = .yes) :=
  outcomes check_764ab554921e_22 e
example : tests check_764ab554921e_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第十三条（节选）　产品质量行政执法人员应当保守当事人正当的技术秘密和商业秘密。
应为事项正反记录核对
-/
def check_4fa737f7272e_13 : Rule :=
  ⟨"产品质量行政执法人员", .duty, "保守当事人正当的技术秘密和商业秘密"⟩
theorem rule_4fa737f7272e_13 (e : Evidence) :
    (review check_4fa737f7272e_13 e = present check_4fa737f7272e_13.mode ↔ eligible check_4fa737f7272e_13 e ∧
      e.confirms check_4fa737f7272e_13.conduct = .yes ∧ e.refutes check_4fa737f7272e_13.conduct = .no) ∧
    (review check_4fa737f7272e_13 e = absent check_4fa737f7272e_13.mode ↔ eligible check_4fa737f7272e_13 e ∧
      e.confirms check_4fa737f7272e_13.conduct = .no ∧ e.refutes check_4fa737f7272e_13.conduct = .yes) ∧
    (review check_4fa737f7272e_13 e = .conflict ↔ eligible check_4fa737f7272e_13 e ∧
      e.confirms check_4fa737f7272e_13.conduct = .yes ∧ e.refutes check_4fa737f7272e_13.conduct = .yes) :=
  outcomes check_4fa737f7272e_13 e
example : tests check_4fa737f7272e_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第十条（节选）　省级人力资源服务业发展扶持资金应当用于人力资源服务业机构品牌培育、知名企业和新兴项目引进、产业园和孵化基地建设、人才培养引进、合作交流、补贴奖励等。
应为事项正反记录核对
-/
def check_c2c209d22cd7_10 : Rule :=
  ⟨"省级人力资源服务业发展扶持资金", .duty, "用于人力资源服务业机构品牌培育、知名企业和新兴项目引进、产业园和孵化基地建设、人才培养引进、合作交流、补贴奖励等"⟩
theorem rule_c2c209d22cd7_10 (e : Evidence) :
    (review check_c2c209d22cd7_10 e = present check_c2c209d22cd7_10.mode ↔ eligible check_c2c209d22cd7_10 e ∧
      e.confirms check_c2c209d22cd7_10.conduct = .yes ∧ e.refutes check_c2c209d22cd7_10.conduct = .no) ∧
    (review check_c2c209d22cd7_10 e = absent check_c2c209d22cd7_10.mode ↔ eligible check_c2c209d22cd7_10 e ∧
      e.confirms check_c2c209d22cd7_10.conduct = .no ∧ e.refutes check_c2c209d22cd7_10.conduct = .yes) ∧
    (review check_c2c209d22cd7_10 e = .conflict ↔ eligible check_c2c209d22cd7_10 e ∧
      e.confirms check_c2c209d22cd7_10.conduct = .yes ∧ e.refutes check_c2c209d22cd7_10.conduct = .yes) :=
  outcomes check_c2c209d22cd7_10 e
example : tests check_c2c209d22cd7_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920aa60c153b76
原文节选
第七条（节选）　常委会会议举行前，常委会组成人员应当认真审阅会议材料，围绕会议议题进行调查研究，听取人大代表和人民群众的意见，充分做好审议准备。
应为事项正反记录核对
-/
def check_5ba45952ac7b_7 : Rule :=
  ⟨"常委会会议举行前，常委会组成人员", .duty, "认真审阅会议材料，围绕会议议题进行调查研究，听取人大代表和人民群众的意见，充分做好审议准备"⟩
theorem rule_5ba45952ac7b_7 (e : Evidence) :
    (review check_5ba45952ac7b_7 e = present check_5ba45952ac7b_7.mode ↔ eligible check_5ba45952ac7b_7 e ∧
      e.confirms check_5ba45952ac7b_7.conduct = .yes ∧ e.refutes check_5ba45952ac7b_7.conduct = .no) ∧
    (review check_5ba45952ac7b_7 e = absent check_5ba45952ac7b_7.mode ↔ eligible check_5ba45952ac7b_7 e ∧
      e.confirms check_5ba45952ac7b_7.conduct = .no ∧ e.refutes check_5ba45952ac7b_7.conduct = .yes) ∧
    (review check_5ba45952ac7b_7 e = .conflict ↔ eligible check_5ba45952ac7b_7 e ∧
      e.confirms check_5ba45952ac7b_7.conduct = .yes ∧ e.refutes check_5ba45952ac7b_7.conduct = .yes) :=
  outcomes check_5ba45952ac7b_7 e
example : tests check_5ba45952ac7b_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ae10f1a40
原文节选
第六条（节选）　常务委员会会议举行前，常务委员会组成人员和会议列席人员，应当围绕会议议题，进行调查研究，做好审议准备。
应为事项正反记录核对
-/
def check_5b9d75f7c1e4_6 : Rule :=
  ⟨"常务委员会会议举行前，常务委员会组成人员和会议列席人员，", .duty, "围绕会议议题，进行调查研究，做好审议准备"⟩
theorem rule_5b9d75f7c1e4_6 (e : Evidence) :
    (review check_5b9d75f7c1e4_6 e = present check_5b9d75f7c1e4_6.mode ↔ eligible check_5b9d75f7c1e4_6 e ∧
      e.confirms check_5b9d75f7c1e4_6.conduct = .yes ∧ e.refutes check_5b9d75f7c1e4_6.conduct = .no) ∧
    (review check_5b9d75f7c1e4_6 e = absent check_5b9d75f7c1e4_6.mode ↔ eligible check_5b9d75f7c1e4_6 e ∧
      e.confirms check_5b9d75f7c1e4_6.conduct = .no ∧ e.refutes check_5b9d75f7c1e4_6.conduct = .yes) ∧
    (review check_5b9d75f7c1e4_6 e = .conflict ↔ eligible check_5b9d75f7c1e4_6 e ∧
      e.confirms check_5b9d75f7c1e4_6.conduct = .yes ∧ e.refutes check_5b9d75f7c1e4_6.conduct = .yes) :=
  outcomes check_5b9d75f7c1e4_6 e
example : tests check_5b9d75f7c1e4_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第七条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行的一个月前，应当将开会日期和建议会议审议的主要事项通知代表，并发布新闻。
应为事项正反记录核对
-/
def check_c00bf9c04d49_7 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行的一个月前，", .duty, "将开会日期和建议会议审议的主要事项通知代表，并发布新闻"⟩
theorem rule_c00bf9c04d49_7 (e : Evidence) :
    (review check_c00bf9c04d49_7 e = present check_c00bf9c04d49_7.mode ↔ eligible check_c00bf9c04d49_7 e ∧
      e.confirms check_c00bf9c04d49_7.conduct = .yes ∧ e.refutes check_c00bf9c04d49_7.conduct = .no) ∧
    (review check_c00bf9c04d49_7 e = absent check_c00bf9c04d49_7.mode ↔ eligible check_c00bf9c04d49_7 e ∧
      e.confirms check_c00bf9c04d49_7.conduct = .no ∧ e.refutes check_c00bf9c04d49_7.conduct = .yes) ∧
    (review check_c00bf9c04d49_7 e = .conflict ↔ eligible check_c00bf9c04d49_7 e ∧
      e.confirms check_c00bf9c04d49_7.conduct = .yes ∧ e.refutes check_c00bf9c04d49_7.conduct = .yes) :=
  outcomes check_c00bf9c04d49_7 e
example : tests check_c00bf9c04d49_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第三十条（节选）　对未列入会议议程的议案，省人民代表大会专门委员会或者省人民代表大会常务委员会有关办事机构应当根据主席团通过的关于议案处理意见的报告，至迟于省人民代表大会下次会议召开前三个月办理完毕，答复提案人，并向省人民代表大会常务委员会和省人民代表大会下次会议作出书面报告。
应为事项正反记录核对
-/
def check_c00bf9c04d49_30 : Rule :=
  ⟨"对未列入会议议程的议案，省人民代表大会专门委员会或者省人民代表大会常务委员会有关办事机构", .duty, "根据主席团通过的关于议案处理意见的报告，至迟于省人民代表大会下次会议召开前三个月办理完毕，答复提案人，并向省人民代表大会常务委员会和省人民代表大会下次会议作出书面报告"⟩
theorem rule_c00bf9c04d49_30 (e : Evidence) :
    (review check_c00bf9c04d49_30 e = present check_c00bf9c04d49_30.mode ↔ eligible check_c00bf9c04d49_30 e ∧
      e.confirms check_c00bf9c04d49_30.conduct = .yes ∧ e.refutes check_c00bf9c04d49_30.conduct = .no) ∧
    (review check_c00bf9c04d49_30 e = absent check_c00bf9c04d49_30.mode ↔ eligible check_c00bf9c04d49_30 e ∧
      e.confirms check_c00bf9c04d49_30.conduct = .no ∧ e.refutes check_c00bf9c04d49_30.conduct = .yes) ∧
    (review check_c00bf9c04d49_30 e = .conflict ↔ eligible check_c00bf9c04d49_30 e ∧
      e.confirms check_c00bf9c04d49_30.conduct = .yes ∧ e.refutes check_c00bf9c04d49_30.conduct = .yes) :=
  outcomes check_c00bf9c04d49_30 e
example : tests check_c00bf9c04d49_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第五十四条（节选）　代表团审议议案和有关报告的时候，有关部门应当派有关负责人员到会，听取意见，回答代表提出的询问。
应为事项正反记录核对
-/
def check_c00bf9c04d49_54 : Rule :=
  ⟨"代表团审议议案和有关报告的时候，有关部门", .duty, "派有关负责人员到会，听取意见，回答代表提出的询问"⟩
theorem rule_c00bf9c04d49_54 (e : Evidence) :
    (review check_c00bf9c04d49_54 e = present check_c00bf9c04d49_54.mode ↔ eligible check_c00bf9c04d49_54 e ∧
      e.confirms check_c00bf9c04d49_54.conduct = .yes ∧ e.refutes check_c00bf9c04d49_54.conduct = .no) ∧
    (review check_c00bf9c04d49_54 e = absent check_c00bf9c04d49_54.mode ↔ eligible check_c00bf9c04d49_54 e ∧
      e.confirms check_c00bf9c04d49_54.conduct = .no ∧ e.refutes check_c00bf9c04d49_54.conduct = .yes) ∧
    (review check_c00bf9c04d49_54 e = .conflict ↔ eligible check_c00bf9c04d49_54 e ∧
      e.confirms check_c00bf9c04d49_54.conduct = .yes ∧ e.refutes check_c00bf9c04d49_54.conduct = .yes) :=
  outcomes check_c00bf9c04d49_54 e
example : tests check_c00bf9c04d49_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第三十五条（节选）　企业发生停工、怠工事件，企业工会应当代表职工同企业或者有关方面协商，反映职工的意见和要求并提出解决意见。
应为事项正反记录核对
-/
def check_12f2dd1ceadb_35 : Rule :=
  ⟨"企业发生停工、怠工事件，企业工会", .duty, "代表职工同企业或者有关方面协商，反映职工的意见和要求并提出解决意见"⟩
theorem rule_12f2dd1ceadb_35 (e : Evidence) :
    (review check_12f2dd1ceadb_35 e = present check_12f2dd1ceadb_35.mode ↔ eligible check_12f2dd1ceadb_35 e ∧
      e.confirms check_12f2dd1ceadb_35.conduct = .yes ∧ e.refutes check_12f2dd1ceadb_35.conduct = .no) ∧
    (review check_12f2dd1ceadb_35 e = absent check_12f2dd1ceadb_35.mode ↔ eligible check_12f2dd1ceadb_35 e ∧
      e.confirms check_12f2dd1ceadb_35.conduct = .no ∧ e.refutes check_12f2dd1ceadb_35.conduct = .yes) ∧
    (review check_12f2dd1ceadb_35 e = .conflict ↔ eligible check_12f2dd1ceadb_35 e ∧
      e.confirms check_12f2dd1ceadb_35.conduct = .yes ∧ e.refutes check_12f2dd1ceadb_35.conduct = .yes) :=
  outcomes check_12f2dd1ceadb_35 e
example : tests check_12f2dd1ceadb_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第二十九条（节选）　企业制定的各项规章制度不得与工资集体合同的规定相抵触。
禁止事项正反记录核对
-/
def check_835ef11d152a_29 : Rule :=
  ⟨"企业制定的各项规章制度", .ban, "与工资集体合同的规定相抵触"⟩
theorem rule_835ef11d152a_29 (e : Evidence) :
    (review check_835ef11d152a_29 e = present check_835ef11d152a_29.mode ↔ eligible check_835ef11d152a_29 e ∧
      e.confirms check_835ef11d152a_29.conduct = .yes ∧ e.refutes check_835ef11d152a_29.conduct = .no) ∧
    (review check_835ef11d152a_29 e = absent check_835ef11d152a_29.mode ↔ eligible check_835ef11d152a_29 e ∧
      e.confirms check_835ef11d152a_29.conduct = .no ∧ e.refutes check_835ef11d152a_29.conduct = .yes) ∧
    (review check_835ef11d152a_29 e = .conflict ↔ eligible check_835ef11d152a_29 e ∧
      e.confirms check_835ef11d152a_29.conduct = .yes ∧ e.refutes check_835ef11d152a_29.conduct = .yes) :=
  outcomes check_835ef11d152a_29 e
example : tests check_835ef11d152a_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第十五条（节选）　企业不得拒绝行政机关依法进行的检查。
禁止事项正反记录核对
-/
def check_9c6fca3bdf23_15 : Rule :=
  ⟨"企业", .ban, "拒绝行政机关依法进行的检查"⟩
theorem rule_9c6fca3bdf23_15 (e : Evidence) :
    (review check_9c6fca3bdf23_15 e = present check_9c6fca3bdf23_15.mode ↔ eligible check_9c6fca3bdf23_15 e ∧
      e.confirms check_9c6fca3bdf23_15.conduct = .yes ∧ e.refutes check_9c6fca3bdf23_15.conduct = .no) ∧
    (review check_9c6fca3bdf23_15 e = absent check_9c6fca3bdf23_15.mode ↔ eligible check_9c6fca3bdf23_15 e ∧
      e.confirms check_9c6fca3bdf23_15.conduct = .no ∧ e.refutes check_9c6fca3bdf23_15.conduct = .yes) ∧
    (review check_9c6fca3bdf23_15 e = .conflict ↔ eligible check_9c6fca3bdf23_15 e ∧
      e.confirms check_9c6fca3bdf23_15.conduct = .yes ∧ e.refutes check_9c6fca3bdf23_15.conduct = .yes) :=
  outcomes check_9c6fca3bdf23_15 e
example : tests check_9c6fca3bdf23_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第十一条（节选）　市场主体应当遵守法律、法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、劳动者权益保护、消费者权益保护、生态环境保护等方面法定义务，在国际经贸活动中遵循国际通行规则。
应为事项正反记录核对
-/
def check_abfeea60a4d5_11 : Rule :=
  ⟨"市场主体", .duty, "遵守法律、法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、劳动者权益保护、消费者权益保护、生态环境保护等方面法定义务，在国际经贸活动中遵循国际通行规则"⟩
theorem rule_abfeea60a4d5_11 (e : Evidence) :
    (review check_abfeea60a4d5_11 e = present check_abfeea60a4d5_11.mode ↔ eligible check_abfeea60a4d5_11 e ∧
      e.confirms check_abfeea60a4d5_11.conduct = .yes ∧ e.refutes check_abfeea60a4d5_11.conduct = .no) ∧
    (review check_abfeea60a4d5_11 e = absent check_abfeea60a4d5_11.mode ↔ eligible check_abfeea60a4d5_11 e ∧
      e.confirms check_abfeea60a4d5_11.conduct = .no ∧ e.refutes check_abfeea60a4d5_11.conduct = .yes) ∧
    (review check_abfeea60a4d5_11 e = .conflict ↔ eligible check_abfeea60a4d5_11 e ∧
      e.confirms check_abfeea60a4d5_11.conduct = .yes ∧ e.refutes check_abfeea60a4d5_11.conduct = .yes) :=
  outcomes check_abfeea60a4d5_11 e
example : tests check_abfeea60a4d5_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第四十四条（节选）　区域评估的费用不得由市场主体承担。
禁止事项正反记录核对
-/
def check_abfeea60a4d5_44 : Rule :=
  ⟨"区域评估的费用", .ban, "由市场主体承担"⟩
theorem rule_abfeea60a4d5_44 (e : Evidence) :
    (review check_abfeea60a4d5_44 e = present check_abfeea60a4d5_44.mode ↔ eligible check_abfeea60a4d5_44 e ∧
      e.confirms check_abfeea60a4d5_44.conduct = .yes ∧ e.refutes check_abfeea60a4d5_44.conduct = .no) ∧
    (review check_abfeea60a4d5_44 e = absent check_abfeea60a4d5_44.mode ↔ eligible check_abfeea60a4d5_44 e ∧
      e.confirms check_abfeea60a4d5_44.conduct = .no ∧ e.refutes check_abfeea60a4d5_44.conduct = .yes) ∧
    (review check_abfeea60a4d5_44 e = .conflict ↔ eligible check_abfeea60a4d5_44 e ∧
      e.confirms check_abfeea60a4d5_44.conduct = .yes ∧ e.refutes check_abfeea60a4d5_44.conduct = .yes) :=
  outcomes check_abfeea60a4d5_44 e
example : tests check_abfeea60a4d5_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第二十四条（节选）　对传统村落保护范围内的建设活动，县级以上人民政府自然资源主管部门应当按照传统村落保护发展规划要求，依法核发规划许可证。
应为事项正反记录核对
-/
def check_ec49ceb88006_24 : Rule :=
  ⟨"对传统村落保护范围内的建设活动，县级以上人民政府自然资源主管部门", .duty, "按照传统村落保护发展规划要求，依法核发规划许可证"⟩
theorem rule_ec49ceb88006_24 (e : Evidence) :
    (review check_ec49ceb88006_24 e = present check_ec49ceb88006_24.mode ↔ eligible check_ec49ceb88006_24 e ∧
      e.confirms check_ec49ceb88006_24.conduct = .yes ∧ e.refutes check_ec49ceb88006_24.conduct = .no) ∧
    (review check_ec49ceb88006_24 e = absent check_ec49ceb88006_24.mode ↔ eligible check_ec49ceb88006_24 e ∧
      e.confirms check_ec49ceb88006_24.conduct = .no ∧ e.refutes check_ec49ceb88006_24.conduct = .yes) ∧
    (review check_ec49ceb88006_24 e = .conflict ↔ eligible check_ec49ceb88006_24 e ∧
      e.confirms check_ec49ceb88006_24.conduct = .yes ∧ e.refutes check_ec49ceb88006_24.conduct = .yes) :=
  outcomes check_ec49ceb88006_24 e
example : tests check_ec49ceb88006_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第十八条（节选）　农业农村主管部门所属的科技事业单位和国有农机工程服务单位，应当按照各自的分工向农民提供优质服务。
应为事项正反记录核对
-/
def check_da1a1e9ed21e_18 : Rule :=
  ⟨"农业农村主管部门所属的科技事业单位和国有农机工程服务单位，", .duty, "按照各自的分工向农民提供优质服务"⟩
theorem rule_da1a1e9ed21e_18 (e : Evidence) :
    (review check_da1a1e9ed21e_18 e = present check_da1a1e9ed21e_18.mode ↔ eligible check_da1a1e9ed21e_18 e ∧
      e.confirms check_da1a1e9ed21e_18.conduct = .yes ∧ e.refutes check_da1a1e9ed21e_18.conduct = .no) ∧
    (review check_da1a1e9ed21e_18 e = absent check_da1a1e9ed21e_18.mode ↔ eligible check_da1a1e9ed21e_18 e ∧
      e.confirms check_da1a1e9ed21e_18.conduct = .no ∧ e.refutes check_da1a1e9ed21e_18.conduct = .yes) ∧
    (review check_da1a1e9ed21e_18 e = .conflict ↔ eligible check_da1a1e9ed21e_18 e ∧
      e.confirms check_da1a1e9ed21e_18.conduct = .yes ∧ e.refutes check_da1a1e9ed21e_18.conduct = .yes) :=
  outcomes check_da1a1e9ed21e_18 e
example : tests check_da1a1e9ed21e_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省县级以上地方各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176adbb98f73947
原文节选
第三十八条（节选）　代表建议、批评和意见办理工作应当纳入绩效考核内容。
应为事项正反记录核对
-/
def check_69e05ddb7c53_38 : Rule :=
  ⟨"代表建议、批评和意见办理工作", .duty, "纳入绩效考核内容"⟩
theorem rule_69e05ddb7c53_38 (e : Evidence) :
    (review check_69e05ddb7c53_38 e = present check_69e05ddb7c53_38.mode ↔ eligible check_69e05ddb7c53_38 e ∧
      e.confirms check_69e05ddb7c53_38.conduct = .yes ∧ e.refutes check_69e05ddb7c53_38.conduct = .no) ∧
    (review check_69e05ddb7c53_38 e = absent check_69e05ddb7c53_38.mode ↔ eligible check_69e05ddb7c53_38 e ∧
      e.confirms check_69e05ddb7c53_38.conduct = .no ∧ e.refutes check_69e05ddb7c53_38.conduct = .yes) ∧
    (review check_69e05ddb7c53_38 e = .conflict ↔ eligible check_69e05ddb7c53_38 e ∧
      e.confirms check_69e05ddb7c53_38.conduct = .yes ∧ e.refutes check_69e05ddb7c53_38.conduct = .yes) :=
  outcomes check_69e05ddb7c53_38 e
example : tests check_69e05ddb7c53_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第七条（节选）　各级人民政府及有关部门不得违法设置对个体工商户、私营企业的行政审批事项。
禁止事项正反记录核对
-/
def check_68b5880eb965_7 : Rule :=
  ⟨"各级人民政府及有关部门", .ban, "违法设置对个体工商户、私营企业的行政审批事项"⟩
theorem rule_68b5880eb965_7 (e : Evidence) :
    (review check_68b5880eb965_7 e = present check_68b5880eb965_7.mode ↔ eligible check_68b5880eb965_7 e ∧
      e.confirms check_68b5880eb965_7.conduct = .yes ∧ e.refutes check_68b5880eb965_7.conduct = .no) ∧
    (review check_68b5880eb965_7 e = absent check_68b5880eb965_7.mode ↔ eligible check_68b5880eb965_7 e ∧
      e.confirms check_68b5880eb965_7.conduct = .no ∧ e.refutes check_68b5880eb965_7.conduct = .yes) ∧
    (review check_68b5880eb965_7 e = .conflict ↔ eligible check_68b5880eb965_7 e ∧
      e.confirms check_68b5880eb965_7.conduct = .yes ∧ e.refutes check_68b5880eb965_7.conduct = .yes) :=
  outcomes check_68b5880eb965_7 e
example : tests check_68b5880eb965_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省发展个体私营经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e5dd32c9c
原文节选
第二十四条（节选）　个体工商户、私营企业应当诚实守信，守法经营，照章纳税，公平竞争，保障劳动者的合法权益。
应为事项正反记录核对
-/
def check_68b5880eb965_24 : Rule :=
  ⟨"个体工商户、私营企业", .duty, "诚实守信，守法经营，照章纳税，公平竞争，保障劳动者的合法权益"⟩
theorem rule_68b5880eb965_24 (e : Evidence) :
    (review check_68b5880eb965_24 e = present check_68b5880eb965_24.mode ↔ eligible check_68b5880eb965_24 e ∧
      e.confirms check_68b5880eb965_24.conduct = .yes ∧ e.refutes check_68b5880eb965_24.conduct = .no) ∧
    (review check_68b5880eb965_24 e = absent check_68b5880eb965_24.mode ↔ eligible check_68b5880eb965_24 e ∧
      e.confirms check_68b5880eb965_24.conduct = .no ∧ e.refutes check_68b5880eb965_24.conduct = .yes) ∧
    (review check_68b5880eb965_24 e = .conflict ↔ eligible check_68b5880eb965_24 e ∧
      e.confirms check_68b5880eb965_24.conduct = .yes ∧ e.refutes check_68b5880eb965_24.conduct = .yes) :=
  outcomes check_68b5880eb965_24 e
example : tests check_68b5880eb965_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第二十六条（节选）　对委托人提供的鉴定材料，鉴定机构应当核对，并且记录其名称、种类、数量、性状、保存状况、接收时间等。
应为事项正反记录核对
-/
def check_f31bf9506cb9_26 : Rule :=
  ⟨"对委托人提供的鉴定材料，鉴定机构", .duty, "核对，并且记录其名称、种类、数量、性状、保存状况、接收时间等"⟩
theorem rule_f31bf9506cb9_26 (e : Evidence) :
    (review check_f31bf9506cb9_26 e = present check_f31bf9506cb9_26.mode ↔ eligible check_f31bf9506cb9_26 e ∧
      e.confirms check_f31bf9506cb9_26.conduct = .yes ∧ e.refutes check_f31bf9506cb9_26.conduct = .no) ∧
    (review check_f31bf9506cb9_26 e = absent check_f31bf9506cb9_26.mode ↔ eligible check_f31bf9506cb9_26 e ∧
      e.confirms check_f31bf9506cb9_26.conduct = .no ∧ e.refutes check_f31bf9506cb9_26.conduct = .yes) ∧
    (review check_f31bf9506cb9_26 e = .conflict ↔ eligible check_f31bf9506cb9_26 e ∧
      e.confirms check_f31bf9506cb9_26.conduct = .yes ∧ e.refutes check_f31bf9506cb9_26.conduct = .yes) :=
  outcomes check_f31bf9506cb9_26 e
example : tests check_f31bf9506cb9_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第三十条（节选）　终止鉴定的，鉴定机构应当书面通知委托人，说明理由和退还鉴定材料，并根据终止的原因及责任酌情退还鉴定费用。
应为事项正反记录核对
-/
def check_f31bf9506cb9_30 : Rule :=
  ⟨"终止鉴定的，鉴定机构", .duty, "书面通知委托人，说明理由和退还鉴定材料，并根据终止的原因及责任酌情退还鉴定费用"⟩
theorem rule_f31bf9506cb9_30 (e : Evidence) :
    (review check_f31bf9506cb9_30 e = present check_f31bf9506cb9_30.mode ↔ eligible check_f31bf9506cb9_30 e ∧
      e.confirms check_f31bf9506cb9_30.conduct = .yes ∧ e.refutes check_f31bf9506cb9_30.conduct = .no) ∧
    (review check_f31bf9506cb9_30 e = absent check_f31bf9506cb9_30.mode ↔ eligible check_f31bf9506cb9_30 e ∧
      e.confirms check_f31bf9506cb9_30.conduct = .no ∧ e.refutes check_f31bf9506cb9_30.conduct = .yes) ∧
    (review check_f31bf9506cb9_30 e = .conflict ↔ eligible check_f31bf9506cb9_30 e ∧
      e.confirms check_f31bf9506cb9_30.conduct = .yes ∧ e.refutes check_f31bf9506cb9_30.conduct = .yes) :=
  outcomes check_f31bf9506cb9_30 e
example : tests check_f31bf9506cb9_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第三十三条（节选）　需要重新鉴定的，办案机关应当委托原鉴定机构以外的其他鉴定机构进行。
应为事项正反记录核对
-/
def check_f31bf9506cb9_33 : Rule :=
  ⟨"需要重新鉴定的，办案机关", .duty, "委托原鉴定机构以外的其他鉴定机构进行"⟩
theorem rule_f31bf9506cb9_33 (e : Evidence) :
    (review check_f31bf9506cb9_33 e = present check_f31bf9506cb9_33.mode ↔ eligible check_f31bf9506cb9_33 e ∧
      e.confirms check_f31bf9506cb9_33.conduct = .yes ∧ e.refutes check_f31bf9506cb9_33.conduct = .no) ∧
    (review check_f31bf9506cb9_33 e = absent check_f31bf9506cb9_33.mode ↔ eligible check_f31bf9506cb9_33 e ∧
      e.confirms check_f31bf9506cb9_33.conduct = .no ∧ e.refutes check_f31bf9506cb9_33.conduct = .yes) ∧
    (review check_f31bf9506cb9_33 e = .conflict ↔ eligible check_f31bf9506cb9_33 e ∧
      e.confirms check_f31bf9506cb9_33.conduct = .yes ∧ e.refutes check_f31bf9506cb9_33.conduct = .yes) :=
  outcomes check_f31bf9506cb9_33 e
example : tests check_f31bf9506cb9_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第十五条（节选）　在分配地方各级人民代表大会代表名额时，应当掌握代表结构的合理比例。
应为事项正反记录核对
-/
def check_a29e12877af3_15 : Rule :=
  ⟨"在分配地方各级人民代表大会代表名额时，", .duty, "掌握代表结构的合理比例"⟩
theorem rule_a29e12877af3_15 (e : Evidence) :
    (review check_a29e12877af3_15 e = present check_a29e12877af3_15.mode ↔ eligible check_a29e12877af3_15 e ∧
      e.confirms check_a29e12877af3_15.conduct = .yes ∧ e.refutes check_a29e12877af3_15.conduct = .no) ∧
    (review check_a29e12877af3_15 e = absent check_a29e12877af3_15.mode ↔ eligible check_a29e12877af3_15 e ∧
      e.confirms check_a29e12877af3_15.conduct = .no ∧ e.refutes check_a29e12877af3_15.conduct = .yes) ∧
    (review check_a29e12877af3_15 e = .conflict ↔ eligible check_a29e12877af3_15 e ∧
      e.confirms check_a29e12877af3_15.conduct = .yes ∧ e.refutes check_a29e12877af3_15.conduct = .yes) :=
  outcomes check_a29e12877af3_15 e
example : tests check_a29e12877af3_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第三十一条（节选）　选举委员会或者人民代表大会主席团应当向选民或者代表介绍代表候选人的情况。
应为事项正反记录核对
-/
def check_a29e12877af3_31 : Rule :=
  ⟨"选举委员会或者人民代表大会主席团", .duty, "向选民或者代表介绍代表候选人的情况"⟩
theorem rule_a29e12877af3_31 (e : Evidence) :
    (review check_a29e12877af3_31 e = present check_a29e12877af3_31.mode ↔ eligible check_a29e12877af3_31 e ∧
      e.confirms check_a29e12877af3_31.conduct = .yes ∧ e.refutes check_a29e12877af3_31.conduct = .no) ∧
    (review check_a29e12877af3_31 e = absent check_a29e12877af3_31.mode ↔ eligible check_a29e12877af3_31 e ∧
      e.confirms check_a29e12877af3_31.conduct = .no ∧ e.refutes check_a29e12877af3_31.conduct = .yes) ∧
    (review check_a29e12877af3_31 e = .conflict ↔ eligible check_a29e12877af3_31 e ∧
      e.confirms check_a29e12877af3_31.conduct = .yes ∧ e.refutes check_a29e12877af3_31.conduct = .yes) :=
  outcomes check_a29e12877af3_31 e
example : tests check_a29e12877af3_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286de72c2c2d
原文节选
第十五条（节选）　在市场内固定经营的经营者，应当与市场开办者签订入场经营书面协议。
应为事项正反记录核对
-/
def check_7380a93e5b7d_15 : Rule :=
  ⟨"在市场内固定经营的经营者，", .duty, "与市场开办者签订入场经营书面协议"⟩
theorem rule_7380a93e5b7d_15 (e : Evidence) :
    (review check_7380a93e5b7d_15 e = present check_7380a93e5b7d_15.mode ↔ eligible check_7380a93e5b7d_15 e ∧
      e.confirms check_7380a93e5b7d_15.conduct = .yes ∧ e.refutes check_7380a93e5b7d_15.conduct = .no) ∧
    (review check_7380a93e5b7d_15 e = absent check_7380a93e5b7d_15.mode ↔ eligible check_7380a93e5b7d_15 e ∧
      e.confirms check_7380a93e5b7d_15.conduct = .no ∧ e.refutes check_7380a93e5b7d_15.conduct = .yes) ∧
    (review check_7380a93e5b7d_15 e = .conflict ↔ eligible check_7380a93e5b7d_15 e ∧
      e.confirms check_7380a93e5b7d_15.conduct = .yes ∧ e.refutes check_7380a93e5b7d_15.conduct = .yes) :=
  outcomes check_7380a93e5b7d_15 e
example : tests check_7380a93e5b7d_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第三十九条（节选）　在城市、镇规划区内，以出让方式取得国有土地使用权的建设项目，建设单位应当持建设项目批准、核准或者备案文件以及国有土地使用权出让合同向城市、县人民政府城乡规划主管部门领取建设用地规划许可证。
应为事项正反记录核对
-/
def check_e1b3cf9d3cad_39 : Rule :=
  ⟨"在城市、镇规划区内，以出让方式取得国有土地使用权的建设项目，建设单位", .duty, "持建设项目批准、核准或者备案文件以及国有土地使用权出让合同向城市、县人民政府城乡规划主管部门领取建设用地规划许可证"⟩
theorem rule_e1b3cf9d3cad_39 (e : Evidence) :
    (review check_e1b3cf9d3cad_39 e = present check_e1b3cf9d3cad_39.mode ↔ eligible check_e1b3cf9d3cad_39 e ∧
      e.confirms check_e1b3cf9d3cad_39.conduct = .yes ∧ e.refutes check_e1b3cf9d3cad_39.conduct = .no) ∧
    (review check_e1b3cf9d3cad_39 e = absent check_e1b3cf9d3cad_39.mode ↔ eligible check_e1b3cf9d3cad_39 e ∧
      e.confirms check_e1b3cf9d3cad_39.conduct = .no ∧ e.refutes check_e1b3cf9d3cad_39.conduct = .yes) ∧
    (review check_e1b3cf9d3cad_39 e = .conflict ↔ eligible check_e1b3cf9d3cad_39 e ∧
      e.confirms check_e1b3cf9d3cad_39.conduct = .yes ∧ e.refutes check_e1b3cf9d3cad_39.conduct = .yes) :=
  outcomes check_e1b3cf9d3cad_39 e
example : tests check_e1b3cf9d3cad_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第五十九条（节选）　建设单位应当自竣工验收之日起六个月内向城市、县人民政府城乡规划主管部门或者其委托的城乡建设档案机构报送有关竣工验收资料。
应为事项正反记录核对
-/
def check_e1b3cf9d3cad_59 : Rule :=
  ⟨"建设单位", .duty, "自竣工验收之日起六个月内向城市、县人民政府城乡规划主管部门或者其委托的城乡建设档案机构报送有关竣工验收资料"⟩
theorem rule_e1b3cf9d3cad_59 (e : Evidence) :
    (review check_e1b3cf9d3cad_59 e = present check_e1b3cf9d3cad_59.mode ↔ eligible check_e1b3cf9d3cad_59 e ∧
      e.confirms check_e1b3cf9d3cad_59.conduct = .yes ∧ e.refutes check_e1b3cf9d3cad_59.conduct = .no) ∧
    (review check_e1b3cf9d3cad_59 e = absent check_e1b3cf9d3cad_59.mode ↔ eligible check_e1b3cf9d3cad_59 e ∧
      e.confirms check_e1b3cf9d3cad_59.conduct = .no ∧ e.refutes check_e1b3cf9d3cad_59.conduct = .yes) ∧
    (review check_e1b3cf9d3cad_59 e = .conflict ↔ eligible check_e1b3cf9d3cad_59 e ∧
      e.confirms check_e1b3cf9d3cad_59.conduct = .yes ∧ e.refutes check_e1b3cf9d3cad_59.conduct = .yes) :=
  outcomes check_e1b3cf9d3cad_59 e
example : tests check_e1b3cf9d3cad_59 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第二十条（节选）　城市、县人民政府城乡规划行政主管部门应当建立控制性详细规划档案，将城市和镇的现状调研资料、规划草案、公众意见、本部门审查意见、城市规划委员会审议意见以及人民政府批准文件、规划成果等存档。
应为事项正反记录核对
-/
def check_466bca7dd46a_20 : Rule :=
  ⟨"城市、县人民政府城乡规划行政主管部门", .duty, "建立控制性详细规划档案，将城市和镇的现状调研资料、规划草案、公众意见、本部门审查意见、城市规划委员会审议意见以及人民政府批准文件、规划成果等存档"⟩
theorem rule_466bca7dd46a_20 (e : Evidence) :
    (review check_466bca7dd46a_20 e = present check_466bca7dd46a_20.mode ↔ eligible check_466bca7dd46a_20 e ∧
      e.confirms check_466bca7dd46a_20.conduct = .yes ∧ e.refutes check_466bca7dd46a_20.conduct = .no) ∧
    (review check_466bca7dd46a_20 e = absent check_466bca7dd46a_20.mode ↔ eligible check_466bca7dd46a_20 e ∧
      e.confirms check_466bca7dd46a_20.conduct = .no ∧ e.refutes check_466bca7dd46a_20.conduct = .yes) ∧
    (review check_466bca7dd46a_20 e = .conflict ↔ eligible check_466bca7dd46a_20 e ∧
      e.confirms check_466bca7dd46a_20.conduct = .yes ∧ e.refutes check_466bca7dd46a_20.conduct = .yes) :=
  outcomes check_466bca7dd46a_20 e
example : tests check_466bca7dd46a_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第十七条（节选）　房地产开发项目应当推行招标投标办法。
应为事项正反记录核对
-/
def check_8f8537c30b88_17 : Rule :=
  ⟨"房地产开发项目", .duty, "推行招标投标办法"⟩
theorem rule_8f8537c30b88_17 (e : Evidence) :
    (review check_8f8537c30b88_17 e = present check_8f8537c30b88_17.mode ↔ eligible check_8f8537c30b88_17 e ∧
      e.confirms check_8f8537c30b88_17.conduct = .yes ∧ e.refutes check_8f8537c30b88_17.conduct = .no) ∧
    (review check_8f8537c30b88_17 e = absent check_8f8537c30b88_17.mode ↔ eligible check_8f8537c30b88_17 e ∧
      e.confirms check_8f8537c30b88_17.conduct = .no ∧ e.refutes check_8f8537c30b88_17.conduct = .yes) ∧
    (review check_8f8537c30b88_17 e = .conflict ↔ eligible check_8f8537c30b88_17 e ∧
      e.confirms check_8f8537c30b88_17.conduct = .yes ∧ e.refutes check_8f8537c30b88_17.conduct = .yes) :=
  outcomes check_8f8537c30b88_17 e
example : tests check_8f8537c30b88_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第八条（节选）　城市更新活动应当利用数字化、网络化、智能化技术，加强城市体检和城市更新信息管理，完善数据共享机制，畅通城市更新需求征集、社会公众意愿表达等渠道。
应为事项正反记录核对
-/
def check_17ff11528cde_8 : Rule :=
  ⟨"城市更新活动", .duty, "利用数字化、网络化、智能化技术，加强城市体检和城市更新信息管理，完善数据共享机制，畅通城市更新需求征集、社会公众意愿表达等渠道"⟩
theorem rule_17ff11528cde_8 (e : Evidence) :
    (review check_17ff11528cde_8 e = present check_17ff11528cde_8.mode ↔ eligible check_17ff11528cde_8 e ∧
      e.confirms check_17ff11528cde_8.conduct = .yes ∧ e.refutes check_17ff11528cde_8.conduct = .no) ∧
    (review check_17ff11528cde_8 e = absent check_17ff11528cde_8.mode ↔ eligible check_17ff11528cde_8 e ∧
      e.confirms check_17ff11528cde_8.conduct = .no ∧ e.refutes check_17ff11528cde_8.conduct = .yes) ∧
    (review check_17ff11528cde_8 e = .conflict ↔ eligible check_17ff11528cde_8 e ∧
      e.confirms check_17ff11528cde_8.conduct = .yes ∧ e.refutes check_17ff11528cde_8.conduct = .yes) :=
  outcomes check_17ff11528cde_8 e
example : tests check_17ff11528cde_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第十五条（节选）　编制城市更新专项规划、片区策划方案等城市更新活动应当运用城市设计方法，明确对房屋、小区、社区、城区、城市等的更新设计要求，规范和引导城市更新项目实施。
应为事项正反记录核对
-/
def check_17ff11528cde_15 : Rule :=
  ⟨"编制城市更新专项规划、片区策划方案等城市更新活动", .duty, "运用城市设计方法，明确对房屋、小区、社区、城区、城市等的更新设计要求，规范和引导城市更新项目实施"⟩
theorem rule_17ff11528cde_15 (e : Evidence) :
    (review check_17ff11528cde_15 e = present check_17ff11528cde_15.mode ↔ eligible check_17ff11528cde_15 e ∧
      e.confirms check_17ff11528cde_15.conduct = .yes ∧ e.refutes check_17ff11528cde_15.conduct = .no) ∧
    (review check_17ff11528cde_15 e = absent check_17ff11528cde_15.mode ↔ eligible check_17ff11528cde_15 e ∧
      e.confirms check_17ff11528cde_15.conduct = .no ∧ e.refutes check_17ff11528cde_15.conduct = .yes) ∧
    (review check_17ff11528cde_15 e = .conflict ↔ eligible check_17ff11528cde_15 e ∧
      e.confirms check_17ff11528cde_15.conduct = .yes ∧ e.refutes check_17ff11528cde_15.conduct = .yes) :=
  outcomes check_17ff11528cde_15 e
example : tests check_17ff11528cde_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第三十九条（节选）　城市更新项目应当权属合法、界址清晰、面积准确，实施更新后依法办理不动产登记。
应为事项正反记录核对
-/
def check_17ff11528cde_39 : Rule :=
  ⟨"城市更新项目", .duty, "权属合法、界址清晰、面积准确，实施更新后依法办理不动产登记"⟩
theorem rule_17ff11528cde_39 (e : Evidence) :
    (review check_17ff11528cde_39 e = present check_17ff11528cde_39.mode ↔ eligible check_17ff11528cde_39 e ∧
      e.confirms check_17ff11528cde_39.conduct = .yes ∧ e.refutes check_17ff11528cde_39.conduct = .no) ∧
    (review check_17ff11528cde_39 e = absent check_17ff11528cde_39.mode ↔ eligible check_17ff11528cde_39 e ∧
      e.confirms check_17ff11528cde_39.conduct = .no ∧ e.refutes check_17ff11528cde_39.conduct = .yes) ∧
    (review check_17ff11528cde_39 e = .conflict ↔ eligible check_17ff11528cde_39 e ∧
      e.confirms check_17ff11528cde_39.conduct = .yes ∧ e.refutes check_17ff11528cde_39.conduct = .yes) :=
  outcomes check_17ff11528cde_39 e
example : tests check_17ff11528cde_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第三十四条（节选）　终止调解的，应当书面通知当事人并说明理由。
应为事项正反记录核对
-/
def check_16bc05201aec_34 : Rule :=
  ⟨"终止调解的，", .duty, "书面通知当事人并说明理由"⟩
theorem rule_16bc05201aec_34 (e : Evidence) :
    (review check_16bc05201aec_34 e = present check_16bc05201aec_34.mode ↔ eligible check_16bc05201aec_34 e ∧
      e.confirms check_16bc05201aec_34.conduct = .yes ∧ e.refutes check_16bc05201aec_34.conduct = .no) ∧
    (review check_16bc05201aec_34 e = absent check_16bc05201aec_34.mode ↔ eligible check_16bc05201aec_34 e ∧
      e.confirms check_16bc05201aec_34.conduct = .no ∧ e.refutes check_16bc05201aec_34.conduct = .yes) ∧
    (review check_16bc05201aec_34 e = .conflict ↔ eligible check_16bc05201aec_34 e ∧
      e.confirms check_16bc05201aec_34.conduct = .yes ∧ e.refutes check_16bc05201aec_34.conduct = .yes) :=
  outcomes check_16bc05201aec_34 e
example : tests check_16bc05201aec_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第十一条（节选）　经省人民政府宗教事务部门批准，并经省人民政府出版行政部门批准核发准印证，宗教团体可以编印宗教内部资料性出版物。
可选事项正反记录核对
-/
def check_6d7e5fd787dc_11 : Rule :=
  ⟨"经省人民政府宗教事务部门批准，并经省人民政府出版行政部门批准核发准印证，宗教团体", .choice, "编印宗教内部资料性出版物"⟩
theorem rule_6d7e5fd787dc_11 (e : Evidence) :
    (review check_6d7e5fd787dc_11 e = present check_6d7e5fd787dc_11.mode ↔ eligible check_6d7e5fd787dc_11 e ∧
      e.confirms check_6d7e5fd787dc_11.conduct = .yes ∧ e.refutes check_6d7e5fd787dc_11.conduct = .no) ∧
    (review check_6d7e5fd787dc_11 e = absent check_6d7e5fd787dc_11.mode ↔ eligible check_6d7e5fd787dc_11 e ∧
      e.confirms check_6d7e5fd787dc_11.conduct = .no ∧ e.refutes check_6d7e5fd787dc_11.conduct = .yes) ∧
    (review check_6d7e5fd787dc_11 e = .conflict ↔ eligible check_6d7e5fd787dc_11 e ∧
      e.confirms check_6d7e5fd787dc_11.conduct = .yes ∧ e.refutes check_6d7e5fd787dc_11.conduct = .yes) :=
  outcomes check_6d7e5fd787dc_11 e
example : tests check_6d7e5fd787dc_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第三十二条（节选）　宗教团体、宗教活动场所应当于每年第一季度，向所在地的县级以上人民政府宗教事务部门报告上一年度财务收支情况和接受、使用捐赠情况，并以适当方式向信教公民公布，接受信教公民的监督。
应为事项正反记录核对
-/
def check_6d7e5fd787dc_32 : Rule :=
  ⟨"宗教团体、宗教活动场所", .duty, "于每年第一季度，向所在地的县级以上人民政府宗教事务部门报告上一年度财务收支情况和接受、使用捐赠情况，并以适当方式向信教公民公布，接受信教公民的监督"⟩
theorem rule_6d7e5fd787dc_32 (e : Evidence) :
    (review check_6d7e5fd787dc_32 e = present check_6d7e5fd787dc_32.mode ↔ eligible check_6d7e5fd787dc_32 e ∧
      e.confirms check_6d7e5fd787dc_32.conduct = .yes ∧ e.refutes check_6d7e5fd787dc_32.conduct = .no) ∧
    (review check_6d7e5fd787dc_32 e = absent check_6d7e5fd787dc_32.mode ↔ eligible check_6d7e5fd787dc_32 e ∧
      e.confirms check_6d7e5fd787dc_32.conduct = .no ∧ e.refutes check_6d7e5fd787dc_32.conduct = .yes) ∧
    (review check_6d7e5fd787dc_32 e = .conflict ↔ eligible check_6d7e5fd787dc_32 e ∧
      e.confirms check_6d7e5fd787dc_32.conduct = .yes ∧ e.refutes check_6d7e5fd787dc_32.conduct = .yes) :=
  outcomes check_6d7e5fd787dc_32 e
example : tests check_6d7e5fd787dc_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第七条（节选）　单位应当根据法律、行政法规和会计制度的规定，按照会计期间分期结算账目和编制财务会计报告。
应为事项正反记录核对
-/
def check_306f0468118d_7 : Rule :=
  ⟨"单位", .duty, "根据法律、行政法规和会计制度的规定，按照会计期间分期结算账目和编制财务会计报告"⟩
theorem rule_306f0468118d_7 (e : Evidence) :
    (review check_306f0468118d_7 e = present check_306f0468118d_7.mode ↔ eligible check_306f0468118d_7 e ∧
      e.confirms check_306f0468118d_7.conduct = .yes ∧ e.refutes check_306f0468118d_7.conduct = .no) ∧
    (review check_306f0468118d_7 e = absent check_306f0468118d_7.mode ↔ eligible check_306f0468118d_7 e ∧
      e.confirms check_306f0468118d_7.conduct = .no ∧ e.refutes check_306f0468118d_7.conduct = .yes) ∧
    (review check_306f0468118d_7 e = .conflict ↔ eligible check_306f0468118d_7 e ∧
      e.confirms check_306f0468118d_7.conduct = .yes ∧ e.refutes check_306f0468118d_7.conduct = .yes) :=
  outcomes check_306f0468118d_7 e
example : tests check_306f0468118d_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第二十七条（节选）　必要时，可以采取适当方式向代表本人了解情况。
可选事项正反记录核对
-/
def check_edbfb52739d6_27 : Rule :=
  ⟨"必要时，", .choice, "采取适当方式向代表本人了解情况"⟩
theorem rule_edbfb52739d6_27 (e : Evidence) :
    (review check_edbfb52739d6_27 e = present check_edbfb52739d6_27.mode ↔ eligible check_edbfb52739d6_27 e ∧
      e.confirms check_edbfb52739d6_27.conduct = .yes ∧ e.refutes check_edbfb52739d6_27.conduct = .no) ∧
    (review check_edbfb52739d6_27 e = absent check_edbfb52739d6_27.mode ↔ eligible check_edbfb52739d6_27 e ∧
      e.confirms check_edbfb52739d6_27.conduct = .no ∧ e.refutes check_edbfb52739d6_27.conduct = .yes) ∧
    (review check_edbfb52739d6_27 e = .conflict ↔ eligible check_edbfb52739d6_27 e ∧
      e.confirms check_edbfb52739d6_27.conduct = .yes ∧ e.refutes check_edbfb52739d6_27.conduct = .yes) :=
  outcomes check_edbfb52739d6_27 e
example : tests check_edbfb52739d6_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第九条（节选）　村农业技术服务组织、农民专业合作社和群众性科技组织、农民技术人员，应当在农业技术推广机构的指导下，宣传农业科技知识，落实农业技术推广措施，为农业劳动者提供技术指导和技术服务。
应为事项正反记录核对
-/
def check_87477599c5d5_9 : Rule :=
  ⟨"村农业技术服务组织、农民专业合作社和群众性科技组织、农民技术人员，", .duty, "在农业技术推广机构的指导下，宣传农业科技知识，落实农业技术推广措施，为农业劳动者提供技术指导和技术服务"⟩
theorem rule_87477599c5d5_9 (e : Evidence) :
    (review check_87477599c5d5_9 e = present check_87477599c5d5_9.mode ↔ eligible check_87477599c5d5_9 e ∧
      e.confirms check_87477599c5d5_9.conduct = .yes ∧ e.refutes check_87477599c5d5_9.conduct = .no) ∧
    (review check_87477599c5d5_9 e = absent check_87477599c5d5_9.mode ↔ eligible check_87477599c5d5_9 e ∧
      e.confirms check_87477599c5d5_9.conduct = .no ∧ e.refutes check_87477599c5d5_9.conduct = .yes) ∧
    (review check_87477599c5d5_9 e = .conflict ↔ eligible check_87477599c5d5_9 e ∧
      e.confirms check_87477599c5d5_9.conduct = .yes ∧ e.refutes check_87477599c5d5_9.conduct = .yes) :=
  outcomes check_87477599c5d5_9 e
example : tests check_87477599c5d5_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第十二条（节选）　农场、林场、畜牧场、水产场等基层单位设立的农业技术推广机构，应当加强与当地农业技术推广机构的联系和协作，广泛开展农业技术推广活动，为当地农业劳动者起示范作用。
应为事项正反记录核对
-/
def check_87477599c5d5_12 : Rule :=
  ⟨"农场、林场、畜牧场、水产场等基层单位设立的农业技术推广机构，", .duty, "加强与当地农业技术推广机构的联系和协作，广泛开展农业技术推广活动，为当地农业劳动者起示范作用"⟩
theorem rule_87477599c5d5_12 (e : Evidence) :
    (review check_87477599c5d5_12 e = present check_87477599c5d5_12.mode ↔ eligible check_87477599c5d5_12 e ∧
      e.confirms check_87477599c5d5_12.conduct = .yes ∧ e.refutes check_87477599c5d5_12.conduct = .no) ∧
    (review check_87477599c5d5_12 e = absent check_87477599c5d5_12.mode ↔ eligible check_87477599c5d5_12 e ∧
      e.confirms check_87477599c5d5_12.conduct = .no ∧ e.refutes check_87477599c5d5_12.conduct = .yes) ∧
    (review check_87477599c5d5_12 e = .conflict ↔ eligible check_87477599c5d5_12 e ∧
      e.confirms check_87477599c5d5_12.conduct = .yes ∧ e.refutes check_87477599c5d5_12.conduct = .yes) :=
  outcomes check_87477599c5d5_12 e
example : tests check_87477599c5d5_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fba701ee6
原文节选
第三十条（节选）　农业技术推广机构及其经济组织的财产，任何单位和个人不得挪用或者侵占。
禁止事项正反记录核对
-/
def check_87477599c5d5_30 : Rule :=
  ⟨"农业技术推广机构及其经济组织的财产，任何单位和个人", .ban, "挪用或者侵占"⟩
theorem rule_87477599c5d5_30 (e : Evidence) :
    (review check_87477599c5d5_30 e = present check_87477599c5d5_30.mode ↔ eligible check_87477599c5d5_30 e ∧
      e.confirms check_87477599c5d5_30.conduct = .yes ∧ e.refutes check_87477599c5d5_30.conduct = .no) ∧
    (review check_87477599c5d5_30 e = absent check_87477599c5d5_30.mode ↔ eligible check_87477599c5d5_30 e ∧
      e.confirms check_87477599c5d5_30.conduct = .no ∧ e.refutes check_87477599c5d5_30.conduct = .yes) ∧
    (review check_87477599c5d5_30 e = .conflict ↔ eligible check_87477599c5d5_30 e ∧
      e.confirms check_87477599c5d5_30.conduct = .yes ∧ e.refutes check_87477599c5d5_30.conduct = .yes) :=
  outcomes check_87477599c5d5_30 e
example : tests check_87477599c5d5_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第二十二条（节选）　常务委员会认为必要时，可以对专项工作报告作出决议。
可选事项正反记录核对
-/
def check_269aa5382a83_22 : Rule :=
  ⟨"常务委员会认为必要时，", .choice, "对专项工作报告作出决议"⟩
theorem rule_269aa5382a83_22 (e : Evidence) :
    (review check_269aa5382a83_22 e = present check_269aa5382a83_22.mode ↔ eligible check_269aa5382a83_22 e ∧
      e.confirms check_269aa5382a83_22.conduct = .yes ∧ e.refutes check_269aa5382a83_22.conduct = .no) ∧
    (review check_269aa5382a83_22 e = absent check_269aa5382a83_22.mode ↔ eligible check_269aa5382a83_22 e ∧
      e.confirms check_269aa5382a83_22.conduct = .no ∧ e.refutes check_269aa5382a83_22.conduct = .yes) ∧
    (review check_269aa5382a83_22 e = .conflict ↔ eligible check_269aa5382a83_22 e ∧
      e.confirms check_269aa5382a83_22.conduct = .yes ∧ e.refutes check_269aa5382a83_22.conduct = .yes) :=
  outcomes check_269aa5382a83_22 e
example : tests check_269aa5382a83_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第三十五条（节选）　任何单位和个人不得擅自减免土地使用权出让金等土地有偿使用费和其他税费。
禁止事项正反记录核对
-/
def check_a99591739121_35 : Rule :=
  ⟨"任何单位和个人", .ban, "擅自减免土地使用权出让金等土地有偿使用费和其他税费"⟩
theorem rule_a99591739121_35 (e : Evidence) :
    (review check_a99591739121_35 e = present check_a99591739121_35.mode ↔ eligible check_a99591739121_35 e ∧
      e.confirms check_a99591739121_35.conduct = .yes ∧ e.refutes check_a99591739121_35.conduct = .no) ∧
    (review check_a99591739121_35 e = absent check_a99591739121_35.mode ↔ eligible check_a99591739121_35 e ∧
      e.confirms check_a99591739121_35.conduct = .no ∧ e.refutes check_a99591739121_35.conduct = .yes) ∧
    (review check_a99591739121_35 e = .conflict ↔ eligible check_a99591739121_35 e ∧
      e.confirms check_a99591739121_35.conduct = .yes ∧ e.refutes check_a99591739121_35.conduct = .yes) :=
  outcomes check_a99591739121_35 e
example : tests check_a99591739121_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第四十六条（节选）　各责任主体应当对被破坏、损毁以及低效利用的土地组织开展综合整治。
应为事项正反记录核对
-/
def check_a99591739121_46 : Rule :=
  ⟨"各责任主体", .duty, "对被破坏、损毁以及低效利用的土地组织开展综合整治"⟩
theorem rule_a99591739121_46 (e : Evidence) :
    (review check_a99591739121_46 e = present check_a99591739121_46.mode ↔ eligible check_a99591739121_46 e ∧
      e.confirms check_a99591739121_46.conduct = .yes ∧ e.refutes check_a99591739121_46.conduct = .no) ∧
    (review check_a99591739121_46 e = absent check_a99591739121_46.mode ↔ eligible check_a99591739121_46 e ∧
      e.confirms check_a99591739121_46.conduct = .no ∧ e.refutes check_a99591739121_46.conduct = .yes) ∧
    (review check_a99591739121_46 e = .conflict ↔ eligible check_a99591739121_46 e ∧
      e.confirms check_a99591739121_46.conduct = .yes ∧ e.refutes check_a99591739121_46.conduct = .yes) :=
  outcomes check_a99591739121_46 e
example : tests check_a99591739121_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第六条（节选）　企业、事业单位和机关应当自开办或者设立之日起一年内依法建立工会。
应为事项正反记录核对
-/
def check_3d0fd4af6e80_6 : Rule :=
  ⟨"企业、事业单位和机关", .duty, "自开办或者设立之日起一年内依法建立工会"⟩
theorem rule_3d0fd4af6e80_6 (e : Evidence) :
    (review check_3d0fd4af6e80_6 e = present check_3d0fd4af6e80_6.mode ↔ eligible check_3d0fd4af6e80_6 e ∧
      e.confirms check_3d0fd4af6e80_6.conduct = .yes ∧ e.refutes check_3d0fd4af6e80_6.conduct = .no) ∧
    (review check_3d0fd4af6e80_6 e = absent check_3d0fd4af6e80_6.mode ↔ eligible check_3d0fd4af6e80_6 e ∧
      e.confirms check_3d0fd4af6e80_6.conduct = .no ∧ e.refutes check_3d0fd4af6e80_6.conduct = .yes) ∧
    (review check_3d0fd4af6e80_6 e = .conflict ↔ eligible check_3d0fd4af6e80_6 e ∧
      e.confirms check_3d0fd4af6e80_6.conduct = .yes ∧ e.refutes check_3d0fd4af6e80_6.conduct = .yes) :=
  outcomes check_3d0fd4af6e80_6 e
example : tests check_3d0fd4af6e80_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第十五条（节选）　职工认为企业侵犯其劳动权益而申请劳动争议仲裁或者向人民法院起诉的，工会应当给予支持和帮助。
应为事项正反记录核对
-/
def check_3d0fd4af6e80_15 : Rule :=
  ⟨"职工认为企业侵犯其劳动权益而申请劳动争议仲裁或者向人民法院起诉的，工会", .duty, "给予支持和帮助"⟩
theorem rule_3d0fd4af6e80_15 (e : Evidence) :
    (review check_3d0fd4af6e80_15 e = present check_3d0fd4af6e80_15.mode ↔ eligible check_3d0fd4af6e80_15 e ∧
      e.confirms check_3d0fd4af6e80_15.conduct = .yes ∧ e.refutes check_3d0fd4af6e80_15.conduct = .no) ∧
    (review check_3d0fd4af6e80_15 e = absent check_3d0fd4af6e80_15.mode ↔ eligible check_3d0fd4af6e80_15 e ∧
      e.confirms check_3d0fd4af6e80_15.conduct = .no ∧ e.refutes check_3d0fd4af6e80_15.conduct = .yes) ∧
    (review check_3d0fd4af6e80_15 e = .conflict ↔ eligible check_3d0fd4af6e80_15 e ∧
      e.confirms check_3d0fd4af6e80_15.conduct = .yes ∧ e.refutes check_3d0fd4af6e80_15.conduct = .yes) :=
  outcomes check_3d0fd4af6e80_15 e
example : tests check_3d0fd4af6e80_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第十七条（节选）　归侨、侨眷投资开发荒山、荒地、滩涂或者从事农、林、牧、副、渔业生产应当予以鼓励，享受本省有关优惠政策。
应为事项正反记录核对
-/
def check_4fac66943432_17 : Rule :=
  ⟨"归侨、侨眷投资开发荒山、荒地、滩涂或者从事农、林、牧、副、渔业生产", .duty, "予以鼓励，享受本省有关优惠政策"⟩
theorem rule_4fac66943432_17 (e : Evidence) :
    (review check_4fac66943432_17 e = present check_4fac66943432_17.mode ↔ eligible check_4fac66943432_17 e ∧
      e.confirms check_4fac66943432_17.conduct = .yes ∧ e.refutes check_4fac66943432_17.conduct = .no) ∧
    (review check_4fac66943432_17 e = absent check_4fac66943432_17.mode ↔ eligible check_4fac66943432_17 e ∧
      e.confirms check_4fac66943432_17.conduct = .no ∧ e.refutes check_4fac66943432_17.conduct = .yes) ∧
    (review check_4fac66943432_17 e = .conflict ↔ eligible check_4fac66943432_17 e ∧
      e.confirms check_4fac66943432_17.conduct = .yes ∧ e.refutes check_4fac66943432_17.conduct = .yes) :=
  outcomes check_4fac66943432_17 e
example : tests check_4fac66943432_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第三条（节选）　教师应当忠诚人民教育事业，履行《教师法》规定的义务，遵守教师职业道德，教书育人，为人师表。
应为事项正反记录核对
-/
def check_653be1cb680f_3 : Rule :=
  ⟨"教师", .duty, "忠诚人民教育事业，履行《教师法》规定的义务，遵守教师职业道德，教书育人，为人师表"⟩
theorem rule_653be1cb680f_3 (e : Evidence) :
    (review check_653be1cb680f_3 e = present check_653be1cb680f_3.mode ↔ eligible check_653be1cb680f_3 e ∧
      e.confirms check_653be1cb680f_3.conduct = .yes ∧ e.refutes check_653be1cb680f_3.conduct = .no) ∧
    (review check_653be1cb680f_3 e = absent check_653be1cb680f_3.mode ↔ eligible check_653be1cb680f_3 e ∧
      e.confirms check_653be1cb680f_3.conduct = .no ∧ e.refutes check_653be1cb680f_3.conduct = .yes) ∧
    (review check_653be1cb680f_3 e = .conflict ↔ eligible check_653be1cb680f_3 e ∧
      e.confirms check_653be1cb680f_3.conduct = .yes ∧ e.refutes check_653be1cb680f_3.conduct = .yes) :=
  outcomes check_653be1cb680f_3 e
example : tests check_653be1cb680f_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190774b5c2b0c7b
原文节选
第十条（节选）　气象台站的探测场地及其环境、仪器、设施、标志和气象通信的电路、信道、频道等受法律保护，任何组织或者个人不得侵占、损毁或者擅自移动。
禁止事项正反记录核对
-/
def check_f9cd050fb1b9_10 : Rule :=
  ⟨"气象台站的探测场地及其环境、仪器、设施、标志和气象通信的电路、信道、频道等受法律保护，任何组织或者个人", .ban, "侵占、损毁或者擅自移动"⟩
theorem rule_f9cd050fb1b9_10 (e : Evidence) :
    (review check_f9cd050fb1b9_10 e = present check_f9cd050fb1b9_10.mode ↔ eligible check_f9cd050fb1b9_10 e ∧
      e.confirms check_f9cd050fb1b9_10.conduct = .yes ∧ e.refutes check_f9cd050fb1b9_10.conduct = .no) ∧
    (review check_f9cd050fb1b9_10 e = absent check_f9cd050fb1b9_10.mode ↔ eligible check_f9cd050fb1b9_10 e ∧
      e.confirms check_f9cd050fb1b9_10.conduct = .no ∧ e.refutes check_f9cd050fb1b9_10.conduct = .yes) ∧
    (review check_f9cd050fb1b9_10 e = .conflict ↔ eligible check_f9cd050fb1b9_10 e ∧
      e.confirms check_f9cd050fb1b9_10.conduct = .yes ∧ e.refutes check_f9cd050fb1b9_10.conduct = .yes) :=
  outcomes check_f9cd050fb1b9_10 e
example : tests check_f9cd050fb1b9_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第六条（节选）　各级人民政府及其有关部门，应当重视并开展水土保持宣传和教育工作，普及水土保持科学知识，增强公众的水土保持意识。
应为事项正反记录核对
-/
def check_9635c3aa9001_6 : Rule :=
  ⟨"各级人民政府及其有关部门，", .duty, "重视并开展水土保持宣传和教育工作，普及水土保持科学知识，增强公众的水土保持意识"⟩
theorem rule_9635c3aa9001_6 (e : Evidence) :
    (review check_9635c3aa9001_6 e = present check_9635c3aa9001_6.mode ↔ eligible check_9635c3aa9001_6 e ∧
      e.confirms check_9635c3aa9001_6.conduct = .yes ∧ e.refutes check_9635c3aa9001_6.conduct = .no) ∧
    (review check_9635c3aa9001_6 e = absent check_9635c3aa9001_6.mode ↔ eligible check_9635c3aa9001_6 e ∧
      e.confirms check_9635c3aa9001_6.conduct = .no ∧ e.refutes check_9635c3aa9001_6.conduct = .yes) ∧
    (review check_9635c3aa9001_6 e = .conflict ↔ eligible check_9635c3aa9001_6 e ∧
      e.confirms check_9635c3aa9001_6.conduct = .yes ∧ e.refutes check_9635c3aa9001_6.conduct = .yes) :=
  outcomes check_9635c3aa9001_6 e
example : tests check_9635c3aa9001_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c3637f3cd6
原文节选
第九条（节选）　水土保持规划应当在水土流失调查结果以及水土流失重点预防区和重点治理区划定的基础上，遵循统筹协调、分类指导的原则编制，并与国土空间规划、水资源规划和环境保护规划等相协调。
应为事项正反记录核对
-/
def check_9635c3aa9001_9 : Rule :=
  ⟨"水土保持规划", .duty, "在水土流失调查结果以及水土流失重点预防区和重点治理区划定的基础上，遵循统筹协调、分类指导的原则编制，并与国土空间规划、水资源规划和环境保护规划等相协调"⟩
theorem rule_9635c3aa9001_9 (e : Evidence) :
    (review check_9635c3aa9001_9 e = present check_9635c3aa9001_9.mode ↔ eligible check_9635c3aa9001_9 e ∧
      e.confirms check_9635c3aa9001_9.conduct = .yes ∧ e.refutes check_9635c3aa9001_9.conduct = .no) ∧
    (review check_9635c3aa9001_9 e = absent check_9635c3aa9001_9.mode ↔ eligible check_9635c3aa9001_9 e ∧
      e.confirms check_9635c3aa9001_9.conduct = .no ∧ e.refutes check_9635c3aa9001_9.conduct = .yes) ∧
    (review check_9635c3aa9001_9 e = .conflict ↔ eligible check_9635c3aa9001_9 e ∧
      e.confirms check_9635c3aa9001_9.conduct = .yes ∧ e.refutes check_9635c3aa9001_9.conduct = .yes) :=
  outcomes check_9635c3aa9001_9 e
example : tests check_9635c3aa9001_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第二十条（节选）　经营者承担维修责任的商品，在承诺期内因没有维修点或者维修点被撤销等原因无法修理的，应当按照消费者的要求负责更换或者退货。
应为事项正反记录核对
-/
def check_35382b1984c0_20 : Rule :=
  ⟨"经营者承担维修责任的商品，在承诺期内因没有维修点或者维修点被撤销等原因无法修理的，", .duty, "按照消费者的要求负责更换或者退货"⟩
theorem rule_35382b1984c0_20 (e : Evidence) :
    (review check_35382b1984c0_20 e = present check_35382b1984c0_20.mode ↔ eligible check_35382b1984c0_20 e ∧
      e.confirms check_35382b1984c0_20.conduct = .yes ∧ e.refutes check_35382b1984c0_20.conduct = .no) ∧
    (review check_35382b1984c0_20 e = absent check_35382b1984c0_20.mode ↔ eligible check_35382b1984c0_20 e ∧
      e.confirms check_35382b1984c0_20.conduct = .no ∧ e.refutes check_35382b1984c0_20.conduct = .yes) ∧
    (review check_35382b1984c0_20 e = .conflict ↔ eligible check_35382b1984c0_20 e ∧
      e.confirms check_35382b1984c0_20.conduct = .yes ∧ e.refutes check_35382b1984c0_20.conduct = .yes) :=
  outcomes check_35382b1984c0_20 e
example : tests check_35382b1984c0_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第四十九条（节选）　审计机关依法作出的审计结论能够满足其他监督检查机关履行职责需要的,其他监督检查机关应当加以利用。
应为事项正反记录核对
-/
def check_b27ad4300a79_49 : Rule :=
  ⟨"审计机关依法作出的审计结论能够满足其他监督检查机关履行职责需要的,其他监督检查机关", .duty, "加以利用"⟩
theorem rule_b27ad4300a79_49 (e : Evidence) :
    (review check_b27ad4300a79_49 e = present check_b27ad4300a79_49.mode ↔ eligible check_b27ad4300a79_49 e ∧
      e.confirms check_b27ad4300a79_49.conduct = .yes ∧ e.refutes check_b27ad4300a79_49.conduct = .no) ∧
    (review check_b27ad4300a79_49 e = absent check_b27ad4300a79_49.mode ↔ eligible check_b27ad4300a79_49 e ∧
      e.confirms check_b27ad4300a79_49.conduct = .no ∧ e.refutes check_b27ad4300a79_49.conduct = .yes) ∧
    (review check_b27ad4300a79_49 e = .conflict ↔ eligible check_b27ad4300a79_49 e ∧
      e.confirms check_b27ad4300a79_49.conduct = .yes ∧ e.refutes check_b27ad4300a79_49.conduct = .yes) :=
  outcomes check_b27ad4300a79_49 e
example : tests check_b27ad4300a79_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第十条（节选）　父母或者其他监护人应当学习家庭教育知识，树立正确的家庭教育观念，掌握科学的家庭教育方法，提高家庭教育的能力。
应为事项正反记录核对
-/
def check_54b4d3be4eb1_10 : Rule :=
  ⟨"父母或者其他监护人", .duty, "学习家庭教育知识，树立正确的家庭教育观念，掌握科学的家庭教育方法，提高家庭教育的能力"⟩
theorem rule_54b4d3be4eb1_10 (e : Evidence) :
    (review check_54b4d3be4eb1_10 e = present check_54b4d3be4eb1_10.mode ↔ eligible check_54b4d3be4eb1_10 e ∧
      e.confirms check_54b4d3be4eb1_10.conduct = .yes ∧ e.refutes check_54b4d3be4eb1_10.conduct = .no) ∧
    (review check_54b4d3be4eb1_10 e = absent check_54b4d3be4eb1_10.mode ↔ eligible check_54b4d3be4eb1_10 e ∧
      e.confirms check_54b4d3be4eb1_10.conduct = .no ∧ e.refutes check_54b4d3be4eb1_10.conduct = .yes) ∧
    (review check_54b4d3be4eb1_10 e = .conflict ↔ eligible check_54b4d3be4eb1_10 e ∧
      e.confirms check_54b4d3be4eb1_10.conduct = .yes ∧ e.refutes check_54b4d3be4eb1_10.conduct = .yes) :=
  outcomes check_54b4d3be4eb1_10 e
example : tests check_54b4d3be4eb1_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省庐山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d2f92e61d60dc
原文节选
第二十二条（节选）　依法享有宅基地的本村村民确需新建、改建、扩建住宅的，应当符合风景名胜区规划和国土空间规划，落实一户一宅制度，依法办理相关手续。
应为事项正反记录核对
-/
def check_7ccb75805a56_22 : Rule :=
  ⟨"依法享有宅基地的本村村民确需新建、改建、扩建住宅的，", .duty, "符合风景名胜区规划和国土空间规划，落实一户一宅制度，依法办理相关手续"⟩
theorem rule_7ccb75805a56_22 (e : Evidence) :
    (review check_7ccb75805a56_22 e = present check_7ccb75805a56_22.mode ↔ eligible check_7ccb75805a56_22 e ∧
      e.confirms check_7ccb75805a56_22.conduct = .yes ∧ e.refutes check_7ccb75805a56_22.conduct = .no) ∧
    (review check_7ccb75805a56_22 e = absent check_7ccb75805a56_22.mode ↔ eligible check_7ccb75805a56_22 e ∧
      e.confirms check_7ccb75805a56_22.conduct = .no ∧ e.refutes check_7ccb75805a56_22.conduct = .yes) ∧
    (review check_7ccb75805a56_22 e = .conflict ↔ eligible check_7ccb75805a56_22 e ∧
      e.confirms check_7ccb75805a56_22.conduct = .yes ∧ e.refutes check_7ccb75805a56_22.conduct = .yes) :=
  outcomes check_7ccb75805a56_22 e
example : tests check_7ccb75805a56_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第十三条（节选）　建筑工程总承包单位应当自行组织完成所承包的主体工程。
应为事项正反记录核对
-/
def check_8d837087e819_13 : Rule :=
  ⟨"建筑工程总承包单位", .duty, "自行组织完成所承包的主体工程"⟩
theorem rule_8d837087e819_13 (e : Evidence) :
    (review check_8d837087e819_13 e = present check_8d837087e819_13.mode ↔ eligible check_8d837087e819_13 e ∧
      e.confirms check_8d837087e819_13.conduct = .yes ∧ e.refutes check_8d837087e819_13.conduct = .no) ∧
    (review check_8d837087e819_13 e = absent check_8d837087e819_13.mode ↔ eligible check_8d837087e819_13 e ∧
      e.confirms check_8d837087e819_13.conduct = .no ∧ e.refutes check_8d837087e819_13.conduct = .yes) ∧
    (review check_8d837087e819_13 e = .conflict ↔ eligible check_8d837087e819_13 e ∧
      e.confirms check_8d837087e819_13.conduct = .yes ∧ e.refutes check_8d837087e819_13.conduct = .yes) :=
  outcomes check_8d837087e819_13 e
example : tests check_8d837087e819_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第二十七条（节选）　对选择宅基地或者安置房安置的，应当约定过渡期。
应为事项正反记录核对
-/
def check_d6a105acbdd2_27 : Rule :=
  ⟨"对选择宅基地或者安置房安置的，", .duty, "约定过渡期"⟩
theorem rule_d6a105acbdd2_27 (e : Evidence) :
    (review check_d6a105acbdd2_27 e = present check_d6a105acbdd2_27.mode ↔ eligible check_d6a105acbdd2_27 e ∧
      e.confirms check_d6a105acbdd2_27.conduct = .yes ∧ e.refutes check_d6a105acbdd2_27.conduct = .no) ∧
    (review check_d6a105acbdd2_27 e = absent check_d6a105acbdd2_27.mode ↔ eligible check_d6a105acbdd2_27 e ∧
      e.confirms check_d6a105acbdd2_27.conduct = .no ∧ e.refutes check_d6a105acbdd2_27.conduct = .yes) ∧
    (review check_d6a105acbdd2_27 e = .conflict ↔ eligible check_d6a105acbdd2_27 e ∧
      e.confirms check_d6a105acbdd2_27.conduct = .yes ∧ e.refutes check_d6a105acbdd2_27.conduct = .yes) :=
  outcomes check_d6a105acbdd2_27 e
example : tests check_d6a105acbdd2_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第十条（节选）　城市户外广告设施的设置应当符合城市规划、城市市容市貌标准和环境保护、交通安全的要求。
应为事项正反记录核对
-/
def check_c1007b3c4dc5_10 : Rule :=
  ⟨"城市户外广告设施的设置", .duty, "符合城市规划、城市市容市貌标准和环境保护、交通安全的要求"⟩
theorem rule_c1007b3c4dc5_10 (e : Evidence) :
    (review check_c1007b3c4dc5_10 e = present check_c1007b3c4dc5_10.mode ↔ eligible check_c1007b3c4dc5_10 e ∧
      e.confirms check_c1007b3c4dc5_10.conduct = .yes ∧ e.refutes check_c1007b3c4dc5_10.conduct = .no) ∧
    (review check_c1007b3c4dc5_10 e = absent check_c1007b3c4dc5_10.mode ↔ eligible check_c1007b3c4dc5_10 e ∧
      e.confirms check_c1007b3c4dc5_10.conduct = .no ∧ e.refutes check_c1007b3c4dc5_10.conduct = .yes) ∧
    (review check_c1007b3c4dc5_10 e = .conflict ↔ eligible check_c1007b3c4dc5_10 e ∧
      e.confirms check_c1007b3c4dc5_10.conduct = .yes ∧ e.refutes check_c1007b3c4dc5_10.conduct = .yes) :=
  outcomes check_c1007b3c4dc5_10 e
example : tests check_c1007b3c4dc5_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第十五条（节选）　经批准设置的户外广告设施，在使用期内任何单位或者个人不得非法占用、拆除、迁移、遮盖或者损坏。
禁止事项正反记录核对
-/
def check_c1007b3c4dc5_15 : Rule :=
  ⟨"经批准设置的户外广告设施，在使用期内任何单位或者个人", .ban, "非法占用、拆除、迁移、遮盖或者损坏"⟩
theorem rule_c1007b3c4dc5_15 (e : Evidence) :
    (review check_c1007b3c4dc5_15 e = present check_c1007b3c4dc5_15.mode ↔ eligible check_c1007b3c4dc5_15 e ∧
      e.confirms check_c1007b3c4dc5_15.conduct = .yes ∧ e.refutes check_c1007b3c4dc5_15.conduct = .no) ∧
    (review check_c1007b3c4dc5_15 e = absent check_c1007b3c4dc5_15.mode ↔ eligible check_c1007b3c4dc5_15 e ∧
      e.confirms check_c1007b3c4dc5_15.conduct = .no ∧ e.refutes check_c1007b3c4dc5_15.conduct = .yes) ∧
    (review check_c1007b3c4dc5_15 e = .conflict ↔ eligible check_c1007b3c4dc5_15 e ∧
      e.confirms check_c1007b3c4dc5_15.conduct = .yes ∧ e.refutes check_c1007b3c4dc5_15.conduct = .yes) :=
  outcomes check_c1007b3c4dc5_15 e
example : tests check_c1007b3c4dc5_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第二十二条（节选）　经登记发布的户外广告，需要变更登记内容或者其他登记事项的，应当向原登记的工商行政管理部门申请办理变更登记手续。
应为事项正反记录核对
-/
def check_c1007b3c4dc5_22 : Rule :=
  ⟨"经登记发布的户外广告，需要变更登记内容或者其他登记事项的，", .duty, "向原登记的工商行政管理部门申请办理变更登记手续"⟩
theorem rule_c1007b3c4dc5_22 (e : Evidence) :
    (review check_c1007b3c4dc5_22 e = present check_c1007b3c4dc5_22.mode ↔ eligible check_c1007b3c4dc5_22 e ∧
      e.confirms check_c1007b3c4dc5_22.conduct = .yes ∧ e.refutes check_c1007b3c4dc5_22.conduct = .no) ∧
    (review check_c1007b3c4dc5_22 e = absent check_c1007b3c4dc5_22.mode ↔ eligible check_c1007b3c4dc5_22 e ∧
      e.confirms check_c1007b3c4dc5_22.conduct = .no ∧ e.refutes check_c1007b3c4dc5_22.conduct = .yes) ∧
    (review check_c1007b3c4dc5_22 e = .conflict ↔ eligible check_c1007b3c4dc5_22 e ∧
      e.confirms check_c1007b3c4dc5_22.conduct = .yes ∧ e.refutes check_c1007b3c4dc5_22.conduct = .yes) :=
  outcomes check_c1007b3c4dc5_22 e
example : tests check_c1007b3c4dc5_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7a4d50cbe
原文节选
第十四条（节选）　技术贸易活动可以通过举办技术交易会、招标会、洽谈会、信息发布会、科技集市、常设技术市场、技术入股、技术承包、组织科研生产联合等多种形式进行。
可选事项正反记录核对
-/
def check_36dcc2842532_14 : Rule :=
  ⟨"技术贸易活动", .choice, "通过举办技术交易会、招标会、洽谈会、信息发布会、科技集市、常设技术市场、技术入股、技术承包、组织科研生产联合等多种形式进行"⟩
theorem rule_36dcc2842532_14 (e : Evidence) :
    (review check_36dcc2842532_14 e = present check_36dcc2842532_14.mode ↔ eligible check_36dcc2842532_14 e ∧
      e.confirms check_36dcc2842532_14.conduct = .yes ∧ e.refutes check_36dcc2842532_14.conduct = .no) ∧
    (review check_36dcc2842532_14 e = absent check_36dcc2842532_14.mode ↔ eligible check_36dcc2842532_14 e ∧
      e.confirms check_36dcc2842532_14.conduct = .no ∧ e.refutes check_36dcc2842532_14.conduct = .yes) ∧
    (review check_36dcc2842532_14 e = .conflict ↔ eligible check_36dcc2842532_14 e ∧
      e.confirms check_36dcc2842532_14.conduct = .yes ∧ e.refutes check_36dcc2842532_14.conduct = .yes) :=
  outcomes check_36dcc2842532_14 e
example : tests check_36dcc2842532_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第十六条（节选）　省人民政府应当组织建立以共享需求清单、责任清单和负面清单为基础的公共数据共享机制。
应为事项正反记录核对
-/
def check_bd71bb2d39e5_16 : Rule :=
  ⟨"省人民政府", .duty, "组织建立以共享需求清单、责任清单和负面清单为基础的公共数据共享机制"⟩
theorem rule_bd71bb2d39e5_16 (e : Evidence) :
    (review check_bd71bb2d39e5_16 e = present check_bd71bb2d39e5_16.mode ↔ eligible check_bd71bb2d39e5_16 e ∧
      e.confirms check_bd71bb2d39e5_16.conduct = .yes ∧ e.refutes check_bd71bb2d39e5_16.conduct = .no) ∧
    (review check_bd71bb2d39e5_16 e = absent check_bd71bb2d39e5_16.mode ↔ eligible check_bd71bb2d39e5_16 e ∧
      e.confirms check_bd71bb2d39e5_16.conduct = .no ∧ e.refutes check_bd71bb2d39e5_16.conduct = .yes) ∧
    (review check_bd71bb2d39e5_16 e = .conflict ↔ eligible check_bd71bb2d39e5_16 e ∧
      e.confirms check_bd71bb2d39e5_16.conduct = .yes ∧ e.refutes check_bd71bb2d39e5_16.conduct = .yes) :=
  outcomes check_bd71bb2d39e5_16 e
example : tests check_bd71bb2d39e5_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4d239ac13c5
原文节选
第三条（节选）　旅游业发展应当突出地方特色，坚持政府引导、社会参与、市场运作、行业自律的原则，实现城市乡村旅游相统筹、红色绿色古色旅游相融合、观光度假休闲旅游相促进、社会经济生态效益相统一。
应为事项正反记录核对
-/
def check_d2e73a7c2a80_3 : Rule :=
  ⟨"旅游业发展", .duty, "突出地方特色，坚持政府引导、社会参与、市场运作、行业自律的原则，实现城市乡村旅游相统筹、红色绿色古色旅游相融合、观光度假休闲旅游相促进、社会经济生态效益相统一"⟩
theorem rule_d2e73a7c2a80_3 (e : Evidence) :
    (review check_d2e73a7c2a80_3 e = present check_d2e73a7c2a80_3.mode ↔ eligible check_d2e73a7c2a80_3 e ∧
      e.confirms check_d2e73a7c2a80_3.conduct = .yes ∧ e.refutes check_d2e73a7c2a80_3.conduct = .no) ∧
    (review check_d2e73a7c2a80_3 e = absent check_d2e73a7c2a80_3.mode ↔ eligible check_d2e73a7c2a80_3 e ∧
      e.confirms check_d2e73a7c2a80_3.conduct = .no ∧ e.refutes check_d2e73a7c2a80_3.conduct = .yes) ∧
    (review check_d2e73a7c2a80_3 e = .conflict ↔ eligible check_d2e73a7c2a80_3 e ∧
      e.confirms check_d2e73a7c2a80_3.conduct = .yes ∧ e.refutes check_d2e73a7c2a80_3.conduct = .yes) :=
  outcomes check_d2e73a7c2a80_3 e
example : tests check_d2e73a7c2a80_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第十七条（节选）　申请无线电频率使用许可证同时需要申请无线电台执照的，可以向省无线电管理机构合并提出。
可选事项正反记录核对
-/
def check_7afb6123e475_17 : Rule :=
  ⟨"申请无线电频率使用许可证同时需要申请无线电台执照的，", .choice, "向省无线电管理机构合并提出"⟩
theorem rule_7afb6123e475_17 (e : Evidence) :
    (review check_7afb6123e475_17 e = present check_7afb6123e475_17.mode ↔ eligible check_7afb6123e475_17 e ∧
      e.confirms check_7afb6123e475_17.conduct = .yes ∧ e.refutes check_7afb6123e475_17.conduct = .no) ∧
    (review check_7afb6123e475_17 e = absent check_7afb6123e475_17.mode ↔ eligible check_7afb6123e475_17 e ∧
      e.confirms check_7afb6123e475_17.conduct = .no ∧ e.refutes check_7afb6123e475_17.conduct = .yes) ∧
    (review check_7afb6123e475_17 e = .conflict ↔ eligible check_7afb6123e475_17 e ∧
      e.confirms check_7afb6123e475_17.conduct = .yes ∧ e.refutes check_7afb6123e475_17.conduct = .yes) :=
  outcomes check_7afb6123e475_17 e
example : tests check_7afb6123e475_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第七十六条（节选）　民政主管部门、居民委员会、村民委员会应当对监护人的监护情况、未成年人的学习、生活等情况进行随访。
应为事项正反记录核对
-/
def check_83579ad42747_76 : Rule :=
  ⟨"民政主管部门、居民委员会、村民委员会", .duty, "对监护人的监护情况、未成年人的学习、生活等情况进行随访"⟩
theorem rule_83579ad42747_76 (e : Evidence) :
    (review check_83579ad42747_76 e = present check_83579ad42747_76.mode ↔ eligible check_83579ad42747_76 e ∧
      e.confirms check_83579ad42747_76.conduct = .yes ∧ e.refutes check_83579ad42747_76.conduct = .no) ∧
    (review check_83579ad42747_76 e = absent check_83579ad42747_76.mode ↔ eligible check_83579ad42747_76 e ∧
      e.confirms check_83579ad42747_76.conduct = .no ∧ e.refutes check_83579ad42747_76.conduct = .yes) ∧
    (review check_83579ad42747_76 e = .conflict ↔ eligible check_83579ad42747_76 e ∧
      e.confirms check_83579ad42747_76.conduct = .yes ∧ e.refutes check_83579ad42747_76.conduct = .yes) :=
  outcomes check_83579ad42747_76 e
example : tests check_83579ad42747_76 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d996344f07c4
原文节选
第二十六条（节选）　因特殊原因不能填写选票的，可以委托代写处工作人员或者除候选人以外的人员代写。
可选事项正反记录核对
-/
def check_996a48c15d98_26 : Rule :=
  ⟨"因特殊原因不能填写选票的，", .choice, "委托代写处工作人员或者除候选人以外的人员代写"⟩
theorem rule_996a48c15d98_26 (e : Evidence) :
    (review check_996a48c15d98_26 e = present check_996a48c15d98_26.mode ↔ eligible check_996a48c15d98_26 e ∧
      e.confirms check_996a48c15d98_26.conduct = .yes ∧ e.refutes check_996a48c15d98_26.conduct = .no) ∧
    (review check_996a48c15d98_26 e = absent check_996a48c15d98_26.mode ↔ eligible check_996a48c15d98_26 e ∧
      e.confirms check_996a48c15d98_26.conduct = .no ∧ e.refutes check_996a48c15d98_26.conduct = .yes) ∧
    (review check_996a48c15d98_26 e = .conflict ↔ eligible check_996a48c15d98_26 e ∧
      e.confirms check_996a48c15d98_26.conduct = .yes ∧ e.refutes check_996a48c15d98_26.conduct = .yes) :=
  outcomes check_996a48c15d98_26 e
example : tests check_996a48c15d98_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0dcfef3ae2
原文节选
第八条（节选）　对重点保护的林木种质资源，省人民政府林业主管部门应当建立林木种质资源库、林木种质资源保护区或者林木种质资源保护地予以保护。
应为事项正反记录核对
-/
def check_061885a49bbc_8 : Rule :=
  ⟨"对重点保护的林木种质资源，省人民政府林业主管部门", .duty, "建立林木种质资源库、林木种质资源保护区或者林木种质资源保护地予以保护"⟩
theorem rule_061885a49bbc_8 (e : Evidence) :
    (review check_061885a49bbc_8 e = present check_061885a49bbc_8.mode ↔ eligible check_061885a49bbc_8 e ∧
      e.confirms check_061885a49bbc_8.conduct = .yes ∧ e.refutes check_061885a49bbc_8.conduct = .no) ∧
    (review check_061885a49bbc_8 e = absent check_061885a49bbc_8.mode ↔ eligible check_061885a49bbc_8 e ∧
      e.confirms check_061885a49bbc_8.conduct = .no ∧ e.refutes check_061885a49bbc_8.conduct = .yes) ∧
    (review check_061885a49bbc_8 e = .conflict ↔ eligible check_061885a49bbc_8 e ∧
      e.confirms check_061885a49bbc_8.conduct = .yes ∧ e.refutes check_061885a49bbc_8.conduct = .yes) :=
  outcomes check_061885a49bbc_8 e
example : tests check_061885a49bbc_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省森林资源转让条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a4199208f0
原文节选
第三十一条（节选）　森林资源资产评估应当由依法成立的评估机构进行。
应为事项正反记录核对
-/
def check_9b197cccc512_31 : Rule :=
  ⟨"森林资源资产评估", .duty, "由依法成立的评估机构进行"⟩
theorem rule_9b197cccc512_31 (e : Evidence) :
    (review check_9b197cccc512_31 e = present check_9b197cccc512_31.mode ↔ eligible check_9b197cccc512_31 e ∧
      e.confirms check_9b197cccc512_31.conduct = .yes ∧ e.refutes check_9b197cccc512_31.conduct = .no) ∧
    (review check_9b197cccc512_31 e = absent check_9b197cccc512_31.mode ↔ eligible check_9b197cccc512_31 e ∧
      e.confirms check_9b197cccc512_31.conduct = .no ∧ e.refutes check_9b197cccc512_31.conduct = .yes) ∧
    (review check_9b197cccc512_31 e = .conflict ↔ eligible check_9b197cccc512_31 e ∧
      e.confirms check_9b197cccc512_31.conduct = .yes ∧ e.refutes check_9b197cccc512_31.conduct = .yes) :=
  outcomes check_9b197cccc512_31 e
example : tests check_9b197cccc512_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第三十五条（节选）　用人单位不得在转正、晋职、晋级、职称评定、劳动报酬、生活福利、休息休假、社会保险等方面歧视残疾职工。
禁止事项正反记录核对
-/
def check_2d81521eaaf1_35 : Rule :=
  ⟨"用人单位", .ban, "在转正、晋职、晋级、职称评定、劳动报酬、生活福利、休息休假、社会保险等方面歧视残疾职工"⟩
theorem rule_2d81521eaaf1_35 (e : Evidence) :
    (review check_2d81521eaaf1_35 e = present check_2d81521eaaf1_35.mode ↔ eligible check_2d81521eaaf1_35 e ∧
      e.confirms check_2d81521eaaf1_35.conduct = .yes ∧ e.refutes check_2d81521eaaf1_35.conduct = .no) ∧
    (review check_2d81521eaaf1_35 e = absent check_2d81521eaaf1_35.mode ↔ eligible check_2d81521eaaf1_35 e ∧
      e.confirms check_2d81521eaaf1_35.conduct = .no ∧ e.refutes check_2d81521eaaf1_35.conduct = .yes) ∧
    (review check_2d81521eaaf1_35 e = .conflict ↔ eligible check_2d81521eaaf1_35 e ∧
      e.confirms check_2d81521eaaf1_35.conduct = .yes ∧ e.refutes check_2d81521eaaf1_35.conduct = .yes) :=
  outcomes check_2d81521eaaf1_35 e
example : tests check_2d81521eaaf1_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第十六条（节选）　县级以上人民政府及其有关部门应当定期梳理具备盘活条件的存量资产，公开进行推介。
应为事项正反记录核对
-/
def check_5d38638ae8f6_16 : Rule :=
  ⟨"县级以上人民政府及其有关部门", .duty, "定期梳理具备盘活条件的存量资产，公开进行推介"⟩
theorem rule_5d38638ae8f6_16 (e : Evidence) :
    (review check_5d38638ae8f6_16 e = present check_5d38638ae8f6_16.mode ↔ eligible check_5d38638ae8f6_16 e ∧
      e.confirms check_5d38638ae8f6_16.conduct = .yes ∧ e.refutes check_5d38638ae8f6_16.conduct = .no) ∧
    (review check_5d38638ae8f6_16 e = absent check_5d38638ae8f6_16.mode ↔ eligible check_5d38638ae8f6_16 e ∧
      e.confirms check_5d38638ae8f6_16.conduct = .no ∧ e.refutes check_5d38638ae8f6_16.conduct = .yes) ∧
    (review check_5d38638ae8f6_16 e = .conflict ↔ eligible check_5d38638ae8f6_16 e ∧
      e.confirms check_5d38638ae8f6_16.conduct = .yes ∧ e.refutes check_5d38638ae8f6_16.conduct = .yes) :=
  outcomes check_5d38638ae8f6_16 e
example : tests check_5d38638ae8f6_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21c366b2a44a6
原文节选
第三十四条（节选）　各级人民政府及有关部门起草制定涉及经营主体生产经营活动的政策措施时，应当注重听取工商业联合会、民营经济组织、相关行业协会商会以及利益相关方的意见建议。
应为事项正反记录核对
-/
def check_5d38638ae8f6_34 : Rule :=
  ⟨"各级人民政府及有关部门起草制定涉及经营主体生产经营活动的政策措施时，", .duty, "注重听取工商业联合会、民营经济组织、相关行业协会商会以及利益相关方的意见建议"⟩
theorem rule_5d38638ae8f6_34 (e : Evidence) :
    (review check_5d38638ae8f6_34 e = present check_5d38638ae8f6_34.mode ↔ eligible check_5d38638ae8f6_34 e ∧
      e.confirms check_5d38638ae8f6_34.conduct = .yes ∧ e.refutes check_5d38638ae8f6_34.conduct = .no) ∧
    (review check_5d38638ae8f6_34 e = absent check_5d38638ae8f6_34.mode ↔ eligible check_5d38638ae8f6_34 e ∧
      e.confirms check_5d38638ae8f6_34.conduct = .no ∧ e.refutes check_5d38638ae8f6_34.conduct = .yes) ∧
    (review check_5d38638ae8f6_34 e = .conflict ↔ eligible check_5d38638ae8f6_34 e ∧
      e.confirms check_5d38638ae8f6_34.conduct = .yes ∧ e.refutes check_5d38638ae8f6_34.conduct = .yes) :=
  outcomes check_5d38638ae8f6_34 e
example : tests check_5d38638ae8f6_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776c42cb20df
原文节选
第十六条（节选）　各类规划和建设项目应当统筹考虑气候资源状况和可利用程度，避免或者减轻对气候和生态环境造成不良影响。
应为事项正反记录核对
-/
def check_0e237a72c83b_16 : Rule :=
  ⟨"各类规划和建设项目", .duty, "统筹考虑气候资源状况和可利用程度，避免或者减轻对气候和生态环境造成不良影响"⟩
theorem rule_0e237a72c83b_16 (e : Evidence) :
    (review check_0e237a72c83b_16 e = present check_0e237a72c83b_16.mode ↔ eligible check_0e237a72c83b_16 e ∧
      e.confirms check_0e237a72c83b_16.conduct = .yes ∧ e.refutes check_0e237a72c83b_16.conduct = .no) ∧
    (review check_0e237a72c83b_16 e = absent check_0e237a72c83b_16.mode ↔ eligible check_0e237a72c83b_16 e ∧
      e.confirms check_0e237a72c83b_16.conduct = .no ∧ e.refutes check_0e237a72c83b_16.conduct = .yes) ∧
    (review check_0e237a72c83b_16 e = .conflict ↔ eligible check_0e237a72c83b_16 e ∧
      e.confirms check_0e237a72c83b_16.conduct = .yes ∧ e.refutes check_0e237a72c83b_16.conduct = .yes) :=
  outcomes check_0e237a72c83b_16 e
example : tests check_0e237a72c83b_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省水产种苗管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9aad5d40964
原文节选
第三条（节选）　在本省行政区域内从事水产种苗选育、生产、经营、使用和管理的单位和个人，应当遵守本条例。
应为事项正反记录核对
-/
def check_e4d6dc9cb056_3 : Rule :=
  ⟨"在本省行政区域内从事水产种苗选育、生产、经营、使用和管理的单位和个人，", .duty, "遵守本条例"⟩
theorem rule_e4d6dc9cb056_3 (e : Evidence) :
    (review check_e4d6dc9cb056_3 e = present check_e4d6dc9cb056_3.mode ↔ eligible check_e4d6dc9cb056_3 e ∧
      e.confirms check_e4d6dc9cb056_3.conduct = .yes ∧ e.refutes check_e4d6dc9cb056_3.conduct = .no) ∧
    (review check_e4d6dc9cb056_3 e = absent check_e4d6dc9cb056_3.mode ↔ eligible check_e4d6dc9cb056_3 e ∧
      e.confirms check_e4d6dc9cb056_3.conduct = .no ∧ e.refutes check_e4d6dc9cb056_3.conduct = .yes) ∧
    (review check_e4d6dc9cb056_3 e = .conflict ↔ eligible check_e4d6dc9cb056_3 e ∧
      e.confirms check_e4d6dc9cb056_3.conduct = .yes ∧ e.refutes check_e4d6dc9cb056_3.conduct = .yes) :=
  outcomes check_e4d6dc9cb056_3 e
example : tests check_e4d6dc9cb056_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省法制宣传教育工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5db15308c2
原文节选
第十一条（节选）　机关、团体、企业事业单位和其他组织应当按照法制宣传教育工作领导小组的部署，充分发挥各自的职能作用，开展法制宣传教育，推进本单位的依法治理工作。
应为事项正反记录核对
-/
def check_cfff438c4e64_11 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", .duty, "按照法制宣传教育工作领导小组的部署，充分发挥各自的职能作用，开展法制宣传教育，推进本单位的依法治理工作"⟩
theorem rule_cfff438c4e64_11 (e : Evidence) :
    (review check_cfff438c4e64_11 e = present check_cfff438c4e64_11.mode ↔ eligible check_cfff438c4e64_11 e ∧
      e.confirms check_cfff438c4e64_11.conduct = .yes ∧ e.refutes check_cfff438c4e64_11.conduct = .no) ∧
    (review check_cfff438c4e64_11 e = absent check_cfff438c4e64_11.mode ↔ eligible check_cfff438c4e64_11 e ∧
      e.confirms check_cfff438c4e64_11.conduct = .no ∧ e.refutes check_cfff438c4e64_11.conduct = .yes) ∧
    (review check_cfff438c4e64_11 e = .conflict ↔ eligible check_cfff438c4e64_11 e ∧
      e.confirms check_cfff438c4e64_11.conduct = .yes ∧ e.refutes check_cfff438c4e64_11.conduct = .yes) :=
  outcomes check_cfff438c4e64_11 e
example : tests check_cfff438c4e64_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第三十三条（节选）　县级以上人民政府应当采取有效措施加强对测绘基础设施的保护。
应为事项正反记录核对
-/
def check_7233263cad29_33 : Rule :=
  ⟨"县级以上人民政府", .duty, "采取有效措施加强对测绘基础设施的保护"⟩
theorem rule_7233263cad29_33 (e : Evidence) :
    (review check_7233263cad29_33 e = present check_7233263cad29_33.mode ↔ eligible check_7233263cad29_33 e ∧
      e.confirms check_7233263cad29_33.conduct = .yes ∧ e.refutes check_7233263cad29_33.conduct = .no) ∧
    (review check_7233263cad29_33 e = absent check_7233263cad29_33.mode ↔ eligible check_7233263cad29_33 e ∧
      e.confirms check_7233263cad29_33.conduct = .no ∧ e.refutes check_7233263cad29_33.conduct = .yes) ∧
    (review check_7233263cad29_33 e = .conflict ↔ eligible check_7233263cad29_33 e ∧
      e.confirms check_7233263cad29_33.conduct = .yes ∧ e.refutes check_7233263cad29_33.conduct = .yes) :=
  outcomes check_7233263cad29_33 e
example : tests check_7233263cad29_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第二十九条（节选）　建筑物所附属的电梯，在国家有关规定或者合同约定的保修期内出现质量问题的，项目建设单位应当承担保修责任。
应为事项正反记录核对
-/
def check_b111b306bc3f_29 : Rule :=
  ⟨"建筑物所附属的电梯，在国家有关规定或者合同约定的保修期内出现质量问题的，项目建设单位", .duty, "承担保修责任"⟩
theorem rule_b111b306bc3f_29 (e : Evidence) :
    (review check_b111b306bc3f_29 e = present check_b111b306bc3f_29.mode ↔ eligible check_b111b306bc3f_29 e ∧
      e.confirms check_b111b306bc3f_29.conduct = .yes ∧ e.refutes check_b111b306bc3f_29.conduct = .no) ∧
    (review check_b111b306bc3f_29 e = absent check_b111b306bc3f_29.mode ↔ eligible check_b111b306bc3f_29 e ∧
      e.confirms check_b111b306bc3f_29.conduct = .no ∧ e.refutes check_b111b306bc3f_29.conduct = .yes) ∧
    (review check_b111b306bc3f_29 e = .conflict ↔ eligible check_b111b306bc3f_29 e ∧
      e.confirms check_b111b306bc3f_29.conduct = .yes ∧ e.refutes check_b111b306bc3f_29.conduct = .yes) :=
  outcomes check_b111b306bc3f_29 e
example : tests check_b111b306bc3f_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第三十条（节选）　行政复议机关对当事人提起的行政复议申请，经审查符合受理条件的，应当依法受理。
应为事项正反记录核对
-/
def check_0c592052d1b8_30 : Rule :=
  ⟨"行政复议机关对当事人提起的行政复议申请，经审查符合受理条件的，", .duty, "依法受理"⟩
theorem rule_0c592052d1b8_30 (e : Evidence) :
    (review check_0c592052d1b8_30 e = present check_0c592052d1b8_30.mode ↔ eligible check_0c592052d1b8_30 e ∧
      e.confirms check_0c592052d1b8_30.conduct = .yes ∧ e.refutes check_0c592052d1b8_30.conduct = .no) ∧
    (review check_0c592052d1b8_30 e = absent check_0c592052d1b8_30.mode ↔ eligible check_0c592052d1b8_30 e ∧
      e.confirms check_0c592052d1b8_30.conduct = .no ∧ e.refutes check_0c592052d1b8_30.conduct = .yes) ∧
    (review check_0c592052d1b8_30 e = .conflict ↔ eligible check_0c592052d1b8_30 e ∧
      e.confirms check_0c592052d1b8_30.conduct = .yes ∧ e.refutes check_0c592052d1b8_30.conduct = .yes) :=
  outcomes check_0c592052d1b8_30 e
example : tests check_0c592052d1b8_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddb01c44922ce
原文节选
第四十八条（节选）　各级人民政府和相关部门，应当为网格员从事矛盾纠纷排查和化解工作提供相应的人身安全保障和物质保障。
应为事项正反记录核对
-/
def check_0c592052d1b8_48 : Rule :=
  ⟨"各级人民政府和相关部门，", .duty, "为网格员从事矛盾纠纷排查和化解工作提供相应的人身安全保障和物质保障"⟩
theorem rule_0c592052d1b8_48 (e : Evidence) :
    (review check_0c592052d1b8_48 e = present check_0c592052d1b8_48.mode ↔ eligible check_0c592052d1b8_48 e ∧
      e.confirms check_0c592052d1b8_48.conduct = .yes ∧ e.refutes check_0c592052d1b8_48.conduct = .no) ∧
    (review check_0c592052d1b8_48 e = absent check_0c592052d1b8_48.mode ↔ eligible check_0c592052d1b8_48 e ∧
      e.confirms check_0c592052d1b8_48.conduct = .no ∧ e.refutes check_0c592052d1b8_48.conduct = .yes) ∧
    (review check_0c592052d1b8_48 e = .conflict ↔ eligible check_0c592052d1b8_48 e ∧
      e.confirms check_0c592052d1b8_48.conduct = .yes ∧ e.refutes check_0c592052d1b8_48.conduct = .yes) :=
  outcomes check_0c592052d1b8_48 e
example : tests check_0c592052d1b8_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第七条（节选）　地方立法应当从实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_797d3d25c0f4_7 : Rule :=
  ⟨"地方立法", .duty, "从实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_797d3d25c0f4_7 (e : Evidence) :
    (review check_797d3d25c0f4_7 e = present check_797d3d25c0f4_7.mode ↔ eligible check_797d3d25c0f4_7 e ∧
      e.confirms check_797d3d25c0f4_7.conduct = .yes ∧ e.refutes check_797d3d25c0f4_7.conduct = .no) ∧
    (review check_797d3d25c0f4_7 e = absent check_797d3d25c0f4_7.mode ↔ eligible check_797d3d25c0f4_7 e ∧
      e.confirms check_797d3d25c0f4_7.conduct = .no ∧ e.refutes check_797d3d25c0f4_7.conduct = .yes) ∧
    (review check_797d3d25c0f4_7 e = .conflict ↔ eligible check_797d3d25c0f4_7 e ∧
      e.confirms check_797d3d25c0f4_7.conduct = .yes ∧ e.refutes check_797d3d25c0f4_7.conduct = .yes) :=
  outcomes check_797d3d25c0f4_7 e
example : tests check_797d3d25c0f4_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_797d3d25c0f4_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_797d3d25c0f4_8 (e : Evidence) :
    (review check_797d3d25c0f4_8 e = present check_797d3d25c0f4_8.mode ↔ eligible check_797d3d25c0f4_8 e ∧
      e.confirms check_797d3d25c0f4_8.conduct = .yes ∧ e.refutes check_797d3d25c0f4_8.conduct = .no) ∧
    (review check_797d3d25c0f4_8 e = absent check_797d3d25c0f4_8.mode ↔ eligible check_797d3d25c0f4_8 e ∧
      e.confirms check_797d3d25c0f4_8.conduct = .no ∧ e.refutes check_797d3d25c0f4_8.conduct = .yes) ∧
    (review check_797d3d25c0f4_8 e = .conflict ↔ eligible check_797d3d25c0f4_8 e ∧
      e.confirms check_797d3d25c0f4_8.conduct = .yes ∧ e.refutes check_797d3d25c0f4_8.conduct = .yes) :=
  outcomes check_797d3d25c0f4_8 e
example : tests check_797d3d25c0f4_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第九条（节选）　地方立法应当坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局。
应为事项正反记录核对
-/
def check_797d3d25c0f4_9 : Rule :=
  ⟨"地方立法", .duty, "坚持和完善党委领导、人大主导、政府依托、各方参与的立法工作格局"⟩
theorem rule_797d3d25c0f4_9 (e : Evidence) :
    (review check_797d3d25c0f4_9 e = present check_797d3d25c0f4_9.mode ↔ eligible check_797d3d25c0f4_9 e ∧
      e.confirms check_797d3d25c0f4_9.conduct = .yes ∧ e.refutes check_797d3d25c0f4_9.conduct = .no) ∧
    (review check_797d3d25c0f4_9 e = absent check_797d3d25c0f4_9.mode ↔ eligible check_797d3d25c0f4_9 e ∧
      e.confirms check_797d3d25c0f4_9.conduct = .no ∧ e.refutes check_797d3d25c0f4_9.conduct = .yes) ∧
    (review check_797d3d25c0f4_9 e = .conflict ↔ eligible check_797d3d25c0f4_9 e ∧
      e.confirms check_797d3d25c0f4_9.conduct = .yes ∧ e.refutes check_797d3d25c0f4_9.conduct = .yes) :=
  outcomes check_797d3d25c0f4_9 e
example : tests check_797d3d25c0f4_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第二十二条（节选）　起草法规草案应当深入开展调查研究，广泛听取各方面意见，对法规草案规范的主要问题进行论证。
应为事项正反记录核对
-/
def check_797d3d25c0f4_22 : Rule :=
  ⟨"起草法规草案", .duty, "深入开展调查研究，广泛听取各方面意见，对法规草案规范的主要问题进行论证"⟩
theorem rule_797d3d25c0f4_22 (e : Evidence) :
    (review check_797d3d25c0f4_22 e = present check_797d3d25c0f4_22.mode ↔ eligible check_797d3d25c0f4_22 e ∧
      e.confirms check_797d3d25c0f4_22.conduct = .yes ∧ e.refutes check_797d3d25c0f4_22.conduct = .no) ∧
    (review check_797d3d25c0f4_22 e = absent check_797d3d25c0f4_22.mode ↔ eligible check_797d3d25c0f4_22 e ∧
      e.confirms check_797d3d25c0f4_22.conduct = .no ∧ e.refutes check_797d3d25c0f4_22.conduct = .yes) ∧
    (review check_797d3d25c0f4_22 e = .conflict ↔ eligible check_797d3d25c0f4_22 e ∧
      e.confirms check_797d3d25c0f4_22.conduct = .yes ∧ e.refutes check_797d3d25c0f4_22.conduct = .yes) :=
  outcomes check_797d3d25c0f4_22 e
example : tests check_797d3d25c0f4_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第八十二条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_797d3d25c0f4_82 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_797d3d25c0f4_82 (e : Evidence) :
    (review check_797d3d25c0f4_82 e = present check_797d3d25c0f4_82.mode ↔ eligible check_797d3d25c0f4_82 e ∧
      e.confirms check_797d3d25c0f4_82.conduct = .yes ∧ e.refutes check_797d3d25c0f4_82.conduct = .no) ∧
    (review check_797d3d25c0f4_82 e = absent check_797d3d25c0f4_82.mode ↔ eligible check_797d3d25c0f4_82 e ∧
      e.confirms check_797d3d25c0f4_82.conduct = .no ∧ e.refutes check_797d3d25c0f4_82.conduct = .yes) ∧
    (review check_797d3d25c0f4_82 e = .conflict ↔ eligible check_797d3d25c0f4_82 e ∧
      e.confirms check_797d3d25c0f4_82.conduct = .yes ∧ e.refutes check_797d3d25c0f4_82.conduct = .yes) :=
  outcomes check_797d3d25c0f4_82 e
example : tests check_797d3d25c0f4_82 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第三条（节选）　职工代表大会是企业、事业单位以及其他组织职工实行民主管理的基本形式和行使民主权利的机构，应当在企业、事业单位以及其他组织推行以职工代表大会为基本形式的职工民主管理制度。
应为事项正反记录核对
-/
def check_e4717c4274ad_3 : Rule :=
  ⟨"职工代表大会是企业、事业单位以及其他组织职工实行民主管理的基本形式和行使民主权利的机构，", .duty, "在企业、事业单位以及其他组织推行以职工代表大会为基本形式的职工民主管理制度"⟩
theorem rule_e4717c4274ad_3 (e : Evidence) :
    (review check_e4717c4274ad_3 e = present check_e4717c4274ad_3.mode ↔ eligible check_e4717c4274ad_3 e ∧
      e.confirms check_e4717c4274ad_3.conduct = .yes ∧ e.refutes check_e4717c4274ad_3.conduct = .no) ∧
    (review check_e4717c4274ad_3 e = absent check_e4717c4274ad_3.mode ↔ eligible check_e4717c4274ad_3 e ∧
      e.confirms check_e4717c4274ad_3.conduct = .no ∧ e.refutes check_e4717c4274ad_3.conduct = .yes) ∧
    (review check_e4717c4274ad_3 e = .conflict ↔ eligible check_e4717c4274ad_3 e ∧
      e.confirms check_e4717c4274ad_3.conduct = .yes ∧ e.refutes check_e4717c4274ad_3.conduct = .yes) :=
  outcomes check_e4717c4274ad_3 e
example : tests check_e4717c4274ad_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eefd192ecf
原文节选
第二十三条（节选）　企业、事业单位以及其他组织所属的分公司、分厂、车间以及分支机构，应当通过职工代表大会或者其他形式实行民主管理。
应为事项正反记录核对
-/
def check_e4717c4274ad_23 : Rule :=
  ⟨"企业、事业单位以及其他组织所属的分公司、分厂、车间以及分支机构，", .duty, "通过职工代表大会或者其他形式实行民主管理"⟩
theorem rule_e4717c4274ad_23 (e : Evidence) :
    (review check_e4717c4274ad_23 e = present check_e4717c4274ad_23.mode ↔ eligible check_e4717c4274ad_23 e ∧
      e.confirms check_e4717c4274ad_23.conduct = .yes ∧ e.refutes check_e4717c4274ad_23.conduct = .no) ∧
    (review check_e4717c4274ad_23 e = absent check_e4717c4274ad_23.mode ↔ eligible check_e4717c4274ad_23 e ∧
      e.confirms check_e4717c4274ad_23.conduct = .no ∧ e.refutes check_e4717c4274ad_23.conduct = .yes) ∧
    (review check_e4717c4274ad_23 e = .conflict ↔ eligible check_e4717c4274ad_23 e ∧
      e.confirms check_e4717c4274ad_23.conduct = .yes ∧ e.refutes check_e4717c4274ad_23.conduct = .yes) :=
  outcomes check_e4717c4274ad_23 e
example : tests check_e4717c4274ad_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第二十八条（节选）　行政执法监督应当加强与政府督查、行政复议等的协调衔接，建立健全工作沟通和信息共享机制，提高监督质效，形成监督合力。
应为事项正反记录核对
-/
def check_a6f93a69e05a_28 : Rule :=
  ⟨"行政执法监督", .duty, "加强与政府督查、行政复议等的协调衔接，建立健全工作沟通和信息共享机制，提高监督质效，形成监督合力"⟩
theorem rule_a6f93a69e05a_28 (e : Evidence) :
    (review check_a6f93a69e05a_28 e = present check_a6f93a69e05a_28.mode ↔ eligible check_a6f93a69e05a_28 e ∧
      e.confirms check_a6f93a69e05a_28.conduct = .yes ∧ e.refutes check_a6f93a69e05a_28.conduct = .no) ∧
    (review check_a6f93a69e05a_28 e = absent check_a6f93a69e05a_28.mode ↔ eligible check_a6f93a69e05a_28 e ∧
      e.confirms check_a6f93a69e05a_28.conduct = .no ∧ e.refutes check_a6f93a69e05a_28.conduct = .yes) ∧
    (review check_a6f93a69e05a_28 e = .conflict ↔ eligible check_a6f93a69e05a_28 e ∧
      e.confirms check_a6f93a69e05a_28.conduct = .yes ∧ e.refutes check_a6f93a69e05a_28.conduct = .yes) :=
  outcomes check_a6f93a69e05a_28 e
example : tests check_a6f93a69e05a_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第二十一条（节选）　现场计量交易时，经营者应当明示计量操作过程和计量器具显示的量值。
应为事项正反记录核对
-/
def check_43fb2cfbb66b_21 : Rule :=
  ⟨"现场计量交易时，经营者", .duty, "明示计量操作过程和计量器具显示的量值"⟩
theorem rule_43fb2cfbb66b_21 (e : Evidence) :
    (review check_43fb2cfbb66b_21 e = present check_43fb2cfbb66b_21.mode ↔ eligible check_43fb2cfbb66b_21 e ∧
      e.confirms check_43fb2cfbb66b_21.conduct = .yes ∧ e.refutes check_43fb2cfbb66b_21.conduct = .no) ∧
    (review check_43fb2cfbb66b_21 e = absent check_43fb2cfbb66b_21.mode ↔ eligible check_43fb2cfbb66b_21 e ∧
      e.confirms check_43fb2cfbb66b_21.conduct = .no ∧ e.refutes check_43fb2cfbb66b_21.conduct = .yes) ∧
    (review check_43fb2cfbb66b_21 e = .conflict ↔ eligible check_43fb2cfbb66b_21 e ∧
      e.confirms check_43fb2cfbb66b_21.conduct = .yes ∧ e.refutes check_43fb2cfbb66b_21.conduct = .yes) :=
  outcomes check_43fb2cfbb66b_21 e
example : tests check_43fb2cfbb66b_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d3c4a30b0e
原文节选
第二十六条（节选）　市场监督执法人员应当秉公执法、文明执法。
应为事项正反记录核对
-/
def check_43fb2cfbb66b_26 : Rule :=
  ⟨"市场监督执法人员", .duty, "秉公执法、文明执法"⟩
theorem rule_43fb2cfbb66b_26 (e : Evidence) :
    (review check_43fb2cfbb66b_26 e = present check_43fb2cfbb66b_26.mode ↔ eligible check_43fb2cfbb66b_26 e ∧
      e.confirms check_43fb2cfbb66b_26.conduct = .yes ∧ e.refutes check_43fb2cfbb66b_26.conduct = .no) ∧
    (review check_43fb2cfbb66b_26 e = absent check_43fb2cfbb66b_26.mode ↔ eligible check_43fb2cfbb66b_26 e ∧
      e.confirms check_43fb2cfbb66b_26.conduct = .no ∧ e.refutes check_43fb2cfbb66b_26.conduct = .yes) ∧
    (review check_43fb2cfbb66b_26 e = .conflict ↔ eligible check_43fb2cfbb66b_26 e ∧
      e.confirms check_43fb2cfbb66b_26.conduct = .yes ∧ e.refutes check_43fb2cfbb66b_26.conduct = .yes) :=
  outcomes check_43fb2cfbb66b_26 e
example : tests check_43fb2cfbb66b_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第十八条（节选）　交通运输、民政等部门应当为捐献遗体接运、存放、火化和骨灰寄存等提供便利。
应为事项正反记录核对
-/
def check_81daaf1c6ef2_18 : Rule :=
  ⟨"交通运输、民政等部门", .duty, "为捐献遗体接运、存放、火化和骨灰寄存等提供便利"⟩
theorem rule_81daaf1c6ef2_18 (e : Evidence) :
    (review check_81daaf1c6ef2_18 e = present check_81daaf1c6ef2_18.mode ↔ eligible check_81daaf1c6ef2_18 e ∧
      e.confirms check_81daaf1c6ef2_18.conduct = .yes ∧ e.refutes check_81daaf1c6ef2_18.conduct = .no) ∧
    (review check_81daaf1c6ef2_18 e = absent check_81daaf1c6ef2_18.mode ↔ eligible check_81daaf1c6ef2_18 e ∧
      e.confirms check_81daaf1c6ef2_18.conduct = .no ∧ e.refutes check_81daaf1c6ef2_18.conduct = .yes) ∧
    (review check_81daaf1c6ef2_18 e = .conflict ↔ eligible check_81daaf1c6ef2_18 e ∧
      e.confirms check_81daaf1c6ef2_18.conduct = .yes ∧ e.refutes check_81daaf1c6ef2_18.conduct = .yes) :=
  outcomes check_81daaf1c6ef2_18 e
example : tests check_81daaf1c6ef2_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第十三条（节选）　船舶污染防治主管部门接到报告后，应当依法调查处理。
应为事项正反记录核对
-/
def check_9105903affcf_13 : Rule :=
  ⟨"船舶污染防治主管部门接到报告后，", .duty, "依法调查处理"⟩
theorem rule_9105903affcf_13 (e : Evidence) :
    (review check_9105903affcf_13 e = present check_9105903affcf_13.mode ↔ eligible check_9105903affcf_13 e ∧
      e.confirms check_9105903affcf_13.conduct = .yes ∧ e.refutes check_9105903affcf_13.conduct = .no) ∧
    (review check_9105903affcf_13 e = absent check_9105903affcf_13.mode ↔ eligible check_9105903affcf_13 e ∧
      e.confirms check_9105903affcf_13.conduct = .no ∧ e.refutes check_9105903affcf_13.conduct = .yes) ∧
    (review check_9105903affcf_13 e = .conflict ↔ eligible check_9105903affcf_13 e ∧
      e.confirms check_9105903affcf_13.conduct = .yes ∧ e.refutes check_9105903affcf_13.conduct = .yes) :=
  outcomes check_9105903affcf_13 e
example : tests check_9105903affcf_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
原文节选
第十二条（节选）　设区的市人民政府生态环境主管部门或者其派出机构应当逐步通过电子标签、电子围栏、远程排放管理系统等对非道路移动机械的大气污染物排放状况进行监督管理。
应为事项正反记录核对
-/
def check_272ee52d9bcb_12 : Rule :=
  ⟨"设区的市人民政府生态环境主管部门或者其派出机构", .duty, "逐步通过电子标签、电子围栏、远程排放管理系统等对非道路移动机械的大气污染物排放状况进行监督管理"⟩
theorem rule_272ee52d9bcb_12 (e : Evidence) :
    (review check_272ee52d9bcb_12 e = present check_272ee52d9bcb_12.mode ↔ eligible check_272ee52d9bcb_12 e ∧
      e.confirms check_272ee52d9bcb_12.conduct = .yes ∧ e.refutes check_272ee52d9bcb_12.conduct = .no) ∧
    (review check_272ee52d9bcb_12 e = absent check_272ee52d9bcb_12.mode ↔ eligible check_272ee52d9bcb_12 e ∧
      e.confirms check_272ee52d9bcb_12.conduct = .no ∧ e.refutes check_272ee52d9bcb_12.conduct = .yes) ∧
    (review check_272ee52d9bcb_12 e = .conflict ↔ eligible check_272ee52d9bcb_12 e ∧
      e.confirms check_272ee52d9bcb_12.conduct = .yes ∧ e.refutes check_272ee52d9bcb_12.conduct = .yes) :=
  outcomes check_272ee52d9bcb_12 e
example : tests check_272ee52d9bcb_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第五十四条（节选）　县级以上人民代表大会常务委员会认为必要时，可以对审计工作报告、整改情况报告作出决议。
可选事项正反记录核对
-/
def check_3bed69c150c6_54 : Rule :=
  ⟨"县级以上人民代表大会常务委员会认为必要时，", .choice, "对审计工作报告、整改情况报告作出决议"⟩
theorem rule_3bed69c150c6_54 (e : Evidence) :
    (review check_3bed69c150c6_54 e = present check_3bed69c150c6_54.mode ↔ eligible check_3bed69c150c6_54 e ∧
      e.confirms check_3bed69c150c6_54.conduct = .yes ∧ e.refutes check_3bed69c150c6_54.conduct = .no) ∧
    (review check_3bed69c150c6_54 e = absent check_3bed69c150c6_54.mode ↔ eligible check_3bed69c150c6_54 e ∧
      e.confirms check_3bed69c150c6_54.conduct = .no ∧ e.refutes check_3bed69c150c6_54.conduct = .yes) ∧
    (review check_3bed69c150c6_54 e = .conflict ↔ eligible check_3bed69c150c6_54 e ∧
      e.confirms check_3bed69c150c6_54.conduct = .yes ∧ e.refutes check_3bed69c150c6_54.conduct = .yes) :=
  outcomes check_3bed69c150c6_54 e
example : tests check_3bed69c150c6_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第十二条（节选）　食品小作坊、小餐饮、小食杂店和食品小摊贩从业人员生产经营食品时，应当保持个人卫生，穿戴清洁的工作衣、帽。
应为事项正反记录核对
-/
def check_b335a1bc4d0c_12 : Rule :=
  ⟨"食品小作坊、小餐饮、小食杂店和食品小摊贩从业人员生产经营食品时，", .duty, "保持个人卫生，穿戴清洁的工作衣、帽"⟩
theorem rule_b335a1bc4d0c_12 (e : Evidence) :
    (review check_b335a1bc4d0c_12 e = present check_b335a1bc4d0c_12.mode ↔ eligible check_b335a1bc4d0c_12 e ∧
      e.confirms check_b335a1bc4d0c_12.conduct = .yes ∧ e.refutes check_b335a1bc4d0c_12.conduct = .no) ∧
    (review check_b335a1bc4d0c_12 e = absent check_b335a1bc4d0c_12.mode ↔ eligible check_b335a1bc4d0c_12 e ∧
      e.confirms check_b335a1bc4d0c_12.conduct = .no ∧ e.refutes check_b335a1bc4d0c_12.conduct = .yes) ∧
    (review check_b335a1bc4d0c_12 e = .conflict ↔ eligible check_b335a1bc4d0c_12 e ∧
      e.confirms check_b335a1bc4d0c_12.conduct = .yes ∧ e.refutes check_b335a1bc4d0c_12.conduct = .yes) :=
  outcomes check_b335a1bc4d0c_12 e
example : tests check_b335a1bc4d0c_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第三十四条（节选）　在高效集约发展区内进行城市建设和改造，县级以上人民政府应当保护和规划各类重要生态用地，保护江河洪水调蓄区、湿地保护区、自然保护区、风景名胜区、森林公园、湿地公园等区域内的自然生态系统，做到生态保护与经济建设相结合，防止生态环境的破坏和生态功能的退化。
应为事项正反记录核对
-/
def check_ec50cc93b5b7_34 : Rule :=
  ⟨"在高效集约发展区内进行城市建设和改造，县级以上人民政府", .duty, "保护和规划各类重要生态用地，保护江河洪水调蓄区、湿地保护区、自然保护区、风景名胜区、森林公园、湿地公园等区域内的自然生态系统，做到生态保护与经济建设相结合，防止生态环境的破坏和生态功能的退化"⟩
theorem rule_ec50cc93b5b7_34 (e : Evidence) :
    (review check_ec50cc93b5b7_34 e = present check_ec50cc93b5b7_34.mode ↔ eligible check_ec50cc93b5b7_34 e ∧
      e.confirms check_ec50cc93b5b7_34.conduct = .yes ∧ e.refutes check_ec50cc93b5b7_34.conduct = .no) ∧
    (review check_ec50cc93b5b7_34 e = absent check_ec50cc93b5b7_34.mode ↔ eligible check_ec50cc93b5b7_34 e ∧
      e.confirms check_ec50cc93b5b7_34.conduct = .no ∧ e.refutes check_ec50cc93b5b7_34.conduct = .yes) ∧
    (review check_ec50cc93b5b7_34 e = .conflict ↔ eligible check_ec50cc93b5b7_34 e ∧
      e.confirms check_ec50cc93b5b7_34.conduct = .yes ∧ e.refutes check_ec50cc93b5b7_34.conduct = .yes) :=
  outcomes check_ec50cc93b5b7_34 e
example : tests check_ec50cc93b5b7_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
