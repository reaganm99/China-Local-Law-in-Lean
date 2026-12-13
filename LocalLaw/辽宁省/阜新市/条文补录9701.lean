import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第五条（节选）　立法应当坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进中国式现代化阜新实践提供法治保障。
应为事项正反记录核对
-/
def check_d7aad9c26b2b_5 : Rule :=
  ⟨"立法", .duty, "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进中国式现代化阜新实践提供法治保障"⟩
theorem rule_d7aad9c26b2b_5 (e : Evidence) :
    (review check_d7aad9c26b2b_5 e = present check_d7aad9c26b2b_5.mode ↔ eligible check_d7aad9c26b2b_5 e ∧
      e.confirms check_d7aad9c26b2b_5.conduct = .yes ∧ e.refutes check_d7aad9c26b2b_5.conduct = .no) ∧
    (review check_d7aad9c26b2b_5 e = absent check_d7aad9c26b2b_5.mode ↔ eligible check_d7aad9c26b2b_5 e ∧
      e.confirms check_d7aad9c26b2b_5.conduct = .no ∧ e.refutes check_d7aad9c26b2b_5.conduct = .yes) ∧
    (review check_d7aad9c26b2b_5 e = .conflict ↔ eligible check_d7aad9c26b2b_5 e ∧
      e.confirms check_d7aad9c26b2b_5.conduct = .yes ∧ e.refutes check_d7aad9c26b2b_5.conduct = .yes) :=
  outcomes check_d7aad9c26b2b_5 e
example : tests check_d7aad9c26b2b_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第八条（节选）　立法应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_d7aad9c26b2b_8 : Rule :=
  ⟨"立法", .duty, "从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_d7aad9c26b2b_8 (e : Evidence) :
    (review check_d7aad9c26b2b_8 e = present check_d7aad9c26b2b_8.mode ↔ eligible check_d7aad9c26b2b_8 e ∧
      e.confirms check_d7aad9c26b2b_8.conduct = .yes ∧ e.refutes check_d7aad9c26b2b_8.conduct = .no) ∧
    (review check_d7aad9c26b2b_8 e = absent check_d7aad9c26b2b_8.mode ↔ eligible check_d7aad9c26b2b_8 e ∧
      e.confirms check_d7aad9c26b2b_8.conduct = .no ∧ e.refutes check_d7aad9c26b2b_8.conduct = .yes) ∧
    (review check_d7aad9c26b2b_8 e = .conflict ↔ eligible check_d7aad9c26b2b_8 e ∧
      e.confirms check_d7aad9c26b2b_8.conduct = .yes ∧ e.refutes check_d7aad9c26b2b_8.conduct = .yes) :=
  outcomes check_d7aad9c26b2b_8 e
example : tests check_d7aad9c26b2b_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第十条（节选）　立法应当和改革相衔接相促进，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在治理体系和治理能力现代化中的重要作用。
应为事项正反记录核对
-/
def check_d7aad9c26b2b_10 : Rule :=
  ⟨"立法", .duty, "和改革相衔接相促进，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在治理体系和治理能力现代化中的重要作用"⟩
theorem rule_d7aad9c26b2b_10 (e : Evidence) :
    (review check_d7aad9c26b2b_10 e = present check_d7aad9c26b2b_10.mode ↔ eligible check_d7aad9c26b2b_10 e ∧
      e.confirms check_d7aad9c26b2b_10.conduct = .yes ∧ e.refutes check_d7aad9c26b2b_10.conduct = .no) ∧
    (review check_d7aad9c26b2b_10 e = absent check_d7aad9c26b2b_10.mode ↔ eligible check_d7aad9c26b2b_10 e ∧
      e.confirms check_d7aad9c26b2b_10.conduct = .no ∧ e.refutes check_d7aad9c26b2b_10.conduct = .yes) ∧
    (review check_d7aad9c26b2b_10 e = .conflict ↔ eligible check_d7aad9c26b2b_10 e ∧
      e.confirms check_d7aad9c26b2b_10.conduct = .yes ∧ e.refutes check_d7aad9c26b2b_10.conduct = .yes) :=
  outcomes check_d7aad9c26b2b_10 e
example : tests check_d7aad9c26b2b_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第六十六条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_d7aad9c26b2b_66 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_d7aad9c26b2b_66 (e : Evidence) :
    (review check_d7aad9c26b2b_66 e = present check_d7aad9c26b2b_66.mode ↔ eligible check_d7aad9c26b2b_66 e ∧
      e.confirms check_d7aad9c26b2b_66.conduct = .yes ∧ e.refutes check_d7aad9c26b2b_66.conduct = .no) ∧
    (review check_d7aad9c26b2b_66 e = absent check_d7aad9c26b2b_66.mode ↔ eligible check_d7aad9c26b2b_66 e ∧
      e.confirms check_d7aad9c26b2b_66.conduct = .no ∧ e.refutes check_d7aad9c26b2b_66.conduct = .yes) ∧
    (review check_d7aad9c26b2b_66 e = .conflict ↔ eligible check_d7aad9c26b2b_66 e ∧
      e.confirms check_d7aad9c26b2b_66.conduct = .yes ∧ e.refutes check_d7aad9c26b2b_66.conduct = .yes) :=
  outcomes check_d7aad9c26b2b_66 e
example : tests check_d7aad9c26b2b_66 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第九条（节选）　各级机关和有关部门、单位应当持续推进政务服务规范化。
应为事项正反记录核对
-/
def check_be9b4bb2d1ff_9 : Rule :=
  ⟨"各级机关和有关部门、单位", .duty, "持续推进政务服务规范化"⟩
theorem rule_be9b4bb2d1ff_9 (e : Evidence) :
    (review check_be9b4bb2d1ff_9 e = present check_be9b4bb2d1ff_9.mode ↔ eligible check_be9b4bb2d1ff_9 e ∧
      e.confirms check_be9b4bb2d1ff_9.conduct = .yes ∧ e.refutes check_be9b4bb2d1ff_9.conduct = .no) ∧
    (review check_be9b4bb2d1ff_9 e = absent check_be9b4bb2d1ff_9.mode ↔ eligible check_be9b4bb2d1ff_9 e ∧
      e.confirms check_be9b4bb2d1ff_9.conduct = .no ∧ e.refutes check_be9b4bb2d1ff_9.conduct = .yes) ∧
    (review check_be9b4bb2d1ff_9 e = .conflict ↔ eligible check_be9b4bb2d1ff_9 e ∧
      e.confirms check_be9b4bb2d1ff_9.conduct = .yes ∧ e.refutes check_be9b4bb2d1ff_9.conduct = .yes) :=
  outcomes check_be9b4bb2d1ff_9 e
example : tests check_be9b4bb2d1ff_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第三条（节选）　细河流域生态保护和高质量发展应当坚持生态优先、绿色发展，科学规划、系统治理，量水而行、节水为重的原则。
应为事项正反记录核对
-/
def check_99b2301e1739_3 : Rule :=
  ⟨"细河流域生态保护和高质量发展", .duty, "坚持生态优先、绿色发展，科学规划、系统治理，量水而行、节水为重的原则"⟩
theorem rule_99b2301e1739_3 (e : Evidence) :
    (review check_99b2301e1739_3 e = present check_99b2301e1739_3.mode ↔ eligible check_99b2301e1739_3 e ∧
      e.confirms check_99b2301e1739_3.conduct = .yes ∧ e.refutes check_99b2301e1739_3.conduct = .no) ∧
    (review check_99b2301e1739_3 e = absent check_99b2301e1739_3.mode ↔ eligible check_99b2301e1739_3 e ∧
      e.confirms check_99b2301e1739_3.conduct = .no ∧ e.refutes check_99b2301e1739_3.conduct = .yes) ∧
    (review check_99b2301e1739_3 e = .conflict ↔ eligible check_99b2301e1739_3 e ∧
      e.confirms check_99b2301e1739_3.conduct = .yes ∧ e.refutes check_99b2301e1739_3.conduct = .yes) :=
  outcomes check_99b2301e1739_3 e
example : tests check_99b2301e1739_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第四十一条（节选）　市、细河流域县人民政府应当坚持新发展理念，按照细河流域相关规划要求，以生态保护为前提优化调整区域经济和生产力布局，促进细河流域生态保护和高质量发展。
应为事项正反记录核对
-/
def check_99b2301e1739_41 : Rule :=
  ⟨"市、细河流域县人民政府", .duty, "坚持新发展理念，按照细河流域相关规划要求，以生态保护为前提优化调整区域经济和生产力布局，促进细河流域生态保护和高质量发展"⟩
theorem rule_99b2301e1739_41 (e : Evidence) :
    (review check_99b2301e1739_41 e = present check_99b2301e1739_41.mode ↔ eligible check_99b2301e1739_41 e ∧
      e.confirms check_99b2301e1739_41.conduct = .yes ∧ e.refutes check_99b2301e1739_41.conduct = .no) ∧
    (review check_99b2301e1739_41 e = absent check_99b2301e1739_41.mode ↔ eligible check_99b2301e1739_41 e ∧
      e.confirms check_99b2301e1739_41.conduct = .no ∧ e.refutes check_99b2301e1739_41.conduct = .yes) ∧
    (review check_99b2301e1739_41 e = .conflict ↔ eligible check_99b2301e1739_41 e ∧
      e.confirms check_99b2301e1739_41.conduct = .yes ∧ e.refutes check_99b2301e1739_41.conduct = .yes) :=
  outcomes check_99b2301e1739_41 e
example : tests check_99b2301e1739_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第四十三条（节选）　市、细河流域县人民政府应当营造细河流域生态保护文化氛围，通过建设沿河主题文体公园、文化长廊等，提供公共文化服务，丰富城乡居民精神文化生活。
应为事项正反记录核对
-/
def check_99b2301e1739_43 : Rule :=
  ⟨"市、细河流域县人民政府", .duty, "营造细河流域生态保护文化氛围，通过建设沿河主题文体公园、文化长廊等，提供公共文化服务，丰富城乡居民精神文化生活"⟩
theorem rule_99b2301e1739_43 (e : Evidence) :
    (review check_99b2301e1739_43 e = present check_99b2301e1739_43.mode ↔ eligible check_99b2301e1739_43 e ∧
      e.confirms check_99b2301e1739_43.conduct = .yes ∧ e.refutes check_99b2301e1739_43.conduct = .no) ∧
    (review check_99b2301e1739_43 e = absent check_99b2301e1739_43.mode ↔ eligible check_99b2301e1739_43 e ∧
      e.confirms check_99b2301e1739_43.conduct = .no ∧ e.refutes check_99b2301e1739_43.conduct = .yes) ∧
    (review check_99b2301e1739_43 e = .conflict ↔ eligible check_99b2301e1739_43 e ∧
      e.confirms check_99b2301e1739_43.conduct = .yes ∧ e.refutes check_99b2301e1739_43.conduct = .yes) :=
  outcomes check_99b2301e1739_43 e
example : tests check_99b2301e1739_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第十三条（节选）　对封禁保护区内的农民，县人民政府应当有计划地组织迁出，并妥善安置。
应为事项正反记录核对
-/
def check_b8d03d69c54a_13 : Rule :=
  ⟨"对封禁保护区内的农民，县人民政府", .duty, "有计划地组织迁出，并妥善安置"⟩
theorem rule_b8d03d69c54a_13 (e : Evidence) :
    (review check_b8d03d69c54a_13 e = present check_b8d03d69c54a_13.mode ↔ eligible check_b8d03d69c54a_13 e ∧
      e.confirms check_b8d03d69c54a_13.conduct = .yes ∧ e.refutes check_b8d03d69c54a_13.conduct = .no) ∧
    (review check_b8d03d69c54a_13 e = absent check_b8d03d69c54a_13.mode ↔ eligible check_b8d03d69c54a_13 e ∧
      e.confirms check_b8d03d69c54a_13.conduct = .no ∧ e.refutes check_b8d03d69c54a_13.conduct = .yes) ∧
    (review check_b8d03d69c54a_13 e = .conflict ↔ eligible check_b8d03d69c54a_13 e ∧
      e.confirms check_b8d03d69c54a_13.conduct = .yes ∧ e.refutes check_b8d03d69c54a_13.conduct = .yes) :=
  outcomes check_b8d03d69c54a_13 e
example : tests check_b8d03d69c54a_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第二十八条（节选）　在防沙治沙活动中作出突出贡献的单位或者个人，各级人民政府应当给予奖励。
应为事项正反记录核对
-/
def check_b8d03d69c54a_28 : Rule :=
  ⟨"在防沙治沙活动中作出突出贡献的单位或者个人，各级人民政府", .duty, "给予奖励"⟩
theorem rule_b8d03d69c54a_28 (e : Evidence) :
    (review check_b8d03d69c54a_28 e = present check_b8d03d69c54a_28.mode ↔ eligible check_b8d03d69c54a_28 e ∧
      e.confirms check_b8d03d69c54a_28.conduct = .yes ∧ e.refutes check_b8d03d69c54a_28.conduct = .no) ∧
    (review check_b8d03d69c54a_28 e = absent check_b8d03d69c54a_28.mode ↔ eligible check_b8d03d69c54a_28 e ∧
      e.confirms check_b8d03d69c54a_28.conduct = .no ∧ e.refutes check_b8d03d69c54a_28.conduct = .yes) ∧
    (review check_b8d03d69c54a_28 e = .conflict ↔ eligible check_b8d03d69c54a_28 e ∧
      e.confirms check_b8d03d69c54a_28.conduct = .yes ∧ e.refutes check_b8d03d69c54a_28.conduct = .yes) :=
  outcomes check_b8d03d69c54a_28 e
example : tests check_b8d03d69c54a_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
