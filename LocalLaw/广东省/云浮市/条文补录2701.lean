import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第二十一条（节选）　市、县（市、区）人民政府及有关部门应当根据有关法律、法规的规定，为农村留守儿童、贫困家庭儿童、福利院儿童和外来务工人员随迁子女等儿童群体，
遵照依据核对
-/
def check_e2026add92f2_21 : Rule := ⟨"市、县（市、区）人民政府及有关部门", .source, "根据", "有关法律、法规的规定", "为农村留守儿童、贫困家庭儿童、福利院儿童和外来务工人员随迁子女等儿童群体"⟩
theorem rule_e2026add92f2_21 (e : Evidence) :
    review check_e2026add92f2_21 e = .met ↔ fulfilled check_e2026add92f2_21 e :=
  met_iff check_e2026add92f2_21 e
example : tests check_e2026add92f2_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第十一条（节选）　城镇排水与污水处理规划的编制，应当依据国民经济和社会发展规划、国土空间总体规划、水生态环境保护规划和防洪规划，
遵照依据核对
-/
def check_a17d194bf51c_11 : Rule := ⟨"城镇排水与污水处理规划的编制，", .source, "依据", "国民经济和社会发展规划、国土空间总体规划、水生态环境", "保护规划和防洪规划"⟩
theorem rule_a17d194bf51c_11 (e : Evidence) :
    review check_a17d194bf51c_11 e = .met ↔ fulfilled check_a17d194bf51c_11 e :=
  met_iff check_a17d194bf51c_11 e
example : tests check_a17d194bf51c_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第四十条（节选）　市、县（市、区）人民政府、镇人民政府、街道办事处应当根据村庄规划、基本公共服务标准以及村庄实际编制年度建设计划，
遵照依据核对
-/
def check_598401ebae92_40 : Rule := ⟨"市、县（市、区）人民政府、镇人民政府、街道办事处", .source, "根据", "村庄规划、基本公共服务标准以及村庄实际", "编制年度建设计划"⟩
theorem rule_598401ebae92_40 (e : Evidence) :
    review check_598401ebae92_40 e = .met ↔ fulfilled check_598401ebae92_40 e :=
  met_iff check_598401ebae92_40 e
example : tests check_598401ebae92_40 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第十二条（节选）　畜禽养殖污染防治规划应当与畜牧业发展规划、国土空间规划等相衔接，
衔接关系核对
-/
def check_212ff0d5ddb7_12 : Rule := ⟨"畜禽养殖污染防治规划", .relation, "与", "畜牧业发展规划、国土空间规划等", "相衔接"⟩
theorem rule_212ff0d5ddb7_12 (e : Evidence) :
    review check_212ff0d5ddb7_12 e = .met ↔ fulfilled check_212ff0d5ddb7_12 e :=
  met_iff check_212ff0d5ddb7_12 e
example : tests check_212ff0d5ddb7_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当通过提高畜禽养殖废弃物综合利用率和无害化处理水平、组织建设污染防治和废弃物综合利用设施等综合治理措施，加强对畜禽养殖污染严重区域的污染治理。
明示途径核对
-/
def check_212ff0d5ddb7_24 : Rule := ⟨"市、县（市、区）人民政府", .means, "通过", "提高畜禽养殖废弃物综合利用率和无害化处理水平、组织建设污染防治和废弃物综合利用设施等综合治理措施", "加强对畜禽养殖污染严重区域的污染治理"⟩
theorem rule_212ff0d5ddb7_24 (e : Evidence) :
    review check_212ff0d5ddb7_24 e = .met ↔ fulfilled check_212ff0d5ddb7_24 e :=
  met_iff check_212ff0d5ddb7_24 e
example : tests check_212ff0d5ddb7_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第九条（节选）　石材产业发展规划应当与国土空间规划、生态环境保护规划等相衔接，
衔接关系核对
-/
def check_4f588c050059_9 : Rule := ⟨"石材产业发展规划", .relation, "与", "国土空间规划、生态环境保护规划等", "相衔接"⟩
theorem rule_4f588c050059_9 (e : Evidence) :
    review check_4f588c050059_9 e = .met ↔ fulfilled check_4f588c050059_9 e :=
  met_iff check_4f588c050059_9 e
example : tests check_4f588c050059_9 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第六条（节选）　郁南无核黄皮产业有关行业协会应当按照章程建立健全行业规范和奖惩机制，
遵照依据核对
-/
def check_1f38f23d24cc_6 : Rule := ⟨"郁南无核黄皮产业有关行业协会", .source, "按照", "章程", "建立健全行业规范和奖惩机制"⟩
theorem rule_1f38f23d24cc_6 (e : Evidence) :
    review check_1f38f23d24cc_6 e = .met ↔ fulfilled check_1f38f23d24cc_6 e :=
  met_iff check_1f38f23d24cc_6 e
example : tests check_1f38f23d24cc_6 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《云浮市郁南无核黄皮产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde3979d3605a
原文节选
第九条（节选）　郁南县行政区域内的镇人民政府编制镇国土空间规划、村庄规划时，应当结合郁南无核黄皮产业发展规划，统筹安排种植、加工、仓储、冷藏保鲜、交易场所等有关用地。
结合情形核对
-/
def check_1f38f23d24cc_9 : Rule := ⟨"郁南县行政区域内的镇人民政府编制镇国土空间规划、村庄规划时，", .circumstance, "结合", "郁南无核黄皮产业发展规划", "统筹安排种植、加工、仓储、冷藏保鲜、交易场所等有关用地"⟩
theorem rule_1f38f23d24cc_9 (e : Evidence) :
    review check_1f38f23d24cc_9 e = .met ↔ fulfilled check_1f38f23d24cc_9 e :=
  met_iff check_1f38f23d24cc_9 e
example : tests check_1f38f23d24cc_9 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
