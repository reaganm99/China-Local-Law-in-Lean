import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文节选
第九条（节选）　以电子显示装置形式设置户外广告的，应当依照设置技术规范，科学控制亮度、音量和使用时间，
遵照依据核对
-/
def check_dbce7bd39cdd_9 : Rule := ⟨"以电子显示装置形式设置户外广告的，", .source, "依照", "设置技术规范", "科学控制亮度、音量和使用时间"⟩
theorem rule_dbce7bd39cdd_9 (e : Evidence) :
    review check_dbce7bd39cdd_9 e = .met ↔ fulfilled check_dbce7bd39cdd_9 e :=
  met_iff check_dbce7bd39cdd_9 e
example : tests check_dbce7bd39cdd_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第十八条（节选）　市、县（区）人民政府应当根据国土空间规划和村庄规划，合理布局、建设秸秆收贮点（站），
遵照依据核对
-/
def check_40c11a770837_18 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "国土空间规划和村庄规划", "合理布局、建设秸秆收贮点（站）"⟩
theorem rule_40c11a770837_18 (e : Evidence) :
    review check_40c11a770837_18 e = .met ↔ fulfilled check_40c11a770837_18 e :=
  met_iff check_40c11a770837_18 e
example : tests check_40c11a770837_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第二十一条（节选）　古镇保护范围内户外广告应当与古镇风貌相协调，
协调关系核对
-/
def check_ce885d2d1320_21 : Rule := ⟨"古镇保护范围内户外广告", .relation, "与", "古镇风貌", "相协调"⟩
theorem rule_ce885d2d1320_21 (e : Evidence) :
    review check_ce885d2d1320_21 e = .met ↔ fulfilled check_ce885d2d1320_21 e :=
  met_iff check_ce885d2d1320_21 e
example : tests check_ce885d2d1320_21 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
