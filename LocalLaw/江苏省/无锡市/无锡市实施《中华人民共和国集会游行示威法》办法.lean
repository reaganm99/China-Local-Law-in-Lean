import Std

/- 《无锡市实施《中华人民共和国集会游行示威法》办法》
无锡市人民代表大会常务委员会 · 索引公布日 2004-06-23
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c41cb00502
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市实施《中华人民共和国集会游行示威法》办法»

/- 原文
第四条　本市集会、游行、示威的主管机关是市和区、县（市）公安机关。
在区、县（市）范围内举行集会、游行、示威，由举行地的城市公安分局和县（市）公安局主管；游行、示威路线和集会地点跨两个以上区、县（市）的，由市公安局主管。
-/

/- 第四条第二款。按举行范围在市级与属地主管机关间分配行政管辖。 -/
inductive AssemblyAuthority where
  | city
  | local
  deriving DecidableEq

def assemblyAuthority (districts : Nat) : Option AssemblyAuthority :=
  match districts with
  | 0 => none
  | 1 => some .local
  | _ + 2 => some .city

theorem crossDistrictJurisdiction (additionalDistricts : Nat) :
    assemblyAuthority (additionalDistricts + 2) = some .city := by
  rfl

example : assemblyAuthority 1 = some .local := by decide
example : assemblyAuthority 1 ≠ some .city := by decide

/- 原文
第五条　举行集会、游行、示威，必须依法向主管机关提出申请并获得许可。依照《中华人民共和国集会游行示威法》有关规定不需申请的除外。
-/

/- 第五条。核对一般适用情形下的申请和获许可要求，并保留上位法规定的免申请例外。 -/
def assemblyProcedureSatisfied (exempt appliedToCompetentAuthority permissionGranted : Bool) : Bool :=
  exempt || (appliedToCompetentAuthority && permissionGranted)

theorem ordinaryApplicationNeedsPermission (applied permitted : Bool) :
    assemblyProcedureSatisfied false applied permitted = true ↔
      applied = true ∧ permitted = true := by
  simp [assemblyProcedureSatisfied]

example : assemblyProcedureSatisfied true false false = true := by decide
example : assemblyProcedureSatisfied false true false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市实施《中华人民共和国集会游行示威法》办法»
