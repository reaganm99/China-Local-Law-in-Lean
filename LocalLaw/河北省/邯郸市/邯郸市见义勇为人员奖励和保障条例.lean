import Std

/- 《邯郸市见义勇为人员奖励和保障条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2023-12-03，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市见义勇为人员奖励和保障条例»

/- 原文
第十七条　本市见义勇为称号包括“见义勇为模范”和“见义勇为先进个人”。
对事迹突出，在本市范围内有重大影响的，由市人民政府授予“见义勇为模范”称号，颁发荣誉证书，给予不低于五万元的奖励。
对事迹比较突出，在所辖范围内有较大影响的，由县级人民政府授予“见义勇为先进个人”称号，颁发荣誉证书，给予不低于一万元的奖励；
“见义勇为模范”和“见义勇为先进个人”，享受同级劳动模范或者先进工作者相应待遇。
-/

/- 市级模范与县级先进个人的奖励下限。市级模范奖金至少五万元，县级先进个人奖金至少一万元 -/
inductive AwardLevel where
  | cityModel
  | countyAdvanced

def awardMinimum : AwardLevel → Nat
  | .cityModel => 50000
  | .countyAdvanced => 10000

def awardAmountComplies (level : AwardLevel) (amount : Nat) : Prop :=
  awardMinimum level ≤ amount

theorem awardAmountsMeetTwoFloors (city county : Nat)
    (hc : awardAmountComplies .cityModel city)
    (ha : awardAmountComplies .countyAdvanced county) :
    50000 ≤ city ∧ 10000 ≤ county :=
  ⟨hc, ha⟩

example : awardAmountComplies .cityModel 50000 ∧
    awardAmountComplies .countyAdvanced 10000 := by
  unfold awardAmountComplies awardMinimum
  decide

example : ¬ awardAmountComplies .cityModel 49999 ∧
    ¬ awardAmountComplies .countyAdvanced 9999 := by
  unfold awardAmountComplies awardMinimum
  decide

/- 原文
第十九条　对荣获县级以上见义勇为称号、嘉奖或者记功的见义勇为人员，由行为发生地县级承担平安建设职能的领导机构或者见义勇为工作协会以派员上门、委托告知、书面通知等方式向其户籍所在地乡镇人民政府和村（居）民委员会通报荣誉及先进事迹。但见义勇为人员及其近亲属要求保密或者确需保密的除外。
承担平安建设职能的领导机构或者见义勇为工作协会应当为荣获县级以上称号的见义勇为人员和因见义勇为死亡或者致残的见义勇为人员建立档案，定期走访慰问，做好分类管理和跟踪服务。对于需要给予救助、补助、心理疏导等保障措施的，应当将困难情况向相关部门反馈，由相关部门根据职责分工依照国家和省、市规定给予保障。
-/

/- 第一款荣誉通报及保密例外。具备县级以上称号、嘉奖或记功之一触发通报，人员或近亲属要求保密以及确需保密分别构成例外 -/
def honorNoticeRequired (countyOrHigherTitle commendation meritRecord
    personRequestsConfidentiality relativeRequestsConfidentiality confidentialityNecessary : Bool) :
    Bool :=
  (countyOrHigherTitle || commendation || meritRecord) &&
    !(personRequestsConfidentiality || relativeRequestsConfidentiality ||
      confidentialityNecessary)

theorem honorTriggersNoticeAbsentConfidentiality (title commendation merit : Bool) :
    honorNoticeRequired title commendation merit false false false =
      (title || commendation || merit) := by
  simp [honorNoticeRequired]

example : honorNoticeRequired false true false false false false = true := by decide
example : honorNoticeRequired true false false false true false = false := by decide
example : honorNoticeRequired true false false false false true = false := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市见义勇为人员奖励和保障条例»
