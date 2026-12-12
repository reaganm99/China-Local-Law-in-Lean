import Std

/- 《天津市矛盾纠纷多元化解条例》
天津市人民代表大会常务委员会 · 索引公布日 2026-05-22，施行日 2026-05-22
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
-/

namespace LocalLaw.«天津市».«天津市矛盾纠纷多元化解条例»

/- 原文
第四十条　行政复议机关应当依法健全优化行政复议受理、审查、决定工作机制，加强行政复议规范化、信息化、专业化建设。
行政复议机关可以按照自愿、合法的原则对依法可以调解的案件进行调解。经调解达成协议的，行政复议机关应当制作行政复议调解书；调解未达成协议或者调解书生效前一方反悔的，行政复议机关应当及时作出行政复议决定。
-/

/- 行政复议调解后的文书和决定。达成协议应制作调解书，未达成协议或生效前一方反悔应及时作出复议决定 -/
def reviewMediationDuties (agreement withdrawalBeforeEffect : Bool) : Bool × Bool :=
  (agreement, !agreement || withdrawalBeforeEffect)

theorem withdrawalRequiresDecision (agreement : Bool) :
    (reviewMediationDuties agreement true).2 = true := by
  cases agreement <;> decide

example : reviewMediationDuties true false = (true, false) := by decide
example : reviewMediationDuties false false = (false, true) := by decide
example : reviewMediationDuties true true = (true, true) := by decide

end LocalLaw.«天津市».«天津市矛盾纠纷多元化解条例»
