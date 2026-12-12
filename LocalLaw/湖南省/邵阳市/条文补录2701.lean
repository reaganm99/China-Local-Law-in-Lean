import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《邵阳市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed7d29bf7783
原文节选
第五条（节选）　村（居）民委员会应当通过村规民约、居民公约等方式制定乡村清洁管理制度，
明示途径核对
-/
def check_c0b764f00d2f_5 : Rule := ⟨"村（居）民委员会", .means, "通过", "村规民约、居民公约等方式", "制定乡村清洁管理制度"⟩
theorem rule_c0b764f00d2f_5 (e : Evidence) :
    review check_c0b764f00d2f_5 e = .met ↔ fulfilled check_c0b764f00d2f_5 e :=
  met_iff check_c0b764f00d2f_5 e
example : tests check_c0b764f00d2f_5 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第十八条（节选）　从事石材、瓷砖等建材销售、加工的企业和其他经营者进行切割、打磨等作业时，应当采取集中收集处理、密闭、围挡、遮盖、清扫、洒水等措施，控制、减少粉尘和气态污染物的排放。
明示途径核对
-/
def check_a75f9036b285_18 : Rule := ⟨"从事石材、瓷砖等建材销售、加工的企业和其他经营者进行切割、打磨等作业时，", .means, "采取", "集中收集处理、密闭、围挡、遮盖、清扫、洒水等措施", "控制、减少粉尘和气态污染物的排放"⟩
theorem rule_a75f9036b285_18 (e : Evidence) :
    review check_a75f9036b285_18 e = .met ↔ fulfilled check_a75f9036b285_18 e :=
  met_iff check_a75f9036b285_18 e
example : tests check_a75f9036b285_18 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第六条（节选）　工会、共青团、妇联等群团组织应当根据各自章程规定，发挥自身优势，
遵照依据核对
-/
def check_e495f8387536_6 : Rule := ⟨"工会、共青团、妇联等群团组织", .source, "根据", "各自章程规定", "发挥自身优势"⟩
theorem rule_e495f8387536_6 (e : Evidence) :
    review check_e495f8387536_6 e = .met ↔ fulfilled check_e495f8387536_6 e :=
  met_iff check_e495f8387536_6 e
example : tests check_e495f8387536_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第十四条（节选）　船舶垃圾的分类、收集、转运和处理应当按照《邵阳市乡村清洁条例》和省、市关于垃圾分类的有关规定实施。
遵照依据核对
-/
def check_35b2af2797c6_14 : Rule := ⟨"船舶垃圾的分类、收集、转运和处理", .source, "按照", "《邵阳市乡村清洁条例》和省、市关于垃圾分类的有关规定", "实施"⟩
theorem rule_35b2af2797c6_14 (e : Evidence) :
    review check_35b2af2797c6_14 e = .met ↔ fulfilled check_35b2af2797c6_14 e :=
  met_iff check_35b2af2797c6_14 e
example : tests check_35b2af2797c6_14 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当采取措施，保护资江流域历史文化名城名镇名村，
明示途径核对
-/
def check_35b2af2797c6_35 : Rule := ⟨"市、县（市、区）人民政府", .means, "采取", "措施", "保护资江流域历史文化名城名镇名村"⟩
theorem rule_35b2af2797c6_35 (e : Evidence) :
    review check_35b2af2797c6_35 e = .met ↔ fulfilled check_35b2af2797c6_35 e :=
  met_iff check_35b2af2797c6_35 e
example : tests check_35b2af2797c6_35 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
