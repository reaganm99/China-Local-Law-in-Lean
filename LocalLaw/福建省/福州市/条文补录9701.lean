import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第十五条（节选）　法规草案应当体例正确、结构合理、逻辑严谨、条理清楚、文字规范。
应为事项正反记录核对
-/
def check_9a18f0e06cd7_15 : Rule :=
  ⟨"法规草案", .duty, "体例正确、结构合理、逻辑严谨、条理清楚、文字规范"⟩
theorem rule_9a18f0e06cd7_15 (e : Evidence) :
    (review check_9a18f0e06cd7_15 e = present check_9a18f0e06cd7_15.mode ↔ eligible check_9a18f0e06cd7_15 e ∧
      e.confirms check_9a18f0e06cd7_15.conduct = .yes ∧ e.refutes check_9a18f0e06cd7_15.conduct = .no) ∧
    (review check_9a18f0e06cd7_15 e = absent check_9a18f0e06cd7_15.mode ↔ eligible check_9a18f0e06cd7_15 e ∧
      e.confirms check_9a18f0e06cd7_15.conduct = .no ∧ e.refutes check_9a18f0e06cd7_15.conduct = .yes) ∧
    (review check_9a18f0e06cd7_15 e = .conflict ↔ eligible check_9a18f0e06cd7_15 e ∧
      e.confirms check_9a18f0e06cd7_15.conduct = .yes ∧ e.refutes check_9a18f0e06cd7_15.conduct = .yes) :=
  outcomes check_9a18f0e06cd7_15 e
example : tests check_9a18f0e06cd7_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第三十一条（节选）　历史文化街区、历史风貌区的重大开发、建设，市人民政府应当征集市民意见，组织专家论证，制订建设方案，报请市人民代表大会或者其常务委员会决定。
应为事项正反记录核对
-/
def check_25f57fdafde8_31 : Rule :=
  ⟨"历史文化街区、历史风貌区的重大开发、建设，市人民政府", .duty, "征集市民意见，组织专家论证，制订建设方案，报请市人民代表大会或者其常务委员会决定"⟩
theorem rule_25f57fdafde8_31 (e : Evidence) :
    (review check_25f57fdafde8_31 e = present check_25f57fdafde8_31.mode ↔ eligible check_25f57fdafde8_31 e ∧
      e.confirms check_25f57fdafde8_31.conduct = .yes ∧ e.refutes check_25f57fdafde8_31.conduct = .no) ∧
    (review check_25f57fdafde8_31 e = absent check_25f57fdafde8_31.mode ↔ eligible check_25f57fdafde8_31 e ∧
      e.confirms check_25f57fdafde8_31.conduct = .no ∧ e.refutes check_25f57fdafde8_31.conduct = .yes) ∧
    (review check_25f57fdafde8_31 e = .conflict ↔ eligible check_25f57fdafde8_31 e ∧
      e.confirms check_25f57fdafde8_31.conduct = .yes ∧ e.refutes check_25f57fdafde8_31.conduct = .yes) :=
  outcomes check_25f57fdafde8_31 e
example : tests check_25f57fdafde8_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d94b4479
原文节选
第三条（节选）　制定和实施城乡规划应当以人为本，注重科学性、前瞻性和可操作性。
应为事项正反记录核对
-/
def check_563a7d952d40_3 : Rule :=
  ⟨"制定和实施城乡规划", .duty, "以人为本，注重科学性、前瞻性和可操作性"⟩
theorem rule_563a7d952d40_3 (e : Evidence) :
    (review check_563a7d952d40_3 e = present check_563a7d952d40_3.mode ↔ eligible check_563a7d952d40_3 e ∧
      e.confirms check_563a7d952d40_3.conduct = .yes ∧ e.refutes check_563a7d952d40_3.conduct = .no) ∧
    (review check_563a7d952d40_3 e = absent check_563a7d952d40_3.mode ↔ eligible check_563a7d952d40_3 e ∧
      e.confirms check_563a7d952d40_3.conduct = .no ∧ e.refutes check_563a7d952d40_3.conduct = .yes) ∧
    (review check_563a7d952d40_3 e = .conflict ↔ eligible check_563a7d952d40_3 e ∧
      e.confirms check_563a7d952d40_3.conduct = .yes ∧ e.refutes check_563a7d952d40_3.conduct = .yes) :=
  outcomes check_563a7d952d40_3 e
example : tests check_563a7d952d40_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第四条（节选）　城市排水设施必须坚持统一规划、配套建设，有偿使用和污水集中处理的原则。
应为事项正反记录核对
-/
def check_148c18c0bd02_4 : Rule :=
  ⟨"城市排水设施", .duty, "坚持统一规划、配套建设，有偿使用和污水集中处理的原则"⟩
theorem rule_148c18c0bd02_4 (e : Evidence) :
    (review check_148c18c0bd02_4 e = present check_148c18c0bd02_4.mode ↔ eligible check_148c18c0bd02_4 e ∧
      e.confirms check_148c18c0bd02_4.conduct = .yes ∧ e.refutes check_148c18c0bd02_4.conduct = .no) ∧
    (review check_148c18c0bd02_4 e = absent check_148c18c0bd02_4.mode ↔ eligible check_148c18c0bd02_4 e ∧
      e.confirms check_148c18c0bd02_4.conduct = .no ∧ e.refutes check_148c18c0bd02_4.conduct = .yes) ∧
    (review check_148c18c0bd02_4 e = .conflict ↔ eligible check_148c18c0bd02_4 e ∧
      e.confirms check_148c18c0bd02_4.conduct = .yes ∧ e.refutes check_148c18c0bd02_4.conduct = .yes) :=
  outcomes check_148c18c0bd02_4 e
example : tests check_148c18c0bd02_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市城市部分社会事业设施建设和保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128637403227d
原文节选
第六条（节选）　社会事业设施现有用地和预留用地非因规划调整需要，任何单位或者个人不得占用或者改作他用。
禁止事项正反记录核对
-/
def check_e974e3eb899a_6 : Rule :=
  ⟨"社会事业设施现有用地和预留用地非因规划调整需要，任何单位或者个人", .ban, "占用或者改作他用"⟩
theorem rule_e974e3eb899a_6 (e : Evidence) :
    (review check_e974e3eb899a_6 e = present check_e974e3eb899a_6.mode ↔ eligible check_e974e3eb899a_6 e ∧
      e.confirms check_e974e3eb899a_6.conduct = .yes ∧ e.refutes check_e974e3eb899a_6.conduct = .no) ∧
    (review check_e974e3eb899a_6 e = absent check_e974e3eb899a_6.mode ↔ eligible check_e974e3eb899a_6 e ∧
      e.confirms check_e974e3eb899a_6.conduct = .no ∧ e.refutes check_e974e3eb899a_6.conduct = .yes) ∧
    (review check_e974e3eb899a_6 e = .conflict ↔ eligible check_e974e3eb899a_6 e ∧
      e.confirms check_e974e3eb899a_6.conduct = .yes ∧ e.refutes check_e974e3eb899a_6.conduct = .yes) :=
  outcomes check_e974e3eb899a_6 e
example : tests check_e974e3eb899a_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第十二条（节选）　破损陈旧的，设置单位必须及时维修、更新或者拆除。
应为事项正反记录核对
-/
def check_37220ab34002_12 : Rule :=
  ⟨"破损陈旧的，设置单位", .duty, "及时维修、更新或者拆除"⟩
theorem rule_37220ab34002_12 (e : Evidence) :
    (review check_37220ab34002_12 e = present check_37220ab34002_12.mode ↔ eligible check_37220ab34002_12 e ∧
      e.confirms check_37220ab34002_12.conduct = .yes ∧ e.refutes check_37220ab34002_12.conduct = .no) ∧
    (review check_37220ab34002_12 e = absent check_37220ab34002_12.mode ↔ eligible check_37220ab34002_12 e ∧
      e.confirms check_37220ab34002_12.conduct = .no ∧ e.refutes check_37220ab34002_12.conduct = .yes) ∧
    (review check_37220ab34002_12 e = .conflict ↔ eligible check_37220ab34002_12 e ∧
      e.confirms check_37220ab34002_12.conduct = .yes ∧ e.refutes check_37220ab34002_12.conduct = .yes) :=
  outcomes check_37220ab34002_12 e
example : tests check_37220ab34002_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第十三条（节选）　悬挂的标语条幅，设置或者主办单位应当在活动结束后五天内撤除完毕。
应为事项正反记录核对
-/
def check_37220ab34002_13 : Rule :=
  ⟨"悬挂的标语条幅，设置或者主办单位", .duty, "在活动结束后五天内撤除完毕"⟩
theorem rule_37220ab34002_13 (e : Evidence) :
    (review check_37220ab34002_13 e = present check_37220ab34002_13.mode ↔ eligible check_37220ab34002_13 e ∧
      e.confirms check_37220ab34002_13.conduct = .yes ∧ e.refutes check_37220ab34002_13.conduct = .no) ∧
    (review check_37220ab34002_13 e = absent check_37220ab34002_13.mode ↔ eligible check_37220ab34002_13 e ∧
      e.confirms check_37220ab34002_13.conduct = .no ∧ e.refutes check_37220ab34002_13.conduct = .yes) ∧
    (review check_37220ab34002_13 e = .conflict ↔ eligible check_37220ab34002_13 e ∧
      e.confirms check_37220ab34002_13.conduct = .yes ∧ e.refutes check_37220ab34002_13.conduct = .yes) :=
  outcomes check_37220ab34002_13 e
example : tests check_37220ab34002_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市户外广告设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2df58c6642fe
原文节选
第二十八条（节选）　依法设置的户外广告设施，任何单位或者个人不得擅自占用、拆除、遮盖或者损坏。
禁止事项正反记录核对
-/
def check_b3f0046e0a4e_28 : Rule :=
  ⟨"依法设置的户外广告设施，任何单位或者个人", .ban, "擅自占用、拆除、遮盖或者损坏"⟩
theorem rule_b3f0046e0a4e_28 (e : Evidence) :
    (review check_b3f0046e0a4e_28 e = present check_b3f0046e0a4e_28.mode ↔ eligible check_b3f0046e0a4e_28 e ∧
      e.confirms check_b3f0046e0a4e_28.conduct = .yes ∧ e.refutes check_b3f0046e0a4e_28.conduct = .no) ∧
    (review check_b3f0046e0a4e_28 e = absent check_b3f0046e0a4e_28.mode ↔ eligible check_b3f0046e0a4e_28 e ∧
      e.confirms check_b3f0046e0a4e_28.conduct = .no ∧ e.refutes check_b3f0046e0a4e_28.conduct = .yes) ∧
    (review check_b3f0046e0a4e_28 e = .conflict ↔ eligible check_b3f0046e0a4e_28 e ∧
      e.confirms check_b3f0046e0a4e_28.conduct = .yes ∧ e.refutes check_b3f0046e0a4e_28.conduct = .yes) :=
  outcomes check_b3f0046e0a4e_28 e
example : tests check_b3f0046e0a4e_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市摩崖石刻保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7e0e83054ab
原文节选
第二十三条（节选）　摩崖石刻所在景区、公园的经营管理者应当合理疏导游客，避免因超量人流对摩崖石刻造成人为破坏。
应为事项正反记录核对
-/
def check_f727615c6232_23 : Rule :=
  ⟨"摩崖石刻所在景区、公园的经营管理者", .duty, "合理疏导游客，避免因超量人流对摩崖石刻造成人为破坏"⟩
theorem rule_f727615c6232_23 (e : Evidence) :
    (review check_f727615c6232_23 e = present check_f727615c6232_23.mode ↔ eligible check_f727615c6232_23 e ∧
      e.confirms check_f727615c6232_23.conduct = .yes ∧ e.refutes check_f727615c6232_23.conduct = .no) ∧
    (review check_f727615c6232_23 e = absent check_f727615c6232_23.mode ↔ eligible check_f727615c6232_23 e ∧
      e.confirms check_f727615c6232_23.conduct = .no ∧ e.refutes check_f727615c6232_23.conduct = .yes) ∧
    (review check_f727615c6232_23 e = .conflict ↔ eligible check_f727615c6232_23 e ∧
      e.confirms check_f727615c6232_23.conduct = .yes ∧ e.refutes check_f727615c6232_23.conduct = .yes) :=
  outcomes check_f727615c6232_23 e
example : tests check_f727615c6232_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc89db3d86
原文节选
第二条（节选）　殡葬管理工作应当积极地、有步骤地实行火葬，改革土葬，节约殡葬用地，破除旧的丧葬习俗，倡导文明、节俭办丧事的社会新风尚。
应为事项正反记录核对
-/
def check_76ae26ece708_2 : Rule :=
  ⟨"殡葬管理工作", .duty, "积极地、有步骤地实行火葬，改革土葬，节约殡葬用地，破除旧的丧葬习俗，倡导文明、节俭办丧事的社会新风尚"⟩
theorem rule_76ae26ece708_2 (e : Evidence) :
    (review check_76ae26ece708_2 e = present check_76ae26ece708_2.mode ↔ eligible check_76ae26ece708_2 e ∧
      e.confirms check_76ae26ece708_2.conduct = .yes ∧ e.refutes check_76ae26ece708_2.conduct = .no) ∧
    (review check_76ae26ece708_2 e = absent check_76ae26ece708_2.mode ↔ eligible check_76ae26ece708_2 e ∧
      e.confirms check_76ae26ece708_2.conduct = .no ∧ e.refutes check_76ae26ece708_2.conduct = .yes) ∧
    (review check_76ae26ece708_2 e = .conflict ↔ eligible check_76ae26ece708_2 e ∧
      e.confirms check_76ae26ece708_2.conduct = .yes ∧ e.refutes check_76ae26ece708_2.conduct = .yes) :=
  outcomes check_76ae26ece708_2 e
example : tests check_76ae26ece708_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市燃气管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d9a281cd2
原文节选
第十八条（节选）　燃气经营企业不得向未经批准的瓶装液化气供应站或代办点供气。
禁止事项正反记录核对
-/
def check_101afdfa5aa6_18 : Rule :=
  ⟨"燃气经营企业", .ban, "向未经批准的瓶装液化气供应站或代办点供气"⟩
theorem rule_101afdfa5aa6_18 (e : Evidence) :
    (review check_101afdfa5aa6_18 e = present check_101afdfa5aa6_18.mode ↔ eligible check_101afdfa5aa6_18 e ∧
      e.confirms check_101afdfa5aa6_18.conduct = .yes ∧ e.refutes check_101afdfa5aa6_18.conduct = .no) ∧
    (review check_101afdfa5aa6_18 e = absent check_101afdfa5aa6_18.mode ↔ eligible check_101afdfa5aa6_18 e ∧
      e.confirms check_101afdfa5aa6_18.conduct = .no ∧ e.refutes check_101afdfa5aa6_18.conduct = .yes) ∧
    (review check_101afdfa5aa6_18 e = .conflict ↔ eligible check_101afdfa5aa6_18 e ∧
      e.confirms check_101afdfa5aa6_18.conduct = .yes ∧ e.refutes check_101afdfa5aa6_18.conduct = .yes) :=
  outcomes check_101afdfa5aa6_18 e
example : tests check_101afdfa5aa6_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第三十四条（节选）　物业服务合同期限届满前，业主委员会应当组织召开业主大会会议决定续聘或者另聘物业服务企业，并将决定书面告知物业服务企业。
应为事项正反记录核对
-/
def check_e2cc5eec283e_34 : Rule :=
  ⟨"物业服务合同期限届满前，业主委员会", .duty, "组织召开业主大会会议决定续聘或者另聘物业服务企业，并将决定书面告知物业服务企业"⟩
theorem rule_e2cc5eec283e_34 (e : Evidence) :
    (review check_e2cc5eec283e_34 e = present check_e2cc5eec283e_34.mode ↔ eligible check_e2cc5eec283e_34 e ∧
      e.confirms check_e2cc5eec283e_34.conduct = .yes ∧ e.refutes check_e2cc5eec283e_34.conduct = .no) ∧
    (review check_e2cc5eec283e_34 e = absent check_e2cc5eec283e_34.mode ↔ eligible check_e2cc5eec283e_34 e ∧
      e.confirms check_e2cc5eec283e_34.conduct = .no ∧ e.refutes check_e2cc5eec283e_34.conduct = .yes) ∧
    (review check_e2cc5eec283e_34 e = .conflict ↔ eligible check_e2cc5eec283e_34 e ∧
      e.confirms check_e2cc5eec283e_34.conduct = .yes ∧ e.refutes check_e2cc5eec283e_34.conduct = .yes) :=
  outcomes check_e2cc5eec283e_34 e
example : tests check_e2cc5eec283e_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第十条（节选）　政府鼓励和扶持私营企业创造、培育和发展名牌产品，私营企业有权参加名牌产品的著名、驰名商标的评选和认定。
权利行使正反记录核对
-/
def check_25865606be1a_10 : Rule :=
  ⟨"政府鼓励和扶持私营企业创造、培育和发展名牌产品，私营企业", .right, "参加名牌产品的著名、驰名商标的评选和认定"⟩
theorem rule_25865606be1a_10 (e : Evidence) :
    (review check_25865606be1a_10 e = present check_25865606be1a_10.mode ↔ eligible check_25865606be1a_10 e ∧
      e.confirms check_25865606be1a_10.conduct = .yes ∧ e.refutes check_25865606be1a_10.conduct = .no) ∧
    (review check_25865606be1a_10 e = absent check_25865606be1a_10.mode ↔ eligible check_25865606be1a_10 e ∧
      e.confirms check_25865606be1a_10.conduct = .no ∧ e.refutes check_25865606be1a_10.conduct = .yes) ∧
    (review check_25865606be1a_10 e = .conflict ↔ eligible check_25865606be1a_10 e ∧
      e.confirms check_25865606be1a_10.conduct = .yes ∧ e.refutes check_25865606be1a_10.conduct = .yes) :=
  outcomes check_25865606be1a_10 e
example : tests check_25865606be1a_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市蔬菜基地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286093da1fb4
原文节选
第七条（节选）　市人民政府根据需要每五年可对长期保护区和控制征用区的范围作一次调整，其它任何单位和个人不得擅自变更。
禁止事项正反记录核对
-/
def check_32a5609c54be_7 : Rule :=
  ⟨"市人民政府根据需要每五年可对长期保护区和控制征用区的范围作一次调整，其它任何单位和个人", .ban, "擅自变更"⟩
theorem rule_32a5609c54be_7 (e : Evidence) :
    (review check_32a5609c54be_7 e = present check_32a5609c54be_7.mode ↔ eligible check_32a5609c54be_7 e ∧
      e.confirms check_32a5609c54be_7.conduct = .yes ∧ e.refutes check_32a5609c54be_7.conduct = .no) ∧
    (review check_32a5609c54be_7 e = absent check_32a5609c54be_7.mode ↔ eligible check_32a5609c54be_7 e ∧
      e.confirms check_32a5609c54be_7.conduct = .no ∧ e.refutes check_32a5609c54be_7.conduct = .yes) ∧
    (review check_32a5609c54be_7 e = .conflict ↔ eligible check_32a5609c54be_7 e ∧
      e.confirms check_32a5609c54be_7.conduct = .yes ∧ e.refutes check_32a5609c54be_7.conduct = .yes) :=
  outcomes check_32a5609c54be_7 e
example : tests check_32a5609c54be_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第二十七条（节选）　轨道交通建设、运营单位应当按照规定的标准和要求，在轨道交通车站配套建设无障碍设施，设置指示标志，并进行日常维护。
应为事项正反记录核对
-/
def check_c1c8ed7b74ac_27 : Rule :=
  ⟨"轨道交通建设、运营单位", .duty, "按照规定的标准和要求，在轨道交通车站配套建设无障碍设施，设置指示标志，并进行日常维护"⟩
theorem rule_c1c8ed7b74ac_27 (e : Evidence) :
    (review check_c1c8ed7b74ac_27 e = present check_c1c8ed7b74ac_27.mode ↔ eligible check_c1c8ed7b74ac_27 e ∧
      e.confirms check_c1c8ed7b74ac_27.conduct = .yes ∧ e.refutes check_c1c8ed7b74ac_27.conduct = .no) ∧
    (review check_c1c8ed7b74ac_27 e = absent check_c1c8ed7b74ac_27.mode ↔ eligible check_c1c8ed7b74ac_27 e ∧
      e.confirms check_c1c8ed7b74ac_27.conduct = .no ∧ e.refutes check_c1c8ed7b74ac_27.conduct = .yes) ∧
    (review check_c1c8ed7b74ac_27 e = .conflict ↔ eligible check_c1c8ed7b74ac_27 e ∧
      e.confirms check_c1c8ed7b74ac_27.conduct = .yes ∧ e.refutes check_c1c8ed7b74ac_27.conduct = .yes) :=
  outcomes check_c1c8ed7b74ac_27 e
example : tests check_c1c8ed7b74ac_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4b9a834d9
原文节选
第三十六条（节选）　在轨道交通控制保护区范围内进行可能影响轨道交通设施安全的活动的，建设单位或者施工单位应当制定轨道交通设施保护方案，征求轨道交通建设、运营单位的意见，按照有关程序办理审批手续。
应为事项正反记录核对
-/
def check_c1c8ed7b74ac_36 : Rule :=
  ⟨"在轨道交通控制保护区范围内进行可能影响轨道交通设施安全的活动的，建设单位或者施工单位", .duty, "制定轨道交通设施保护方案，征求轨道交通建设、运营单位的意见，按照有关程序办理审批手续"⟩
theorem rule_c1c8ed7b74ac_36 (e : Evidence) :
    (review check_c1c8ed7b74ac_36 e = present check_c1c8ed7b74ac_36.mode ↔ eligible check_c1c8ed7b74ac_36 e ∧
      e.confirms check_c1c8ed7b74ac_36.conduct = .yes ∧ e.refutes check_c1c8ed7b74ac_36.conduct = .no) ∧
    (review check_c1c8ed7b74ac_36 e = absent check_c1c8ed7b74ac_36.mode ↔ eligible check_c1c8ed7b74ac_36 e ∧
      e.confirms check_c1c8ed7b74ac_36.conduct = .no ∧ e.refutes check_c1c8ed7b74ac_36.conduct = .yes) ∧
    (review check_c1c8ed7b74ac_36 e = .conflict ↔ eligible check_c1c8ed7b74ac_36 e ∧
      e.confirms check_c1c8ed7b74ac_36.conduct = .yes ∧ e.refutes check_c1c8ed7b74ac_36.conduct = .yes) :=
  outcomes check_c1c8ed7b74ac_36 e
example : tests check_c1c8ed7b74ac_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《福州市软木画技艺保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b61232bb601c1
原文节选
第四条（节选）　软木画技艺的保护工作应当坚持保护传承为主，鼓励创新发展的原则。
应为事项正反记录核对
-/
def check_458bcebead27_4 : Rule :=
  ⟨"软木画技艺的保护工作", .duty, "坚持保护传承为主，鼓励创新发展的原则"⟩
theorem rule_458bcebead27_4 (e : Evidence) :
    (review check_458bcebead27_4 e = present check_458bcebead27_4.mode ↔ eligible check_458bcebead27_4 e ∧
      e.confirms check_458bcebead27_4.conduct = .yes ∧ e.refutes check_458bcebead27_4.conduct = .no) ∧
    (review check_458bcebead27_4 e = absent check_458bcebead27_4.mode ↔ eligible check_458bcebead27_4 e ∧
      e.confirms check_458bcebead27_4.conduct = .no ∧ e.refutes check_458bcebead27_4.conduct = .yes) ∧
    (review check_458bcebead27_4 e = .conflict ↔ eligible check_458bcebead27_4 e ∧
      e.confirms check_458bcebead27_4.conduct = .yes ∧ e.refutes check_458bcebead27_4.conduct = .yes) :=
  outcomes check_458bcebead27_4 e
example : tests check_458bcebead27_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
