import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第六十一条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_a8ecf7dec67f_61 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_a8ecf7dec67f_61 (e : Evidence) :
    (review check_a8ecf7dec67f_61 e = present check_a8ecf7dec67f_61.mode ↔ eligible check_a8ecf7dec67f_61 e ∧
      e.confirms check_a8ecf7dec67f_61.conduct = .yes ∧ e.refutes check_a8ecf7dec67f_61.conduct = .no) ∧
    (review check_a8ecf7dec67f_61 e = absent check_a8ecf7dec67f_61.mode ↔ eligible check_a8ecf7dec67f_61 e ∧
      e.confirms check_a8ecf7dec67f_61.conduct = .no ∧ e.refutes check_a8ecf7dec67f_61.conduct = .yes) ∧
    (review check_a8ecf7dec67f_61 e = .conflict ↔ eligible check_a8ecf7dec67f_61 e ∧
      e.confirms check_a8ecf7dec67f_61.conduct = .yes ∧ e.refutes check_a8ecf7dec67f_61.conduct = .yes) :=
  outcomes check_a8ecf7dec67f_61 e
example : tests check_a8ecf7dec67f_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第三条（节选）　城市市容和环境卫生管理工作应当以铸牢中华民族共同体意识为工作主线，实行统一领导、分级管理、部门配合、公众参与、社会监督相结合的原则。
应为事项正反记录核对
-/
def check_a49dbf7bc2f6_3 : Rule :=
  ⟨"城市市容和环境卫生管理工作", .duty, "以铸牢中华民族共同体意识为工作主线，实行统一领导、分级管理、部门配合、公众参与、社会监督相结合的原则"⟩
theorem rule_a49dbf7bc2f6_3 (e : Evidence) :
    (review check_a49dbf7bc2f6_3 e = present check_a49dbf7bc2f6_3.mode ↔ eligible check_a49dbf7bc2f6_3 e ∧
      e.confirms check_a49dbf7bc2f6_3.conduct = .yes ∧ e.refutes check_a49dbf7bc2f6_3.conduct = .no) ∧
    (review check_a49dbf7bc2f6_3 e = absent check_a49dbf7bc2f6_3.mode ↔ eligible check_a49dbf7bc2f6_3 e ∧
      e.confirms check_a49dbf7bc2f6_3.conduct = .no ∧ e.refutes check_a49dbf7bc2f6_3.conduct = .yes) ∧
    (review check_a49dbf7bc2f6_3 e = .conflict ↔ eligible check_a49dbf7bc2f6_3 e ∧
      e.confirms check_a49dbf7bc2f6_3.conduct = .yes ∧ e.refutes check_a49dbf7bc2f6_3.conduct = .yes) :=
  outcomes check_a49dbf7bc2f6_3 e
example : tests check_a49dbf7bc2f6_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《通辽市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbcc5c4944d3
原文节选
第二十一条（节选）　经营者应当按照规定的时间和位置经营。
应为事项正反记录核对
-/
def check_a49dbf7bc2f6_21 : Rule :=
  ⟨"经营者", .duty, "按照规定的时间和位置经营"⟩
theorem rule_a49dbf7bc2f6_21 (e : Evidence) :
    (review check_a49dbf7bc2f6_21 e = present check_a49dbf7bc2f6_21.mode ↔ eligible check_a49dbf7bc2f6_21 e ∧
      e.confirms check_a49dbf7bc2f6_21.conduct = .yes ∧ e.refutes check_a49dbf7bc2f6_21.conduct = .no) ∧
    (review check_a49dbf7bc2f6_21 e = absent check_a49dbf7bc2f6_21.mode ↔ eligible check_a49dbf7bc2f6_21 e ∧
      e.confirms check_a49dbf7bc2f6_21.conduct = .no ∧ e.refutes check_a49dbf7bc2f6_21.conduct = .yes) ∧
    (review check_a49dbf7bc2f6_21 e = .conflict ↔ eligible check_a49dbf7bc2f6_21 e ∧
      e.confirms check_a49dbf7bc2f6_21.conduct = .yes ∧ e.refutes check_a49dbf7bc2f6_21.conduct = .yes) :=
  outcomes check_a49dbf7bc2f6_21 e
example : tests check_a49dbf7bc2f6_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《通辽市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d1f8b818c3
原文节选
第四条（节选）　热线工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持以人民为中心，遵循党委领导、政府负责、部门协同、社会参与、高效快捷、便民利企的原则，实行统一受理、分级负责、属地管理、接诉即办、科学考核的工作机制。
应为事项正反记录核对
-/
def check_fab52d7cb7af_4 : Rule :=
  ⟨"热线工作", .duty, "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持以人民为中心，遵循党委领导、政府负责、部门协同、社会参与、高效快捷、便民利企的原则，实行统一受理、分级负责、属地管理、接诉即办、科学考核的工作机制"⟩
theorem rule_fab52d7cb7af_4 (e : Evidence) :
    (review check_fab52d7cb7af_4 e = present check_fab52d7cb7af_4.mode ↔ eligible check_fab52d7cb7af_4 e ∧
      e.confirms check_fab52d7cb7af_4.conduct = .yes ∧ e.refutes check_fab52d7cb7af_4.conduct = .no) ∧
    (review check_fab52d7cb7af_4 e = absent check_fab52d7cb7af_4.mode ↔ eligible check_fab52d7cb7af_4 e ∧
      e.confirms check_fab52d7cb7af_4.conduct = .no ∧ e.refutes check_fab52d7cb7af_4.conduct = .yes) ∧
    (review check_fab52d7cb7af_4 e = .conflict ↔ eligible check_fab52d7cb7af_4 e ∧
      e.confirms check_fab52d7cb7af_4.conduct = .yes ∧ e.refutes check_fab52d7cb7af_4.conduct = .yes) :=
  outcomes check_fab52d7cb7af_4 e
example : tests check_fab52d7cb7af_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《通辽市沙化土地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05702cc15382d
原文节选
第十三条（节选）　在对防风固沙林网、林带进行抚育更新性质的采伐之前，应当在其附近预先形成接替林网和林带。
应为事项正反记录核对
-/
def check_9fc27101db85_13 : Rule :=
  ⟨"在对防风固沙林网、林带进行抚育更新性质的采伐之前，", .duty, "在其附近预先形成接替林网和林带"⟩
theorem rule_9fc27101db85_13 (e : Evidence) :
    (review check_9fc27101db85_13 e = present check_9fc27101db85_13.mode ↔ eligible check_9fc27101db85_13 e ∧
      e.confirms check_9fc27101db85_13.conduct = .yes ∧ e.refutes check_9fc27101db85_13.conduct = .no) ∧
    (review check_9fc27101db85_13 e = absent check_9fc27101db85_13.mode ↔ eligible check_9fc27101db85_13 e ∧
      e.confirms check_9fc27101db85_13.conduct = .no ∧ e.refutes check_9fc27101db85_13.conduct = .yes) ∧
    (review check_9fc27101db85_13 e = .conflict ↔ eligible check_9fc27101db85_13 e ∧
      e.confirms check_9fc27101db85_13.conduct = .yes ∧ e.refutes check_9fc27101db85_13.conduct = .yes) :=
  outcomes check_9fc27101db85_13 e
example : tests check_9fc27101db85_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《通辽市蒙医正骨保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966190811c4975
原文节选
第四条（节选）　蒙医正骨保护应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，注重真实性、整体性和传承性，坚持保护与发展、传承与创新相结合，坚持政府主导、部门负责和社会参与原则。
应为事项正反记录核对
-/
def check_79a6c54cd685_4 : Rule :=
  ⟨"蒙医正骨保护", .duty, "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，注重真实性、整体性和传承性，坚持保护与发展、传承与创新相结合，坚持政府主导、部门负责和社会参与原则"⟩
theorem rule_79a6c54cd685_4 (e : Evidence) :
    (review check_79a6c54cd685_4 e = present check_79a6c54cd685_4.mode ↔ eligible check_79a6c54cd685_4 e ∧
      e.confirms check_79a6c54cd685_4.conduct = .yes ∧ e.refutes check_79a6c54cd685_4.conduct = .no) ∧
    (review check_79a6c54cd685_4 e = absent check_79a6c54cd685_4.mode ↔ eligible check_79a6c54cd685_4 e ∧
      e.confirms check_79a6c54cd685_4.conduct = .no ∧ e.refutes check_79a6c54cd685_4.conduct = .yes) ∧
    (review check_79a6c54cd685_4 e = .conflict ↔ eligible check_79a6c54cd685_4 e ∧
      e.confirms check_79a6c54cd685_4.conduct = .yes ∧ e.refutes check_79a6c54cd685_4.conduct = .yes) :=
  outcomes check_79a6c54cd685_4 e
example : tests check_79a6c54cd685_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
