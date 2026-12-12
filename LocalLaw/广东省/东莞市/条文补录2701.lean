import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第十九条（节选）　市政公用设施、市容环境卫生设施等公共设施和城市雕塑、街景艺术品及其他景观设施，应当与周围环境相协调，
协调关系核对
-/
def check_fa0e74f8f417_19 : Rule := ⟨"市政公用设施、市容环境卫生设施等公共设施和城市雕塑、街景艺术品及其他景观设施，", .relation, "与", "周围环境", "相协调"⟩
theorem rule_fa0e74f8f417_19 (e : Evidence) :
    review check_fa0e74f8f417_19 e = .met ↔ fulfilled check_fa0e74f8f417_19 e :=
  met_iff check_fa0e74f8f417_19 e
example : tests check_fa0e74f8f417_19 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第四十一条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家规定安装、使用、维护污染物排放自动监测设备，
遵照依据核对
-/
def check_01c1ef5b7e52_41 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者，", .source, "按照", "国家规定", "安装、使用、维护污染物排放自动监测设备"⟩
theorem rule_01c1ef5b7e52_41 (e : Evidence) :
    review check_01c1ef5b7e52_41 e = .met ↔ fulfilled check_01c1ef5b7e52_41 e :=
  met_iff check_01c1ef5b7e52_41 e
example : tests check_01c1ef5b7e52_41 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
