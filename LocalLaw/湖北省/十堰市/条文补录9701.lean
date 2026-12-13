import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第十四条（节选）　山体保护规划应当在中心城区内划定具体的保护范围，并根据区域位置、山体植被、生态功能等因素，将保护范围内的山体划分为一级保护山体、二级保护山体。
应为事项正反记录核对
-/
def check_7adbee12c46d_14 : Rule :=
  ⟨"山体保护规划", .duty, "在中心城区内划定具体的保护范围，并根据区域位置、山体植被、生态功能等因素，将保护范围内的山体划分为一级保护山体、二级保护山体"⟩
theorem rule_7adbee12c46d_14 (e : Evidence) :
    (review check_7adbee12c46d_14 e = present check_7adbee12c46d_14.mode ↔ eligible check_7adbee12c46d_14 e ∧
      e.confirms check_7adbee12c46d_14.conduct = .yes ∧ e.refutes check_7adbee12c46d_14.conduct = .no) ∧
    (review check_7adbee12c46d_14 e = absent check_7adbee12c46d_14.mode ↔ eligible check_7adbee12c46d_14 e ∧
      e.confirms check_7adbee12c46d_14.conduct = .no ∧ e.refutes check_7adbee12c46d_14.conduct = .yes) ∧
    (review check_7adbee12c46d_14 e = .conflict ↔ eligible check_7adbee12c46d_14 e ∧
      e.confirms check_7adbee12c46d_14.conduct = .yes ∧ e.refutes check_7adbee12c46d_14.conduct = .yes) :=
  outcomes check_7adbee12c46d_14 e
example : tests check_7adbee12c46d_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第二十三条（节选）　在建设项目用地规划和工程规划管理过程中，应当综合考虑山体生态保护和景观维护的要求，对保护山体周边的建设进行控制，减少对山体的遮挡，保持良好的自然景观和生态效果。
应为事项正反记录核对
-/
def check_7adbee12c46d_23 : Rule :=
  ⟨"在建设项目用地规划和工程规划管理过程中，", .duty, "综合考虑山体生态保护和景观维护的要求，对保护山体周边的建设进行控制，减少对山体的遮挡，保持良好的自然景观和生态效果"⟩
theorem rule_7adbee12c46d_23 (e : Evidence) :
    (review check_7adbee12c46d_23 e = present check_7adbee12c46d_23.mode ↔ eligible check_7adbee12c46d_23 e ∧
      e.confirms check_7adbee12c46d_23.conduct = .yes ∧ e.refutes check_7adbee12c46d_23.conduct = .no) ∧
    (review check_7adbee12c46d_23 e = absent check_7adbee12c46d_23.mode ↔ eligible check_7adbee12c46d_23 e ∧
      e.confirms check_7adbee12c46d_23.conduct = .no ∧ e.refutes check_7adbee12c46d_23.conduct = .yes) ∧
    (review check_7adbee12c46d_23 e = .conflict ↔ eligible check_7adbee12c46d_23 e ∧
      e.confirms check_7adbee12c46d_23.conduct = .yes ∧ e.refutes check_7adbee12c46d_23.conduct = .yes) :=
  outcomes check_7adbee12c46d_23 e
example : tests check_7adbee12c46d_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第三十九条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构应当将法规草案提前报送省人民代表大会常务委员会有关工作机构征求意见。
应为事项正反记录核对
-/
def check_e85621a53e60_39 : Rule :=
  ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", .duty, "将法规草案提前报送省人民代表大会常务委员会有关工作机构征求意见"⟩
theorem rule_e85621a53e60_39 (e : Evidence) :
    (review check_e85621a53e60_39 e = present check_e85621a53e60_39.mode ↔ eligible check_e85621a53e60_39 e ∧
      e.confirms check_e85621a53e60_39.conduct = .yes ∧ e.refutes check_e85621a53e60_39.conduct = .no) ∧
    (review check_e85621a53e60_39 e = absent check_e85621a53e60_39.mode ↔ eligible check_e85621a53e60_39 e ∧
      e.confirms check_e85621a53e60_39.conduct = .no ∧ e.refutes check_e85621a53e60_39.conduct = .yes) ∧
    (review check_e85621a53e60_39 e = .conflict ↔ eligible check_e85621a53e60_39 e ∧
      e.confirms check_e85621a53e60_39.conduct = .yes ∧ e.refutes check_e85621a53e60_39.conduct = .yes) :=
  outcomes check_e85621a53e60_39 e
example : tests check_e85621a53e60_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《十堰市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e34a72a7131
原文节选
第十六条（节选）　合理利用恐龙地质遗迹资源应当立足于提高国民素质和社会文明程度，推动经济社会发展。
应为事项正反记录核对
-/
def check_3641c42cccde_16 : Rule :=
  ⟨"合理利用恐龙地质遗迹资源", .duty, "立足于提高国民素质和社会文明程度，推动经济社会发展"⟩
theorem rule_3641c42cccde_16 (e : Evidence) :
    (review check_3641c42cccde_16 e = present check_3641c42cccde_16.mode ↔ eligible check_3641c42cccde_16 e ∧
      e.confirms check_3641c42cccde_16.conduct = .yes ∧ e.refutes check_3641c42cccde_16.conduct = .no) ∧
    (review check_3641c42cccde_16 e = absent check_3641c42cccde_16.mode ↔ eligible check_3641c42cccde_16 e ∧
      e.confirms check_3641c42cccde_16.conduct = .no ∧ e.refutes check_3641c42cccde_16.conduct = .yes) ∧
    (review check_3641c42cccde_16 e = .conflict ↔ eligible check_3641c42cccde_16 e ∧
      e.confirms check_3641c42cccde_16.conduct = .yes ∧ e.refutes check_3641c42cccde_16.conduct = .yes) :=
  outcomes check_3641c42cccde_16 e
example : tests check_3641c42cccde_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《十堰市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3452a84e65
原文节选
第十六条（节选）　大型户外广告设置许可应当载明设置位置、形式、规格、数量、材质、照明亮度、音量分贝、期限等内容。
应为事项正反记录核对
-/
def check_cc817380cd62_16 : Rule :=
  ⟨"大型户外广告设置许可", .duty, "载明设置位置、形式、规格、数量、材质、照明亮度、音量分贝、期限等内容"⟩
theorem rule_cc817380cd62_16 (e : Evidence) :
    (review check_cc817380cd62_16 e = present check_cc817380cd62_16.mode ↔ eligible check_cc817380cd62_16 e ∧
      e.confirms check_cc817380cd62_16.conduct = .yes ∧ e.refutes check_cc817380cd62_16.conduct = .no) ∧
    (review check_cc817380cd62_16 e = absent check_cc817380cd62_16.mode ↔ eligible check_cc817380cd62_16 e ∧
      e.confirms check_cc817380cd62_16.conduct = .no ∧ e.refutes check_cc817380cd62_16.conduct = .yes) ∧
    (review check_cc817380cd62_16 e = .conflict ↔ eligible check_cc817380cd62_16 e ∧
      e.confirms check_cc817380cd62_16.conduct = .yes ∧ e.refutes check_cc817380cd62_16.conduct = .yes) :=
  outcomes check_cc817380cd62_16 e
example : tests check_cc817380cd62_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第十二条（节选）　公民应当节俭办理婚丧喜庆事宜，抵制摆阔、攀比、低俗陋习，文明殡葬、祭奠，不随意焚烧、抛洒祭奠物品，不参与封建迷信活动。
应为事项正反记录核对
-/
def check_5a029a726531_12 : Rule :=
  ⟨"公民", .duty, "节俭办理婚丧喜庆事宜，抵制摆阔、攀比、低俗陋习，文明殡葬、祭奠，不随意焚烧、抛洒祭奠物品，不参与封建迷信活动"⟩
theorem rule_5a029a726531_12 (e : Evidence) :
    (review check_5a029a726531_12 e = present check_5a029a726531_12.mode ↔ eligible check_5a029a726531_12 e ∧
      e.confirms check_5a029a726531_12.conduct = .yes ∧ e.refutes check_5a029a726531_12.conduct = .no) ∧
    (review check_5a029a726531_12 e = absent check_5a029a726531_12.mode ↔ eligible check_5a029a726531_12 e ∧
      e.confirms check_5a029a726531_12.conduct = .no ∧ e.refutes check_5a029a726531_12.conduct = .yes) ∧
    (review check_5a029a726531_12 e = .conflict ↔ eligible check_5a029a726531_12 e ∧
      e.confirms check_5a029a726531_12.conduct = .yes ∧ e.refutes check_5a029a726531_12.conduct = .yes) :=
  outcomes check_5a029a726531_12 e
example : tests check_5a029a726531_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第八条（节选）　武当山古建筑群属于国家所有，任何单位和个人不得非法占有、使用或者处置。
禁止事项正反记录核对
-/
def check_9e6c0abf6ecb_8 : Rule :=
  ⟨"武当山古建筑群属于国家所有，任何单位和个人", .ban, "非法占有、使用或者处置"⟩
theorem rule_9e6c0abf6ecb_8 (e : Evidence) :
    (review check_9e6c0abf6ecb_8 e = present check_9e6c0abf6ecb_8.mode ↔ eligible check_9e6c0abf6ecb_8 e ∧
      e.confirms check_9e6c0abf6ecb_8.conduct = .yes ∧ e.refutes check_9e6c0abf6ecb_8.conduct = .no) ∧
    (review check_9e6c0abf6ecb_8 e = absent check_9e6c0abf6ecb_8.mode ↔ eligible check_9e6c0abf6ecb_8 e ∧
      e.confirms check_9e6c0abf6ecb_8.conduct = .no ∧ e.refutes check_9e6c0abf6ecb_8.conduct = .yes) ∧
    (review check_9e6c0abf6ecb_8 e = .conflict ↔ eligible check_9e6c0abf6ecb_8 e ∧
      e.confirms check_9e6c0abf6ecb_8.conduct = .yes ∧ e.refutes check_9e6c0abf6ecb_8.conduct = .yes) :=
  outcomes check_9e6c0abf6ecb_8 e
example : tests check_9e6c0abf6ecb_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
