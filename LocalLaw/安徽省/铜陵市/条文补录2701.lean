import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《铜陵市城市生活污水排放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a388d625436
原文节选
第十一条（节选）　城市生活污水排放主管部门在作出许可决定前，应当按照排水户分级分类管理要求，对重点排水户进行现场核查，
遵照依据核对
-/
def check_0ab94f3eed60_11 : Rule := ⟨"城市生活污水排放主管部门在作出许可决定前，", .source, "按照", "排水户分级分类管理要求", "对重点排水户进行现场核查"⟩
theorem rule_0ab94f3eed60_11 (e : Evidence) :
    review check_0ab94f3eed60_11 e = .met ↔ fulfilled check_0ab94f3eed60_11 e :=
  met_iff check_0ab94f3eed60_11 e
example : tests check_0ab94f3eed60_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铜陵市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164cf390647063a
原文节选
第十一条（节选）　城市绿地单项指标应当按照国家标准执行。
遵照依据核对
-/
def check_118ab32d3244_11 : Rule := ⟨"城市绿地单项指标", .source, "按照", "国家标准", "执行"⟩
theorem rule_118ab32d3244_11 (e : Evidence) :
    review check_118ab32d3244_11 e = .met ↔ fulfilled check_118ab32d3244_11 e :=
  met_iff check_118ab32d3244_11 e
example : tests check_118ab32d3244_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铜陵市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f4e4b60ba
原文节选
第二十五条（节选）　博物馆对捐赠的产品应当采取适当的措施予以收藏、陈列展示。
明示途径核对
-/
def check_6215f8bd69db_25 : Rule := ⟨"博物馆对捐赠的产品", .means, "采取", "适当的措施", "予以收藏、陈列展示"⟩
theorem rule_6215f8bd69db_25 (e : Evidence) :
    review check_6215f8bd69db_25 e = .met ↔ fulfilled check_6215f8bd69db_25 e :=
  met_iff check_6215f8bd69db_25 e
example : tests check_6215f8bd69db_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铜陵市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a4139615b7e
原文节选
第二十七条（节选）　报刊杂志、广播电视、网络等新闻媒体和户外广告设施经营管理单位应当通过开办文明行为宣传栏目、专题节目和刊登、播出公益广告等形式，开展文明行为宣传教育。
明示途径核对
-/
def check_96e99a09e514_27 : Rule := ⟨"报刊杂志、广播电视、网络等新闻媒体和户外广告设施经营管理单位", .means, "通过", "开办文明行为宣传栏目、专题节目和刊登、播出公益广告等形式", "开展文明行为宣传教育"⟩
theorem rule_96e99a09e514_27 (e : Evidence) :
    review check_96e99a09e514_27 e = .met ↔ fulfilled check_96e99a09e514_27 e :=
  met_iff check_96e99a09e514_27 e
example : tests check_96e99a09e514_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铜陵市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f355e027a5
原文节选
第十五条（节选）　报刊、广播、电视、网络等媒体应当通过专题展示、专栏介绍、公益广告等方式，宣传非物质文化遗产保护、传承和利用工作，
明示途径核对
-/
def check_474061609a1e_15 : Rule := ⟨"报刊、广播、电视、网络等媒体", .means, "通过", "专题展示、专栏介绍、公益广告等方式", "宣传非物质文化遗产保护、传承和利用工作"⟩
theorem rule_474061609a1e_15 (e : Evidence) :
    review check_474061609a1e_15 e = .met ↔ fulfilled check_474061609a1e_15 e :=
  met_iff check_474061609a1e_15 e
example : tests check_474061609a1e_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
