import Std

/- 《衡阳市机动车停车管理条例》
衡阳市人民代表大会常务委员会 · 索引公布日 2022-12-21，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
-/

namespace LocalLaw.«湖南省».«衡阳市».«衡阳市机动车停车管理条例»

/- 原文
第九条　市、县（市）、南岳区人民政府自然资源主管部门应当会同城市管理、公安机关交通管理、住房和城乡建设等部门，根据城市交通发展情况和停车需求，制定建设项目停车设施配建标准，报本级人民政府批准后实施，并向社会公布。
市、县（市）、南岳区人民政府自然资源主管部门应当对停车设施配建标准每三年评估一次，根据评估情况进行调整，并按照前款规定报批和公布。
-/

/- 停车设施配建标准的评估与调整。以三年为评估周期，按评估情况调整的标准按规定报批，获批后实施并公布。 -/
def standardReviewDue (elapsedYears : Nat) : Bool :=
  decide (3 ≤ elapsedYears)

def revisedStandardReady (approvedBySameLevelGovernment published : Bool) : Bool :=
  approvedBySameLevelGovernment && published

theorem assessmentAndRevisionDue (years : Nat) (h : 3 ≤ years)
    (published : Bool) :
    standardReviewDue years = true ∧ revisedStandardReady false published = false := by
  simp [standardReviewDue, revisedStandardReady, h]

example : standardReviewDue 3 && revisedStandardReady true true = true := by decide
example : standardReviewDue 2 = false := by decide
example : revisedStandardReady true false = false := by decide

/- 原文
第十四条　下列公共场所停车设施未达到配建标准的，应当在改建、扩建时补建：
（一）火车站、机场、客运站等交通枢纽；
（二）学校、医院、体育（场）馆、影（剧）院、图书馆、展览馆和博物馆；
（三）公园、旅游景点；
（四）集贸市场、商业街区、大中型商场和商务办公场所;
（五）应当补建停车设施的其他场所。
-/

/- 公共场所停车设施补建条件。所列公共场所停车设施低于配建标准的，在改建或扩建时须补建。 -/
def parkingSupplementRequired
    (coveredPublicPlace meetsStandard rebuilding expanding : Bool) : Bool :=
  coveredPublicPlace && !meetsStandard && (rebuilding || expanding)

theorem expansionTriggersSupplement (rebuilding : Bool) :
    parkingSupplementRequired true false rebuilding true = true := by
  simp [parkingSupplementRequired]

example : parkingSupplementRequired true false true false = true := by decide
example : parkingSupplementRequired true true false true = false := by decide
example : parkingSupplementRequired true false false false = false := by decide

/- 原文
第十五条　新建交通客运场站、医院、学校、大型商场及其他客流集中的公共场所，应当设置临时落客区，用于机动车临时停靠上下乘客，并明示临时停靠时长。
改建、扩建前款规定场所，具备条件的应当设置临时落客区。
-/

/- 公共场所临时落客区。条文所列场所新建时须设置临时落客区并明示临时停靠时长；改建、扩建时具备条件的须设置。 -/
def dropOffZoneRequired
    (coveredVenue newBuild rebuilding expanding feasible : Bool) : Bool :=
  coveredVenue && (newBuild || ((rebuilding || expanding) && feasible))

def newVenueDropOffCompliant
    (coveredVenue newBuild zoneProvided durationDisplayed : Bool) : Bool :=
  !(coveredVenue && newBuild) || (zoneProvided && durationDisplayed)

theorem newVenueNeedsSignAndZone (zoneProvided durationDisplayed : Bool) :
    newVenueDropOffCompliant true true zoneProvided durationDisplayed = true ↔
      zoneProvided = true ∧ durationDisplayed = true := by
  simp [newVenueDropOffCompliant]

example : dropOffZoneRequired true false false true true = true := by decide
example : dropOffZoneRequired true false true false false = false := by decide
example : newVenueDropOffCompliant true true true false = false := by decide

end LocalLaw.«湖南省».«衡阳市».«衡阳市机动车停车管理条例»


/- 《衡阳市机动车停车管理条例》
衡阳市人民代表大会常务委员会 · 索引公布日 2022-12-21，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185864b3fa41acc
-/

namespace LocalLaw.«湖南省».«衡阳市».«衡阳市机动车停车管理条例».Extra36

/- 原文
第三十六条　违反本条例第十三条规定,建设单位未按照配建标准建设停车设施的,由自然资源主管部门依照《中华人民共和国城乡规划法》《湖南省实施\<中华人民共和国城乡规划法\>办法》等法律、法规处理。
-/

/- 建设单位违反第十三条配建要求时的处理职责。建设单位违反第十三条而未按配建标准建设停车设施，由自然资源主管部门依有关法律法规处理。具体处理方式以相关规范为依据。 -/
def naturalResourcesHandlingRequired (isDeveloper violatesArticle13Standard : Bool) :
    Bool :=
  isDeveloper && violatesArticle13Standard

theorem noncompliantDeveloperTriggersHandling :
    naturalResourcesHandlingRequired true true = true := rfl

example : naturalResourcesHandlingRequired true false = false := by decide
example : naturalResourcesHandlingRequired false true = false := by decide

end LocalLaw.«湖南省».«衡阳市».«衡阳市机动车停车管理条例».Extra36
