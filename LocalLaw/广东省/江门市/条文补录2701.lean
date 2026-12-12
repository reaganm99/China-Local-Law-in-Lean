import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《江门市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
原文节选
第八条（节选）　本市国土空间规划应当结合规划类型和实际需求增加城市设计内容，对建筑景观风貌提出规划管控要求。
结合情形核对
-/
def check_46c3ea00d35f_8 : Rule := ⟨"本市国土空间规划", .circumstance, "结合", "规划类型和实际需求增加城市设计内容", "对建筑景观风貌提出规划管控要求"⟩
theorem rule_46c3ea00d35f_8 (e : Evidence) :
    review check_46c3ea00d35f_8 e = .met ↔ fulfilled check_46c3ea00d35f_8 e :=
  met_iff check_46c3ea00d35f_8 e
example : tests check_46c3ea00d35f_8 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江门市海上丝绸之路史迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201695b88d67d393b
原文节选
第十一条（节选）　海丝史迹保护规划应当与世界文化遗产保护规划相衔接。
衔接关系核对
-/
def check_a943fb54a33d_11 : Rule := ⟨"海丝史迹保护规划", .relation, "与", "世界文化遗产保护规划", "相衔接"⟩
theorem rule_a943fb54a33d_11 (e : Evidence) :
    review check_a943fb54a33d_11 e = .met ↔ fulfilled check_a943fb54a33d_11 e :=
  met_iff check_a943fb54a33d_11 e
example : tests check_a943fb54a33d_11 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
