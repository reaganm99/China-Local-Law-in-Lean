import Std

/- 《新疆维吾尔自治区社会信用条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2024-04-02，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区社会信用条例»

/- 原文
第二十条　公共信用信息实行目录制管理。在执行全国公共信用信息基础目录的同时，地方性法规对公共信用信息纳入范围有补充规定的，自治区、州（市）人民政府发展和改革部门会同有关部门可以编制本行政区域的公共信用信息补充目录，并适时更新。
编制、更新公共信用信息补充目录，应当公开征求意见，报本级人民政府同意后向社会公布。州（市）人民政府发展和改革部门编制、更新的公共信用信息补充目录，还应当报自治区人民政府发展和改革部门备案。
-/

/- 补充目录的编制权限与公布程序。执行全国基础目录且地方性法规作出补充时可编制，公布需征求意见、经本级政府同意，州（市）另须备案。 -/
def supplementalCatalog (nationalCatalog localAddition publicComment approval prefecture filed : Bool) : Bool :=
  nationalCatalog && localAddition && publicComment && approval && (!prefecture || filed)

theorem prefectureCatalogRequiresFiling (filed : Bool) :
    supplementalCatalog true true true true true filed = filed := by
  rfl

example : supplementalCatalog true true true true false false = true := by decide
example : supplementalCatalog true true true true true false = false := by decide

/- 原文
第四十六条　除法律、法规和国家规定不可修复的失信信息外，信用主体主动纠正失信行为、消除不良影响，可在最短公示期限届满后申请信用修复。受理信用修复申请的组织应当按照规定予以修复。
-/

/- 信用修复申请条件。主动纠正、消除影响并届满最短公示期限后可申请，排除依法不可修复的信息。 -/
def mayApplyForRepair (corrected impactRemoved minimumExpired nonrepairable : Bool) : Bool :=
  corrected && impactRemoved && minimumExpired && !nonrepairable

theorem repairExceptionControlsEligibility (nonrepairable : Bool) :
    mayApplyForRepair true true true nonrepairable = !nonrepairable := by
  rfl

example : mayApplyForRepair true true true false = true := by decide
example : mayApplyForRepair true true false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区社会信用条例»
