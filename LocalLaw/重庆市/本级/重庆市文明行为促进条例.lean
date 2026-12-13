import Std

/- 《重庆市文明行为促进条例》
重庆市人民代表大会 · 索引公布日 2021-01-25，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
-/

namespace LocalLaw.«重庆市».«重庆市文明行为促进条例»

/- 原文
第二十六条　村、社区、单位、行业等可以在民主协商的基础上制定村规民约、居民公约、管理规约等文明行为自律自治规范。市、区县（自治县）精神文明建设委员会办事机构应当给予指导。
自律自治规范对文明行为有规定的，单位和个人应当遵守，但违反法律、法规和公序良俗的除外。
-/

/- 文明行为自律自治规范的遵守义务。自律自治规范对文明行为有规定时，单位和个人应遵守，违反法律、法规和公序良俗的除外。 -/
def mustObserveLocalRule (governs conflictsLaw conflictsRegulation conflictsPublicOrder : Bool) : Bool :=
  governs && !(conflictsLaw || conflictsRegulation || conflictsPublicOrder)

theorem complianceDependsOnValidRule (g l r p : Bool) :
    mustObserveLocalRule g l r p = true ↔ g = true ∧ l = false ∧ r = false ∧ p = false := by
  cases g <;> cases l <;> cases r <;> cases p <;> decide

example : mustObserveLocalRule true false false false = true := rfl
example : mustObserveLocalRule true false true false = false := rfl
example : mustObserveLocalRule true false false true = false := rfl

/- 原文
第三十六条　在公共服务场所实施不文明行为，扰乱公共服务秩序的，公共服务单位应当予以制止。行为人无正当理由继续实施的，公共服务单位可以暂时停止为其提供服务。
-/

/- 公共服务单位暂时停止服务。在公共服务场所实施不文明行为并扰乱公共服务秩序，公共服务单位应制止。行为人无正当理由继续实施时，可暂时停止服务。 -/
def mustIntervene (publicServicePlace uncivil disruptsService : Bool) : Bool :=
  publicServicePlace && uncivil && disruptsService

def mayPauseService (publicServicePlace uncivil disruptsService continues justified : Bool) : Bool :=
  mustIntervene publicServicePlace uncivil disruptsService && continues && !justified

theorem justifiedContinuationBarsSuspension (venue behavior disorder continues : Bool) :
    mayPauseService venue behavior disorder continues true = false := by
  simp [mayPauseService]

example : mayPauseService true true true true false = true := rfl
example : mayPauseService true true false true false = false := rfl
example : mayPauseService true true true false false = false := rfl

/- 原文
第五十六条　不文明行为应当受到行政处罚但情节轻微，行为人自愿申请参加并完成公益服务的，依法从轻、减轻或者不予行政处罚。
参加公益服务的具体办法，由市人民政府制定。
-/

/- 完成公益服务后的行政处罚处理。不文明行为原应受行政处罚且情节轻微，行为人自愿申请并完成公益服务时，依法从轻、减轻或者不予行政处罚。 -/
def qualifiesForCommunityServiceDisposition (punishable minor voluntary applied completed : Bool) : Bool :=
  punishable && minor && voluntary && applied && completed

theorem voluntaryCompletionRequired (p m v a c : Bool)
    (h : qualifiesForCommunityServiceDisposition p m v a c = true) :
    v = true ∧ a = true ∧ c = true := by
  cases p <;> cases m <;> cases v <;> cases a <;> cases c <;>
    simp_all [qualifiesForCommunityServiceDisposition]

example : qualifiesForCommunityServiceDisposition true true true true true = true := rfl
example : qualifiesForCommunityServiceDisposition true true true true false = false := rfl
example : qualifiesForCommunityServiceDisposition true false true true true = false := rfl

/- 原文
第五十七条　行为人多次故意实施不文明行为，或者故意实施不文明行为并造成恶劣社会影响，或者教唆、诱骗未成年人实施不文明行为的，可以将其违法实施行为的情况纳入不文明行为记录。
不文明行为记录可以送达行为人工作单位或者其住所地、经常居住地村（居）民委员会。受送达的单位、组织应当对行为人进行批评教育，并向记录机关及时反馈。
不文明行为记录的认定标准、程序、异议申诉和退出机制等具体办法，由市人民政府制定。
-/

/- 不文明行为记录的纳入条件。多次故意实施、故意实施并造成恶劣社会影响、教唆或诱骗未成年人实施，均为可能纳入违法行为记录的事由。 -/
def mayRecord (unlawful repeated intentional severeImpact inducedMinor : Bool) : Bool :=
  unlawful && ((intentional && (repeated || severeImpact)) || inducedMinor)

theorem recordingWithoutIntent (u r s m : Bool) :
    mayRecord u r false s m = true ↔ u = true ∧ m = true := by
  cases u <;> cases m <;> simp [mayRecord]

example : mayRecord true true true false false = true := rfl
example : mayRecord true false true true false = true := rfl
example : mayRecord true true false true false = false := rfl

end LocalLaw.«重庆市».«重庆市文明行为促进条例»


/- 《重庆市文明行为促进条例》
重庆市人民代表大会 · 索引公布日 2021-01-25，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177b428b6202725
-/

namespace LocalLaw.«重庆市».«本级».«重庆市文明行为促进条例».Extra20

/- 原文
第二十条　文明使用网络方面，遵守下列行为规范：
（一）传播先进文化，抵制虚假、恐怖、暴力、色情、低俗等不良信息；
（二）尊重知识产权，不剽窃他人作品；
（三）尊重他人隐私，不窥探、传播他人私密信息；
（四）文明互动、理性表达，抵制谩骂、侮辱、诽谤、恐吓、人肉搜索、恶意诋毁等网络暴力行为；
（五）其他文明使用网络的行为规范。
-/

/- 文明用网规范。遵守宣传、知识产权、隐私、理性表达、反网络暴力和其他文明规范。 -/
def civilOnlineConduct (promotesConstructiveContent rejectsHarmfulInformation respectsCopyright respectsPrivacy engagesCivilly rejectsOnlineHarassment followsOtherCivilConductRules : Bool) : Bool :=
  promotesConstructiveContent && rejectsHarmfulInformation && respectsCopyright && respectsPrivacy && engagesCivilly && rejectsOnlineHarassment && followsOtherCivilConductRules

theorem civilOnlineConductIff (promotesConstructiveContent rejectsHarmfulInformation respectsCopyright respectsPrivacy engagesCivilly rejectsOnlineHarassment followsOtherCivilConductRules : Bool) :
    civilOnlineConduct promotesConstructiveContent rejectsHarmfulInformation respectsCopyright respectsPrivacy engagesCivilly rejectsOnlineHarassment followsOtherCivilConductRules = true ↔ promotesConstructiveContent = true ∧ rejectsHarmfulInformation = true ∧ respectsCopyright = true ∧ respectsPrivacy = true ∧ engagesCivilly = true ∧ rejectsOnlineHarassment = true ∧ followsOtherCivilConductRules = true := by
  simp [civilOnlineConduct, Bool.and_eq_true, and_assoc]

example : civilOnlineConduct true true true true true true true = true := by decide
example : civilOnlineConduct false true true true true true true = false := by decide
example : civilOnlineConduct true false true true true true true = false := by decide
example : civilOnlineConduct true true false true true true true = false := by decide
example : civilOnlineConduct true true true false true true true = false := by decide
example : civilOnlineConduct true true true true false true true = false := by decide
example : civilOnlineConduct true true true true true false true = false := by decide
example : civilOnlineConduct true true true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市文明行为促进条例».Extra20
