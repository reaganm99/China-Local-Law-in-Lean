import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文节选
第十七条（节选）　历史文化名村、传统村落中的村民自建住房应当与传统建筑、周边环境相协调，
协调关系核对
-/
def check_c797a636dfcc_17 : Rule := ⟨"历史文化名村、传统村落中的村民自建住房", .relation, "与", "传统建筑、周边环境", "相协调"⟩
theorem rule_c797a636dfcc_17 (e : Evidence) :
    review check_c797a636dfcc_17 e = .met ↔ fulfilled check_c797a636dfcc_17 e :=
  met_iff check_c797a636dfcc_17 e
example : tests check_c797a636dfcc_17 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第九条（节选）　新建、改建、扩建的公共建筑、商业街区、居住区、大（中）型建筑等，应当按照配建标准和设计规范配建、增建停车设施，
遵照依据核对
-/
def check_93cc26c20709_9 : Rule := ⟨"新建、改建、扩建的公共建筑、商业街区、居住区、大（中）型建筑等，", .source, "按照", "配建标准和设计", "规范配建、增建停车设施"⟩
theorem rule_93cc26c20709_9 (e : Evidence) :
    review check_93cc26c20709_9 e = .met ↔ fulfilled check_93cc26c20709_9 e :=
  met_iff check_93cc26c20709_9 e
example : tests check_93cc26c20709_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
