import Std

/- 《衡阳市城市市容和环境卫生管理条例》
衡阳市人民代表大会常务委员会 · 索引公布日 2017-12-20，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
-/

namespace LocalLaw.«湖南省».«衡阳市».«衡阳市城市市容和环境卫生管理条例»

/- 原文
第十四条　禁止违反规定在公共场地堆放物料、搭建建（构）筑物和其他设施，或者种植农作物。
因文化、公益、商贸会展等活动以及建设需要临时占用城市道路、公园、广场等公共场地，或者搭建临时构筑物和其他设施的，应当按规定报经城市管理部门及其他有管理权的部门批准，活动举办者、建设单位应当保持场地和周边环境卫生整洁，不得损毁路面、公共设施和公共绿地。
-/

/- 公共场地临时占用和临时搭建设施。因规定活动或建设需要临时占用公共场地或搭建设施时，须按规定报批、保持场地及周边整洁，并保护路面、公共设施和公共绿地。 -/
def temporaryUseCompliant
    (coveredPurpose occupying building approved siteClean surroundingsClean
      roadUndamaged facilitiesUndamaged greenUndamaged : Bool) : Bool :=
  !(coveredPurpose && (occupying || building)) ||
    (approved && siteClean && surroundingsClean &&
      roadUndamaged && facilitiesUndamaged && greenUndamaged)

theorem temporaryUseMustProtectGreenSpace (building : Bool) :
    temporaryUseCompliant true true building true true true true true false = false := by
  simp [temporaryUseCompliant]

example : temporaryUseCompliant true false true true true true true true true = true := by decide
example : temporaryUseCompliant true true false false true true true true true = false := by decide
example : temporaryUseCompliant true true false true true false true true true = false := by decide

end LocalLaw.«湖南省».«衡阳市».«衡阳市城市市容和环境卫生管理条例»
