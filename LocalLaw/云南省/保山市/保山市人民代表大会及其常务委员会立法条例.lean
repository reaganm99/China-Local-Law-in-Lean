import Std

/- 《保山市人民代表大会及其常务委员会立法条例》
保山市人民代表大会 · 索引公布日 2025-04-02，施行日 2025-04-02
https://flk.npc.gov.cn/detail?id=ff808181927f12760196577967d36895
-/

namespace LocalLaw.«云南省».«保山市».«保山市人民代表大会及其常务委员会立法条例»

/- 原文
第二条　市地方性法规的制定、修改和废止，适用本条例。
-/

/- 适用范围。市地方性法规制定、修改和废止适用本条例。 -/
def covered (city make amend repeal : Bool) : Bool :=
  city && (make || amend || repeal)

theorem coveredHolds : covered true false true false = true := by decide

example : covered true false true false = true := by decide
example : covered false false true false = false := by decide

/- 原文
第七条　市人民代表大会专门委员会、常务委员会工作委员会（以下统称有关委员会）依法行使审议、研究地方性法规案的职权。
-/

/- 委员会职权。市人大专门委员会及常委会工作委员会依法审议研究地方性法规案。 -/
def review (special working bill : Bool) : Bool :=
  bill && (special || working)

theorem reviewHolds : review false true true = true := by decide

example : review false true true = true := by decide
example : review true false false = false := by decide

/- 原文
第八条　常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排，未列入年度立法计划的地方性法规项目，一般不列入常务委员会会议议程。
-/

/- 会议议程。年度立法计划制约通常的议程安排。 -/
def ordinaryAgenda (listed entered : Bool) : Bool :=
  !entered || listed

theorem ordinaryAgendaHolds : ordinaryAgenda true true = true := by decide

example : ordinaryAgenda true true = true := by decide
example : ordinaryAgenda false true = false := by decide

/- 原文
第二十九条　常务委员会会议审议地方性法规案时，会议工作人员应当全面、准确地记录分组会议审议的意见，由常务委员会工作机构整理后，形成简报，发送常务委员会会议并分送法制委员会、法制工作委员会及其他有关委员会。
-/

/- 会议简报。记录须全面准确，经整理后发送会议及相关委员会。 -/
def briefing (full accurate arranged meeting legal legalWork other : Bool) : Bool :=
  full && accurate && arranged && meeting && legal && legalWork && other

theorem briefingHolds : briefing true true true true true true true = true := by decide

example : briefing true true true true true true true = true := by decide
example : briefing true true true true true false true = false := by decide

/- 原文
第三十八条　常务委员会会议对地方性法规案进行第三次审议或者多次审议时，由法制委员会作地方性法规草案修改情况的报告，由分组会议对地方性法规草案修改稿进行审议。
-/

/- 多次审议。第三次及以后由法制委员会报告，分组会议审议修改稿。 -/
def laterReview (later report groupReview : Bool) : Bool :=
  !later || (report && groupReview)

theorem laterReviewHolds : laterReview true true true = true := by decide

example : laterReview true true true = true := by decide
example : laterReview true true false = false := by decide

/- 原文
第四十一条　报请批准的地方性法规，省人民代表大会常务委员会审议、审查后退回修改的，由法制委员会或者有关委员会根据省人民代表大会常务委员会提出的修改意见进行审议、修改，提出报告，经主任会议决定，由市人民代表大会或者常务委员会审议通过后，重新报请批准。
-/

/- 修改后重报。依意见审议修改并报告，经主任会议决定及市级审议通过后重报。 -/
def resubmit (revised reported chair congress standing : Bool) : Bool :=
  revised && reported && chair && (congress || standing)

theorem resubmitHolds : resubmit true true true false true = true := by decide

example : resubmit true true true false true = true := by decide
example : resubmit true true false true false = false := by decide

/- 原文
第四十四条　市人民代表大会及其常务委员会制定的地方性法规的解释权属于常务委员会。常务委员会对地方性法规的解释同地方性法规具有同等效力。
-/

/- 法规解释。常委会对本市人大及常委会制定的地方性法规的解释具有同等效力。 -/
def equalEffect (cityLaw standingInterpretation : Bool) : Bool :=
  cityLaw && standingInterpretation

theorem equalEffectHolds : equalEffect true true = true := by decide

example : equalEffect true true = true := by decide
example : equalEffect true false = false := by decide

/- 原文
第五十一条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本市行政区域或者有关区域内实施。
-/

/- 区域协同立法。按协调发展需要与有关设区市或自治州协作，在本市或有关区域实施。 -/
def regional (need partner cooperation cityArea otherArea : Bool) : Bool :=
  need && partner && cooperation && (cityArea || otherArea)

theorem regionalHolds : regional true true true false true = true := by decide

example : regional true true true false true = true := by decide
example : regional true true true false false = false := by decide

/- 原文
第五十五条　本条例自公布之日起施行。
-/

/- 施行时间。当地档案记载公布日为2025年4月2日。 -/
def effectiveOn (date : Nat) : Bool :=
  decide (20250402 ≤ date)

theorem publicationBoundary : effectiveOn 20250401 = false ∧ effectiveOn 20250402 = true := by decide

example : effectiveOn 20250402 = true := by decide
example : effectiveOn 20250401 = false := by decide

end LocalLaw.«云南省».«保山市».«保山市人民代表大会及其常务委员会立法条例»
