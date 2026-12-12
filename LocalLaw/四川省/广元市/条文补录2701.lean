import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第十六条（节选）　市人民政府年度立法计划应当与常务委员会的立法规划相衔接。
衔接关系核对
-/
def check_b6c931c2d55c_16 : Rule := ⟨"市人民政府年度立法计划", .relation, "与", "常务委员会的立法规划", "相衔接"⟩
theorem rule_b6c931c2d55c_16 (e : Evidence) :
    review check_b6c931c2d55c_16 e = .met ↔ fulfilled check_b6c931c2d55c_16 e :=
  met_iff check_b6c931c2d55c_16 e
example : tests check_b6c931c2d55c_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第四十二条（节选）　市、县（区）人大常委会应当通过执法检查、专题询问、质询等方式，加强对优化营商环境工作的监督。
明示途径核对
-/
def check_d8e580e6f49d_42 : Rule := ⟨"市、县（区）人大常委会", .means, "通过", "执法检查、专题询问、质询等方式", "加强对优化营商环境工作的监督"⟩
theorem rule_d8e580e6f49d_42 (e : Evidence) :
    review check_d8e580e6f49d_42 e = .met ↔ fulfilled check_d8e580e6f49d_42 e :=
  met_iff check_d8e580e6f49d_42 e
example : tests check_d8e580e6f49d_42 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第四十三条（节选）　市、县（区）人民政府应当通过执法监督、专项督查等方式，将本行政区域内优化营商环境工作纳入监督范围，
明示途径核对
-/
def check_d8e580e6f49d_43 : Rule := ⟨"市、县（区）人民政府", .means, "通过", "执法监督、专项督查等方式", "将本行政区域内优化营商环境工作纳入监督范围"⟩
theorem rule_d8e580e6f49d_43 (e : Evidence) :
    review check_d8e580e6f49d_43 e = .met ↔ fulfilled check_d8e580e6f49d_43 e :=
  met_iff check_d8e580e6f49d_43 e
example : tests check_d8e580e6f49d_43 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第二十八条（节选）　新建、扩建、改建建筑物和构筑物，其布局、体量、外观结构、高度、色调应当与周围景观相协调，
协调关系核对
-/
def check_4ee2f5f66ba0_28 : Rule := ⟨"新建、扩建、改建建筑物和构筑物，其布局、体量、外观结构、高度、色调", .relation, "与", "周围景观", "相协调"⟩
theorem rule_4ee2f5f66ba0_28 (e : Evidence) :
    review check_4ee2f5f66ba0_28 e = .met ↔ fulfilled check_4ee2f5f66ba0_28 e :=
  met_iff check_4ee2f5f66ba0_28 e
example : tests check_4ee2f5f66ba0_28 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第三十四条（节选）　湖区产业发展应当与生态资源承载能力相适应，
适应关系核对
-/
def check_4ee2f5f66ba0_34 : Rule := ⟨"湖区产业发展", .relation, "与", "生态资源承载能力", "相适应"⟩
theorem rule_4ee2f5f66ba0_34 (e : Evidence) :
    review check_4ee2f5f66ba0_34 e = .met ↔ fulfilled check_4ee2f5f66ba0_34 e :=
  met_iff check_4ee2f5f66ba0_34 e
example : tests check_4ee2f5f66ba0_34 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
