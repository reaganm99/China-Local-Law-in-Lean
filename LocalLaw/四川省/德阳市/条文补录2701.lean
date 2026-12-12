import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
原文节选
第十九条（节选）　市人民政府年度立法计划应当与常务委员会的立法规划相衔接。
衔接关系核对
-/
def check_bf0f55f0c6b3_19 : Rule := ⟨"市人民政府年度立法计划", .relation, "与", "常务委员会的立法规划", "相衔接"⟩
theorem rule_bf0f55f0c6b3_19 (e : Evidence) :
    review check_bf0f55f0c6b3_19 e = .met ↔ fulfilled check_bf0f55f0c6b3_19 e :=
  met_iff check_bf0f55f0c6b3_19 e
example : tests check_bf0f55f0c6b3_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文节选
第三十六条（节选）　市和区（市、县）人民政府应当根据大气环境质量改善目标，发布夏季臭氧防治管控方案和秋冬季大气环境质量保障管控方案，
遵照依据核对
-/
def check_2f28138581ab_36 : Rule := ⟨"市和区（市、县）人民政府", .source, "根据", "大气环境质量改善目标", "发布夏季臭氧防治管控方案和秋冬季大气环境质量保障管控方案"⟩
theorem rule_2f28138581ab_36 (e : Evidence) :
    review check_2f28138581ab_36 e = .met ↔ fulfilled check_2f28138581ab_36 e :=
  met_iff check_2f28138581ab_36 e
example : tests check_2f28138581ab_36 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文节选
第十六条（节选）　市、县（市、区）人民政府文化主管部门应当结合本地实际，创建具有特色的孝文化地方品牌，
结合情形核对
-/
def check_14dd5fec70dc_16 : Rule := ⟨"市、县（市、区）人民政府文化主管部门", .circumstance, "结合", "本地实际", "创建具有特色的孝文化地方品牌"⟩
theorem rule_14dd5fec70dc_16 (e : Evidence) :
    review check_14dd5fec70dc_16 e = .met ↔ fulfilled check_14dd5fec70dc_16 e :=
  met_iff check_14dd5fec70dc_16 e
example : tests check_14dd5fec70dc_16 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
