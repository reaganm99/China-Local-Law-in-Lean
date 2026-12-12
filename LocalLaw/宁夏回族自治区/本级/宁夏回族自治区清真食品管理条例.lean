import Std

/- 《宁夏回族自治区清真食品管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2021-03-26，施行日 2021-03-26
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c901403e7cb0
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区清真食品管理条例»

/- 原文
第六条　各级人民政府应当加强有关法律、法规和民族政策的宣传、教育，积极引导各民族群众相互尊重、相互包容。
任何单位和个人，应当尊重回族等少数民族的清真饮食习惯。
对于违反本条例的行为，任何单位和个人都有权向有关主管部门举报。
-/

/- 第三款。任何单位或者个人均可就违反本条例的行为向有关主管部门举报。 -/
inductive Article6Reporter where
  | organization
  | individual

def article6ReportAllowed (_ : Article6Reporter) (violation competentRecipient : Bool) : Bool :=
  violation && competentRecipient

theorem article6_report_right (reporter : Article6Reporter) :
    article6ReportAllowed reporter true true = true := by
  rfl

example : article6ReportAllowed .organization true true = true := by decide
example : article6ReportAllowed .individual true false = false := by decide

/- 原文
第四十五条　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼；当事人逾期不申请复议，不提起诉讼，又不履行行政处罚决定的，由作出行政处罚决定的部门依照《中华人民共和国行政处罚法》的规定执行。
-/

/- 全条。当事人不服行政处罚决定可依法申请复议或提起诉讼。逾期未申请复议、未提起诉讼且未履行决定时，由作出决定的部门依法执行。 -/
def article45ReviewOrSuitAvailable (disagrees : Bool) : Bool := disagrees

def article45DepartmentEnforces (deadlinePassed reviewFiled suitFiled performed : Bool) : Bool :=
  deadlinePassed && !reviewFiled && !suitFiled && !performed

theorem article45_enforcement_conditions :
    article45DepartmentEnforces true false false false = true := by
  decide

example : article45DepartmentEnforces true true false false = false := by decide
example : article45DepartmentEnforces true false true false = false := by decide
example : article45DepartmentEnforces true false false true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区清真食品管理条例»
