import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第十六条（节选）　立法项目应当在法规立项、起草、提出法规案以及审议、提请表决等环节开展论证评估，保证立法质量。
应为事项正反记录核对
-/
def check_0e62c40738f6_16 : Rule :=
  ⟨"立法项目", .duty, "在法规立项、起草、提出法规案以及审议、提请表决等环节开展论证评估，保证立法质量"⟩
theorem rule_0e62c40738f6_16 (e : Evidence) :
    (review check_0e62c40738f6_16 e = present check_0e62c40738f6_16.mode ↔ eligible check_0e62c40738f6_16 e ∧
      e.confirms check_0e62c40738f6_16.conduct = .yes ∧ e.refutes check_0e62c40738f6_16.conduct = .no) ∧
    (review check_0e62c40738f6_16 e = absent check_0e62c40738f6_16.mode ↔ eligible check_0e62c40738f6_16 e ∧
      e.confirms check_0e62c40738f6_16.conduct = .no ∧ e.refutes check_0e62c40738f6_16.conduct = .yes) ∧
    (review check_0e62c40738f6_16 e = .conflict ↔ eligible check_0e62c40738f6_16 e ∧
      e.confirms check_0e62c40738f6_16.conduct = .yes ∧ e.refutes check_0e62c40738f6_16.conduct = .yes) :=
  outcomes check_0e62c40738f6_16 e
example : tests check_0e62c40738f6_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第四十七条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构应当将法规草案提前报送省人民代表大会常务委员会工作机构征求意见。
应为事项正反记录核对
-/
def check_0e62c40738f6_47 : Rule :=
  ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", .duty, "将法规草案提前报送省人民代表大会常务委员会工作机构征求意见"⟩
theorem rule_0e62c40738f6_47 (e : Evidence) :
    (review check_0e62c40738f6_47 e = present check_0e62c40738f6_47.mode ↔ eligible check_0e62c40738f6_47 e ∧
      e.confirms check_0e62c40738f6_47.conduct = .yes ∧ e.refutes check_0e62c40738f6_47.conduct = .no) ∧
    (review check_0e62c40738f6_47 e = absent check_0e62c40738f6_47.mode ↔ eligible check_0e62c40738f6_47 e ∧
      e.confirms check_0e62c40738f6_47.conduct = .no ∧ e.refutes check_0e62c40738f6_47.conduct = .yes) ∧
    (review check_0e62c40738f6_47 e = .conflict ↔ eligible check_0e62c40738f6_47 e ∧
      e.confirms check_0e62c40738f6_47.conduct = .yes ∧ e.refutes check_0e62c40738f6_47.conduct = .yes) :=
  outcomes check_0e62c40738f6_47 e
example : tests check_0e62c40738f6_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08aaf63183d4c
原文节选
第五十九条（节选）　法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_0e62c40738f6_59 : Rule :=
  ⟨"法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_0e62c40738f6_59 (e : Evidence) :
    (review check_0e62c40738f6_59 e = present check_0e62c40738f6_59.mode ↔ eligible check_0e62c40738f6_59 e ∧
      e.confirms check_0e62c40738f6_59.conduct = .yes ∧ e.refutes check_0e62c40738f6_59.conduct = .no) ∧
    (review check_0e62c40738f6_59 e = absent check_0e62c40738f6_59.mode ↔ eligible check_0e62c40738f6_59 e ∧
      e.confirms check_0e62c40738f6_59.conduct = .no ∧ e.refutes check_0e62c40738f6_59.conduct = .yes) ∧
    (review check_0e62c40738f6_59 e = .conflict ↔ eligible check_0e62c40738f6_59 e ∧
      e.confirms check_0e62c40738f6_59.conduct = .yes ∧ e.refutes check_0e62c40738f6_59.conduct = .yes) :=
  outcomes check_0e62c40738f6_59 e
example : tests check_0e62c40738f6_59 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第二十三条（节选）　诊疗人员应当具有兽医执业资格。
应为事项正反记录核对
-/
def check_ed78a2cbabdc_23 : Rule :=
  ⟨"诊疗人员", .duty, "具有兽医执业资格"⟩
theorem rule_ed78a2cbabdc_23 (e : Evidence) :
    (review check_ed78a2cbabdc_23 e = present check_ed78a2cbabdc_23.mode ↔ eligible check_ed78a2cbabdc_23 e ∧
      e.confirms check_ed78a2cbabdc_23.conduct = .yes ∧ e.refutes check_ed78a2cbabdc_23.conduct = .no) ∧
    (review check_ed78a2cbabdc_23 e = absent check_ed78a2cbabdc_23.mode ↔ eligible check_ed78a2cbabdc_23 e ∧
      e.confirms check_ed78a2cbabdc_23.conduct = .no ∧ e.refutes check_ed78a2cbabdc_23.conduct = .yes) ∧
    (review check_ed78a2cbabdc_23 e = .conflict ↔ eligible check_ed78a2cbabdc_23 e ∧
      e.confirms check_ed78a2cbabdc_23.conduct = .yes ∧ e.refutes check_ed78a2cbabdc_23.conduct = .yes) :=
  outcomes check_ed78a2cbabdc_23 e
example : tests check_ed78a2cbabdc_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第三十一条（节选）　原有不符合环境保护要求的企业，应当限期退出。
应为事项正反记录核对
-/
def check_2def3514f422_31 : Rule :=
  ⟨"原有不符合环境保护要求的企业，", .duty, "限期退出"⟩
theorem rule_2def3514f422_31 (e : Evidence) :
    (review check_2def3514f422_31 e = present check_2def3514f422_31.mode ↔ eligible check_2def3514f422_31 e ∧
      e.confirms check_2def3514f422_31.conduct = .yes ∧ e.refutes check_2def3514f422_31.conduct = .no) ∧
    (review check_2def3514f422_31 e = absent check_2def3514f422_31.mode ↔ eligible check_2def3514f422_31 e ∧
      e.confirms check_2def3514f422_31.conduct = .no ∧ e.refutes check_2def3514f422_31.conduct = .yes) ∧
    (review check_2def3514f422_31 e = .conflict ↔ eligible check_2def3514f422_31 e ∧
      e.confirms check_2def3514f422_31.conduct = .yes ∧ e.refutes check_2def3514f422_31.conduct = .yes) :=
  outcomes check_2def3514f422_31 e
example : tests check_2def3514f422_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第二十二条（节选）　长港河沿线区、乡镇人民政府以及长港河河岸、闸站等管理或者使用单位，应当在各自责任区范围内负责水面环境卫生管理，及时清理垃圾，打捞水面漂浮物，保持水面清洁。
应为事项正反记录核对
-/
def check_749cfb72197b_22 : Rule :=
  ⟨"长港河沿线区、乡镇人民政府以及长港河河岸、闸站等管理或者使用单位，", .duty, "在各自责任区范围内负责水面环境卫生管理，及时清理垃圾，打捞水面漂浮物，保持水面清洁"⟩
theorem rule_749cfb72197b_22 (e : Evidence) :
    (review check_749cfb72197b_22 e = present check_749cfb72197b_22.mode ↔ eligible check_749cfb72197b_22 e ∧
      e.confirms check_749cfb72197b_22.conduct = .yes ∧ e.refutes check_749cfb72197b_22.conduct = .no) ∧
    (review check_749cfb72197b_22 e = absent check_749cfb72197b_22.mode ↔ eligible check_749cfb72197b_22 e ∧
      e.confirms check_749cfb72197b_22.conduct = .no ∧ e.refutes check_749cfb72197b_22.conduct = .yes) ∧
    (review check_749cfb72197b_22 e = .conflict ↔ eligible check_749cfb72197b_22 e ∧
      e.confirms check_749cfb72197b_22.conduct = .yes ∧ e.refutes check_749cfb72197b_22.conduct = .yes) :=
  outcomes check_749cfb72197b_22 e
example : tests check_749cfb72197b_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
