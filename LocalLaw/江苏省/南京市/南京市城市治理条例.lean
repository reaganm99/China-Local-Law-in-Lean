import Std

/- 《南京市城市治理条例》
南京市人民代表大会常务委员会 · 索引公布日 2012-12-10
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
-/

namespace LocalLaw.«江苏省».«南京市».«南京市城市治理条例»

/- 原文
第七十二条　城市管理相关部门依法实施行政执法，当事人应当予以配合。城市管理相关部门应当根据违法行为的不同性质和危害后果，采取与达到行政目的相适应的行政执法方式，优先采用教育、劝诫、疏导等手段。当事人违法情节轻微，经教育后自觉履行法定义务，并且未造成危害后果的，可以不采取行政强制措施、不实施行政处罚。
-/

/- 轻微违法的行政执法。违法情节轻微、经教育后自觉履行法定义务且未造成危害后果时，可以不采取行政强制措施、不实施行政处罚。 -/
def mayOmitCoercionAndPenalty (minor voluntarilyCompliedAfterEducation harm : Bool) : Bool :=
  minor && voluntarilyCompliedAfterEducation && !harm

theorem harm_blocks_discretion (minor complied : Bool) :
    mayOmitCoercionAndPenalty minor complied true = false := by
  cases minor <;> cases complied <;> decide

example : mayOmitCoercionAndPenalty true true false = true := by decide
example : mayOmitCoercionAndPenalty true false false = false := by decide

/- 原文
第八十三条　城市管理相关部门及其工作人员的执法行为存在过错，致使公共利益或者公民、法人、其他组织的合法权益受到严重损害，造成恶劣社会影响的，城市管理相关部门及其工作人员应当通过报纸、电视、广播、网络等媒体公开道歉。
-/

/- 执法过错引起的公开道歉。执法过错致使公共利益或者有关主体的合法权益受到严重损害，并造成恶劣社会影响时，应通过媒体公开道歉。 -/
def mustApologizeThroughMedia
    (enforcementFault seriousPublicHarmCaused seriousRightsHarmCaused adverseSocialImpact : Bool) : Bool :=
  enforcementFault && (seriousPublicHarmCaused || seriousRightsHarmCaused) && adverseSocialImpact

theorem public_interest_harm_suffices (rightsHarm : Bool) :
    mustApologizeThroughMedia true true rightsHarm true = true := by
  cases rightsHarm <;> decide

example : mustApologizeThroughMedia true false true true = true := by decide
example : mustApologizeThroughMedia true true true false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市城市治理条例»
