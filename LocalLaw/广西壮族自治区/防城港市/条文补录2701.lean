import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第二十五条（节选）　发展改革主管部门应当根据当地居民收入水平、停车需求以及停车设施的位置、时段依法制定差异化的收费标准，报本级人民政府批准后公布实施。
遵照依据核对
-/
def check_834900aadf97_25 : Rule := ⟨"发展改革主管部门", .source, "根据", "当地居民收入水平、停车需求以及停车设施的位置、时段依法制定差异化的收费标准", "报本级人民政府批准后公布实施"⟩
theorem rule_834900aadf97_25 (e : Evidence) :
    review check_834900aadf97_25 e = .met ↔ fulfilled check_834900aadf97_25 e :=
  met_iff check_834900aadf97_25 e
example : tests check_834900aadf97_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第四条（节选）　制定地方性法规应当根据本行政区域的具体情况和实际需要，适应经济社会发展和全面深化改革的要求，
遵照依据核对
-/
def check_738e59bdae18_4 : Rule := ⟨"制定地方性法规", .source, "根据", "本行政区域的具体情况和实际需要", "适应经济社会发展和全面深化改革的要求"⟩
theorem rule_738e59bdae18_4 (e : Evidence) :
    review check_738e59bdae18_4 e = .met ↔ fulfilled check_738e59bdae18_4 e :=
  met_iff check_738e59bdae18_4 e
example : tests check_738e59bdae18_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
