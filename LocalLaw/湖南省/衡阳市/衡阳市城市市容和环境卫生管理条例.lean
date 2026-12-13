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


/- 《衡阳市城市市容和环境卫生管理条例》
衡阳市人民代表大会常务委员会 · 索引公布日 2017-12-20，施行日 2018-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
-/

namespace LocalLaw.«湖南省».«衡阳市».«衡阳市城市市容和环境卫生管理条例».Extra3

/- 原文
第三条　市容环境卫生工作坚持统一领导、分级管理、分区负责、以人为本、公众参与的原则。
-/

/- 市容环境卫生工作的五项原则。以组织和工作安排是否体现条文列举的五项原则为输入，不进一步确定各原则的具体履行标准。 -/
def coversPrinciples (unifiedLeadership tieredManagement areaResponsibility
    peopleCentered publicParticipation : Bool) : Bool :=
  unifiedLeadership && tieredManagement && areaResponsibility &&
    peopleCentered && publicParticipation

theorem publicParticipationCompletesPrinciples (participation : Bool) :
    coversPrinciples true true true true participation = participation := rfl

example : coversPrinciples true true true true true = true := by decide
example : coversPrinciples true true true true false = false := by decide

/- 原文
第三十二条　燃放烟花爆竹应当在市、县（市）、南岳区人民政府规定的时段和区域内安全进行，燃放人应当在燃放后即时清理残屑。
-/

/- 燃放后的残屑清理义务（仅取末句）。以行为人是否已燃放以及是否已即时清理残屑为输入，判断清理义务是否尚待履行。 -/
def immediateCleanupOutstanding (hasSetOff cleanedImmediately : Bool) : Bool :=
  hasSetOff && !cleanedImmediately

theorem unclearedResidueAfterUse :
    immediateCleanupOutstanding true false = true := rfl

example : immediateCleanupOutstanding true true = false := by decide
example : immediateCleanupOutstanding false false = false := by decide

end LocalLaw.«湖南省».«衡阳市».«衡阳市城市市容和环境卫生管理条例».Extra3
