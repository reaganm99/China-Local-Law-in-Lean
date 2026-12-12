import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文节选
第三条（节选）　文明行为促进工作应当与河源经济社会发展相适应，
适应关系核对
-/
def check_d4e6b0b673cf_3 : Rule := ⟨"文明行为促进工作", .relation, "与", "河源经济社会发展", "相适应"⟩
theorem rule_d4e6b0b673cf_3 (e : Evidence) :
    review check_d4e6b0b673cf_3 e = .met ↔ fulfilled check_d4e6b0b673cf_3 e :=
  met_iff check_d4e6b0b673cf_3 e
example : tests check_d4e6b0b673cf_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第三十条（节选）　规划编制单位在编制国土空间规划、城市建设防灾减灾规划时，应当结合暴雨灾害的特点和相关专项规划提出的暴雨灾害防御要求，统筹安排防御设施建设空间。
结合情形核对
-/
def check_6d983bd94006_30 : Rule := ⟨"规划编制单位在编制国土空间规划、城市建设防灾减灾规划时，", .circumstance, "结合", "暴雨灾害的特点和相关专项规划提出的暴雨灾害防御要求", "统筹安排防御设施建设空间"⟩
theorem rule_6d983bd94006_30 (e : Evidence) :
    review check_6d983bd94006_30 e = .met ↔ fulfilled check_6d983bd94006_30 e :=
  met_iff check_6d983bd94006_30 e
example : tests check_6d983bd94006_30 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
