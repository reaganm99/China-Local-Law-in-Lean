import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第六条（节选）　单位和个人应当按照有关规定，履行植树和其他绿化义务。
遵照依据核对
-/
def check_51c709f4ad2e_6 : Rule := ⟨"单位和个人", .source, "按照", "有关规定", "履行植树和其他绿化义务"⟩
theorem rule_51c709f4ad2e_6 (e : Evidence) :
    review check_51c709f4ad2e_6 e = .met ↔ fulfilled check_51c709f4ad2e_6 e :=
  met_iff check_51c709f4ad2e_6 e
example : tests check_51c709f4ad2e_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第三十三条（节选）　农业农村、文化和旅游等部门应当结合大运河沿线乡村历史价值、底蕴特色，发展大运河沿线生态农业和乡村旅游，
结合情形核对
-/
def check_fbddfb168f8a_33 : Rule := ⟨"农业农村、文化和旅游等部门", .circumstance, "结合", "大运河沿线乡村历史价值、底蕴特色", "发展大运河沿线生态农业和乡村旅游"⟩
theorem rule_fbddfb168f8a_33 (e : Evidence) :
    review check_fbddfb168f8a_33 e = .met ↔ fulfilled check_fbddfb168f8a_33 e :=
  met_iff check_fbddfb168f8a_33 e
example : tests check_fbddfb168f8a_33 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文节选
第三十五条（节选）　依托大运河文化遗产开展相关经营活动，应当与文化遗产承载力相适应，
适应关系核对
-/
def check_fbddfb168f8a_35 : Rule := ⟨"依托大运河文化遗产开展相关经营活动，", .relation, "与", "文化遗产承载力", "相适应"⟩
theorem rule_fbddfb168f8a_35 (e : Evidence) :
    review check_fbddfb168f8a_35 e = .met ↔ fulfilled check_fbddfb168f8a_35 e :=
  met_iff check_fbddfb168f8a_35 e
example : tests check_fbddfb168f8a_35 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
