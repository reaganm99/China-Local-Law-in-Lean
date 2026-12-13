import Std

/- 《内蒙古自治区矿产资源管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ab40ae7338
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区矿产资源管理条例»

/- 原文
第十八条　建设项目施工单位在批准的作业区域和建设工期内，因施工需要采挖只能用作普通建筑材料的砂、石、黏土，无需取得采矿权。采挖的砂、石、黏土可以直接用于该建设项目施工，自用后仍有剩余的，应当纳入公共资源交易平台，不得自行处置。
前款所称批准的作业区域，不包括建设项目施工临时用地区域。
-/

/- 工程施工所需且只能作普通建筑材料的砂石黏土。在批准且非临时用地区域、建设工期内因施工所需采挖适用免采矿权规则，自用后的余量进入公共资源交易平台。 -/
def constructionMiningExemption
    (approvedArea temporaryLand withinTerm neededForWork ordinaryMaterialsOnly : Bool) : Bool :=
  approvedArea && !temporaryLand && withinTerm && neededForWork && ordinaryMaterialsOnly

def constructionSurplusToPlatform (exemptionApplies surplusAfterOwnUse : Bool) : Bool :=
  exemptionApplies && surplusAfterOwnUse

theorem temporaryLandExcludesExemption (approved term needed materials : Bool) :
    constructionMiningExemption approved true term needed materials = false := by
  cases approved <;> rfl

example : constructionMiningExemption true false true true true = true := rfl
example : constructionMiningExemption true false false true true = false := rfl
example : constructionSurplusToPlatform true true = true := rfl
example : constructionSurplusToPlatform true false = false := rfl

/- 原文
第三十九条　采矿权人是矿区生态修复的责任人，应当依法履行矿区生态修复义务，并协同实施矿区生态修复与污染防治。采矿权人的生态修复义务不因采矿权消灭而免除。
采矿权转让的，除国家另有规定或者矿业权出让、转让合同另有约定外，由受让人履行矿区生态修复义务。转让人在采矿权转让过程中对矿区生态修复事项弄虚作假的，其生态修复义务不因采矿权转让而免除。
-/

/- 采矿权转让后的矿区生态修复义务。无国家特别规定和相关合同特别约定时由受让人履行，转让人在转让过程中对生态修复事项弄虚作假的义务继续存在。 -/
def transfereeRestoresByDefault (transferred stateException contractException : Bool) : Bool :=
  transferred && !stateException && !contractException

def transferorFraudPreservesDuty (transferred restorationFraud : Bool) : Bool :=
  transferred && restorationFraud

theorem defaultTransferWithFraud :
    transfereeRestoresByDefault true false false = true ∧
      transferorFraudPreservesDuty true true = true :=
  ⟨rfl, rfl⟩

example : transfereeRestoresByDefault true false true = false := rfl
example : transfereeRestoresByDefault true true false = false := rfl
example : transferorFraudPreservesDuty true false = false := rfl
example : transferorFraudPreservesDuty true true = true := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区矿产资源管理条例»
