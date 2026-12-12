import Std

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
黑龙江省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127d760381659
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省实施《中华人民共和国公益事业捐赠法》办法»

/- 原文
第十条　受赠人对受赠款物应当登记造册，为捐赠人开具合法有效收据，并填报捐赠款物清单报主管部门备案。\
用于紧急救灾等事项的捐赠，受赠人可以先行接受捐赠，并在事后一个月内补办手续。\
价值10万元人民币以上的捐赠，受赠人应当向主管部门呈报捐赠报告表、捐赠意愿资料或捐赠协议，并根据捐赠人的意愿，由受赠人制定专项的管理办法。 \
-/

/- 大额捐赠。价值十万元人民币以上适用额外呈报和专项管理义务。 -/
def largeDonation (valueYuan : Nat) : Prop :=
  100000 ≤ valueYuan

theorem largeDonation_threshold : largeDonation 100000 := by
  unfold largeDonation
  decide

example : largeDonation 120000 := by unfold largeDonation; decide
example : ¬ largeDonation 99999 := by unfold largeDonation; decide

/- 原文
第十四条　捐赠、受赠双方可以签订协议，约定捐赠物品的仓储、运输等必要费用，如无协议，由受赠人负责。受赠人确有困难的，由当地人民政府帮助解决。\
-/

/- 仓储运输必要费用。没有费用协议时由受赠人负责，受赠人确有困难时由当地人民政府帮助解决。 -/
def localAssistance (hasExpenseAgreement recipientHasDifficulty : Bool) : Prop :=
  hasExpenseAgreement = false ∧ recipientHasDifficulty = true

theorem localAssistance_iff (difficulty : Bool) :
    localAssistance false difficulty ↔ difficulty = true := by
  simp [localAssistance]

example : localAssistance false true := by unfold localAssistance; decide
example : ¬ localAssistance false false := by unfold localAssistance; decide

end LocalLaw.«黑龙江省».«本级».«黑龙江省实施《中华人民共和国公益事业捐赠法》办法»
