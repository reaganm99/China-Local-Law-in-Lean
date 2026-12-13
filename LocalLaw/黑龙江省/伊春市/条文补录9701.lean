import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_b49fe23c210b_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_b49fe23c210b_8 (e : Evidence) :
    (review check_b49fe23c210b_8 e = present check_b49fe23c210b_8.mode ↔ eligible check_b49fe23c210b_8 e ∧
      e.confirms check_b49fe23c210b_8.conduct = .yes ∧ e.refutes check_b49fe23c210b_8.conduct = .no) ∧
    (review check_b49fe23c210b_8 e = absent check_b49fe23c210b_8.mode ↔ eligible check_b49fe23c210b_8 e ∧
      e.confirms check_b49fe23c210b_8.conduct = .no ∧ e.refutes check_b49fe23c210b_8.conduct = .yes) ∧
    (review check_b49fe23c210b_8 e = .conflict ↔ eligible check_b49fe23c210b_8 e ∧
      e.confirms check_b49fe23c210b_8.conduct = .yes ∧ e.refutes check_b49fe23c210b_8.conduct = .yes) :=
  outcomes check_b49fe23c210b_8 e
example : tests check_b49fe23c210b_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第六十五条（节选）　法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_b49fe23c210b_65 : Rule :=
  ⟨"法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_b49fe23c210b_65 (e : Evidence) :
    (review check_b49fe23c210b_65 e = present check_b49fe23c210b_65.mode ↔ eligible check_b49fe23c210b_65 e ∧
      e.confirms check_b49fe23c210b_65.conduct = .yes ∧ e.refutes check_b49fe23c210b_65.conduct = .no) ∧
    (review check_b49fe23c210b_65 e = absent check_b49fe23c210b_65.mode ↔ eligible check_b49fe23c210b_65 e ∧
      e.confirms check_b49fe23c210b_65.conduct = .no ∧ e.refutes check_b49fe23c210b_65.conduct = .yes) ∧
    (review check_b49fe23c210b_65 e = .conflict ↔ eligible check_b49fe23c210b_65 e ∧
      e.confirms check_b49fe23c210b_65.conduct = .yes ∧ e.refutes check_b49fe23c210b_65.conduct = .yes) :=
  outcomes check_b49fe23c210b_65 e
example : tests check_b49fe23c210b_65 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第八条（节选）　城乡规划的编制和管理应当使用国家统一坐标系统和高程系统的基础测绘资料。
应为事项正反记录核对
-/
def check_e661935c6fa3_8 : Rule :=
  ⟨"城乡规划的编制和管理", .duty, "使用国家统一坐标系统和高程系统的基础测绘资料"⟩
theorem rule_e661935c6fa3_8 (e : Evidence) :
    (review check_e661935c6fa3_8 e = present check_e661935c6fa3_8.mode ↔ eligible check_e661935c6fa3_8 e ∧
      e.confirms check_e661935c6fa3_8.conduct = .yes ∧ e.refutes check_e661935c6fa3_8.conduct = .no) ∧
    (review check_e661935c6fa3_8 e = absent check_e661935c6fa3_8.mode ↔ eligible check_e661935c6fa3_8 e ∧
      e.confirms check_e661935c6fa3_8.conduct = .no ∧ e.refutes check_e661935c6fa3_8.conduct = .yes) ∧
    (review check_e661935c6fa3_8 e = .conflict ↔ eligible check_e661935c6fa3_8 e ∧
      e.confirms check_e661935c6fa3_8.conduct = .yes ∧ e.refutes check_e661935c6fa3_8.conduct = .yes) :=
  outcomes check_e661935c6fa3_8 e
example : tests check_e661935c6fa3_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《伊春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91cba713703d
原文节选
第二十三条（节选）　在文物保护区、风景名胜区、水源保护区、生态保护区和教育、体育、卫生、文化、交通、水利、园林绿化等用地范围内，不得建设与用地功能无关的建设项目。
禁止事项正反记录核对
-/
def check_e661935c6fa3_23 : Rule :=
  ⟨"在文物保护区、风景名胜区、水源保护区、生态保护区和教育、体育、卫生、文化、交通、水利、园林绿化等用地范围内，", .ban, "建设与用地功能无关的建设项目"⟩
theorem rule_e661935c6fa3_23 (e : Evidence) :
    (review check_e661935c6fa3_23 e = present check_e661935c6fa3_23.mode ↔ eligible check_e661935c6fa3_23 e ∧
      e.confirms check_e661935c6fa3_23.conduct = .yes ∧ e.refutes check_e661935c6fa3_23.conduct = .no) ∧
    (review check_e661935c6fa3_23 e = absent check_e661935c6fa3_23.mode ↔ eligible check_e661935c6fa3_23 e ∧
      e.confirms check_e661935c6fa3_23.conduct = .no ∧ e.refutes check_e661935c6fa3_23.conduct = .yes) ∧
    (review check_e661935c6fa3_23 e = .conflict ↔ eligible check_e661935c6fa3_23 e ∧
      e.confirms check_e661935c6fa3_23.conduct = .yes ∧ e.refutes check_e661935c6fa3_23.conduct = .yes) :=
  outcomes check_e661935c6fa3_23 e
example : tests check_e661935c6fa3_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
