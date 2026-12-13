import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第三条（节选）　乡村旅游发展应当坚持政府引导、市场主导、村民参与、生态优先、全域统筹、文旅融合、产业协同、因地制宜、突出特色的原则，实现经济效益、社会效益和生态效益相统一。
应为事项正反记录核对
-/
def check_63da0db82e1a_3 : Rule :=
  ⟨"乡村旅游发展", .duty, "坚持政府引导、市场主导、村民参与、生态优先、全域统筹、文旅融合、产业协同、因地制宜、突出特色的原则，实现经济效益、社会效益和生态效益相统一"⟩
theorem rule_63da0db82e1a_3 (e : Evidence) :
    (review check_63da0db82e1a_3 e = present check_63da0db82e1a_3.mode ↔ eligible check_63da0db82e1a_3 e ∧
      e.confirms check_63da0db82e1a_3.conduct = .yes ∧ e.refutes check_63da0db82e1a_3.conduct = .no) ∧
    (review check_63da0db82e1a_3 e = absent check_63da0db82e1a_3.mode ↔ eligible check_63da0db82e1a_3 e ∧
      e.confirms check_63da0db82e1a_3.conduct = .no ∧ e.refutes check_63da0db82e1a_3.conduct = .yes) ∧
    (review check_63da0db82e1a_3 e = .conflict ↔ eligible check_63da0db82e1a_3 e ∧
      e.confirms check_63da0db82e1a_3.conduct = .yes ∧ e.refutes check_63da0db82e1a_3.conduct = .yes) :=
  outcomes check_63da0db82e1a_3 e
example : tests check_63da0db82e1a_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第四十二条（节选）　地方性法规被修改的，报经省人民代表大会常务委员会批准后，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_64a97f9c26ef_42 : Rule :=
  ⟨"地方性法规被修改的，报经省人民代表大会常务委员会批准后，", .duty, "公布新的法规文本"⟩
theorem rule_64a97f9c26ef_42 (e : Evidence) :
    (review check_64a97f9c26ef_42 e = present check_64a97f9c26ef_42.mode ↔ eligible check_64a97f9c26ef_42 e ∧
      e.confirms check_64a97f9c26ef_42.conduct = .yes ∧ e.refutes check_64a97f9c26ef_42.conduct = .no) ∧
    (review check_64a97f9c26ef_42 e = absent check_64a97f9c26ef_42.mode ↔ eligible check_64a97f9c26ef_42 e ∧
      e.confirms check_64a97f9c26ef_42.conduct = .no ∧ e.refutes check_64a97f9c26ef_42.conduct = .yes) ∧
    (review check_64a97f9c26ef_42 e = .conflict ↔ eligible check_64a97f9c26ef_42 e ∧
      e.confirms check_64a97f9c26ef_42.conduct = .yes ∧ e.refutes check_64a97f9c26ef_42.conduct = .yes) :=
  outcomes check_64a97f9c26ef_42 e
example : tests check_64a97f9c26ef_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第四十八条（节选）　制定、修改的地方性法规公布实施满一年后，负责法规实施的机关、单位应当将地方性法规实施情况书面报常务委员会。
应为事项正反记录核对
-/
def check_64a97f9c26ef_48 : Rule :=
  ⟨"制定、修改的地方性法规公布实施满一年后，负责法规实施的机关、单位", .duty, "将地方性法规实施情况书面报常务委员会"⟩
theorem rule_64a97f9c26ef_48 (e : Evidence) :
    (review check_64a97f9c26ef_48 e = present check_64a97f9c26ef_48.mode ↔ eligible check_64a97f9c26ef_48 e ∧
      e.confirms check_64a97f9c26ef_48.conduct = .yes ∧ e.refutes check_64a97f9c26ef_48.conduct = .no) ∧
    (review check_64a97f9c26ef_48 e = absent check_64a97f9c26ef_48.mode ↔ eligible check_64a97f9c26ef_48 e ∧
      e.confirms check_64a97f9c26ef_48.conduct = .no ∧ e.refutes check_64a97f9c26ef_48.conduct = .yes) ∧
    (review check_64a97f9c26ef_48 e = .conflict ↔ eligible check_64a97f9c26ef_48 e ∧
      e.confirms check_64a97f9c26ef_48.conduct = .yes ∧ e.refutes check_64a97f9c26ef_48.conduct = .yes) :=
  outcomes check_64a97f9c26ef_48 e
example : tests check_64a97f9c26ef_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第四十条（节选）　从事机动车喷漆、维修养护、清洗和服装干洗等污染环境的作业单位或者个人，应当按照国家有关标准或者要求设置异味和废气处理装置等污染防治设施并保持正常使用，防止影响周边环境。
应为事项正反记录核对
-/
def check_acc75c4018f7_40 : Rule :=
  ⟨"从事机动车喷漆、维修养护、清洗和服装干洗等污染环境的作业单位或者个人，", .duty, "按照国家有关标准或者要求设置异味和废气处理装置等污染防治设施并保持正常使用，防止影响周边环境"⟩
theorem rule_acc75c4018f7_40 (e : Evidence) :
    (review check_acc75c4018f7_40 e = present check_acc75c4018f7_40.mode ↔ eligible check_acc75c4018f7_40 e ∧
      e.confirms check_acc75c4018f7_40.conduct = .yes ∧ e.refutes check_acc75c4018f7_40.conduct = .no) ∧
    (review check_acc75c4018f7_40 e = absent check_acc75c4018f7_40.mode ↔ eligible check_acc75c4018f7_40 e ∧
      e.confirms check_acc75c4018f7_40.conduct = .no ∧ e.refutes check_acc75c4018f7_40.conduct = .yes) ∧
    (review check_acc75c4018f7_40 e = .conflict ↔ eligible check_acc75c4018f7_40 e ∧
      e.confirms check_acc75c4018f7_40.conduct = .yes ∧ e.refutes check_acc75c4018f7_40.conduct = .yes) :=
  outcomes check_acc75c4018f7_40 e
example : tests check_acc75c4018f7_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第三条（节选）　爱国卫生工作应当以人民健康为中心，坚持政府主导、部门协作、全民参与、预防为主、科学治理、社会监督的原则。
应为事项正反记录核对
-/
def check_872408d1a3ee_3 : Rule :=
  ⟨"爱国卫生工作", .duty, "以人民健康为中心，坚持政府主导、部门协作、全民参与、预防为主、科学治理、社会监督的原则"⟩
theorem rule_872408d1a3ee_3 (e : Evidence) :
    (review check_872408d1a3ee_3 e = present check_872408d1a3ee_3.mode ↔ eligible check_872408d1a3ee_3 e ∧
      e.confirms check_872408d1a3ee_3.conduct = .yes ∧ e.refutes check_872408d1a3ee_3.conduct = .no) ∧
    (review check_872408d1a3ee_3 e = absent check_872408d1a3ee_3.mode ↔ eligible check_872408d1a3ee_3 e ∧
      e.confirms check_872408d1a3ee_3.conduct = .no ∧ e.refutes check_872408d1a3ee_3.conduct = .yes) ∧
    (review check_872408d1a3ee_3 e = .conflict ↔ eligible check_872408d1a3ee_3 e ∧
      e.confirms check_872408d1a3ee_3.conduct = .yes ∧ e.refutes check_872408d1a3ee_3.conduct = .yes) :=
  outcomes check_872408d1a3ee_3 e
example : tests check_872408d1a3ee_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第四条（节选）　移风易俗工作应当坚持政府引导、社会协同、依法依规、民主管理、因地制宜的原则,健全自治、法治与德治相结合的工作机制。
应为事项正反记录核对
-/
def check_80f7b6d93112_4 : Rule :=
  ⟨"移风易俗工作", .duty, "坚持政府引导、社会协同、依法依规、民主管理、因地制宜的原则,健全自治、法治与德治相结合的工作机制"⟩
theorem rule_80f7b6d93112_4 (e : Evidence) :
    (review check_80f7b6d93112_4 e = present check_80f7b6d93112_4.mode ↔ eligible check_80f7b6d93112_4 e ∧
      e.confirms check_80f7b6d93112_4.conduct = .yes ∧ e.refutes check_80f7b6d93112_4.conduct = .no) ∧
    (review check_80f7b6d93112_4 e = absent check_80f7b6d93112_4.mode ↔ eligible check_80f7b6d93112_4 e ∧
      e.confirms check_80f7b6d93112_4.conduct = .no ∧ e.refutes check_80f7b6d93112_4.conduct = .yes) ∧
    (review check_80f7b6d93112_4 e = .conflict ↔ eligible check_80f7b6d93112_4 e ∧
      e.confirms check_80f7b6d93112_4.conduct = .yes ∧ e.refutes check_80f7b6d93112_4.conduct = .yes) :=
  outcomes check_80f7b6d93112_4 e
example : tests check_80f7b6d93112_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第二十六条（节选）　市人民政府应当探索农作物种质资源科研成果权益分配改革，支持新种质利用国家种质资源平台上市公开交易或者作价入股。
应为事项正反记录核对
-/
def check_edde271e7cee_26 : Rule :=
  ⟨"市人民政府", .duty, "探索农作物种质资源科研成果权益分配改革，支持新种质利用国家种质资源平台上市公开交易或者作价入股"⟩
theorem rule_edde271e7cee_26 (e : Evidence) :
    (review check_edde271e7cee_26 e = present check_edde271e7cee_26.mode ↔ eligible check_edde271e7cee_26 e ∧
      e.confirms check_edde271e7cee_26.conduct = .yes ∧ e.refutes check_edde271e7cee_26.conduct = .no) ∧
    (review check_edde271e7cee_26 e = absent check_edde271e7cee_26.mode ↔ eligible check_edde271e7cee_26 e ∧
      e.confirms check_edde271e7cee_26.conduct = .no ∧ e.refutes check_edde271e7cee_26.conduct = .yes) ∧
    (review check_edde271e7cee_26 e = .conflict ↔ eligible check_edde271e7cee_26 e ∧
      e.confirms check_edde271e7cee_26.conduct = .yes ∧ e.refutes check_edde271e7cee_26.conduct = .yes) :=
  outcomes check_edde271e7cee_26 e
example : tests check_edde271e7cee_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
