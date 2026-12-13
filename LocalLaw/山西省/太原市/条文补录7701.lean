import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第三条（节选）　发展科技服务业实行引导与扶持相结合、专业化与社会化相结合、市场化与产业化相结合的原则。
协同原则与两端核对
-/
def check_c37173d4ef99_3 : Rule :=
  ⟨"发展科技服务业实行", "引导", "扶持", .combine⟩
theorem rule_c37173d4ef99_3 (e : Evidence) :
    review check_c37173d4ef99_3 e = .matched ↔ confirmed check_c37173d4ef99_3 e :=
  matched_iff check_c37173d4ef99_3 e
example : tests check_c37173d4ef99_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《太原市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56bb8ac82d14
原文节选
第五条（节选）　城乡建设档案管理实行集中管理与分级管理相结合的原则，
协同原则与两端核对
-/
def check_3241ce50f9c9_5 : Rule :=
  ⟨"城乡建设档案管理实行", "集中管理", "分级管理", .combine⟩
theorem rule_3241ce50f9c9_5 (e : Evidence) :
    review check_3241ce50f9c9_5 e = .matched ↔ confirmed check_3241ce50f9c9_5 e :=
  matched_iff check_3241ce50f9c9_5 e
example : tests check_3241ce50f9c9_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第六条（节选）　天然林保护应当坚持保护天然林与培育人工林相结合，
协同原则与两端核对
-/
def check_66330a78c297_6 : Rule :=
  ⟨"天然林保护应当坚持", "保护天然林", "培育人工林", .combine⟩
theorem rule_66330a78c297_6 (e : Evidence) :
    review check_66330a78c297_6 e = .matched ↔ confirmed check_66330a78c297_6 e :=
  matched_iff check_66330a78c297_6 e
example : tests check_66330a78c297_6 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第四条（节选）　学前教育遵循保育与教育相结合的原则，
协同原则与两端核对
-/
def check_b700a3725558_4 : Rule :=
  ⟨"学前教育遵循", "保育", "教育", .combine⟩
theorem rule_b700a3725558_4 (e : Evidence) :
    review check_b700a3725558_4 e = .matched ↔ confirmed check_b700a3725558_4 e :=
  matched_iff check_b700a3725558_4 e
example : tests check_b700a3725558_4 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第十条（节选）　景区的规划应当坚持社会效益、经济效益和生态效益相统一的原则，
协同原则与两端核对
-/
def check_bf479d4cf2c6_10 : Rule :=
  ⟨"景区的规划应当坚持", "经济效益", "生态效益", .unify⟩
theorem rule_bf479d4cf2c6_10 (e : Evidence) :
    review check_bf479d4cf2c6_10 e = .matched ↔ confirmed check_bf479d4cf2c6_10 e :=
  matched_iff check_bf479d4cf2c6_10 e
example : tests check_bf479d4cf2c6_10 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
