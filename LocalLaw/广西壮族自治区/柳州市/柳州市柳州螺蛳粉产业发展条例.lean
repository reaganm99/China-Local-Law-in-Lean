import Std

/- 《柳州市柳州螺蛳粉产业发展条例》
柳州市人民代表大会常务委员会 · 索引公布日 2022-10-11，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«柳州市柳州螺蛳粉产业发展条例»

/- 原文
第三十二条　市市场监督管理部门应当加强"柳州螺蛳粉"地理标志证明商标使用情况的监督管理，鼓励、支持和推动柳州螺蛳粉生产经营主体申请、使用"柳州螺蛳粉"地理标志证明商标和专用标志，规范地理标志专用标志的使用行为，保护消费者和经营者的合法权益。
柳州螺蛳粉生产经营主体依法申请使用"柳州螺蛳粉"地理标志证明商标和专用标志，经公告备案成为合法使用人后，可在其生产的柳州螺蛳粉及其产品的包装、标识、标签、说明书或者广告宣传上使用柳州螺蛳粉地理标志证明商标和专用标志。
-/

/- 经公告备案成为合法使用人后的地理标志使用。生产经营主体依法申请，经公告备案成为合法使用人后，可以在自产产品及其包装、标签等法定载体使用。 -/
inductive MarkUseMedium where
  | product | packaging | identification | label | instructions | advertising | other

def listedMedium : MarkUseMedium → Bool
  | .other => false
  | _ => true

def geographicalMarkUse
    (producer lawfulApplication noticeAndFiling ownProduct : Bool)
    (medium : MarkUseMedium) : Bool :=
  producer && lawfulApplication && noticeAndFiling && ownProduct && listedMedium medium

theorem filingRequiredForPackagingUse :
    geographicalMarkUse true true false true .packaging = false := by decide

example : geographicalMarkUse true true true true .advertising = true := by decide
example : geographicalMarkUse true true true false .label = false := by decide
example : geographicalMarkUse true true true true .other = false := by decide

end LocalLaw.«广西壮族自治区».«柳州市».«柳州市柳州螺蛳粉产业发展条例»
