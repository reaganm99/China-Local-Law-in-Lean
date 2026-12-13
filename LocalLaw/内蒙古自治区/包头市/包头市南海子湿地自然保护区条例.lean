import Std

/- 《包头市南海子湿地自然保护区条例》
包头市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市南海子湿地自然保护区条例»

/- 原文
第二条　南海子湿地自然保护区（以下简称湿地保护区）是以保护珍稀鸟类及其赖以生存的黄河滩涂湿地生态系统为主的综合性自然保护区。总面积为1664公顷。四至界限东至东河槽东岸堤坝；南临黄河北岸；西至二道沙河；北沿南绕城公路——南海湖西岸堤坝——南海湖北岸堤坝——南海湖东岸堤坝——东河槽东岸堤坝。
湿地保护区划分为核心保护区和一般控制区，通过设置界碑界桩、电子标识或者电子围栏等界线标志，实行分区管控。
-/

/- 保护区面积及分区标志。总面积为1664公顷，划分为核心保护区和一般控制区，以界线标志实行分区管控。 -/
def wetlandZoning (hectares : Nat) (coreMarked generalMarked : Bool) : Bool :=
  (hectares == 1664) && coreMarked && generalMarked

theorem wetlandAreaAndBoundary (coreMarked generalMarked : Bool)
    (hCore : coreMarked = true) (hGeneral : generalMarked = true) :
    wetlandZoning 1664 coreMarked generalMarked = true := by
  simp [wetlandZoning, hCore, hGeneral]

example : wetlandZoning 1664 true true = true := by decide
example : wetlandZoning 1664 true false = false := by decide
example : wetlandZoning 1663 true true = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市南海子湿地自然保护区条例»
