import Std

/- 《阳泉市文明行为促进条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-07
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市文明行为促进条例»

/- 原文
第三十一条　在依法查处不文明行为时，行政执法人员有权要求行为人提供个人真实身份信息，行为人应当予以配合。
-/

/- 依法查处不文明行为时的真实身份信息要求。执法人员在依法查处不文明行为时可以要求真实身份信息。提出该要求时，行为人应当配合。 -/
def canRequestTrueIdentity (lawfulInvestigation uncivilConduct : Bool) : Bool :=
  lawfulInvestigation && uncivilConduct

def mustCooperateWithIdentityRequest (lawfulInvestigation uncivilConduct requestMade : Bool) : Bool :=
  canRequestTrueIdentity lawfulInvestigation uncivilConduct && requestMade

theorem lawfulInvestigationRequestRequiresCooperation :
    canRequestTrueIdentity true true = true ∧ mustCooperateWithIdentityRequest true true true = true := by
  decide

example : mustCooperateWithIdentityRequest true true true = true := by decide
example : mustCooperateWithIdentityRequest true true false = false := by decide
example : mustCooperateWithIdentityRequest false true true = false := by decide

/- 原文
第三十六条　违反本条例规定的文明行为规范应当受到行政处罚，但行为人主动消除或者减轻违法行为危害后果的，应当依法从轻或者减轻行政处罚。
-/

/- 行政处罚从轻或减轻的条件。违反文明行为规范本应受行政处罚，且行为人主动消除或者减轻危害后果时，应依法从轻或者减轻。 -/
def mustMitigatePenalty (punishable activelyEliminated activelyReduced : Bool) : Bool :=
  punishable && (activelyEliminated || activelyReduced)

theorem activeReductionTriggersMitigation (activelyEliminated : Bool) :
    mustMitigatePenalty true activelyEliminated true = true := by
  cases activelyEliminated <;> decide

example : mustMitigatePenalty true true false = true := by decide
example : mustMitigatePenalty true false false = false := by decide
example : mustMitigatePenalty false true false = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市文明行为促进条例»


/- 《阳泉市文明行为促进条例》
阳泉市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-07
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819fd8101f0d
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市文明行为促进条例».Extra11

/- 原文
第十一条　支持、鼓励下列弘扬社会正气，倡导文明风尚的行为：
（一）无偿献血，自愿捐献人体细胞、人体组织和人体器官；
（二）参与见义勇为、抢险救灾救人，依法制止违法犯罪行为；
（三）参与扶贫、济困、扶老、救孤、助学、赈灾、医疗救助等公益活动和志愿服务活动；
（四）关爱帮助残疾人，爱护残疾人专用设施；
（五）关怀、尊重军人军属；
（六）其他弘扬社会正气，倡导文明风尚的文明行为。
-/

/- 公益与志愿服务的鼓励范围。支持鼓励救困扶老助学赈灾等公益活动及志愿服务 -/
def charitableActivityEncouraged (publicWelfareActivity volunteerActivity : Bool) : Bool :=
  publicWelfareActivity || volunteerActivity

theorem charitableActivityEncouragedBoundary :
    charitableActivityEncouraged true true = true ∧ charitableActivityEncouraged false false = false := by decide

example : charitableActivityEncouraged true true = true := by decide
example : charitableActivityEncouraged false false = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市文明行为促进条例».Extra11
