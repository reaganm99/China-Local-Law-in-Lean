import Std

/- 《甘孜藏族自治州传统村落保护与利用条例》
甘孜藏族自治州人民代表大会常务委员会 · 索引公布日 2022-08-04，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837cb43418582f
-/

namespace LocalLaw.«四川省».«甘孜藏族自治州».«甘孜藏族自治州传统村落保护与利用条例»

/- 原文
第十五条　传统村落保护与利用规划报送审批前，县（市）住房城乡建设主管部门应当将规划草案予以公示，广泛征求专家和公众意见，并经村民会议或者村民代表会议讨论同意。
州级传统村落保护与利用规划经县（市）人民政府批准之日起三十日内向社会公布。
经批准的传统村落保护与利用规划，不得擅自修改；依法确需修改的，应当按照原审批程序报送审批。
-/

/- 传统村落保护与利用规划报送审批前。县（市）住房城乡建设主管部门公示草案并征求专家和公众意见，且经村民会议或村民代表会议讨论同意。 -/
def preSubmissionComplete (published experts publicComments villageMeeting representativeMeeting : Bool) : Bool :=
  published && experts && publicComments && (villageMeeting || representativeMeeting)

theorem submission_requires_publication_and_consultation
    (published experts publicComments villageMeeting representativeMeeting : Bool)
    (h : preSubmissionComplete published experts publicComments villageMeeting representativeMeeting = true) :
    published = true ∧ experts = true ∧ publicComments = true := by
  cases published <;> cases experts <;> cases publicComments <;> simp_all [preSubmissionComplete]

example : preSubmissionComplete true true true false true = true := rfl
example : preSubmissionComplete true true false true false = false := rfl
example : preSubmissionComplete true true true false false = false := rfl

/- 原文
第十九条　对非传统村落内尚存可移动的零星传统建（构）筑物构件、石刻、红色资源代表性实物等，经县级以上文物主管部门认定具有较大历史、科学、艺术价值的，在征得所有权人同意后可以迁移到传统村落中实施保护。
-/

/- 非传统村落内尚存的条文所列可移动实物。县级以上文物主管部门认定具有条文所定价值并征得所有权人同意后，可迁往传统村落实施保护。 -/
def protectiveRelocationAllowed
    (outsideTraditionalVillage eligibleMovableItem qualifiedValueFinding ownerConsent : Bool) : Bool :=
  outsideTraditionalVillage && eligibleMovableItem && qualifiedValueFinding && ownerConsent

theorem relocation_requires_owner_consent (outside item finding : Bool) :
    protectiveRelocationAllowed outside item finding false = false := by
  simp [protectiveRelocationAllowed]

example : protectiveRelocationAllowed true true true true = true := rfl
example : protectiveRelocationAllowed true true false true = false := rfl

end LocalLaw.«四川省».«甘孜藏族自治州».«甘孜藏族自治州传统村落保护与利用条例»
