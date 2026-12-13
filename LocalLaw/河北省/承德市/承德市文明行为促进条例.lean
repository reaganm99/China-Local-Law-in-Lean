import Std

/- 《承德市文明行为促进条例》
承德市人民代表大会常务委员会 · 索引公布日 2021-12-01，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
-/

namespace LocalLaw.«河北省».«承德市».«承德市文明行为促进条例»

/- 原文
第十四条　鼓励和支持公民参加志愿服务活动和依法设立各类志愿服务组织，所在单位应当为志愿者和志愿服务组织开展志愿服务提供便利和保障。
-/

/- 第十四条所在单位的志愿服务支持义务。志愿者或志愿服务组织开展志愿服务时，所在单位应同时提供便利和保障 -/
inductive VolunteerBeneficiary where
  | volunteer
  | volunteerOrganization
  | other

def volunteerSupportSatisfied (beneficiary : VolunteerBeneficiary)
    (conductsService convenience safeguards : Bool) : Bool :=
  match beneficiary with
  | .other => true
  | .volunteer | .volunteerOrganization =>
    !conductsService || (convenience && safeguards)

theorem volunteerSupportRequiresSafeguards
    (beneficiary : VolunteerBeneficiary)
    (covered : beneficiary = .volunteer ∨ beneficiary = .volunteerOrganization)
    (safeguards : Bool) :
    volunteerSupportSatisfied beneficiary true true safeguards = safeguards := by
  rcases covered with h | h <;> rw [h] <;> rfl

example : volunteerSupportSatisfied .volunteer true true true = true := by decide
example : volunteerSupportSatisfied .volunteerOrganization true true false = false := by decide

/- 原文
第三十五条　违反本条例第九条第（五）项规定，携犬出户不束犬链，携带导盲犬以外的犬只进入公共场所或乘坐公共交通工具的，由公安机关或者县级以上人民政府确定的其他行政主管部门处警告，并处五十元以上二百元以下罚款；携犬出户未及时清理犬只粪便的，责令改正，拒不改正的，处五十元以上二百元以下罚款；
违反本条例第九条第（六）项规定，在居民区楼道内堆放物料及其他物品，影响他人生活的，由县级以上人民政府确定的行政主管部门责令改正，拒不改正的，处五十元以上二百元以下罚款；
违反本条例第九条第（七）项规定，从建筑物、构筑物内向城市公共管理空间抛掷物品的，由城市管理或者县级以上人民政府确定的其他行政主管部门责令改正，并处五十元以上二百元以下罚款。
-/

/- 第三十五条第二款居民区楼道堆放物品的罚款。楼道堆放影响他人生活且拒不改正时，罚款为五十元以上二百元以下 -/
def corridorFineAuthorized
    (cluttersResidentialCorridor affectsOthers refusesCorrection : Bool)
    (yuan : Nat) : Prop :=
  cluttersResidentialCorridor = true ∧ affectsOthers = true ∧
    refusesCorrection = true ∧ 50 ≤ yuan ∧ yuan ≤ 200

theorem corridorFineRequiresRefusalAndRange (refusesCorrection : Bool) (yuan : Nat) :
    corridorFineAuthorized true true refusesCorrection yuan ↔
      refusesCorrection = true ∧ 50 ≤ yuan ∧ yuan ≤ 200 := by
  simp [corridorFineAuthorized]

example : corridorFineAuthorized true true true 200 := by
  unfold corridorFineAuthorized
  decide
example : ¬ corridorFineAuthorized true true false 100 := by
  unfold corridorFineAuthorized
  decide
example : ¬ corridorFineAuthorized true true true 201 := by
  unfold corridorFineAuthorized
  decide

end LocalLaw.«河北省».«承德市».«承德市文明行为促进条例»


/- 《承德市文明行为促进条例》
承德市人民代表大会常务委员会 · 索引公布日 2021-12-01，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
-/

namespace LocalLaw.«河北省».«承德市».«承德市文明行为促进条例».Extra16

/- 原文
第十六条　鼓励无偿献血和自愿捐献造血干细胞、遗体及器官，无偿献血者及其配偶、父母、子女在使用血液时，依法保障合法权益。
-/

/- 无偿献血者及其家属的权益主体。按无偿献血者与用血人的关系识别依法保障的主体范围。 -/
inductive RelationToDonor where
  | donor | spouse | parent | child | other

def bloodUseRightsClause (unpaidDonation usesBlood : Bool) (relation : RelationToDonor) : Bool :=
  unpaidDonation && usesBlood &&
    (match relation with
     | .donor | .spouse | .parent | .child => true
     | .other => false)

theorem donorsChildCovered : bloodUseRightsClause true true .child = true := rfl

example : bloodUseRightsClause true true .spouse = true := rfl
example : bloodUseRightsClause true true .other = false := rfl

end LocalLaw.«河北省».«承德市».«承德市文明行为促进条例».Extra16
