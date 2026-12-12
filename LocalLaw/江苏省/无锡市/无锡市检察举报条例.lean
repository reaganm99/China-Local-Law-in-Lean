import Std

/- 《无锡市检察举报条例》
无锡市人民代表大会常务委员会 · 施行日 1998-10-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市检察举报条例»

/- 原文
第十五条　检察机关对于本机关管辖的举报，应当依法进行调查。
对不属检察机关管辖的举报，应当及时移送有关机关处理。凡有真实姓名举报的，应当将移送情况告知举报人。
-/

/- 第二款实名举报移送告知。对不属检察机关管辖的举报须及时移送，实名举报还须告知移送情况 -/
def transferNoticeRequired (outsideProcuratorialJurisdiction realName : Bool) : Bool :=
  outsideProcuratorialJurisdiction && realName

theorem transferNoticeRequired_iff (outsideProcuratorialJurisdiction realName : Bool) :
    transferNoticeRequired outsideProcuratorialJurisdiction realName = true ↔
      outsideProcuratorialJurisdiction = true ∧ realName = true := by
  cases outsideProcuratorialJurisdiction <;> cases realName <;> decide

example : transferNoticeRequired true true = true := by decide
example : transferNoticeRequired true false = false := by decide
example : transferNoticeRequired false true = false := by decide

/- 原文
第十七条　使用真实姓名的举报，检察机关在调查结束后，应当将调查结果或者处理情况在十五日内答复举报人。举报人对答复有异议的。可以向上级机关反映。
-/

/- 调查结束后的实名举报答复期限。检察机关应自调查结束起十五日内答复实名举报人，答复内容为调查结果或处理情况 -/
def replyCompliant (elapsedDays : Nat) (containsResult containsDisposition : Bool) : Bool :=
  decide (elapsedDays ≤ 15) && (containsResult || containsDisposition)

theorem replyCompliant_iff (elapsedDays : Nat) (containsResult containsDisposition : Bool) :
    replyCompliant elapsedDays containsResult containsDisposition = true ↔
      elapsedDays ≤ 15 ∧ (containsResult = true ∨ containsDisposition = true) := by
  simp [replyCompliant, Bool.and_eq_true, Bool.or_eq_true]

example : replyCompliant 15 false true = true := by decide
example : replyCompliant 16 true false = false := by decide
example : replyCompliant 15 false false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市检察举报条例»
