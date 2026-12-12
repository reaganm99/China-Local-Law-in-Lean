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
