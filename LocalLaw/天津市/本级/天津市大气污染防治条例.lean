import Std

/- 《天津市大气污染防治条例》
天津市人民代表大会常务委员会 · 索引公布日 2020-09-25，施行日 2020-09-25
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
-/

namespace LocalLaw.«天津市».«本级».«天津市大气污染防治条例»

/- 原文
第二十一条　向大气排放污染物的单位，应当履行下列义务：
（一）按照规定对本单位排污情况自行监测，不具备监测能力的，应当委托环境监测机构或者有资质的社会检测机构进行监测。
（二）建立监测数据档案，原始监测记录应当至少保存三年。
（三）按照规定设置和使用监测点位和采样平台。
（四）配合生态环境主管部门开展监督性监测。
（五）按规定向社会公开监测数据等。
-/

/- 第二项原始监测记录保存。向大气排放污染物的单位原始监测记录至少保存三年 -/
def meetsOriginalRecordRetention (yearsRetained : Nat) : Prop :=
  3 ≤ yearsRetained

theorem retentionBelowThreeYearsFails (yearsRetained : Nat)
    (short : yearsRetained < 3) : ¬meetsOriginalRecordRetention yearsRetained :=
  Nat.not_le_of_gt short

example : meetsOriginalRecordRetention 3 := by unfold meetsOriginalRecordRetention; decide
example : ¬meetsOriginalRecordRetention 2 := by unfold meetsOriginalRecordRetention; decide

/- 原文
第三十四条　高污染燃料禁燃区内已建的燃煤电厂和企业事业单位及其他生产经营者使用高污染燃料的锅炉、窑炉，应当按照市或者区人民政府规定的期限改用天然气等清洁能源、并网或者拆除，国家另有规定的除外。
-/

/- 高污染燃料禁燃区内改造义务。禁燃区内已建的燃煤电厂或者条文所列用高污染燃料锅炉、窑炉，在无国家另行规定时，须在市或区政府规定期限内改用清洁能源、并网或者拆除 -/
def conversionRequired (inFuelBanZone existingCoalPlant
    listedOperatorHighPollutionBoilerOrKiln nationalException : Bool) : Bool :=
  inFuelBanZone && (existingCoalPlant || listedOperatorHighPollutionBoilerOrKiln)
    && !nationalException

def conversionCompleted (byGovernmentDeadline switchedToCleanEnergy
    connectedToGrid dismantled : Bool) : Bool :=
  byGovernmentDeadline && (switchedToCleanEnergy || connectedToGrid || dismantled)

theorem nationalExceptionDisablesGeneralConversionDuty (inZone plant equipment : Bool) :
    conversionRequired inZone plant equipment true = false := by
  simp [conversionRequired]

example : conversionRequired true false true false = true := by decide
example : conversionRequired true true false true = false := by decide
example : conversionCompleted true false true false = true := by decide
example : conversionCompleted false true false false = false := by decide

/- 原文
第八十九条　违反本条例规定，造成一般或者较大大气污染事故的，由生态环境主管部门按照污染事故造成的直接损失的一倍以上三倍以下处以罚款；造成重大或者特大大气污染事故的，由生态环境主管部门按照污染事故造成的直接损失的三倍以上五倍以下处以罚款。对直接负责的主管人员和其他直接责任人员可以处上一年度从本企业事业单位取得收入百分之五十以下的罚款。
-/

/- 违法造成大气污染事故的事故罚款。一般或较大事故按直接损失一倍至三倍，重大或特大事故按三倍至五倍，由生态环境主管部门处以罚款 -/
inductive AccidentLevel where
  | ordinary | relativelyLarge | major | exceptionallyMajor

def accidentFineWithinRange (level : AccidentLevel) (directLoss fine : Nat) : Prop :=
  match level with
  | .ordinary | .relativelyLarge => directLoss ≤ fine ∧ fine ≤ 3 * directLoss
  | .major | .exceptionallyMajor => 3 * directLoss ≤ fine ∧ fine ≤ 5 * directLoss

theorem majorAccidentFineHasThreefoldMinimum (level : AccidentLevel) (directLoss fine : Nat)
    (severe : level = .major ∨ level = .exceptionallyMajor)
    (withinRange : accidentFineWithinRange level directLoss fine) : 3 * directLoss ≤ fine := by
  rcases severe with rfl | rfl
  · exact withinRange.1
  · exact withinRange.1

example : accidentFineWithinRange .relativelyLarge 100 300 := by unfold accidentFineWithinRange; decide
example : ¬accidentFineWithinRange .ordinary 100 301 := by unfold accidentFineWithinRange; decide
example : accidentFineWithinRange .exceptionallyMajor 100 500 := by unfold accidentFineWithinRange; decide
example : ¬accidentFineWithinRange .major 100 299 := by unfold accidentFineWithinRange; decide

end LocalLaw.«天津市».«本级».«天津市大气污染防治条例»
