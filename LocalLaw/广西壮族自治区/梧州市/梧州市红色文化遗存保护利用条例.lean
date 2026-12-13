import Std

/- 《梧州市红色文化遗存保护利用条例》
梧州市人民代表大会常务委员会 · 索引公布日 2023-06-09，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
-/

namespace LocalLaw.«广西壮族自治区».«梧州市».«梧州市红色文化遗存保护利用条例»

/- 原文
第三条　本条例所称红色文化遗存，是指新民主主义革命时期以来，中国共产党团结带领各族人民进行的重要历史活动的遗址、遗迹、旧址和实物。包括：
（一）重要机构、重要会议、重要事件、重要战斗的遗址、遗迹和代表性实物；
（二）重要人物故居、旧居、活动地、墓地及其遗物；
（三）烈士陵园、纪念堂馆、碑亭、塔祠等纪念设施或者场所，具有重要影响的烈士的事迹发生地、故居、旧居、活动地、墓地及其遗物；
（四）反映革命历史、革命精神的石刻、标语、手稿、口述记录以及其他重要文献资料和代表性实物；
（五）其他与红色文化相关的具有代表性的遗址、遗迹和实物。
-/

/- 红色文化遗存的历史范围及列举类型。以历史时期和重要历史活动背景为共同前提，涵盖五类所列遗存。 -/
def qualifiesAsRedHeritage (inHistoricalPeriod relevantActivity : Bool) (listedCategory : Nat) : Bool :=
  inHistoricalPeriod && relevantActivity && decide (1 ≤ listedCategory ∧ listedCategory ≤ 5)

theorem historicalScopeRequired : qualifiesAsRedHeritage false true 2 = false := by decide

example : qualifiesAsRedHeritage true true 4 = true := by decide
example : qualifiesAsRedHeritage true true 6 = false := by decide

/- 原文
第十八条　市、县（市、区）人民政府可以根据红色文化遗存保护利用需要，在自愿、平等协商的基础上通过划转、购买、接受捐赠、交换、租赁等方式取得非国有红色文化遗存所有权或者使用权。
-/

/- 政府取得非国有红色文化遗存权利的条件。市、县级人民政府可以基于保护利用需要，在自愿、平等协商基础上取得相应权利。 -/
def mayAcquireHeritageRight (competentGovernment needed nonState voluntary equal : Bool) : Bool :=
  competentGovernment && needed && nonState && voluntary && equal

theorem equalNegotiationRequired : mayAcquireHeritageRight true true true true false = false := by decide

example : mayAcquireHeritageRight true true true true true = true := by decide
example : mayAcquireHeritageRight true false true true true = false := by decide

/- 原文
第二十六条　鼓励、扶持单位和个人开展与红色文化遗存相关的文学、影视、音乐、美术等作品创作。
-/

/- 相关文艺作品创作的鼓励和扶持范围。单位和个人创作与红色文化遗存相关的文艺作品，纳入本条鼓励扶持范围。 -/
def withinCreativeSupportScope (organization individual heritageRelated : Bool) : Bool :=
  (organization || individual) && heritageRelated

theorem heritageConnectionRequired : withinCreativeSupportScope true false false = false := by decide

example : withinCreativeSupportScope false true true = true := by decide
example : withinCreativeSupportScope false false true = false := by decide

/- 原文
第三十四条　违反本条例第二十条第六项规定，从事有损红色文化遗存环境和氛围的娱乐、健身以及商业活动的，保护责任人应当及时劝阻；不听劝阻的，由市、县（市、区）文化和旅游、文物、退役军人事务等有关主管部门按照职责规定给予批评教育，责令改正；构成违反治安管理行为的，由公安机关依法给予治安管理处罚。
-/

/- 有损遗存环境和氛围活动的劝阻及责令改正。保护责任人及时劝阻有损活动，行为人不听劝阻时，主管部门按职责给予批评教育并责令改正。 -/
def mustDiscourage (coveredActivity harmful : Bool) : Bool :=
  coveredActivity && harmful

def mustOrderCorrection (coveredActivity harmful ignoredWarning competentDepartment : Bool) : Bool :=
  mustDiscourage coveredActivity harmful && ignoredWarning && competentDepartment

theorem correctionRequiresDisregardedWarning : mustOrderCorrection true true false true = false := by decide

example : mustOrderCorrection true true true true = true := by decide
example : mustOrderCorrection true false true true = false := by decide

end LocalLaw.«广西壮族自治区».«梧州市».«梧州市红色文化遗存保护利用条例»
