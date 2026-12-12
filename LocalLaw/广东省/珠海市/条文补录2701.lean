import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《珠海市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7c6a426f9
原文节选
第十六条（节选）　依附于道路的各种地下管线建设应当与道路年度建设计划相协调，
协调关系核对
-/
def check_e5f1db6603dc_16 : Rule := ⟨"依附于道路的各种地下管线建设", .relation, "与", "道路年度建设计划", "相协调"⟩
theorem rule_e5f1db6603dc_16 (e : Evidence) :
    review check_e5f1db6603dc_16 e = .met ↔ fulfilled check_e5f1db6603dc_16 e :=
  met_iff check_e5f1db6603dc_16 e
example : tests check_e5f1db6603dc_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《珠海市房地产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f165a49245e5
原文节选
第四十六条（节选）　登记机构对历史遗留的房地产权利问题应当根据当时的政策、规定和实际情况处理。
遵照依据核对
-/
def check_449cd5692bdf_46 : Rule := ⟨"登记机构对历史遗留的房地产权利问题", .source, "根据", "当时的政策、规定和实际情况", "处理"⟩
theorem rule_449cd5692bdf_46 (e : Evidence) :
    review check_449cd5692bdf_46 e = .met ↔ fulfilled check_449cd5692bdf_46 e :=
  met_iff check_449cd5692bdf_46 e
example : tests check_449cd5692bdf_46 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《珠海市政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e311932211
原文节选
第十一条（节选）　缴款义务人应当按照法规、规章和相关规范性文件规定的时间、数额，到本级财政部门选定的收款银行缴款。
遵照依据核对
-/
def check_020f70037f84_11 : Rule := ⟨"缴款义务人", .source, "按照", "法规、规章和相关规范性文件规定的时间、数额", "到本级财政部门选定的收款银行缴款"⟩
theorem rule_020f70037f84_11 (e : Evidence) :
    review check_020f70037f84_11 e = .met ↔ fulfilled check_020f70037f84_11 e :=
  met_iff check_020f70037f84_11 e
example : tests check_020f70037f84_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第十六条（节选）　施工作业应当采取必要的降尘、降噪措施，规范设置施工围挡；
明示途径核对
-/
def check_a7368e6db50d_16 : Rule := ⟨"施工作业", .means, "采取", "必要的降尘、降噪措施", "规范设置施工围挡"⟩
theorem rule_a7368e6db50d_16 (e : Evidence) :
    review check_a7368e6db50d_16 e = .met ↔ fulfilled check_a7368e6db50d_16 e :=
  met_iff check_a7368e6db50d_16 e
example : tests check_a7368e6db50d_16 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第二十五条（节选）　在旅客、货物和船舶阻塞港口的紧急情况下，港口主管部门应当采取有效措施进行疏港，
明示途径核对
-/
def check_4ad8bd349c7e_25 : Rule := ⟨"在旅客、货物和船舶阻塞港口的紧急情况下，港口主管部门", .means, "采取", "有效措施", "进行疏港"⟩
theorem rule_4ad8bd349c7e_25 (e : Evidence) :
    review check_4ad8bd349c7e_25 e = .met ↔ fulfilled check_4ad8bd349c7e_25 e :=
  met_iff check_4ad8bd349c7e_25 e
example : tests check_4ad8bd349c7e_25 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
