import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第七条（节选）　市、县（区）人民政府应当按照乡村清洁的要求，规划和建设生活垃圾、生活污水、人畜粪污、农业废弃物的收集、处理等清洁设施。
遵照依据核对
-/
def check_93087593f13e_7 : Rule := ⟨"市、县（区）人民政府", .source, "按照", "乡村清洁的要求", "规划和建设生活垃圾、生活污水、人畜粪污、农业废弃物的收集、处理等清洁设施"⟩
theorem rule_93087593f13e_7 (e : Evidence) :
    review check_93087593f13e_7 e = .met ↔ fulfilled check_93087593f13e_7 e :=
  met_iff check_93087593f13e_7 e
example : tests check_93087593f13e_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第八条（节选）　市、县（区）人民政府及其相关部门应当通过多种形式开展依法养犬、文明养犬、狂犬病防治知识的宣传教育活动。
明示途径核对
-/
def check_16c8fa65eeb1_8 : Rule := ⟨"市、县（区）人民政府及其相关部门", .means, "通过", "多种形式", "开展依法养犬、文明养犬、狂犬病防治知识的宣传教育活动"⟩
theorem rule_16c8fa65eeb1_8 (e : Evidence) :
    review check_16c8fa65eeb1_8 e = .met ↔ fulfilled check_16c8fa65eeb1_8 e :=
  met_iff check_16c8fa65eeb1_8 e
example : tests check_16c8fa65eeb1_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第八条（节选）　市、县（区）人民政府应当根据旅游发展规划组织编制旅游资源开发利用的专项规划，促进旅游业与其他产业融合发展。
遵照依据核对
-/
def check_1f5b34e1be37_8 : Rule := ⟨"市、县（区）人民政府", .source, "根据", "旅游发展规划组织编制旅游资源开发利用的专项规划", "促进旅游业与其他产业融合发展"⟩
theorem rule_1f5b34e1be37_8 (e : Evidence) :
    review check_1f5b34e1be37_8 e = .met ↔ fulfilled check_1f5b34e1be37_8 e :=
  met_iff check_1f5b34e1be37_8 e
example : tests check_1f5b34e1be37_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第二十一条（节选）　义务教育阶段特殊教育学生人均公用经费应当按照当地普通学校学生人均公用经费的八倍以上安排，且不低于国家和省规定的定额标准。
遵照依据核对
-/
def check_7040f54ed273_21 : Rule := ⟨"义务教育阶段特殊教育学生人均公用经费", .source, "按照", "当地普通学校学生人均公用经费的八倍以上安排", "且不低于国家和省规定的定额标准"⟩
theorem rule_7040f54ed273_21 (e : Evidence) :
    review check_7040f54ed273_21 e = .met ↔ fulfilled check_7040f54ed273_21 e :=
  met_iff check_7040f54ed273_21 e
example : tests check_7040f54ed273_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第九条（节选）　国家机关、企业事业单位、社会团体、大中专院校应当按照年度献血计划，动员和组织本单位的适龄公民参加献血，
遵照依据核对
-/
def check_2a7c3c549887_9 : Rule := ⟨"国家机关、企业事业单位、社会团体、大中专院校", .source, "按照", "年度献血计划", "动员和组织本单位的适龄公民参加献血"⟩
theorem rule_2a7c3c549887_9 (e : Evidence) :
    review check_2a7c3c549887_9 e = .met ↔ fulfilled check_2a7c3c549887_9 e :=
  met_iff check_2a7c3c549887_9 e
example : tests check_2a7c3c549887_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第十八条（节选）　建筑物、构筑物的选址、布局、规模、高度、体量、造型、色调等应当与石刻的历史风貌以及周边环境相协调。
协调关系核对
-/
def check_8d82ef973d90_18 : Rule := ⟨"建筑物、构筑物的选址、布局、规模、高度、体量、造型、色调等", .relation, "与", "石刻的历史风貌以及周边环境", "相协调"⟩
theorem rule_8d82ef973d90_18 (e : Evidence) :
    review check_8d82ef973d90_18 e = .met ↔ fulfilled check_8d82ef973d90_18 e :=
  met_iff check_8d82ef973d90_18 e
example : tests check_8d82ef973d90_18 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
