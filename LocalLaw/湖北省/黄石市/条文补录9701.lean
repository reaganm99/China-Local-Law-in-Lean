import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第四十三条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构应当将法规草案提前报送省人民代表大会常务委员会有关工作机构征求意见。
应为事项正反记录核对
-/
def check_f063caa8ad81_43 : Rule :=
  ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", .duty, "将法规草案提前报送省人民代表大会常务委员会有关工作机构征求意见"⟩
theorem rule_f063caa8ad81_43 (e : Evidence) :
    (review check_f063caa8ad81_43 e = present check_f063caa8ad81_43.mode ↔ eligible check_f063caa8ad81_43 e ∧
      e.confirms check_f063caa8ad81_43.conduct = .yes ∧ e.refutes check_f063caa8ad81_43.conduct = .no) ∧
    (review check_f063caa8ad81_43 e = absent check_f063caa8ad81_43.mode ↔ eligible check_f063caa8ad81_43 e ∧
      e.confirms check_f063caa8ad81_43.conduct = .no ∧ e.refutes check_f063caa8ad81_43.conduct = .yes) ∧
    (review check_f063caa8ad81_43 e = .conflict ↔ eligible check_f063caa8ad81_43 e ∧
      e.confirms check_f063caa8ad81_43.conduct = .yes ∧ e.refutes check_f063caa8ad81_43.conduct = .yes) :=
  outcomes check_f063caa8ad81_43 e
example : tests check_f063caa8ad81_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第五十六条（节选）　法规部分条文被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_f063caa8ad81_56 : Rule :=
  ⟨"法规部分条文被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_f063caa8ad81_56 (e : Evidence) :
    (review check_f063caa8ad81_56 e = present check_f063caa8ad81_56.mode ↔ eligible check_f063caa8ad81_56 e ∧
      e.confirms check_f063caa8ad81_56.conduct = .yes ∧ e.refutes check_f063caa8ad81_56.conduct = .no) ∧
    (review check_f063caa8ad81_56 e = absent check_f063caa8ad81_56.mode ↔ eligible check_f063caa8ad81_56 e ∧
      e.confirms check_f063caa8ad81_56.conduct = .no ∧ e.refutes check_f063caa8ad81_56.conduct = .yes) ∧
    (review check_f063caa8ad81_56 e = .conflict ↔ eligible check_f063caa8ad81_56 e ∧
      e.confirms check_f063caa8ad81_56.conduct = .yes ∧ e.refutes check_f063caa8ad81_56.conduct = .yes) :=
  outcomes check_f063caa8ad81_56 e
example : tests check_f063caa8ad81_56 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黄石市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c63046f7c
原文节选
第十一条（节选）　经批准的商业网点专项规划不得随意变更。
禁止事项正反记录核对
-/
def check_0b16ab7dc0c1_11 : Rule :=
  ⟨"经批准的商业网点专项规划", .ban, "随意变更"⟩
theorem rule_0b16ab7dc0c1_11 (e : Evidence) :
    (review check_0b16ab7dc0c1_11 e = present check_0b16ab7dc0c1_11.mode ↔ eligible check_0b16ab7dc0c1_11 e ∧
      e.confirms check_0b16ab7dc0c1_11.conduct = .yes ∧ e.refutes check_0b16ab7dc0c1_11.conduct = .no) ∧
    (review check_0b16ab7dc0c1_11 e = absent check_0b16ab7dc0c1_11.mode ↔ eligible check_0b16ab7dc0c1_11 e ∧
      e.confirms check_0b16ab7dc0c1_11.conduct = .no ∧ e.refutes check_0b16ab7dc0c1_11.conduct = .yes) ∧
    (review check_0b16ab7dc0c1_11 e = .conflict ↔ eligible check_0b16ab7dc0c1_11 e ∧
      e.confirms check_0b16ab7dc0c1_11.conduct = .yes ∧ e.refutes check_0b16ab7dc0c1_11.conduct = .yes) :=
  outcomes check_0b16ab7dc0c1_11 e
example : tests check_0b16ab7dc0c1_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第十二条（节选）　自然资源和规划部门供应城市建设用地时，应当将雨水年径流总量控制率等管控指标纳入规划条件。
应为事项正反记录核对
-/
def check_1dc2b558c1ff_12 : Rule :=
  ⟨"自然资源和规划部门供应城市建设用地时，", .duty, "将雨水年径流总量控制率等管控指标纳入规划条件"⟩
theorem rule_1dc2b558c1ff_12 (e : Evidence) :
    (review check_1dc2b558c1ff_12 e = present check_1dc2b558c1ff_12.mode ↔ eligible check_1dc2b558c1ff_12 e ∧
      e.confirms check_1dc2b558c1ff_12.conduct = .yes ∧ e.refutes check_1dc2b558c1ff_12.conduct = .no) ∧
    (review check_1dc2b558c1ff_12 e = absent check_1dc2b558c1ff_12.mode ↔ eligible check_1dc2b558c1ff_12 e ∧
      e.confirms check_1dc2b558c1ff_12.conduct = .no ∧ e.refutes check_1dc2b558c1ff_12.conduct = .yes) ∧
    (review check_1dc2b558c1ff_12 e = .conflict ↔ eligible check_1dc2b558c1ff_12 e ∧
      e.confirms check_1dc2b558c1ff_12.conduct = .yes ∧ e.refutes check_1dc2b558c1ff_12.conduct = .yes) :=
  outcomes check_1dc2b558c1ff_12 e
example : tests check_1dc2b558c1ff_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
