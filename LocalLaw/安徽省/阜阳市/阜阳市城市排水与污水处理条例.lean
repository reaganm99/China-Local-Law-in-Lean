import Std

/- 《阜阳市城市排水与污水处理条例》
阜阳市人民代表大会常务委员会 · 索引公布日 2017-11-20，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
-/

namespace LocalLaw.«安徽省».«阜阳市».«阜阳市城市排水与污水处理条例»

/- 原文
第三条　城市排水与污水处理坚持尊重自然，统筹规划，配套建设，保障安全，综合利用，建管并重的原则。
-/

/- 原则列举。序号0至5依次对应尊重自然、统筹规划、配套建设、保障安全、综合利用、建管并重。 -/
def listedPrincipleRule (principle : Nat) : Bool :=
  decide (principle < 6)

theorem listedPrinciple (principle : Nat) : listedPrincipleRule principle = (decide (principle < 6)) := rfl

example : listedPrincipleRule 5 = true := by decide
example : listedPrincipleRule 6 = false := by decide

/- 原文
第十九条　排水户向城市排水设施排放的污水，应当符合国家和省有关标准;不符合标准的，应当进行预处理，达标后方可排放。
-/

/- 达标排放。已符合标准的污水可排放，原先不达标须经预处理并在达标后排放。 -/
def dischargeCompliantRule (initiallyCompliant pretreated finallyCompliant : Bool) : Bool :=
  initiallyCompliant || (pretreated && finallyCompliant)

theorem dischargeCompliant (initiallyCompliant pretreated finallyCompliant : Bool) : dischargeCompliantRule initiallyCompliant pretreated finallyCompliant = (initiallyCompliant || (pretreated && finallyCompliant)) := rfl

example : dischargeCompliantRule false true true = true := by decide
example : dischargeCompliantRule false true false = false := by decide

/- 原文
第三十二条　维护运营单位从事管网维护、应急排水、井下及有限空间作业时，应当安排专人进行现场安全管理，设置醒目警示标志，采取有效措施避免人员坠落、车辆陷落，并及时复原检查井井盖，确保遵守操作规程，落实安全措施。
从事抢修和巡查的专用车辆在公安机关交通管理部门登记为工程救险车的，应当喷涂统一颜色，安装警示标志、警报器、标志灯具，并在明显位置设置“排水抢修”标志。
-/

/- 现场管理人员安排。维护运营单位开展条文列举的作业时，应安排专人负责现场安全管理。 -/
def assignSiteManagerRule (coveredOperation dedicatedSiteManager : Bool) : Bool :=
  !coveredOperation || dedicatedSiteManager

theorem assignSiteManager (coveredOperation dedicatedSiteManager : Bool) : assignSiteManagerRule coveredOperation dedicatedSiteManager = (!coveredOperation || dedicatedSiteManager) := rfl

example : assignSiteManagerRule true true = true := by decide
example : assignSiteManagerRule true false = false := by decide

/- 原文
第三十三条　排水设施应当设置安全防护区，安全防护区的范围按照下列规定划分：
（一）排水重力流管网外缘两侧各三米、压力流管网外缘两侧各五米；
（二）排水泵站泵房边缘以外三十米；
（三）出水口、泄水口和具有调蓄功能的人工或者天然水塘边缘以外十米；
（四）检查井边缘以外三米。
在安全防护区范围内，从事爆破、钻探、打桩、顶进、挖掘、取土等可能影响城市排水设施安全活动的，应当与排水设施维护运营单位等共同制定设施保护方案，并采取相应的安全防护措施。
-/

/- 设施保护方案。在防护区内从事可能影响设施安全的活动，应与维护运营单位等共同制定设施保护方案。 -/
def jointProtectionPlanRule (insideProtectionArea potentiallyAffectsFacility jointPlan : Bool) : Bool :=
  !(insideProtectionArea && potentiallyAffectsFacility) || jointPlan

theorem jointProtectionPlan (insideProtectionArea potentiallyAffectsFacility jointPlan : Bool) : jointProtectionPlanRule insideProtectionArea potentiallyAffectsFacility jointPlan = (!(insideProtectionArea && potentiallyAffectsFacility) || jointPlan) := rfl

example : jointProtectionPlanRule true true true = true := by decide
example : jointProtectionPlanRule true true false = false := by decide

/- 原文
第四十条　本条例自2018年1月1日起施行。
PAGE
— 2 —
-/

/- 施行日。日期用年月日顺序编码，施行起点含当日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def inCommencementPeriod (date : Nat) : Bool :=
  decide (20180101 ≤ date)

theorem commencement : inCommencementPeriod 20180101 = true ∧
    inCommencementPeriod 20171231 = false := by decide

example : inCommencementPeriod 20180101 = true := by decide
example : inCommencementPeriod 20171231 = false := by decide

end LocalLaw.«安徽省».«阜阳市».«阜阳市城市排水与污水处理条例»
