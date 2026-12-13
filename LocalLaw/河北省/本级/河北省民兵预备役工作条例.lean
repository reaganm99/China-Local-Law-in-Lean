import Std

/- 《河北省民兵预备役工作条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127ffa32440dd
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffa32440dd
-/

namespace LocalLaw.«河北省».«本级».«河北省民兵预备役工作条例»

/- 原文
第四十一条　当事人对依照本条例做出的行政处罚决定不服的，可依法向上一级人民政府兵役机关申请行政复议或者提起行政诉讼，逾期不申请复议、不起诉，又不履行处罚决定的，做出处罚决定的行政机关可申请人民法院强制执行。
-/

/- 行政处罚强制执行申请。在适用本条例的行政处罚中，逾期未申请复议、未提起诉讼且未履行时，作出处罚决定的机关可申请法院强制执行 -/
def enforcementApplicationAllowed
    (deadlinePassed reviewRequested lawsuitFiled decisionPerformed : Bool) : Bool :=
  deadlinePassed && !reviewRequested && !lawsuitFiled && !decisionPerformed

theorem lawsuitPrecludesEnforcementApplication (deadlinePassed reviewRequested decisionPerformed : Bool) :
    enforcementApplicationAllowed deadlinePassed reviewRequested true decisionPerformed = false := by
  simp [enforcementApplicationAllowed]

example : enforcementApplicationAllowed true false false false = true := by decide
example : enforcementApplicationAllowed true false true false = false := by decide
example : enforcementApplicationAllowed true false false true = false := by decide

/- 原文
第四十二条　本条例所称基层单位是指乡人民政府、街道办事处和企业事业单位。
-/

/- 基层单位的主体范围。乡人民政府、街道办事处、企业和事业单位属于本条例所称基层单位 -/
inductive EntityKind where
  | townshipGovernment | subdistrictOffice | enterprise | publicInstitution | other

def isGrassrootsUnit : EntityKind → Bool
  | .townshipGovernment | .subdistrictOffice | .enterprise | .publicInstitution => true
  | .other => false

theorem enterpriseAndInstitutionAreGrassrootsUnits :
    isGrassrootsUnit .enterprise = true ∧ isGrassrootsUnit .publicInstitution = true := by
  decide

example : isGrassrootsUnit .subdistrictOffice = true := by decide
example : isGrassrootsUnit .other = false := by decide

end LocalLaw.«河北省».«本级».«河北省民兵预备役工作条例»
