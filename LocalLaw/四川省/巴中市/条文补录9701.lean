import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第六条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_a86a5b2b49ea_6 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_a86a5b2b49ea_6 (e : Evidence) :
    (review check_a86a5b2b49ea_6 e = present check_a86a5b2b49ea_6.mode ↔ eligible check_a86a5b2b49ea_6 e ∧
      e.confirms check_a86a5b2b49ea_6.conduct = .yes ∧ e.refutes check_a86a5b2b49ea_6.conduct = .no) ∧
    (review check_a86a5b2b49ea_6 e = absent check_a86a5b2b49ea_6.mode ↔ eligible check_a86a5b2b49ea_6 e ∧
      e.confirms check_a86a5b2b49ea_6.conduct = .no ∧ e.refutes check_a86a5b2b49ea_6.conduct = .yes) ∧
    (review check_a86a5b2b49ea_6 e = .conflict ↔ eligible check_a86a5b2b49ea_6 e ∧
      e.confirms check_a86a5b2b49ea_6.conduct = .yes ∧ e.refutes check_a86a5b2b49ea_6.conduct = .yes) :=
  outcomes check_a86a5b2b49ea_6 e
example : tests check_a86a5b2b49ea_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第十四条（节选）　城市、县城、乡镇、工业集聚区污水集中处理设施建设单位应当依据法律法规、污水处理规划以及其他要求，对污水集中处理建设项目进行可行性论证，组织编制排污口设置论证和环境影响评价等文件，并按照规定报送有关部门批准或者备案。
应为事项正反记录核对
-/
def check_fde7b61664bb_14 : Rule :=
  ⟨"城市、县城、乡镇、工业集聚区污水集中处理设施建设单位", .duty, "依据法律法规、污水处理规划以及其他要求，对污水集中处理建设项目进行可行性论证，组织编制排污口设置论证和环境影响评价等文件，并按照规定报送有关部门批准或者备案"⟩
theorem rule_fde7b61664bb_14 (e : Evidence) :
    (review check_fde7b61664bb_14 e = present check_fde7b61664bb_14.mode ↔ eligible check_fde7b61664bb_14 e ∧
      e.confirms check_fde7b61664bb_14.conduct = .yes ∧ e.refutes check_fde7b61664bb_14.conduct = .no) ∧
    (review check_fde7b61664bb_14 e = absent check_fde7b61664bb_14.mode ↔ eligible check_fde7b61664bb_14 e ∧
      e.confirms check_fde7b61664bb_14.conduct = .no ∧ e.refutes check_fde7b61664bb_14.conduct = .yes) ∧
    (review check_fde7b61664bb_14 e = .conflict ↔ eligible check_fde7b61664bb_14 e ∧
      e.confirms check_fde7b61664bb_14.conduct = .yes ∧ e.refutes check_fde7b61664bb_14.conduct = .yes) :=
  outcomes check_fde7b61664bb_14 e
example : tests check_fde7b61664bb_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第六十条（节选）　本条例规定市、县级人民政府制定有关事项具体办法的，应当自本条例实施之日起六个月内制定并组织实施。
应为事项正反记录核对
-/
def check_489506208185_60 : Rule :=
  ⟨"本条例规定市、县级人民政府制定有关事项具体办法的，", .duty, "自本条例实施之日起六个月内制定并组织实施"⟩
theorem rule_489506208185_60 (e : Evidence) :
    (review check_489506208185_60 e = present check_489506208185_60.mode ↔ eligible check_489506208185_60 e ∧
      e.confirms check_489506208185_60.conduct = .yes ∧ e.refutes check_489506208185_60.conduct = .no) ∧
    (review check_489506208185_60 e = absent check_489506208185_60.mode ↔ eligible check_489506208185_60 e ∧
      e.confirms check_489506208185_60.conduct = .no ∧ e.refutes check_489506208185_60.conduct = .yes) ∧
    (review check_489506208185_60 e = .conflict ↔ eligible check_489506208185_60 e ∧
      e.confirms check_489506208185_60.conduct = .yes ∧ e.refutes check_489506208185_60.conduct = .yes) :=
  outcomes check_489506208185_60 e
example : tests check_489506208185_60 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
