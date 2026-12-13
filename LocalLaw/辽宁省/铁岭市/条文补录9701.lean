import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第四条（节选）　立法应当坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进中国式现代化铁岭实践提供法治保障。
应为事项正反记录核对
-/
def check_7ec78885903d_4 : Rule :=
  ⟨"立法", .duty, "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，为推进中国式现代化铁岭实践提供法治保障"⟩
theorem rule_7ec78885903d_4 (e : Evidence) :
    (review check_7ec78885903d_4 e = present check_7ec78885903d_4.mode ↔ eligible check_7ec78885903d_4 e ∧
      e.confirms check_7ec78885903d_4.conduct = .yes ∧ e.refutes check_7ec78885903d_4.conduct = .no) ∧
    (review check_7ec78885903d_4 e = absent check_7ec78885903d_4.mode ↔ eligible check_7ec78885903d_4 e ∧
      e.confirms check_7ec78885903d_4.conduct = .no ∧ e.refutes check_7ec78885903d_4.conduct = .yes) ∧
    (review check_7ec78885903d_4 e = .conflict ↔ eligible check_7ec78885903d_4 e ∧
      e.confirms check_7ec78885903d_4.conduct = .yes ∧ e.refutes check_7ec78885903d_4.conduct = .yes) :=
  outcomes check_7ec78885903d_4 e
example : tests check_7ec78885903d_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第七条（节选）　立法应当从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_7ec78885903d_7 : Rule :=
  ⟨"立法", .duty, "从实际出发，适应经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_7ec78885903d_7 (e : Evidence) :
    (review check_7ec78885903d_7 e = present check_7ec78885903d_7.mode ↔ eligible check_7ec78885903d_7 e ∧
      e.confirms check_7ec78885903d_7.conduct = .yes ∧ e.refutes check_7ec78885903d_7.conduct = .no) ∧
    (review check_7ec78885903d_7 e = absent check_7ec78885903d_7.mode ↔ eligible check_7ec78885903d_7 e ∧
      e.confirms check_7ec78885903d_7.conduct = .no ∧ e.refutes check_7ec78885903d_7.conduct = .yes) ∧
    (review check_7ec78885903d_7 e = .conflict ↔ eligible check_7ec78885903d_7 e ∧
      e.confirms check_7ec78885903d_7.conduct = .yes ∧ e.refutes check_7ec78885903d_7.conduct = .yes) :=
  outcomes check_7ec78885903d_7 e
example : tests check_7ec78885903d_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第六十六条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_7ec78885903d_66 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_7ec78885903d_66 (e : Evidence) :
    (review check_7ec78885903d_66 e = present check_7ec78885903d_66.mode ↔ eligible check_7ec78885903d_66 e ∧
      e.confirms check_7ec78885903d_66.conduct = .yes ∧ e.refutes check_7ec78885903d_66.conduct = .no) ∧
    (review check_7ec78885903d_66 e = absent check_7ec78885903d_66.mode ↔ eligible check_7ec78885903d_66 e ∧
      e.confirms check_7ec78885903d_66.conduct = .no ∧ e.refutes check_7ec78885903d_66.conduct = .yes) ∧
    (review check_7ec78885903d_66 e = .conflict ↔ eligible check_7ec78885903d_66 e ∧
      e.confirms check_7ec78885903d_66.conduct = .yes ∧ e.refutes check_7ec78885903d_66.conduct = .yes) :=
  outcomes check_7ec78885903d_66 e
example : tests check_7ec78885903d_66 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《铁岭市农村生活垃圾分类及资源化利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d830fc0403e5
原文节选
第七条（节选）　单位、家庭和个人应当增强环境保护意识，自觉遵守农村生活垃圾分类及资源化利用工作相关规定，减少生活垃圾的产生量，共同保护和改善农村环境。
应为事项正反记录核对
-/
def check_50c6c4896d6c_7 : Rule :=
  ⟨"单位、家庭和个人", .duty, "增强环境保护意识，自觉遵守农村生活垃圾分类及资源化利用工作相关规定，减少生活垃圾的产生量，共同保护和改善农村环境"⟩
theorem rule_50c6c4896d6c_7 (e : Evidence) :
    (review check_50c6c4896d6c_7 e = present check_50c6c4896d6c_7.mode ↔ eligible check_50c6c4896d6c_7 e ∧
      e.confirms check_50c6c4896d6c_7.conduct = .yes ∧ e.refutes check_50c6c4896d6c_7.conduct = .no) ∧
    (review check_50c6c4896d6c_7 e = absent check_50c6c4896d6c_7.mode ↔ eligible check_50c6c4896d6c_7 e ∧
      e.confirms check_50c6c4896d6c_7.conduct = .no ∧ e.refutes check_50c6c4896d6c_7.conduct = .yes) ∧
    (review check_50c6c4896d6c_7 e = .conflict ↔ eligible check_50c6c4896d6c_7 e ∧
      e.confirms check_50c6c4896d6c_7.conduct = .yes ∧ e.refutes check_50c6c4896d6c_7.conduct = .yes) :=
  outcomes check_50c6c4896d6c_7 e
example : tests check_50c6c4896d6c_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《铁岭市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
原文节选
第十八条（节选）　停车设施经营者应当按照规定的收费标准收取停车费，并开具税务部门监制的发票。
应为事项正反记录核对
-/
def check_b2fa615ae99b_18 : Rule :=
  ⟨"停车设施经营者", .duty, "按照规定的收费标准收取停车费，并开具税务部门监制的发票"⟩
theorem rule_b2fa615ae99b_18 (e : Evidence) :
    (review check_b2fa615ae99b_18 e = present check_b2fa615ae99b_18.mode ↔ eligible check_b2fa615ae99b_18 e ∧
      e.confirms check_b2fa615ae99b_18.conduct = .yes ∧ e.refutes check_b2fa615ae99b_18.conduct = .no) ∧
    (review check_b2fa615ae99b_18 e = absent check_b2fa615ae99b_18.mode ↔ eligible check_b2fa615ae99b_18 e ∧
      e.confirms check_b2fa615ae99b_18.conduct = .no ∧ e.refutes check_b2fa615ae99b_18.conduct = .yes) ∧
    (review check_b2fa615ae99b_18 e = .conflict ↔ eligible check_b2fa615ae99b_18 e ∧
      e.confirms check_b2fa615ae99b_18.conduct = .yes ∧ e.refutes check_b2fa615ae99b_18.conduct = .yes) :=
  outcomes check_b2fa615ae99b_18 e
example : tests check_b2fa615ae99b_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《铁岭莲花湖国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c6c975708f9
原文节选
第八条（节选）　湿地公园保护所需要的资金应当列入市人民政府财政专项预算。
应为事项正反记录核对
-/
def check_09a088c37066_8 : Rule :=
  ⟨"湿地公园保护所需要的资金", .duty, "列入市人民政府财政专项预算"⟩
theorem rule_09a088c37066_8 (e : Evidence) :
    (review check_09a088c37066_8 e = present check_09a088c37066_8.mode ↔ eligible check_09a088c37066_8 e ∧
      e.confirms check_09a088c37066_8.conduct = .yes ∧ e.refutes check_09a088c37066_8.conduct = .no) ∧
    (review check_09a088c37066_8 e = absent check_09a088c37066_8.mode ↔ eligible check_09a088c37066_8 e ∧
      e.confirms check_09a088c37066_8.conduct = .no ∧ e.refutes check_09a088c37066_8.conduct = .yes) ∧
    (review check_09a088c37066_8 e = .conflict ↔ eligible check_09a088c37066_8 e ∧
      e.confirms check_09a088c37066_8.conduct = .yes ∧ e.refutes check_09a088c37066_8.conduct = .yes) :=
  outcomes check_09a088c37066_8 e
example : tests check_09a088c37066_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
