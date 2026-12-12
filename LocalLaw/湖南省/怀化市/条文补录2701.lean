import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《怀化市城市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191ee90e1b556c7
原文节选
第十五条（节选）　城市公园新建、改建、扩建各类建筑物、构筑物，其体量、外形、高度、色彩应当与公园景观、周围环境相协调，
协调关系核对
-/
def check_946653ca0774_15 : Rule := ⟨"城市公园新建、改建、扩建各类建筑物、构筑物，其体量、外形、高度、色彩", .relation, "与", "公园景观、周围环境", "相协调"⟩
theorem rule_946653ca0774_15 (e : Evidence) :
    review check_946653ca0774_15 e = .met ↔ fulfilled check_946653ca0774_15 e :=
  met_iff check_946653ca0774_15 e
example : tests check_946653ca0774_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第九条（节选）　新建、改建、扩建公共建筑、商业街区、住宅小区、大（中）型建筑等，应当按照停车设施配建标准和设计规范配建机动车停车设施，
遵照依据核对
-/
def check_30470bf9a6cb_9 : Rule := ⟨"新建、改建、扩建公共建筑、商业街区、住宅小区、大（中）型建筑等，", .source, "按照", "停车设施配建标准和设计", "规范配建机动车停车设施"⟩
theorem rule_30470bf9a6cb_9 (e : Evidence) :
    review check_30470bf9a6cb_9 e = .met ↔ fulfilled check_30470bf9a6cb_9 e :=
  met_iff check_30470bf9a6cb_9 e
example : tests check_30470bf9a6cb_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《怀化市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a7724d3f25bb
原文节选
第十四条（节选）　村民建房应当立足本村的村庄文化、建筑风格等特色，保护已有的传统建筑。
结合情形核对
-/
def check_b4ed4de3f226_14 : Rule := ⟨"村民建房", .circumstance, "立足", "本村的村庄文化、建筑风格等特色", "保护已有的传统建筑"⟩
theorem rule_b4ed4de3f226_14 (e : Evidence) :
    review check_b4ed4de3f226_14 e = .met ↔ fulfilled check_b4ed4de3f226_14 e :=
  met_iff check_b4ed4de3f226_14 e
example : tests check_b4ed4de3f226_14 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
