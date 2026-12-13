import Std

/- 《辽源市辽河流域协同保护条例》
辽源市人民代表大会常务委员会 · 索引公布日 2023-12-15，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a1bcdc1059d
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市辽河流域协同保护条例»

/- 原文
第五条　市人民政府应当按照下列规定与长春市、四平市（以下简称毗邻市）建立健全辽河流域水环境保护联动和协商机制：
（一）建立健全联席会议制度；
（二）加强联防联控机制建设；
（三）健全联合执法检查机制；
（四）完善信息互通共享机制。
-/

/- 辽源与毗邻市联动和协商机制。把联席会议、联防联控、联合执法检查和信息互通共享作为对规定机制的四项独立要求。 -/
def coordinationComplete (jointMeetings jointPrevention jointInspections informationSharing : Prop) : Prop :=
  jointMeetings ∧ jointPrevention ∧ jointInspections ∧ informationSharing

theorem coordinationRequiresInformationSharing
    {jointMeetings jointPrevention jointInspections informationSharing : Prop}
    (missing : ¬ informationSharing) :
    ¬ coordinationComplete jointMeetings jointPrevention jointInspections informationSharing :=
  fun complete => missing complete.2.2.2

example : coordinationComplete True True True True := by
  unfold coordinationComplete
  decide

example : ¬ coordinationComplete True True True False := by
  unfold coordinationComplete
  decide

end LocalLaw.«吉林省».«辽源市».«辽源市辽河流域协同保护条例»
