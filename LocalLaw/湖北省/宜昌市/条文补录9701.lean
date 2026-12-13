import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第三十九条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构应当将法规草案提前报送省人民代表大会常务委员会有关工作机构征求意见。
应为事项正反记录核对
-/
def check_661ebb005e7d_39 : Rule :=
  ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", .duty, "将法规草案提前报送省人民代表大会常务委员会有关工作机构征求意见"⟩
theorem rule_661ebb005e7d_39 (e : Evidence) :
    (review check_661ebb005e7d_39 e = present check_661ebb005e7d_39.mode ↔ eligible check_661ebb005e7d_39 e ∧
      e.confirms check_661ebb005e7d_39.conduct = .yes ∧ e.refutes check_661ebb005e7d_39.conduct = .no) ∧
    (review check_661ebb005e7d_39 e = absent check_661ebb005e7d_39.mode ↔ eligible check_661ebb005e7d_39 e ∧
      e.confirms check_661ebb005e7d_39.conduct = .no ∧ e.refutes check_661ebb005e7d_39.conduct = .yes) ∧
    (review check_661ebb005e7d_39 e = .conflict ↔ eligible check_661ebb005e7d_39 e ∧
      e.confirms check_661ebb005e7d_39.conduct = .yes ∧ e.refutes check_661ebb005e7d_39.conduct = .yes) :=
  outcomes check_661ebb005e7d_39 e
example : tests check_661ebb005e7d_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第十条（节选）　自然资源和规划部门供应城市建设用地时，应当在规划条件中明确海绵城市建设指标和要求，并将其纳入建设项目用地预审与选址、建设用地规划许可、建设工程规划许可等环节。
应为事项正反记录核对
-/
def check_1c53010df2f2_10 : Rule :=
  ⟨"自然资源和规划部门供应城市建设用地时，", .duty, "在规划条件中明确海绵城市建设指标和要求，并将其纳入建设项目用地预审与选址、建设用地规划许可、建设工程规划许可等环节"⟩
theorem rule_1c53010df2f2_10 (e : Evidence) :
    (review check_1c53010df2f2_10 e = present check_1c53010df2f2_10.mode ↔ eligible check_1c53010df2f2_10 e ∧
      e.confirms check_1c53010df2f2_10.conduct = .yes ∧ e.refutes check_1c53010df2f2_10.conduct = .no) ∧
    (review check_1c53010df2f2_10 e = absent check_1c53010df2f2_10.mode ↔ eligible check_1c53010df2f2_10 e ∧
      e.confirms check_1c53010df2f2_10.conduct = .no ∧ e.refutes check_1c53010df2f2_10.conduct = .yes) ∧
    (review check_1c53010df2f2_10 e = .conflict ↔ eligible check_1c53010df2f2_10 e ∧
      e.confirms check_1c53010df2f2_10.conduct = .yes ∧ e.refutes check_1c53010df2f2_10.conduct = .yes) :=
  outcomes check_1c53010df2f2_10 e
example : tests check_1c53010df2f2_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
