import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《西安市保护消费者合法权益条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017859659a677c5f
原文节选
第三十九条（节选）　违反本条例第十七条规定，柜台的承租者在经营中给消费者造成损害的，应当向消费者赔偿，柜台租赁期满后，消费者也可以向柜台的出租者要求赔偿。
同版引条前件
-/
def check_7193f0a2cdcc_39 : Rule :=
  ⟨⟨"7193f0a2cdcc", 17, 0, 0⟩, "柜台的承租者在经营中给消费者造成损害的，应当向消费者赔偿，柜台租赁期满后，消费者也可以向柜台的出租者要求赔偿"⟩
theorem rule_7193f0a2cdcc_39 (e : Evidence) :
    review check_7193f0a2cdcc_39 e = .triggerMatched ↔
      e.basis = check_7193f0a2cdcc_39.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7193f0a2cdcc_39.remainder = .yes :=
  trigger_iff check_7193f0a2cdcc_39 e
example : tests check_7193f0a2cdcc_39 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第六十四条（节选）　违反本条例第四十二条规定，对无票、持无效车票或者持虚假乘车证件乘车的，城市轨道交通经营单位可以按照全程票价补收票款，并可以处全程票价五倍以下罚款。
同版引条前件
-/
def check_8b2372de0ece_64 : Rule :=
  ⟨⟨"8b2372de0ece", 42, 0, 0⟩, "对无票、持无效车票或者持虚假乘车证件乘车的，城市轨道交通经营单位可以按照全程票价补收票款，并可以处全程票价五倍以下罚款"⟩
theorem rule_8b2372de0ece_64 (e : Evidence) :
    review check_8b2372de0ece_64 e = .triggerMatched ↔
      e.basis = check_8b2372de0ece_64.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8b2372de0ece_64.remainder = .yes :=
  trigger_iff check_8b2372de0ece_64 e
example : tests check_8b2372de0ece_64 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第十九条（节选）　违反本条例第十四条第二款规定，水泥生产企业虚报散装水泥发放量的，由建设行政管理部门按照虚报量每吨四元处以罚款。
同版引款前件
-/
def check_dda4074896c1_19 : Rule :=
  ⟨⟨"dda4074896c1", 14, 2, 0⟩, "水泥生产企业虚报散装水泥发放量的，由建设行政管理部门按照虚报量每吨四元处以罚款"⟩
theorem rule_dda4074896c1_19 (e : Evidence) :
    review check_dda4074896c1_19 e = .triggerMatched ↔
      e.basis = check_dda4074896c1_19.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_dda4074896c1_19.remainder = .yes :=
  trigger_iff check_dda4074896c1_19 e
example : tests check_dda4074896c1_19 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第五十八条（节选）　违反本条例第十六条规定，新建、改建、扩建的公共建筑、商业街区、居民住宅区、大中型建筑等建设项目，未按照规划要求配建、增建停车场的，经资源规划主管部门认定，由城市管理部门对其依法查处。
同版引条前件
-/
def check_e298ba20766e_58 : Rule :=
  ⟨⟨"e298ba20766e", 16, 0, 0⟩, "新建、改建、扩建的公共建筑、商业街区、居民住宅区、大中型建筑等建设项目，未按照规划要求配建、增建停车场的，经资源规划主管部门认定，由城市管理部门对其依法查处"⟩
theorem rule_e298ba20766e_58 (e : Evidence) :
    review check_e298ba20766e_58 e = .triggerMatched ↔
      e.basis = check_e298ba20766e_58.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e298ba20766e_58.remainder = .yes :=
  trigger_iff check_e298ba20766e_58 e
example : tests check_e298ba20766e_58 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第五十四条（节选）　违反本条例第四十条规定，非道路移动机械所有人或者使用人未按照规定加装、更换污染控制装置的，由生态环境等主管部门按照职责责令改正，处五千元罚款。
同版引条前件
-/
def check_ae33cec9d551_54 : Rule :=
  ⟨⟨"ae33cec9d551", 40, 0, 0⟩, "非道路移动机械所有人或者使用人未按照规定加装、更换污染控制装置的，由生态环境等主管部门按照职责责令改正，处五千元罚款"⟩
theorem rule_ae33cec9d551_54 (e : Evidence) :
    review check_ae33cec9d551_54 e = .triggerMatched ↔
      e.basis = check_ae33cec9d551_54.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ae33cec9d551_54.remainder = .yes :=
  trigger_iff check_ae33cec9d551_54 e
example : tests check_ae33cec9d551_54 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第二十一条（节选）　违反本条例第十四条规定，未经批准或者采取不正当手段占用蔬菜基地的，由资源规划主管部门依照土地管理法律法规的规定处罚。
同版引条前件
-/
def check_3b62a3db8c7f_21 : Rule :=
  ⟨⟨"3b62a3db8c7f", 14, 0, 0⟩, "未经批准或者采取不正当手段占用蔬菜基地的，由资源规划主管部门依照土地管理法律法规的规定处罚"⟩
theorem rule_3b62a3db8c7f_21 (e : Evidence) :
    review check_3b62a3db8c7f_21 e = .triggerMatched ↔
      e.basis = check_3b62a3db8c7f_21.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3b62a3db8c7f_21.remainder = .yes :=
  trigger_iff check_3b62a3db8c7f_21 e
example : tests check_3b62a3db8c7f_21 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第五十九条（节选）　违反本条例第三十四条规定，未按要求使用教练车的，处二百元罚款。
同版引条前件
-/
def check_7a974c3dd5b4_59 : Rule :=
  ⟨⟨"7a974c3dd5b4", 34, 0, 0⟩, "未按要求使用教练车的，处二百元罚款"⟩
theorem rule_7a974c3dd5b4_59 (e : Evidence) :
    review check_7a974c3dd5b4_59 e = .triggerMatched ↔
      e.basis = check_7a974c3dd5b4_59.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7a974c3dd5b4_59.remainder = .yes :=
  trigger_iff check_7a974c3dd5b4_59 e
example : tests check_7a974c3dd5b4_59 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
