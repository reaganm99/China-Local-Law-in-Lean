import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第十六条（节选）　市人民政府立法计划，应当与市人民代表大会常务委员会的立法规划和立法计划相衔接。
衔接关系核对
-/
def check_ad4a4313dbf9_16 : Rule := ⟨"市人民政府立法计划，", .relation, "与", "市人民代表大会常务委员会的立法规划和立法计划", "相衔接"⟩
theorem rule_ad4a4313dbf9_16 (e : Evidence) :
    review check_ad4a4313dbf9_16 e = .met ↔ fulfilled check_ad4a4313dbf9_16 e :=
  met_iff check_ad4a4313dbf9_16 e
example : tests check_ad4a4313dbf9_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《那曲市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd009e71084
原文节选
第十三条（节选）　编制方案时，应当结合游牧转场路线、季节性水源地分布、放牧水源需求等生产生活实际，充分征求相关村（居）民委员会、利害关系人和公众意见。
结合情形核对
-/
def check_fad54f77c27e_13 : Rule := ⟨"编制方案时，", .circumstance, "结合", "游牧转场路线、季节性水源地分布、放牧水源需求等生产生活实际", "充分征求相关村（居）民委员会、利害关系人和公众意见"⟩
theorem rule_fad54f77c27e_13 (e : Evidence) :
    review check_fad54f77c27e_13 e = .met ↔ fulfilled check_fad54f77c27e_13 e :=
  met_iff check_fad54f77c27e_13 e
example : tests check_fad54f77c27e_13 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
