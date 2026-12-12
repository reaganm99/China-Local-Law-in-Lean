import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第六十二条（节选）　地方性法规公布后，市人民代表大会常务委员会应当按照有关规定，将地方性法规文本及有关材料报送省人民代表大会常务委员会备案，
遵照依据核对
-/
def check_b49fe23c210b_62 : Rule := ⟨"地方性法规公布后，市人民代表大会常务委员会", .source, "按照", "有关规定", "将地方性法规文本及有关材料报送省人民代表大会常务委员会备案"⟩
theorem rule_b49fe23c210b_62 (e : Evidence) :
    review check_b49fe23c210b_62 e = .met ↔ fulfilled check_b49fe23c210b_62 e :=
  met_iff check_b49fe23c210b_62 e
example : tests check_b49fe23c210b_62 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第二十条（节选）　修改经依法批准的城乡规划应当按照法定的权限、条件和程序进行，
遵照依据核对
-/
def check_e661935c6fa3_20 : Rule := ⟨"修改经依法批准的城乡规划", .source, "按照", "法定的权限、条件和程序", "进行"⟩
theorem rule_e661935c6fa3_20 (e : Evidence) :
    review check_e661935c6fa3_20 e = .met ↔ fulfilled check_e661935c6fa3_20 e :=
  met_iff check_e661935c6fa3_20 e
example : tests check_e661935c6fa3_20 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第二十四条（节选）　旧城区改建应当与周边环境相协调，
协调关系核对
-/
def check_e661935c6fa3_24 : Rule := ⟨"旧城区改建", .relation, "与", "周边环境", "相协调"⟩
theorem rule_e661935c6fa3_24 (e : Evidence) :
    review check_e661935c6fa3_24 e = .met ↔ fulfilled check_e661935c6fa3_24 e :=
  met_iff check_e661935c6fa3_24 e
example : tests check_e661935c6fa3_24 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第二十六条（节选）　公路管理养护区、服务区、停车区和互通式立交等区域的绿化设计，应当与周围环境相协调。
协调关系核对
-/
def check_e661935c6fa3_26 : Rule := ⟨"公路管理养护区、服务区、停车区和互通式立交等区域的绿化设计，", .relation, "与", "周围环境", "相协调"⟩
theorem rule_e661935c6fa3_26 (e : Evidence) :
    review check_e661935c6fa3_26 e = .met ↔ fulfilled check_e661935c6fa3_26 e :=
  met_iff check_e661935c6fa3_26 e
example : tests check_e661935c6fa3_26 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《伊春市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143b23c3d6b85
原文节选
第十八条（节选）　市、县（市）、区人民政府应当根据城市绿化建设的需要，投资和鼓励社会资本建设苗圃、花圃、草圃等生产绿地。
遵照依据核对
-/
def check_e84057daca7b_18 : Rule := ⟨"市、县（市）、区人民政府", .source, "根据", "城市绿化建设的需要", "投资和鼓励社会资本建设苗圃、花圃、草圃等生产绿地"⟩
theorem rule_e84057daca7b_18 (e : Evidence) :
    review check_e84057daca7b_18 e = .met ↔ fulfilled check_e84057daca7b_18 e :=
  met_iff check_e84057daca7b_18 e
example : tests check_e84057daca7b_18 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
