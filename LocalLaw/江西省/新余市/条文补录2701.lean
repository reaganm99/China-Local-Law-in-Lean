import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第二十六条（节选）　负有巡查责任的单位应当采取定期巡查、专项巡查和重点巡查等方式，监视和掌握所辖范围内水体保护情况。
明示途径核对
-/
def check_44f06a5d86ea_26 : Rule := ⟨"负有巡查责任的单位", .means, "采取", "定期巡查、专项巡查和重点巡查等方式", "监视和掌握所辖范围内水体保护情况"⟩
theorem rule_44f06a5d86ea_26 (e : Evidence) :
    review check_44f06a5d86ea_26 e = .met ↔ fulfilled check_44f06a5d86ea_26 e :=
  met_iff check_44f06a5d86ea_26 e
example : tests check_44f06a5d86ea_26 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文节选
第十四条（节选）　报刊、广播、电视、网络等新闻媒体应当采取多种形式开展健康知识公益宣传，
明示途径核对
-/
def check_433548f44201_14 : Rule := ⟨"报刊、广播、电视、网络等新闻媒体", .means, "采取", "多种形式", "开展健康知识公益宣传"⟩
theorem rule_433548f44201_14 (e : Evidence) :
    review check_433548f44201_14 e = .met ↔ fulfilled check_433548f44201_14 e :=
  met_iff check_433548f44201_14 e
example : tests check_433548f44201_14 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文节选
第十七条（节选）　市、县（区）人民政府（管委会）应当采取示范奖励等措施，扶持规模化、标准化畜禽养殖，
明示途径核对
-/
def check_bbfb52fcf1b7_17 : Rule := ⟨"市、县（区）人民政府（管委会）", .means, "采取", "示范奖励等措施", "扶持规模化、标准化畜禽养殖"⟩
theorem rule_bbfb52fcf1b7_17 (e : Evidence) :
    review check_bbfb52fcf1b7_17 e = .met ↔ fulfilled check_bbfb52fcf1b7_17 e :=
  met_iff check_bbfb52fcf1b7_17 e
example : tests check_bbfb52fcf1b7_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第七条（节选）　年度立法计划应当与立法规划项目库相衔接。
衔接关系核对
-/
def check_f74f5f7998ea_7 : Rule := ⟨"年度立法计划", .relation, "与", "立法规划项目库", "相衔接"⟩
theorem rule_f74f5f7998ea_7 (e : Evidence) :
    review check_f74f5f7998ea_7 e = .met ↔ fulfilled check_f74f5f7998ea_7 e :=
  met_iff check_f74f5f7998ea_7 e
example : tests check_f74f5f7998ea_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第十三条（节选）　市、县（区）、乡（镇）人民政府和街道办事处应当按照本市有关规定，对符合本市建设标准和补助条件的颐养之家设施，
遵照依据核对
-/
def check_0ea7872f2569_13 : Rule := ⟨"市、县（区）、乡（镇）人民政府和街道办事处", .source, "按照", "本市有关规定", "对符合本市建设标准和补助条件的颐养之家设施"⟩
theorem rule_0ea7872f2569_13 (e : Evidence) :
    review check_0ea7872f2569_13 e = .met ↔ fulfilled check_0ea7872f2569_13 e :=
  met_iff check_0ea7872f2569_13 e
example : tests check_0ea7872f2569_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文节选
第十四条（节选）　颐养之家设施产生的水、电、燃气、有线电视、固定电话、宽带网络等费用，有关单位应当按照不高于居民用户标准收取。
遵照依据核对
-/
def check_0ea7872f2569_14 : Rule := ⟨"颐养之家设施产生的水、电、燃气、有线电视、固定电话、宽带网络等费用，有关单位", .source, "按照", "不高于居民用户标准", "收取"⟩
theorem rule_0ea7872f2569_14 (e : Evidence) :
    review check_0ea7872f2569_14 e = .met ↔ fulfilled check_0ea7872f2569_14 e :=
  met_iff check_0ea7872f2569_14 e
example : tests check_0ea7872f2569_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
