import Std

/- 《巴彦淖尔市农药污染防治条例》
巴彦淖尔市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
-/

namespace LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市农药污染防治条例»

/- 原文
第十二条　市、旗县区人民政府农牧、林业草原主管部门及所属的技术推广机构应当指导农药使用者按照有关规定使用农药，防止环境污染、农药中毒和药害事故发生。
-/

/- 主管部门和技术推广机构的指导职责。市、旗县区农牧和林业草原主管部门及其所属的技术推广机构承担合规指导职责。 -/
inductive GuidanceOffice where
  | agriculture | forestryGrassland | other
  deriving DecidableEq

inductive GuidanceActor where
  | department (office : GuidanceOffice)
  | affiliatedExtensionBody (office : GuidanceOffice)
  | unaffiliatedBody

def mustProvideComplianceGuidance : GuidanceActor → Bool
  | .department office | .affiliatedExtensionBody office => office != .other
  | .unaffiliatedBody => false

theorem extension_guidance_depends_on_affiliation (office : GuidanceOffice) :
    mustProvideComplianceGuidance (.affiliatedExtensionBody office) =
      mustProvideComplianceGuidance (.department office) := rfl

example : mustProvideComplianceGuidance (.affiliatedExtensionBody .forestryGrassland) = true := by decide
example : mustProvideComplianceGuidance (.affiliatedExtensionBody .other) = false := by decide

/- 原文
第三十二条　市、旗县区人民政府农牧主管部门对辖区内农药的生产、经营、使用及其包装废弃物回收进行定期和不定期监督、检查，必要时按照规定抽取样品和索取有关资料，有关单位和个人不得拒绝和隐瞒。
-/

/- 农牧主管部门对辖区活动的监督检查权责。市、旗县区农牧主管部门对辖区内法定活动实施定期和不定期检查，必要时依规索取资料。 -/
inductive RegulatedMatter where
  | production | business | use | packagingRecovery | other
  deriving DecidableEq

def withinInspectionRemit (inJurisdiction : Bool) (matter : RegulatedMatter) : Bool :=
  inJurisdiction && (matter != .other)

def mayRequestRecords (inJurisdiction : Bool) (matter : RegulatedMatter)
    (necessary followsRules : Bool) : Bool :=
  withinInspectionRemit inJurisdiction matter && necessary && followsRules

theorem request_records_requires_local_matter_and_necessity
    (inJurisdiction : Bool) (matter : RegulatedMatter) (necessary followsRules : Bool)
    (h : mayRequestRecords inJurisdiction matter necessary followsRules = true) :
    inJurisdiction = true ∧ matter ≠ .other ∧ necessary = true ∧ followsRules = true := by
  cases inJurisdiction <;> cases matter <;> cases necessary <;> cases followsRules <;>
    simp_all [mayRequestRecords, withinInspectionRemit]

example : mayRequestRecords true .packagingRecovery true true = true := by decide
example : mayRequestRecords true .packagingRecovery false true = false := by decide
example : mayRequestRecords false .production true true = false := by decide

end LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市农药污染防治条例»


/- 《巴彦淖尔市农药污染防治条例》
巴彦淖尔市人民代表大会常务委员会 · 索引公布日 2026-08-07，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572aa7383bbf
-/

namespace LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市农药污染防治条例».Extra6

/- 原文
第六条　为了做到农药污染源可追溯，农药经营依法实行许可制度，但经营卫生用农药的除外。
-/

/- 经营许可适用范围。经营农药适用许可要求，经营卫生用农药除外 -/
def pesticideBusinessLicenseRequired (sellingPesticides publicHealthUse : Bool) : Bool :=
  sellingPesticides && !publicHealthUse

theorem public_health_products_exempt :
    pesticideBusinessLicenseRequired true true = false := rfl

example : pesticideBusinessLicenseRequired true false = true := rfl
example : pesticideBusinessLicenseRequired false false = false := rfl

/- 原文
第九条　农药经营者应当向农药使用者询问病虫害发生情况并科学推荐农药，必要时应当实地查看病虫害发生情况，并正确说明农药的使用范围、使用方法、剂量、中毒急救措施、可能造成的污染和其他注意事项，不得误导农药使用者。
-/

/- 经营者咨询与说明义务。经营者须询问、科学推荐、在必要时实地查看、正确说明且不得误导 -/
def pesticideAdviceCompliant
    (asked recommended visitRequired visited correctlyExplained misled : Bool) : Bool :=
  asked && recommended && (!visitRequired || visited) && correctlyExplained && !misled

theorem required_visit_cannot_be_omitted (asked recommended explained misled : Bool) :
    pesticideAdviceCompliant asked recommended true false explained misled = false := by
  cases asked <;> cases recommended <;> rfl

example : pesticideAdviceCompliant true true false false true false = true := rfl
example : pesticideAdviceCompliant true true true true true true = false := rfl

/- 原文
第十七条　专业化病虫害防治服务组织开展农作物病虫害预防控制航空作业应当采取下列措施，避免环境污染和药害事故发生：
（一）优先使用绿色防控技术和先进施药机械以及安全、高效、低毒、低残留农药。
（二）在作业前充分查看施药地块周边敏感作物。
（三）按照国家有关规定，在作业三日前向相邻地块种植者通知或者公告作业范围、时间、施药种类以及注意事项。突发性、爆发性病虫害防治应当及时通知或者公告上述事项。
-/

/- 相邻种植者的通知或公告。常规情形须提前至少三日告知，突发或暴发情形须及时告知 -/
def aerialOperationNoticeCompliant
    (emergency notifiedOrAnnounced complete timely : Bool) (leadDays : Nat) : Bool :=
  notifiedOrAnnounced && complete && (if emergency then timely else decide (3 ≤ leadDays))

theorem two_days_insufficient_for_ordinary_notice (timely : Bool) :
    aerialOperationNoticeCompliant false true true timely 2 = false := rfl

example : aerialOperationNoticeCompliant false true true false 3 = true := rfl
example : aerialOperationNoticeCompliant true true true true 0 = true := rfl
example : aerialOperationNoticeCompliant true true false true 0 = false := rfl

/- 原文
第二十一条　专业化病虫害防治服务组织、从事农产品生产的农民专业合作社或者个人等农药使用者应当妥善收集农药包装废弃物，及时交回农药经营者或者回收服务机构。
农药使用者在配制农药过程中应当通过反复清洗等方式减少、清除农药包装废弃物内的残留农药。
-/

/- 包装废弃物收集和交回。农药使用者应妥善收集并及时交回经营者或回收服务机构 -/
def pesticidePackagingReturnCompliant
    (properlyCollected timely returnedToDealer returnedToCollectionService : Bool) : Bool :=
  properlyCollected && timely && (returnedToDealer || returnedToCollectionService)

theorem dealer_is_valid_return_recipient (returnedToCollectionService : Bool) :
    pesticidePackagingReturnCompliant true true true returnedToCollectionService = true := rfl

example : pesticidePackagingReturnCompliant true true false true = true := rfl
example : pesticidePackagingReturnCompliant true false true false = false := rfl

end LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市农药污染防治条例».Extra6
