import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文节选
第二十三条（节选）　南湖管理机构应当根据南湖的历史文化内涵和自然特点，培育和发展具有爱国主义教育、文化休闲、游览观光等功能的公益性、大众化服务项目，
遵照依据核对
-/
def check_44e3c0022ed4_23 : Rule := ⟨"南湖管理机构", .source, "根据", "南湖的历史文化内涵和自然特点", "培育和发展具有爱国主义教育、文化休闲、游览观光等功能的公益性、大众化服务项目"⟩
theorem rule_44e3c0022ed4_23 (e : Evidence) :
    review check_44e3c0022ed4_23 e = .met ↔ fulfilled check_44e3c0022ed4_23 e :=
  met_iff check_44e3c0022ed4_23 e
example : tests check_44e3c0022ed4_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《嘉兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0978b3017d0cc80b3904e6
原文节选
第十三条（节选）　在大运河遗产区、缓冲区内进行建设工程，应当与大运河遗产的历史风貌和景观环境相协调。
协调关系核对
-/
def check_0731239c3c7e_13 : Rule := ⟨"在大运河遗产区、缓冲区内进行建设工程，", .relation, "与", "大运河遗产的历史风貌和景观环境", "相协调"⟩
theorem rule_0731239c3c7e_13 (e : Evidence) :
    review check_0731239c3c7e_13 e = .met ↔ fulfilled check_0731239c3c7e_13 e :=
  met_iff check_0731239c3c7e_13 e
example : tests check_0731239c3c7e_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《嘉兴市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b32a02d3348
原文节选
第七条（节选）　新建、改建、扩建各类建设项目，应当按照有关设计规范和配建指标配建、增建停车场，
遵照依据核对
-/
def check_b6589fee1801_7 : Rule := ⟨"新建、改建、扩建各类建设项目，", .source, "按照", "有关设计", "规范和配建指标配建、增建停车场"⟩
theorem rule_b6589fee1801_7 (e : Evidence) :
    review check_b6589fee1801_7 e = .met ↔ fulfilled check_b6589fee1801_7 e :=
  met_iff check_b6589fee1801_7 e
example : tests check_b6589fee1801_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
