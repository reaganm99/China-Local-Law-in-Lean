import Std

/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-09-28
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
-/

namespace LocalLaw.«上海市».«上海市促进长三角生态绿色一体化发展示范区高质量发展条例»

/- 原文
第十四条　在跨区域项目建设中，行政许可依法由本市和江苏省、浙江省的行政机关分别实施的，本市可以会同江苏省、浙江省共同确定一个行政机关受理行政许可申请，实行集中办理、联合办理。
在跨区域项目建设中，本市具有行政许可权的行政机关在其法定职权范围内，可以依法委托江苏省或者浙江省的行政机关实施行政许可。
-/

/- 跨区域项目建设中的联合办理及委托许可。分别实施许可时，可以共同确定一个行政机关受理；上海有许可权的机关可在其法定职权内依法委托江苏或浙江的行政机关实施许可。 -/
def maySelectJointReceiver (separateImplementation : Bool) : Bool :=
  separateImplementation

def mayDelegateCrossRegionalPermit
    (hasPermitPower withinStatutoryPower otherProvinceAgency lawfulDelegation : Bool) : Bool :=
  hasPermitPower && withinStatutoryPower && otherProvinceAgency && lawfulDelegation

theorem jointReceptionDoesNotExtendDelegationPower (hasPower agency lawful : Bool) :
    maySelectJointReceiver true = true ∧
    mayDelegateCrossRegionalPermit hasPower false agency lawful = false := by
  simp [maySelectJointReceiver, mayDelegateCrossRegionalPermit]

example : mayDelegateCrossRegionalPermit true true true true = true := by decide
example : mayDelegateCrossRegionalPermit true true false true = false := by decide

/- 原文
第五十七条　支持本市行政机关与江苏省、浙江省有关行政机关在示范区加强行政执法协同，建立跨区域、跨部门行政执法联动响应和协作机制，完善常态化联合监管、违法线索移送、案件移送、联合执法、执法协助、信息共享等工作。
对吴江区、嘉善县行政机关依法调查收集的证据材料，青浦区有关行政机关经审核符合证据效力要求的，可以作为行政执法证据使用。
-/

/- 吴江区、嘉善县行政机关收集的证据在青浦区使用。吴江区或嘉善县行政机关依法收集的材料，经青浦区有关行政机关审核符合证据效力要求，可以作为行政执法证据使用。 -/
def mayUseAdministrativeEvidence
    (wujiangAgency jiashanAgency lawfullyCollected passedQingpuReview : Bool) : Bool :=
  (wujiangAgency || jiashanAgency) && lawfullyCollected && passedQingpuReview

theorem lawfulCollectionStillRequiresReview (wujiang jiashan : Bool) :
    mayUseAdministrativeEvidence wujiang jiashan true false = false := by
  simp [mayUseAdministrativeEvidence]

example : mayUseAdministrativeEvidence false true true true = true := by decide
example : mayUseAdministrativeEvidence true false false true = false := by decide

end LocalLaw.«上海市».«上海市促进长三角生态绿色一体化发展示范区高质量发展条例»


/- 《上海市促进长三角生态绿色一体化发展示范区高质量发展条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-09-27，施行日 2024-09-28
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019319e11cf840df
-/

namespace LocalLaw.«上海市».«本级».«上海市促进长三角生态绿色一体化发展示范区高质量发展条例».Extra64

/- 原文
第六十四条　示范区先行启动区包括青浦区金泽镇、朱家角镇，吴江区黎里镇，嘉善县西塘镇、姚庄镇。
水乡客厅包括青浦区金泽镇、吴江区黎里镇、嘉善县西塘镇和姚庄镇各一部分，北至沪渝高速，南至丁陶公路—纽扣路，西至汾湖大道，东至金商公路。
-/

/- 全文。先行启动区覆盖三地五镇。 -/
def isLaunchAreaTown64 (town : String) : Bool :=
  ["青浦区金泽镇", "青浦区朱家角镇", "吴江区黎里镇", "嘉善县西塘镇", "嘉善县姚庄镇"].contains town
theorem launchAreaTown64 : isLaunchAreaTown64 "青浦区金泽镇" = true := by decide
example : isLaunchAreaTown64 "嘉善县姚庄镇" = true := by decide
example : isLaunchAreaTown64 "青浦区徐泾镇" = false := by decide

end LocalLaw.«上海市».«本级».«上海市促进长三角生态绿色一体化发展示范区高质量发展条例».Extra64
