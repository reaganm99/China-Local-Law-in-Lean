import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第十一条（节选）　畜禽养殖污染防治规划应当与畜牧业发展规划相衔接，
衔接关系核对
-/
def check_dde632f7bb66_11 : Rule := ⟨"畜禽养殖污染防治规划", .relation, "与", "畜牧业发展规划", "相衔接"⟩
theorem rule_dde632f7bb66_11 (e : Evidence) :
    review check_dde632f7bb66_11 e = .met ↔ fulfilled check_dde632f7bb66_11 e :=
  met_iff check_dde632f7bb66_11 e
example : tests check_dde632f7bb66_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第二十五条（节选）　市、资江流域县（区）人民政府应当采取措施保护堤防、护堤地的安全，
明示途径核对
-/
def check_3903067399c5_25 : Rule := ⟨"市、资江流域县（区）人民政府", .means, "采取", "措施", "保护堤防、护堤地的安全"⟩
theorem rule_3903067399c5_25 (e : Evidence) :
    review check_3903067399c5_25 e = .met ↔ fulfilled check_3903067399c5_25 e :=
  met_iff check_3903067399c5_25 e
example : tests check_3903067399c5_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第二十六条（节选）　资江流域实行严格的采砂采石采土管控制度，经依法批准的，应当采取有效措施，防止污染环境，
明示途径核对
-/
def check_3903067399c5_26 : Rule := ⟨"资江流域实行严格的采砂采石采土管控制度，经依法批准的，", .means, "采取", "有效措施", "防止污染环境"⟩
theorem rule_3903067399c5_26 (e : Evidence) :
    review check_3903067399c5_26 e = .met ↔ fulfilled check_3903067399c5_26 e :=
  met_iff check_3903067399c5_26 e
example : tests check_3903067399c5_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第三十四条（节选）　市、资江流域县（区）人民政府应当根据国务院有关部门和省人民政府对各类开发区资源能源节约集约利用、生态环境保护等情况的评估结果，对开发区产业产品、节能减排等措施进行优化调整。
遵照依据核对
-/
def check_3903067399c5_34 : Rule := ⟨"市、资江流域县（区）人民政府", .source, "根据", "国务院有关部门和省人民政府对各类开发区资源能源节约集约利用、生态环境保护等情况的评估结果", "对开发区产业产品、节能减排等措施进行优化调整"⟩
theorem rule_3903067399c5_34 (e : Evidence) :
    review check_3903067399c5_34 e = .met ↔ fulfilled check_3903067399c5_34 e :=
  met_iff check_3903067399c5_34 e
example : tests check_3903067399c5_34 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《益阳市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932864e67b46bc
原文节选
第九条（节选）　市、县（市、区）人民政府应当根据大气污染防治和生态环境保护的要求，
遵照依据核对
-/
def check_adc1c9c70277_9 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "大气污染防治和生态环境", "保护的要求"⟩
theorem rule_adc1c9c70277_9 (e : Evidence) :
    review check_adc1c9c70277_9 e = .met ↔ fulfilled check_adc1c9c70277_9 e :=
  met_iff check_adc1c9c70277_9 e
example : tests check_adc1c9c70277_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
