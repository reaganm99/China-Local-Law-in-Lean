import Std

/- 《内蒙古自治区民用建筑节能和绿色建筑发展条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2019-05-31，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cbd47529d442c
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区民用建筑节能和绿色建筑发展条例»

/- 原文
第十九条　新建国家机关办公建筑和大型公共建筑，建设单位应当同步安装与自治区人民政府、盟行政公署、设区的市人民政府建筑能耗监测系统联网的用能分项计量装置，对用能数据进行采集、监测。
前款规定建筑的所有权人或者使用权人应当确保建筑用能分项计量装置完好，并按照要求传送相关能耗数据。
鼓励其他建筑所有权人或者使用权人自行建立建筑能耗监测系统。
-/

/- 新建国家机关办公建筑和大型公共建筑的建设单位。将同步安装、联网和采集监测作为该类新建建筑须满足的条件。 -/
def coveredMeteringCompliant (newBuilding governmentOffice largePublic
    simultaneousInstall connected collectsData monitorsData : Bool) : Bool :=
  !(newBuilding && (governmentOffice || largePublic)) ||
    (simultaneousInstall && connected && collectsData && monitorsData)

theorem coveredNewBuildingRequiresConnection (newBuilding governmentOffice largePublic
    simultaneousInstall connected collectsData monitorsData : Bool)
    (h : (newBuilding && (governmentOffice || largePublic)) = true)
    (hc : coveredMeteringCompliant newBuilding governmentOffice largePublic
      simultaneousInstall connected collectsData monitorsData = true) :
    connected = true := by
  unfold coveredMeteringCompliant at hc
  rw [h] at hc
  simp at hc
  exact hc.1.1.2

example : coveredMeteringCompliant true true false true true true true = true := by decide
example : coveredMeteringCompliant true false true true false true true = false := by decide
example : coveredMeteringCompliant false true false false false false false = true := by decide

/- 原文
第四十七条　旗县级以上人民政府住房和城乡建设行政主管部门或者受其委托的建设工程质量监督机构应当加强现场绿色建筑材料、设备以及重要部位的监督检查，对建筑物的围护结构和空调暖通系统等用能设备应当在主体结构验收、竣工验收两个阶段进行监督检查，并在建设工程质量监督报告中提出专项监督意见。
-/

/- 绿色建筑围护结构和空调暖通系统等的监督检查。将主体结构验收和竣工验收两个阶段的检查与质量监督报告的专项意见共同纳入。 -/
def greenSupervisionComplete (structuralInspection completionInspection
    specialOpinionInReport : Bool) : Bool :=
  structuralInspection && completionInspection && specialOpinionInReport

theorem greenSupervisionRequiresCompletionInspection (structuralInspection completionInspection
    specialOpinionInReport : Bool)
    (h : greenSupervisionComplete structuralInspection completionInspection specialOpinionInReport = true) :
    completionInspection = true := by
  unfold greenSupervisionComplete at h
  simp at h
  exact h.1.2

example : greenSupervisionComplete true true true = true := by decide
example : greenSupervisionComplete true false true = false := by decide
example : greenSupervisionComplete true true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区民用建筑节能和绿色建筑发展条例»
