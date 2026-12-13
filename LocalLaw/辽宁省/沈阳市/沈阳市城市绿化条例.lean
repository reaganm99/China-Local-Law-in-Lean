import Std

/- 《沈阳市城市绿化条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2023-08-06，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市城市绿化条例»

/- 原文
第三十四条　确因抢险救灾需要砍伐、迁移、修剪树木的，抢险单位可以先行处理，但应当在抢险后四十八小时内向市或者区、县（市）城市绿化主管部门通报，并补办有关手续。
-/

/- 抢险单位先行处理后的通报与补办。先行处理确因抢险救灾需要时，通报时限从抢险完成后计算，仍须补办手续。 -/
def meetsEmergencyFollowUp
    (competentAuthorityNotified : Bool) (elapsedHours : Nat) (formalitiesCompleted : Bool) : Bool :=
  decide (elapsedHours ≤ 48) && competentAuthorityNotified && formalitiesCompleted

theorem lateNoticeFailsEmergencyFollowUp (notified formalitiesCompleted : Bool)
    (elapsedHours : Nat) (late : 48 < elapsedHours) :
    meetsEmergencyFollowUp notified elapsedHours formalitiesCompleted = false := by
  have exceedsDeadline : ¬ elapsedHours ≤ 48 := Nat.not_le_of_gt late
  simp [meetsEmergencyFollowUp, exceedsDeadline]

example : meetsEmergencyFollowUp true 48 true = true := rfl
example : meetsEmergencyFollowUp true 48 false = false := rfl
example : meetsEmergencyFollowUp true 49 true = false := rfl

/- 原文
第四十二条　古树名木、古树名木后备资源已经死亡的，应当经市或者区、县（市）城市绿化主管部门确认，查明原因，明确责任并予以注销登记后，方可进行处理。
-/

/- 已死亡古树名木及后备资源的处理。对已死亡且属于本条范围的对象，处理前须由主管部门确认，并查明原因、明确责任、注销登记。 -/
def meetsDeadTreeProcedure (confirmed causeKnown responsibilitySet deregistered : Bool) : Bool :=
  confirmed && causeKnown && responsibilitySet && deregistered

theorem deadTreeProcedureRequiresDeregistration (confirmed causeKnown responsibilitySet : Bool) :
    meetsDeadTreeProcedure confirmed causeKnown responsibilitySet false = false := by
  simp [meetsDeadTreeProcedure]

example : meetsDeadTreeProcedure true true true true = true := rfl
example : meetsDeadTreeProcedure true true true false = false := rfl

end LocalLaw.«辽宁省».«沈阳市».«沈阳市城市绿化条例»


/- 《沈阳市城市绿化条例》
沈阳市人民代表大会常务委员会 · 索引公布日 2023-08-06，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bc37e21ca0d45
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市城市绿化条例».Extra38

/- 原文
第三十八条　百年以上树龄的树木，稀有、珍贵树木，具有历史价值或者重要纪念意义的树木，均属古树名木。
树龄在三百年以上或者特别珍贵稀有，具有重要历史价值和纪念意义，重要科研价值的古树名木，为一级古树名木；其余古树名木，为二级古树名木。
树龄在八十年以上不足一百年的树木或者胸径八十厘米以上的树木为古树名木后备资源。
-/

/- 古树名木及后备资源的年龄等级。百年以上树龄或具有列明特征的属于古树名木，三百年以上或具列明突出价值的属一级；八十年以上未满一百年或胸径达八十厘米的属后备范围 -/
def historicTreeRecognized (years : Nat) (listedValue : Bool) : Bool :=
  decide (100 ≤ years) || listedValue

def historicTreeFirstGrade (years : Nat) (listedValue exceptionalValue : Bool) : Bool :=
  historicTreeRecognized years listedValue && (decide (300 ≤ years) || exceptionalValue)

def historicTreeReserveCriteria (years trunkCm : Nat) : Bool :=
  decide ((80 ≤ years ∧ years < 100) ∨ 80 ≤ trunkCm)

theorem historicTreeAgeLimits :
    historicTreeRecognized 100 false = true ∧ historicTreeRecognized 99 false = false ∧
    historicTreeFirstGrade 300 false false = true ∧ historicTreeFirstGrade 299 false false = false ∧
    historicTreeReserveCriteria 80 79 = true := by decide

example : historicTreeReserveCriteria 79 80 = true := by decide
example : historicTreeReserveCriteria 79 79 = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市城市绿化条例».Extra38
