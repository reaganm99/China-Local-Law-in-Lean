import Std

/- 《莆田市文明行为促进条例》
莆田市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
-/

namespace LocalLaw.«福建省».«莆田市».«莆田市文明行为促进条例»

/- 原文
第九条　倡导培养良好个人卫生习惯，树立公共环境卫生意识，自觉践行下列行为规范：
（一）文明如厕，保持公共厕所卫生；
（二）在非禁止吸烟区域吸烟时，合理避开他人；
（三）保持集贸市场、便民网点和流动摊位等周边环境卫生清洁；
（四）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等呼吸道传染性疾病时佩戴口罩。
-/

/- 第二项吸烟行为倡导。对正在非禁止吸烟区域吸烟的情形，倡导合理避开他人。 -/
def followsSmokingEtiquette (smoking inNonProhibitedArea reasonablyAvoidsOthers : Bool) : Bool :=
  !(smoking && inNonProhibitedArea) || reasonablyAvoidsOthers

theorem smokingWithoutKeepingDistance (inNonProhibitedArea : Bool) :
    followsSmokingEtiquette true inNonProhibitedArea false = !inNonProhibitedArea := by
  simp [followsSmokingEtiquette]

example : followsSmokingEtiquette true true true = true := by decide
example : followsSmokingEtiquette true true false = false := by decide

end LocalLaw.«福建省».«莆田市».«莆田市文明行为促进条例»


/- 《莆田市文明行为促进条例》
莆田市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0558686d02745
-/

namespace LocalLaw.«福建省».«莆田市».«莆田市文明行为促进条例».Extra23

/- 原文
第二十三条　鼓励无偿献血和自愿捐献造血干细胞、人体器官（组织）、遗体。
献血者、捐献者及其亲属在血液使用、造血干细胞和人体器官（组织）移植方面，依法享有相应的优先或者优惠待遇。
-/

/- 献血者捐献者及亲属依法优待。献血者、捐献者及亲属，在列明领域依法享有相应优先或优惠待遇 -/
def donorPreferentialTreatment (donor donorRelative listedUseOrTransplant meetsStatutoryTerms : Bool) : Bool :=
  (donor || donorRelative) && listedUseOrTransplant && meetsStatutoryTerms

theorem donorPreferentialTreatmentBoundary :
    donorPreferentialTreatment true true true true = true ∧ donorPreferentialTreatment true true true false = false := by decide

example : donorPreferentialTreatment true true true true = true := by decide
example : donorPreferentialTreatment true true true false = false := by decide

end LocalLaw.«福建省».«莆田市».«莆田市文明行为促进条例».Extra23
