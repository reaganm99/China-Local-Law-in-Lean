import Std

/- 《丹东市城乡规划条例》
丹东市人民代表大会常务委员会 · 索引公布日 2022-07-21，施行日 2022-07-21
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东市城乡规划条例»

/- 原文
第二十七条　在城市、镇规划区内的建设项目，应当按建设工程规划许可证要求，履行建设项目放线、验线程序：
（一）建设单位或者个人依法办理施工许可后，委托具有相应测绘资质的单位进行放线；
（二）建设单位或者个人应当在放线后、施工前，向市、县（市）城乡规划主管部门书面申请验线。
城乡规划主管部门应当对符合规划要求的，出具验线合格证明；不符合规划要求的，提出书面整改意见，并由建设单位或者个人整改后重新履行验线程序。
-/

/- 城市、镇规划区建设项目的书面验线申请。以实际先后顺序判断放线后、施工前的书面申请这一程序要件 -/
def lineCheckApplication (settingOut application start : Nat) (written : Bool) : Prop :=
  written = true ∧ settingOut < application ∧ application < start

theorem applicationAtSettingOutFails (settingOut start : Nat) (written : Bool) :
    ¬ lineCheckApplication settingOut settingOut start written := by
  intro h
  exact (Nat.lt_irrefl settingOut) h.2.1

example : lineCheckApplication 1 2 3 true := by
  unfold lineCheckApplication
  decide
example : ¬ lineCheckApplication 1 2 3 false := by
  unfold lineCheckApplication
  decide
example : ¬ lineCheckApplication 1 3 3 true := by
  unfold lineCheckApplication
  decide

/- 原文
第五十九条　本条例所称核发许可期限，不包含听证和专家评审时间。
本条例所称规划区，是指城市、镇和村庄的建成区以及因城乡建设和发展需要，必须实行规划控制的区域。规划区的具体范围由有关人民政府在组织编制的城市总体规划、镇总体规划、乡规划和村庄规划中，根据城乡经济社会发展水平和统筹城乡发展的需要划定。
本条例第五十一条所称建设工程造价，按照有违法建设情形的单体建筑物工程造价确定；工程造价无法确定的，由城乡规划主管部门委托有资质的评估单位进行评估确定。
-/

/- 第一款核发许可期限的计时。按互斥计时段区分普通办理、听证和专家评审，后两类计零 -/
inductive PermitPhase where
  | ordinary | hearing | expertReview

def permitDays : List (PermitPhase × Nat) → Nat
  | [] => 0
  | (.ordinary, days) :: rest => days + permitDays rest
  | (.hearing, _) :: rest => permitDays rest
  | (.expertReview, _) :: rest => permitDays rest

theorem hearingAndExpertReviewDoNotCount (hearingDays reviewDays : Nat)
    (rest : List (PermitPhase × Nat)) :
    permitDays ((.hearing, hearingDays) :: (.expertReview, reviewDays) :: rest) =
      permitDays rest := rfl

example : permitDays [(.ordinary, 4), (.hearing, 2), (.expertReview, 1)] = 4 := by decide
example : permitDays [(.ordinary, 4), (.hearing, 2)] ≠ 6 := by decide

end LocalLaw.«辽宁省».«丹东市».«丹东市城乡规划条例»
