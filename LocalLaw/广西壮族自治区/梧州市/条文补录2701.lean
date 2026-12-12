import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文节选
第十一条（节选）　市、县（市、区）人民政府应当按照农贸市场专项规划引导各类投资主体建设和改造农贸市场。
遵照依据核对
-/
def check_9ea75464c5aa_11 : Rule := ⟨"市、县（市、区）人民政府", .source, "按照", "农贸市场专项规划", "引导各类投资主体建设和改造农贸市场"⟩
theorem rule_9ea75464c5aa_11 (e : Evidence) :
    review check_9ea75464c5aa_11 e = .met ↔ fulfilled check_9ea75464c5aa_11 e :=
  met_iff check_9ea75464c5aa_11 e
example : tests check_9ea75464c5aa_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《梧州市宝石加工环境污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe47a2d95f5c
原文节选
第十八条（节选）　从事宝石加工的单位和个人应当采取湿式喷淋除尘、布袋除尘、静电除尘等措施，防治宝石加工活动产生的粉尘对环境的污染和危害。
明示途径核对
-/
def check_eced47e0f1b6_18 : Rule := ⟨"从事宝石加工的单位和个人", .means, "采取", "湿式喷淋除尘、布袋除尘、静电除尘等措施", "防治宝石加工活动产生的粉尘对环境的污染和危害"⟩
theorem rule_eced47e0f1b6_18 (e : Evidence) :
    review check_eced47e0f1b6_18 e = .met ↔ fulfilled check_eced47e0f1b6_18 e :=
  met_iff check_eced47e0f1b6_18 e
example : tests check_eced47e0f1b6_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当根据文化旅游发展需要安排资金，
遵照依据核对
-/
def check_45404e6a94eb_26 : Rule := ⟨"市、县（市、区）人民政府", .source, "根据", "文化旅游发展需要", "安排资金"⟩
theorem rule_45404e6a94eb_26 (e : Evidence) :
    review check_45404e6a94eb_26 e = .met ↔ fulfilled check_45404e6a94eb_26 e :=
  met_iff check_45404e6a94eb_26 e
example : tests check_45404e6a94eb_26 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第十三条（节选）　对涉及利益关系重大调整的法规草案，应当采取召开由公民、法人和其他组织参加的座谈会、听证会等形式，征求意见。
明示途径核对
-/
def check_611093d40eb6_13 : Rule := ⟨"对涉及利益关系重大调整的法规草案，", .means, "采取", "召开由公民、法人和其他组织参加的座谈会、听证会等形式", "征求意见"⟩
theorem rule_611093d40eb6_13 (e : Evidence) :
    review check_611093d40eb6_13 e = .met ↔ fulfilled check_611093d40eb6_13 e :=
  met_iff check_611093d40eb6_13 e
example : tests check_611093d40eb6_13 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第二十四条（节选）　具备开放条件的国有红色文化遗存，应当按照国家有关规定，免费向社会公众开放。
遵照依据核对
-/
def check_63389f3fca5b_24 : Rule := ⟨"具备开放条件的国有红色文化遗存，", .source, "按照", "国家有关规定", "免费向社会公众开放"⟩
theorem rule_63389f3fca5b_24 (e : Evidence) :
    review check_63389f3fca5b_24 e = .met ↔ fulfilled check_63389f3fca5b_24 e :=
  met_iff check_63389f3fca5b_24 e
example : tests check_63389f3fca5b_24 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
