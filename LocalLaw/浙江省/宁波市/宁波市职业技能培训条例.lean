import Std

/- 《宁波市职业技能培训条例》
宁波市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市职业技能培训条例»

/- 原文
第十七条　市人力社保部门应当会同有关部门，围绕先进制造业、现代服务业、现代农业等领域，聚焦本区域重点产业、新兴产业、与民生密切相关服务业等，组织开展技能人才需求预测，定期发布职业技能培训需求指导目录和紧缺职业（工种）目录，引导企业、职业学校、职业技能培训机构、行业组织等开展针对性培训，推动技能人才队伍建设与产业转型升级深度融合。
有条件的区（县、市）可以根据本地实际，在前款规定的目录外发布本地紧缺职业（工种）补充目录。
-/

/- 第二款地方紧缺职业补充目录。有条件的区县市可以依据本地实际，在市级目录外发布本地紧缺职业补充目录 -/
def supplementAllowed (hasCapacity reflectsLocalNeeds listedByCity : Bool) : Prop :=
  hasCapacity = true ∧ reflectsLocalNeeds = true ∧ listedByCity = false

theorem listedOccupationBlocksSupplement (capacity localNeeds : Bool) :
    ¬ supplementAllowed capacity localNeeds true := by
  intro h
  cases h.2.2

example : supplementAllowed true true false := by
  unfold supplementAllowed
  decide
example : ¬ supplementAllowed true false false := by
  unfold supplementAllowed
  decide

/- 原文
第三十五条　职业学校开展面向社会的职业技能培训，所取得的收入可以按照一定比例作为办学经费自主安排使用；公办职业学校所取得的收入按照一定比例提取，可以用于支付本校教师和其他培训教师的劳动报酬，也可以作为绩效工资来源，符合国家规定的可以不受绩效工资总量限制。
-/

/- 公办职业学校绩效工资总量例外。公办职业学校按一定比例提取的社会职业技能培训收入用作绩效工资来源且符合国家规定时，可以不受绩效工资总量限制 -/
inductive TrainingReceiptUse where
  | teacherPay | performancePay

def bonusCapException (publicSchool qualifyingWithdrawal meetsNationalRules : Bool)
    (use : TrainingReceiptUse) : Prop :=
  publicSchool = true ∧ qualifyingWithdrawal = true ∧ meetsNationalRules = true ∧
    use = .performancePay

theorem teacherPayDoesNotTriggerBonusException (publicSchool withdrawal nationalRules : Bool) :
    ¬ bonusCapException publicSchool withdrawal nationalRules .teacherPay := by
  intro h
  cases h.2.2.2

example : bonusCapException true true true .performancePay :=
  ⟨rfl, rfl, rfl, rfl⟩
example : ¬ bonusCapException true true false .performancePay := by
  intro h
  cases h.2.2.1

end LocalLaw.«浙江省».«宁波市».«宁波市职业技能培训条例»
