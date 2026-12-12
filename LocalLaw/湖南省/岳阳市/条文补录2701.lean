import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《岳阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec9e52cb
原文节选
第十一条（节选）　县（市、区）人民政府和乡镇人民政府应当按照村庄规划引导村民适度集中建房，
遵照依据核对
-/
def check_381442d90b91_11 : Rule := ⟨"县（市、区）人民政府和乡镇人民政府", .source, "按照", "村庄规划", "引导村民适度集中建房"⟩
theorem rule_381442d90b91_11 (e : Evidence) :
    review check_381442d90b91_11 e = .met ↔ fulfilled check_381442d90b91_11 e :=
  met_iff check_381442d90b91_11 e
example : tests check_381442d90b91_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《岳阳市政府投资建设领域反铺张浪费规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0fa56f183931
原文节选
第四条（节选）　发展改革、财政部门应当根据职能分工加强投资估算、概算、预算评估审查，
遵照依据核对
-/
def check_6c7936260416_4 : Rule := ⟨"发展改革、财政部门", .source, "根据", "职能分工", "加强投资估算、概算、预算评估审查"⟩
theorem rule_6c7936260416_4 (e : Evidence) :
    review check_6c7936260416_4 e = .met ↔ fulfilled check_6c7936260416_4 e :=
  met_iff check_6c7936260416_4 e
example : tests check_6c7936260416_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
