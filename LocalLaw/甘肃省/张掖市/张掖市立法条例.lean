import Std

/- 《张掖市立法条例》
张掖市人民代表大会 · 索引公布日 2024-06-12，施行日 2024-06-12
https://flk.npc.gov.cn/detail?id=ff808181907350630190919604607725
-/

namespace LocalLaw.«甘肃省».«张掖市».«张掖市立法条例»

/- 原文
第二条　市人民代表大会及其常务委员会制定、修改、解释和废止地方性法规以及市人民政府规章的备案审查等相关立法活动，适用本条例。
-/

/- 市级立法活动。市政府规章备案审查属于条例适用范围。 -/
def applies (localLegislation filingReview : Bool) : Bool := localLegislation || filingReview
theorem applies_boundary (l : Bool) : applies l true = true := by cases l <;> decide
example : applies false true = true := by decide
example : applies false false = false := by decide

/- 原文
第七条　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
-/

/- 区域协同立法机制。区域协调发展需要下可会同有关市建立机制。 -/
def jointMechanism (regionalNeed coordination : Bool) : Bool := regionalNeed && coordination
theorem jointMechanism_boundary (n : Bool) : jointMechanism n false = false := by cases n <;> decide
example : jointMechanism true true = true := by decide
example : jointMechanism true false = false := by decide

/- 原文
第十五条　法规起草工作职责划分：
（一）市人民代表大会决定制定的法规案，由市人民代表大会主席团或者常务委员会指定市人民代表大会有关专门委员会、常务委员会有关工作机构组织专门起草小组起草或者由市人民政府组织起草；
（二）常务委员会或者常务委员会主任会议提出的法规案，由常务委员会主任会议指定常务委员会有关工作机构负责起草；或者根据法规案涉及的主要管理事项指定市人民政府组织起草；
（三）常务委员会组成人员五人以上联名提出的法规案，可以由提案人负责起草，也可以由常务委员会主任会议决定，交由常务委员会有关工作机构起草；
（四）市人民代表大会专门委员会提出的法规案，由市人民代表大会有关专门委员会或者常务委员会有关工作机构组织起草或者委托有关部门起草；
（五）市人民政府提出的法规案，由市人民政府组织起草；
（六）专业性较强的法规案，由常务委员会主任会议根据需要作出决定，可以吸收有关领域的专家参与起草，或者委托其他机关或者大专院校、科研机构以及专家、社会组织起草。
-/

/- 第三项联名法规案。常委会组成人员至少五人联名，适用第三项起草分工。 -/
def jointDraftRoute (members : Nat) : Bool := decide (5 ≤ members)
theorem jointDraftRoute_boundary : jointDraftRoute 5 = true ∧ jointDraftRoute 4 = false := by decide
example : jointDraftRoute 6 = true := by decide
example : jointDraftRoute 2 = false := by decide

/- 原文
第四十五条　报请批准的法规，省人民代表大会常务委员会要求修改后另行报批的，市人民代表大会法制委员会可以根据修改意见进行审议、修改，提出报告，经常务委员会主任会议决定，由市人民代表大会或者常务委员会审议通过后，再报请批准。
-/

/- 修改后重新报批。主任会议决定后，由市人大或常委会审议通过，再报批。 -/
def resubmit (decision congressPass committeePass : Bool) : Bool := decision && (congressPass || committeePass)
theorem resubmit_boundary (a b : Bool) : resubmit false a b = false := by cases a <;> cases b <;> decide
example : resubmit true false true = true := by decide
example : resubmit true false false = false := by decide

/- 原文
第五十六条　市人民代表大会法制委员会、市人民代表大会有关专门委员会、常务委员会有关工作机构经审查认为市人民政府的规章同宪法、法律、行政法规和本省、市制定的法规相抵触而市人民政府不予改变或者废止的，应当向常务委员会主任会议提出予以撤销的议案、建议，由常务委员会主任会议决定提请常务委员会会议审议决定。
-/

/- 撤销议案或建议。经审查认定抵触而市政府未改变或废止的，应向主任会议提出撤销议案或建议。 -/
def proposeRevocation (conflict corrected : Bool) : Bool := conflict && !corrected
theorem proposeRevocation_boundary (c : Bool) : proposeRevocation c true = false := by cases c <;> decide
example : proposeRevocation true false = true := by decide
example : proposeRevocation false false = false := by decide

/- 原文
第六十三条　法规的修改、废止程序，适用本条例第四章的有关规定。
-/

/- 第四章程序转引。法规修改、废止适用第四章有关规定。 -/
def chapterFour (amend repeal : Bool) : Bool := amend || repeal
theorem chapterFour_boundary (r : Bool) : chapterFour true r = true := by cases r <;> decide
example : chapterFour false true = true := by decide
example : chapterFour false false = false := by decide

end LocalLaw.«甘肃省».«张掖市».«张掖市立法条例»
