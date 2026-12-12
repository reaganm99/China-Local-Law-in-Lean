import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第二十三条（节选）　市、县人民政府应当采取地下水超采综合治理措施，严格地下水管理，
明示途径核对
-/
def check_47cf90c40795_23 : Rule := ⟨"市、县人民政府", .means, "采取", "地下水超采综合治理措施", "严格地下水管理"⟩
theorem rule_47cf90c40795_23 (e : Evidence) :
    review check_47cf90c40795_23 e = .met ↔ fulfilled check_47cf90c40795_23 e :=
  met_iff check_47cf90c40795_23 e
example : tests check_47cf90c40795_23 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安阳市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab29bd855e25
原文节选
第二十五条（节选）　市、县（市）人民政府彩票公益金本级留成部分应当按照国家和省规定的比例，列入本级财政预算，
遵照依据核对
-/
def check_0f3e22b9d0dd_25 : Rule := ⟨"市、县（市）人民政府彩票公益金本级留成部分", .source, "按照", "国家和省规定的比例", "列入本级财政预算"⟩
theorem rule_0f3e22b9d0dd_25 (e : Evidence) :
    review check_0f3e22b9d0dd_25 e = .met ↔ fulfilled check_0f3e22b9d0dd_25 e :=
  met_iff check_0f3e22b9d0dd_25 e
example : tests check_0f3e22b9d0dd_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e06fb9e4a17
原文节选
第十九条（节选）　市、县（市、区）人民政府及其有关部门、精神文明建设指导委员会办事机构应当依据有关法律、法规，完善教育指导、监督检查、奖励惩戒、投诉举报等文明行为促进工作机制，
遵照依据核对
-/
def check_72fe52c6eb0c_19 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、精神文明建设指导委员会办事机构", .source, "依据", "有关法律、法规", "完善教育指导、监督检查、奖励惩戒、投诉举报等文明行为促进工作机制"⟩
theorem rule_72fe52c6eb0c_19 (e : Evidence) :
    review check_72fe52c6eb0c_19 e = .met ↔ fulfilled check_72fe52c6eb0c_19 e :=
  met_iff check_72fe52c6eb0c_19 e
example : tests check_72fe52c6eb0c_19 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《安阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91eb3dce31a6
原文节选
第二十一条（节选）　管道燃气经营者应当按照供用气合同的约定，对非居民燃气用户的燃气设施承担相应的管理责任。
遵照依据核对
-/
def check_d80167cab51c_21 : Rule := ⟨"管道燃气经营者", .source, "按照", "供用气合同的约定", "对非居民燃气用户的燃气设施承担相应的管理责任"⟩
theorem rule_d80167cab51c_21 (e : Evidence) :
    review check_d80167cab51c_21 e = .met ↔ fulfilled check_d80167cab51c_21 e :=
  met_iff check_d80167cab51c_21 e
example : tests check_d80167cab51c_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
