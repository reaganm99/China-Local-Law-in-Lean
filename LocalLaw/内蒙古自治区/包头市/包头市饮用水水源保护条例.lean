import Std

/- 《包头市饮用水水源保护条例》
包头市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市饮用水水源保护条例»

/- 原文
第十条　根据有关法律、法规和技术规范，设立饮用水水源保护区。
饮用水水源保护区分为一级保护区和二级保护区；必要时，可以在饮用水水源保护区外围划定一定区域作为准保护区。
-/

/- 准保护区划定。准保护区可在有必要时于饮用水水源保护区外围划定 -/
def quasiProtectionEligible (necessary peripheral : Bool) : Bool :=
  necessary && peripheral

theorem peripheralDesignation (necessary peripheral : Bool) :
    quasiProtectionEligible necessary peripheral = true ↔
      necessary = true ∧ peripheral = true := by
  cases necessary <;> cases peripheral <;> decide

example : quasiProtectionEligible true true = true := by decide
example : quasiProtectionEligible true false = false := by decide
example : quasiProtectionEligible false true = false := by decide

/- 原文
第十五条　在饮用水水源保护区和准保护区内，新建、改建、扩建违反本条例规定的建设项目，市、旗县区人民政府生态环境主管部门对生态环境影响报告书、生态环境报告表作出不予批准的决定；市、旗县区人民政府自然资源主管部门不予办理选址和用地手续。
-/

/- 违规建设项目审批。位于保护区或准保护区的新建、改建、扩建违规项目触发生态环境与自然资源部门的不予办理规则 -/
inductive ProjectAction where
  | newBuild | alteration | expansion | other

def coveredConstruction : ProjectAction → Bool
  | .newBuild | .alteration | .expansion => true
  | .other => false

def refusalRequired (protectedZone quasiZone violating : Bool) (action : ProjectAction) : Bool :=
  (protectedZone || quasiZone) && violating && coveredConstruction action

theorem restrictedProjects (action : ProjectAction) :
    refusalRequired true false true action = refusalRequired false true true action := by
  rfl

example : refusalRequired false true true .expansion = true := by decide
example : refusalRequired false true false .expansion = false := by decide
example : refusalRequired true false true .other = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市饮用水水源保护条例»
