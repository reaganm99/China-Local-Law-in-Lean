import Std

/- 《中山市文明行为促进条例》
中山市人民代表大会常务委员会 · 索引公布日 2022-04-06，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff808181809e227201809e80148301f4
-/

namespace LocalLaw.«广东省».«中山市».«中山市文明行为促进条例»

/- 原文
第三十九条　有下列情形之一，构成违反治安管理行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任：
（一）违反本条例规定，拒不配合行政执法工作；
（二）以威胁、侮辱、殴打等方式打击报复行政执法人员或者劝阻人、投诉人、举报人；
（三）违反本条例规定，情节严重、影响恶劣的其他情形。
对于前款规定的情形，有关行政执法部门可以依法通报行为人所在单位或者村民委员会、居民委员会。
-/

/- 第二款通报权限的第一款第一项分支。有关行政执法部门对违反本条例而拒不配合执法的情形，可以依法通报行为人所在单位或村民委员会、居民委员会 -/
inductive NoticeRecipient where
  | workplace
  | villageCommittee
  | residentsCommittee
  | other
  deriving DecidableEq

def noncooperationNoticeAllowed
    (ordinanceViolated refusedCooperation lawfulNotice : Bool) (recipient : NoticeRecipient) : Prop :=
  ordinanceViolated = true ∧ refusedCooperation = true ∧ lawfulNotice = true ∧
    (recipient = .workplace ∨ recipient = .villageCommittee ∨ recipient = .residentsCommittee)

theorem noncooperationNoticeRequiresViolation (v refused lawful : Bool) (r : NoticeRecipient)
    (h : noncooperationNoticeAllowed v refused lawful r) : v = true ∧ refused = true :=
  ⟨h.1, h.2.1⟩

example : noncooperationNoticeAllowed true true true .villageCommittee := by
  unfold noncooperationNoticeAllowed
  decide
example : ¬ noncooperationNoticeAllowed true true true .other := by
  unfold noncooperationNoticeAllowed
  decide
example : ¬ noncooperationNoticeAllowed true false true .workplace := by
  unfold noncooperationNoticeAllowed
  decide

end LocalLaw.«广东省».«中山市».«中山市文明行为促进条例»
