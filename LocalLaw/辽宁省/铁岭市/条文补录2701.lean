import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第十二条（节选）　年度立法计划应当与立法规划相衔接。
衔接关系核对
-/
def check_7ec78885903d_12 : Rule := ⟨"年度立法计划", .relation, "与", "立法规划", "相衔接"⟩
theorem rule_7ec78885903d_12 (e : Evidence) :
    review check_7ec78885903d_12 e = .met ↔ fulfilled check_7ec78885903d_12 e :=
  met_iff check_7ec78885903d_12 e
example : tests check_7ec78885903d_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铁岭市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba853dcca109a
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当结合本地气象灾害种类和特点，有重点地对气象灾害隐患进行排查，
结合情形核对
-/
def check_fb081004fcea_21 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "结合", "本地气象灾害种类和特点", "有重点地对气象灾害隐患进行排查"⟩
theorem rule_fb081004fcea_21 (e : Evidence) :
    review check_fb081004fcea_21 e = .met ↔ fulfilled check_fb081004fcea_21 e :=
  met_iff check_fb081004fcea_21 e
example : tests check_fb081004fcea_21 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第四十八条（节选）　建设单位应当按照房屋买卖合同的约定，为业主完善物业管理区域内的配套设施设备和相关场地。
遵照依据核对
-/
def check_834934156f6d_48 : Rule := ⟨"建设单位", .source, "按照", "房屋买卖合同的约定", "为业主完善物业管理区域内的配套设施设备和相关场地"⟩
theorem rule_834934156f6d_48 (e : Evidence) :
    review check_834934156f6d_48 e = .met ↔ fulfilled check_834934156f6d_48 e :=
  met_iff check_834934156f6d_48 e
example : tests check_834934156f6d_48 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
