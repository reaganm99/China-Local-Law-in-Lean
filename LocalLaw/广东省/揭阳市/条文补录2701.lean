import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第五十二条（节选）　市、县（市、区）住房城乡建设主管部门应当根据物业服务合同履行、投诉处理和日常检查等情况，
遵照依据核对
-/
def check_a0526a89e243_52 : Rule := ⟨"市、县（市、区）住房城乡建设主管部门", .source, "根据", "物业服务合同", "履行、投诉处理和日常检查等情况"⟩
theorem rule_a0526a89e243_52 (e : Evidence) :
    review check_a0526a89e243_52 e = .met ↔ fulfilled check_a0526a89e243_52 e :=
  met_iff check_a0526a89e243_52 e
example : tests check_a0526a89e243_52 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第二十条（节选）　市、县（市、区）人民政府及其有关部门应当依照《广东省全民阅读促进条例》等法律、法规的规定，为农村留守儿童、贫困家庭儿童、福利院儿童和外来务工人员随迁子女等儿童群体，
遵照依据核对
-/
def check_83cae6f57241_20 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .source, "依照", "《广东省全民阅读促进条例》等法律、法规的规定", "为农村留守儿童、贫困家庭儿童、福利院儿童和外来务工人员随迁子女等儿童群体"⟩
theorem rule_83cae6f57241_20 (e : Evidence) :
    review check_83cae6f57241_20 e = .met ↔ fulfilled check_83cae6f57241_20 e :=
  met_iff check_83cae6f57241_20 e
example : tests check_83cae6f57241_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第二十五条（节选）　从事生活垃圾清扫、收集、运输和处理的单位应当按照合同约定履行工作职责，
遵照依据核对
-/
def check_f77949ce1559_25 : Rule := ⟨"从事生活垃圾清扫、收集、运输和处理的单位", .source, "按照", "合同约定", "履行工作职责"⟩
theorem rule_f77949ce1559_25 (e : Evidence) :
    review check_f77949ce1559_25 e = .met ↔ fulfilled check_f77949ce1559_25 e :=
  met_iff check_f77949ce1559_25 e
example : tests check_f77949ce1559_25 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
