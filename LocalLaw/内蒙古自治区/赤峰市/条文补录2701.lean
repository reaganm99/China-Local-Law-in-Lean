import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第二十七条（节选）　旗县区人民政府及其有关部门、苏木乡镇人民政府和街道办事处，应当按照卫生标准，合理布局建设农村牧区公共厕所和旅游厕所。
遵照依据核对
-/
def check_8447f03c27c9_27 : Rule := ⟨"旗县区人民政府及其有关部门、苏木乡镇人民政府和街道办事处，", .source, "按照", "卫生标准", "合理布局建设农村牧区公共厕所和旅游厕所"⟩
theorem rule_8447f03c27c9_27 (e : Evidence) :
    review check_8447f03c27c9_27 e = .met ↔ fulfilled check_8447f03c27c9_27 e :=
  met_iff check_8447f03c27c9_27 e
example : tests check_8447f03c27c9_27 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第七条（节选）　市、长城所在地旗县区人民政府有关部门和新闻媒体，应当采取多种形式开展长城保护宣传教育，
明示途径核对
-/
def check_f87695877851_7 : Rule := ⟨"市、长城所在地旗县区人民政府有关部门和新闻媒体，", .means, "采取", "多种形式", "开展长城保护宣传教育"⟩
theorem rule_f87695877851_7 (e : Evidence) :
    review check_f87695877851_7 e = .met ↔ fulfilled check_f87695877851_7 e :=
  met_iff check_f87695877851_7 e
example : tests check_f87695877851_7 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第二十条（节选）　对已有的污染长城及其环境的设施，应当依照环境保护有关法律法规的规定处理。
遵照依据核对
-/
def check_f87695877851_20 : Rule := ⟨"对已有的污染长城及其环境的设施，", .source, "依照", "环境", "保护有关法律法规的规定处理"⟩
theorem rule_f87695877851_20 (e : Evidence) :
    review check_f87695877851_20 e = .met ↔ fulfilled check_f87695877851_20 e :=
  met_iff check_f87695877851_20 e
example : tests check_f87695877851_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
