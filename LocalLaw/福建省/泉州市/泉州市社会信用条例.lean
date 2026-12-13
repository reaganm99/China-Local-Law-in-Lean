import Std

/- 《泉州市社会信用条例》
泉州市人民代表大会常务委员会 · 索引公布日 2025-10-10，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
-/

namespace LocalLaw.«福建省».«泉州市».«泉州市社会信用条例»

/- 原文
第十二条　社会信用服务机构、行业协会商会以及其他企业事业单位等可以依法记录自身在生产经营和提供服务过程中产生和获取的市场信用信息。
鼓励社会信用服务机构、行业协会商会以及其他企业事业单位等在不违反国家保密规定、不损害公共利益，并取得社会信用主体的书面授权后，依法向市公共信用信息平台共享市场信用信息。
提供市场信用信息应当对其合法性、真实性、准确性负责。
-/

/- 第二款的共享鼓励条件。针对适用主体依法向市平台共享市场信用信息的情形，核对保密、公共利益和书面授权三项条件 -/
def sharingEncouraged (lawfulSharing compliesWithSecrecy protectsPublicInterest writtenAuthorization : Bool) : Bool :=
  lawfulSharing && compliesWithSecrecy && protectsPublicInterest && writtenAuthorization

theorem noEncouragementWithoutWrittenAuthorization (lawfulSharing compliesWithSecrecy protectsPublicInterest : Bool) :
    sharingEncouraged lawfulSharing compliesWithSecrecy protectsPublicInterest false = false := by
  simp [sharingEncouraged]

example : sharingEncouraged true true true true = true := by decide
example : sharingEncouraged true true true false = false := by decide

end LocalLaw.«福建省».«泉州市».«泉州市社会信用条例»
