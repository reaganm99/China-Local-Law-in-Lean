import Std

/- 《荆州市文明行为促进条例》
荆州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
-/

namespace LocalLaw.«湖北省».«荆州市».«荆州市文明行为促进条例»

/- 原文
第八条　公民应当维护公共环境卫生、爱护公共设施：
（一）不随地吐痰，不随地大小便，不乱扔果皮纸屑等废弃物，不乱发小广告；
（二）不在树木、地面、建筑物、构筑物等公共设施和文物古迹上刻画、涂写、张贴；
（三）开展广场舞等户外活动应当合理使用场地、器材和音响设施，不噪声扰民；
（四）不攀折花木，不占用、不毁坏公共绿地；
（五）不高空抛物。
-/

/- 第三项户外活动规范。户外活动应合理使用场地、器材、音响设施，且不得噪声扰民。 -/
def outdoorActivityCompliant (venue equipment audio disturbingNoise : Bool) : Bool :=
  venue && equipment && audio && !disturbingNoise

theorem disturbingNoiseFails :
    outdoorActivityCompliant true true true true = false := rfl

example : outdoorActivityCompliant true true true false = true := by decide
example : outdoorActivityCompliant true false true false = false := by decide

/- 原文
第三十九条　违反本条例规定，应当受到罚款行政处罚的，行为人可以向相关执法部门申请参加社会服务，经执法部门同意并完成相应社会服务的，可以依法从轻、减轻或者免除处罚。
-/

/- 社会服务后的裁量条件。对依法应受罚款的行为，经申请、执法部门同意并完成相应社会服务时，可以依法从轻、减轻或者免除处罚。 -/
def socialServiceReliefAvailable (fineApplicable applied approved completed : Bool) : Bool :=
  fineApplicable && applied && approved && completed

theorem approvalNeededForRelief (completed : Bool) :
    socialServiceReliefAvailable true true false completed = false := rfl

example : socialServiceReliefAvailable true true true true = true := by decide
example : socialServiceReliefAvailable true true true false = false := by decide

end LocalLaw.«湖北省».«荆州市».«荆州市文明行为促进条例»


/- 《荆州市文明行为促进条例》
荆州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04758fe2f7540
-/

namespace LocalLaw.«湖北省».«荆州市».«荆州市文明行为促进条例».Extra13

/- 原文
第十三条　鼓励公民无偿献血，捐献造血干细胞、遗体和人体器官。
-/

/- 鼓励事项。鼓励公民无偿献血及捐献造血干细胞、遗体、人体器官。 -/
inductive JingzhouDonationKind where
  | blood | hematopoieticStemCells | body | humanOrgans | other
def jingzhouEncouragesDonation (citizen unpaidBlood : Bool) (kind : JingzhouDonationKind) : Bool :=
  citizen && match kind with
  | .blood => unpaidBlood
  | .hematopoieticStemCells | .body | .humanOrgans => true
  | .other => false
theorem jingzhouUnpaidBloodDonationIff (citizen unpaidBlood : Bool) :
    jingzhouEncouragesDonation citizen unpaidBlood .blood = true ↔ citizen = true ∧ unpaidBlood = true := by
  simp [jingzhouEncouragesDonation, Bool.and_eq_true]
example : jingzhouEncouragesDonation true true .blood = true := by decide
example : jingzhouEncouragesDonation true false .blood = false := by decide

/- 原文
第三十三条　对公民无偿献血、捐献造血干细胞、遗体和人体器官的，其本人和配偶、子女、父母在临床用血、人体组织及器官移植等方面，应当获得优先、优惠待遇。
-/

/- 优先优惠主体及事项。规定捐献者本人、配偶、子女、父母在临床用血、人体组织及器官移植等方面应获得优先和优惠待遇。 -/
inductive JingzhouDonorRelation where
  | donor | spouse | child | parent | other
  deriving DecidableEq
inductive JingzhouPreferenceDomain where
  | clinicalBloodUse | humanTissueTransplant | organTransplant | similarMatter | unrelated
  deriving DecidableEq
def jingzhouDonationPriority (qualifyingDonation : Bool) (relation : JingzhouDonorRelation)
    (domain : JingzhouPreferenceDomain) : Bool :=
  qualifyingDonation && (relation != .other) && (domain != .unrelated)
theorem jingzhouDonorFamilyPriority (qualifyingDonation : Bool) :
    jingzhouDonationPriority qualifyingDonation .child .clinicalBloodUse = true ↔ qualifyingDonation = true := by
  cases qualifyingDonation <;> decide
example : jingzhouDonationPriority true .parent .organTransplant = true := by decide
example : jingzhouDonationPriority true .other .organTransplant = false := by decide

end LocalLaw.«湖北省».«荆州市».«荆州市文明行为促进条例».Extra13
