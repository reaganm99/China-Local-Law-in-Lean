import Std

/- 《山西省永久性生态公益林保护条例》
山西省人民代表大会常务委员会 · 索引公布日 2021-07-29，施行日 2021-07-29
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017d0295123957e9
-/

namespace LocalLaw.«山西省».«本级».«山西省永久性生态公益林保护条例»

/- 原文
第十二条　在本条例第十条规定的林地范围内，集体所有的森林、林木和林地，个人所有的林木和使用的林地，拟划为永久性生态公益林的，在坚持生态优先的前提下，依法保护林权权利人的合法利益，经征得林权权利人的同意后，由县级人民政府林业主管部门与其签订协议，协议应当包括管护、经营、收益分配等内容。
-/

/- 第十条范围内拟划为永久性生态公益林的相关集体林权或个人林权。以生态优先为前提，保护合法利益并征得权利人同意，由县级林业主管部门签订载明指定事项的协议 -/
def designationAgreement
    (ecologyFirst protectsInterests consent countyForestry care management proceeds : Bool) : Bool :=
  ecologyFirst && protectsInterests && consent && countyForestry && care && management && proceeds

theorem agreementFailsWithoutConsent (e p c a m r : Bool) :
    designationAgreement e p false c a m r = false := by
  simp [designationAgreement]

example : designationAgreement true true true true true true true = true := by decide
example : designationAgreement true true false true true true true = false := by decide

/- 原文
第三十二条　在永久性生态公益林范围内，除法律法规禁止开发的区域外，在不改变林地用途、不破坏森林生态系统功能的前提下，经县级人民政府林业主管部门或者省、设区的市直属国有林管理机构同意，可以适度开展林下种植、养殖、森林游憩等非木质资源开发利用。
-/

/- 永久性生态公益林内适度开展非木质资源开发利用。法定禁止区域除外，须保持林地用途和生态系统功能，并取得县级林业主管部门或相应直属国有林管理机构同意 -/
def nonTimberUseEligible
    (prohibited sameLandUse ecosystemIntact countyApproval stateForestApproval : Bool) : Bool :=
  !prohibited && sameLandUse && ecosystemIntact && (countyApproval || stateForestApproval)

theorem eligibleWithStateForestApproval (countyApproval : Bool) :
    nonTimberUseEligible false true true countyApproval true = true := by
  simp [nonTimberUseEligible]

example : nonTimberUseEligible false true true false true = true := by decide
example : nonTimberUseEligible true true true true true = false := by decide

end LocalLaw.«山西省».«本级».«山西省永久性生态公益林保护条例»
