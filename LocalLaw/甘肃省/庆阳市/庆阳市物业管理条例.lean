import Std

/- 《庆阳市物业管理条例》
庆阳市人民代表大会常务委员会 · 索引公布日 2022-06-29，施行日 2022-06-29
https://flk.npc.gov.cn/detail?id=ff80818181cdceb30181d2886f512148
-/

namespace LocalLaw.«甘肃省».«庆阳市».«庆阳市物业管理条例»

/- 原文
第二十一条　业主委员会未按照业主大会议事规则的规定组织召开业主大会定期会议，或者发生应当召开业主大会临时会议的情况，业主委员会不履行组织召开会议职责的，街道办事处或者乡（镇）人民政府应当指导督促居民委员会及时组织召开。
-/

/- 业主大会会议组织。漏开定期会议或未履行临时会议召集职责时，基层政府应指导督促居委会组织召开。 -/
def mustGuideMeeting (regularOmitted extraordinaryRequired extraordinaryOrganized : Bool) : Bool :=
  regularOmitted || (extraordinaryRequired && !extraordinaryOrganized)

theorem guidance_for_unorganized_extraordinary_meeting (regularOmitted : Bool) :
    mustGuideMeeting regularOmitted true false = true := by
  cases regularOmitted <;> decide

example : mustGuideMeeting true false false = true := by decide
example : mustGuideMeeting false true true = false := by decide

/- 原文
第三十四条　建设单位依法与物业服务人订立的前期物业服务合同约定的服务期限届满前，业主委员会或者业主与新物业服务人订立的物业服务合同生效的，前期物业服务合同终止。
-/

/- 前期物业服务合同提前终止。依法订立的前期合同期限届满前，业主委员会或者业主与新物业服务人订立的合同生效时，前期合同终止。 -/
def priorContractTerminates (lawfulPriorContract authorizedReplacement effectiveReplacement : Bool)
    (effectiveTime priorExpiry : Nat) : Bool :=
  lawfulPriorContract && authorizedReplacement && effectiveReplacement &&
    decide (effectiveTime < priorExpiry)

theorem ends_on_early_replacement (effectiveTime priorExpiry : Nat)
    (early : effectiveTime < priorExpiry) :
    priorContractTerminates true true true effectiveTime priorExpiry = true := by
  simp [priorContractTerminates, early]

example : priorContractTerminates true true true 4 5 = true := by decide
example : priorContractTerminates true true true 5 5 = false := by decide
example : priorContractTerminates true true false 4 5 = false := by decide

/- 原文
第五十条　物业服务人应当根据物业服务合同的约定，委托专门机构承担电梯、防雷装置、消防设施和器材等的养护、检测、维修以及清扫保洁、园林绿化、工程施工等专项服务，但不得将物业管理区域内的全部物业管理一并委托或者转交给其他单位或者个人。
电梯、压力容器等特种设备和消防器材、设施应当委托具备专业资质的检测机构进行定期检验检测，委托具备专业资质的维护保养机构负责日常维护、保养。
-/

/- 物业服务整体委托和转交限制。物业服务人不得将区域内的全部物业管理一并委托或转交给其他单位或个人。 -/
def prohibitedManagementDisposition
    (wholeAreaManagement entrusted transferred recipientIsOther : Bool) : Bool :=
  wholeAreaManagement && (entrusted || transferred) && recipientIsOther

theorem whole_management_transfer_prohibited (entrusted : Bool) :
    prohibitedManagementDisposition true entrusted true true = true := by
  cases entrusted <;> decide

example : prohibitedManagementDisposition true true false true = true := by decide
example : prohibitedManagementDisposition false true false true = false := by decide

/- 原文
第七十九条　违反本条例第六十三条第（五）项规定，损坏房屋承重结构，破坏房屋外貌，擅自改变房屋用途，由市、县（区）住房和城乡建设主管部门责令限期改正，恢复原状，按情节轻重，处一千元以上三万元以下罚款；造成他人损失的，应赔偿损失。
违反本条例第六十三条第（六）项规定，对房屋的内外承重墙、梁、柱、楼板、阳台、天台、屋面等进行违章凿、拆、搭占的，由市、县（区）住房和城乡建设主管部门责令限期改正，恢复原状，按情节轻重，处一千元以上三万元以下罚款；造成他人损失的，应赔偿损失。
违反本条例第六十三条第（七）项规定，存放不符合安全标准的易燃、易爆、剧毒、放射性危险物品和超过荷载的物品的，由相关职能部门责令限期改正，恢复原状，按情节轻重，处一千元以上三万元以下罚款；构成违反治安管理行为的，给予治安管理处罚；构成犯罪的，依法追究刑事责任；造成他人损失的，应赔偿损失。
违反本条例第六十三条第（八）项规定，利用房屋从事危害公共利益和侵害他人正当权益的活动的，由相关职能部门责令限期改正，恢复原状，按情节轻重，处一千元以上三万元以下罚款；构成违反治安管理行为的，给予治安管理处罚；构成犯罪的，依法追究刑事责任；造成他人损失的，应赔偿损失。
-/

/- 第六十三条第五项或第六项违规罚款幅度。第五项或第六项违规由市、县（区）住房和城乡建设主管部门按情节处罚，罚款范围含人民币一千元和三万元。 -/
def housingFineInStatutoryRange (violationItem fineYuan : Nat) : Bool :=
  (decide (violationItem = 5) || decide (violationItem = 6)) &&
    decide (1000 ≤ fineYuan ∧ fineYuan ≤ 30000)

theorem housing_fine_includes_upper_limit (violationItem : Nat)
    (applicable : violationItem = 5 ∨ violationItem = 6) :
    housingFineInStatutoryRange violationItem 30000 = true := by
  rcases applicable with rfl | rfl <;> decide

example : housingFineInStatutoryRange 5 1000 = true := by decide
example : housingFineInStatutoryRange 6 30001 = false := by decide
example : housingFineInStatutoryRange 5 999 = false := by decide

/- 原文
第八十条　业主以业主大会或者业主委员会的名义，从事违反法律、法规的活动，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，依法给予治安管理处罚。
-/

/- 违法使用业主大会或业主委员会名义的责任分流。业主以业主大会或业主委员会的名义从事违法活动时，依是否构成犯罪区分刑事追责与治安管理处罚。 -/
inductive NameMisuseConsequence where
  | outsideArticle
  | criminalAccountability
  | publicOrderPenalty
  deriving DecidableEq

def nameMisuseConsequence (owner namedBody unlawful criminal : Bool) : NameMisuseConsequence :=
  if owner && namedBody && unlawful then
    if criminal then .criminalAccountability else .publicOrderPenalty
  else .outsideArticle

theorem noncriminal_misuse_receives_public_order_penalty :
    nameMisuseConsequence true true true false = .publicOrderPenalty := by decide

example : nameMisuseConsequence true true true true = .criminalAccountability := by decide
example : nameMisuseConsequence true true false false = .outsideArticle := by decide

end LocalLaw.«甘肃省».«庆阳市».«庆阳市物业管理条例»
