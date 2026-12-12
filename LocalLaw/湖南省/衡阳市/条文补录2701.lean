import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第六条（节选）　南岳区及有关乡镇人民政府编制相关规划时，应当结合风景名胜区的保护要求，注重资源整合和城乡统筹发展，
结合情形核对
-/
def check_9713ae27cae4_6 : Rule := ⟨"南岳区及有关乡镇人民政府编制相关规划时，", .circumstance, "结合", "风景名胜区的保护要求", "注重资源整合和城乡统筹发展"⟩
theorem rule_9713ae27cae4_6 (e : Evidence) :
    review check_9713ae27cae4_6 e = .met ↔ fulfilled check_9713ae27cae4_6 e :=
  met_iff check_9713ae27cae4_6 e
example : tests check_9713ae27cae4_6 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第九条（节选）　南岳区人民政府城乡规划主管部门应当根据南岳区城市总体规划编制风貌控制专项规划，报南岳区人民政府批准后实施。
遵照依据核对
-/
def check_9713ae27cae4_9 : Rule := ⟨"南岳区人民政府城乡规划主管部门", .source, "根据", "南岳区城市总体规划编制风貌控制专项规划", "报南岳区人民政府批准后实施"⟩
theorem rule_9713ae27cae4_9 (e : Evidence) :
    review check_9713ae27cae4_9 e = .met ↔ fulfilled check_9713ae27cae4_9 e :=
  met_iff check_9713ae27cae4_9 e
example : tests check_9713ae27cae4_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a9615fcdd4495
原文节选
第二十五条（节选）　市、县（市、区）人民政府及其有关部门应当按照国家相关规定，对在历史文化名城保护工作中作出突出贡献的单位和个人给予表彰、奖励。
遵照依据核对
-/
def check_691de0cbc7a1_25 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .source, "按照", "国家相关规定", "对在历史文化名城保护工作中作出突出贡献的单位和个人给予表彰、奖励"⟩
theorem rule_691de0cbc7a1_25 (e : Evidence) :
    review check_691de0cbc7a1_25 e = .met ↔ fulfilled check_691de0cbc7a1_25 e :=
  met_iff check_691de0cbc7a1_25 e
example : tests check_691de0cbc7a1_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
