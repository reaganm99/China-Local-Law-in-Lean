import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第二十三条（节选）　对供承办单位研究参阅的代表建议、批评和意见,承办单位可以主动与代表联系沟通,说明有关工作情况。
可选事项正反记录核对
-/
def check_4a7ff8c618e2_23 : Rule :=
  ⟨"对供承办单位研究参阅的代表建议、批评和意见,承办单位", .choice, "主动与代表联系沟通,说明有关工作情况"⟩
theorem rule_4a7ff8c618e2_23 (e : Evidence) :
    (review check_4a7ff8c618e2_23 e = present check_4a7ff8c618e2_23.mode ↔ eligible check_4a7ff8c618e2_23 e ∧
      e.confirms check_4a7ff8c618e2_23.conduct = .yes ∧ e.refutes check_4a7ff8c618e2_23.conduct = .no) ∧
    (review check_4a7ff8c618e2_23 e = absent check_4a7ff8c618e2_23.mode ↔ eligible check_4a7ff8c618e2_23 e ∧
      e.confirms check_4a7ff8c618e2_23.conduct = .no ∧ e.refutes check_4a7ff8c618e2_23.conduct = .yes) ∧
    (review check_4a7ff8c618e2_23 e = .conflict ↔ eligible check_4a7ff8c618e2_23 e ∧
      e.confirms check_4a7ff8c618e2_23.conduct = .yes ∧ e.refutes check_4a7ff8c618e2_23.conduct = .yes) :=
  outcomes check_4a7ff8c618e2_23 e
example : tests check_4a7ff8c618e2_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
原文节选
第二十六条（节选）　行政机关、审判机关、检察机关应当严格按照法定程序办理公益诉讼案件。
应为事项正反记录核对
-/
def check_8d9f8ee866f8_26 : Rule :=
  ⟨"行政机关、审判机关、检察机关", .duty, "严格按照法定程序办理公益诉讼案件"⟩
theorem rule_8d9f8ee866f8_26 (e : Evidence) :
    (review check_8d9f8ee866f8_26 e = present check_8d9f8ee866f8_26.mode ↔ eligible check_8d9f8ee866f8_26 e ∧
      e.confirms check_8d9f8ee866f8_26.conduct = .yes ∧ e.refutes check_8d9f8ee866f8_26.conduct = .no) ∧
    (review check_8d9f8ee866f8_26 e = absent check_8d9f8ee866f8_26.mode ↔ eligible check_8d9f8ee866f8_26 e ∧
      e.confirms check_8d9f8ee866f8_26.conduct = .no ∧ e.refutes check_8d9f8ee866f8_26.conduct = .yes) ∧
    (review check_8d9f8ee866f8_26 e = .conflict ↔ eligible check_8d9f8ee866f8_26 e ∧
      e.confirms check_8d9f8ee866f8_26.conduct = .yes ∧ e.refutes check_8d9f8ee866f8_26.conduct = .yes) :=
  outcomes check_8d9f8ee866f8_26 e
example : tests check_8d9f8ee866f8_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第七条（节选）　法规草案应当符合经济社会发展规律和立法规律，从实际出发，体现地方特色，有利于促进科学发展和全面深化改革。
应为事项正反记录核对
-/
def check_1d20e7b2c661_7 : Rule :=
  ⟨"法规草案", .duty, "符合经济社会发展规律和立法规律，从实际出发，体现地方特色，有利于促进科学发展和全面深化改革"⟩
theorem rule_1d20e7b2c661_7 (e : Evidence) :
    (review check_1d20e7b2c661_7 e = present check_1d20e7b2c661_7.mode ↔ eligible check_1d20e7b2c661_7 e ∧
      e.confirms check_1d20e7b2c661_7.conduct = .yes ∧ e.refutes check_1d20e7b2c661_7.conduct = .no) ∧
    (review check_1d20e7b2c661_7 e = absent check_1d20e7b2c661_7.mode ↔ eligible check_1d20e7b2c661_7 e ∧
      e.confirms check_1d20e7b2c661_7.conduct = .no ∧ e.refutes check_1d20e7b2c661_7.conduct = .yes) ∧
    (review check_1d20e7b2c661_7 e = .conflict ↔ eligible check_1d20e7b2c661_7 e ∧
      e.confirms check_1d20e7b2c661_7.conduct = .yes ∧ e.refutes check_1d20e7b2c661_7.conduct = .yes) :=
  outcomes check_1d20e7b2c661_7 e
example : tests check_1d20e7b2c661_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第九条（节选）　省人民代表大会常务委员会在省人民代表大会会议举行的一个月前，应当将会议日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的法规草案及有关材料发给代表。
应为事项正反记录核对
-/
def check_e331197abdc3_9 : Rule :=
  ⟨"省人民代表大会常务委员会在省人民代表大会会议举行的一个月前，", .duty, "将会议日期和建议会议讨论的主要事项通知代表，并将准备提请会议审议的法规草案及有关材料发给代表"⟩
theorem rule_e331197abdc3_9 (e : Evidence) :
    (review check_e331197abdc3_9 e = present check_e331197abdc3_9.mode ↔ eligible check_e331197abdc3_9 e ∧
      e.confirms check_e331197abdc3_9.conduct = .yes ∧ e.refutes check_e331197abdc3_9.conduct = .no) ∧
    (review check_e331197abdc3_9 e = absent check_e331197abdc3_9.mode ↔ eligible check_e331197abdc3_9 e ∧
      e.confirms check_e331197abdc3_9.conduct = .no ∧ e.refutes check_e331197abdc3_9.conduct = .yes) ∧
    (review check_e331197abdc3_9 e = .conflict ↔ eligible check_e331197abdc3_9 e ∧
      e.confirms check_e331197abdc3_9.conduct = .yes ∧ e.refutes check_e331197abdc3_9.conduct = .yes) :=
  outcomes check_e331197abdc3_9 e
example : tests check_e331197abdc3_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874e80132d0
原文节选
第七条（节选）　经营者应当执行依法制定的政府指导价、政府定价和法定的价格干预措施、紧急措施。
应为事项正反记录核对
-/
def check_5c978e7381f0_7 : Rule :=
  ⟨"经营者", .duty, "执行依法制定的政府指导价、政府定价和法定的价格干预措施、紧急措施"⟩
theorem rule_5c978e7381f0_7 (e : Evidence) :
    (review check_5c978e7381f0_7 e = present check_5c978e7381f0_7.mode ↔ eligible check_5c978e7381f0_7 e ∧
      e.confirms check_5c978e7381f0_7.conduct = .yes ∧ e.refutes check_5c978e7381f0_7.conduct = .no) ∧
    (review check_5c978e7381f0_7 e = absent check_5c978e7381f0_7.mode ↔ eligible check_5c978e7381f0_7 e ∧
      e.confirms check_5c978e7381f0_7.conduct = .no ∧ e.refutes check_5c978e7381f0_7.conduct = .yes) ∧
    (review check_5c978e7381f0_7 e = .conflict ↔ eligible check_5c978e7381f0_7 e ∧
      e.confirms check_5c978e7381f0_7.conduct = .yes ∧ e.refutes check_5c978e7381f0_7.conduct = .yes) :=
  outcomes check_5c978e7381f0_7 e
example : tests check_5c978e7381f0_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第三条（节选）　企业民主管理应当坚持以人为本、和谐共赢、合法有序、公开公正和保护商业秘密的原则。
应为事项正反记录核对
-/
def check_0137303619b7_3 : Rule :=
  ⟨"企业民主管理", .duty, "坚持以人为本、和谐共赢、合法有序、公开公正和保护商业秘密的原则"⟩
theorem rule_0137303619b7_3 (e : Evidence) :
    (review check_0137303619b7_3 e = present check_0137303619b7_3.mode ↔ eligible check_0137303619b7_3 e ∧
      e.confirms check_0137303619b7_3.conduct = .yes ∧ e.refutes check_0137303619b7_3.conduct = .no) ∧
    (review check_0137303619b7_3 e = absent check_0137303619b7_3.mode ↔ eligible check_0137303619b7_3 e ∧
      e.confirms check_0137303619b7_3.conduct = .no ∧ e.refutes check_0137303619b7_3.conduct = .yes) ∧
    (review check_0137303619b7_3 e = .conflict ↔ eligible check_0137303619b7_3 e ∧
      e.confirms check_0137303619b7_3.conduct = .yes ∧ e.refutes check_0137303619b7_3.conduct = .yes) :=
  outcomes check_0137303619b7_3 e
example : tests check_0137303619b7_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省企业职工职业技能竞赛促进条例》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e403fd42eb1
原文节选
第十五条（节选）　设区的市、县级人民政府及其有关部门和群团组织应当按照各自职责和事权，结合实际制定促进企业职工职业技能竞赛开展的支持保障政策。
应为事项正反记录核对
-/
def check_a2bb8f6914d8_15 : Rule :=
  ⟨"设区的市、县级人民政府及其有关部门和群团组织", .duty, "按照各自职责和事权，结合实际制定促进企业职工职业技能竞赛开展的支持保障政策"⟩
theorem rule_a2bb8f6914d8_15 (e : Evidence) :
    (review check_a2bb8f6914d8_15 e = present check_a2bb8f6914d8_15.mode ↔ eligible check_a2bb8f6914d8_15 e ∧
      e.confirms check_a2bb8f6914d8_15.conduct = .yes ∧ e.refutes check_a2bb8f6914d8_15.conduct = .no) ∧
    (review check_a2bb8f6914d8_15 e = absent check_a2bb8f6914d8_15.mode ↔ eligible check_a2bb8f6914d8_15 e ∧
      e.confirms check_a2bb8f6914d8_15.conduct = .no ∧ e.refutes check_a2bb8f6914d8_15.conduct = .yes) ∧
    (review check_a2bb8f6914d8_15 e = .conflict ↔ eligible check_a2bb8f6914d8_15 e ∧
      e.confirms check_a2bb8f6914d8_15.conduct = .yes ∧ e.refutes check_a2bb8f6914d8_15.conduct = .yes) :=
  outcomes check_a2bb8f6914d8_15 e
example : tests check_a2bb8f6914d8_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第十四条（节选）　企业应当保障协商代表履行职责必要的工作条件和工作时间。
应为事项正反记录核对
-/
def check_2e375e61cdda_14 : Rule :=
  ⟨"企业", .duty, "保障协商代表履行职责必要的工作条件和工作时间"⟩
theorem rule_2e375e61cdda_14 (e : Evidence) :
    (review check_2e375e61cdda_14 e = present check_2e375e61cdda_14.mode ↔ eligible check_2e375e61cdda_14 e ∧
      e.confirms check_2e375e61cdda_14.conduct = .yes ∧ e.refutes check_2e375e61cdda_14.conduct = .no) ∧
    (review check_2e375e61cdda_14 e = absent check_2e375e61cdda_14.mode ↔ eligible check_2e375e61cdda_14 e ∧
      e.confirms check_2e375e61cdda_14.conduct = .no ∧ e.refutes check_2e375e61cdda_14.conduct = .yes) ∧
    (review check_2e375e61cdda_14 e = .conflict ↔ eligible check_2e375e61cdda_14 e ∧
      e.confirms check_2e375e61cdda_14.conduct = .yes ∧ e.refutes check_2e375e61cdda_14.conduct = .yes) :=
  outcomes check_2e375e61cdda_14 e
example : tests check_2e375e61cdda_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第十九条（节选）　实行计件工资的企业，应当协商确定劳动定额和计件单价。
应为事项正反记录核对
-/
def check_2e375e61cdda_19 : Rule :=
  ⟨"实行计件工资的企业，", .duty, "协商确定劳动定额和计件单价"⟩
theorem rule_2e375e61cdda_19 (e : Evidence) :
    (review check_2e375e61cdda_19 e = present check_2e375e61cdda_19.mode ↔ eligible check_2e375e61cdda_19 e ∧
      e.confirms check_2e375e61cdda_19.conduct = .yes ∧ e.refutes check_2e375e61cdda_19.conduct = .no) ∧
    (review check_2e375e61cdda_19 e = absent check_2e375e61cdda_19.mode ↔ eligible check_2e375e61cdda_19 e ∧
      e.confirms check_2e375e61cdda_19.conduct = .no ∧ e.refutes check_2e375e61cdda_19.conduct = .yes) ∧
    (review check_2e375e61cdda_19 e = .conflict ↔ eligible check_2e375e61cdda_19 e ∧
      e.confirms check_2e375e61cdda_19.conduct = .yes ∧ e.refutes check_2e375e61cdda_19.conduct = .yes) :=
  outcomes check_2e375e61cdda_19 e
example : tests check_2e375e61cdda_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第三十二条（节选）　组织编制并公布口岸收费目录，口岸经营服务企业不得在目录以外收取费用。
禁止事项正反记录核对
-/
def check_3fa898fd068d_32 : Rule :=
  ⟨"组织编制并公布口岸收费目录，口岸经营服务企业", .ban, "在目录以外收取费用"⟩
theorem rule_3fa898fd068d_32 (e : Evidence) :
    (review check_3fa898fd068d_32 e = present check_3fa898fd068d_32.mode ↔ eligible check_3fa898fd068d_32 e ∧
      e.confirms check_3fa898fd068d_32.conduct = .yes ∧ e.refutes check_3fa898fd068d_32.conduct = .no) ∧
    (review check_3fa898fd068d_32 e = absent check_3fa898fd068d_32.mode ↔ eligible check_3fa898fd068d_32 e ∧
      e.confirms check_3fa898fd068d_32.conduct = .no ∧ e.refutes check_3fa898fd068d_32.conduct = .yes) ∧
    (review check_3fa898fd068d_32 e = .conflict ↔ eligible check_3fa898fd068d_32 e ∧
      e.confirms check_3fa898fd068d_32.conduct = .yes ∧ e.refutes check_3fa898fd068d_32.conduct = .yes) :=
  outcomes check_3fa898fd068d_32 e
example : tests check_3fa898fd068d_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第二十二条（节选）　省人民政府政务服务管理机构应当以清单形式明确作为行政审批条件的中介服务事项，并向社会公开。
应为事项正反记录核对
-/
def check_cf896130120c_22 : Rule :=
  ⟨"省人民政府政务服务管理机构", .duty, "以清单形式明确作为行政审批条件的中介服务事项，并向社会公开"⟩
theorem rule_cf896130120c_22 (e : Evidence) :
    (review check_cf896130120c_22 e = present check_cf896130120c_22.mode ↔ eligible check_cf896130120c_22 e ∧
      e.confirms check_cf896130120c_22.conduct = .yes ∧ e.refutes check_cf896130120c_22.conduct = .no) ∧
    (review check_cf896130120c_22 e = absent check_cf896130120c_22.mode ↔ eligible check_cf896130120c_22 e ∧
      e.confirms check_cf896130120c_22.conduct = .no ∧ e.refutes check_cf896130120c_22.conduct = .yes) ∧
    (review check_cf896130120c_22 e = .conflict ↔ eligible check_cf896130120c_22 e ∧
      e.confirms check_cf896130120c_22.conduct = .yes ∧ e.refutes check_cf896130120c_22.conduct = .yes) :=
  outcomes check_cf896130120c_22 e
example : tests check_cf896130120c_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第三十三条（节选）　省人民政府政务服务管理机构应当统筹推进全省一体化政务服务平台建设,实现与全国一体化政务服务平台对接和数据共享,及时应用先进的数字技术，保障一体化政务服务平台运行稳定、安全、高效，为行政审批便利化提供现代化手段。
应为事项正反记录核对
-/
def check_cf896130120c_33 : Rule :=
  ⟨"省人民政府政务服务管理机构", .duty, "统筹推进全省一体化政务服务平台建设,实现与全国一体化政务服务平台对接和数据共享,及时应用先进的数字技术，保障一体化政务服务平台运行稳定、安全、高效，为行政审批便利化提供现代化手段"⟩
theorem rule_cf896130120c_33 (e : Evidence) :
    (review check_cf896130120c_33 e = present check_cf896130120c_33.mode ↔ eligible check_cf896130120c_33 e ∧
      e.confirms check_cf896130120c_33.conduct = .yes ∧ e.refutes check_cf896130120c_33.conduct = .no) ∧
    (review check_cf896130120c_33 e = absent check_cf896130120c_33.mode ↔ eligible check_cf896130120c_33 e ∧
      e.confirms check_cf896130120c_33.conduct = .no ∧ e.refutes check_cf896130120c_33.conduct = .yes) ∧
    (review check_cf896130120c_33 e = .conflict ↔ eligible check_cf896130120c_33 e ∧
      e.confirms check_cf896130120c_33.conduct = .yes ∧ e.refutes check_cf896130120c_33.conduct = .yes) :=
  outcomes check_cf896130120c_33 e
example : tests check_cf896130120c_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第三十六条（节选）　行政审批部门、承担行政审批的行业主管部门应当对行政审批过程中形成的电子文件进行规范管理,按照档案管理要求及时以电子形式归档并移交。
应为事项正反记录核对
-/
def check_cf896130120c_36 : Rule :=
  ⟨"行政审批部门、承担行政审批的行业主管部门", .duty, "对行政审批过程中形成的电子文件进行规范管理,按照档案管理要求及时以电子形式归档并移交"⟩
theorem rule_cf896130120c_36 (e : Evidence) :
    (review check_cf896130120c_36 e = present check_cf896130120c_36.mode ↔ eligible check_cf896130120c_36 e ∧
      e.confirms check_cf896130120c_36.conduct = .yes ∧ e.refutes check_cf896130120c_36.conduct = .no) ∧
    (review check_cf896130120c_36 e = absent check_cf896130120c_36.mode ↔ eligible check_cf896130120c_36 e ∧
      e.confirms check_cf896130120c_36.conduct = .no ∧ e.refutes check_cf896130120c_36.conduct = .yes) ∧
    (review check_cf896130120c_36 e = .conflict ↔ eligible check_cf896130120c_36 e ∧
      e.confirms check_cf896130120c_36.conduct = .yes ∧ e.refutes check_cf896130120c_36.conduct = .yes) :=
  outcomes check_cf896130120c_36 e
example : tests check_cf896130120c_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省优化行政审批条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184080f289875cf
原文节选
第四十六条（节选）　行政审批部门、承担行政审批的行业主管部门应当通过一体化政务服务平台以及平台移动端、政务服务大厅等多种渠道为申请人提供行政许可事项办理进度查询服务。
应为事项正反记录核对
-/
def check_cf896130120c_46 : Rule :=
  ⟨"行政审批部门、承担行政审批的行业主管部门", .duty, "通过一体化政务服务平台以及平台移动端、政务服务大厅等多种渠道为申请人提供行政许可事项办理进度查询服务"⟩
theorem rule_cf896130120c_46 (e : Evidence) :
    (review check_cf896130120c_46 e = present check_cf896130120c_46.mode ↔ eligible check_cf896130120c_46 e ∧
      e.confirms check_cf896130120c_46.conduct = .yes ∧ e.refutes check_cf896130120c_46.conduct = .no) ∧
    (review check_cf896130120c_46 e = absent check_cf896130120c_46.mode ↔ eligible check_cf896130120c_46 e ∧
      e.confirms check_cf896130120c_46.conduct = .no ∧ e.refutes check_cf896130120c_46.conduct = .yes) ∧
    (review check_cf896130120c_46 e = .conflict ↔ eligible check_cf896130120c_46 e ∧
      e.confirms check_cf896130120c_46.conduct = .yes ∧ e.refutes check_cf896130120c_46.conduct = .yes) :=
  outcomes check_cf896130120c_46 e
example : tests check_cf896130120c_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第三条（节选）　企业技术创新工作应当坚持以企业为主体、政府引导和扶持、全社会共同参与的原则。
应为事项正反记录核对
-/
def check_7f143edc13b5_3 : Rule :=
  ⟨"企业技术创新工作", .duty, "坚持以企业为主体、政府引导和扶持、全社会共同参与的原则"⟩
theorem rule_7f143edc13b5_3 (e : Evidence) :
    (review check_7f143edc13b5_3 e = present check_7f143edc13b5_3.mode ↔ eligible check_7f143edc13b5_3 e ∧
      e.confirms check_7f143edc13b5_3.conduct = .yes ∧ e.refutes check_7f143edc13b5_3.conduct = .no) ∧
    (review check_7f143edc13b5_3 e = absent check_7f143edc13b5_3.mode ↔ eligible check_7f143edc13b5_3 e ∧
      e.confirms check_7f143edc13b5_3.conduct = .no ∧ e.refutes check_7f143edc13b5_3.conduct = .yes) ∧
    (review check_7f143edc13b5_3 e = .conflict ↔ eligible check_7f143edc13b5_3 e ∧
      e.confirms check_7f143edc13b5_3.conduct = .yes ∧ e.refutes check_7f143edc13b5_3.conduct = .yes) :=
  outcomes check_7f143edc13b5_3 e
example : tests check_7f143edc13b5_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第七条（节选）　本集体经济组织的农户在发包方发包土地时自愿放弃土地承包权的，应当向发包方提交有民事行为能力的家庭各成员签字确认的书面声明。
应为事项正反记录核对
-/
def check_178af47c225c_7 : Rule :=
  ⟨"本集体经济组织的农户在发包方发包土地时自愿放弃土地承包权的，", .duty, "向发包方提交有民事行为能力的家庭各成员签字确认的书面声明"⟩
theorem rule_178af47c225c_7 (e : Evidence) :
    (review check_178af47c225c_7 e = present check_178af47c225c_7.mode ↔ eligible check_178af47c225c_7 e ∧
      e.confirms check_178af47c225c_7.conduct = .yes ∧ e.refutes check_178af47c225c_7.conduct = .no) ∧
    (review check_178af47c225c_7 e = absent check_178af47c225c_7.mode ↔ eligible check_178af47c225c_7 e ∧
      e.confirms check_178af47c225c_7.conduct = .no ∧ e.refutes check_178af47c225c_7.conduct = .yes) ∧
    (review check_178af47c225c_7 e = .conflict ↔ eligible check_178af47c225c_7 e ∧
      e.confirms check_178af47c225c_7.conduct = .yes ∧ e.refutes check_178af47c225c_7.conduct = .yes) :=
  outcomes check_178af47c225c_7 e
example : tests check_178af47c225c_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第十六条（节选）　企业职工一方在与用人单位进行平等协商，订立集体合同以及工资、劳动安全卫生、女职工权益保护等专项集体合同时，应当有农民工代表参加。
应为事项正反记录核对
-/
def check_452f45bcf5e9_16 : Rule :=
  ⟨"企业职工一方在与用人单位进行平等协商，订立集体合同以及工资、劳动安全卫生、女职工权益保护等专项集体合同时，", .duty, "有农民工代表参加"⟩
theorem rule_452f45bcf5e9_16 (e : Evidence) :
    (review check_452f45bcf5e9_16 e = present check_452f45bcf5e9_16.mode ↔ eligible check_452f45bcf5e9_16 e ∧
      e.confirms check_452f45bcf5e9_16.conduct = .yes ∧ e.refutes check_452f45bcf5e9_16.conduct = .no) ∧
    (review check_452f45bcf5e9_16 e = absent check_452f45bcf5e9_16.mode ↔ eligible check_452f45bcf5e9_16 e ∧
      e.confirms check_452f45bcf5e9_16.conduct = .no ∧ e.refutes check_452f45bcf5e9_16.conduct = .yes) ∧
    (review check_452f45bcf5e9_16 e = .conflict ↔ eligible check_452f45bcf5e9_16 e ∧
      e.confirms check_452f45bcf5e9_16.conduct = .yes ∧ e.refutes check_452f45bcf5e9_16.conduct = .yes) :=
  outcomes check_452f45bcf5e9_16 e
example : tests check_452f45bcf5e9_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第四十一条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_8cc259167bfe_41 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_8cc259167bfe_41 (e : Evidence) :
    (review check_8cc259167bfe_41 e = present check_8cc259167bfe_41.mode ↔ eligible check_8cc259167bfe_41 e ∧
      e.confirms check_8cc259167bfe_41.conduct = .yes ∧ e.refutes check_8cc259167bfe_41.conduct = .no) ∧
    (review check_8cc259167bfe_41 e = absent check_8cc259167bfe_41.mode ↔ eligible check_8cc259167bfe_41 e ∧
      e.confirms check_8cc259167bfe_41.conduct = .no ∧ e.refutes check_8cc259167bfe_41.conduct = .yes) ∧
    (review check_8cc259167bfe_41 e = .conflict ↔ eligible check_8cc259167bfe_41 e ∧
      e.confirms check_8cc259167bfe_41.conduct = .yes ∧ e.refutes check_8cc259167bfe_41.conduct = .yes) :=
  outcomes check_8cc259167bfe_41 e
example : tests check_8cc259167bfe_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第二十四条（节选）　产生工业固体废物的单位委托他人运输、利用、处置工业固体废物的，应当对受托方的主体资格和技术能力进行核实，依法签订书面合同，在合同中约定污染防治要求。
应为事项正反记录核对
-/
def check_9283ed4b6456_24 : Rule :=
  ⟨"产生工业固体废物的单位委托他人运输、利用、处置工业固体废物的，", .duty, "对受托方的主体资格和技术能力进行核实，依法签订书面合同，在合同中约定污染防治要求"⟩
theorem rule_9283ed4b6456_24 (e : Evidence) :
    (review check_9283ed4b6456_24 e = present check_9283ed4b6456_24.mode ↔ eligible check_9283ed4b6456_24 e ∧
      e.confirms check_9283ed4b6456_24.conduct = .yes ∧ e.refutes check_9283ed4b6456_24.conduct = .no) ∧
    (review check_9283ed4b6456_24 e = absent check_9283ed4b6456_24.mode ↔ eligible check_9283ed4b6456_24 e ∧
      e.confirms check_9283ed4b6456_24.conduct = .no ∧ e.refutes check_9283ed4b6456_24.conduct = .yes) ∧
    (review check_9283ed4b6456_24 e = .conflict ↔ eligible check_9283ed4b6456_24 e ∧
      e.confirms check_9283ed4b6456_24.conduct = .yes ∧ e.refutes check_9283ed4b6456_24.conduct = .yes) :=
  outcomes check_9283ed4b6456_24 e
example : tests check_9283ed4b6456_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第二条（节选）　省级国家机关和各选举单位应当共同联系代表。
应为事项正反记录核对
-/
def check_595d2e57a812_2 : Rule :=
  ⟨"省级国家机关和各选举单位", .duty, "共同联系代表"⟩
theorem rule_595d2e57a812_2 (e : Evidence) :
    (review check_595d2e57a812_2 e = present check_595d2e57a812_2.mode ↔ eligible check_595d2e57a812_2 e ∧
      e.confirms check_595d2e57a812_2.conduct = .yes ∧ e.refutes check_595d2e57a812_2.conduct = .no) ∧
    (review check_595d2e57a812_2 e = absent check_595d2e57a812_2.mode ↔ eligible check_595d2e57a812_2 e ∧
      e.confirms check_595d2e57a812_2.conduct = .no ∧ e.refutes check_595d2e57a812_2.conduct = .yes) ∧
    (review check_595d2e57a812_2 e = .conflict ↔ eligible check_595d2e57a812_2 e ∧
      e.confirms check_595d2e57a812_2.conduct = .yes ∧ e.refutes check_595d2e57a812_2.conduct = .yes) :=
  outcomes check_595d2e57a812_2 e
example : tests check_595d2e57a812_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第七条（节选）　省人大常委会应当根据省人民代表大会会议议题，安排代表开展视察、调查活动，了解各方面情况，为代表出席会议做准备。
应为事项正反记录核对
-/
def check_595d2e57a812_7 : Rule :=
  ⟨"省人大常委会", .duty, "根据省人民代表大会会议议题，安排代表开展视察、调查活动，了解各方面情况，为代表出席会议做准备"⟩
theorem rule_595d2e57a812_7 (e : Evidence) :
    (review check_595d2e57a812_7 e = present check_595d2e57a812_7.mode ↔ eligible check_595d2e57a812_7 e ∧
      e.confirms check_595d2e57a812_7.conduct = .yes ∧ e.refutes check_595d2e57a812_7.conduct = .no) ∧
    (review check_595d2e57a812_7 e = absent check_595d2e57a812_7.mode ↔ eligible check_595d2e57a812_7 e ∧
      e.confirms check_595d2e57a812_7.conduct = .no ∧ e.refutes check_595d2e57a812_7.conduct = .yes) ∧
    (review check_595d2e57a812_7 e = .conflict ↔ eligible check_595d2e57a812_7 e ∧
      e.confirms check_595d2e57a812_7.conduct = .yes ∧ e.refutes check_595d2e57a812_7.conduct = .yes) :=
  outcomes check_595d2e57a812_7 e
example : tests check_595d2e57a812_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省国民经济和社会发展计划审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a152199a9f255c
原文节选
第十二条（节选）　省人民代表大会及其常务委员会、财政经济委员会听取、审议、讨论本条例所列计划审查监督相关事项时，省人民政府或者有关部门应当根据要求，及时提供相关的信息资料和情况说明，并派有关负责人到会汇报情况，听取意见，回答询问。
应为事项正反记录核对
-/
def check_d0deee9a156b_12 : Rule :=
  ⟨"省人民代表大会及其常务委员会、财政经济委员会听取、审议、讨论本条例所列计划审查监督相关事项时，省人民政府或者有关部门", .duty, "根据要求，及时提供相关的信息资料和情况说明，并派有关负责人到会汇报情况，听取意见，回答询问"⟩
theorem rule_d0deee9a156b_12 (e : Evidence) :
    (review check_d0deee9a156b_12 e = present check_d0deee9a156b_12.mode ↔ eligible check_d0deee9a156b_12 e ∧
      e.confirms check_d0deee9a156b_12.conduct = .yes ∧ e.refutes check_d0deee9a156b_12.conduct = .no) ∧
    (review check_d0deee9a156b_12 e = absent check_d0deee9a156b_12.mode ↔ eligible check_d0deee9a156b_12 e ∧
      e.confirms check_d0deee9a156b_12.conduct = .no ∧ e.refutes check_d0deee9a156b_12.conduct = .yes) ∧
    (review check_d0deee9a156b_12 e = .conflict ↔ eligible check_d0deee9a156b_12 e ∧
      e.confirms check_d0deee9a156b_12.conduct = .yes ∧ e.refutes check_d0deee9a156b_12.conduct = .yes) :=
  outcomes check_d0deee9a156b_12 e
example : tests check_d0deee9a156b_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省在职职工教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5
原文节选
第四条（节选）　职工教育必须坚持为社会主义现代化建设服务，与生产、工作的实际需要相结合。
应为事项正反记录核对
-/
def check_5979f53dbc01_4 : Rule :=
  ⟨"职工教育", .duty, "坚持为社会主义现代化建设服务，与生产、工作的实际需要相结合"⟩
theorem rule_5979f53dbc01_4 (e : Evidence) :
    (review check_5979f53dbc01_4 e = present check_5979f53dbc01_4.mode ↔ eligible check_5979f53dbc01_4 e ∧
      e.confirms check_5979f53dbc01_4.conduct = .yes ∧ e.refutes check_5979f53dbc01_4.conduct = .no) ∧
    (review check_5979f53dbc01_4 e = absent check_5979f53dbc01_4.mode ↔ eligible check_5979f53dbc01_4 e ∧
      e.confirms check_5979f53dbc01_4.conduct = .no ∧ e.refutes check_5979f53dbc01_4.conduct = .yes) ∧
    (review check_5979f53dbc01_4 e = .conflict ↔ eligible check_5979f53dbc01_4 e ∧
      e.confirms check_5979f53dbc01_4.conduct = .yes ∧ e.refutes check_5979f53dbc01_4.conduct = .yes) :=
  outcomes check_5979f53dbc01_4 e
example : tests check_5979f53dbc01_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省在职职工教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804298045c5
原文节选
第十一条（节选）　设立涉及学历教育的职工学校，应当按照国家和省规定权限和程序审批。
应为事项正反记录核对
-/
def check_5979f53dbc01_11 : Rule :=
  ⟨"设立涉及学历教育的职工学校，", .duty, "按照国家和省规定权限和程序审批"⟩
theorem rule_5979f53dbc01_11 (e : Evidence) :
    (review check_5979f53dbc01_11 e = present check_5979f53dbc01_11.mode ↔ eligible check_5979f53dbc01_11 e ∧
      e.confirms check_5979f53dbc01_11.conduct = .yes ∧ e.refutes check_5979f53dbc01_11.conduct = .no) ∧
    (review check_5979f53dbc01_11 e = absent check_5979f53dbc01_11.mode ↔ eligible check_5979f53dbc01_11 e ∧
      e.confirms check_5979f53dbc01_11.conduct = .no ∧ e.refutes check_5979f53dbc01_11.conduct = .yes) ∧
    (review check_5979f53dbc01_11 e = .conflict ↔ eligible check_5979f53dbc01_11 e ∧
      e.confirms check_5979f53dbc01_11.conduct = .yes ∧ e.refutes check_5979f53dbc01_11.conduct = .yes) :=
  outcomes check_5979f53dbc01_11 e
example : tests check_5979f53dbc01_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第四十三条（节选）　对依法需要封闭并且年久失修、成井条件差的取水井，产权单位或者个人应当依照有关技术要求永久填埋。
应为事项正反记录核对
-/
def check_128de23a49b2_43 : Rule :=
  ⟨"对依法需要封闭并且年久失修、成井条件差的取水井，产权单位或者个人", .duty, "依照有关技术要求永久填埋"⟩
theorem rule_128de23a49b2_43 (e : Evidence) :
    (review check_128de23a49b2_43 e = present check_128de23a49b2_43.mode ↔ eligible check_128de23a49b2_43 e ∧
      e.confirms check_128de23a49b2_43.conduct = .yes ∧ e.refutes check_128de23a49b2_43.conduct = .no) ∧
    (review check_128de23a49b2_43 e = absent check_128de23a49b2_43.mode ↔ eligible check_128de23a49b2_43 e ∧
      e.confirms check_128de23a49b2_43.conduct = .no ∧ e.refutes check_128de23a49b2_43.conduct = .yes) ∧
    (review check_128de23a49b2_43 e = .conflict ↔ eligible check_128de23a49b2_43 e ∧
      e.confirms check_128de23a49b2_43.conduct = .yes ∧ e.refutes check_128de23a49b2_43.conduct = .yes) :=
  outcomes check_128de23a49b2_43 e
example : tests check_128de23a49b2_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第十九条（节选）　地下空间开发利用专项规划应当报城市或者县人民政府审批。
应为事项正反记录核对
-/
def check_0713ee63705a_19 : Rule :=
  ⟨"地下空间开发利用专项规划", .duty, "报城市或者县人民政府审批"⟩
theorem rule_0713ee63705a_19 (e : Evidence) :
    (review check_0713ee63705a_19 e = present check_0713ee63705a_19.mode ↔ eligible check_0713ee63705a_19 e ∧
      e.confirms check_0713ee63705a_19.conduct = .yes ∧ e.refutes check_0713ee63705a_19.conduct = .no) ∧
    (review check_0713ee63705a_19 e = absent check_0713ee63705a_19.mode ↔ eligible check_0713ee63705a_19 e ∧
      e.confirms check_0713ee63705a_19.conduct = .no ∧ e.refutes check_0713ee63705a_19.conduct = .yes) ∧
    (review check_0713ee63705a_19 e = .conflict ↔ eligible check_0713ee63705a_19 e ∧
      e.confirms check_0713ee63705a_19.conduct = .yes ∧ e.refutes check_0713ee63705a_19.conduct = .yes) :=
  outcomes check_0713ee63705a_19 e
example : tests check_0713ee63705a_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第二十二条（节选）　编制修建性详细规划应当注重建筑的平面布局和立体空间与景观风貌的统筹协调，体现地域特征、时代风貌，提高规划建设水平。
应为事项正反记录核对
-/
def check_0713ee63705a_22 : Rule :=
  ⟨"编制修建性详细规划", .duty, "注重建筑的平面布局和立体空间与景观风貌的统筹协调，体现地域特征、时代风貌，提高规划建设水平"⟩
theorem rule_0713ee63705a_22 (e : Evidence) :
    (review check_0713ee63705a_22 e = present check_0713ee63705a_22.mode ↔ eligible check_0713ee63705a_22 e ∧
      e.confirms check_0713ee63705a_22.conduct = .yes ∧ e.refutes check_0713ee63705a_22.conduct = .no) ∧
    (review check_0713ee63705a_22 e = absent check_0713ee63705a_22.mode ↔ eligible check_0713ee63705a_22 e ∧
      e.confirms check_0713ee63705a_22.conduct = .no ∧ e.refutes check_0713ee63705a_22.conduct = .yes) ∧
    (review check_0713ee63705a_22 e = .conflict ↔ eligible check_0713ee63705a_22 e ∧
      e.confirms check_0713ee63705a_22.conduct = .yes ∧ e.refutes check_0713ee63705a_22.conduct = .yes) :=
  outcomes check_0713ee63705a_22 e
example : tests check_0713ee63705a_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第五十一条（节选）　改建、扩建建设项目涉及用地性质、用地范围、用地面积等调整的，建设单位应当向城市、县人民政府城乡规划主管部门重新申请建设用地规划许可证。
应为事项正反记录核对
-/
def check_0713ee63705a_51 : Rule :=
  ⟨"改建、扩建建设项目涉及用地性质、用地范围、用地面积等调整的，建设单位", .duty, "向城市、县人民政府城乡规划主管部门重新申请建设用地规划许可证"⟩
theorem rule_0713ee63705a_51 (e : Evidence) :
    (review check_0713ee63705a_51 e = present check_0713ee63705a_51.mode ↔ eligible check_0713ee63705a_51 e ∧
      e.confirms check_0713ee63705a_51.conduct = .yes ∧ e.refutes check_0713ee63705a_51.conduct = .no) ∧
    (review check_0713ee63705a_51 e = absent check_0713ee63705a_51.mode ↔ eligible check_0713ee63705a_51 e ∧
      e.confirms check_0713ee63705a_51.conduct = .no ∧ e.refutes check_0713ee63705a_51.conduct = .yes) ∧
    (review check_0713ee63705a_51 e = .conflict ↔ eligible check_0713ee63705a_51 e ∧
      e.confirms check_0713ee63705a_51.conduct = .yes ∧ e.refutes check_0713ee63705a_51.conduct = .yes) :=
  outcomes check_0713ee63705a_51 e
example : tests check_0713ee63705a_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第六十条（节选）　在城市、镇规划区内进行临时建设，建设单位应当向城市或者县人民政府城乡规划主管部门申请核发临时建设工程规划许可证。
应为事项正反记录核对
-/
def check_0713ee63705a_60 : Rule :=
  ⟨"在城市、镇规划区内进行临时建设，建设单位", .duty, "向城市或者县人民政府城乡规划主管部门申请核发临时建设工程规划许可证"⟩
theorem rule_0713ee63705a_60 (e : Evidence) :
    (review check_0713ee63705a_60 e = present check_0713ee63705a_60.mode ↔ eligible check_0713ee63705a_60 e ∧
      e.confirms check_0713ee63705a_60.conduct = .yes ∧ e.refutes check_0713ee63705a_60.conduct = .no) ∧
    (review check_0713ee63705a_60 e = absent check_0713ee63705a_60.mode ↔ eligible check_0713ee63705a_60 e ∧
      e.confirms check_0713ee63705a_60.conduct = .no ∧ e.refutes check_0713ee63705a_60.conduct = .yes) ∧
    (review check_0713ee63705a_60 e = .conflict ↔ eligible check_0713ee63705a_60 e ∧
      e.confirms check_0713ee63705a_60.conduct = .yes ∧ e.refutes check_0713ee63705a_60.conduct = .yes) :=
  outcomes check_0713ee63705a_60 e
example : tests check_0713ee63705a_60 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第七十二条（节选）　城市、县人民政府城乡规划主管部门、省人民政府授权的镇人民政府应当对批准后的建设工程的基槽开挖、基础施工、地面首层和顶层封顶、建设工程外装修、室外工程和景观环境设施等建设过程进行监管。
应为事项正反记录核对
-/
def check_0713ee63705a_72 : Rule :=
  ⟨"城市、县人民政府城乡规划主管部门、省人民政府授权的镇人民政府", .duty, "对批准后的建设工程的基槽开挖、基础施工、地面首层和顶层封顶、建设工程外装修、室外工程和景观环境设施等建设过程进行监管"⟩
theorem rule_0713ee63705a_72 (e : Evidence) :
    (review check_0713ee63705a_72 e = present check_0713ee63705a_72.mode ↔ eligible check_0713ee63705a_72 e ∧
      e.confirms check_0713ee63705a_72.conduct = .yes ∧ e.refutes check_0713ee63705a_72.conduct = .no) ∧
    (review check_0713ee63705a_72 e = absent check_0713ee63705a_72.mode ↔ eligible check_0713ee63705a_72 e ∧
      e.confirms check_0713ee63705a_72.conduct = .no ∧ e.refutes check_0713ee63705a_72.conduct = .yes) ∧
    (review check_0713ee63705a_72 e = .conflict ↔ eligible check_0713ee63705a_72 e ∧
      e.confirms check_0713ee63705a_72.conduct = .yes ∧ e.refutes check_0713ee63705a_72.conduct = .yes) :=
  outcomes check_0713ee63705a_72 e
example : tests check_0713ee63705a_72 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第三十三条（节选）　综合管廊的建成区域，凡已在综合管廊中预留管线位置的，不得在综合管廊以外另行安排管线位置。
禁止事项正反记录核对
-/
def check_18369956bb4f_33 : Rule :=
  ⟨"综合管廊的建成区域，凡已在综合管廊中预留管线位置的，", .ban, "在综合管廊以外另行安排管线位置"⟩
theorem rule_18369956bb4f_33 (e : Evidence) :
    (review check_18369956bb4f_33 e = present check_18369956bb4f_33.mode ↔ eligible check_18369956bb4f_33 e ∧
      e.confirms check_18369956bb4f_33.conduct = .yes ∧ e.refutes check_18369956bb4f_33.conduct = .no) ∧
    (review check_18369956bb4f_33 e = absent check_18369956bb4f_33.mode ↔ eligible check_18369956bb4f_33 e ∧
      e.confirms check_18369956bb4f_33.conduct = .no ∧ e.refutes check_18369956bb4f_33.conduct = .yes) ∧
    (review check_18369956bb4f_33 e = .conflict ↔ eligible check_18369956bb4f_33 e ∧
      e.confirms check_18369956bb4f_33.conduct = .yes ∧ e.refutes check_18369956bb4f_33.conduct = .yes) :=
  outcomes check_18369956bb4f_33 e
example : tests check_18369956bb4f_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第三条（节选）　多元化解纠纷工作应当健全和完善党委领导、政府负责、部门联动、社会协同、公众参与、法治保障的工作体制，优化社会资源配置，有效化解纠纷，提高法治化、社会化和智能化水平。
应为事项正反记录核对
-/
def check_e8c1c5396bf2_3 : Rule :=
  ⟨"多元化解纠纷工作", .duty, "健全和完善党委领导、政府负责、部门联动、社会协同、公众参与、法治保障的工作体制，优化社会资源配置，有效化解纠纷，提高法治化、社会化和智能化水平"⟩
theorem rule_e8c1c5396bf2_3 (e : Evidence) :
    (review check_e8c1c5396bf2_3 e = present check_e8c1c5396bf2_3.mode ↔ eligible check_e8c1c5396bf2_3 e ∧
      e.confirms check_e8c1c5396bf2_3.conduct = .yes ∧ e.refutes check_e8c1c5396bf2_3.conduct = .no) ∧
    (review check_e8c1c5396bf2_3 e = absent check_e8c1c5396bf2_3.mode ↔ eligible check_e8c1c5396bf2_3 e ∧
      e.confirms check_e8c1c5396bf2_3.conduct = .no ∧ e.refutes check_e8c1c5396bf2_3.conduct = .yes) ∧
    (review check_e8c1c5396bf2_3 e = .conflict ↔ eligible check_e8c1c5396bf2_3 e ∧
      e.confirms check_e8c1c5396bf2_3.conduct = .yes ∧ e.refutes check_e8c1c5396bf2_3.conduct = .yes) :=
  outcomes check_e8c1c5396bf2_3 e
example : tests check_e8c1c5396bf2_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第十七条（节选）　宗教院校聘用承担讲学或者教学任务的外籍专业人员，应当经设立该院校的宗教团体提出意见，报省宗教事务部门审核。
应为事项正反记录核对
-/
def check_111af4b3a8ea_17 : Rule :=
  ⟨"宗教院校聘用承担讲学或者教学任务的外籍专业人员，", .duty, "经设立该院校的宗教团体提出意见，报省宗教事务部门审核"⟩
theorem rule_111af4b3a8ea_17 (e : Evidence) :
    (review check_111af4b3a8ea_17 e = present check_111af4b3a8ea_17.mode ↔ eligible check_111af4b3a8ea_17 e ∧
      e.confirms check_111af4b3a8ea_17.conduct = .yes ∧ e.refutes check_111af4b3a8ea_17.conduct = .no) ∧
    (review check_111af4b3a8ea_17 e = absent check_111af4b3a8ea_17.mode ↔ eligible check_111af4b3a8ea_17 e ∧
      e.confirms check_111af4b3a8ea_17.conduct = .no ∧ e.refutes check_111af4b3a8ea_17.conduct = .yes) ∧
    (review check_111af4b3a8ea_17 e = .conflict ↔ eligible check_111af4b3a8ea_17 e ∧
      e.confirms check_111af4b3a8ea_17.conduct = .yes ∧ e.refutes check_111af4b3a8ea_17.conduct = .yes) :=
  outcomes check_111af4b3a8ea_17 e
example : tests check_111af4b3a8ea_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5
原文节选
第十五条（节选）　农业技术推广人员，应当依法从事农业技术推广工作，遵守职业道德，宣传和普及农业技术知识，检查落实农业技术推广措施，承担和完成农业技术推广计划和项目。
应为事项正反记录核对
-/
def check_f2771b2e03d4_15 : Rule :=
  ⟨"农业技术推广人员，", .duty, "依法从事农业技术推广工作，遵守职业道德，宣传和普及农业技术知识，检查落实农业技术推广措施，承担和完成农业技术推广计划和项目"⟩
theorem rule_f2771b2e03d4_15 (e : Evidence) :
    (review check_f2771b2e03d4_15 e = present check_f2771b2e03d4_15.mode ↔ eligible check_f2771b2e03d4_15 e ∧
      e.confirms check_f2771b2e03d4_15.conduct = .yes ∧ e.refutes check_f2771b2e03d4_15.conduct = .no) ∧
    (review check_f2771b2e03d4_15 e = absent check_f2771b2e03d4_15.mode ↔ eligible check_f2771b2e03d4_15 e ∧
      e.confirms check_f2771b2e03d4_15.conduct = .no ∧ e.refutes check_f2771b2e03d4_15.conduct = .yes) ∧
    (review check_f2771b2e03d4_15 e = .conflict ↔ eligible check_f2771b2e03d4_15 e ∧
      e.confirms check_f2771b2e03d4_15.conduct = .yes ∧ e.refutes check_f2771b2e03d4_15.conduct = .yes) :=
  outcomes check_f2771b2e03d4_15 e
example : tests check_f2771b2e03d4_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第四十九条（节选）　常务委员会审议议案和有关报告时，出席会议的常务委员会组成人员和列席会议的专门委员会委员、人民代表大会代表，可以向本级人民政府、人民法院或者人民检察院提出询问。
可选事项正反记录核对
-/
def check_8d5e0ad5b425_49 : Rule :=
  ⟨"常务委员会审议议案和有关报告时，出席会议的常务委员会组成人员和列席会议的专门委员会委员、人民代表大会代表，", .choice, "向本级人民政府、人民法院或者人民检察院提出询问"⟩
theorem rule_8d5e0ad5b425_49 (e : Evidence) :
    (review check_8d5e0ad5b425_49 e = present check_8d5e0ad5b425_49.mode ↔ eligible check_8d5e0ad5b425_49 e ∧
      e.confirms check_8d5e0ad5b425_49.conduct = .yes ∧ e.refutes check_8d5e0ad5b425_49.conduct = .no) ∧
    (review check_8d5e0ad5b425_49 e = absent check_8d5e0ad5b425_49.mode ↔ eligible check_8d5e0ad5b425_49 e ∧
      e.confirms check_8d5e0ad5b425_49.conduct = .no ∧ e.refutes check_8d5e0ad5b425_49.conduct = .yes) ∧
    (review check_8d5e0ad5b425_49 e = .conflict ↔ eligible check_8d5e0ad5b425_49 e ∧
      e.confirms check_8d5e0ad5b425_49.conduct = .yes ∧ e.refutes check_8d5e0ad5b425_49.conduct = .yes) :=
  outcomes check_8d5e0ad5b425_49 e
example : tests check_8d5e0ad5b425_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第二十七条（节选）　单位对配偶是教师的职工应当优先分配住房。
应为事项正反记录核对
-/
def check_63b1c111e238_27 : Rule :=
  ⟨"单位对配偶是教师的职工", .duty, "优先分配住房"⟩
theorem rule_63b1c111e238_27 (e : Evidence) :
    (review check_63b1c111e238_27 e = present check_63b1c111e238_27.mode ↔ eligible check_63b1c111e238_27 e ∧
      e.confirms check_63b1c111e238_27.conduct = .yes ∧ e.refutes check_63b1c111e238_27.conduct = .no) ∧
    (review check_63b1c111e238_27 e = absent check_63b1c111e238_27.mode ↔ eligible check_63b1c111e238_27 e ∧
      e.confirms check_63b1c111e238_27.conduct = .no ∧ e.refutes check_63b1c111e238_27.conduct = .yes) ∧
    (review check_63b1c111e238_27 e = .conflict ↔ eligible check_63b1c111e238_27 e ∧
      e.confirms check_63b1c111e238_27.conduct = .yes ∧ e.refutes check_63b1c111e238_27.conduct = .yes) :=
  outcomes check_63b1c111e238_27 e
example : tests check_63b1c111e238_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第三十条（节选）　各级人民政府、学校和其他教育机构的主管部门应当创造条件，组织有突出贡献和从教满三十年的教师进行一定时间的休养。
应为事项正反记录核对
-/
def check_63b1c111e238_30 : Rule :=
  ⟨"各级人民政府、学校和其他教育机构的主管部门", .duty, "创造条件，组织有突出贡献和从教满三十年的教师进行一定时间的休养"⟩
theorem rule_63b1c111e238_30 (e : Evidence) :
    (review check_63b1c111e238_30 e = present check_63b1c111e238_30.mode ↔ eligible check_63b1c111e238_30 e ∧
      e.confirms check_63b1c111e238_30.conduct = .yes ∧ e.refutes check_63b1c111e238_30.conduct = .no) ∧
    (review check_63b1c111e238_30 e = absent check_63b1c111e238_30.mode ↔ eligible check_63b1c111e238_30 e ∧
      e.confirms check_63b1c111e238_30.conduct = .no ∧ e.refutes check_63b1c111e238_30.conduct = .yes) ∧
    (review check_63b1c111e238_30 e = .conflict ↔ eligible check_63b1c111e238_30 e ∧
      e.confirms check_63b1c111e238_30.conduct = .yes ∧ e.refutes check_63b1c111e238_30.conduct = .yes) :=
  outcomes check_63b1c111e238_30 e
example : tests check_63b1c111e238_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第三十二条（节选）　考古发掘出土的文物按照国家有关规定移交给由国务院文物行政主管部门或者省人民政府文物行政主管部门指定的国有文物收藏单位收藏，任何单位不得隐匿、侵占或者扣留。
禁止事项正反记录核对
-/
def check_b2b559d2d279_32 : Rule :=
  ⟨"考古发掘出土的文物按照国家有关规定移交给由国务院文物行政主管部门或者省人民政府文物行政主管部门指定的国有文物收藏单位收藏，任何单位", .ban, "隐匿、侵占或者扣留"⟩
theorem rule_b2b559d2d279_32 (e : Evidence) :
    (review check_b2b559d2d279_32 e = present check_b2b559d2d279_32.mode ↔ eligible check_b2b559d2d279_32 e ∧
      e.confirms check_b2b559d2d279_32.conduct = .yes ∧ e.refutes check_b2b559d2d279_32.conduct = .no) ∧
    (review check_b2b559d2d279_32 e = absent check_b2b559d2d279_32.mode ↔ eligible check_b2b559d2d279_32 e ∧
      e.confirms check_b2b559d2d279_32.conduct = .no ∧ e.refutes check_b2b559d2d279_32.conduct = .yes) ∧
    (review check_b2b559d2d279_32 e = .conflict ↔ eligible check_b2b559d2d279_32 e ∧
      e.confirms check_b2b559d2d279_32.conduct = .yes ∧ e.refutes check_b2b559d2d279_32.conduct = .yes) :=
  outcomes check_b2b559d2d279_32 e
example : tests check_b2b559d2d279_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第六十六条（节选）　盲人携带导盲犬出入公共场所，相关单位和个人应当给予方便。
应为事项正反记录核对
-/
def check_cfdf99c13294_66 : Rule :=
  ⟨"盲人携带导盲犬出入公共场所，相关单位和个人", .duty, "给予方便"⟩
theorem rule_cfdf99c13294_66 (e : Evidence) :
    (review check_cfdf99c13294_66 e = present check_cfdf99c13294_66.mode ↔ eligible check_cfdf99c13294_66 e ∧
      e.confirms check_cfdf99c13294_66.conduct = .yes ∧ e.refutes check_cfdf99c13294_66.conduct = .no) ∧
    (review check_cfdf99c13294_66 e = absent check_cfdf99c13294_66.mode ↔ eligible check_cfdf99c13294_66 e ∧
      e.confirms check_cfdf99c13294_66.conduct = .no ∧ e.refutes check_cfdf99c13294_66.conduct = .yes) ∧
    (review check_cfdf99c13294_66 e = .conflict ↔ eligible check_cfdf99c13294_66 e ∧
      e.confirms check_cfdf99c13294_66.conduct = .yes ∧ e.refutes check_cfdf99c13294_66.conduct = .yes) :=
  outcomes check_cfdf99c13294_66 e
example : tests check_cfdf99c13294_66 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第四条（节选）　居家养老服务应当以居住在家老年人的服务需求为导向，坚持政府主导、保障基本、社会参与、市场运作、自愿选择、就近便利的原则。
应为事项正反记录核对
-/
def check_4a5cec0e75f6_4 : Rule :=
  ⟨"居家养老服务", .duty, "以居住在家老年人的服务需求为导向，坚持政府主导、保障基本、社会参与、市场运作、自愿选择、就近便利的原则"⟩
theorem rule_4a5cec0e75f6_4 (e : Evidence) :
    (review check_4a5cec0e75f6_4 e = present check_4a5cec0e75f6_4.mode ↔ eligible check_4a5cec0e75f6_4 e ∧
      e.confirms check_4a5cec0e75f6_4.conduct = .yes ∧ e.refutes check_4a5cec0e75f6_4.conduct = .no) ∧
    (review check_4a5cec0e75f6_4 e = absent check_4a5cec0e75f6_4.mode ↔ eligible check_4a5cec0e75f6_4 e ∧
      e.confirms check_4a5cec0e75f6_4.conduct = .no ∧ e.refutes check_4a5cec0e75f6_4.conduct = .yes) ∧
    (review check_4a5cec0e75f6_4 e = .conflict ↔ eligible check_4a5cec0e75f6_4 e ∧
      e.confirms check_4a5cec0e75f6_4.conduct = .yes ∧ e.refutes check_4a5cec0e75f6_4.conduct = .yes) :=
  outcomes check_4a5cec0e75f6_4 e
example : tests check_4a5cec0e75f6_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第九条（节选）　使用国际组织或者外国政府贷款、援助资金的项目进行招标，贷款方、资金提供方对招标投标的具体条件和程序有不同规定的，可以适用其规定。
可选事项正反记录核对
-/
def check_71241f330ea1_9 : Rule :=
  ⟨"使用国际组织或者外国政府贷款、援助资金的项目进行招标，贷款方、资金提供方对招标投标的具体条件和程序有不同规定的，", .choice, "适用其规定"⟩
theorem rule_71241f330ea1_9 (e : Evidence) :
    (review check_71241f330ea1_9 e = present check_71241f330ea1_9.mode ↔ eligible check_71241f330ea1_9 e ∧
      e.confirms check_71241f330ea1_9.conduct = .yes ∧ e.refutes check_71241f330ea1_9.conduct = .no) ∧
    (review check_71241f330ea1_9 e = absent check_71241f330ea1_9.mode ↔ eligible check_71241f330ea1_9 e ∧
      e.confirms check_71241f330ea1_9.conduct = .no ∧ e.refutes check_71241f330ea1_9.conduct = .yes) ∧
    (review check_71241f330ea1_9 e = .conflict ↔ eligible check_71241f330ea1_9 e ∧
      e.confirms check_71241f330ea1_9.conduct = .yes ∧ e.refutes check_71241f330ea1_9.conduct = .yes) :=
  outcomes check_71241f330ea1_9 e
example : tests check_71241f330ea1_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第三十四条（节选）　审定新兵前，县级以上人民政府征兵办公室应当集中组织体格检查、政治考核合格的人员进行役前教育。
应为事项正反记录核对
-/
def check_e6db9c955604_34 : Rule :=
  ⟨"审定新兵前，县级以上人民政府征兵办公室", .duty, "集中组织体格检查、政治考核合格的人员进行役前教育"⟩
theorem rule_e6db9c955604_34 (e : Evidence) :
    (review check_e6db9c955604_34 e = present check_e6db9c955604_34.mode ↔ eligible check_e6db9c955604_34 e ∧
      e.confirms check_e6db9c955604_34.conduct = .yes ∧ e.refutes check_e6db9c955604_34.conduct = .no) ∧
    (review check_e6db9c955604_34 e = absent check_e6db9c955604_34.mode ↔ eligible check_e6db9c955604_34 e ∧
      e.confirms check_e6db9c955604_34.conduct = .no ∧ e.refutes check_e6db9c955604_34.conduct = .yes) ∧
    (review check_e6db9c955604_34 e = .conflict ↔ eligible check_e6db9c955604_34 e ∧
      e.confirms check_e6db9c955604_34.conduct = .yes ∧ e.refutes check_e6db9c955604_34.conduct = .yes) :=
  outcomes check_e6db9c955604_34 e
example : tests check_e6db9c955604_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第四十六条（节选）　对退回的人员，原征集地的县级人民政府征兵办公室应当注销其入伍批准书，通知其户籍所在地的户口登记机关。
应为事项正反记录核对
-/
def check_e6db9c955604_46 : Rule :=
  ⟨"对退回的人员，原征集地的县级人民政府征兵办公室", .duty, "注销其入伍批准书，通知其户籍所在地的户口登记机关"⟩
theorem rule_e6db9c955604_46 (e : Evidence) :
    (review check_e6db9c955604_46 e = present check_e6db9c955604_46.mode ↔ eligible check_e6db9c955604_46 e ∧
      e.confirms check_e6db9c955604_46.conduct = .yes ∧ e.refutes check_e6db9c955604_46.conduct = .no) ∧
    (review check_e6db9c955604_46 e = absent check_e6db9c955604_46.mode ↔ eligible check_e6db9c955604_46 e ∧
      e.confirms check_e6db9c955604_46.conduct = .no ∧ e.refutes check_e6db9c955604_46.conduct = .yes) ∧
    (review check_e6db9c955604_46 e = .conflict ↔ eligible check_e6db9c955604_46 e ∧
      e.confirms check_e6db9c955604_46.conduct = .yes ∧ e.refutes check_e6db9c955604_46.conduct = .yes) :=
  outcomes check_e6db9c955604_46 e
example : tests check_e6db9c955604_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第三十条（节选）　对志愿者在从事志愿服务活动中由本人所支出的必要的交通、食宿、通讯等费用，志愿服务组织可以给予补贴。
可选事项正反记录核对
-/
def check_7e0768fe959d_30 : Rule :=
  ⟨"对志愿者在从事志愿服务活动中由本人所支出的必要的交通、食宿、通讯等费用，志愿服务组织", .choice, "给予补贴"⟩
theorem rule_7e0768fe959d_30 (e : Evidence) :
    (review check_7e0768fe959d_30 e = present check_7e0768fe959d_30.mode ↔ eligible check_7e0768fe959d_30 e ∧
      e.confirms check_7e0768fe959d_30.conduct = .yes ∧ e.refutes check_7e0768fe959d_30.conduct = .no) ∧
    (review check_7e0768fe959d_30 e = absent check_7e0768fe959d_30.mode ↔ eligible check_7e0768fe959d_30 e ∧
      e.confirms check_7e0768fe959d_30.conduct = .no ∧ e.refutes check_7e0768fe959d_30.conduct = .yes) ∧
    (review check_7e0768fe959d_30 e = .conflict ↔ eligible check_7e0768fe959d_30 e ∧
      e.confirms check_7e0768fe959d_30.conduct = .yes ∧ e.refutes check_7e0768fe959d_30.conduct = .yes) :=
  outcomes check_7e0768fe959d_30 e
example : tests check_7e0768fe959d_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ada367b5042b
原文节选
第十六条（节选）　京津冀一卡通应用场所应当考虑老年人、残疾人等社会成员的需求，提供无障碍设施设备和便利服务。
应为事项正反记录核对
-/
def check_e02e09e1c7c2_16 : Rule :=
  ⟨"京津冀一卡通应用场所", .duty, "考虑老年人、残疾人等社会成员的需求，提供无障碍设施设备和便利服务"⟩
theorem rule_e02e09e1c7c2_16 (e : Evidence) :
    (review check_e02e09e1c7c2_16 e = present check_e02e09e1c7c2_16.mode ↔ eligible check_e02e09e1c7c2_16 e ∧
      e.confirms check_e02e09e1c7c2_16.conduct = .yes ∧ e.refutes check_e02e09e1c7c2_16.conduct = .no) ∧
    (review check_e02e09e1c7c2_16 e = absent check_e02e09e1c7c2_16.mode ↔ eligible check_e02e09e1c7c2_16 e ∧
      e.confirms check_e02e09e1c7c2_16.conduct = .no ∧ e.refutes check_e02e09e1c7c2_16.conduct = .yes) ∧
    (review check_e02e09e1c7c2_16 e = .conflict ↔ eligible check_e02e09e1c7c2_16 e ∧
      e.confirms check_e02e09e1c7c2_16.conduct = .yes ∧ e.refutes check_e02e09e1c7c2_16.conduct = .yes) :=
  outcomes check_e02e09e1c7c2_16 e
example : tests check_e02e09e1c7c2_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第二十六条（节选）　水文测站的观测场地、仪器、道路、标志、测船码头等设施，任何单位和个人不得侵占、毁坏或者擅自使用、移动。
禁止事项正反记录核对
-/
def check_27b0267123e0_26 : Rule :=
  ⟨"水文测站的观测场地、仪器、道路、标志、测船码头等设施，任何单位和个人", .ban, "侵占、毁坏或者擅自使用、移动"⟩
theorem rule_27b0267123e0_26 (e : Evidence) :
    (review check_27b0267123e0_26 e = present check_27b0267123e0_26.mode ↔ eligible check_27b0267123e0_26 e ∧
      e.confirms check_27b0267123e0_26.conduct = .yes ∧ e.refutes check_27b0267123e0_26.conduct = .no) ∧
    (review check_27b0267123e0_26 e = absent check_27b0267123e0_26.mode ↔ eligible check_27b0267123e0_26 e ∧
      e.confirms check_27b0267123e0_26.conduct = .no ∧ e.refutes check_27b0267123e0_26.conduct = .yes) ∧
    (review check_27b0267123e0_26 e = .conflict ↔ eligible check_27b0267123e0_26 e ∧
      e.confirms check_27b0267123e0_26.conduct = .yes ∧ e.refutes check_27b0267123e0_26.conduct = .yes) :=
  outcomes check_27b0267123e0_26 e
example : tests check_27b0267123e0_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第三条（节选）　永定河保护应当坚持中国共产党的领导，贯彻落实京津冀协同发展重大国家战略，遵循节水优先、空间均衡、系统治理、两手发力的治水思路，将永定河建设成为流动的河、绿色的河、清洁的河、安全的河。
应为事项正反记录核对
-/
def check_6f3c9167d9fc_3 : Rule :=
  ⟨"永定河保护", .duty, "坚持中国共产党的领导，贯彻落实京津冀协同发展重大国家战略，遵循节水优先、空间均衡、系统治理、两手发力的治水思路，将永定河建设成为流动的河、绿色的河、清洁的河、安全的河"⟩
theorem rule_6f3c9167d9fc_3 (e : Evidence) :
    (review check_6f3c9167d9fc_3 e = present check_6f3c9167d9fc_3.mode ↔ eligible check_6f3c9167d9fc_3 e ∧
      e.confirms check_6f3c9167d9fc_3.conduct = .yes ∧ e.refutes check_6f3c9167d9fc_3.conduct = .no) ∧
    (review check_6f3c9167d9fc_3 e = absent check_6f3c9167d9fc_3.mode ↔ eligible check_6f3c9167d9fc_3 e ∧
      e.confirms check_6f3c9167d9fc_3.conduct = .no ∧ e.refutes check_6f3c9167d9fc_3.conduct = .yes) ∧
    (review check_6f3c9167d9fc_3 e = .conflict ↔ eligible check_6f3c9167d9fc_3 e ∧
      e.confirms check_6f3c9167d9fc_3.conduct = .yes ∧ e.refutes check_6f3c9167d9fc_3.conduct = .yes) :=
  outcomes check_6f3c9167d9fc_3 e
example : tests check_6f3c9167d9fc_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第四十九条（节选）　有关县级以上人民政府及其有关部门应当与毗邻行政区域就防洪减灾、水生态保护、行政执法、产业协同等事项加强沟通协商。
应为事项正反记录核对
-/
def check_6f3c9167d9fc_49 : Rule :=
  ⟨"有关县级以上人民政府及其有关部门", .duty, "与毗邻行政区域就防洪减灾、水生态保护、行政执法、产业协同等事项加强沟通协商"⟩
theorem rule_6f3c9167d9fc_49 (e : Evidence) :
    (review check_6f3c9167d9fc_49 e = present check_6f3c9167d9fc_49.mode ↔ eligible check_6f3c9167d9fc_49 e ∧
      e.confirms check_6f3c9167d9fc_49.conduct = .yes ∧ e.refutes check_6f3c9167d9fc_49.conduct = .no) ∧
    (review check_6f3c9167d9fc_49 e = absent check_6f3c9167d9fc_49.mode ↔ eligible check_6f3c9167d9fc_49 e ∧
      e.confirms check_6f3c9167d9fc_49.conduct = .no ∧ e.refutes check_6f3c9167d9fc_49.conduct = .yes) ∧
    (review check_6f3c9167d9fc_49 e = .conflict ↔ eligible check_6f3c9167d9fc_49 e ∧
      e.confirms check_6f3c9167d9fc_49.conduct = .yes ∧ e.refutes check_6f3c9167d9fc_49.conduct = .yes) :=
  outcomes check_6f3c9167d9fc_49 e
example : tests check_6f3c9167d9fc_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15358702937c1
原文节选
第十八条（节选）　发展改革、国有资产管理、市场监督管理、商务、工业和信息化等部门应当结合经营主体的类型和特点开展法治宣传教育，支持和帮助经营主体加强合规建设、防范法律风险，引导经营主体依法经营、规范管理、诚实守信，营造法治化营商环境。
应为事项正反记录核对
-/
def check_413d8c4abd9b_18 : Rule :=
  ⟨"发展改革、国有资产管理、市场监督管理、商务、工业和信息化等部门", .duty, "结合经营主体的类型和特点开展法治宣传教育，支持和帮助经营主体加强合规建设、防范法律风险，引导经营主体依法经营、规范管理、诚实守信，营造法治化营商环境"⟩
theorem rule_413d8c4abd9b_18 (e : Evidence) :
    (review check_413d8c4abd9b_18 e = present check_413d8c4abd9b_18.mode ↔ eligible check_413d8c4abd9b_18 e ∧
      e.confirms check_413d8c4abd9b_18.conduct = .yes ∧ e.refutes check_413d8c4abd9b_18.conduct = .no) ∧
    (review check_413d8c4abd9b_18 e = absent check_413d8c4abd9b_18.mode ↔ eligible check_413d8c4abd9b_18 e ∧
      e.confirms check_413d8c4abd9b_18.conduct = .no ∧ e.refutes check_413d8c4abd9b_18.conduct = .yes) ∧
    (review check_413d8c4abd9b_18 e = .conflict ↔ eligible check_413d8c4abd9b_18 e ∧
      e.confirms check_413d8c4abd9b_18.conduct = .yes ∧ e.refutes check_413d8c4abd9b_18.conduct = .yes) :=
  outcomes check_413d8c4abd9b_18 e
example : tests check_413d8c4abd9b_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b8a6efbe7243
原文节选
第二十五条（节选）　测绘成果生产、保管、利用单位应当对属于国家秘密的测绘成果的获取、持有、提供、利用、销毁情况进行登记并长期保存，实行可追溯管理。
应为事项正反记录核对
-/
def check_cd176c1254da_25 : Rule :=
  ⟨"测绘成果生产、保管、利用单位", .duty, "对属于国家秘密的测绘成果的获取、持有、提供、利用、销毁情况进行登记并长期保存，实行可追溯管理"⟩
theorem rule_cd176c1254da_25 (e : Evidence) :
    (review check_cd176c1254da_25 e = present check_cd176c1254da_25.mode ↔ eligible check_cd176c1254da_25 e ∧
      e.confirms check_cd176c1254da_25.conduct = .yes ∧ e.refutes check_cd176c1254da_25.conduct = .no) ∧
    (review check_cd176c1254da_25 e = absent check_cd176c1254da_25.mode ↔ eligible check_cd176c1254da_25 e ∧
      e.confirms check_cd176c1254da_25.conduct = .no ∧ e.refutes check_cd176c1254da_25.conduct = .yes) ∧
    (review check_cd176c1254da_25 e = .conflict ↔ eligible check_cd176c1254da_25 e ∧
      e.confirms check_cd176c1254da_25.conduct = .yes ∧ e.refutes check_cd176c1254da_25.conduct = .yes) :=
  outcomes check_cd176c1254da_25 e
example : tests check_cd176c1254da_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第三十七条（节选）　从事演出业的经营者应当保证演出的演员、内容、时间与广告宣传相符。
应为事项正反记录核对
-/
def check_e832468b6ebf_37 : Rule :=
  ⟨"从事演出业的经营者", .duty, "保证演出的演员、内容、时间与广告宣传相符"⟩
theorem rule_e832468b6ebf_37 (e : Evidence) :
    (review check_e832468b6ebf_37 e = present check_e832468b6ebf_37.mode ↔ eligible check_e832468b6ebf_37 e ∧
      e.confirms check_e832468b6ebf_37.conduct = .yes ∧ e.refutes check_e832468b6ebf_37.conduct = .no) ∧
    (review check_e832468b6ebf_37 e = absent check_e832468b6ebf_37.mode ↔ eligible check_e832468b6ebf_37 e ∧
      e.confirms check_e832468b6ebf_37.conduct = .no ∧ e.refutes check_e832468b6ebf_37.conduct = .yes) ∧
    (review check_e832468b6ebf_37 e = .conflict ↔ eligible check_e832468b6ebf_37 e ∧
      e.confirms check_e832468b6ebf_37.conduct = .yes ∧ e.refutes check_e832468b6ebf_37.conduct = .yes) :=
  outcomes check_e832468b6ebf_37 e
example : tests check_e832468b6ebf_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省港口污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0196dbe1f233f
原文节选
第十五条（节选）　港口建设应当设置与其吞吐能力和货物种类相适应的防污设施。
应为事项正反记录核对
-/
def check_abfd3a490c9c_15 : Rule :=
  ⟨"港口建设", .duty, "设置与其吞吐能力和货物种类相适应的防污设施"⟩
theorem rule_abfd3a490c9c_15 (e : Evidence) :
    (review check_abfd3a490c9c_15 e = present check_abfd3a490c9c_15.mode ↔ eligible check_abfd3a490c9c_15 e ∧
      e.confirms check_abfd3a490c9c_15.conduct = .yes ∧ e.refutes check_abfd3a490c9c_15.conduct = .no) ∧
    (review check_abfd3a490c9c_15 e = absent check_abfd3a490c9c_15.mode ↔ eligible check_abfd3a490c9c_15 e ∧
      e.confirms check_abfd3a490c9c_15.conduct = .no ∧ e.refutes check_abfd3a490c9c_15.conduct = .yes) ∧
    (review check_abfd3a490c9c_15 e = .conflict ↔ eligible check_abfd3a490c9c_15 e ∧
      e.confirms check_abfd3a490c9c_15.conduct = .yes ∧ e.refutes check_abfd3a490c9c_15.conduct = .yes) :=
  outcomes check_abfd3a490c9c_15 e
example : tests check_abfd3a490c9c_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc239c8000af1
原文节选
第三条（节选）　燃气工作应当坚持统筹规划、配套建设，保障供应、规范服务，绿色节能、安全高效的原则。
应为事项正反记录核对
-/
def check_b321c6bf1871_3 : Rule :=
  ⟨"燃气工作", .duty, "坚持统筹规划、配套建设，保障供应、规范服务，绿色节能、安全高效的原则"⟩
theorem rule_b321c6bf1871_3 (e : Evidence) :
    (review check_b321c6bf1871_3 e = present check_b321c6bf1871_3.mode ↔ eligible check_b321c6bf1871_3 e ∧
      e.confirms check_b321c6bf1871_3.conduct = .yes ∧ e.refutes check_b321c6bf1871_3.conduct = .no) ∧
    (review check_b321c6bf1871_3 e = absent check_b321c6bf1871_3.mode ↔ eligible check_b321c6bf1871_3 e ∧
      e.confirms check_b321c6bf1871_3.conduct = .no ∧ e.refutes check_b321c6bf1871_3.conduct = .yes) ∧
    (review check_b321c6bf1871_3 e = .conflict ↔ eligible check_b321c6bf1871_3 e ∧
      e.confirms check_b321c6bf1871_3.conduct = .yes ∧ e.refutes check_b321c6bf1871_3.conduct = .yes) :=
  outcomes check_b321c6bf1871_3 e
example : tests check_b321c6bf1871_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第三条（节选）　生态环境保护应当坚持人与自然和谐共生、生态优先、绿色发展，贯彻节约优先、保护优先、自然恢复为主的方针，遵循预防为主、综合治理、公众参与、损害担责的原则，实行最严格的生态环境保护制度，不断满足人民日益增长的优美生态环境需要。
应为事项正反记录核对
-/
def check_11bc839b1335_3 : Rule :=
  ⟨"生态环境保护", .duty, "坚持人与自然和谐共生、生态优先、绿色发展，贯彻节约优先、保护优先、自然恢复为主的方针，遵循预防为主、综合治理、公众参与、损害担责的原则，实行最严格的生态环境保护制度，不断满足人民日益增长的优美生态环境需要"⟩
theorem rule_11bc839b1335_3 (e : Evidence) :
    (review check_11bc839b1335_3 e = present check_11bc839b1335_3.mode ↔ eligible check_11bc839b1335_3 e ∧
      e.confirms check_11bc839b1335_3.conduct = .yes ∧ e.refutes check_11bc839b1335_3.conduct = .no) ∧
    (review check_11bc839b1335_3 e = absent check_11bc839b1335_3.mode ↔ eligible check_11bc839b1335_3 e ∧
      e.confirms check_11bc839b1335_3.conduct = .no ∧ e.refutes check_11bc839b1335_3.conduct = .yes) ∧
    (review check_11bc839b1335_3 e = .conflict ↔ eligible check_11bc839b1335_3 e ∧
      e.confirms check_11bc839b1335_3.conduct = .yes ∧ e.refutes check_11bc839b1335_3.conduct = .yes) :=
  outcomes check_11bc839b1335_3 e
example : tests check_11bc839b1335_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第三十七条（节选）　信用主体应当在开展金融活动、市场交易、企业治理、行业管理、社会公益等活动中使用信用信息，防范交易风险。
应为事项正反记录核对
-/
def check_c80fa973b298_37 : Rule :=
  ⟨"信用主体", .duty, "在开展金融活动、市场交易、企业治理、行业管理、社会公益等活动中使用信用信息，防范交易风险"⟩
theorem rule_c80fa973b298_37 (e : Evidence) :
    (review check_c80fa973b298_37 e = present check_c80fa973b298_37.mode ↔ eligible check_c80fa973b298_37 e ∧
      e.confirms check_c80fa973b298_37.conduct = .yes ∧ e.refutes check_c80fa973b298_37.conduct = .no) ∧
    (review check_c80fa973b298_37 e = absent check_c80fa973b298_37.mode ↔ eligible check_c80fa973b298_37 e ∧
      e.confirms check_c80fa973b298_37.conduct = .no ∧ e.refutes check_c80fa973b298_37.conduct = .yes) ∧
    (review check_c80fa973b298_37 e = .conflict ↔ eligible check_c80fa973b298_37 e ∧
      e.confirms check_c80fa973b298_37.conduct = .yes ∧ e.refutes check_c80fa973b298_37.conduct = .yes) :=
  outcomes check_c80fa973b298_37 e
example : tests check_c80fa973b298_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第十条（节选）　各级卫生、计划生育和环境保护行政主管部门应当结合爱国卫生、预防保健、健康教育、常见病与多发病防治和计划生育、优生优育及环境保护等工作，加强科学技术知识的宣传和普及。
应为事项正反记录核对
-/
def check_a84fe293e96d_10 : Rule :=
  ⟨"各级卫生、计划生育和环境保护行政主管部门", .duty, "结合爱国卫生、预防保健、健康教育、常见病与多发病防治和计划生育、优生优育及环境保护等工作，加强科学技术知识的宣传和普及"⟩
theorem rule_a84fe293e96d_10 (e : Evidence) :
    (review check_a84fe293e96d_10 e = present check_a84fe293e96d_10.mode ↔ eligible check_a84fe293e96d_10 e ∧
      e.confirms check_a84fe293e96d_10.conduct = .yes ∧ e.refutes check_a84fe293e96d_10.conduct = .no) ∧
    (review check_a84fe293e96d_10 e = absent check_a84fe293e96d_10.mode ↔ eligible check_a84fe293e96d_10 e ∧
      e.confirms check_a84fe293e96d_10.conduct = .no ∧ e.refutes check_a84fe293e96d_10.conduct = .yes) ∧
    (review check_a84fe293e96d_10 e = .conflict ↔ eligible check_a84fe293e96d_10 e ∧
      e.confirms check_a84fe293e96d_10.conduct = .yes ∧ e.refutes check_a84fe293e96d_10.conduct = .yes) :=
  outcomes check_a84fe293e96d_10 e
example : tests check_a84fe293e96d_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第二十七条（节选）　从事科普工作的科学技术人员，应当加强学习，不断更新知识，提高科学文化素质和创造能力。
应为事项正反记录核对
-/
def check_a84fe293e96d_27 : Rule :=
  ⟨"从事科普工作的科学技术人员，", .duty, "加强学习，不断更新知识，提高科学文化素质和创造能力"⟩
theorem rule_a84fe293e96d_27 (e : Evidence) :
    (review check_a84fe293e96d_27 e = present check_a84fe293e96d_27.mode ↔ eligible check_a84fe293e96d_27 e ∧
      e.confirms check_a84fe293e96d_27.conduct = .yes ∧ e.refutes check_a84fe293e96d_27.conduct = .no) ∧
    (review check_a84fe293e96d_27 e = absent check_a84fe293e96d_27.mode ↔ eligible check_a84fe293e96d_27 e ∧
      e.confirms check_a84fe293e96d_27.conduct = .no ∧ e.refutes check_a84fe293e96d_27.conduct = .yes) ∧
    (review check_a84fe293e96d_27 e = .conflict ↔ eligible check_a84fe293e96d_27 e ∧
      e.confirms check_a84fe293e96d_27.conduct = .yes ∧ e.refutes check_a84fe293e96d_27.conduct = .yes) :=
  outcomes check_a84fe293e96d_27 e
example : tests check_a84fe293e96d_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第三条（节选）　科学技术进步工作应当围绕实施创新驱动发展战略和科教兴冀战略，立足经济建设和社会发展重大需求，推进以科学技术创新为核心的全面创新，为实现创新发展、绿色发展、高质量发展提供科技支撑，建设创新型河北。
应为事项正反记录核对
-/
def check_cbd3cffa2f55_3 : Rule :=
  ⟨"科学技术进步工作", .duty, "围绕实施创新驱动发展战略和科教兴冀战略，立足经济建设和社会发展重大需求，推进以科学技术创新为核心的全面创新，为实现创新发展、绿色发展、高质量发展提供科技支撑，建设创新型河北"⟩
theorem rule_cbd3cffa2f55_3 (e : Evidence) :
    (review check_cbd3cffa2f55_3 e = present check_cbd3cffa2f55_3.mode ↔ eligible check_cbd3cffa2f55_3 e ∧
      e.confirms check_cbd3cffa2f55_3.conduct = .yes ∧ e.refutes check_cbd3cffa2f55_3.conduct = .no) ∧
    (review check_cbd3cffa2f55_3 e = absent check_cbd3cffa2f55_3.mode ↔ eligible check_cbd3cffa2f55_3 e ∧
      e.confirms check_cbd3cffa2f55_3.conduct = .no ∧ e.refutes check_cbd3cffa2f55_3.conduct = .yes) ∧
    (review check_cbd3cffa2f55_3 e = .conflict ↔ eligible check_cbd3cffa2f55_3 e ∧
      e.confirms check_cbd3cffa2f55_3.conduct = .yes ∧ e.refutes check_cbd3cffa2f55_3.conduct = .yes) :=
  outcomes check_cbd3cffa2f55_3 e
example : tests check_cbd3cffa2f55_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第二十四条（节选）　包车客运经营者应当持有包车票或者包车合同，凭包车客运标志牌，按照约定的起始地、目的地和线路行驶。
应为事项正反记录核对
-/
def check_58bf283e4050_24 : Rule :=
  ⟨"包车客运经营者", .duty, "持有包车票或者包车合同，凭包车客运标志牌，按照约定的起始地、目的地和线路行驶"⟩
theorem rule_58bf283e4050_24 (e : Evidence) :
    (review check_58bf283e4050_24 e = present check_58bf283e4050_24.mode ↔ eligible check_58bf283e4050_24 e ∧
      e.confirms check_58bf283e4050_24.conduct = .yes ∧ e.refutes check_58bf283e4050_24.conduct = .no) ∧
    (review check_58bf283e4050_24 e = absent check_58bf283e4050_24.mode ↔ eligible check_58bf283e4050_24 e ∧
      e.confirms check_58bf283e4050_24.conduct = .no ∧ e.refutes check_58bf283e4050_24.conduct = .yes) ∧
    (review check_58bf283e4050_24 e = .conflict ↔ eligible check_58bf283e4050_24 e ∧
      e.confirms check_58bf283e4050_24.conduct = .yes ∧ e.refutes check_58bf283e4050_24.conduct = .yes) :=
  outcomes check_58bf283e4050_24 e
example : tests check_58bf283e4050_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca4f74c135125
原文节选
第四十四条（节选）　用于汽车租赁经营的车辆，经营者应当到所在地交通运输主管部门办理车辆备案手续，领取车辆备案证明文件。
应为事项正反记录核对
-/
def check_58bf283e4050_44 : Rule :=
  ⟨"用于汽车租赁经营的车辆，经营者", .duty, "到所在地交通运输主管部门办理车辆备案手续，领取车辆备案证明文件"⟩
theorem rule_58bf283e4050_44 (e : Evidence) :
    (review check_58bf283e4050_44 e = present check_58bf283e4050_44.mode ↔ eligible check_58bf283e4050_44 e ∧
      e.confirms check_58bf283e4050_44.conduct = .yes ∧ e.refutes check_58bf283e4050_44.conduct = .no) ∧
    (review check_58bf283e4050_44 e = absent check_58bf283e4050_44.mode ↔ eligible check_58bf283e4050_44 e ∧
      e.confirms check_58bf283e4050_44.conduct = .no ∧ e.refutes check_58bf283e4050_44.conduct = .yes) ∧
    (review check_58bf283e4050_44 e = .conflict ↔ eligible check_58bf283e4050_44 e ∧
      e.confirms check_58bf283e4050_44.conduct = .yes ∧ e.refutes check_58bf283e4050_44.conduct = .yes) :=
  outcomes check_58bf283e4050_44 e
example : tests check_58bf283e4050_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第五条（节选）　重点建设项目稽察工作应当坚持依法办事，实事求是，客观公正原则。
应为事项正反记录核对
-/
def check_a0af615bae36_5 : Rule :=
  ⟨"重点建设项目稽察工作", .duty, "坚持依法办事，实事求是，客观公正原则"⟩
theorem rule_a0af615bae36_5 (e : Evidence) :
    (review check_a0af615bae36_5 e = present check_a0af615bae36_5.mode ↔ eligible check_a0af615bae36_5 e ∧
      e.confirms check_a0af615bae36_5.conduct = .yes ∧ e.refutes check_a0af615bae36_5.conduct = .no) ∧
    (review check_a0af615bae36_5 e = absent check_a0af615bae36_5.mode ↔ eligible check_a0af615bae36_5 e ∧
      e.confirms check_a0af615bae36_5.conduct = .no ∧ e.refutes check_a0af615bae36_5.conduct = .yes) ∧
    (review check_a0af615bae36_5 e = .conflict ↔ eligible check_a0af615bae36_5 e ∧
      e.confirms check_a0af615bae36_5.conduct = .yes ∧ e.refutes check_a0af615bae36_5.conduct = .yes) :=
  outcomes check_a0af615bae36_5 e
example : tests check_a0af615bae36_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省防汛避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff4c20f4511
原文节选
第三条（节选）　防汛避险人员转移工作应当坚持人民至上、生命至上，遵循统一指挥、分级负责、属地管理、社会参与原则，坚持应转尽转、应转必转、应转早转、适当扩面，最大限度保障人民群众生命安全。
应为事项正反记录核对
-/
def check_959df57371de_3 : Rule :=
  ⟨"防汛避险人员转移工作", .duty, "坚持人民至上、生命至上，遵循统一指挥、分级负责、属地管理、社会参与原则，坚持应转尽转、应转必转、应转早转、适当扩面，最大限度保障人民群众生命安全"⟩
theorem rule_959df57371de_3 (e : Evidence) :
    (review check_959df57371de_3 e = present check_959df57371de_3.mode ↔ eligible check_959df57371de_3 e ∧
      e.confirms check_959df57371de_3.conduct = .yes ∧ e.refutes check_959df57371de_3.conduct = .no) ∧
    (review check_959df57371de_3 e = absent check_959df57371de_3.mode ↔ eligible check_959df57371de_3 e ∧
      e.confirms check_959df57371de_3.conduct = .no ∧ e.refutes check_959df57371de_3.conduct = .yes) ∧
    (review check_959df57371de_3 e = .conflict ↔ eligible check_959df57371de_3 e ∧
      e.confirms check_959df57371de_3.conduct = .yes ∧ e.refutes check_959df57371de_3.conduct = .yes) :=
  outcomes check_959df57371de_3 e
example : tests check_959df57371de_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《白洋淀生态环境治理和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786d00301a22d5
原文节选
第二十五条（节选）　依法实行排污登记管理的污染物产生量、排放量和对环境影响程度都很小的企业事业单位和其他生产经营者，应当按照国家有关规定填报排污登记表，不需要申请取得排污许可证。
应为事项正反记录核对
-/
def check_907bf1a50a3d_25 : Rule :=
  ⟨"依法实行排污登记管理的污染物产生量、排放量和对环境影响程度都很小的企业事业单位和其他生产经营者，", .duty, "按照国家有关规定填报排污登记表，不需要申请取得排污许可证"⟩
theorem rule_907bf1a50a3d_25 (e : Evidence) :
    (review check_907bf1a50a3d_25 e = present check_907bf1a50a3d_25.mode ↔ eligible check_907bf1a50a3d_25 e ∧
      e.confirms check_907bf1a50a3d_25.conduct = .yes ∧ e.refutes check_907bf1a50a3d_25.conduct = .no) ∧
    (review check_907bf1a50a3d_25 e = absent check_907bf1a50a3d_25.mode ↔ eligible check_907bf1a50a3d_25 e ∧
      e.confirms check_907bf1a50a3d_25.conduct = .no ∧ e.refutes check_907bf1a50a3d_25.conduct = .yes) ∧
    (review check_907bf1a50a3d_25 e = .conflict ↔ eligible check_907bf1a50a3d_25 e ∧
      e.confirms check_907bf1a50a3d_25.conduct = .yes ∧ e.refutes check_907bf1a50a3d_25.conduct = .yes) :=
  outcomes check_907bf1a50a3d_25 e
example : tests check_907bf1a50a3d_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
