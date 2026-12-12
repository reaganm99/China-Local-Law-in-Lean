import Std

/- 《宁夏回族自治区妇女权益保障条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2019-09-27，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区妇女权益保障条例»

/- 原文
第二十二条　学校在招生、录取时，除国家明确规定的特殊专业外，不得以性别为由拒绝录取女性学生、限制录取比例，或者对女性学生提高录取标准。
-/

/- 学校招生和录取中的性别限制。国家明确规定的特殊专业属于本条限制的例外。其他专业不得因性别拒录女性、限制录取比例或提高录取标准。 -/
def violatesAdmissionsRule (nationallyDesignatedSpecialProgram genderBased refusal
    limitsShare raisesStandard : Bool) : Bool :=
  !nationallyDesignatedSpecialProgram && genderBased && (refusal || limitsShare || raisesStandard)

theorem ordinaryProgramDiscrimination (refusal limitsShare raisesStandard : Bool) :
    violatesAdmissionsRule false true refusal limitsShare raisesStandard =
      (refusal || limitsShare || raisesStandard) := rfl

example : violatesAdmissionsRule false true false true false = true := by decide
example : violatesAdmissionsRule true true false true false = false := by decide
example : violatesAdmissionsRule false false true false false = false := by decide

/- 原文
第三十八条　农村土地承包期内，妇女婚后在新居住地未取得承包地的，发包方不得收回其原承包地；妇女离婚或者丧偶，仍在原居住地生活或者离开原居住地但在新居住地未取得承包地的，发包方不得收回其原承包地。
-/

/- 农村土地承包期内原承包地的保护。婚后在新居住地未取得承包地的，离婚或丧偶后仍在原居住地生活的，或者离开原居住地但在新居住地未取得承包地的，发包方不得收回原承包地。 -/
inductive LandholderStatus where
  | married | divorcedOrWidowed

def barsTakingBackOriginalLand (withinContractTerm : Bool) (status : LandholderStatus)
    (remainsAtOriginalResidence acquiredLandAtNewResidence : Bool) : Bool :=
  withinContractTerm &&
    (match status with
    | .married => !acquiredLandAtNewResidence
    | .divorcedOrWidowed => remainsAtOriginalResidence || !acquiredLandAtNewResidence)

theorem protectsFormerLandAtOriginalResidence (acquired : Bool) :
    barsTakingBackOriginalLand true .divorcedOrWidowed true acquired = true := rfl

example : barsTakingBackOriginalLand true .married false false = true := by decide
example : barsTakingBackOriginalLand true .divorcedOrWidowed false true = false := by decide
example : barsTakingBackOriginalLand false .divorcedOrWidowed true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区妇女权益保障条例»
