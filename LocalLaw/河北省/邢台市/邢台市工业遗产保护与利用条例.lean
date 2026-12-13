import Std

/- 《邢台市工业遗产保护与利用条例》
邢台市人民代表大会常务委员会 · 索引公布日 2019-12-18，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市工业遗产保护与利用条例»

/- 原文
第十八条　对于体现本市工业特色的工业遗存给予优先认定。
对具有一定历史影响的，小、多、散的工业遗存，可以以集群的形式予以认定。
-/

/- 第二款集群认定方式。具有一定历史影响并且小、多、散的工业遗存可以采用集群认定方式 -/
def clusterEligible (historical small numerous dispersed : Bool) : Bool :=
  historical && small && numerous && dispersed

theorem clusterNeedsHistoricalInfluence (historical : Bool) :
    clusterEligible historical true true true = historical := by cases historical <;> decide

example : clusterEligible true true true true = true := by decide
example : clusterEligible true true true false = false := by decide

/- 原文
第三十条　工业遗产核心物项损毁并无法修复，不再符合认定条件，需移出工业遗产名录的，按照程序报市人民政府批准后实施。原工业遗产所有权人及有关方面不得继续使用"邢台市工业遗产"字样和相关标志、标识。
-/

/- 名录移出程序。核心物项损毁且不能修复、遗产不再符合认定条件且需移出时，报经市人民政府批准后实施 -/
def removalMayProceed
    (coreDamaged repairable stillQualified removalNeeded cityApproved : Bool) : Bool :=
  coreDamaged && !repairable && !stillQualified && removalNeeded && cityApproved

theorem removalRequiresCityApproval (approved : Bool) :
    removalMayProceed true false false true approved = approved := by cases approved <;> decide

example : removalMayProceed true false false true true = true := by decide
example : removalMayProceed true true false true true = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市工业遗产保护与利用条例»


/- 《邢台市工业遗产保护与利用条例》
邢台市人民代表大会常务委员会 · 索引公布日 2019-12-18，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市工业遗产保护与利用条例».Extra19

/- 原文
第十九条　工业遗产集中成片、工业风貌保存完整、具有一定规模，能反映出某一历史时期或某种产业类型的典型风貌特色、有较高历史价值的区域，由市人民政府列为工业遗产保护区，进行整体保护和利用。
-/

/- 工业遗产保护区条件。集中成片、风貌完整、达到相当规模并具典型风貌和较高历史价值的区域由市政府列为保护区 -/
def industrialHeritageDesignation (clusteredHeritage intactCharacter sufficientScale representativeCharacter substantialHistoricalValue : Bool) : Bool :=
  clusteredHeritage && intactCharacter && sufficientScale && representativeCharacter && substantialHistoricalValue

theorem industrialHeritageDesignationBoundary :
    industrialHeritageDesignation true true true true true = true ∧ industrialHeritageDesignation true true true true false = false := by decide

example : industrialHeritageDesignation true true true true true = true := by decide
example : industrialHeritageDesignation true true true true false = false := by decide

/- 原文
第二十七条　禁止下列破坏或者危害工业遗产的行为：
1.  在工业遗产或者保护设施上涂污、刻划、张贴、攀登等行为；
（二）擅自移动、拆除、损坏保护标识、界桩和其他工业遗产保护设施等行为；
（三）擅自采矿、采砂、采石、取土、打井、挖建沟渠池塘等改变地形地貌的行为；
（四）擅自迁移、拆除工业遗产等行为；
（五）其他有损工业遗产保护的行为。
-/

/- 禁止擅自迁移或拆除工业遗产。未经允许不得迁移拆除工业遗产 -/
def industrialHeritageRelocationBan (industrialHeritage relocation demolition authorized : Bool) : Bool :=
  industrialHeritage && (relocation || demolition) && !authorized

theorem industrialHeritageRelocationBanBoundary :
    industrialHeritageRelocationBan true true true false = true ∧ industrialHeritageRelocationBan true true true true = false := by decide

example : industrialHeritageRelocationBan true true true false = true := by decide
example : industrialHeritageRelocationBan true true true true = false := by decide

/- 原文
第三十六条　鼓励和支持工业遗产所有权人将符合开放条件的工业遗产向公众开放。
-/

/- 鼓励所有权人开放符合条件的遗产。鼓励支持工业遗产所有权人将符合开放条件的遗产向公众开放 -/
def heritageOpeningEncouraged (industrialHeritageOwner meetsOpeningConditions publicAccess : Bool) : Bool :=
  industrialHeritageOwner && meetsOpeningConditions && publicAccess

theorem heritageOpeningEncouragedBoundary :
    heritageOpeningEncouraged true true true = true ∧ heritageOpeningEncouraged true true false = false := by decide

example : heritageOpeningEncouraged true true true = true := by decide
example : heritageOpeningEncouraged true true false = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市工业遗产保护与利用条例».Extra19
