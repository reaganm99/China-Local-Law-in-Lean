import Std

/- 《宁夏回族自治区生态保护红线管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-09-24，施行日 2026-09-24
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区生态保护红线管理条例»

/- 原文
第十六条　县级以上人民政府及其有关部门对不符合国家有关规定和政策的有限人为活动，不得办理相关审批、核准或者备案手续。法律、法规另有规定的，从其规定。
-/

/- 有限人为活动的手续。不符合国家有关规定和政策的有限人为活动，排除法律法规另有规定时，主管机关不得办理审批、核准或备案。 -/
def processingBarred (limited authority compliant statutoryException : Bool) : Bool :=
  limited && authority && !compliant && !statutoryException

theorem noncompliance_blocks_processing :
    processingBarred true true false false = true := rfl

example : processingBarred true true false true = false := rfl
example : processingBarred true true true false = false := rfl

/- 原文
第二十九条　违反本条例规定，破坏或者擅自改变生态保护红线标识标牌的，由县级以上人民政府自然资源主管部门责令限期改正；逾期不改正的，处以五百元以上五千元以下罚款。
-/

/- 标识标牌违法逾期罚款。破坏或者擅自改变标识标牌且逾期不改正的，罚款为五百元以上五千元以下。 -/
def signFineFits (damaged unauthorizedChange overdueUncorrected : Bool)
    (yuan : Nat) : Prop :=
  (damaged = true ∨ unauthorizedChange = true) ∧
    overdueUncorrected = true ∧ 500 ≤ yuan ∧ yuan ≤ 5000

theorem sign_fine_inclusive_endpoints :
    signFineFits true false true 500 ∧ signFineFits false true true 5000 := by
  unfold signFineFits
  decide

example : signFineFits false true true 2000 := by unfold signFineFits; decide
example : ¬ signFineFits true false false 2000 := by unfold signFineFits; decide
example : ¬ signFineFits true false true 5001 := by unfold signFineFits; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区生态保护红线管理条例»
