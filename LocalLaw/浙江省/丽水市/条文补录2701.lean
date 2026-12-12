import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当结合农业和农村发展实际，因地制宜推广应用稻鱼共生种养模式，
结合情形核对
-/
def check_5fe519a4b377_23 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "结合", "农业和农村发展实际", "因地制宜推广应用稻鱼共生种养模式"⟩
theorem rule_5fe519a4b377_23 (e : Evidence) :
    review check_5fe519a4b377_23 e = .met ↔ fulfilled check_5fe519a4b377_23 e :=
  met_iff check_5fe519a4b377_23 e
example : tests check_5fe519a4b377_23 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第十七条（节选）　乡（镇）人民政府、街道办事处应当根据需要与非国有革命遗址保护管理人签订保护管理协议，对保护管理人的保护义务、保护补助和培训等事项进行约定。
遵照依据核对
-/
def check_73fbb7c1012e_17 : Rule := ⟨"乡（镇）人民政府、街道办事处", .source, "根据", "需要与非国有革命遗址保护管理人签订保护管理协议", "对保护管理人的保护义务、保护补助和培训等事项进行约定"⟩
theorem rule_73fbb7c1012e_17 (e : Evidence) :
    review check_73fbb7c1012e_17 e = .met ↔ fulfilled check_73fbb7c1012e_17 e :=
  met_iff check_73fbb7c1012e_17 e
example : tests check_73fbb7c1012e_17 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
