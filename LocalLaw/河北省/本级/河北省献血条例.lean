import Std

/- 《河北省献血条例》
河北省人民代表大会常务委员会 · 索引公布日 2025-07-29，施行日 2025-07-29
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
-/

namespace LocalLaw.«河北省».«本级».«河北省献血条例»

/- 原文
第十四条　每年十月为无偿献血宣传月。
县级以上人民政府卫生健康等有关部门和血站应当在宣传月集中开展献血宣传，引导社会力量参与献血活动。
-/

/- 宣传月和集中宣传主体。每年十月由县级以上人民政府卫生健康等有关部门和血站集中开展献血宣传。 -/
def concentratedPublicity (month : Nat) (qualifyingDepartment bloodStation : Bool) : Bool :=
  decide (month = 10) && (qualifyingDepartment || bloodStation)

theorem octoberTriggersBothActors :
    concentratedPublicity 10 true false = true ∧
    concentratedPublicity 10 false true = true := by decide

example : concentratedPublicity 10 false true = true := by decide
example : concentratedPublicity 9 true true = false := by decide

/- 原文
第三十五条　在本省获得国家无偿献血奉献奖终身荣誉奖、金奖、银奖，无偿捐献造血干细胞奖或者无偿献血志愿服务终身荣誉奖的个人，凭相关证件免费游览政府投资兴办的公园、风景名胜区、旅游风景区等场所，到政府举办的医疗机构就诊免缴普通门诊诊察费自费部分，免费乘坐城市公共交通工具。
设区的市、县（市、区）可以根据本地实际制定关爱献血者的具体措施。
-/

/- 第一款免费公共交通权益。在本省获得列举奖项的个人凭相关证件免费乘坐城市公共交通工具。 -/
inductive DonorAward where
  | lifetimeDonation | gold | silver | stemCellDonation | lifetimeVolunteer | other
  deriving DecidableEq

def listedAward : DonorAward → Bool
  | .other => false
  | _ => true

def freeCityTransit (award : DonorAward) (inProvince credential : Bool) : Bool :=
  listedAward award && inProvince && credential

theorem freeTransitRequiresCredential (award : DonorAward) (inProvince credential : Bool)
    (eligible : freeCityTransit award inProvince credential = true) : credential = true := by
  cases credential <;> simp_all [freeCityTransit]

example : freeCityTransit .gold true true = true := by decide
example : freeCityTransit .gold true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省献血条例»
