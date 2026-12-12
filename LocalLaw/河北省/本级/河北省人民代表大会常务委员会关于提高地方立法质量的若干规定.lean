import Std

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
河北省人民代表大会常务委员会 · 索引公布日 2017-12-01，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
-/

namespace LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会关于提高地方立法质量的若干规定»

/- 原文
第十三条　常委会会议分组审议法规草案，省人大常委会有关工作机构和政府有关部门应当每组安排两名以上熟悉法规草案的工作人员听取审议意见，对常委会组成人员提出的问题进行解答。省人大常委会有关工作机构编印会议简报，应当翔实、完整整理汇总常委会组成人员的审议意见。
-/

/- 分组审议的人员安排。每组安排至少两名熟悉草案的工作人员 -/
def art13Staffing (familiarStaffPerGroup : List Nat) : Bool :=
  familiarStaffPerGroup.all (fun count => decide (2 ≤ count))

theorem art13_short_group (groups : List Nat) (count : Nat) (member : count ∈ groups)
    (short : count < 2) : art13Staffing groups = false := by
  cases h : art13Staffing groups with
  | false => rfl
  | true =>
    have all := List.all_eq_true.mp h
    have enough : 2 ≤ count := of_decide_eq_true (all count member)
    exact (Nat.not_le_of_gt short enough).elim

example : art13Staffing [2, 3] = true := by decide
example : art13Staffing [3, 1, 2] = false := by decide

/- 原文
第二十二条　省人大常委会有关工作机构可以根据实际需要，提出开展立法评估的建议，提请省人大常委会主任会议决定。
开展立法评估应当向社会公开，采取听取汇报、召开座谈会、实地考察、专家咨询、专题调研、问卷调查等方式，广泛听取社会各方面的意见。利用大数据和"互联网+"等方式，提高立法评估水平。
立法评估结束后，应当根据评估情况制作立法评估报告，报省人大常委会主任会议研究，以书面形式提交省人大常委会会议。必要时，可以提请常委会会议审议。
-/

/- 立法评估结束后的报告程序。根据评估情况制作报告，报主任会议研究，并书面提交常委会会议 -/
def art22ReportSteps (preparedFromAssessment sentForDirectorsStudy submittedInWriting : Bool) : Bool :=
  preparedFromAssessment && (sentForDirectorsStudy && submittedInWriting)

theorem art22_missing_written_submission (preparedFromAssessment sentForDirectorsStudy : Bool) :
    art22ReportSteps preparedFromAssessment sentForDirectorsStudy false = false := by
  simp [art22ReportSteps]

example : art22ReportSteps true true true = true := by decide
example : art22ReportSteps true true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会关于提高地方立法质量的若干规定»
