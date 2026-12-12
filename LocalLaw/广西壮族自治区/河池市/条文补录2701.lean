import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第十一条（节选）　开展民间传世铜鼓普查，应当采用文字、图片、录像、录音、数字化多媒体等方式，详实、系统记录民间传世铜鼓的种类、数量、分布和保护等状况，
明示途径核对
-/
def check_f16056c8603f_11 : Rule := ⟨"开展民间传世铜鼓普查，", .means, "采用", "文字、图片、录像、录音、数字化多媒体等方式", "详实、系统记录民间传世铜鼓的种类、数量、分布和保护等状况"⟩
theorem rule_f16056c8603f_11 (e : Evidence) :
    review check_f16056c8603f_11 e = .met ↔ fulfilled check_f16056c8603f_11 e :=
  met_iff check_f16056c8603f_11 e
example : tests check_f16056c8603f_11 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第二十条（节选）　市、县（区）人民政府应当结合实际将非物质文化遗产保护、保存、传承、利用工作纳入各级领导干部教育培训内容，运用有效载体和宣传平台，
结合情形核对
-/
def check_7554250bfca3_20 : Rule := ⟨"市、县（区）人民政府", .circumstance, "结合", "实际将非物质文化遗产保护、保存、传承、利用工作纳入各级领导干部教育培训内容", "运用有效载体和宣传平台"⟩
theorem rule_7554250bfca3_20 (e : Evidence) :
    review check_7554250bfca3_20 e = .met ↔ fulfilled check_7554250bfca3_20 e :=
  met_iff check_7554250bfca3_20 e
example : tests check_7554250bfca3_20 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
