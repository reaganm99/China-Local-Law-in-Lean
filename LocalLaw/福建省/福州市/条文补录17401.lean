import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《福州市保护城市中学小学幼儿园建设用地若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859c6041927
原文节选
第十四条（节选）　违反本规定，未按规划要求配套建设中学、小学、幼儿园或者擅自改变使用性质的，由市城乡规划主管部门责令其限期改正，逾期不改正的,处以配套建设中学、小学、幼儿园的投资额百分之十至二十的罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_1979440c2432_14 : Rule :=
  ⟨"违反本规定，未按规划要求配套建设中学、小学、幼儿园或者擅自改变使用性质的", "由市城乡规划主管部门责令其限期改正，逾期不改正的,处以配套建设中学、小学、幼儿园的投资额百分之十至二十的罚款", .assignment⟩
theorem rule_1979440c2432_14 (e : Evidence) :
    applyRule check_1979440c2432_14 e = result check_1979440c2432_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1979440c2432_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1979440c2432_14.response = .yes :=
  triggered_iff check_1979440c2432_14 e
example : tests check_1979440c2432_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08b606b01c7b
原文节选
第三十三条（节选）　具有利用价值的，由市、区人民政府指定的单位负责回收利用。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_25f57fdafde8_33 : Rule :=
  ⟨"具有利用价值的", "由市、区人民政府指定的单位负责回收利用", .assignment⟩
theorem rule_25f57fdafde8_33 (e : Evidence) :
    applyRule check_25f57fdafde8_33 e = result check_25f57fdafde8_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25f57fdafde8_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25f57fdafde8_33.response = .yes :=
  triggered_iff check_25f57fdafde8_33 e
example : tests check_25f57fdafde8_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第十八条（节选）　在防洪岸线管理和保护范围内倾倒垃圾、渣土，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动的，依照《中华人民共和国防洪法》第五十六条规定处罚。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_934be0f954a0_18 : Rule :=
  ⟨"在防洪岸线管理和保护范围内倾倒垃圾、渣土，从事影响河势稳定、危害河岸堤防安全和其他妨碍河道行洪的活动的", "依照《中华人民共和国防洪法》第五十六条规定处罚", .referral⟩
theorem rule_934be0f954a0_18 (e : Evidence) :
    applyRule check_934be0f954a0_18 e = result check_934be0f954a0_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_934be0f954a0_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_934be0f954a0_18.response = .yes :=
  triggered_iff check_934be0f954a0_18 e
example : tests check_934be0f954a0_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863fd8b22f6
原文节选
第二十一条（节选）　参加政府部门组团出国(境)进行商务活动的，由外事部门依法办理审批手续；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_25865606be1a_21 : Rule :=
  ⟨"参加政府部门组团出国(境)进行商务活动的", "由外事部门依法办理审批手续", .assignment⟩
theorem rule_25865606be1a_21 (e : Evidence) :
    applyRule check_25865606be1a_21 e = result check_25865606be1a_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25865606be1a_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25865606be1a_21.response = .yes :=
  triggered_iff check_25865606be1a_21 e
example : tests check_25865606be1a_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
