import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第二十五条（节选）　县级以上体育行政部门实施行政处罚决定时，应当依照《中华人民共和国行政处罚法》的有关规定执行。
遵照依据核对
-/
def check_c19d20ccd193_25 : Rule := ⟨"县级以上体育行政部门实施行政处罚决定时，", .source, "依照", "《中华人民共和国行政处罚法》的有关规定", "执行"⟩
theorem rule_c19d20ccd193_25 (e : Evidence) :
    review check_c19d20ccd193_25 e = .met ↔ fulfilled check_c19d20ccd193_25 e :=
  met_iff check_c19d20ccd193_25 e
example : tests check_c19d20ccd193_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
