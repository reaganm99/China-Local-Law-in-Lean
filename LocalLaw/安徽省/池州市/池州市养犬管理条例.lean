import Std

/- 《池州市养犬管理条例》
池州市人民代表大会常务委员会 · 索引公布日 2022-10-14，施行日 2022-10-14
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
-/

namespace LocalLaw.«安徽省».«池州市».«池州市养犬管理条例»

/- 原文
第三十一条　从事犬只养殖、销售、美容等经营活动的，应当符合有关法律、法规规定的条件，依法办理市场主体登记以及犬只防疫、检疫等手续，如实记录犬只的品种、数量和流向。
从事犬只经营活动，应当远离学校、居民小区等人群密集区域，不得干扰他人正常生活，不得影响公共秩序、市容环境卫生。
-/

/- 犬只经营的公共秩序与环境卫生义务。针对第二款，犬只经营须远离学校、居民小区等人群密集区域，且不得干扰正常生活或影响公共秩序、市容环境卫生。 -/
def dogBusinessPublicDuties
    (awayFromCrowds disruptsLife affectsOrder affectsSanitation : Bool) : Prop :=
  awayFromCrowds = true ∧ disruptsLife = false ∧
    affectsOrder = false ∧ affectsSanitation = false

theorem distanceDoesNotExcuseDisruption (affectsOrder affectsSanitation : Bool) :
    ¬ dogBusinessPublicDuties true true affectsOrder affectsSanitation := by
  intro duties
  have noDisruption : true = false := duties.2.1
  cases noDisruption

example : dogBusinessPublicDuties true false false false := by
  unfold dogBusinessPublicDuties
  decide
example : ¬ dogBusinessPublicDuties true false false true := by
  unfold dogBusinessPublicDuties
  decide

/- 原文
第三十六条　违反本条例第二十条第一项、第二项规定，在住宅共有、小区公共区域饲养犬只或者养犬干扰他人正常生活的,由公安部门处警告；警告后不改正的，处二百元以上五百元以下罚款。
违反本条例第二十条第三项规定，养犬人放任犬只恐吓他人的，由公安部门处二百元以上五百元以下罚款。
-/

/- 违法养犬警告及罚款。在住宅共有、小区公共区域饲养犬只或者养犬干扰他人正常生活的，由公安部门处警告，警告后不改正才触发罚款。放任犬只恐吓他人独立触发罚款。两种罚款的额度均为二百元以上五百元以下。 -/
def dogKeepingWarningTrigger (keptInSharedArea disruptsLife : Bool) : Bool :=
  keptInSharedArea || disruptsLife

def dogKeepingFineTrigger
    (keptInSharedArea disruptsLife warned corrected allowedIntimidation : Bool) : Bool :=
  allowedIntimidation ||
    (dogKeepingWarningTrigger keptInSharedArea disruptsLife && warned && !corrected)

def dogKeepingFineWithinRange (fineTriggered : Bool) (yuan : Nat) : Prop :=
  fineTriggered = true ∧ 200 ≤ yuan ∧ yuan ≤ 500

theorem triggeredFineIncludesBothEndpoints
    (keptInSharedArea disruptsLife warned corrected allowedIntimidation : Bool)
    (triggered :
      dogKeepingFineTrigger keptInSharedArea disruptsLife warned corrected allowedIntimidation = true) :
    dogKeepingFineWithinRange
      (dogKeepingFineTrigger keptInSharedArea disruptsLife warned corrected allowedIntimidation) 200 ∧
    dogKeepingFineWithinRange
      (dogKeepingFineTrigger keptInSharedArea disruptsLife warned corrected allowedIntimidation) 500 :=
  ⟨⟨triggered, by decide, by decide⟩, ⟨triggered, by decide, by decide⟩⟩

example : dogKeepingFineWithinRange (dogKeepingFineTrigger true false true false false) 200 := by
  unfold dogKeepingFineWithinRange
  decide
example : ¬ dogKeepingFineWithinRange (dogKeepingFineTrigger true false true true false) 200 := by
  unfold dogKeepingFineWithinRange
  decide
example : dogKeepingFineWithinRange (dogKeepingFineTrigger false false false false true) 500 := by
  unfold dogKeepingFineWithinRange
  decide
example : ¬ dogKeepingFineWithinRange (dogKeepingFineTrigger false false false false true) 501 := by
  unfold dogKeepingFineWithinRange
  decide

end LocalLaw.«安徽省».«池州市».«池州市养犬管理条例»


/- 《池州市养犬管理条例》
池州市人民代表大会常务委员会 · 索引公布日 2022-10-14，施行日 2022-10-14
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
-/

namespace LocalLaw.«安徽省».«池州市».«池州市养犬管理条例».Extra9

/- 原文
第九条　养犬依法实行狂犬病免疫制度。犬龄满三个月或者免疫间隔期满前，养犬人应当携带犬只到动物诊疗机构接种狂犬病疫苗，取得狂犬病免疫证。
犬只经营机构、养犬人发现犬只感染或者疑似感染狂犬病等疫病的，应当按照动物防疫有关规定立即报告农业农村等部门处理，并采取隔离等控制措施，不得瞒报、谎报、迟报、漏报，不得擅自转移、出售。
狂犬病疫苗和免疫接种费用由养犬人承担。
-/

/- 仅第三款费用承担。狂犬病疫苗费用和免疫接种费用均由养犬人承担 -/
inductive Payer where
  | keeper
  | other
  deriving DecidableEq

def costAllocation (vaccinePayer administrationPayer : Payer) : Prop :=
  vaccinePayer = .keeper ∧ administrationPayer = .keeper

theorem costAllocation_iff_keeperPaysBoth (vaccinePayer administrationPayer : Payer) :
    costAllocation vaccinePayer administrationPayer ↔
      (vaccinePayer, administrationPayer) = (Payer.keeper, Payer.keeper) := by
  simp [costAllocation]

example : costAllocation .keeper .keeper := by
  unfold costAllocation
  decide

example : ¬ costAllocation .keeper .other := by
  unfold costAllocation
  decide

example : ¬ costAllocation .other .keeper := by
  unfold costAllocation
  decide

/- 原文
第十八条　农业农村和公安部门应当为犬只狂犬病免疫、养犬登记提供便民服务，犬只狂犬病免疫和养犬登记应当在同一场所办理。
-/

/- 全条行政便民服务与同场办理。农业农村和公安部门应当为狂犬病免疫和养犬登记提供便民服务，两项业务应在同一场所办理 -/
def serviceArrangement {Venue : Type} (agricultureService policeService : Bool)
    (immunizationVenue registrationVenue : Venue) : Prop :=
  agricultureService = true ∧ policeService = true ∧
    immunizationVenue = registrationVenue

theorem serviceArrangement_iff_sameVenue {Venue : Type}
    (immunizationVenue registrationVenue : Venue) :
    serviceArrangement true true immunizationVenue registrationVenue ↔
      immunizationVenue = registrationVenue := by
  simp [serviceArrangement]

example : serviceArrangement true true 1 1 := by
  unfold serviceArrangement
  decide

example : ¬ serviceArrangement true true 1 2 := by
  unfold serviceArrangement
  decide

example : ¬ serviceArrangement true false 1 1 := by
  unfold serviceArrangement
  decide

end LocalLaw.«安徽省».«池州市».«池州市养犬管理条例».Extra9
