import Std

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
恩施土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
-/

namespace LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州饮用水水源地保护条例»

/- 原文
第三十四条　违反本条例规定，有下列情形之一的，由生态环境主管部门责令停止违法行为，处十万元以上五十万元以下的罚款，并报经有批准权的人民政府批准，责令拆除或者关闭：
（一）在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目；
（二）在饮用水水源二级保护区内新建、改建、扩建排放污染物的建设项目；
（三）在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目，或者改建建设项目增加排污量。
-/

/- 饮用水水源一级、二级及准保护区内的建设项目。分别以保护区层级、建设方式、项目性质及排放后果判断是否触发本条处理。 -/
inductive SourceZone where
  | primary | secondary | quasi
deriving DecidableEq

inductive Construction where
  | newBuild | alteration | expansion
deriving DecidableEq

def constructionTriggersArticle34 (zone : SourceZone) (work : Construction)
    (unrelated emitsPollutants seriouslyPollutes increasesDischarge : Bool) : Bool :=
  match zone, work with
  | .primary, _ => unrelated
  | .secondary, _ => emitsPollutants
  | .quasi, .alteration => increasesDischarge
  | .quasi, _ => seriouslyPollutes

theorem quasiZoneAlterationTriggersIffIncreasedDischarge
    (unrelated emitsPollutants seriouslyPollutes increasesDischarge : Bool) :
    constructionTriggersArticle34 .quasi .alteration unrelated emitsPollutants
      seriouslyPollutes increasesDischarge = true ↔ increasesDischarge = true := by
  rfl

example : constructionTriggersArticle34 .quasi .expansion false true true false = true := rfl
example : constructionTriggersArticle34 .quasi .alteration false true true false = false := rfl
example : constructionTriggersArticle34 .secondary .alteration false true false false = true := rfl
example : constructionTriggersArticle34 .primary .newBuild false true true true = false := rfl

/- 原文
第三十六条　违反本条例规定，在饮用水水源保护区内设置排污口的，由州、县（市）人民政府责令限期拆除，逾期不拆除的，强制拆除，所需费用由违法者承担，由生态环境主管部门处十万元以上五十万元以下的罚款；情节严重的，处五十万元以上一百万元以下的罚款，责令限制生产、停产整治。
-/

/- 违法设置排污口并由州、县（市）人民政府责令限期拆除。限期拆除令届满仍未拆除的，进入强制拆除，由违法者承担费用。模型以排污口位于保护区、已下达限期拆除令及逾期未拆除为前提。 -/
def forcedOutfallRemoval
    (outfallInProtectedZone removalOrdered overdueAndStillPresent : Bool) : Bool :=
  outfallInProtectedZone && removalOrdered && overdueAndStillPresent

theorem forcedRemovalRequiresOverdueNonRemoval
    (outfallInProtectedZone removalOrdered overdueAndStillPresent : Bool) :
    forcedOutfallRemoval outfallInProtectedZone removalOrdered overdueAndStillPresent = true ↔
      outfallInProtectedZone = true ∧ removalOrdered = true ∧ overdueAndStillPresent = true := by
  simp [forcedOutfallRemoval, Bool.and_eq_true, and_assoc]

example : forcedOutfallRemoval true true true = true := rfl
example : forcedOutfallRemoval true true false = false := rfl
example : forcedOutfallRemoval true false true = false := rfl

end LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州饮用水水源地保护条例»


/- 《恩施土家族苗族自治州饮用水水源地保护条例》
恩施土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
-/

namespace LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州饮用水水源地保护条例».Extra3

/- 原文
第三条　饮用水水源地保护坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，实行政府负责、部门协作、社会参与的工作机制。
-/

/- 饮用水水源地保护原则和工作机制。六项原则与三项工作机制均纳入判断。 -/
def protectionFramework (prevention systems ecology green publicPart damageLiability government coordination socialPart : Bool) : Bool :=
  prevention && systems && ecology && green && publicPart && damageLiability && government && coordination && socialPart

theorem coordination_required (a b c d e f g h : Bool) :
    protectionFramework a b c d e f g false h = false := by
  cases h <;> simp [protectionFramework]

example : protectionFramework true true true true true true true true true = true := by decide
example : protectionFramework true true true false true true true true true = false := by decide

/- 原文
第二十七条　卫生健康主管部门应当负责饮用水水源保护区和保护范围内卫生防疫工作，监督医疗机构废水无害化处理。
-/

/- 卫生健康主管部门的行政职责。水源保护区或保护范围内，卫生健康主管部门负责卫生防疫，并监督医疗机构废水无害化处理。 -/
def healthAuthorityDuties (healthAuthority inZone inScope : Bool) : Bool × Bool :=
  let applies := healthAuthority && (inZone || inScope)
  (applies, applies)

theorem protection_scope_triggers_duties (inZone : Bool) :
    healthAuthorityDuties true inZone true = (true, true) := by
  cases inZone <;> rfl

example : healthAuthorityDuties true true false = (true, true) := by decide
example : healthAuthorityDuties true false false = (false, false) := by decide

/- 原文
第三十八条　违反本条例规定，运输危险化学品的车辆未经公安机关批准进入危险化学品运输车辆限制通行区域的，由公安机关责令限期改正，处十万元以上二十万元以下的罚款。
-/

/- 危险化学品运输车辆限制通行的行政处罚。危险化学品运输车辆未经公安机关批准进入限制通行区域时，由公安机关责令限期改正并处十万至二十万元罚款，含两端。 -/
def trafficPenalty (hazmatVehicle enteredRestricted approved : Bool) : Option (Bool × Nat × Nat) :=
  if hazmatVehicle && enteredRestricted && !approved then some (true, 100000, 200000)
  else none

theorem approval_excludes_penalty :
    trafficPenalty true true true = none := rfl

example : trafficPenalty true true false = some (true, 100000, 200000) := rfl
example : trafficPenalty true false false = none := rfl

end LocalLaw.«湖北省».«恩施土家族苗族自治州».«恩施土家族苗族自治州饮用水水源地保护条例».Extra3
