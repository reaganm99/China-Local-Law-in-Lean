import Std

/- 《天津市院前医疗急救服务条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
-/

namespace LocalLaw.«天津市».«天津市院前医疗急救服务条例»

/- 原文
第二十三条　院前医疗急救病历由院前医疗急救机构按照医疗机构病历管理规定管理，保存时间按照门（急）诊病历管理规定执行。
院前医疗急救呼叫电话录音、派车记录等资料应当至少保存三年。
-/

/- 第二款呼叫录音及派车记录等资料保存期限。院前医疗急救呼叫电话录音、派车记录等资料应当至少保存三年。 -/
def dispatchRecordMinimumMet (yearsRetained : Nat) : Prop :=
  3 ≤ yearsRetained

theorem threeYearsSatisfiesDispatchRecordMinimum : dispatchRecordMinimumMet 3 := by
  unfold dispatchRecordMinimumMet
  decide

example : dispatchRecordMinimumMet 4 := by
  unfold dispatchRecordMinimumMet
  decide

example : ¬ dispatchRecordMinimumMet 2 := by
  unfold dispatchRecordMinimumMet
  decide

end LocalLaw.«天津市».«天津市院前医疗急救服务条例»
