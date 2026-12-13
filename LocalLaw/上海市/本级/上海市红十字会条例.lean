import Std

/- 《上海市红十字会条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-06-22，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
-/

namespace LocalLaw.«上海市».«上海市红十字会条例»

/- 原文
第三十二条　红十字会应当向捐赠人开具由财政部门统一监（印）制的公益事业捐赠票据。捐赠人匿名或者放弃接受捐赠票据的，红十字会应当做好相关记录。
-/

/- 匿名捐赠与放弃接受捐赠票据的记录义务。捐赠人匿名或者放弃接受捐赠票据时，红十字会应当做好相关记录。 -/
def donationRecordRequired (anonymous waivesReceipt : Prop) : Prop :=
  anonymous ∨ waivesReceipt

theorem waiverRequiresDonationRecord {anonymous waivesReceipt : Prop}
    (h : waivesReceipt) : donationRecordRequired anonymous waivesReceipt := Or.inr h

example : donationRecordRequired False True := Or.inr trivial
example : donationRecordRequired True False := Or.inl trivial
example : ¬ donationRecordRequired False False := by
  unfold donationRecordRequired
  decide

end LocalLaw.«上海市».«上海市红十字会条例»


/- 《上海市红十字会条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-06-22，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
-/

namespace LocalLaw.«上海市».«本级».«上海市红十字会条例».Extra27

/- 原文
第二十七条　本市将红十字工作纳入群众性精神文明创建活动，引导市民积极参与红十字应急救护培训、志愿服务等工作，弘扬社会文明新风尚。
-/

/- 行政纳入。红十字工作纳入群众性精神文明创建。 -/
def redCrossCivicInclusion27 (municipality civicCreation redCrossWork : Bool) : Bool := municipality && civicCreation && redCrossWork
theorem redCrossCivicInclusion27Positive : redCrossCivicInclusion27 true true true = true := rfl
example : redCrossCivicInclusion27 true true true = true := rfl
example : redCrossCivicInclusion27 true true false = false := rfl

end LocalLaw.«上海市».«本级».«上海市红十字会条例».Extra27
