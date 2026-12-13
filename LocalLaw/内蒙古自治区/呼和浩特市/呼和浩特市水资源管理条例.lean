import Std

/- 《呼和浩特市水资源管理条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市水资源管理条例»

/- 原文
第三十二条　单位或者个人直接从河流、湖泊或者地下取用水资源的，除本条例第三十三条规定的情形外，应当向水行政主管部门或者流域管理机构申请领取取水许可证，并依法缴纳水资源税。
-/

/- 直接取水的许可和税收。单位或个人直接自列明水源取水且不属于第三十三条例外时，同时承担申请许可和依法缴税的义务 -/
inductive WaterSource where
  | river | lake | groundwater | other

def listedWaterSource : WaterSource → Bool
  | .river | .lake | .groundwater => true
  | .other => false

def directWithdrawalDuties (source : WaterSource) (direct exempt : Bool) : Prop :=
  listedWaterSource source = true ∧ direct = true ∧ exempt = false

theorem directWithdrawalDuties_iff (source : WaterSource) (direct exempt : Bool) :
    directWithdrawalDuties source direct exempt ↔
      (source = .river ∨ source = .lake ∨ source = .groundwater) ∧
        direct = true ∧ exempt = false := by
  cases source <;> simp [directWithdrawalDuties, listedWaterSource]

example : directWithdrawalDuties .river true false := by
  simp [directWithdrawalDuties, listedWaterSource]
example : ¬ directWithdrawalDuties .lake true true := by
  simp [directWithdrawalDuties, listedWaterSource]

/- 原文
第三十三条　下列情形不需要申请领取取水许可证：
（一）农村集体经济组织及其成员使用本集体经济组织的水塘、水库中的水的；
（二）家庭生活和零星散养、圈养畜禽饮用年取水1000立方米以下的；
（三）为保障地下工程施工安全和生产安全必须进行临时应急取（排）水的；
（四）为消除对公共安全或者公共利益的危害临时应急取水的；
（五）为农业抗旱和维护生态与环境必须临时应急取水的；
（六）法律、法规规定的其他情形。
前款第三项、第四项规定的取水，应当及时报水行政主管部门备案；第五项规定的取水，应当经水行政主管部门同意。
-/

/- 第一款第二项。家庭生活和零星散养、圈养畜禽饮用年取水1000立方米以下免申请许可 -/
def domesticWithdrawalExemption (qualifyingUse : Bool) (annualCubicMeters : Nat) : Bool :=
  qualifyingUse && decide (annualCubicMeters ≤ 1000)

theorem domesticWithdrawalExemption_iff (qualifyingUse : Bool) (annualCubicMeters : Nat) :
    domesticWithdrawalExemption qualifyingUse annualCubicMeters = true ↔
      qualifyingUse = true ∧ annualCubicMeters ≤ 1000 := by
  simp [domesticWithdrawalExemption]

example : domesticWithdrawalExemption true 1000 = true := by decide
example : domesticWithdrawalExemption true 1001 = false := by decide
example : domesticWithdrawalExemption false 999 = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市水资源管理条例»
