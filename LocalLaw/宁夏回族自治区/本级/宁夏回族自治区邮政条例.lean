import Std

/- 《宁夏回族自治区邮政条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2015-05-20
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区邮政条例»

/- 原文
第十一条　建设城镇居民住宅楼应当设置接收邮件的信报箱，并按照国家规定的标准验收。建设单位未按照国家规定的标准设置信报箱的，由邮政管理部门责令限期改正；逾期未改正的，由邮政管理部门指定其他单位设置信报箱，所需费用由该居民住宅楼的建设单位承担。
-/

/- 城镇居民住宅楼信报箱逾期未改正。建设单位未按标准设置信报箱且逾期未改正时，邮政管理部门指定其他单位设置，建设单位承担费用。 -/
def replacementAtBuilderExpense (nonstandard overdue uncorrected : Bool) : Bool :=
  nonstandard && overdue && uncorrected

theorem before_deadline_no_substitution (nonstandard uncorrected : Bool) :
    replacementAtBuilderExpense nonstandard false uncorrected = false := by
  cases nonstandard <;> rfl

example : replacementAtBuilderExpense true true true = true := rfl
example : replacementAtBuilderExpense true true false = false := rfl

/- 原文
第四十二条　邮政企业、快递企业应当及时、妥善处理用户对服务质量提出的异议。
用户对企业处理结果不满意的，可以向邮政管理部门申诉，邮政管理部门应当依法处理，自接到申诉之日起三十日内答复申诉人。
-/

/- 第二款申诉答复期限。用户对处理结果不满意可以申诉，邮政管理部门应在收到申诉之日起三十日内答复。 -/
def withinReplyDeadline (elapsedDays : Nat) : Prop :=
  elapsedDays ≤ 30

theorem reply_on_day_thirty : withinReplyDeadline 30 := by
  unfold withinReplyDeadline
  decide

example : withinReplyDeadline 29 := by unfold withinReplyDeadline; decide
example : ¬ withinReplyDeadline 31 := by unfold withinReplyDeadline; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区邮政条例»
