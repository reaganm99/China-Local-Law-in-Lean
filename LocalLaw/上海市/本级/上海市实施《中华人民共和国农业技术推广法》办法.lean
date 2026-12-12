import Std

/- 《上海市实施《中华人民共和国农业技术推广法》办法》
上海市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285aa38c1a01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285aa38c1a01
-/

namespace LocalLaw.«上海市».«上海市实施《中华人民共和国农业技术推广法》办法»

/- 原文
第二十六条　各级人民政府有关部门应当按照有关规定，核定、落实农业技术推广机构的人员编制。
农业技术推广机构中具有中等以上专业水平的技术人员不应少于编制人数的百分之八十。
任何部门不得占用农业技术推广机构的人员编制。
-/

/- 第二款。以编制人数为基数，中等以上专业水平的技术人员至少占百分之八十。 -/
def meetsTechnicalStaffMinimum (establishment qualified : Nat) : Prop :=
  4 * establishment ≤ 5 * qualified

theorem staffing_for_multiples_of_five (units qualified : Nat) :
    meetsTechnicalStaffMinimum (5 * units) qualified ↔ 4 * units ≤ qualified := by
  unfold meetsTechnicalStaffMinimum
  omega

example : meetsTechnicalStaffMinimum 10 8 := by
  unfold meetsTechnicalStaffMinimum
  decide

example : ¬ meetsTechnicalStaffMinimum 11 8 := by
  unfold meetsTechnicalStaffMinimum
  decide

/- 原文
第三十四条　当事人对行政主管部门的具体行政行为不服的，可以依照《中华人民共和国行政复议法》和《中华人民共和国行政诉讼法》的规定，申请复议或者提起诉讼。
当事人逾期不申请复议，不提起诉讼，又不履行处罚决定的，作出处罚决定的部门可以申请人民法院强制执行。
-/

/- 第二款。当事人逾期未申请复议、未提起诉讼且未履行处罚决定，作出处罚决定的部门可以申请人民法院强制执行。 -/
def mayApplyForEnforcement (deadlinesExpired reviewFiled lawsuitFiled decisionPerformed : Bool) : Bool :=
  deadlinesExpired && !reviewFiled && !lawsuitFiled && !decisionPerformed

theorem performance_blocks_enforcement_application (expired reviewed sued : Bool) :
    mayApplyForEnforcement expired reviewed sued true = false := by
  cases expired <;> cases reviewed <;> cases sued <;> rfl

example : mayApplyForEnforcement true false false false = true := by decide

example : mayApplyForEnforcement true true false false = false := by decide

end LocalLaw.«上海市».«上海市实施《中华人民共和国农业技术推广法》办法»
