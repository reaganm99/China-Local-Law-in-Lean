import Std

/- 《滁州市优化营商环境条例》
滁州市人民代表大会常务委员会 · 索引公布日 2021-11-30，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
-/

namespace LocalLaw.«安徽省».«滁州市».«滁州市优化营商环境条例»

/- 原文
第二十五条　完善政务服务大厅建设，设立综合窗口，推进涉及市场主体政务服务事项一窗受理、集成办理；设置政务公开专区，提供政务信息查询、信息公开申请、办事咨询答复等服务；配备服务终端机等自助设备，方便申请人自助办理。
各类政务服务和税费减免等事项，以及关联的公用事业服务事项、行政事业性收费等应当分级分类进驻政务服务大厅集中办理。
-/

/- 第二款。政务服务、税费减免和关联服务收费事项集中进驻 -/
def requiresCentralHandling
    (governmentService taxRelief relatedUtility administrativeCharge : Bool) : Prop :=
  (governmentService || taxRelief || relatedUtility || administrativeCharge) = true

theorem governmentServiceRequiresCentralHandling
    (taxRelief relatedUtility administrativeCharge : Bool) :
    requiresCentralHandling true taxRelief relatedUtility administrativeCharge := by
  rfl

example : requiresCentralHandling false true false false := by rfl
example : ¬ requiresCentralHandling false false false false := by
  unfold requiresCentralHandling
  decide

end LocalLaw.«安徽省».«滁州市».«滁州市优化营商环境条例»
