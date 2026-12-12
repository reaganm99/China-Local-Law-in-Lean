import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《通辽市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570269897ae9
原文节选
第四条（节选）　苏木乡镇人民政府和街道办事处应当按照农牧主管部门指导意见，科学建设苏木乡镇、街道废旧农用地膜贮运站和嘎查村、社区回收网点。
遵照依据核对
-/
def check_148dcd7dba67_4 : Rule := ⟨"苏木乡镇人民政府和街道办事处", .source, "按照", "农牧主管部门指导意见", "科学建设苏木乡镇、街道废旧农用地膜贮运站和嘎查村、社区回收网点"⟩
theorem rule_148dcd7dba67_4 (e : Evidence) :
    review check_148dcd7dba67_4 e = .met ↔ fulfilled check_148dcd7dba67_4 e :=
  met_iff check_148dcd7dba67_4 e
example : tests check_148dcd7dba67_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
