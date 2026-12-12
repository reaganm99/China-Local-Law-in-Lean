import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第十一条（节选）　自然资源和规划主管部门编制国土空间总体规划应当结合城市发展阶段和总体空间布局要求，识别更新对象，
结合情形核对
-/
def check_4464008d9449_11 : Rule := ⟨"自然资源和规划主管部门编制国土空间总体规划", .circumstance, "结合", "城市发展阶段和总体空间布局要求", "识别更新对象"⟩
theorem rule_4464008d9449_11 (e : Evidence) :
    review check_4464008d9449_11 e = .met ↔ fulfilled check_4464008d9449_11 e :=
  met_iff check_4464008d9449_11 e
example : tests check_4464008d9449_11 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第十二条（节选）　既有建筑加装电梯应当按照国家、省有关规定执行。
遵照依据核对
-/
def check_8fe19cdc3d45_12 : Rule := ⟨"既有建筑加装电梯", .source, "按照", "国家、省有关规定", "执行"⟩
theorem rule_8fe19cdc3d45_12 (e : Evidence) :
    review check_8fe19cdc3d45_12 e = .met ↔ fulfilled check_8fe19cdc3d45_12 e :=
  met_iff check_8fe19cdc3d45_12 e
example : tests check_8fe19cdc3d45_12 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
