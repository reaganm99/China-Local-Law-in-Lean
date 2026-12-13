import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《贵州省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300efff5468db
原文节选
第三十四条（节选）　从事专利服务的机构及其执业人员，应当依照有关法律、行政法规取得执业资质或者资格，依法办理登记注册手续。
应为事项正反记录核对
-/
def check_51601a62dbff_34 : Rule :=
  ⟨"从事专利服务的机构及其执业人员，", .duty, "依照有关法律、行政法规取得执业资质或者资格，依法办理登记注册手续"⟩
theorem rule_51601a62dbff_34 (e : Evidence) :
    (review check_51601a62dbff_34 e = present check_51601a62dbff_34.mode ↔ eligible check_51601a62dbff_34 e ∧
      e.confirms check_51601a62dbff_34.conduct = .yes ∧ e.refutes check_51601a62dbff_34.conduct = .no) ∧
    (review check_51601a62dbff_34 e = absent check_51601a62dbff_34.mode ↔ eligible check_51601a62dbff_34 e ∧
      e.confirms check_51601a62dbff_34.conduct = .no ∧ e.refutes check_51601a62dbff_34.conduct = .yes) ∧
    (review check_51601a62dbff_34 e = .conflict ↔ eligible check_51601a62dbff_34 e ∧
      e.confirms check_51601a62dbff_34.conduct = .yes ∧ e.refutes check_51601a62dbff_34.conduct = .yes) :=
  outcomes check_51601a62dbff_34 e
example : tests check_51601a62dbff_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11d43b36022b
原文节选
第七条（节选）　中小企业应当规范会计核算，加强财务管理，区分企业法人财产与股东个人财产。
应为事项正反记录核对
-/
def check_65b7053ef4fc_7 : Rule :=
  ⟨"中小企业", .duty, "规范会计核算，加强财务管理，区分企业法人财产与股东个人财产"⟩
theorem rule_65b7053ef4fc_7 (e : Evidence) :
    (review check_65b7053ef4fc_7 e = present check_65b7053ef4fc_7.mode ↔ eligible check_65b7053ef4fc_7 e ∧
      e.confirms check_65b7053ef4fc_7.conduct = .yes ∧ e.refutes check_65b7053ef4fc_7.conduct = .no) ∧
    (review check_65b7053ef4fc_7 e = absent check_65b7053ef4fc_7.mode ↔ eligible check_65b7053ef4fc_7 e ∧
      e.confirms check_65b7053ef4fc_7.conduct = .no ∧ e.refutes check_65b7053ef4fc_7.conduct = .yes) ∧
    (review check_65b7053ef4fc_7 e = .conflict ↔ eligible check_65b7053ef4fc_7 e ∧
      e.confirms check_65b7053ef4fc_7.conduct = .yes ∧ e.refutes check_65b7053ef4fc_7.conduct = .yes) :=
  outcomes check_65b7053ef4fc_7 e
example : tests check_65b7053ef4fc_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5573c062d
原文节选
第九条（节选）　中小学校应当结合实践活动课程，进行义务植树教育。
应为事项正反记录核对
-/
def check_2893ef6bba5b_9 : Rule :=
  ⟨"中小学校", .duty, "结合实践活动课程，进行义务植树教育"⟩
theorem rule_2893ef6bba5b_9 (e : Evidence) :
    (review check_2893ef6bba5b_9 e = present check_2893ef6bba5b_9.mode ↔ eligible check_2893ef6bba5b_9 e ∧
      e.confirms check_2893ef6bba5b_9.conduct = .yes ∧ e.refutes check_2893ef6bba5b_9.conduct = .no) ∧
    (review check_2893ef6bba5b_9 e = absent check_2893ef6bba5b_9.mode ↔ eligible check_2893ef6bba5b_9 e ∧
      e.confirms check_2893ef6bba5b_9.conduct = .no ∧ e.refutes check_2893ef6bba5b_9.conduct = .yes) ∧
    (review check_2893ef6bba5b_9 e = .conflict ↔ eligible check_2893ef6bba5b_9 e ∧
      e.confirms check_2893ef6bba5b_9.conduct = .yes ∧ e.refutes check_2893ef6bba5b_9.conduct = .yes) :=
  outcomes check_2893ef6bba5b_9 e
example : tests check_2893ef6bba5b_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第六十五条（节选）　乌江流域县级以上人民政府依法对乌江流域不可移动的文物实施原址保护，任何单位和个人不得破坏和擅自拆除、迁移或者改变其风貌。
禁止事项正反记录核对
-/
def check_560d0390d2af_65 : Rule :=
  ⟨"乌江流域县级以上人民政府依法对乌江流域不可移动的文物实施原址保护，任何单位和个人", .ban, "破坏和擅自拆除、迁移或者改变其风貌"⟩
theorem rule_560d0390d2af_65 (e : Evidence) :
    (review check_560d0390d2af_65 e = present check_560d0390d2af_65.mode ↔ eligible check_560d0390d2af_65 e ∧
      e.confirms check_560d0390d2af_65.conduct = .yes ∧ e.refutes check_560d0390d2af_65.conduct = .no) ∧
    (review check_560d0390d2af_65 e = absent check_560d0390d2af_65.mode ↔ eligible check_560d0390d2af_65 e ∧
      e.confirms check_560d0390d2af_65.conduct = .no ∧ e.refutes check_560d0390d2af_65.conduct = .yes) ∧
    (review check_560d0390d2af_65 e = .conflict ↔ eligible check_560d0390d2af_65 e ∧
      e.confirms check_560d0390d2af_65.conduct = .yes ∧ e.refutes check_560d0390d2af_65.conduct = .yes) :=
  outcomes check_560d0390d2af_65 e
example : tests check_560d0390d2af_65 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第二十五条（节选）　乡、民族乡、镇人民代表大会代表应当参加由主席团组织的专题调研、集中视察、执法检查和其他活动。
应为事项正反记录核对
-/
def check_4e7888ee4e7a_25 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表", .duty, "参加由主席团组织的专题调研、集中视察、执法检查和其他活动"⟩
theorem rule_4e7888ee4e7a_25 (e : Evidence) :
    (review check_4e7888ee4e7a_25 e = present check_4e7888ee4e7a_25.mode ↔ eligible check_4e7888ee4e7a_25 e ∧
      e.confirms check_4e7888ee4e7a_25.conduct = .yes ∧ e.refutes check_4e7888ee4e7a_25.conduct = .no) ∧
    (review check_4e7888ee4e7a_25 e = absent check_4e7888ee4e7a_25.mode ↔ eligible check_4e7888ee4e7a_25 e ∧
      e.confirms check_4e7888ee4e7a_25.conduct = .no ∧ e.refutes check_4e7888ee4e7a_25.conduct = .yes) ∧
    (review check_4e7888ee4e7a_25 e = .conflict ↔ eligible check_4e7888ee4e7a_25 e ∧
      e.confirms check_4e7888ee4e7a_25.conduct = .yes ∧ e.refutes check_4e7888ee4e7a_25.conduct = .yes) :=
  outcomes check_4e7888ee4e7a_25 e
example : tests check_4e7888ee4e7a_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第九条（节选）　在高速公路建设中，建设单位应当将标准化要求列入招标文件和合同条款，建立标准化工作责任制，制定项目标准化工作方案，接受省人民政府交通运输主管部门的达标检查。
应为事项正反记录核对
-/
def check_847767d81c15_9 : Rule :=
  ⟨"在高速公路建设中，建设单位", .duty, "将标准化要求列入招标文件和合同条款，建立标准化工作责任制，制定项目标准化工作方案，接受省人民政府交通运输主管部门的达标检查"⟩
theorem rule_847767d81c15_9 (e : Evidence) :
    (review check_847767d81c15_9 e = present check_847767d81c15_9.mode ↔ eligible check_847767d81c15_9 e ∧
      e.confirms check_847767d81c15_9.conduct = .yes ∧ e.refutes check_847767d81c15_9.conduct = .no) ∧
    (review check_847767d81c15_9 e = absent check_847767d81c15_9.mode ↔ eligible check_847767d81c15_9 e ∧
      e.confirms check_847767d81c15_9.conduct = .no ∧ e.refutes check_847767d81c15_9.conduct = .yes) ∧
    (review check_847767d81c15_9 e = .conflict ↔ eligible check_847767d81c15_9 e ∧
      e.confirms check_847767d81c15_9.conduct = .yes ∧ e.refutes check_847767d81c15_9.conduct = .yes) :=
  outcomes check_847767d81c15_9 e
example : tests check_847767d81c15_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d018134719
原文节选
第二十四条（节选）　用人单位招聘涉及公共安全、人身健康、生命财产安全等特殊工作的人员，应当从持有相应资格证书的人员中聘用。
应为事项正反记录核对
-/
def check_2b19ec6605ac_24 : Rule :=
  ⟨"用人单位招聘涉及公共安全、人身健康、生命财产安全等特殊工作的人员，", .duty, "从持有相应资格证书的人员中聘用"⟩
theorem rule_2b19ec6605ac_24 (e : Evidence) :
    (review check_2b19ec6605ac_24 e = present check_2b19ec6605ac_24.mode ↔ eligible check_2b19ec6605ac_24 e ∧
      e.confirms check_2b19ec6605ac_24.conduct = .yes ∧ e.refutes check_2b19ec6605ac_24.conduct = .no) ∧
    (review check_2b19ec6605ac_24 e = absent check_2b19ec6605ac_24.mode ↔ eligible check_2b19ec6605ac_24 e ∧
      e.confirms check_2b19ec6605ac_24.conduct = .no ∧ e.refutes check_2b19ec6605ac_24.conduct = .yes) ∧
    (review check_2b19ec6605ac_24 e = .conflict ↔ eligible check_2b19ec6605ac_24 e ∧
      e.confirms check_2b19ec6605ac_24.conduct = .yes ∧ e.refutes check_2b19ec6605ac_24.conduct = .yes) :=
  outcomes check_2b19ec6605ac_24 e
example : tests check_2b19ec6605ac_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第三十七条（节选）　质询案以书面形式答复的，应当由受质询机关负责人签署，并由主任会议决定印发常务委员会会议或者提质询案的常务委员会组成人员。
应为事项正反记录核对
-/
def check_8e9648ee3ad4_37 : Rule :=
  ⟨"质询案以书面形式答复的，", .duty, "由受质询机关负责人签署，并由主任会议决定印发常务委员会会议或者提质询案的常务委员会组成人员"⟩
theorem rule_8e9648ee3ad4_37 (e : Evidence) :
    (review check_8e9648ee3ad4_37 e = present check_8e9648ee3ad4_37.mode ↔ eligible check_8e9648ee3ad4_37 e ∧
      e.confirms check_8e9648ee3ad4_37.conduct = .yes ∧ e.refutes check_8e9648ee3ad4_37.conduct = .no) ∧
    (review check_8e9648ee3ad4_37 e = absent check_8e9648ee3ad4_37.mode ↔ eligible check_8e9648ee3ad4_37 e ∧
      e.confirms check_8e9648ee3ad4_37.conduct = .no ∧ e.refutes check_8e9648ee3ad4_37.conduct = .yes) ∧
    (review check_8e9648ee3ad4_37 e = .conflict ↔ eligible check_8e9648ee3ad4_37 e ∧
      e.confirms check_8e9648ee3ad4_37.conduct = .yes ∧ e.refutes check_8e9648ee3ad4_37.conduct = .yes) :=
  outcomes check_8e9648ee3ad4_37 e
example : tests check_8e9648ee3ad4_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第十五条（节选）　企业确因工作需要变更职工方协商代表工作岗位的，应当事先征求企业工会或者上级工会的意见，并征得本人同意。
应为事项正反记录核对
-/
def check_4b1ba96c0783_15 : Rule :=
  ⟨"企业确因工作需要变更职工方协商代表工作岗位的，", .duty, "事先征求企业工会或者上级工会的意见，并征得本人同意"⟩
theorem rule_4b1ba96c0783_15 (e : Evidence) :
    (review check_4b1ba96c0783_15 e = present check_4b1ba96c0783_15.mode ↔ eligible check_4b1ba96c0783_15 e ∧
      e.confirms check_4b1ba96c0783_15.conduct = .yes ∧ e.refutes check_4b1ba96c0783_15.conduct = .no) ∧
    (review check_4b1ba96c0783_15 e = absent check_4b1ba96c0783_15.mode ↔ eligible check_4b1ba96c0783_15 e ∧
      e.confirms check_4b1ba96c0783_15.conduct = .no ∧ e.refutes check_4b1ba96c0783_15.conduct = .yes) ∧
    (review check_4b1ba96c0783_15 e = .conflict ↔ eligible check_4b1ba96c0783_15 e ∧
      e.confirms check_4b1ba96c0783_15.conduct = .yes ∧ e.refutes check_4b1ba96c0783_15.conduct = .yes) :=
  outcomes check_4b1ba96c0783_15 e
example : tests check_4b1ba96c0783_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第二十四条（节选）　实行企业事务公开应当保守国家秘密和商业秘密。
应为事项正反记录核对
-/
def check_4217b32fbe9f_24 : Rule :=
  ⟨"实行企业事务公开", .duty, "保守国家秘密和商业秘密"⟩
theorem rule_4217b32fbe9f_24 (e : Evidence) :
    (review check_4217b32fbe9f_24 e = present check_4217b32fbe9f_24.mode ↔ eligible check_4217b32fbe9f_24 e ∧
      e.confirms check_4217b32fbe9f_24.conduct = .yes ∧ e.refutes check_4217b32fbe9f_24.conduct = .no) ∧
    (review check_4217b32fbe9f_24 e = absent check_4217b32fbe9f_24.mode ↔ eligible check_4217b32fbe9f_24 e ∧
      e.confirms check_4217b32fbe9f_24.conduct = .no ∧ e.refutes check_4217b32fbe9f_24.conduct = .yes) ∧
    (review check_4217b32fbe9f_24 e = .conflict ↔ eligible check_4217b32fbe9f_24 e ∧
      e.confirms check_4217b32fbe9f_24.conduct = .yes ∧ e.refutes check_4217b32fbe9f_24.conduct = .yes) :=
  outcomes check_4217b32fbe9f_24 e
example : tests check_4217b32fbe9f_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第二十四条（节选）　发展改革、财政、税务等有关部门应当及时公布惠企政策清单，做好政策宣传和辅导，主动精准向市场主体推送惠企政策，及时研究解决政策落实中的具体问题，确保政策全面、及时惠及各类市场主体。
应为事项正反记录核对
-/
def check_dfdc5c01499e_24 : Rule :=
  ⟨"发展改革、财政、税务等有关部门", .duty, "及时公布惠企政策清单，做好政策宣传和辅导，主动精准向市场主体推送惠企政策，及时研究解决政策落实中的具体问题，确保政策全面、及时惠及各类市场主体"⟩
theorem rule_dfdc5c01499e_24 (e : Evidence) :
    (review check_dfdc5c01499e_24 e = present check_dfdc5c01499e_24.mode ↔ eligible check_dfdc5c01499e_24 e ∧
      e.confirms check_dfdc5c01499e_24.conduct = .yes ∧ e.refutes check_dfdc5c01499e_24.conduct = .no) ∧
    (review check_dfdc5c01499e_24 e = absent check_dfdc5c01499e_24.mode ↔ eligible check_dfdc5c01499e_24 e ∧
      e.confirms check_dfdc5c01499e_24.conduct = .no ∧ e.refutes check_dfdc5c01499e_24.conduct = .yes) ∧
    (review check_dfdc5c01499e_24 e = .conflict ↔ eligible check_dfdc5c01499e_24 e ∧
      e.confirms check_dfdc5c01499e_24.conduct = .yes ∧ e.refutes check_dfdc5c01499e_24.conduct = .yes) :=
  outcomes check_dfdc5c01499e_24 e
example : tests check_dfdc5c01499e_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第十八条（节选）　传统村落保护和发展项目应当依照传统村落保护和发展规划开展工程设计，按照相关法律、法规的规定实施，严格执行项目投资预算和决算管理。
应为事项正反记录核对
-/
def check_bc7c48a1e45f_18 : Rule :=
  ⟨"传统村落保护和发展项目", .duty, "依照传统村落保护和发展规划开展工程设计，按照相关法律、法规的规定实施，严格执行项目投资预算和决算管理"⟩
theorem rule_bc7c48a1e45f_18 (e : Evidence) :
    (review check_bc7c48a1e45f_18 e = present check_bc7c48a1e45f_18.mode ↔ eligible check_bc7c48a1e45f_18 e ∧
      e.confirms check_bc7c48a1e45f_18.conduct = .yes ∧ e.refutes check_bc7c48a1e45f_18.conduct = .no) ∧
    (review check_bc7c48a1e45f_18 e = absent check_bc7c48a1e45f_18.mode ↔ eligible check_bc7c48a1e45f_18 e ∧
      e.confirms check_bc7c48a1e45f_18.conduct = .no ∧ e.refutes check_bc7c48a1e45f_18.conduct = .yes) ∧
    (review check_bc7c48a1e45f_18 e = .conflict ↔ eligible check_bc7c48a1e45f_18 e ∧
      e.confirms check_bc7c48a1e45f_18.conduct = .yes ∧ e.refutes check_bc7c48a1e45f_18.conduct = .yes) :=
  outcomes check_bc7c48a1e45f_18 e
example : tests check_bc7c48a1e45f_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第四十二条（节选）　政府资金扶持的产业发展项目应当向传统村落倾斜。
应为事项正反记录核对
-/
def check_bc7c48a1e45f_42 : Rule :=
  ⟨"政府资金扶持的产业发展项目", .duty, "向传统村落倾斜"⟩
theorem rule_bc7c48a1e45f_42 (e : Evidence) :
    (review check_bc7c48a1e45f_42 e = present check_bc7c48a1e45f_42.mode ↔ eligible check_bc7c48a1e45f_42 e ∧
      e.confirms check_bc7c48a1e45f_42.conduct = .yes ∧ e.refutes check_bc7c48a1e45f_42.conduct = .no) ∧
    (review check_bc7c48a1e45f_42 e = absent check_bc7c48a1e45f_42.mode ↔ eligible check_bc7c48a1e45f_42 e ∧
      e.confirms check_bc7c48a1e45f_42.conduct = .no ∧ e.refutes check_bc7c48a1e45f_42.conduct = .yes) ∧
    (review check_bc7c48a1e45f_42 e = .conflict ↔ eligible check_bc7c48a1e45f_42 e ∧
      e.confirms check_bc7c48a1e45f_42.conduct = .yes ∧ e.refutes check_bc7c48a1e45f_42.conduct = .yes) :=
  outcomes check_bc7c48a1e45f_42 e
example : tests check_bc7c48a1e45f_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第十四条（节选）　取得省外保健用品产品批件或者卫生许可证的企业，可以在本省行政区域内从事保健用品生产或者销售。
可选事项正反记录核对
-/
def check_a61d605622df_14 : Rule :=
  ⟨"取得省外保健用品产品批件或者卫生许可证的企业，", .choice, "在本省行政区域内从事保健用品生产或者销售"⟩
theorem rule_a61d605622df_14 (e : Evidence) :
    (review check_a61d605622df_14 e = present check_a61d605622df_14.mode ↔ eligible check_a61d605622df_14 e ∧
      e.confirms check_a61d605622df_14.conduct = .yes ∧ e.refutes check_a61d605622df_14.conduct = .no) ∧
    (review check_a61d605622df_14 e = absent check_a61d605622df_14.mode ↔ eligible check_a61d605622df_14 e ∧
      e.confirms check_a61d605622df_14.conduct = .no ∧ e.refutes check_a61d605622df_14.conduct = .yes) ∧
    (review check_a61d605622df_14 e = .conflict ↔ eligible check_a61d605622df_14 e ∧
      e.confirms check_a61d605622df_14.conduct = .yes ∧ e.refutes check_a61d605622df_14.conduct = .yes) :=
  outcomes check_a61d605622df_14 e
example : tests check_a61d605622df_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第十五条（节选）　地下通信管道、配线管网、通信机房、广电分前端机房、电梯轿厢通信配套设施、屋面信息基础设施等公共信息基础设施应当由建设单位按照有关设计建设标准和规范，随项目主体工程同步规划、同步设计、同步施工、同步验收。
应为事项正反记录核对
-/
def check_ab2b47c563df_15 : Rule :=
  ⟨"地下通信管道、配线管网、通信机房、广电分前端机房、电梯轿厢通信配套设施、屋面信息基础设施等公共信息基础设施", .duty, "由建设单位按照有关设计建设标准和规范，随项目主体工程同步规划、同步设计、同步施工、同步验收"⟩
theorem rule_ab2b47c563df_15 (e : Evidence) :
    (review check_ab2b47c563df_15 e = present check_ab2b47c563df_15.mode ↔ eligible check_ab2b47c563df_15 e ∧
      e.confirms check_ab2b47c563df_15.conduct = .yes ∧ e.refutes check_ab2b47c563df_15.conduct = .no) ∧
    (review check_ab2b47c563df_15 e = absent check_ab2b47c563df_15.mode ↔ eligible check_ab2b47c563df_15 e ∧
      e.confirms check_ab2b47c563df_15.conduct = .no ∧ e.refutes check_ab2b47c563df_15.conduct = .yes) ∧
    (review check_ab2b47c563df_15 e = .conflict ↔ eligible check_ab2b47c563df_15 e ∧
      e.confirms check_ab2b47c563df_15.conduct = .yes ∧ e.refutes check_ab2b47c563df_15.conduct = .yes) :=
  outcomes check_ab2b47c563df_15 e
example : tests check_ab2b47c563df_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省信息基础设施条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862ef624fb2471
原文节选
第二十九条（节选）　省人民政府大数据主管部门、省通信主管部门应当会同有关部门为500米口径球面射电望远镜等重大科技基础设施发展应用提供数据存储、算力服务保障。
应为事项正反记录核对
-/
def check_ab2b47c563df_29 : Rule :=
  ⟨"省人民政府大数据主管部门、省通信主管部门", .duty, "会同有关部门为500米口径球面射电望远镜等重大科技基础设施发展应用提供数据存储、算力服务保障"⟩
theorem rule_ab2b47c563df_29 (e : Evidence) :
    (review check_ab2b47c563df_29 e = present check_ab2b47c563df_29.mode ↔ eligible check_ab2b47c563df_29 e ∧
      e.confirms check_ab2b47c563df_29.conduct = .yes ∧ e.refutes check_ab2b47c563df_29.conduct = .no) ∧
    (review check_ab2b47c563df_29 e = absent check_ab2b47c563df_29.mode ↔ eligible check_ab2b47c563df_29 e ∧
      e.confirms check_ab2b47c563df_29.conduct = .no ∧ e.refutes check_ab2b47c563df_29.conduct = .yes) ∧
    (review check_ab2b47c563df_29 e = .conflict ↔ eligible check_ab2b47c563df_29 e ∧
      e.confirms check_ab2b47c563df_29.conduct = .yes ∧ e.refutes check_ab2b47c563df_29.conduct = .yes) :=
  outcomes check_ab2b47c563df_29 e
example : tests check_ab2b47c563df_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第二十条（节选）　市、州和县级政府应当及时足额拨付由其分担的公路养护资金。
应为事项正反记录核对
-/
def check_fe13ece2359a_20 : Rule :=
  ⟨"市、州和县级政府", .duty, "及时足额拨付由其分担的公路养护资金"⟩
theorem rule_fe13ece2359a_20 (e : Evidence) :
    (review check_fe13ece2359a_20 e = present check_fe13ece2359a_20.mode ↔ eligible check_fe13ece2359a_20 e ∧
      e.confirms check_fe13ece2359a_20.conduct = .yes ∧ e.refutes check_fe13ece2359a_20.conduct = .no) ∧
    (review check_fe13ece2359a_20 e = absent check_fe13ece2359a_20.mode ↔ eligible check_fe13ece2359a_20 e ∧
      e.confirms check_fe13ece2359a_20.conduct = .no ∧ e.refutes check_fe13ece2359a_20.conduct = .yes) ∧
    (review check_fe13ece2359a_20 e = .conflict ↔ eligible check_fe13ece2359a_20 e ∧
      e.confirms check_fe13ece2359a_20.conduct = .yes ∧ e.refutes check_fe13ece2359a_20.conduct = .yes) :=
  outcomes check_fe13ece2359a_20 e
example : tests check_fe13ece2359a_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第二十五条（节选）　公路管理机构、公路经营者应当按照公路工程技术标准的要求，在公路用地范围内因地制宜地种植花草树木，绿化、美化公路。
应为事项正反记录核对
-/
def check_fe13ece2359a_25 : Rule :=
  ⟨"公路管理机构、公路经营者", .duty, "按照公路工程技术标准的要求，在公路用地范围内因地制宜地种植花草树木，绿化、美化公路"⟩
theorem rule_fe13ece2359a_25 (e : Evidence) :
    (review check_fe13ece2359a_25 e = present check_fe13ece2359a_25.mode ↔ eligible check_fe13ece2359a_25 e ∧
      e.confirms check_fe13ece2359a_25.conduct = .yes ∧ e.refutes check_fe13ece2359a_25.conduct = .no) ∧
    (review check_fe13ece2359a_25 e = absent check_fe13ece2359a_25.mode ↔ eligible check_fe13ece2359a_25 e ∧
      e.confirms check_fe13ece2359a_25.conduct = .no ∧ e.refutes check_fe13ece2359a_25.conduct = .yes) ∧
    (review check_fe13ece2359a_25 e = .conflict ↔ eligible check_fe13ece2359a_25 e ∧
      e.confirms check_fe13ece2359a_25.conduct = .yes ∧ e.refutes check_fe13ece2359a_25.conduct = .yes) :=
  outcomes check_fe13ece2359a_25 e
example : tests check_fe13ece2359a_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第二十七条（节选）　公路沿线所在地人民政府规划建设、国土资源等相关部门，不得批准在公路建筑控制区内修建或者扩建建筑物和地面构筑物。
禁止事项正反记录核对
-/
def check_fe13ece2359a_27 : Rule :=
  ⟨"公路沿线所在地人民政府规划建设、国土资源等相关部门，", .ban, "批准在公路建筑控制区内修建或者扩建建筑物和地面构筑物"⟩
theorem rule_fe13ece2359a_27 (e : Evidence) :
    (review check_fe13ece2359a_27 e = present check_fe13ece2359a_27.mode ↔ eligible check_fe13ece2359a_27 e ∧
      e.confirms check_fe13ece2359a_27.conduct = .yes ∧ e.refutes check_fe13ece2359a_27.conduct = .no) ∧
    (review check_fe13ece2359a_27 e = absent check_fe13ece2359a_27.mode ↔ eligible check_fe13ece2359a_27 e ∧
      e.confirms check_fe13ece2359a_27.conduct = .no ∧ e.refutes check_fe13ece2359a_27.conduct = .yes) ∧
    (review check_fe13ece2359a_27 e = .conflict ↔ eligible check_fe13ece2359a_27 e ∧
      e.confirms check_fe13ece2359a_27.conduct = .yes ∧ e.refutes check_fe13ece2359a_27.conduct = .yes) :=
  outcomes check_fe13ece2359a_27 e
example : tests check_fe13ece2359a_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第二十二条（节选）　华侨投资企业依法参加政府采购和政府组织的招投标，享有与其他企业同等待遇，任何组织和个人不得对其实行差别待遇或者歧视待遇。
禁止事项正反记录核对
-/
def check_4e438a91b81e_22 : Rule :=
  ⟨"华侨投资企业依法参加政府采购和政府组织的招投标，享有与其他企业同等待遇，任何组织和个人", .ban, "对其实行差别待遇或者歧视待遇"⟩
theorem rule_4e438a91b81e_22 (e : Evidence) :
    (review check_4e438a91b81e_22 e = present check_4e438a91b81e_22.mode ↔ eligible check_4e438a91b81e_22 e ∧
      e.confirms check_4e438a91b81e_22.conduct = .yes ∧ e.refutes check_4e438a91b81e_22.conduct = .no) ∧
    (review check_4e438a91b81e_22 e = absent check_4e438a91b81e_22.mode ↔ eligible check_4e438a91b81e_22 e ∧
      e.confirms check_4e438a91b81e_22.conduct = .no ∧ e.refutes check_4e438a91b81e_22.conduct = .yes) ∧
    (review check_4e438a91b81e_22 e = .conflict ↔ eligible check_4e438a91b81e_22 e ∧
      e.confirms check_4e438a91b81e_22.conduct = .yes ∧ e.refutes check_4e438a91b81e_22.conduct = .yes) :=
  outcomes check_4e438a91b81e_22 e
example : tests check_4e438a91b81e_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecab1297227d9
原文节选
第二十二条（节选）　司法鉴定机构可以根据鉴定业务需要聘用司法鉴定人助理。
可选事项正反记录核对
-/
def check_7c4598d5db53_22 : Rule :=
  ⟨"司法鉴定机构", .choice, "根据鉴定业务需要聘用司法鉴定人助理"⟩
theorem rule_7c4598d5db53_22 (e : Evidence) :
    (review check_7c4598d5db53_22 e = present check_7c4598d5db53_22.mode ↔ eligible check_7c4598d5db53_22 e ∧
      e.confirms check_7c4598d5db53_22.conduct = .yes ∧ e.refutes check_7c4598d5db53_22.conduct = .no) ∧
    (review check_7c4598d5db53_22 e = absent check_7c4598d5db53_22.mode ↔ eligible check_7c4598d5db53_22 e ∧
      e.confirms check_7c4598d5db53_22.conduct = .no ∧ e.refutes check_7c4598d5db53_22.conduct = .yes) ∧
    (review check_7c4598d5db53_22 e = .conflict ↔ eligible check_7c4598d5db53_22 e ∧
      e.confirms check_7c4598d5db53_22.conduct = .yes ∧ e.refutes check_7c4598d5db53_22.conduct = .yes) :=
  outcomes check_7c4598d5db53_22 e
example : tests check_7c4598d5db53_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第三十四条（节选）　选举委员会或者人民代表大会主席团应当向选民或者代表介绍代表候选人的情况。
应为事项正反记录核对
-/
def check_e5d95655f0a8_34 : Rule :=
  ⟨"选举委员会或者人民代表大会主席团", .duty, "向选民或者代表介绍代表候选人的情况"⟩
theorem rule_e5d95655f0a8_34 (e : Evidence) :
    (review check_e5d95655f0a8_34 e = present check_e5d95655f0a8_34.mode ↔ eligible check_e5d95655f0a8_34 e ∧
      e.confirms check_e5d95655f0a8_34.conduct = .yes ∧ e.refutes check_e5d95655f0a8_34.conduct = .no) ∧
    (review check_e5d95655f0a8_34 e = absent check_e5d95655f0a8_34.mode ↔ eligible check_e5d95655f0a8_34 e ∧
      e.confirms check_e5d95655f0a8_34.conduct = .no ∧ e.refutes check_e5d95655f0a8_34.conduct = .yes) ∧
    (review check_e5d95655f0a8_34 e = .conflict ↔ eligible check_e5d95655f0a8_34 e ∧
      e.confirms check_e5d95655f0a8_34.conduct = .yes ∧ e.refutes check_e5d95655f0a8_34.conduct = .yes) :=
  outcomes check_e5d95655f0a8_34 e
example : tests check_e5d95655f0a8_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第四十二条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_e5d95655f0a8_42 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_e5d95655f0a8_42 (e : Evidence) :
    (review check_e5d95655f0a8_42 e = present check_e5d95655f0a8_42.mode ↔ eligible check_e5d95655f0a8_42 e ∧
      e.confirms check_e5d95655f0a8_42.conduct = .yes ∧ e.refutes check_e5d95655f0a8_42.conduct = .no) ∧
    (review check_e5d95655f0a8_42 e = absent check_e5d95655f0a8_42.mode ↔ eligible check_e5d95655f0a8_42 e ∧
      e.confirms check_e5d95655f0a8_42.conduct = .no ∧ e.refutes check_e5d95655f0a8_42.conduct = .yes) ∧
    (review check_e5d95655f0a8_42 e = .conflict ↔ eligible check_e5d95655f0a8_42 e ∧
      e.confirms check_e5d95655f0a8_42.conduct = .yes ∧ e.refutes check_e5d95655f0a8_42.conduct = .yes) :=
  outcomes check_e5d95655f0a8_42 e
example : tests check_e5d95655f0a8_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会人事任免条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc7614d231e4
原文节选
第十七条（节选）　根据省人民检察院检察长的建议，省人大常委会可以撤换下级人民检察院检察长、副检察长、检察委员会委员。
可选事项正反记录核对
-/
def check_9cd7689d1c35_17 : Rule :=
  ⟨"根据省人民检察院检察长的建议，省人大常委会", .choice, "撤换下级人民检察院检察长、副检察长、检察委员会委员"⟩
theorem rule_9cd7689d1c35_17 (e : Evidence) :
    (review check_9cd7689d1c35_17 e = present check_9cd7689d1c35_17.mode ↔ eligible check_9cd7689d1c35_17 e ∧
      e.confirms check_9cd7689d1c35_17.conduct = .yes ∧ e.refutes check_9cd7689d1c35_17.conduct = .no) ∧
    (review check_9cd7689d1c35_17 e = absent check_9cd7689d1c35_17.mode ↔ eligible check_9cd7689d1c35_17 e ∧
      e.confirms check_9cd7689d1c35_17.conduct = .no ∧ e.refutes check_9cd7689d1c35_17.conduct = .yes) ∧
    (review check_9cd7689d1c35_17 e = .conflict ↔ eligible check_9cd7689d1c35_17 e ∧
      e.confirms check_9cd7689d1c35_17.conduct = .yes ∧ e.refutes check_9cd7689d1c35_17.conduct = .yes) :=
  outcomes check_9cd7689d1c35_17 e
example : tests check_9cd7689d1c35_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7b7637f0a5f
原文节选
第二十六条（节选）　常务委员会认为必要时，可以对审计工作报告、审计查出问题整改情况报告作出决议。
可选事项正反记录核对
-/
def check_dd21c7ed0347_26 : Rule :=
  ⟨"常务委员会认为必要时，", .choice, "对审计工作报告、审计查出问题整改情况报告作出决议"⟩
theorem rule_dd21c7ed0347_26 (e : Evidence) :
    (review check_dd21c7ed0347_26 e = present check_dd21c7ed0347_26.mode ↔ eligible check_dd21c7ed0347_26 e ∧
      e.confirms check_dd21c7ed0347_26.conduct = .yes ∧ e.refutes check_dd21c7ed0347_26.conduct = .no) ∧
    (review check_dd21c7ed0347_26 e = absent check_dd21c7ed0347_26.mode ↔ eligible check_dd21c7ed0347_26 e ∧
      e.confirms check_dd21c7ed0347_26.conduct = .no ∧ e.refutes check_dd21c7ed0347_26.conduct = .yes) ∧
    (review check_dd21c7ed0347_26 e = .conflict ↔ eligible check_dd21c7ed0347_26 e ∧
      e.confirms check_dd21c7ed0347_26.conduct = .yes ∧ e.refutes check_dd21c7ed0347_26.conduct = .yes) :=
  outcomes check_dd21c7ed0347_26 e
example : tests check_dd21c7ed0347_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第二十二条（节选）　县级以上人民代表大会常务委员会及其备案审查工作机构应当畅通提出审查要求、审查建议的渠道，优化完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制，提高人民群众普遍关注、有重大社会影响的审查建议的办理成效。
应为事项正反记录核对
-/
def check_934a29169caa_22 : Rule :=
  ⟨"县级以上人民代表大会常务委员会及其备案审查工作机构", .duty, "畅通提出审查要求、审查建议的渠道，优化完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制，提高人民群众普遍关注、有重大社会影响的审查建议的办理成效"⟩
theorem rule_934a29169caa_22 (e : Evidence) :
    (review check_934a29169caa_22 e = present check_934a29169caa_22.mode ↔ eligible check_934a29169caa_22 e ∧
      e.confirms check_934a29169caa_22.conduct = .yes ∧ e.refutes check_934a29169caa_22.conduct = .no) ∧
    (review check_934a29169caa_22 e = absent check_934a29169caa_22.mode ↔ eligible check_934a29169caa_22 e ∧
      e.confirms check_934a29169caa_22.conduct = .no ∧ e.refutes check_934a29169caa_22.conduct = .yes) ∧
    (review check_934a29169caa_22 e = .conflict ↔ eligible check_934a29169caa_22 e ∧
      e.confirms check_934a29169caa_22.conduct = .yes ∧ e.refutes check_934a29169caa_22.conduct = .yes) :=
  outcomes check_934a29169caa_22 e
example : tests check_934a29169caa_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae3ab4dc0a93
原文节选
第三十六条（节选）　省人民代表大会专门委员会、常务委员会法制工作委员会和其他工作机构经审查认为，设区的市、自治州人民政府制定的规章有本条例第十五条、第十六条、第十七条规定情形的，应当将书面审查意见同时抄送省人民政府和该设区的市、自治州人民代表大会常务委员会。
应为事项正反记录核对
-/
def check_934a29169caa_36 : Rule :=
  ⟨"省人民代表大会专门委员会、常务委员会法制工作委员会和其他工作机构经审查认为，设区的市、自治州人民政府制定的规章有本条例第十五条、第十六条、第十七条规定情形的，", .duty, "将书面审查意见同时抄送省人民政府和该设区的市、自治州人民代表大会常务委员会"⟩
theorem rule_934a29169caa_36 (e : Evidence) :
    (review check_934a29169caa_36 e = present check_934a29169caa_36.mode ↔ eligible check_934a29169caa_36 e ∧
      e.confirms check_934a29169caa_36.conduct = .yes ∧ e.refutes check_934a29169caa_36.conduct = .no) ∧
    (review check_934a29169caa_36 e = absent check_934a29169caa_36.mode ↔ eligible check_934a29169caa_36 e ∧
      e.confirms check_934a29169caa_36.conduct = .no ∧ e.refutes check_934a29169caa_36.conduct = .yes) ∧
    (review check_934a29169caa_36 e = .conflict ↔ eligible check_934a29169caa_36 e ∧
      e.confirms check_934a29169caa_36.conduct = .yes ∧ e.refutes check_934a29169caa_36.conduct = .yes) :=
  outcomes check_934a29169caa_36 e
example : tests check_934a29169caa_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第四十三条（节选）　电子电器产品生产者或者其委托的销售者、维修机构、售后服务机构应当回收电子废物，送有资质的处置单位进行处置。
应为事项正反记录核对
-/
def check_8be41f09ca4b_43 : Rule :=
  ⟨"电子电器产品生产者或者其委托的销售者、维修机构、售后服务机构", .duty, "回收电子废物，送有资质的处置单位进行处置"⟩
theorem rule_8be41f09ca4b_43 (e : Evidence) :
    (review check_8be41f09ca4b_43 e = present check_8be41f09ca4b_43.mode ↔ eligible check_8be41f09ca4b_43 e ∧
      e.confirms check_8be41f09ca4b_43.conduct = .yes ∧ e.refutes check_8be41f09ca4b_43.conduct = .no) ∧
    (review check_8be41f09ca4b_43 e = absent check_8be41f09ca4b_43.mode ↔ eligible check_8be41f09ca4b_43 e ∧
      e.confirms check_8be41f09ca4b_43.conduct = .no ∧ e.refutes check_8be41f09ca4b_43.conduct = .yes) ∧
    (review check_8be41f09ca4b_43 e = .conflict ↔ eligible check_8be41f09ca4b_43 e ∧
      e.confirms check_8be41f09ca4b_43.conduct = .yes ∧ e.refutes check_8be41f09ca4b_43.conduct = .yes) :=
  outcomes check_8be41f09ca4b_43 e
example : tests check_8be41f09ca4b_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第十五条（节选）　项目承担单位应当依法通过公开招标确定具有相应资质的施工单位进行工程的施工，依法通过公开招标、邀请招标或者委托等方式确定具有相应资质的监理单位进行工程监理。
应为事项正反记录核对
-/
def check_02ae5f3ccc9d_15 : Rule :=
  ⟨"项目承担单位", .duty, "依法通过公开招标确定具有相应资质的施工单位进行工程的施工，依法通过公开招标、邀请招标或者委托等方式确定具有相应资质的监理单位进行工程监理"⟩
theorem rule_02ae5f3ccc9d_15 (e : Evidence) :
    (review check_02ae5f3ccc9d_15 e = present check_02ae5f3ccc9d_15.mode ↔ eligible check_02ae5f3ccc9d_15 e ∧
      e.confirms check_02ae5f3ccc9d_15.conduct = .yes ∧ e.refutes check_02ae5f3ccc9d_15.conduct = .no) ∧
    (review check_02ae5f3ccc9d_15 e = absent check_02ae5f3ccc9d_15.mode ↔ eligible check_02ae5f3ccc9d_15 e ∧
      e.confirms check_02ae5f3ccc9d_15.conduct = .no ∧ e.refutes check_02ae5f3ccc9d_15.conduct = .yes) ∧
    (review check_02ae5f3ccc9d_15 e = .conflict ↔ eligible check_02ae5f3ccc9d_15 e ∧
      e.confirms check_02ae5f3ccc9d_15.conduct = .yes ∧ e.refutes check_02ae5f3ccc9d_15.conduct = .yes) :=
  outcomes check_02ae5f3ccc9d_15 e
example : tests check_02ae5f3ccc9d_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第四十六条（节选）　省人民代表大会及其常务委员会制定的地方性法规，省人民政府、省人民代表大会各专门委员会可以向省人民代表大会常务委员会提出法规解释要求或者提出相关法规案。
可选事项正反记录核对
-/
def check_3f94a88eb82f_46 : Rule :=
  ⟨"省人民代表大会及其常务委员会制定的地方性法规，省人民政府、省人民代表大会各专门委员会", .choice, "向省人民代表大会常务委员会提出法规解释要求或者提出相关法规案"⟩
theorem rule_3f94a88eb82f_46 (e : Evidence) :
    (review check_3f94a88eb82f_46 e = present check_3f94a88eb82f_46.mode ↔ eligible check_3f94a88eb82f_46 e ∧
      e.confirms check_3f94a88eb82f_46.conduct = .yes ∧ e.refutes check_3f94a88eb82f_46.conduct = .no) ∧
    (review check_3f94a88eb82f_46 e = absent check_3f94a88eb82f_46.mode ↔ eligible check_3f94a88eb82f_46 e ∧
      e.confirms check_3f94a88eb82f_46.conduct = .no ∧ e.refutes check_3f94a88eb82f_46.conduct = .yes) ∧
    (review check_3f94a88eb82f_46 e = .conflict ↔ eligible check_3f94a88eb82f_46 e ∧
      e.confirms check_3f94a88eb82f_46.conduct = .yes ∧ e.refutes check_3f94a88eb82f_46.conduct = .yes) :=
  outcomes check_3f94a88eb82f_46 e
example : tests check_3f94a88eb82f_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d780aad2b14c2
原文节选
第五十七条（节选）　地方性法规被修改的，应当同时公布新的法规文本。
应为事项正反记录核对
-/
def check_3f94a88eb82f_57 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "同时公布新的法规文本"⟩
theorem rule_3f94a88eb82f_57 (e : Evidence) :
    (review check_3f94a88eb82f_57 e = present check_3f94a88eb82f_57.mode ↔ eligible check_3f94a88eb82f_57 e ∧
      e.confirms check_3f94a88eb82f_57.conduct = .yes ∧ e.refutes check_3f94a88eb82f_57.conduct = .no) ∧
    (review check_3f94a88eb82f_57 e = absent check_3f94a88eb82f_57.mode ↔ eligible check_3f94a88eb82f_57 e ∧
      e.confirms check_3f94a88eb82f_57.conduct = .no ∧ e.refutes check_3f94a88eb82f_57.conduct = .yes) ∧
    (review check_3f94a88eb82f_57 e = .conflict ↔ eligible check_3f94a88eb82f_57 e ∧
      e.confirms check_3f94a88eb82f_57.conduct = .yes ∧ e.refutes check_3f94a88eb82f_57.conduct = .yes) :=
  outcomes check_3f94a88eb82f_57 e
example : tests check_3f94a88eb82f_57 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第三十五条（节选）　城市、县人民政府城乡规划主管部门应当将经审定的修建性详细规划、建设工程设计方案的总平面图予以公布。
应为事项正反记录核对
-/
def check_92bb440979f4_35 : Rule :=
  ⟨"城市、县人民政府城乡规划主管部门", .duty, "将经审定的修建性详细规划、建设工程设计方案的总平面图予以公布"⟩
theorem rule_92bb440979f4_35 (e : Evidence) :
    (review check_92bb440979f4_35 e = present check_92bb440979f4_35.mode ↔ eligible check_92bb440979f4_35 e ∧
      e.confirms check_92bb440979f4_35.conduct = .yes ∧ e.refutes check_92bb440979f4_35.conduct = .no) ∧
    (review check_92bb440979f4_35 e = absent check_92bb440979f4_35.mode ↔ eligible check_92bb440979f4_35 e ∧
      e.confirms check_92bb440979f4_35.conduct = .no ∧ e.refutes check_92bb440979f4_35.conduct = .yes) ∧
    (review check_92bb440979f4_35 e = .conflict ↔ eligible check_92bb440979f4_35 e ∧
      e.confirms check_92bb440979f4_35.conduct = .yes ∧ e.refutes check_92bb440979f4_35.conduct = .yes) :=
  outcomes check_92bb440979f4_35 e
example : tests check_92bb440979f4_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第四十九条（节选）　房地产经纪业务，由经纪机构统一受理和收取费用，房地产经纪人员不得以个人名义承接业务和收取费用。
禁止事项正反记录核对
-/
def check_ccc6e08697fc_49 : Rule :=
  ⟨"房地产经纪业务，由经纪机构统一受理和收取费用，房地产经纪人员", .ban, "以个人名义承接业务和收取费用"⟩
theorem rule_ccc6e08697fc_49 (e : Evidence) :
    (review check_ccc6e08697fc_49 e = present check_ccc6e08697fc_49.mode ↔ eligible check_ccc6e08697fc_49 e ∧
      e.confirms check_ccc6e08697fc_49.conduct = .yes ∧ e.refutes check_ccc6e08697fc_49.conduct = .no) ∧
    (review check_ccc6e08697fc_49 e = absent check_ccc6e08697fc_49.mode ↔ eligible check_ccc6e08697fc_49 e ∧
      e.confirms check_ccc6e08697fc_49.conduct = .no ∧ e.refutes check_ccc6e08697fc_49.conduct = .yes) ∧
    (review check_ccc6e08697fc_49 e = .conflict ↔ eligible check_ccc6e08697fc_49 e ∧
      e.confirms check_ccc6e08697fc_49.conduct = .yes ∧ e.refutes check_ccc6e08697fc_49.conduct = .yes) :=
  outcomes check_ccc6e08697fc_49 e
example : tests check_ccc6e08697fc_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868427b26f3
原文节选
第十七条（节选）　占用基本农田的单位应当按照县级以上人民政府的要求，将所占用基本农田耕作层的土壤用于新开垦耕地、劣质地或者其他耕地的土壤改良。
应为事项正反记录核对
-/
def check_a5f4787c5811_17 : Rule :=
  ⟨"占用基本农田的单位", .duty, "按照县级以上人民政府的要求，将所占用基本农田耕作层的土壤用于新开垦耕地、劣质地或者其他耕地的土壤改良"⟩
theorem rule_a5f4787c5811_17 (e : Evidence) :
    (review check_a5f4787c5811_17 e = present check_a5f4787c5811_17.mode ↔ eligible check_a5f4787c5811_17 e ∧
      e.confirms check_a5f4787c5811_17.conduct = .yes ∧ e.refutes check_a5f4787c5811_17.conduct = .no) ∧
    (review check_a5f4787c5811_17 e = absent check_a5f4787c5811_17.mode ↔ eligible check_a5f4787c5811_17 e ∧
      e.confirms check_a5f4787c5811_17.conduct = .no ∧ e.refutes check_a5f4787c5811_17.conduct = .yes) ∧
    (review check_a5f4787c5811_17 e = .conflict ↔ eligible check_a5f4787c5811_17 e ∧
      e.confirms check_a5f4787c5811_17.conduct = .yes ∧ e.refutes check_a5f4787c5811_17.conduct = .yes) :=
  outcomes check_a5f4787c5811_17 e
example : tests check_a5f4787c5811_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第五十一条（节选）　扶贫项目批准立项后，项目申报单位应当根据项目立项批复编制项目实施方案，报原审批部门同意。
应为事项正反记录核对
-/
def check_fbfe4831ebdb_51 : Rule :=
  ⟨"扶贫项目批准立项后，项目申报单位", .duty, "根据项目立项批复编制项目实施方案，报原审批部门同意"⟩
theorem rule_fbfe4831ebdb_51 (e : Evidence) :
    (review check_fbfe4831ebdb_51 e = present check_fbfe4831ebdb_51.mode ↔ eligible check_fbfe4831ebdb_51 e ∧
      e.confirms check_fbfe4831ebdb_51.conduct = .yes ∧ e.refutes check_fbfe4831ebdb_51.conduct = .no) ∧
    (review check_fbfe4831ebdb_51 e = absent check_fbfe4831ebdb_51.mode ↔ eligible check_fbfe4831ebdb_51 e ∧
      e.confirms check_fbfe4831ebdb_51.conduct = .no ∧ e.refutes check_fbfe4831ebdb_51.conduct = .yes) ∧
    (review check_fbfe4831ebdb_51 e = .conflict ↔ eligible check_fbfe4831ebdb_51 e ∧
      e.confirms check_fbfe4831ebdb_51.conduct = .yes ∧ e.refutes check_fbfe4831ebdb_51.conduct = .yes) :=
  outcomes check_fbfe4831ebdb_51 e
example : tests check_fbfe4831ebdb_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第七十四条（节选）　县以上扶贫开发部门应当会同发展改革、财政、教育、农业、交通运输、水利等部门，建立年度脱贫攻坚重大项目明细台账，明确完成时限、完成效果和责任人，实行重点督办并向社会公开，接受社会监督。
应为事项正反记录核对
-/
def check_fbfe4831ebdb_74 : Rule :=
  ⟨"县以上扶贫开发部门", .duty, "会同发展改革、财政、教育、农业、交通运输、水利等部门，建立年度脱贫攻坚重大项目明细台账，明确完成时限、完成效果和责任人，实行重点督办并向社会公开，接受社会监督"⟩
theorem rule_fbfe4831ebdb_74 (e : Evidence) :
    (review check_fbfe4831ebdb_74 e = present check_fbfe4831ebdb_74.mode ↔ eligible check_fbfe4831ebdb_74 e ∧
      e.confirms check_fbfe4831ebdb_74.conduct = .yes ∧ e.refutes check_fbfe4831ebdb_74.conduct = .no) ∧
    (review check_fbfe4831ebdb_74 e = absent check_fbfe4831ebdb_74.mode ↔ eligible check_fbfe4831ebdb_74 e ∧
      e.confirms check_fbfe4831ebdb_74.conduct = .no ∧ e.refutes check_fbfe4831ebdb_74.conduct = .yes) ∧
    (review check_fbfe4831ebdb_74 e = .conflict ↔ eligible check_fbfe4831ebdb_74 e ∧
      e.confirms check_fbfe4831ebdb_74.conduct = .yes ∧ e.refutes check_fbfe4831ebdb_74.conduct = .yes) :=
  outcomes check_fbfe4831ebdb_74 e
example : tests check_fbfe4831ebdb_74 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第五条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织应当结合自身工作，支持学前教育发展。
应为事项正反记录核对
-/
def check_6a8eee119388_5 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会等群团组织", .duty, "结合自身工作，支持学前教育发展"⟩
theorem rule_6a8eee119388_5 (e : Evidence) :
    (review check_6a8eee119388_5 e = present check_6a8eee119388_5.mode ↔ eligible check_6a8eee119388_5 e ∧
      e.confirms check_6a8eee119388_5.conduct = .yes ∧ e.refutes check_6a8eee119388_5.conduct = .no) ∧
    (review check_6a8eee119388_5 e = absent check_6a8eee119388_5.mode ↔ eligible check_6a8eee119388_5 e ∧
      e.confirms check_6a8eee119388_5.conduct = .no ∧ e.refutes check_6a8eee119388_5.conduct = .yes) ∧
    (review check_6a8eee119388_5 e = .conflict ↔ eligible check_6a8eee119388_5 e ∧
      e.confirms check_6a8eee119388_5.conduct = .yes ∧ e.refutes check_6a8eee119388_5.conduct = .yes) :=
  outcomes check_6a8eee119388_5 e
example : tests check_6a8eee119388_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977797ffb435ab
原文节选
第十一条（节选）　学前教育应当坚持最有利于学前儿童的原则，给予学前儿童特殊、优先保护。
应为事项正反记录核对
-/
def check_6a8eee119388_11 : Rule :=
  ⟨"学前教育", .duty, "坚持最有利于学前儿童的原则，给予学前儿童特殊、优先保护"⟩
theorem rule_6a8eee119388_11 (e : Evidence) :
    (review check_6a8eee119388_11 e = present check_6a8eee119388_11.mode ↔ eligible check_6a8eee119388_11 e ∧
      e.confirms check_6a8eee119388_11.conduct = .yes ∧ e.refutes check_6a8eee119388_11.conduct = .no) ∧
    (review check_6a8eee119388_11 e = absent check_6a8eee119388_11.mode ↔ eligible check_6a8eee119388_11 e ∧
      e.confirms check_6a8eee119388_11.conduct = .no ∧ e.refutes check_6a8eee119388_11.conduct = .yes) ∧
    (review check_6a8eee119388_11 e = .conflict ↔ eligible check_6a8eee119388_11 e ∧
      e.confirms check_6a8eee119388_11.conduct = .yes ∧ e.refutes check_6a8eee119388_11.conduct = .yes) :=
  outcomes check_6a8eee119388_11 e
example : tests check_6a8eee119388_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c726526054dbb
原文节选
第六条（节选）　省和市、州以及归侨、侨眷人数较多地方的县级人民代表大会，应当有适当名额的归侨、侨眷代表。
应为事项正反记录核对
-/
def check_a0ab15c35129_6 : Rule :=
  ⟨"省和市、州以及归侨、侨眷人数较多地方的县级人民代表大会，", .duty, "有适当名额的归侨、侨眷代表"⟩
theorem rule_a0ab15c35129_6 (e : Evidence) :
    (review check_a0ab15c35129_6 e = present check_a0ab15c35129_6.mode ↔ eligible check_a0ab15c35129_6 e ∧
      e.confirms check_a0ab15c35129_6.conduct = .yes ∧ e.refutes check_a0ab15c35129_6.conduct = .no) ∧
    (review check_a0ab15c35129_6 e = absent check_a0ab15c35129_6.mode ↔ eligible check_a0ab15c35129_6 e ∧
      e.confirms check_a0ab15c35129_6.conduct = .no ∧ e.refutes check_a0ab15c35129_6.conduct = .yes) ∧
    (review check_a0ab15c35129_6 e = .conflict ↔ eligible check_a0ab15c35129_6 e ∧
      e.confirms check_a0ab15c35129_6.conduct = .yes ∧ e.refutes check_a0ab15c35129_6.conduct = .yes) :=
  outcomes check_a0ab15c35129_6 e
example : tests check_a0ab15c35129_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省工会条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b11a90e10005c
原文节选
第三十三条（节选）　工会应当关心职工的生活，开展帮扶送温暖、就业创业服务、助学救济等活动，帮助职工解决困难。
应为事项正反记录核对
-/
def check_43176c0f8570_33 : Rule :=
  ⟨"工会", .duty, "关心职工的生活，开展帮扶送温暖、就业创业服务、助学救济等活动，帮助职工解决困难"⟩
theorem rule_43176c0f8570_33 (e : Evidence) :
    (review check_43176c0f8570_33 e = present check_43176c0f8570_33.mode ↔ eligible check_43176c0f8570_33 e ∧
      e.confirms check_43176c0f8570_33.conduct = .yes ∧ e.refutes check_43176c0f8570_33.conduct = .no) ∧
    (review check_43176c0f8570_33 e = absent check_43176c0f8570_33.mode ↔ eligible check_43176c0f8570_33 e ∧
      e.confirms check_43176c0f8570_33.conduct = .no ∧ e.refutes check_43176c0f8570_33.conduct = .yes) ∧
    (review check_43176c0f8570_33 e = .conflict ↔ eligible check_43176c0f8570_33 e ∧
      e.confirms check_43176c0f8570_33.conduct = .yes ∧ e.refutes check_43176c0f8570_33.conduct = .yes) :=
  outcomes check_43176c0f8570_33 e
example : tests check_43176c0f8570_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第三十八条（节选）　涉及建设工程主体和承重结构变动的加层、改造、装饰装修，建设单位应当在施工前委托原设计单位或者具有相应资质的设计单位提出设计方案。
应为事项正反记录核对
-/
def check_314e16b7b217_38 : Rule :=
  ⟨"涉及建设工程主体和承重结构变动的加层、改造、装饰装修，建设单位", .duty, "在施工前委托原设计单位或者具有相应资质的设计单位提出设计方案"⟩
theorem rule_314e16b7b217_38 (e : Evidence) :
    (review check_314e16b7b217_38 e = present check_314e16b7b217_38.mode ↔ eligible check_314e16b7b217_38 e ∧
      e.confirms check_314e16b7b217_38.conduct = .yes ∧ e.refutes check_314e16b7b217_38.conduct = .no) ∧
    (review check_314e16b7b217_38 e = absent check_314e16b7b217_38.mode ↔ eligible check_314e16b7b217_38 e ∧
      e.confirms check_314e16b7b217_38.conduct = .no ∧ e.refutes check_314e16b7b217_38.conduct = .yes) ∧
    (review check_314e16b7b217_38 e = .conflict ↔ eligible check_314e16b7b217_38 e ∧
      e.confirms check_314e16b7b217_38.conduct = .yes ∧ e.refutes check_314e16b7b217_38.conduct = .yes) :=
  outcomes check_314e16b7b217_38 e
example : tests check_314e16b7b217_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省教师条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe798c061f7
原文节选
第四条（节选）　教师应当努力提高自身思想政治素质和业务素质，教书育人，为人师表，恪守职业道德，忠诚于人民的教育事业。
应为事项正反记录核对
-/
def check_94309a0da2f0_4 : Rule :=
  ⟨"教师", .duty, "努力提高自身思想政治素质和业务素质，教书育人，为人师表，恪守职业道德，忠诚于人民的教育事业"⟩
theorem rule_94309a0da2f0_4 (e : Evidence) :
    (review check_94309a0da2f0_4 e = present check_94309a0da2f0_4.mode ↔ eligible check_94309a0da2f0_4 e ∧
      e.confirms check_94309a0da2f0_4.conduct = .yes ∧ e.refutes check_94309a0da2f0_4.conduct = .no) ∧
    (review check_94309a0da2f0_4 e = absent check_94309a0da2f0_4.mode ↔ eligible check_94309a0da2f0_4 e ∧
      e.confirms check_94309a0da2f0_4.conduct = .no ∧ e.refutes check_94309a0da2f0_4.conduct = .yes) ∧
    (review check_94309a0da2f0_4 e = .conflict ↔ eligible check_94309a0da2f0_4 e ∧
      e.confirms check_94309a0da2f0_4.conduct = .yes ∧ e.refutes check_94309a0da2f0_4.conduct = .yes) :=
  outcomes check_94309a0da2f0_4 e
example : tests check_94309a0da2f0_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第十四条（节选）　父母或者其他家庭成员应当根据未成年人成长规律，对未成年人进行爱国主义、理想信念、社会公德、家庭美德、遵纪守法、生活技能、安全知识等方面的教育和有目的、有意识的行为影响，促进未成年人身心健康，形成优良品德、健康人格和良好行为习惯。
应为事项正反记录核对
-/
def check_fa3cc8e38677_14 : Rule :=
  ⟨"父母或者其他家庭成员", .duty, "根据未成年人成长规律，对未成年人进行爱国主义、理想信念、社会公德、家庭美德、遵纪守法、生活技能、安全知识等方面的教育和有目的、有意识的行为影响，促进未成年人身心健康，形成优良品德、健康人格和良好行为习惯"⟩
theorem rule_fa3cc8e38677_14 (e : Evidence) :
    (review check_fa3cc8e38677_14 e = present check_fa3cc8e38677_14.mode ↔ eligible check_fa3cc8e38677_14 e ∧
      e.confirms check_fa3cc8e38677_14.conduct = .yes ∧ e.refutes check_fa3cc8e38677_14.conduct = .no) ∧
    (review check_fa3cc8e38677_14 e = absent check_fa3cc8e38677_14.mode ↔ eligible check_fa3cc8e38677_14 e ∧
      e.confirms check_fa3cc8e38677_14.conduct = .no ∧ e.refutes check_fa3cc8e38677_14.conduct = .yes) ∧
    (review check_fa3cc8e38677_14 e = .conflict ↔ eligible check_fa3cc8e38677_14 e ∧
      e.confirms check_fa3cc8e38677_14.conduct = .yes ∧ e.refutes check_fa3cc8e38677_14.conduct = .yes) :=
  outcomes check_fa3cc8e38677_14 e
example : tests check_fa3cc8e38677_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第十五条（节选）　父母或者其他家庭成员应当关注未成年人的生理、心理状况和行为习惯，共同培育积极健康的家庭文化，营造文明和睦的家庭教育环境。
应为事项正反记录核对
-/
def check_fa3cc8e38677_15 : Rule :=
  ⟨"父母或者其他家庭成员", .duty, "关注未成年人的生理、心理状况和行为习惯，共同培育积极健康的家庭文化，营造文明和睦的家庭教育环境"⟩
theorem rule_fa3cc8e38677_15 (e : Evidence) :
    (review check_fa3cc8e38677_15 e = present check_fa3cc8e38677_15.mode ↔ eligible check_fa3cc8e38677_15 e ∧
      e.confirms check_fa3cc8e38677_15.conduct = .yes ∧ e.refutes check_fa3cc8e38677_15.conduct = .no) ∧
    (review check_fa3cc8e38677_15 e = absent check_fa3cc8e38677_15.mode ↔ eligible check_fa3cc8e38677_15 e ∧
      e.confirms check_fa3cc8e38677_15.conduct = .no ∧ e.refutes check_fa3cc8e38677_15.conduct = .yes) ∧
    (review check_fa3cc8e38677_15 e = .conflict ↔ eligible check_fa3cc8e38677_15 e ∧
      e.confirms check_fa3cc8e38677_15.conduct = .yes ∧ e.refutes check_fa3cc8e38677_15.conduct = .yes) :=
  outcomes check_fa3cc8e38677_15 e
example : tests check_fa3cc8e38677_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省未成年人家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282de7087139
原文节选
第十七条（节选）　父母或者其他家庭成员应当主动与学校沟通联系，了解未成年人的学习、生活情况，配合学校对未成年人进行教育，自觉接受学校家庭教育指导，参加学校组织的家庭教育指导活动。
应为事项正反记录核对
-/
def check_fa3cc8e38677_17 : Rule :=
  ⟨"父母或者其他家庭成员", .duty, "主动与学校沟通联系，了解未成年人的学习、生活情况，配合学校对未成年人进行教育，自觉接受学校家庭教育指导，参加学校组织的家庭教育指导活动"⟩
theorem rule_fa3cc8e38677_17 (e : Evidence) :
    (review check_fa3cc8e38677_17 e = present check_fa3cc8e38677_17.mode ↔ eligible check_fa3cc8e38677_17 e ∧
      e.confirms check_fa3cc8e38677_17.conduct = .yes ∧ e.refutes check_fa3cc8e38677_17.conduct = .no) ∧
    (review check_fa3cc8e38677_17 e = absent check_fa3cc8e38677_17.mode ↔ eligible check_fa3cc8e38677_17 e ∧
      e.confirms check_fa3cc8e38677_17.conduct = .no ∧ e.refutes check_fa3cc8e38677_17.conduct = .yes) ∧
    (review check_fa3cc8e38677_17 e = .conflict ↔ eligible check_fa3cc8e38677_17 e ∧
      e.confirms check_fa3cc8e38677_17.conduct = .yes ∧ e.refutes check_fa3cc8e38677_17.conduct = .yes) :=
  outcomes check_fa3cc8e38677_17 e
example : tests check_fa3cc8e38677_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第二十一条（节选）　自然村寨、社区可以根据村规民约和实际情况划设禽、畜禁养区和放养区。
可选事项正反记录核对
-/
def check_11dd5901e280_21 : Rule :=
  ⟨"自然村寨、社区", .choice, "根据村规民约和实际情况划设禽、畜禁养区和放养区"⟩
theorem rule_11dd5901e280_21 (e : Evidence) :
    (review check_11dd5901e280_21 e = present check_11dd5901e280_21.mode ↔ eligible check_11dd5901e280_21 e ∧
      e.confirms check_11dd5901e280_21.conduct = .yes ∧ e.refutes check_11dd5901e280_21.conduct = .no) ∧
    (review check_11dd5901e280_21 e = absent check_11dd5901e280_21.mode ↔ eligible check_11dd5901e280_21 e ∧
      e.confirms check_11dd5901e280_21.conduct = .no ∧ e.refutes check_11dd5901e280_21.conduct = .yes) ∧
    (review check_11dd5901e280_21 e = .conflict ↔ eligible check_11dd5901e280_21 e ∧
      e.confirms check_11dd5901e280_21.conduct = .yes ∧ e.refutes check_11dd5901e280_21.conduct = .yes) :=
  outcomes check_11dd5901e280_21 e
example : tests check_11dd5901e280_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b119560081be1
原文节选
第三条（节选）　档案工作应当坚持和加强中国共产党的领导，全面贯彻党的路线方针政策和决策部署，健全党领导档案工作的体制机制，把党的领导贯彻到档案工作各方面和各环节。
应为事项正反记录核对
-/
def check_97a7792f7b11_3 : Rule :=
  ⟨"档案工作", .duty, "坚持和加强中国共产党的领导，全面贯彻党的路线方针政策和决策部署，健全党领导档案工作的体制机制，把党的领导贯彻到档案工作各方面和各环节"⟩
theorem rule_97a7792f7b11_3 (e : Evidence) :
    (review check_97a7792f7b11_3 e = present check_97a7792f7b11_3.mode ↔ eligible check_97a7792f7b11_3 e ∧
      e.confirms check_97a7792f7b11_3.conduct = .yes ∧ e.refutes check_97a7792f7b11_3.conduct = .no) ∧
    (review check_97a7792f7b11_3 e = absent check_97a7792f7b11_3.mode ↔ eligible check_97a7792f7b11_3 e ∧
      e.confirms check_97a7792f7b11_3.conduct = .no ∧ e.refutes check_97a7792f7b11_3.conduct = .yes) ∧
    (review check_97a7792f7b11_3 e = .conflict ↔ eligible check_97a7792f7b11_3 e ∧
      e.confirms check_97a7792f7b11_3.conduct = .yes ∧ e.refutes check_97a7792f7b11_3.conduct = .yes) :=
  outcomes check_97a7792f7b11_3 e
example : tests check_97a7792f7b11_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第四十一条（节选）　从事公共服务的企业事业单位和其他社会组织应当开办方便残疾人的优惠服务项目。
应为事项正反记录核对
-/
def check_0cb752a9e8f6_41 : Rule :=
  ⟨"从事公共服务的企业事业单位和其他社会组织", .duty, "开办方便残疾人的优惠服务项目"⟩
theorem rule_0cb752a9e8f6_41 (e : Evidence) :
    (review check_0cb752a9e8f6_41 e = present check_0cb752a9e8f6_41.mode ↔ eligible check_0cb752a9e8f6_41 e ∧
      e.confirms check_0cb752a9e8f6_41.conduct = .yes ∧ e.refutes check_0cb752a9e8f6_41.conduct = .no) ∧
    (review check_0cb752a9e8f6_41 e = absent check_0cb752a9e8f6_41.mode ↔ eligible check_0cb752a9e8f6_41 e ∧
      e.confirms check_0cb752a9e8f6_41.conduct = .no ∧ e.refutes check_0cb752a9e8f6_41.conduct = .yes) ∧
    (review check_0cb752a9e8f6_41 e = .conflict ↔ eligible check_0cb752a9e8f6_41 e ∧
      e.confirms check_0cb752a9e8f6_41.conduct = .yes ∧ e.refutes check_0cb752a9e8f6_41.conduct = .yes) :=
  outcomes check_0cb752a9e8f6_41 e
example : tests check_0cb752a9e8f6_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第八条（节选）　举办民办学校的社会组织或者个人应当有良好的信用状况。
应为事项正反记录核对
-/
def check_eaf112ff735c_8 : Rule :=
  ⟨"举办民办学校的社会组织或者个人", .duty, "有良好的信用状况"⟩
theorem rule_eaf112ff735c_8 (e : Evidence) :
    (review check_eaf112ff735c_8 e = present check_eaf112ff735c_8.mode ↔ eligible check_eaf112ff735c_8 e ∧
      e.confirms check_eaf112ff735c_8.conduct = .yes ∧ e.refutes check_eaf112ff735c_8.conduct = .no) ∧
    (review check_eaf112ff735c_8 e = absent check_eaf112ff735c_8.mode ↔ eligible check_eaf112ff735c_8 e ∧
      e.confirms check_eaf112ff735c_8.conduct = .no ∧ e.refutes check_eaf112ff735c_8.conduct = .yes) ∧
    (review check_eaf112ff735c_8 e = .conflict ↔ eligible check_eaf112ff735c_8 e ∧
      e.confirms check_eaf112ff735c_8.conduct = .yes ∧ e.refutes check_eaf112ff735c_8.conduct = .yes) :=
  outcomes check_eaf112ff735c_8 e
example : tests check_eaf112ff735c_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第十六条（节选）　鼓励民办学校从省外引进教师和学校管理人才，有关部门应当根据本人意愿，按照有关规定及时为其办理户口迁移和社会保险手续。
应为事项正反记录核对
-/
def check_eaf112ff735c_16 : Rule :=
  ⟨"鼓励民办学校从省外引进教师和学校管理人才，有关部门", .duty, "根据本人意愿，按照有关规定及时为其办理户口迁移和社会保险手续"⟩
theorem rule_eaf112ff735c_16 (e : Evidence) :
    (review check_eaf112ff735c_16 e = present check_eaf112ff735c_16.mode ↔ eligible check_eaf112ff735c_16 e ∧
      e.confirms check_eaf112ff735c_16.conduct = .yes ∧ e.refutes check_eaf112ff735c_16.conduct = .no) ∧
    (review check_eaf112ff735c_16 e = absent check_eaf112ff735c_16.mode ↔ eligible check_eaf112ff735c_16 e ∧
      e.confirms check_eaf112ff735c_16.conduct = .no ∧ e.refutes check_eaf112ff735c_16.conduct = .yes) ∧
    (review check_eaf112ff735c_16 e = .conflict ↔ eligible check_eaf112ff735c_16 e ∧
      e.confirms check_eaf112ff735c_16.conduct = .yes ∧ e.refutes check_eaf112ff735c_16.conduct = .yes) :=
  outcomes check_eaf112ff735c_16 e
example : tests check_eaf112ff735c_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第十四条（节选）　公共资源交易活动应当公开透明、公平公正，依法平等对待民营经济组织。
应为事项正反记录核对
-/
def check_8717252db81a_14 : Rule :=
  ⟨"公共资源交易活动", .duty, "公开透明、公平公正，依法平等对待民营经济组织"⟩
theorem rule_8717252db81a_14 (e : Evidence) :
    (review check_8717252db81a_14 e = present check_8717252db81a_14.mode ↔ eligible check_8717252db81a_14 e ∧
      e.confirms check_8717252db81a_14.conduct = .yes ∧ e.refutes check_8717252db81a_14.conduct = .no) ∧
    (review check_8717252db81a_14 e = absent check_8717252db81a_14.mode ↔ eligible check_8717252db81a_14 e ∧
      e.confirms check_8717252db81a_14.conduct = .no ∧ e.refutes check_8717252db81a_14.conduct = .yes) ∧
    (review check_8717252db81a_14 e = .conflict ↔ eligible check_8717252db81a_14 e ∧
      e.confirms check_8717252db81a_14.conduct = .yes ∧ e.refutes check_8717252db81a_14.conduct = .yes) :=
  outcomes check_8717252db81a_14 e
example : tests check_8717252db81a_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第三十六条（节选）　民营经济组织应当为党组织的活动提供必要条件。
应为事项正反记录核对
-/
def check_8717252db81a_36 : Rule :=
  ⟨"民营经济组织", .duty, "为党组织的活动提供必要条件"⟩
theorem rule_8717252db81a_36 (e : Evidence) :
    (review check_8717252db81a_36 e = present check_8717252db81a_36.mode ↔ eligible check_8717252db81a_36 e ∧
      e.confirms check_8717252db81a_36.conduct = .yes ∧ e.refutes check_8717252db81a_36.conduct = .no) ∧
    (review check_8717252db81a_36 e = absent check_8717252db81a_36.mode ↔ eligible check_8717252db81a_36 e ∧
      e.confirms check_8717252db81a_36.conduct = .no ∧ e.refutes check_8717252db81a_36.conduct = .yes) ∧
    (review check_8717252db81a_36 e = .conflict ↔ eligible check_8717252db81a_36 e ∧
      e.confirms check_8717252db81a_36.conduct = .yes ∧ e.refutes check_8717252db81a_36.conduct = .yes) :=
  outcomes check_8717252db81a_36 e
example : tests check_8717252db81a_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f10ea041e1607
原文节选
第四十一条（节选）　各级人民政府及有关部门应当跟踪政策执行，督促政策落实，研究解决政策落实中的具体问题，及时对政策进行评估、优化、调整。
应为事项正反记录核对
-/
def check_8717252db81a_41 : Rule :=
  ⟨"各级人民政府及有关部门", .duty, "跟踪政策执行，督促政策落实，研究解决政策落实中的具体问题，及时对政策进行评估、优化、调整"⟩
theorem rule_8717252db81a_41 (e : Evidence) :
    (review check_8717252db81a_41 e = present check_8717252db81a_41.mode ↔ eligible check_8717252db81a_41 e ∧
      e.confirms check_8717252db81a_41.conduct = .yes ∧ e.refutes check_8717252db81a_41.conduct = .no) ∧
    (review check_8717252db81a_41 e = absent check_8717252db81a_41.mode ↔ eligible check_8717252db81a_41 e ∧
      e.confirms check_8717252db81a_41.conduct = .no ∧ e.refutes check_8717252db81a_41.conduct = .yes) ∧
    (review check_8717252db81a_41 e = .conflict ↔ eligible check_8717252db81a_41 e ∧
      e.confirms check_8717252db81a_41.conduct = .yes ∧ e.refutes check_8717252db81a_41.conduct = .yes) :=
  outcomes check_8717252db81a_41 e
example : tests check_8717252db81a_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcee6fb5bd7
原文节选
第二十二条（节选）　负责城乡规划、国家重点建设工程、重大区域性经济开发项目、区域产业结构调整以及大型风能、太阳能等气候资源开发利用项目的审批或者核准部门应当将气候可行性论证报告或者其篇章纳入规划或者建设项目的审查内容。
应为事项正反记录核对
-/
def check_d084b077a4f8_22 : Rule :=
  ⟨"负责城乡规划、国家重点建设工程、重大区域性经济开发项目、区域产业结构调整以及大型风能、太阳能等气候资源开发利用项目的审批或者核准部门", .duty, "将气候可行性论证报告或者其篇章纳入规划或者建设项目的审查内容"⟩
theorem rule_d084b077a4f8_22 (e : Evidence) :
    (review check_d084b077a4f8_22 e = present check_d084b077a4f8_22.mode ↔ eligible check_d084b077a4f8_22 e ∧
      e.confirms check_d084b077a4f8_22.conduct = .yes ∧ e.refutes check_d084b077a4f8_22.conduct = .no) ∧
    (review check_d084b077a4f8_22 e = absent check_d084b077a4f8_22.mode ↔ eligible check_d084b077a4f8_22 e ∧
      e.confirms check_d084b077a4f8_22.conduct = .no ∧ e.refutes check_d084b077a4f8_22.conduct = .yes) ∧
    (review check_d084b077a4f8_22 e = .conflict ↔ eligible check_d084b077a4f8_22 e ∧
      e.confirms check_d084b077a4f8_22.conduct = .yes ∧ e.refutes check_d084b077a4f8_22.conduct = .yes) :=
  outcomes check_d084b077a4f8_22 e
example : tests check_d084b077a4f8_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ae1a94050bc
原文节选
第三条（节选）　水资源保护应当坚持人水和谐、全面规划、保护优先、水量水质水生态并重的原则，优先保护饮用水水源，预防、控制和减少水资源污染，推进生态文明建设。
应为事项正反记录核对
-/
def check_1f2bc661ef49_3 : Rule :=
  ⟨"水资源保护", .duty, "坚持人水和谐、全面规划、保护优先、水量水质水生态并重的原则，优先保护饮用水水源，预防、控制和减少水资源污染，推进生态文明建设"⟩
theorem rule_1f2bc661ef49_3 (e : Evidence) :
    (review check_1f2bc661ef49_3 e = present check_1f2bc661ef49_3.mode ↔ eligible check_1f2bc661ef49_3 e ∧
      e.confirms check_1f2bc661ef49_3.conduct = .yes ∧ e.refutes check_1f2bc661ef49_3.conduct = .no) ∧
    (review check_1f2bc661ef49_3 e = absent check_1f2bc661ef49_3.mode ↔ eligible check_1f2bc661ef49_3 e ∧
      e.confirms check_1f2bc661ef49_3.conduct = .no ∧ e.refutes check_1f2bc661ef49_3.conduct = .yes) ∧
    (review check_1f2bc661ef49_3 e = .conflict ↔ eligible check_1f2bc661ef49_3 e ∧
      e.confirms check_1f2bc661ef49_3.conduct = .yes ∧ e.refutes check_1f2bc661ef49_3.conduct = .yes) :=
  outcomes check_1f2bc661ef49_3 e
example : tests check_1f2bc661ef49_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第二十五条（节选）　闸坝建设期间难以维持航道原有通过能力的，建设单位应当采取修建临时航道、安排翻坝转运等补救措施，所需费用由建设单位承担。
应为事项正反记录核对
-/
def check_0b4121f8d584_25 : Rule :=
  ⟨"闸坝建设期间难以维持航道原有通过能力的，建设单位", .duty, "采取修建临时航道、安排翻坝转运等补救措施，所需费用由建设单位承担"⟩
theorem rule_0b4121f8d584_25 (e : Evidence) :
    (review check_0b4121f8d584_25 e = present check_0b4121f8d584_25.mode ↔ eligible check_0b4121f8d584_25 e ∧
      e.confirms check_0b4121f8d584_25.conduct = .yes ∧ e.refutes check_0b4121f8d584_25.conduct = .no) ∧
    (review check_0b4121f8d584_25 e = absent check_0b4121f8d584_25.mode ↔ eligible check_0b4121f8d584_25 e ∧
      e.confirms check_0b4121f8d584_25.conduct = .no ∧ e.refutes check_0b4121f8d584_25.conduct = .yes) ∧
    (review check_0b4121f8d584_25 e = .conflict ↔ eligible check_0b4121f8d584_25 e ∧
      e.confirms check_0b4121f8d584_25.conduct = .yes ∧ e.refutes check_0b4121f8d584_25.conduct = .yes) :=
  outcomes check_0b4121f8d584_25 e
example : tests check_0b4121f8d584_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第三条（节选）　法治宣传教育工作应当坚持贯彻依法治国和以德治国相结合，按照统一规划与分类实施、普及教育与重点教育、法治宣传与法治实践、法治教育与道德教育相结合的原则，增强法治宣传教育的针对性和实效性。
应为事项正反记录核对
-/
def check_5b26eb0e5cc7_3 : Rule :=
  ⟨"法治宣传教育工作", .duty, "坚持贯彻依法治国和以德治国相结合，按照统一规划与分类实施、普及教育与重点教育、法治宣传与法治实践、法治教育与道德教育相结合的原则，增强法治宣传教育的针对性和实效性"⟩
theorem rule_5b26eb0e5cc7_3 (e : Evidence) :
    (review check_5b26eb0e5cc7_3 e = present check_5b26eb0e5cc7_3.mode ↔ eligible check_5b26eb0e5cc7_3 e ∧
      e.confirms check_5b26eb0e5cc7_3.conduct = .yes ∧ e.refutes check_5b26eb0e5cc7_3.conduct = .no) ∧
    (review check_5b26eb0e5cc7_3 e = absent check_5b26eb0e5cc7_3.mode ↔ eligible check_5b26eb0e5cc7_3 e ∧
      e.confirms check_5b26eb0e5cc7_3.conduct = .no ∧ e.refutes check_5b26eb0e5cc7_3.conduct = .yes) ∧
    (review check_5b26eb0e5cc7_3 e = .conflict ↔ eligible check_5b26eb0e5cc7_3 e ∧
      e.confirms check_5b26eb0e5cc7_3.conduct = .yes ∧ e.refutes check_5b26eb0e5cc7_3.conduct = .yes) :=
  outcomes check_5b26eb0e5cc7_3 e
example : tests check_5b26eb0e5cc7_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a3da75418da
原文节选
第六十三条（节选）　业主、物业使用人应当遵守法律、法规和规章的规定以及管理规约的约定，按照规划用途合理、安全使用物业。
应为事项正反记录核对
-/
def check_6294190bf7d2_63 : Rule :=
  ⟨"业主、物业使用人", .duty, "遵守法律、法规和规章的规定以及管理规约的约定，按照规划用途合理、安全使用物业"⟩
theorem rule_6294190bf7d2_63 (e : Evidence) :
    (review check_6294190bf7d2_63 e = present check_6294190bf7d2_63.mode ↔ eligible check_6294190bf7d2_63 e ∧
      e.confirms check_6294190bf7d2_63.conduct = .yes ∧ e.refutes check_6294190bf7d2_63.conduct = .no) ∧
    (review check_6294190bf7d2_63 e = absent check_6294190bf7d2_63.mode ↔ eligible check_6294190bf7d2_63 e ∧
      e.confirms check_6294190bf7d2_63.conduct = .no ∧ e.refutes check_6294190bf7d2_63.conduct = .yes) ∧
    (review check_6294190bf7d2_63 e = .conflict ↔ eligible check_6294190bf7d2_63 e ∧
      e.confirms check_6294190bf7d2_63.conduct = .yes ∧ e.refutes check_6294190bf7d2_63.conduct = .yes) :=
  outcomes check_6294190bf7d2_63 e
example : tests check_6294190bf7d2_63 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第三十九条（节选）　新建排放重点污染物的工业项目应当进入工业集聚区。
应为事项正反记录核对
-/
def check_99ecb89ee271_39 : Rule :=
  ⟨"新建排放重点污染物的工业项目", .duty, "进入工业集聚区"⟩
theorem rule_99ecb89ee271_39 (e : Evidence) :
    (review check_99ecb89ee271_39 e = present check_99ecb89ee271_39.mode ↔ eligible check_99ecb89ee271_39 e ∧
      e.confirms check_99ecb89ee271_39.conduct = .yes ∧ e.refutes check_99ecb89ee271_39.conduct = .no) ∧
    (review check_99ecb89ee271_39 e = absent check_99ecb89ee271_39.mode ↔ eligible check_99ecb89ee271_39 e ∧
      e.confirms check_99ecb89ee271_39.conduct = .no ∧ e.refutes check_99ecb89ee271_39.conduct = .yes) ∧
    (review check_99ecb89ee271_39 e = .conflict ↔ eligible check_99ecb89ee271_39 e ∧
      e.confirms check_99ecb89ee271_39.conduct = .yes ∧ e.refutes check_99ecb89ee271_39.conduct = .yes) :=
  outcomes check_99ecb89ee271_39 e
example : tests check_99ecb89ee271_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第二十五条（节选）　专职从事学会和科协基层组织工作的人员所在单位，应当将该人员从事学会和科协基层组织工作的业绩视为其本职工作业绩，在行政职务晋升、专业技术职务评聘和工资福利、社会保险等待遇上，与其他在职同类工作人员同等对待。
应为事项正反记录核对
-/
def check_bd5939e331e1_25 : Rule :=
  ⟨"专职从事学会和科协基层组织工作的人员所在单位，", .duty, "将该人员从事学会和科协基层组织工作的业绩视为其本职工作业绩，在行政职务晋升、专业技术职务评聘和工资福利、社会保险等待遇上，与其他在职同类工作人员同等对待"⟩
theorem rule_bd5939e331e1_25 (e : Evidence) :
    (review check_bd5939e331e1_25 e = present check_bd5939e331e1_25.mode ↔ eligible check_bd5939e331e1_25 e ∧
      e.confirms check_bd5939e331e1_25.conduct = .yes ∧ e.refutes check_bd5939e331e1_25.conduct = .no) ∧
    (review check_bd5939e331e1_25 e = absent check_bd5939e331e1_25.mode ↔ eligible check_bd5939e331e1_25 e ∧
      e.confirms check_bd5939e331e1_25.conduct = .no ∧ e.refutes check_bd5939e331e1_25.conduct = .yes) ∧
    (review check_bd5939e331e1_25 e = .conflict ↔ eligible check_bd5939e331e1_25 e ∧
      e.confirms check_bd5939e331e1_25.conduct = .yes ∧ e.refutes check_bd5939e331e1_25.conduct = .yes) :=
  outcomes check_bd5939e331e1_25 e
example : tests check_bd5939e331e1_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915a1586151307
原文节选
第十六条（节选）　家庭成员应当关心老年人的心理健康和精神需求。
应为事项正反记录核对
-/
def check_5022c4c628c6_16 : Rule :=
  ⟨"家庭成员", .duty, "关心老年人的心理健康和精神需求"⟩
theorem rule_5022c4c628c6_16 (e : Evidence) :
    (review check_5022c4c628c6_16 e = present check_5022c4c628c6_16.mode ↔ eligible check_5022c4c628c6_16 e ∧
      e.confirms check_5022c4c628c6_16.conduct = .yes ∧ e.refutes check_5022c4c628c6_16.conduct = .no) ∧
    (review check_5022c4c628c6_16 e = absent check_5022c4c628c6_16.mode ↔ eligible check_5022c4c628c6_16 e ∧
      e.confirms check_5022c4c628c6_16.conduct = .no ∧ e.refutes check_5022c4c628c6_16.conduct = .yes) ∧
    (review check_5022c4c628c6_16 e = .conflict ↔ eligible check_5022c4c628c6_16 e ∧
      e.confirms check_5022c4c628c6_16.conduct = .yes ∧ e.refutes check_5022c4c628c6_16.conduct = .yes) :=
  outcomes check_5022c4c628c6_16 e
example : tests check_5022c4c628c6_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第三十八条（节选）　鼓励支持公众参与红色资源保护传承利用相关志愿服务活动，有关部门和单位应当为志愿服务活动提供指导和便利。
应为事项正反记录核对
-/
def check_de3c6091d0b1_38 : Rule :=
  ⟨"鼓励支持公众参与红色资源保护传承利用相关志愿服务活动，有关部门和单位", .duty, "为志愿服务活动提供指导和便利"⟩
theorem rule_de3c6091d0b1_38 (e : Evidence) :
    (review check_de3c6091d0b1_38 e = present check_de3c6091d0b1_38.mode ↔ eligible check_de3c6091d0b1_38 e ∧
      e.confirms check_de3c6091d0b1_38.conduct = .yes ∧ e.refutes check_de3c6091d0b1_38.conduct = .no) ∧
    (review check_de3c6091d0b1_38 e = absent check_de3c6091d0b1_38.mode ↔ eligible check_de3c6091d0b1_38 e ∧
      e.confirms check_de3c6091d0b1_38.conduct = .no ∧ e.refutes check_de3c6091d0b1_38.conduct = .yes) ∧
    (review check_de3c6091d0b1_38 e = .conflict ↔ eligible check_de3c6091d0b1_38 e ∧
      e.confirms check_de3c6091d0b1_38.conduct = .yes ∧ e.refutes check_de3c6091d0b1_38.conduct = .yes) :=
  outcomes check_de3c6091d0b1_38 e
example : tests check_de3c6091d0b1_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第十五条（节选）　统计调查项目的组织实施机关，应当在调查前就统计调查对象的法定填报义务、统计调查表的指标含义和有关填报要求，向统计调查对象作出书面说明。
应为事项正反记录核对
-/
def check_5cb2b48239ab_15 : Rule :=
  ⟨"统计调查项目的组织实施机关，", .duty, "在调查前就统计调查对象的法定填报义务、统计调查表的指标含义和有关填报要求，向统计调查对象作出书面说明"⟩
theorem rule_5cb2b48239ab_15 (e : Evidence) :
    (review check_5cb2b48239ab_15 e = present check_5cb2b48239ab_15.mode ↔ eligible check_5cb2b48239ab_15 e ∧
      e.confirms check_5cb2b48239ab_15.conduct = .yes ∧ e.refutes check_5cb2b48239ab_15.conduct = .no) ∧
    (review check_5cb2b48239ab_15 e = absent check_5cb2b48239ab_15.mode ↔ eligible check_5cb2b48239ab_15 e ∧
      e.confirms check_5cb2b48239ab_15.conduct = .no ∧ e.refutes check_5cb2b48239ab_15.conduct = .yes) ∧
    (review check_5cb2b48239ab_15 e = .conflict ↔ eligible check_5cb2b48239ab_15 e ∧
      e.confirms check_5cb2b48239ab_15.conduct = .yes ∧ e.refutes check_5cb2b48239ab_15.conduct = .yes) :=
  outcomes check_5cb2b48239ab_15 e
example : tests check_5cb2b48239ab_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第十三条（节选）　农业农村部门应当建立牧草良种基地。
应为事项正反记录核对
-/
def check_e9f8a6ff89a5_13 : Rule :=
  ⟨"农业农村部门", .duty, "建立牧草良种基地"⟩
theorem rule_e9f8a6ff89a5_13 (e : Evidence) :
    (review check_e9f8a6ff89a5_13 e = present check_e9f8a6ff89a5_13.mode ↔ eligible check_e9f8a6ff89a5_13 e ∧
      e.confirms check_e9f8a6ff89a5_13.conduct = .yes ∧ e.refutes check_e9f8a6ff89a5_13.conduct = .no) ∧
    (review check_e9f8a6ff89a5_13 e = absent check_e9f8a6ff89a5_13.mode ↔ eligible check_e9f8a6ff89a5_13 e ∧
      e.confirms check_e9f8a6ff89a5_13.conduct = .no ∧ e.refutes check_e9f8a6ff89a5_13.conduct = .yes) ∧
    (review check_e9f8a6ff89a5_13 e = .conflict ↔ eligible check_e9f8a6ff89a5_13 e ∧
      e.confirms check_e9f8a6ff89a5_13.conduct = .yes ∧ e.refutes check_e9f8a6ff89a5_13.conduct = .yes) :=
  outcomes check_e9f8a6ff89a5_13 e
example : tests check_e9f8a6ff89a5_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32909a719eb
原文节选
第二十三条（节选）　因再生水水量不足确需在城镇公共供水管网取水的，应当在指定地点取水，并计量缴费。
应为事项正反记录核对
-/
def check_ee156d4894e9_23 : Rule :=
  ⟨"因再生水水量不足确需在城镇公共供水管网取水的，", .duty, "在指定地点取水，并计量缴费"⟩
theorem rule_ee156d4894e9_23 (e : Evidence) :
    (review check_ee156d4894e9_23 e = present check_ee156d4894e9_23.mode ↔ eligible check_ee156d4894e9_23 e ∧
      e.confirms check_ee156d4894e9_23.conduct = .yes ∧ e.refutes check_ee156d4894e9_23.conduct = .no) ∧
    (review check_ee156d4894e9_23 e = absent check_ee156d4894e9_23.mode ↔ eligible check_ee156d4894e9_23 e ∧
      e.confirms check_ee156d4894e9_23.conduct = .no ∧ e.refutes check_ee156d4894e9_23.conduct = .yes) ∧
    (review check_ee156d4894e9_23 e = .conflict ↔ eligible check_ee156d4894e9_23 e ∧
      e.confirms check_ee156d4894e9_23.conduct = .yes ∧ e.refutes check_ee156d4894e9_23.conduct = .yes) :=
  outcomes check_ee156d4894e9_23 e
example : tests check_ee156d4894e9_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第四十四条（节选）　道路养护施工单位在高等级公路上进行施工、维修、养护作业时，应当遵守国家规定的安全作业规程。
应为事项正反记录核对
-/
def check_38af5d638033_44 : Rule :=
  ⟨"道路养护施工单位在高等级公路上进行施工、维修、养护作业时，", .duty, "遵守国家规定的安全作业规程"⟩
theorem rule_38af5d638033_44 (e : Evidence) :
    (review check_38af5d638033_44 e = present check_38af5d638033_44.mode ↔ eligible check_38af5d638033_44 e ∧
      e.confirms check_38af5d638033_44.conduct = .yes ∧ e.refutes check_38af5d638033_44.conduct = .no) ∧
    (review check_38af5d638033_44 e = absent check_38af5d638033_44.mode ↔ eligible check_38af5d638033_44 e ∧
      e.confirms check_38af5d638033_44.conduct = .no ∧ e.refutes check_38af5d638033_44.conduct = .yes) ∧
    (review check_38af5d638033_44 e = .conflict ↔ eligible check_38af5d638033_44 e ∧
      e.confirms check_38af5d638033_44.conduct = .yes ∧ e.refutes check_38af5d638033_44.conduct = .yes) :=
  outcomes check_38af5d638033_44 e
example : tests check_38af5d638033_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第二条（节选）　在本省行政区域内从事道路运输经营、道路运输相关业务以及道路运输管理的，应当遵守本条例。
应为事项正反记录核对
-/
def check_af7c70afe5e8_2 : Rule :=
  ⟨"在本省行政区域内从事道路运输经营、道路运输相关业务以及道路运输管理的，", .duty, "遵守本条例"⟩
theorem rule_af7c70afe5e8_2 (e : Evidence) :
    (review check_af7c70afe5e8_2 e = present check_af7c70afe5e8_2.mode ↔ eligible check_af7c70afe5e8_2 e ∧
      e.confirms check_af7c70afe5e8_2.conduct = .yes ∧ e.refutes check_af7c70afe5e8_2.conduct = .no) ∧
    (review check_af7c70afe5e8_2 e = absent check_af7c70afe5e8_2.mode ↔ eligible check_af7c70afe5e8_2 e ∧
      e.confirms check_af7c70afe5e8_2.conduct = .no ∧ e.refutes check_af7c70afe5e8_2.conduct = .yes) ∧
    (review check_af7c70afe5e8_2 e = .conflict ↔ eligible check_af7c70afe5e8_2 e ∧
      e.confirms check_af7c70afe5e8_2.conduct = .yes ∧ e.refutes check_af7c70afe5e8_2.conduct = .yes) :=
  outcomes check_af7c70afe5e8_2 e
example : tests check_af7c70afe5e8_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第四十条（节选）　道路运输管理机构依照法定权限和程序对道路运输经营及道路运输相关业务进行监督检查，道路运输及道路运输相关业务经营者应当接受、配合。
应为事项正反记录核对
-/
def check_af7c70afe5e8_40 : Rule :=
  ⟨"道路运输管理机构依照法定权限和程序对道路运输经营及道路运输相关业务进行监督检查，道路运输及道路运输相关业务经营者", .duty, "接受、配合"⟩
theorem rule_af7c70afe5e8_40 (e : Evidence) :
    (review check_af7c70afe5e8_40 e = present check_af7c70afe5e8_40.mode ↔ eligible check_af7c70afe5e8_40 e ∧
      e.confirms check_af7c70afe5e8_40.conduct = .yes ∧ e.refutes check_af7c70afe5e8_40.conduct = .no) ∧
    (review check_af7c70afe5e8_40 e = absent check_af7c70afe5e8_40.mode ↔ eligible check_af7c70afe5e8_40 e ∧
      e.confirms check_af7c70afe5e8_40.conduct = .no ∧ e.refutes check_af7c70afe5e8_40.conduct = .yes) ∧
    (review check_af7c70afe5e8_40 e = .conflict ↔ eligible check_af7c70afe5e8_40 e ∧
      e.confirms check_af7c70afe5e8_40.conduct = .yes ∧ e.refutes check_af7c70afe5e8_40.conduct = .yes) :=
  outcomes check_af7c70afe5e8_40 e
example : tests check_af7c70afe5e8_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第三条（节选）　长征国家文化公园的保护、建设、利用和管理应当坚持保护优先、强化传承，文化引领、科学规划，统筹推进、社会参与的原则。
应为事项正反记录核对
-/
def check_19b0f537fac5_3 : Rule :=
  ⟨"长征国家文化公园的保护、建设、利用和管理", .duty, "坚持保护优先、强化传承，文化引领、科学规划，统筹推进、社会参与的原则"⟩
theorem rule_19b0f537fac5_3 (e : Evidence) :
    (review check_19b0f537fac5_3 e = present check_19b0f537fac5_3.mode ↔ eligible check_19b0f537fac5_3 e ∧
      e.confirms check_19b0f537fac5_3.conduct = .yes ∧ e.refutes check_19b0f537fac5_3.conduct = .no) ∧
    (review check_19b0f537fac5_3 e = absent check_19b0f537fac5_3.mode ↔ eligible check_19b0f537fac5_3 e ∧
      e.confirms check_19b0f537fac5_3.conduct = .no ∧ e.refutes check_19b0f537fac5_3.conduct = .yes) ∧
    (review check_19b0f537fac5_3 e = .conflict ↔ eligible check_19b0f537fac5_3 e ∧
      e.confirms check_19b0f537fac5_3.conduct = .yes ∧ e.refutes check_19b0f537fac5_3.conduct = .yes) :=
  outcomes check_19b0f537fac5_3 e
example : tests check_19b0f537fac5_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第三条（节选）　预算审查监督应当按照完整、规范、公开、注重公平和效率的原则进行。
应为事项正反记录核对
-/
def check_143ab9313683_3 : Rule :=
  ⟨"预算审查监督", .duty, "按照完整、规范、公开、注重公平和效率的原则进行"⟩
theorem rule_143ab9313683_3 (e : Evidence) :
    (review check_143ab9313683_3 e = present check_143ab9313683_3.mode ↔ eligible check_143ab9313683_3 e ∧
      e.confirms check_143ab9313683_3.conduct = .yes ∧ e.refutes check_143ab9313683_3.conduct = .no) ∧
    (review check_143ab9313683_3 e = absent check_143ab9313683_3.mode ↔ eligible check_143ab9313683_3 e ∧
      e.confirms check_143ab9313683_3.conduct = .no ∧ e.refutes check_143ab9313683_3.conduct = .yes) ∧
    (review check_143ab9313683_3 e = .conflict ↔ eligible check_143ab9313683_3 e ∧
      e.confirms check_143ab9313683_3.conduct = .yes ∧ e.refutes check_143ab9313683_3.conduct = .yes) :=
  outcomes check_143ab9313683_3 e
example : tests check_143ab9313683_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a444a6d2a
原文节选
第三十五条（节选）　各部门、各单位应当按照国务院、省有关规定，严格控制不同预算科目、预算级次或者项目间的预算资金的调剂使用。
应为事项正反记录核对
-/
def check_143ab9313683_35 : Rule :=
  ⟨"各部门、各单位", .duty, "按照国务院、省有关规定，严格控制不同预算科目、预算级次或者项目间的预算资金的调剂使用"⟩
theorem rule_143ab9313683_35 (e : Evidence) :
    (review check_143ab9313683_35 e = present check_143ab9313683_35.mode ↔ eligible check_143ab9313683_35 e ∧
      e.confirms check_143ab9313683_35.conduct = .yes ∧ e.refutes check_143ab9313683_35.conduct = .no) ∧
    (review check_143ab9313683_35 e = absent check_143ab9313683_35.mode ↔ eligible check_143ab9313683_35 e ∧
      e.confirms check_143ab9313683_35.conduct = .no ∧ e.refutes check_143ab9313683_35.conduct = .yes) ∧
    (review check_143ab9313683_35 e = .conflict ↔ eligible check_143ab9313683_35 e ∧
      e.confirms check_143ab9313683_35.conduct = .yes ∧ e.refutes check_143ab9313683_35.conduct = .yes) :=
  outcomes check_143ab9313683_35 e
example : tests check_143ab9313683_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第二十四条（节选）　进入批发市场销售食用农产品的生产经营者，应当提供食用农产品承诺达标合格证或者批发市场出具的统一格式的销售单据或者其他合格证明。
应为事项正反记录核对
-/
def check_fe71c29d6ed8_24 : Rule :=
  ⟨"进入批发市场销售食用农产品的生产经营者，", .duty, "提供食用农产品承诺达标合格证或者批发市场出具的统一格式的销售单据或者其他合格证明"⟩
theorem rule_fe71c29d6ed8_24 (e : Evidence) :
    (review check_fe71c29d6ed8_24 e = present check_fe71c29d6ed8_24.mode ↔ eligible check_fe71c29d6ed8_24 e ∧
      e.confirms check_fe71c29d6ed8_24.conduct = .yes ∧ e.refutes check_fe71c29d6ed8_24.conduct = .no) ∧
    (review check_fe71c29d6ed8_24 e = absent check_fe71c29d6ed8_24.mode ↔ eligible check_fe71c29d6ed8_24 e ∧
      e.confirms check_fe71c29d6ed8_24.conduct = .no ∧ e.refutes check_fe71c29d6ed8_24.conduct = .yes) ∧
    (review check_fe71c29d6ed8_24 e = .conflict ↔ eligible check_fe71c29d6ed8_24 e ∧
      e.confirms check_fe71c29d6ed8_24.conduct = .yes ∧ e.refutes check_fe71c29d6ed8_24.conduct = .yes) :=
  outcomes check_fe71c29d6ed8_24 e
example : tests check_fe71c29d6ed8_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第六十四条（节选）　网络交易的食品有保鲜、保温、冷藏或者冷冻等特殊贮存条件要求的，入网食品生产经营者应当采取能够保证食品安全的贮存、运输措施，或者委托具备相应贮存、运输能力的企业贮存、配送。
应为事项正反记录核对
-/
def check_fe71c29d6ed8_64 : Rule :=
  ⟨"网络交易的食品有保鲜、保温、冷藏或者冷冻等特殊贮存条件要求的，入网食品生产经营者", .duty, "采取能够保证食品安全的贮存、运输措施，或者委托具备相应贮存、运输能力的企业贮存、配送"⟩
theorem rule_fe71c29d6ed8_64 (e : Evidence) :
    (review check_fe71c29d6ed8_64 e = present check_fe71c29d6ed8_64.mode ↔ eligible check_fe71c29d6ed8_64 e ∧
      e.confirms check_fe71c29d6ed8_64.conduct = .yes ∧ e.refutes check_fe71c29d6ed8_64.conduct = .no) ∧
    (review check_fe71c29d6ed8_64 e = absent check_fe71c29d6ed8_64.mode ↔ eligible check_fe71c29d6ed8_64 e ∧
      e.confirms check_fe71c29d6ed8_64.conduct = .no ∧ e.refutes check_fe71c29d6ed8_64.conduct = .yes) ∧
    (review check_fe71c29d6ed8_64 e = .conflict ↔ eligible check_fe71c29d6ed8_64 e ∧
      e.confirms check_fe71c29d6ed8_64.conduct = .yes ∧ e.refutes check_fe71c29d6ed8_64.conduct = .yes) :=
  outcomes check_fe71c29d6ed8_64 e
example : tests check_fe71c29d6ed8_64 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第五条（节选）　高速公路经营者从事高速公路养护、收费和其他经营服务等活动应当依法进行。
应为事项正反记录核对
-/
def check_286b61528f3a_5 : Rule :=
  ⟨"高速公路经营者从事高速公路养护、收费和其他经营服务等活动", .duty, "依法进行"⟩
theorem rule_286b61528f3a_5 (e : Evidence) :
    (review check_286b61528f3a_5 e = present check_286b61528f3a_5.mode ↔ eligible check_286b61528f3a_5 e ∧
      e.confirms check_286b61528f3a_5.conduct = .yes ∧ e.refutes check_286b61528f3a_5.conduct = .no) ∧
    (review check_286b61528f3a_5 e = absent check_286b61528f3a_5.mode ↔ eligible check_286b61528f3a_5 e ∧
      e.confirms check_286b61528f3a_5.conduct = .no ∧ e.refutes check_286b61528f3a_5.conduct = .yes) ∧
    (review check_286b61528f3a_5 e = .conflict ↔ eligible check_286b61528f3a_5 e ∧
      e.confirms check_286b61528f3a_5.conduct = .yes ∧ e.refutes check_286b61528f3a_5.conduct = .yes) :=
  outcomes check_286b61528f3a_5 e
example : tests check_286b61528f3a_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《贵州省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1167b31a1173
原文节选
第十四条（节选）　高速公路经营者应当向交纳车辆通行费的车辆出具合法有效的收费票据。
应为事项正反记录核对
-/
def check_286b61528f3a_14 : Rule :=
  ⟨"高速公路经营者", .duty, "向交纳车辆通行费的车辆出具合法有效的收费票据"⟩
theorem rule_286b61528f3a_14 (e : Evidence) :
    (review check_286b61528f3a_14 e = present check_286b61528f3a_14.mode ↔ eligible check_286b61528f3a_14 e ∧
      e.confirms check_286b61528f3a_14.conduct = .yes ∧ e.refutes check_286b61528f3a_14.conduct = .no) ∧
    (review check_286b61528f3a_14 e = absent check_286b61528f3a_14.mode ↔ eligible check_286b61528f3a_14 e ∧
      e.confirms check_286b61528f3a_14.conduct = .no ∧ e.refutes check_286b61528f3a_14.conduct = .yes) ∧
    (review check_286b61528f3a_14 e = .conflict ↔ eligible check_286b61528f3a_14 e ∧
      e.confirms check_286b61528f3a_14.conduct = .yes ∧ e.refutes check_286b61528f3a_14.conduct = .yes) :=
  outcomes check_286b61528f3a_14 e
example : tests check_286b61528f3a_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
