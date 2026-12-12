import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第三条（节选）　制止餐饮浪费行为应当与树立节俭用餐理念相结合，
结合关系核对
-/
def check_a359bb679691_3 : Rule := ⟨"制止餐饮浪费行为", .relation, "与", "树立节俭用餐理念", "相结合"⟩
theorem rule_a359bb679691_3 (e : Evidence) :
    review check_a359bb679691_3 e = .met ↔ fulfilled check_a359bb679691_3 e :=
  met_iff check_a359bb679691_3 e
example : tests check_a359bb679691_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第十五条（节选）　提供互联网外卖服务的餐饮经营者，应当根据消费者的差异化需求，科学合理设计外卖食品份量，
遵照依据核对
-/
def check_a359bb679691_15 : Rule := ⟨"提供互联网外卖服务的餐饮经营者，", .source, "根据", "消费者的差异化需求", "科学合理设计外卖食品份量"⟩
theorem rule_a359bb679691_15 (e : Evidence) :
    review check_a359bb679691_15 e = .met ↔ fulfilled check_a359bb679691_15 e :=
  met_iff check_a359bb679691_15 e
example : tests check_a359bb679691_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第二十条（节选）　家庭应当按照实际需求采购食材食品，
遵照依据核对
-/
def check_a359bb679691_20 : Rule := ⟨"家庭", .source, "按照", "实际需求", "采购食材食品"⟩
theorem rule_a359bb679691_20 (e : Evidence) :
    review check_a359bb679691_20 e = .met ↔ fulfilled check_a359bb679691_20 e :=
  met_iff check_a359bb679691_20 e
example : tests check_a359bb679691_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第十八条（节选）　纪念馆、文化馆等公共文化机构和利用财政性资金举办的文艺表演团体、演出场所经营单位等，应当根据各自业务范围，开展淮海战役红色非物质资源的整理和研究。
遵照依据核对
-/
def check_194f2de6a466_18 : Rule := ⟨"纪念馆、文化馆等公共文化机构和利用财政性资金举办的文艺表演团体、演出场所经营单位等，", .source, "根据", "各自业务范围", "开展淮海战役红色非物质资源的整理和研究"⟩
theorem rule_194f2de6a466_18 (e : Evidence) :
    review check_194f2de6a466_18 e = .met ↔ fulfilled check_194f2de6a466_18 e :=
  met_iff check_194f2de6a466_18 e
example : tests check_194f2de6a466_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
