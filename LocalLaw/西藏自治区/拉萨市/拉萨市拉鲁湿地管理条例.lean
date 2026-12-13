import Std

/- 《拉萨市拉鲁湿地管理条例》
拉萨市人民代表大会常务委员会 · 索引公布日 2010-07-30
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«拉萨市拉鲁湿地管理条例»

/- 原文
第一条　为了保护城市生态系统功能和生物多样性，实现自然资源的可持续利用，加强对拉鲁湿地国家级自然保护区的保护和管理，根据《中华人民共和国环境保护法》、《中华人民共和国自然保护区条例》、《西藏自治区实施〈中华人民共和国自然保护区条例〉办法，结合本市实际，制定本条例。
-/

/- 立法目的。列举保护、管理及可持续利用方面的目的。 -/
def wetlandPurpose (item : String) : Bool :=
  ["保护城市生态系统功能", "保护生物多样性", "自然资源可持续利用", "加强保护区保护和管理"].contains item

theorem wetlandPurposeRecognizes : wetlandPurpose "保护城市生态系统功能" = true := by decide

example : wetlandPurpose "保护城市生态系统功能" = true := by decide
example : wetlandPurpose "开发商业地产" = false := by decide

/- 原文
第二条　在拉萨市拉鲁湿地国家级自然保护区（以下简称保护区）及其水源区从事各项活动，应当遵守本条例。
-/

/- 地域适用。在保护区或水源区从事活动须遵守本条例。 -/
def wetlandRulesApply (reserve sourceArea : Bool) : Bool :=
  reserve || sourceArea

theorem wetlandRulesApplyApplies : wetlandRulesApply false true = true := by decide

example : wetlandRulesApply false true = true := by decide
example : wetlandRulesApply false false = false := by decide

/- 原文
第三条　保护区位于拉萨市区西北、东至曲米路，南至中干渠当热路，北至岗底斯山脊分水岭，西至北京西路（湿地公园）与岗底斯山交汇处。水源区包括北干渠、中干渠、南干渠以及流沙河。具体以《拉萨市总体规划》确定的界限为准。
-/

/- 水源区列举。水源区列举四处水系，具体界限以总体规划为准。 -/
def listedSourceWater (item : String) : Bool :=
  ["北干渠", "中干渠", "南干渠", "流沙河"].contains item

theorem listedSourceWaterRecognizes : listedSourceWater "流沙河" = true := by decide

example : listedSourceWater "流沙河" = true := by decide
example : listedSourceWater "曲米路" = false := by decide

/- 原文
第七条　任何单位和个人都有对保护区及其水源区环境和自然资源的保护义务，并有对侵占、破坏保护区的单位和个人进行举报。
-/

/- 保护义务和举报。单位和个人保护环境与自然资源，并可举报侵占、破坏保护区的行为。 -/
def reportableWetlandConduct (item : String) : Bool :=
  ["侵占保护区", "破坏保护区"].contains item

theorem reportableWetlandConductRecognizes : reportableWetlandConduct "侵占保护区" = true := by decide

example : reportableWetlandConduct "侵占保护区" = true := by decide
example : reportableWetlandConduct "遵守保护义务" = false := by decide

/- 原文
第十六条　违反本条例有下列行为的单位和个人，由市环境保护主管部门予以处罚：
（一）擅自移动、破坏保护区界标、标志的，责令限期恢复原状，并处以100元以上5000元以下罚款；
（二）擅自进入保护区或者经批准进入保护区而不服从管理的，每人次处以300元以上1000元以下罚款；
（三）经批准在保护区内从事科学研究、教学、实习、采集标本等活动，应当提供活动成果备案，如不提供活动副本备案的，没收其所有活动成果，并处以100元以上5000元以下罚款
（四）在自然保护区进行捕捞、狩猎、开垦、烧荒、开矿、挖沙等活动的处以300元以上1000元以下罚款；
-/

/- 行政处罚幅度。按行为类别区分两档罚款。界标标志类同时责令限期恢复，成果未备案类同时没收活动成果。 -/
inductive WetlandOffense
  | boundaryMarker | unauthorizedEntry | disobeyManagement | missingFiling | prohibitedActivity
  deriving DecidableEq

def fineBounds : WetlandOffense → Nat × Nat
  | .boundaryMarker | .missingFiling => (100, 5000)
  | .unauthorizedEntry | .disobeyManagement | .prohibitedActivity => (300, 1000)

def fineInBounds (offense : WetlandOffense) (yuan : Nat) : Bool :=
  let (lower, upper) := fineBounds offense
  decide (lower ≤ yuan ∧ yuan ≤ upper)

theorem entryFineBounds : fineBounds .unauthorizedEntry = (300, 1000) := rfl

example : fineInBounds .missingFiling 5000 = true := by decide
example : fineInBounds .prohibitedActivity 1001 = false := by decide

/- 原文
第十八条　本条例未设定对违反水源区有关规定的处罚，应当依照相关法律、法规规定进行处罚。
-/

/- 水源区罚则衔接。违反水源区规定且条例未设处罚时，依有关法律法规处罚。 -/
def referSourceAreaPenalty (sourceAreaViolation localPenalty : Bool) : Bool :=
  sourceAreaViolation && !localPenalty

theorem referSourceAreaPenaltyApplies : referSourceAreaPenalty true false = true := by decide

example : referSourceAreaPenalty true false = true := by decide
example : referSourceAreaPenalty true true = false := by decide

/- 原文
第十九条　妨碍保护区管理人员执行公务的，依照《中华人民共和国治安管理处罚法》给予处罚。
-/

/- 治安处罚转引。妨碍保护区管理人员执行公务时转引治安管理处罚法。 -/
def publicDutyPenaltyReferral (item : String) : Bool :=
  ["妨碍保护区管理人员执行公务"].contains item

theorem publicDutyPenaltyReferralRecognizes : publicDutyPenaltyReferral "妨碍保护区管理人员执行公务" = true := by decide

example : publicDutyPenaltyReferral "妨碍保护区管理人员执行公务" = true := by decide
example : publicDutyPenaltyReferral "配合执行公务" = false := by decide

/- 原文
第二十二条　本条例自2010年9月1日起实行。
—6—
—5—
-/

/- 施行日期。以年月日为有效日期输入，按序比较2010年9月1日。 -/
def wetlandInForceFrom (year month day : Nat) : Bool :=
  decide (20100901 ≤ year * 10000 + month * 100 + day)

theorem wetlandInForceFromApplies : wetlandInForceFrom 2010 9 1 = true := by decide

example : wetlandInForceFrom 2010 9 1 = true := by decide
example : wetlandInForceFrom 2010 8 31 = false := by decide

end LocalLaw.«西藏自治区».«拉萨市».«拉萨市拉鲁湿地管理条例»
