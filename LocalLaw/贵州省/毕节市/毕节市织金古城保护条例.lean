import Std

/- 《毕节市织金古城保护条例》
毕节市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fd55042830
-/

namespace LocalLaw.«贵州省».«毕节市».«毕节市织金古城保护条例»

/- 原文
第二十四条　织金县人民政府应当定期发布织金古城内鼓励类、限制类和禁止类的经营项目目录，引导织金古城业态合理布局，给予鼓励类项目相应的政策扶持或资金支持。
-/

/- 经营目录发布和鼓励类支持。织金县人民政府定期发布三类经营项目目录并引导业态布局，鼓励类享受政策扶持或资金支持 -/
inductive ProjectClass where
  | encouraged | restricted | prohibited

def meetsDirectoryDuty
    (regularPublication encouragesListed restrictionsListed prohibitionsListed guidesLayout : Bool) : Bool :=
  regularPublication && encouragesListed && restrictionsListed && prohibitionsListed && guidesLayout

def meetsProjectSupportDuty
    (projectClass : ProjectClass) (policySupport fundingSupport : Bool) : Bool :=
  match projectClass with
  | .encouraged => policySupport || fundingSupport
  | .restricted | .prohibited => true

theorem encouraged_projects_require_one_form_of_support (policy funding : Bool) :
    meetsProjectSupportDuty .encouraged policy funding = true ↔
      policy = true ∨ funding = true := by
  cases policy <;> cases funding <;> decide

example : meetsProjectSupportDuty .encouraged false true = true := rfl
example : meetsProjectSupportDuty .encouraged false false = false := rfl

end LocalLaw.«贵州省».«毕节市».«毕节市织金古城保护条例»
