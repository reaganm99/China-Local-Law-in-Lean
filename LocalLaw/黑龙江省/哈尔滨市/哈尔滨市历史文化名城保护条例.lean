import Std

/- 《哈尔滨市历史文化名城保护条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2020-04-13，施行日 2020-06-01
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市历史文化名城保护条例»

/- 原文
第七条　规划委员会下设历史文化名城保护专家委员会(以下简称专家委员会)，对保护规划、保护名录等事项进行论证和评审。
专家委员会由规划、建筑、房产、园林、文化、文物、历史、民俗、旅游、宗教、社会和法律等方面的专家组成。
-/

/- 专家委员会的审查事项。规划委员会下设专家委员会，对保护规划及保护名录均进行论证和评审，其他事项未穷举。 -/
inductive Subject where
  | plan | register | other
  deriving DecidableEq

def reviewDuties (subject : Subject) : List String :=
  match subject with
  | .plan | .register => ["论证", "评审"]
  | .other => []

def enumeratedExpertise : List String :=
  ["规划", "建筑", "房产", "园林", "文化", "文物", "历史", "民俗", "旅游", "宗教", "社会", "法律"]

theorem listedSubjectsReceiveBothReviews :
    reviewDuties .plan = ["论证", "评审"] ∧ reviewDuties .register = ["论证", "评审"] :=
  ⟨rfl, rfl⟩

example : "评审" ∈ reviewDuties .register := by decide
example : "审批" ∉ reviewDuties .plan := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市历史文化名城保护条例»
