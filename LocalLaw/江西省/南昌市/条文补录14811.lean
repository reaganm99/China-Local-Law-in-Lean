import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第三十条（节选）　对未列入会议议程的议案，市人民代表大会专门委员会或者市人民代表大会常务委员会有关工作机构应当根据主席团通过的关于议案处理意见的报告，至迟于市人民代表大会下次会议召开前的3个月办理完毕，答复提案人，并且向市人民代表大会常务委员会和市人民代表大会下次会议作出书面报告。
应为事项正反记录核对
-/
def check_04048ecbfdd0_30 : Rule :=
  ⟨"对未列入会议议程的议案，市人民代表大会专门委员会或者市人民代表大会常务委员会有关工作机构", .duty, "根据主席团通过的关于议案处理意见的报告，至迟于市人民代表大会下次会议召开前的3个月办理完毕，答复提案人，并且向市人民代表大会常务委员会和市人民代表大会下次会议作出书面报告"⟩
theorem rule_04048ecbfdd0_30 (e : Evidence) :
    (review check_04048ecbfdd0_30 e = present check_04048ecbfdd0_30.mode ↔ eligible check_04048ecbfdd0_30 e ∧
      e.confirms check_04048ecbfdd0_30.conduct = .yes ∧ e.refutes check_04048ecbfdd0_30.conduct = .no) ∧
    (review check_04048ecbfdd0_30 e = absent check_04048ecbfdd0_30.mode ↔ eligible check_04048ecbfdd0_30 e ∧
      e.confirms check_04048ecbfdd0_30.conduct = .no ∧ e.refutes check_04048ecbfdd0_30.conduct = .yes) ∧
    (review check_04048ecbfdd0_30 e = .conflict ↔ eligible check_04048ecbfdd0_30 e ∧
      e.confirms check_04048ecbfdd0_30.conduct = .yes ∧ e.refutes check_04048ecbfdd0_30.conduct = .yes) :=
  outcomes check_04048ecbfdd0_30 e
example : tests check_04048ecbfdd0_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第三十五条（节选）　市人民代表大会会议举行的一个月前，市人民政府发展改革、财政部门应当将向市人民代表大会提交的全市国民经济和社会发展计划草案及上年度计划执行情况，市本级财政总预算草案和上年度市本级总预算执行情况的主要内容提交市人民代表大会财政经济委员会进行初步审查。
应为事项正反记录核对
-/
def check_04048ecbfdd0_35 : Rule :=
  ⟨"市人民代表大会会议举行的一个月前，市人民政府发展改革、财政部门", .duty, "将向市人民代表大会提交的全市国民经济和社会发展计划草案及上年度计划执行情况，市本级财政总预算草案和上年度市本级总预算执行情况的主要内容提交市人民代表大会财政经济委员会进行初步审查"⟩
theorem rule_04048ecbfdd0_35 (e : Evidence) :
    (review check_04048ecbfdd0_35 e = present check_04048ecbfdd0_35.mode ↔ eligible check_04048ecbfdd0_35 e ∧
      e.confirms check_04048ecbfdd0_35.conduct = .yes ∧ e.refutes check_04048ecbfdd0_35.conduct = .no) ∧
    (review check_04048ecbfdd0_35 e = absent check_04048ecbfdd0_35.mode ↔ eligible check_04048ecbfdd0_35 e ∧
      e.confirms check_04048ecbfdd0_35.conduct = .no ∧ e.refutes check_04048ecbfdd0_35.conduct = .yes) ∧
    (review check_04048ecbfdd0_35 e = .conflict ↔ eligible check_04048ecbfdd0_35 e ∧
      e.confirms check_04048ecbfdd0_35.conduct = .yes ∧ e.refutes check_04048ecbfdd0_35.conduct = .yes) :=
  outcomes check_04048ecbfdd0_35 e
example : tests check_04048ecbfdd0_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第十五条（节选）　在实行火葬地区死亡的，有关部门和单位应当凭火化证明支付丧葬费、抚恤金、遗属补助费等。
应为事项正反记录核对
-/
def check_0929beb286f5_15 : Rule :=
  ⟨"在实行火葬地区死亡的，有关部门和单位", .duty, "凭火化证明支付丧葬费、抚恤金、遗属补助费等"⟩
theorem rule_0929beb286f5_15 (e : Evidence) :
    (review check_0929beb286f5_15 e = present check_0929beb286f5_15.mode ↔ eligible check_0929beb286f5_15 e ∧
      e.confirms check_0929beb286f5_15.conduct = .yes ∧ e.refutes check_0929beb286f5_15.conduct = .no) ∧
    (review check_0929beb286f5_15 e = absent check_0929beb286f5_15.mode ↔ eligible check_0929beb286f5_15 e ∧
      e.confirms check_0929beb286f5_15.conduct = .no ∧ e.refutes check_0929beb286f5_15.conduct = .yes) ∧
    (review check_0929beb286f5_15 e = .conflict ↔ eligible check_0929beb286f5_15 e ∧
      e.confirms check_0929beb286f5_15.conduct = .yes ∧ e.refutes check_0929beb286f5_15.conduct = .yes) :=
  outcomes check_0929beb286f5_15 e
example : tests check_0929beb286f5_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第九条（节选）　确认见义勇为行为应当做到事实清楚、证明材料充分。
应为事项正反记录核对
-/
def check_9d688e19a9fb_9 : Rule :=
  ⟨"确认见义勇为行为", .duty, "做到事实清楚、证明材料充分"⟩
theorem rule_9d688e19a9fb_9 (e : Evidence) :
    (review check_9d688e19a9fb_9 e = present check_9d688e19a9fb_9.mode ↔ eligible check_9d688e19a9fb_9 e ∧
      e.confirms check_9d688e19a9fb_9.conduct = .yes ∧ e.refutes check_9d688e19a9fb_9.conduct = .no) ∧
    (review check_9d688e19a9fb_9 e = absent check_9d688e19a9fb_9.mode ↔ eligible check_9d688e19a9fb_9 e ∧
      e.confirms check_9d688e19a9fb_9.conduct = .no ∧ e.refutes check_9d688e19a9fb_9.conduct = .yes) ∧
    (review check_9d688e19a9fb_9 e = .conflict ↔ eligible check_9d688e19a9fb_9 e ∧
      e.confirms check_9d688e19a9fb_9.conduct = .yes ∧ e.refutes check_9d688e19a9fb_9.conduct = .yes) :=
  outcomes check_9d688e19a9fb_9 e
example : tests check_9d688e19a9fb_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
