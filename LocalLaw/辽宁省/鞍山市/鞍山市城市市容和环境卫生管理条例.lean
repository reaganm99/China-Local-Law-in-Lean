import Std

/- 《鞍山市城市市容和环境卫生管理条例》
鞍山市人民代表大会常务委员会 · 索引公布日 2023-01-04，施行日 2023-01-04
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
-/

namespace LocalLaw.«辽宁省».«鞍山市».«鞍山市城市市容和环境卫生管理条例»

/- 原文
第十三条　任何单位和个人因建设等需要在沿街设置临时建筑物或其它设施的，必须按规定的造型和指定的地点设置，由市容和环境卫生行政主管部门、公安交通管理部门核发临时占道许可证，交纳占道费后，方可施工。
经批准设置的临时建筑物，须按市容和环境卫生行政主管部门规定的标准和要求进行景点式美化，保持其整洁完好。不准超占面积或在外设置柜台、堆放物品。
-/

/- 沿街临时设施施工前置条件。按规定造型、在指定地点设置，取得临时占道许可证并缴纳占道费后方可施工。 -/
def canStartTemporaryWork (requiredDesign designatedLocation permitIssued occupationFeePaid : Bool) :
    Bool :=
  requiredDesign && designatedLocation && permitIssued && occupationFeePaid

theorem unpaid_occupation_fee_blocks_work (design location permit : Bool) :
    canStartTemporaryWork design location permit false = false := by
  simp [canStartTemporaryWork]

example : canStartTemporaryWork true true true true = true := by decide
example : canStartTemporaryWork true true false true = false := by decide

/- 原文
第二十七条　清掏下水道、工程井、窨井的单位，应将污物立即运走；安装电柱、标志杆、广告牌等产生的残土，安装单位或个人应及时清除；栽植、整修树木花草遗留的渣土、枝叶等，栽植、整修单位应当天清除。
-/

/- 三类作业的清除时限。清掏井道的污物应立即运走，安装作业残土应及时清除，栽植整修遗留物应当天清除。 -/
inductive MunicipalWork where
  | wellCleaning | fixtureInstallation | gardening

def removalOnTime (work : MunicipalWork) (immediate timely sameDay : Bool) : Bool :=
  match work with
  | .wellCleaning => immediate
  | .fixtureInstallation => timely
  | .gardening => sameDay

theorem well_waste_requires_immediate_removal (timely sameDay : Bool) :
    removalOnTime .wellCleaning false timely sameDay = false := rfl

example : removalOnTime .gardening false false true = true := by decide
example : removalOnTime .wellCleaning false true true = false := by decide

end LocalLaw.«辽宁省».«鞍山市».«鞍山市城市市容和环境卫生管理条例»
