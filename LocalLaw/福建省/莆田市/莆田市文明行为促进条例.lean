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
