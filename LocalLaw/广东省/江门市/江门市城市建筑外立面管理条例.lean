import Std

/- 《江门市城市建筑外立面管理条例》
江门市人民代表大会常务委员会 · 索引公布日 2024-08-02，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c76acbb34dd
-/

namespace LocalLaw.«广东省».«江门市».«江门市城市建筑外立面管理条例»

/- 原文
第十四条　既有居住建筑的窗户、阳台设置防盗防护安全设施的，倡导、鼓励采用内侧安装或者隐形防护网等方式设置。
城市快速路、穿城公路、城市主次干道等城市主要道路，轨道交通线路两侧和重点区域居住建筑外立面的窗户、阳台、观景台等设置防盗防护安全设施的，应当采用内侧安装或者隐形防护网等方式，不得超出建筑外墙（外沿）或者栏板（杆）。
居住建筑设置防盗网等设施时，应当根据逃生和灭火救援需要预留或者另行设置逃生窗口，鼓励配置辅助疏散逃生设施。
除有特殊安防要求外，非居住建筑不得设置防盗网等影响逃生和灭火救援的障碍物。
-/

/- 第二款规定的居住建筑外立面边界。对位于城市主要道路或轨道交通线路两侧，或者位于重点区域的居住建筑，适用设施不得超出建筑外墙（外沿）或者栏板（杆）。以相应界限的核定结果作为输入。 -/
def facadeBoundaryRequired (residential nearMajorRoad nearRail inKeyArea : Bool) : Bool :=
  residential && (nearMajorRoad || nearRail || inKeyArea)

def facadeBoundarySatisfied (residential nearMajorRoad nearRail inKeyArea withinBoundary : Bool) : Bool :=
  !facadeBoundaryRequired residential nearMajorRoad nearRail inKeyArea || withinBoundary

theorem exceedingBoundaryInKeyAreaFails (nearMajorRoad nearRail : Bool) :
    facadeBoundarySatisfied true nearMajorRoad nearRail true false = false := by
  cases nearMajorRoad <;> cases nearRail <;> decide

example : facadeBoundarySatisfied true true false false true = true := by decide
example : facadeBoundarySatisfied true false true false false = false := by decide
example : facadeBoundarySatisfied false true true true false = true := by decide

end LocalLaw.«广东省».«江门市».«江门市城市建筑外立面管理条例»
