import Std

/-
《昆明市学校食品安全管理条例》第二十九条首句中的留样时长（2025年10月31日市人大常委会通过，2025年11月26日省人大常委会批准）
https://policy.mofcom.gov.cn/claw/clawContent.shtml?id=104270
建模范围　学校食堂、供餐单位每餐次按品种留样，须在专用冷藏设备中存放至少 48 小时。
只比较同一餐次两个品种的留样时长。假设分别存放在符合要求的设备中，时间连续且以整数秒准确计量。
未检查品种是否齐全、容器、留样量、检验需要等其他条件，也不判断何时应当处置留样。
-/

namespace LocalLaw.«昆明市».«学校留样»

/- 原文 · 第二十九条（全条）
第二十九条　学校食堂、供餐单位应当对每餐次食品成品进行留样，按照品种将留样食品分别盛放于清洗消毒后的专用密闭容器内，在专用冷藏设备中存放48小时以上。每个品种留样量应当满足检验检测需要，并符合国家要求。
-/
def keptLongEnough (start finish : Nat) : Prop :=
  start + 48 * 60 * 60 ≤ finish

theorem laterStartControls (a b finish : Nat) :
    (keptLongEnough a finish ∧ keptLongEnough b finish) ↔
      max a b + 172800 ≤ finish := by
  unfold keptLongEnough
  omega

example : keptLongEnough 0 172800 ∧ ¬ keptLongEnough 1 172800 := by
  unfold keptLongEnough
  omega

example : keptLongEnough 0 172801 ∧ keptLongEnough 1 172801 := by
  unfold keptLongEnough
  omega

end LocalLaw.«昆明市».«学校留样»

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
按索引 2025-03-31 公布版本，2025-03-31 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«云南省».«曲靖市».«草案征求意见»

/- 原文 · 第四十六条
第四十六条　列入市人大常委会会议议程的地方性法规案，应当由法制工作委员会或者有关委员会通过多种形式征求市人民代表大会代表，各县（市、区）人民代表大会常务委员会，基层立法联系点，有关部门、组织和专家的意见。
法制工作委员会或者有关委员会应当通过曲靖人大网、市级主要媒体将地方性法规草案及起草、修改的说明等向社会公布、征求意见，但是经主任会议决定不公布的除外。
向社会公开征求意见的时间一般不少于30日。征求意见的情况，由法制工作委员会或者有关委员会向主任会议报告后，向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«云南省».«曲靖市».«草案征求意见»

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
按索引 2024-06-11 公布版本，2024-06-11 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«乌兰察布市».«草案征求意见»

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
按索引 2024-06-07 公布版本，2024-06-07 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«乌海市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«乌海市».«草案征求意见»

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
按索引 2024-06-06 公布版本，2024-06-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«草案征求意见»

/- 原文 · 第四十一条
第四十一条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
地方性法规案在常务委员会第一次会议审议前，由市人民代表大会有关专门委员会或者常务委员会有关工作机构书面征求自治区人民代表大会有关专门委员会或者常务委员会有关工作机构的意见。在拟审议通过一个月前，由市人民代表大会法制委员会书面征求自治区人民代表大会常务委员会法制工作机构的意见。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«包头市».«草案征求意见»

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
按索引 2024-06-05 公布版本，2024-06-05 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其修改的说明向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«草案征求意见»

/-!
《呼和浩特市养犬管理规定》 · 2020年7月23日内蒙古自治区人大常委会批准修正
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b819364e415a2

第16条　重点养犬管理区内每户最多一只犬，且不得饲养烈性犬和有攻击性的大型犬，具体品种由市公安机关确定并公布。

以重点养犬管理区内的住户为对象。是否饲养了禁止品种由外部依据市公安机关公布的名录认定。
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«养犬管理»

/- 原文 · 第十六条（全文）
第十六条　重点养犬管理区内，每户限养一只犬，不得饲养烈性犬和有攻击性的大型犬，具体品种由市公安机关确定并公布。
-/
def meetsKeepingRule (dogs : Nat) (keepsProhibitedBreed : Bool) : Prop :=
  dogs ≤ 1 ∧ keepsProhibitedBreed = false

theorem one_dog_iff (keepsProhibitedBreed : Bool) :
    meetsKeepingRule 1 keepsProhibitedBreed ↔ keepsProhibitedBreed = false := by
  simp [meetsKeepingRule]

example : meetsKeepingRule 1 false := by
  unfold meetsKeepingRule
  decide

example : ¬ meetsKeepingRule 2 false := by
  unfold meetsKeepingRule
  decide

example : ¬ meetsKeepingRule 1 true := by
  unfold meetsKeepingRule
  decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«养犬管理»

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
按索引 2024-06-11 公布版本，2024-06-11 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«巴彦淖尔市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«巴彦淖尔市».«草案征求意见»

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
按索引 2024-06-12 公布版本，2024-06-12 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«赤峰市».«草案征求意见»

/- 原文 · 第三十三条
第三十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«赤峰市».«草案征求意见»

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
按索引 2024-06-06 公布版本，2024-06-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«草案征求意见»

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
按索引 2024-06-12 公布版本，2024-06-12 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«草案征求意见»

/- 原文 · 第四十三条
第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«草案征求意见»

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
按索引 2018-04-09 公布版本，2018-04-10 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«吉林省».«松原市».«草案征求意见»

/- 原文 · 第三十二条
第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，并向社会通报征求意见情况，但是经主任会议决定不公布的除外。向社会征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«吉林省».«松原市».«草案征求意见»

/-!
《长春市公园条例》 · 2013年6月28日通过，2013年9月27日批准，2021年10月29日修正，2021年11月25日批准，国家库索引公布日2021年12月3日
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8

第32条　公园应当每日开放；因维修改造等原因闭园超过二十四小时的，园林绿化主管部门应当提前公示。

模型仅形式化闭园提前公示要求。闭园原因是否属于条文情形由外部核定，时长以整秒计。
-/

namespace LocalLaw.«吉林省».«长春市».«公园»

/- 原文 · 第三十二条（全文）
第三十二条　公园应当每日开放。因维修改造等原因闭园超过二十四小时的，园林绿化主管部门应当提前予以公示。
-/
def meetsNoticeRequirement (qualifyingClosure : Bool)
    (seconds : Nat) (noticeGivenInAdvance : Bool) : Prop :=
  (qualifyingClosure = true ∧ 86400 < seconds) → noticeGivenInAdvance = true

theorem long_closure_requires_advance_notice (seconds : Nat) (h : 86400 < seconds)
    (noticeGivenInAdvance : Bool)
    (meets : meetsNoticeRequirement true seconds noticeGivenInAdvance) :
    noticeGivenInAdvance = true :=
  meets ⟨rfl, h⟩

example : meetsNoticeRequirement true 86400 false := by unfold meetsNoticeRequirement; decide
example : ¬ meetsNoticeRequirement true 86401 false := by unfold meetsNoticeRequirement; decide
example : meetsNoticeRequirement true 86401 true := by unfold meetsNoticeRequirement; decide

end LocalLaw.«吉林省».«长春市».«公园»

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
按索引 2025-04-03 公布版本，2025-04-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«内江市».«草案征求意见»

/- 原文 · 第四十七条
第四十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«内江市».«草案征求意见»

/- 《凉山彝族自治州立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b05786dfa
按索引 2017-06-16 公布版本，2017-06-16 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«凉山彝族自治州».«草案征求意见»

/- 原文 · 第三十五条
第三十五条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
常务委员会法制工作委员会应当将法规草案发送相关领域的人大代表、县市人民代表大会常务委员会以及有关部门、组织和专家征求意见。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«凉山彝族自治州».«草案征求意见»

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
按索引 2025-04-07 公布版本，2025-04-07 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«南充市».«草案征求意见»

/- 原文 · 第五十三条
第五十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«南充市».«草案征求意见»

/- 《宜宾市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0ec1650040
按索引 2025-04-01 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«宜宾市».«草案征求意见»

/- 原文 · 第四十九条
第四十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«宜宾市».«草案征求意见»

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
按索引 2025-04-01 公布版本，2025-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«巴中市».«草案征求意见»

/- 原文 · 第四十九条
第四十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«巴中市».«草案征求意见»

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
按索引 2025-04-09 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«广安市».«草案征求意见»

/- 原文 · 第四十四条
第四十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
常务委员会法制工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表和市人民政府、市监察委员会、市中级人民法院、市人民检察院、各县（市、区）人民代表大会常务委员会、有关部门、组织、基层立法联系点、专家等征求意见。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«广安市».«草案征求意见»

/- 《德阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd92bdf7ec0
按索引 2025-04-22 公布版本，2025-04-22 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«德阳市».«草案征求意见»

/- 原文 · 第四十七条
第四十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议审议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«德阳市».«草案征求意见»

/-
《成都市供水管理条例》第三十三条第三款第二句（2025年4月29日市人大常委会通过，2025年5月28日省人大常委会批准）
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bfdbefbb2aa5
建模范围　在本款临时停水情形下，连续停水超过 24 小时，供水单位应采取应急供水措施保障基本生活用水。
立法资料 https://www.scspc.gov.cn/chengdu/202506/156351.html
假设两次均属第三款的临时停水。a、b 分别为两次连续停水的准确秒数，之间已实际恢复供水。
是否属于两次独立停水应另行核实。本例不处理单纯降压、其他应急依据，以及及时抢修、通知、报告义务。
-/

namespace LocalLaw.«成都市».«临时停水»

/- 原文 · 第三十三条（全条）
第三十三条　供水单位不得擅自停止供水。
因工程施工、设备维修等原因确需暂停供水的，供水单位应当提前四十八小时报经属地县（市、区）供水主管部门批准，提前二十四小时通知用户和消防救援部门，并严格控制计划停水时长及影响范围。
因不可抗力、供水设施故障等原因临时停水或者降低水压的，供水单位应当及时组织抢修、通知用户、报告属地县（市、区）供水主管部门。连续停水超过二十四小时的，供水单位应当采取应急供水措施，保障基本生活用水。
供水单位在进行抢险、抢修作业时，应当采取有效的安全和卫生防护措施，对影响抢修作业的设施或者其他妨碍物，可以采取必要的应急处理措施；抢险、抢修作业完成后，应当及时恢复原状或者依法给予相应补偿，并补办相关手续。
-/
def needsEmergencySupply (seconds : Nat) : Prop :=
  24 * 60 * 60 < seconds

theorem cumulativeFalsePositive (a b : Nat) :
    (needsEmergencySupply (a + b) ∧
      ¬ (needsEmergencySupply a ∨ needsEmergencySupply b)) ↔
    (86400 < a + b ∧ a ≤ 86400 ∧ b ≤ 86400) := by
  unfold needsEmergencySupply
  omega

example : ¬ needsEmergencySupply 86400 := by unfold needsEmergencySupply; omega
example : needsEmergencySupply 86401 := by unfold needsEmergencySupply; omega
example : needsEmergencySupply (46800 + 43200) ∧
    ¬ (needsEmergencySupply 46800 ∨ needsEmergencySupply 43200) := by
  unfold needsEmergencySupply
  omega

end LocalLaw.«成都市».«临时停水»

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
按索引 2016-10-11 公布版本，2016-10-11 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«攀枝花市».«草案征求意见»

/- 原文 · 第四十条
第四十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«攀枝花市».«草案征求意见»

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
按索引 2025-04-04 公布版本，2025-04-04 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«泸州市».«草案征求意见»

/- 原文 · 第五十三条
第五十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改情况的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«泸州市».«草案征求意见»

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
按索引 2025-04-02 公布版本，2025-04-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«甘孜藏族自治州».«草案征求意见»

/- 原文 · 第三十七条
第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«甘孜藏族自治州».«草案征求意见»

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
按索引 2025-04-02 公布版本，2025-04-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«绵阳市».«草案征求意见»

/- 原文 · 第四十六条
第四十六条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
列入常务委员会会议议程的地方性法规案，常务委员会法制工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关的专门委员会，并根据实际需要，印发常务委员会会议。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«绵阳市».«草案征求意见»

/- 《自贡市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf6600f7f80
按索引 2025-04-02 公布版本，2025-04-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«自贡市».«草案征求意见»

/- 原文 · 第四十五条
第四十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。征求意见情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«自贡市».«草案征求意见»

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
按索引 2025-04-08 公布版本，2025-04-08 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«资阳市».«草案征求意见»

/- 原文 · 第六十条
第六十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及起草、修改说明等向社会公布，征求意见。但是经主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«资阳市».«草案征求意见»

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
按索引 2025-04-03 公布版本，2025-04-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«达州市».«草案征求意见»

/- 原文 · 第五十条
第五十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«达州市».«草案征求意见»

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
按索引 2024-08-05 公布版本，2024-08-05 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«遂宁市».«草案征求意见»

/- 原文 · 第四十三条
第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«遂宁市».«草案征求意见»

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
按索引 2024-12-10 公布版本，2024-12-10 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«雅安市».«草案征求意见»

/- 原文 · 第五十条
第五十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«四川省».«雅安市».«草案征求意见»

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
按索引 2026-08-06 公布版本，2026-08-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«宁夏回族自治区».«中卫市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议后将法规草案及有关起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«宁夏回族自治区».«中卫市».«草案征求意见»

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
按索引 2025-08-05 公布版本，2025-08-05 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«宁夏回族自治区».«吴忠市».«草案征求意见»

/- 原文 · 第二十七条
第二十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议初审后将法规草案等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«宁夏回族自治区».«吴忠市».«草案征求意见»

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
按索引 2017-04-01 公布版本，2017-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«宁夏回族自治区».«固原市».«草案征求意见»

/- 原文 · 第四十条
第四十条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要，印发给常务委员会会议，作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«宁夏回族自治区».«固原市».«草案征求意见»

/- 《石嘴山市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197af7ea57f75cf
按索引 2025-06-03 公布版本，2025-06-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«宁夏回族自治区».«石嘴山市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议后向社会公布法规草案及其起草、修改的说明等，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«宁夏回族自治区».«石嘴山市».«草案征求意见»

/-!
《银川市电梯使用安全条例》 · 2018年6月27日通过，2018年9月14日宁夏回族自治区人大常委会批准
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166512df75502a1

第24条　市场监督管理部门应在二十四小时内处理电梯使用安全投诉举报，并在四十八小时内告知处理结果。

以已受理的电梯使用安全投诉举报为对象，输入为自受理起至处理、告知结果分别经过的小时数。
-/

namespace LocalLaw.«宁夏回族自治区».«银川市».«电梯使用安全»

/- 原文 · 第二十四条（全文）
第二十四条  市场监督管理部门应当建立电梯使用安全投诉举报制度，公布投诉举报电话、信箱或者电子邮件地址，受理投诉举报，并在二十四小时内予以处理，在四十八小时内将处理结果告知投诉举报人。
-/
def meetsDeadlines (handlingHours noticeHours : Nat) : Prop :=
  handlingHours ≤ 24 ∧ noticeHours ≤ 48

theorem notice_at_deadline_iff (handlingHours : Nat) :
    meetsDeadlines handlingHours 48 ↔ handlingHours ≤ 24 := by
  simp [meetsDeadlines]

example : meetsDeadlines 24 48 := by unfold meetsDeadlines; decide
example : ¬ meetsDeadlines 24 49 := by unfold meetsDeadlines; decide
example : ¬ meetsDeadlines 25 48 := by unfold meetsDeadlines; decide

end LocalLaw.«宁夏回族自治区».«银川市».«电梯使用安全»

/-!
《合肥市全民健身场地设施条例》 · 2024年8月28日通过，2024年9月29日安徽省人大常委会批准，2024年10月15日公布
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14

第13条　公共全民健身场地设施重建、改建应依国家规定办理报批手续，配置标准、建筑面积等不得降低。

模型适用于公共全民健身场地设施的重建、改建。报批手续和配置标准由外部核定，
建筑面积以同一单位输入。模型覆盖条文列明的报批、配置标准和建筑面积。
-/

namespace LocalLaw.«安徽省».«合肥市».«全民健身场地设施»

/- 原文 · 第十三条（全文）
第十三条　公共全民健身场地设施的重建、改建应当按照国家的规定办理报批手续，其配置标准、建筑面积等不得降低。
-/
def meetsNamedRequirements (beforeArea afterArea : Nat)
    (approvalProper configurationMaintained : Bool) : Prop :=
  approvalProper = true ∧ configurationMaintained = true ∧ beforeArea ≤ afterArea

theorem area_decrease_precludes_compliance (beforeArea afterArea : Nat)
    (approvalProper configurationMaintained : Bool) (h : afterArea < beforeArea) :
    ¬ meetsNamedRequirements beforeArea afterArea approvalProper configurationMaintained := by
  intro meets
  exact Nat.not_lt_of_ge meets.2.2 h

example : meetsNamedRequirements 100 100 true true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 99 true true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 100 false true := by unfold meetsNamedRequirements; decide
example : ¬ meetsNamedRequirements 100 100 true false := by unfold meetsNamedRequirements; decide

end LocalLaw.«安徽省».«合肥市».«全民健身场地设施»

/-!
《芜湖市电梯安全管理条例》 · 2018年10月31日通过，2018年11月23日安徽省人大常委会批准
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e31e7c4745bf
对照文本 https://law.vlaws.cn/15443/

第22条到场救援时限　电梯维保单位接到乘客被困报告后，市区应在三十分钟内到达，其他区域应在一小时内到达。

输入为从接报到到场的时长，以秒计。市区归属由外部核定。
-/

namespace LocalLaw.«安徽省».«芜湖市».«电梯安全»

/- 原文 · 第二十二条（全文）
第二十二条  电梯维护保养单位应当建立二十四小时值班制度，接到乘客被困电梯报告后，应当在规定时间内到达现场实施救援。电梯位于市区的，应当在三十分钟内到达现场；电梯位于其他区域的，应当在一小时内到达现场。
-/
def arrivesOnTime (elapsedSeconds : Nat) (inUrbanArea : Bool) : Prop :=
  elapsedSeconds ≤ (if inUrbanArea then 1800 else 3600)

theorem between_deadlines_iff_outside_urban_area (elapsedSeconds : Nat) (inUrbanArea : Bool)
    (afterUrbanDeadline : 1800 < elapsedSeconds) (withinOutsideDeadline : elapsedSeconds ≤ 3600) :
    arrivesOnTime elapsedSeconds inUrbanArea ↔ inUrbanArea = false := by
  cases inUrbanArea <;> simp [arrivesOnTime, withinOutsideDeadline] <;> omega

example : arrivesOnTime 1800 true := by unfold arrivesOnTime; decide
example : ¬ arrivesOnTime 1801 true := by unfold arrivesOnTime; decide
example : arrivesOnTime 3600 false := by unfold arrivesOnTime; decide
example : ¬ arrivesOnTime 3601 false := by unfold arrivesOnTime; decide

end LocalLaw.«安徽省».«芜湖市».«电梯安全»

/- 《东营市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648262ec8248c
按索引 2025-03-21 公布版本，2025-03-21 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«东营市».«草案征求意见»

/- 原文 · 第四十二条
第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«东营市».«草案征求意见»

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
按索引 2024-11-25 公布版本，2024-11-25 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«威海市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«威海市».«草案征求意见»

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
按索引 2026-09-29 公布版本，2026-09-29 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«德州市».«草案征求意见»

/- 原文 · 第四十二条
第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等通过德州人大官方网站等媒体向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«德州市».«草案征求意见»

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
按索引 2017-03-29 公布版本，2017-03-29 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«日照市».«草案征求意见»

/- 原文 · 第三十三条
第三十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«日照市».«草案征求意见»

/- 《枣庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8bc42ba4b27
按索引 2026-05-28 公布版本，2026-05-28 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«枣庄市».«草案征求意见»

/- 原文 · 第三十六条
第三十六条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其起草、修改的说明等通过枣庄日报、枣庄市人大门户网站等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。
征求意见可以采取实地调研，委托社情民意调查机构调查等多种形式进行。
向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«枣庄市».«草案征求意见»

/- 《泰安市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca0f32855538
按索引 2024-06-05 公布版本，2024-06-05 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«泰安市».«草案征求意见»

/- 原文 · 第四十三条
第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«泰安市».«草案征求意见»

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
按索引 2025-03-24 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«济南市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«济南市».«草案征求意见»

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
按索引 2024-06-05 公布版本，2024-06-05 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«滨州市».«草案征求意见»

/- 原文 · 第五十条
第五十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«滨州市».«草案征求意见»

/- 《潍坊市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019787382eb17ed7
按索引 2025-05-27 公布版本，2025-05-27 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«潍坊市».«草案征求意见»

/- 原文 · 第三十七条
第三十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«潍坊市».«草案征求意见»

/-!
《烟台市停车管理条例》 · 2025年8月25日通过，2025年9月26日山东省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
对照文本 https://renda.yantai.gov.cn/art/2025/10/9/art_106925_4771.html

第38条第一款第一句　实行政府定价或政府指导价的公共停车场应给予机动车至少三十分钟免费停放时长，交通场站停车场、停车楼、机械式立体停车场等场所除外。

模型适用于机动车在公共停车场停放的情形，免费时长以秒计。定价方式及场所是否适用例外由外部核定。
-/

namespace LocalLaw.«山东省».«烟台市».«停车管理»

/- 原文 · 第三十八条（全文）
第三十八条　除交通场站停车场、停车楼、机械式立体停车场等场所外，实行政府定价、政府指导价的公共停车场应当给予机动车不少于三十分钟的免费停放时长。鼓励实行市场调节价的公共停车场参照执行。
军车以及执行公务的警车、消防车、救护车、工程抢险车、市政服务车等实行免费停放。
-/
def meetsFreeParkingMinimum (freeSeconds : Nat) (regulatedPricing exemptSite : Bool) : Prop :=
  regulatedPricing = false ∨ exemptSite = true ∨ 1800 ≤ freeSeconds

theorem short_duration_iff_scope_exception (freeSeconds : Nat) (regulatedPricing exemptSite : Bool)
    (belowMinimum : freeSeconds < 1800) :
    meetsFreeParkingMinimum freeSeconds regulatedPricing exemptSite ↔
      regulatedPricing = false ∨ exemptSite = true := by
  simp [meetsFreeParkingMinimum, Nat.not_le_of_gt belowMinimum]

example : meetsFreeParkingMinimum 1800 true false := by unfold meetsFreeParkingMinimum; decide
example : ¬ meetsFreeParkingMinimum 1799 true false := by unfold meetsFreeParkingMinimum; decide
example : meetsFreeParkingMinimum 1799 true true := by unfold meetsFreeParkingMinimum; decide
example : meetsFreeParkingMinimum 1799 false false := by unfold meetsFreeParkingMinimum; decide

end LocalLaw.«山东省».«烟台市».«停车管理»

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
按索引 2017-03-30 公布版本，2017-03-30 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«聊城市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«聊城市».«草案征求意见»

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
按索引 2024-09-29 公布版本，2024-09-29 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«菏泽市».«草案征求意见»

/- 原文 · 第四十五条
第四十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山东省».«菏泽市».«草案征求意见»

/-!
《青岛市全民健身条例》 · 2023年8月25日青岛市人大常委会通过，9月27日山东省人大常委会批准，2024年1月1日起施行
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f5de979116d

仅核验新建居民住宅区的面积条件。人口以人计，两类面积均以平方厘米计。
将“或者”理解为满足任一项即可。其余配建标准、规划和工程同步要求须另行核实。
-/

namespace LocalLaw.«山东省».«青岛市».«全民健身»

/- 原文 · 第十四条（全文）
第十四条　新建、改建、扩建居民住宅区，应当按照有关居住区规划设计标准和公共服务设施配套标准，配建体育场地设施。其中，新建居民住宅区应当按照室内人均建筑面积不低于0.1平方米或者室外人均用地不低于0.3平方米的标准配建体育场地设施。
住宅项目土地使用权出让时，配建体育场地设施的建设规模和用地指标应当纳入规划条件，设施的建设标准应当纳入建设条件。自然资源和规划、住房城乡建设部门应当按照各自职责，对房地产开发企业落实规划条件和建设条件情况进行监督管理。
居民住宅区配建的体育场地设施应当与居民住宅区主体工程同步设计、同步施工、同步投入使用，不得侵占、挪用或者擅自改变用途；未与居民住宅区主体工程同步设计、同步施工的，自然资源和规划部门不予核发建设工程竣工规划核实认可文件。
-/
def meets (residents indoor outdoor : Nat) : Prop :=
  0 < residents ∧
    (1000 * residents ≤ indoor ∨ 3000 * residents ≤ outdoor)

theorem outdoor_iff (residents indoor outdoor : Nat) (h : 0 < residents)
    (shortfall : indoor < 1000 * residents) :
    meets residents indoor outdoor ↔ 3000 * residents ≤ outdoor := by
  unfold meets
  omega

-- 100 人，室内 9 平方米，室外 29 平方米。两项都差 1 平方米。
example : ¬ meets 100 90000 290000 := by unfold meets; decide
example : meets 100 90000 300000 ∧ meets 100 100000 0 := by unfold meets; decide

end LocalLaw.«山东省».«青岛市».«全民健身»

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
按索引 2024-04-15 公布版本，2024-04-15 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«临汾市».«草案征求意见»

/- 原文 · 第五十三条
第五十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案及其起草、修改的说明在临汾人大网等主要媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山西省».«临汾市».«草案征求意见»

/-!
《大同市生活垃圾分类管理条例》 · 2025年10月30日通过，2025年11月26日批准，2026年8月26日修正，2026年9月24日批准，国家库索引公布日2026年10月8日
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a942cf5f2812

第27条　生活垃圾转运设施内的生活垃圾存放时间不得超过二十四小时。

模型适用于生活垃圾转运设施运营单位，仅形式化第一项的存放时限。存放时长以整秒计。
-/

namespace LocalLaw.«山西省».«大同市».«生活垃圾分类管理»

/- 原文 · 第二十七条（全文）
第二十七条　生活垃圾转运设施的运营单位应当遵守下列规定：
（一）按照规定和技术标准分类接收、存放、转运生活垃圾，生活垃圾存放时间不得超过二十四小时；
（二）按照规定配备相应的环保设施设备，规范处理生活垃圾转运过程中产生的废气、废渣、噪音、粉尘、污水、渗滤液等，各类污染物排放达到国家、省和本市有关标准；
（三）法律、法规的其他规定。
-/
def meetsStorageLimit (seconds : Nat) : Prop :=
  seconds ≤ 86400

theorem storage_over_limit (seconds : Nat) (h : 86400 < seconds) :
    ¬ meetsStorageLimit seconds := by
  intro meets
  exact Nat.not_lt_of_ge meets h

example : meetsStorageLimit 86400 := by unfold meetsStorageLimit; decide
example : ¬ meetsStorageLimit 86401 := by unfold meetsStorageLimit; decide

end LocalLaw.«山西省».«大同市».«生活垃圾分类管理»

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
按索引 2024-08-09 公布版本，2024-08-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«太原市».«草案征求意见»

/- 原文 · 第四十四条
第四十四条　列入常务委员会会议议程的法规案，经常务委员会会议审议后，应当将法规草案及其起草、修改的说明向社会公布，征求意见。但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日，征求意见情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山西省».«太原市».«草案征求意见»

/- 《晋中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019095348f3e0292
按索引 2024-06-04 公布版本，2024-07-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«晋中市».«草案征求意见»

/- 原文 · 第四十六条
第四十六条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在市级主要媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山西省».«晋中市».«草案征求意见»

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
按索引 2024-08-08 公布版本，2024-08-08 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«晋城市».«草案征求意见»

/- 原文 · 第五十四条
第五十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在晋城人大网、《太行日报》、“晋城在线”和其他媒体上公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山西省».«晋城市».«草案征求意见»

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
按索引 2025-04-01 公布版本，2025-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«运城市».«草案征求意见»

/- 原文 · 第五十条
第五十条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在新闻媒体上公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山西省».«运城市».«草案征求意见»

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
按索引 2023-08-03 公布版本，2023-08-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«长治市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案及其起草、修改的说明在长治人大网等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山西省».«长治市».«草案征求意见»

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
按索引 2024-06-11 公布版本，2024-06-11 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«阳泉市».«草案征求意见»

/- 原文 · 第四十六条
第四十六条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案修改稿及其起草、修改的说明向社会公布，公开征求意见；但是，经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«山西省».«阳泉市».«草案征求意见»

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
按索引 2024-06-07 公布版本，2024-06-07 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«东莞市».«草案征求意见»

/- 原文 · 第五十三条
第五十三条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会有关的工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
常务委员会有关的工作机构应当将法规草案发送相关领域的人民代表大会代表、镇人大主席团、人大街道工委以及有关部门、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«东莞市».«草案征求意见»

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
按索引 2024-08-02 公布版本，2024-08-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«中山市».«草案征求意见»

/- 原文 · 第四十七条
第四十七条　列入市人民代表大会常务委员会会议议程的地方性法规案，市人民代表大会法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
市人民代表大会常务委员会工作机构应当将法规草案发送相关领域的市人民代表大会代表，有关机关、组织和专家征求意见。
列入市人民代表大会常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经市人民代表大会常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况经整理后，可以根据需要印发市人民代表大会常务委员会会议作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«中山市».«草案征求意见»

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
按索引 2024-11-01 公布版本，2024-11-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«云浮市».«草案征求意见»

/- 原文 · 第四十四条
第四十四条　列入常务委员会会议议程的地方性法规案，有关的专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采用书面征求意见、座谈会、论证会、听证会等多种形式。
常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、各县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«云浮市».«草案征求意见»

/- 《佛山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921cfa76ed692f
按索引 2024-08-09 公布版本，2024-08-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«佛山市».«草案征求意见»

/- 原文 · 第四十一条
第四十一条　列入市人民代表大会常务委员会会议议程的地方性法规案，常务委员会有关工作机构应当将法规草案及其起草、修改的说明等在互联网等媒体上公布征求意见，重要的地方性法规案还应当在本行政区域发行的报纸上全文公布征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
除前款规定的形式外，征求意见可以采取书面发送、召开座谈会、论证会、听证会，实地调研和委托社情民意调查机构调查等多种形式。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅材料。
地方性法规案有关问题专业性较强，需要进行可行性评价的，应当召开论证会，听取有关专家、部门、人民代表大会代表等方面的意见。论证情况应当向常务委员会报告。
地方性法规案有关问题存在重大意见分歧或者涉及利益关系重大调整，需要进行听证的，应当召开听证会，听取有关基层和群体代表、部门、人民团体、专家、人民代表大会代表和社会有关方面的意见。听证情况应当向常务委员会报告。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«佛山市».«草案征求意见»

/-
《广州早茶传承保护规定》第八条第二款（2026年1月21日市人大常委会通过，2026年3月26日省人大常委会批准）
https://wglj.gz.gov.cn/xxgk/gzdt/tzgsgg/content/post_10753247.html
建模范围　传统方式现场制作的早茶食品，从制成到提供食用通常不超过 24 小时。因传统技艺制作需要超时的，由市餐饮相关行业协会等明确。
假定食品属于以传统方式现场制作的早茶，起止时刻用同一时间轴的整数秒表示。
只检查一般时限。超时不自动认定违法，还须核对相关行业协会等明确的特殊情形。
此处不判断食品是否安全、明示义务是否履行或如何定价。
-/

namespace LocalLaw.«广州市».«广州早茶»

/- 原文 · 第八条（全条）
第八条　广州早茶经营者应当保障消费者的知情权和选择权，在菜单上或者以其他显著方式，向消费者明示早茶食品以传统方式现场制作或者非传统方式制作。销售以传统方式现场制作和非传统方式制作的同一种早茶食品，可以实行不同价格。
以传统方式现场制作的早茶食品，从食品制成到提供食用时间不超过二十四小时；因传统技艺制作需要超过二十四小时的，由市餐饮相关行业协会等予以明确。
广州早茶经营者应当通过设立透明式、开放式、视频监控式厨房或者参观通道等形式，向消费者展示广式点心等食品加工制作过程。
-/
def withinOrdinaryLimit (made served : Nat) : Prop :=
  made ≤ served ∧ served - made ≤ 24 * 60 * 60

theorem firstSecondOver (made served : Nat) (ordered : made ≤ served) :
    ¬ withinOrdinaryLimit made served ↔ made + 86401 ≤ served := by
  unfold withinOrdinaryLimit
  omega

example (t : Nat) : withinOrdinaryLimit t (t + 86400) := by
  unfold withinOrdinaryLimit
  omega

example (t : Nat) : ¬ withinOrdinaryLimit t (t + 86401) := by
  unfold withinOrdinaryLimit
  omega

example : ¬ withinOrdinaryLimit 100 99 := by unfold withinOrdinaryLimit; omega

end LocalLaw.«广州市».«广州早茶»

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
按索引 2024-08-12 公布版本，2024-08-12 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«惠州市».«草案征求意见»

/- 原文 · 第三十八条
第三十八条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«惠州市».«草案征求意见»

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
按索引 2026-04-01 公布版本，2026-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«揭阳市».«草案征求意见»

/- 原文 · 第五十八条
第五十八条　市人民代表大会常务委员会有关工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、各县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
列入市人民代表大会常务委员会会议议程的地方性法规案，应当在市人民代表大会常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发作为市人民代表大会常务委员会会议审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«揭阳市».«草案征求意见»

/- 《梅州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921c7f71096336
按索引 2024-08-06 公布版本，2024-08-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«梅州市».«草案征求意见»

/- 原文 · 第五十五条
第五十五条　常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«梅州市».«草案征求意见»

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
按索引 2024-12-03 公布版本，2024-12-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«汕头市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等通过报纸、网络向社会公布，征求社会公众意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见及其采纳的情况应当向社会通报。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«汕头市».«草案征求意见»

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
按索引 2024-06-07 公布版本，2024-06-07 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«汕尾市».«草案征求意见»

/- 原文 · 第四十条
第四十条　列入市人民代表大会常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«汕尾市».«草案征求意见»

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
按索引 2024-10-15 公布版本，2024-10-15 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«江门市».«草案征求意见»

/- 原文 · 第五十四条
第五十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«江门市».«草案征求意见»

/- 《河源市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199083cbef04f34
按索引 2025-08-20 公布版本，2025-08-20 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«河源市».«草案征求意见»

/- 原文 · 第五十三条
第五十三条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会有关工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
常务委员会有关的工作机构应当将法规草案发送相关领域的市人民代表大会代表、各县（区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«河源市».«草案征求意见»

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
按索引 2024-04-15 公布版本，2024-04-15 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«清远市».«草案征求意见»

/- 原文 · 第五十七条
第五十七条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会有关工作机构应当听取各方面的意见。听取意见可以采用座谈会、论证会、听证会等多种形式。
常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、各县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«清远市».«草案征求意见»

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
按索引 2024-10-09 公布版本，2024-10-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«湛江市».«草案征求意见»

/- 原文 · 第六十二条
第六十二条　常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«湛江市».«草案征求意见»

/-!
《珠海市文明行为条例》 · 2020年11月27日通过，2021年1月20日广东省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
对照文本 https://law.nlaw.org/regulations/%E5%B9%BF%E4%B8%9C/ff80808177e757ac01780021310919d4/

第23条餐饮经营者行为规范（节俭消费提示制度及最低消费）　餐饮经营者应当建立节俭消费提示制度，不得设置最低消费。

模型适用于餐饮经营者，输入为是否已建立节俭消费提示制度以及是否设置最低消费。
-/

namespace LocalLaw.«广东省».«珠海市».«文明行为»

/- 原文 · 第二十三条（全文）
第二十三条 餐饮服务提供者应当率先厉行节俭，杜绝餐饮浪费，自觉遵守下列行为：
餐饮经营者应当建立节俭消费提示制度，引导消费者合理点餐，不得设置最低消费，鼓励推出有利于减少餐饮浪费的新产品、新模式、新业态；
（二）国家机关、企业事业单位、群团组织和其他社会组织等各单位食堂应当建立健全节约用餐制度，实行用餐人员动态管理，切实做到按用餐人数采购、配餐；
（三）各级各类学校应当加强食堂管理，把厉行节约、反对浪费作为日常教育内容，培养学生的节约习惯。
-/
def meetsDiningRequirements (promptSystem minimumSpend : Bool) : Prop :=
  promptSystem = true ∧ minimumSpend = false

theorem minimum_spend_violates_requirement (promptSystem : Bool) :
    ¬ meetsDiningRequirements promptSystem true := by
  simp [meetsDiningRequirements]

example : meetsDiningRequirements true false := by unfold meetsDiningRequirements; decide
example : ¬ meetsDiningRequirements true true := by unfold meetsDiningRequirements; decide
example : ¬ meetsDiningRequirements false false := by unfold meetsDiningRequirements; decide

end LocalLaw.«广东省».«珠海市».«文明行为»

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
按索引 2024-06-03 公布版本，2024-06-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«肇庆市».«草案征求意见»

/- 原文 · 第五十条
第五十条　列入常务委员会会议议程的地方性法规案，有关的专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采取座谈会、论证会、听证会等多种形式。
常务委员会工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见及其采纳的情况应当向社会通报。
征求意见的情况整理后，可以根据需要印发，作为常务委员会会议审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«肇庆市».«草案征求意见»

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
按索引 2024-08-02 公布版本，2024-08-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«茂名市».«草案征求意见»

/- 原文 · 第五十三条
第五十三条　常务委员会有关的工作机构应当将法规草案发送相关领域的市人民代表大会代表，区、县级市人民代表大会常务委员会以及有关机关、组织和专家征求意见。征求意见的时间一般不少于十五天。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«茂名市».«草案征求意见»

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
按索引 2024-12-18 公布版本，2024-12-18 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«阳江市».«草案征求意见»

/- 原文 · 第五十条
第五十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«阳江市».«草案征求意见»

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
按索引 2024-09-30 公布版本，2024-09-30 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«韶关市».«草案征求意见»

/- 原文 · 第四十八条
第四十八条　常务委员会工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、县（市、区）人大常委会以及有关机关、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见。但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广东省».«韶关市».«草案征求意见»

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
按索引 2025-10-01 公布版本，2025-10-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«草案征求意见»

/- 原文 · 第四十八条
第四十八条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。
向社会公开征求意见的时间一般不少于三十日。
向社会公开征求意见的情况，由常务委员会法制工作机构负责收集并研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«北海市».«草案征求意见»

/-!
《南宁市公园条例》 · 2018年7月26日通过，2018年11月28日广西壮族自治区人大常委会批准，2021年7月28日获批修正
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baee7c3310dcf
对照文本 https://gxfjylxh.cn/Htmls/news/202404/141.html

第29条第二款第二、三句　公园内车辆行驶最高时速为十五公里，执行紧急任务的车辆除外。

本规则适用于已在公园内行驶的车辆。最高时速以米每小时计，紧急任务由外部核定。
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«公园»

/- 原文 · 第二十九条（全文）
第二十九条  除以下车辆外，其他车辆未经公园管理机构准许，不得进入公园：
（一）老年人、残疾人的非机动轮椅车，婴儿手推车；
（二）正在执行任务的公安、消防、救护、抢险等特种车辆；
（三）在设有自行车道的公园，未安装动力驱动装置的自行车。
准许进入公园的车辆，应当按照公园管理机构规定的路线行驶，在指定的地点停放。公园内车辆行驶最高时速不得超过十五公里。但执行紧急任务的车辆除外。
-/
def meetsSpeedRule (speedMetersPerHour : Nat) (emergencyDuty : Bool) : Prop :=
  speedMetersPerHour ≤ 15000 ∨ emergencyDuty = true

theorem above_park_limit_iff_emergency (speedMetersPerHour : Nat) (emergencyDuty : Bool)
    (aboveLimit : 15000 < speedMetersPerHour) :
    meetsSpeedRule speedMetersPerHour emergencyDuty ↔ emergencyDuty = true := by
  simp [meetsSpeedRule, Nat.not_le_of_gt aboveLimit]

example : meetsSpeedRule 15000 false := by unfold meetsSpeedRule; decide
example : ¬ meetsSpeedRule 15001 false := by unfold meetsSpeedRule; decide
example : meetsSpeedRule 15001 true := by unfold meetsSpeedRule; decide

end LocalLaw.«广西壮族自治区».«南宁市».«公园»

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
按索引 2025-08-08 公布版本，2025-08-08 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«崇左市».«草案征求意见»

/- 原文 · 第四十条
第四十条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«崇左市».«草案征求意见»

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
按索引 2025-09-30 公布版本，2025-09-30 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«来宾市».«草案征求意见»

/- 原文 · 第四十七条
第四十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。收集到的意见由常务委员会法制工作机构研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«来宾市».«草案征求意见»

/- 《柳州市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bff6ab767c11
按索引 2025-06-18 公布版本，2025-06-18 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«柳州市».«草案征求意见»

/- 原文 · 第四十一条
第四十一条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
经一次常务委员会会议审议即交付表决的法规案，不适用前款的规定。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«柳州市».«草案征求意见»

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
按索引 2026-06-05 公布版本，2026-09-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«梧州市».«草案征求意见»

/- 原文 · 第四十一条
第四十一条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«梧州市».«草案征求意见»

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
按索引 2026-04-02 公布版本，2026-04-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«河池市».«草案征求意见»

/- 原文 · 第四十五条
第四十五条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
各部门、组织和公民提出的意见，由常务委员会法制工作机构研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«河池市».«草案征求意见»

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
按索引 2025-08-09 公布版本，2025-08-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«玉林市».«草案征求意见»

/- 原文 · 第五十一条
第五十一条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等在玉林人大网、新闻媒体上公布，向社会公开征求意见，但是经主任会议决定不公布的除外。
向社会公开征求意见的时间一般不少于三十日。
向社会公开征求意见的情况，由常务委员会法制工作机构收集并研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«玉林市».«草案征求意见»

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
按索引 2025-12-09 公布版本，2025-12-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«百色市».«草案征求意见»

/- 原文 · 第四十八条
第四十八条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于三十日。
向社会公布征求意见的情况，由常务委员会法制工作机构收集并研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«百色市».«草案征求意见»

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
按索引 2025-10-09 公布版本，2025-10-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«贵港市».«草案征求意见»

/- 原文 · 第四十八条
第四十八条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«贵港市».«草案征求意见»

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
按索引 2026-04-01 公布版本，2026-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«钦州市».«草案征求意见»

/- 原文 · 第四十七条
第四十七条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，公开征求意见，但是经主任会议决定不公布的除外。
向社会公开征求意见的时间一般不少于三十日。
各部门、组织和公民提出的意见送常务委员会法制工作机构研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«钦州市».«草案征求意见»

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
按索引 2026-06-11 公布版本，2026-08-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«防城港市».«草案征求意见»

/- 原文 · 第四十七条
第四十七条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于三十日。
向社会公布征求意见的情况，由常务委员会法制工作机构收集并研究处理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«广西壮族自治区».«防城港市».«草案征求意见»

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
按索引 2025-06-19 公布版本，2025-06-19 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«草案征求意见»

/- 原文 · 第三十八条
第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
常务委员会法制工作机构应当将法规草案发送有关机关、组织、市人民代表大会代表和自治区人民代表大会常务委员会有关工作机构征求意见。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«乌鲁木齐市».«草案征求意见»

/- 《伊犁哈萨克自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce67e1fa1908
按索引 2025-04-11 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«草案征求意见»

/- 原文 · 第三十六条
第三十六条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«伊犁哈萨克自治州».«草案征求意见»

/- 《克孜勒苏柯尔克孜自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24f6ec07758
按索引 2025-04-23 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«草案征求意见»

/- 原文 · 第三十五条
第三十五条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«克孜勒苏柯尔克孜自治州».«草案征求意见»

/- 《克拉玛依市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191598692230fe1
按索引 2024-06-20 公布版本，2024-06-20 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«草案征求意见»

/- 原文 · 第二十八条
第二十八条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«草案征求意见»

/- 《博尔塔拉蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196ce7c2f191952
按索引 2025-04-17 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«草案征求意见»

/- 原文 · 第三十七条
第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，送法制委员会和有关的专门委员会，并根据需要，印发常务委员会会议。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«博尔塔拉蒙古自治州».«草案征求意见»

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
按索引 2024-10-10 公布版本，2024-10-10 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«草案征求意见»

/- 原文 · 第四十三条
第四十三条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等，在报纸或者其他媒体上公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«草案征求意见»

/- 《巴音郭楞蒙古自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196d212fd494abd
按索引 2025-04-16 公布版本，2025-04-16 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«草案征求意见»

/- 原文 · 第四十四条
第四十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«草案征求意见»

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
按索引 2025-04-30 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«新疆维吾尔自治区».«昌吉回族自治州».«草案征求意见»

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
按索引 2017-05-31 公布版本，2017-05-31 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«江西省».«上饶市».«草案征求意见»

/- 原文 · 第四十一条
第四十一条　列入市人民代表大会常务委员会会议议程的法规案，市人民代表大会常务委员会有关工作机构应当在市人民代表大会常务委员会会议后将法规草案及其说明等在上饶人大网站等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«江西省».«上饶市».«草案征求意见»

/-!
《南昌市电梯安全管理条例》 · 2024年12月30日通过，2025年3月26日江西省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a60ec7604076
对照文本 https://www.nc.gov.cn/scgzbz/scjggzhbz/202506/8486a36ccc0547c48d31be49450034c9.shtml

第31条第一款第一句及第二款第二分句　电梯检验、检测应在受理后二十个工作日内完成，经机构负责人批准可延长十个工作日，整改期限不计入。

输入为从受理到完成的工作日数，已依法扣除整改期限。是否经机构负责人批准延长由外部核定。
-/

namespace LocalLaw.«江西省».«南昌市».«电梯安全»

/- 原文 · 第三十一条（全文）
第三十一条　电梯检验、检测机构应当自受理之日起二十个工作日内完成检验、检测；经本机构负责人批准，可以延长十个工作日。检验、检测工作完成后五个工作日内，出具检验、检测报告。
电梯经检验、检测发现问题需要整改的，电梯使用管理人应当按照国家安全技术规范进行整改；整改期限不计入检验、检测期限。
-/
def timelyCompletion (countedWorkdays : Nat) (extensionApproved : Bool) : Prop :=
  countedWorkdays ≤ (if extensionApproved then 30 else 20)

theorem completion_after_twenty_iff_approved (countedWorkdays : Nat)
    (extensionApproved : Bool) (afterBase : 20 < countedWorkdays) (withinExtended : countedWorkdays ≤ 30) :
    timelyCompletion countedWorkdays extensionApproved ↔ extensionApproved = true := by
  cases extensionApproved <;> simp [timelyCompletion, withinExtended] <;> omega

example : timelyCompletion 20 false := by unfold timelyCompletion; decide
example : ¬ timelyCompletion 21 false := by unfold timelyCompletion; decide
example : timelyCompletion 30 true := by unfold timelyCompletion; decide
example : ¬ timelyCompletion 31 true := by unfold timelyCompletion; decide

end LocalLaw.«江西省».«南昌市».«电梯安全»

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
按索引 2017-03-29 公布版本，2017-03-29 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«江西省».«吉安市».«草案征求意见»

/- 原文 · 第四十二条
第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«江西省».«吉安市».«草案征求意见»

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
按索引 2017-04-06 公布版本，2017-04-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«江西省».«赣州市».«草案征求意见»

/- 原文 · 第四十三条
第四十三条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等在《赣南日报》和赣州人大网站等媒体上向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«江西省».«赣州市».«草案征求意见»

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
按索引 2026-06-05 公布版本，2026-07-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«河北省».«承德市».«草案征求意见»

/- 原文 · 第三十六条
第三十六条　列入常务委员会会议议程的法规案，经常务委员会审议后，法制工作机构应当根据常务委员会组成人员和有关专门委员会的审议意见，对法规草案进行修改，并将修改后的法规草案公开向社会征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«河北省».«承德市».«草案征求意见»

/-!
《石家庄市供热用热条例》 · 2022年8月24日修订，2022年9月28日河北省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184378986371fe7

第40条第一款　供热单位原因造成室温不达标或停热超过二十四小时的，供热单位应按规定或合同约定将相关热费退至用户指定账户。

以连续停热时长的整分钟数为输入。室温是否达标及原因是否归于供热单位由外部认定。
-/

namespace LocalLaw.«河北省».«石家庄市».«供热用热»

/- 原文 · 第四十条（全文）
第四十条　因供热单位原因导致热用户室内温度不达标或者停止供热超过二十四小时的，供热单位应当按照规定或者合同约定退还不达标天数的热费到热用户指定账户。
具体退费办法由市人民政府制定。
-/
def refundRequired (providerCaused belowStandard : Bool) (outageMinutes : Nat) : Prop :=
  providerCaused = true ∧ (belowStandard = true ∨ 1440 < outageMinutes)

theorem refund_at_24_iff (belowStandard : Bool) :
    refundRequired true belowStandard 1440 ↔ belowStandard = true := by
  simp [refundRequired]

example : ¬ refundRequired true false 1440 := by
  unfold refundRequired
  decide

example : refundRequired true false 1441 := by
  unfold refundRequired
  decide

example : ¬ refundRequired false true 1441 := by
  unfold refundRequired
  decide

end LocalLaw.«河北省».«石家庄市».«供热用热»

/- 《秦皇岛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019169911bee3e06
按索引 2024-07-30 公布版本，2024-07-30 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«河北省».«秦皇岛市».«草案征求意见»

/- 原文 · 第四十五条
第四十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等在秦皇岛人大网站或者《秦皇岛日报》上向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«河北省».«秦皇岛市».«草案征求意见»

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
按索引 2025-06-11 公布版本，2025-07-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«河北省».«邢台市».«草案征求意见»

/- 原文 · 第三十七条
第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«河北省».«邢台市».«草案征求意见»

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
按索引 2026-08-02 公布版本，2026-09-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«河北省».«邯郸市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的法规案，在法规案提交前，未向社会公开征求意见的，经常务委员会会议审议后，法制工作委员会应当将地方性法规草案向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«河北省».«邯郸市».«草案征求意见»

/-!
《洛阳市停车管理条例》 · 2024年5月8日通过，2024年5月30日河南省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
对照文本 https://law.nlaw.org/regulations/%E6%B2%B3%E5%8D%97/ff808181905e6a0c0190715897d32743/

第22条第一款第一句（首次备案期限）　从事停车设施经营服务的，应在取得营业执照后十五日内向城市管理部门备案。

适用于首次备案。输入为依法计得的办照至备案日数及备案是否向城市管理部门办理。
-/

namespace LocalLaw.«河南省».«洛阳市».«停车管理»

/- 原文 · 第二十二条（全文）
第二十二条　从事停车设施经营服务的，应当依法办理市场主体登记等相关手续，取得营业执照十五日内向城市管理部门备案。经营者应当对所提交材料真实性和合法性负责。
本条例施行前已经投入使用的公共停车设施，经营者应当在本条例施行之日起三十日内向城市管理部门备案。
备案内容发生变更的，经营者应当在变更之日起三十日内向原备案机关变更备案。停车设施终止营业的，应当告知备案机关，并及时向社会公布。
-/
def timelyInitialFiling (days : Nat) (withUrbanManagement : Bool) : Prop :=
  days ≤ 15 ∧ withUrbanManagement = true

theorem late_initial_filing (days : Nat) (withUrbanManagement : Bool) (late : 15 < days) :
    ¬ timelyInitialFiling days withUrbanManagement := by
  intro timely
  exact Nat.not_lt_of_ge timely.1 late

example : timelyInitialFiling 15 true := by unfold timelyInitialFiling; decide
example : ¬ timelyInitialFiling 16 true := by unfold timelyInitialFiling; decide
example : ¬ timelyInitialFiling 15 false := by unfold timelyInitialFiling; decide

end LocalLaw.«河南省».«洛阳市».«停车管理»

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
按索引 2025-10-21 公布版本，2025-10-21 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«河南省».«濮阳市».«草案征求意见»

/- 原文 · 第四十七条
第四十七条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«河南省».«濮阳市».«草案征求意见»

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
按索引 2025-04-18 公布版本，2025-04-18 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«河南省».«焦作市».«草案征求意见»

/- 原文 · 第四十四条
第四十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后，将地方性法规草案向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«河南省».«焦作市».«草案征求意见»

/-
《郑州市轨道交通条例》 · 2026年6月30日市人大常委会通过修改决定，8月1日省人大常委会批准，8月13日公布第三次修正文本
https://www.zzrd.gov.cn/law/show.aspx?nid=101
-/

namespace LocalLaw.«郑州市».«轨道投诉»

/- 原文 · 第三十五条
第三十五条　市交通运输行政主管部门和轨道交通经营单位应当建立投诉受理制度，公布投诉渠道，接受投诉，并应当自接受投诉之日起五个工作日内作出答复。
乘客对轨道交通经营单位答复有异议的，可以向市交通运输行政主管部门申诉，市交通运输行政主管部门应当自接受申诉之日起五个工作日内作出答复。
-/

/- 假定乘客已向经营单位投诉，对答复有异议，向主管部门申诉且已被接受。
first 和 second 分别从接受投诉、接受申诉之日起按工作日计数。没有把申诉前的等待计入，
合计十个工作日是本例的额外前提，不能当作统一办理期限。 -/
def bothTimely (first second : Nat) : Prop :=
  first ≤ 5 ∧ second ≤ 5

theorem tenDaysSplit (first second : Nat) (total : first + second = 10) :
    bothTimely first second ↔ first = 5 ∧ second = 5 := by
  unfold bothTimely
  omega

example : bothTimely 5 5 ∧ ¬ bothTimely 4 6 := by simp [bothTimely]

end LocalLaw.«郑州市».«轨道投诉»

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
按索引 2025-04-08 公布版本，2025-04-08 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«海南省».«三亚市».«草案征求意见»

/- 原文 · 第四十二条
第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«海南省».«三亚市».«草案征求意见»

/-!
《海口市公园条例》 · 2013年8月30日通过，2013年9月25日批准，依2021年6月1日批准的修改决定修正，国家库索引公布日2021年6月11日
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dbd7bf740550a

第13条　综合公园、专类公园出入口周围五十米范围内禁止设置商业服务设施和摊点。

模型以整厘米计距离。布尔参数分别表示出入口是否属于综合公园或专类公园、拟设置物是否为商业服务设施或摊点。
-/

namespace LocalLaw.«海南省».«海口市».«公园»

/- 原文 · 第十三条（全文）
第十三条　综合公园、专类公园出入口周围五十米范围内禁止设置商业服务设施和摊点。
-/
def prohibitedPlacement (coveredPark coveredPlacement : Bool) (distanceCm : Nat) : Prop :=
  coveredPark = true ∧ coveredPlacement = true ∧ distanceCm ≤ 5000

theorem fifty_meters_is_within_prohibition :
    prohibitedPlacement true true 5000 := by
  unfold prohibitedPlacement
  decide

example : prohibitedPlacement true true 4999 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement true true 5001 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement false true 4999 := by unfold prohibitedPlacement; decide
example : ¬ prohibitedPlacement true false 4999 := by unfold prohibitedPlacement; decide

end LocalLaw.«海南省».«海口市».«公园»

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
按索引 2024-12-17 公布版本，2024-12-17 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«湖北省».«咸宁市».«草案征求意见»

/- 原文 · 第四十条
第四十条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«湖北省».«咸宁市».«草案征求意见»

/-!
《宜昌市养犬管理条例》 · 2022年10月28日通过，2022年11月25日湖北省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e

第11条　已经取得免疫证明的，养犬人应在免疫有效期届满前再次为犬只接种狂犬病疫苗。

以已取得免疫证明的犬只为对象，并以同一时间基准表示再次接种和免疫有效期届满的时点。
-/

namespace LocalLaw.«湖北省».«宜昌市».«养犬管理»

/- 原文 · 第十一条（全文）
第十一条  本市依法实行犬只狂犬病强制免疫制度。养犬人应当在犬只出生满九十日起十五日内到农业农村部门确定的动物狂犬病免疫接种点接种狂犬病疫苗，并领取免疫证明。已经取得免疫证明的，养犬人应当在免疫有效期届满前，再次对犬只接种疫苗。
农业农村部门应当合理设置动物狂犬病免疫接种点，指导、督促动物狂犬病免疫接种点建立犬只免疫数据库，及时汇总、整理犬只免疫信息。
禁止饲养未经狂犬病免疫的犬只。
-/
def renewalTimely (vaccinationTime expiryTime : Nat) : Prop :=
  vaccinationTime < expiryTime

theorem renewal_at_expiry_is_late (expiryTime : Nat) :
    ¬ renewalTimely expiryTime expiryTime := by
  simp [renewalTimely]

example : renewalTimely 99 100 := by unfold renewalTimely; decide
example : ¬ renewalTimely 100 100 := by unfold renewalTimely; decide
example : ¬ renewalTimely 101 100 := by unfold renewalTimely; decide

end LocalLaw.«湖北省».«宜昌市».«养犬管理»

/-!
《武汉市既有住宅加装电梯条例》 · 2025年8月27日武汉市人大常委会通过，9月25日湖北省人大常委会批准，2026年1月1日起施行
https://zgj.wuhan.gov.cn/xxgk/zcfgyjd_1/qtzdgkwj/202601/t20260126_2718333.shtml

仅处理属于本条例范围的同一住宅单元。专有部分面积采用相同的精确单位。
总量、参与量和同意量按同一口径汇总，人数与面积的对应关系由调用方核实。
本模型不判断其他申报、审查和施工条件。
-/

namespace LocalLaw.«湖北省».«武汉市».«加装电梯»

/- 原文 · 第七条（全文）
第七条　加装电梯应当由所在单元房屋专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，并经参与表决专有部分面积四分之三以上的业主且参与表决人数四分之三以上的业主同意。
加装电梯需要占用业主专有部分的，还应当征得该专有部分的业主同意。
-/
structure Vote where
  total : Nat
  voting : Nat
  yes : Nat

def passes (v : Vote) : Prop :=
  0 < v.total ∧ v.yes ≤ v.voting ∧ v.voting ≤ v.total ∧
    2 * v.total ≤ 3 * v.voting ∧ 3 * v.voting ≤ 4 * v.yes

def meets (people area : Vote) (usesPrivate consent : Bool) : Prop :=
  passes people ∧ passes area ∧ (usesPrivate = true → consent = true)

theorem at_least_half (people area : Vote) (usesPrivate consent : Bool)
    (h : meets people area usesPrivate consent) :
    people.total ≤ 2 * people.yes ∧ area.total ≤ 2 * area.yes := by
  unfold meets passes at h
  omega

-- 6 户各 100 平方米。4 户参加、3 户同意，两个门槛都恰好达到。
example : meets ⟨6, 4, 3⟩ ⟨600, 400, 300⟩ false false := by
  simp [meets, passes]
-- 同意户数和面积未变，若全员参加，同意比例变为一半。
example : ¬ meets ⟨6, 6, 3⟩ ⟨600, 600, 300⟩ false false := by
  simp [meets, passes]
-- 表决达标也不能替代被占用专有部分业主的同意。
example : ¬ meets ⟨6, 4, 3⟩ ⟨600, 400, 300⟩ true false := by
  simp [meets, passes]

end LocalLaw.«湖北省».«武汉市».«加装电梯»

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
按索引 2025-10-15 公布版本，2025-10-15 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«湖南省».«常德市».«草案征求意见»

/- 原文 · 第二十七条
第二十七条　列入常务委员会会议议程的地方性法规案，常务委员会法制工作委员会应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等通过常德人大网向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«湖南省».«常德市».«草案征求意见»

/- 《永州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019be34661450e20
按索引 2025-12-25 公布版本，2026-02-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«湖南省».«永州市».«草案征求意见»

/- 原文 · 第三十二条
第三十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«湖南省».«永州市».«草案征求意见»

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
按索引 2018-04-18 公布版本，2018-06-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«湖南省».«湘潭市».«草案征求意见»

/- 原文 · 第二十八条
第二十八条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案、法规草案修改稿及其起草、修改的说明等通过《湘潭日报》、湘潭人大网等媒体向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«湖南省».«湘潭市».«草案征求意见»

/-
《长沙市轨道交通条例》 · 2026年4月28日市人大常委会通过修改决定，5月29日省人大常委会批准，6月11日公布修正文本
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef24be87715b3
-/

namespace LocalLaw.«长沙市».«轨道投诉»

/- 原文 · 第五十三条
第五十三条　轨道交通运营单位应当在轨道交通车站、列车内的明显位置公布市交通运输行政主管部门及本单位的投诉受理电话、通信地址和电子邮件信箱，方便乘客投诉和社会监督。
轨道交通运营单位对乘客投诉应当及时答复；需要调查的，轨道交通运营单位应当自受理投诉之日起十个工作日内作出答复。乘客对答复有异议的，可以向市交通运输行政主管部门申诉。
市交通运输行政主管部门应当自受理乘客投诉或者申诉之日起十个工作日内作出答复。
轨道交通运营单位应当将乘客投诉及处理情况汇总，并定期向市交通运输行政主管部门报告。
-/

/- 假定投诉需要调查，且乘客对运营单位的答复有异议，申诉也已受理。
两个工作日数由各自受理起点算至各自答复之日，不含乘客考虑是否申诉的时间。
本模型只检验明确写出的天数，不把一般的“及时答复”统一换算为十个工作日。 -/
def complaintOnTime (workdays : Nat) : Prop := workdays ≤ 10
def appealOnTime (workdays : Nat) : Prop := workdays ≤ 10

theorem bothReplies (complaint appeal : Nat) :
    complaintOnTime complaint ∧ appealOnTime appeal ↔ max complaint appeal ≤ 10 := by
  unfold complaintOnTime appealOnTime
  omega

example : complaintOnTime 10 ∧ appealOnTime 10 := by
  simp [complaintOnTime, appealOnTime]
example : ¬ (complaintOnTime 9 ∧ appealOnTime 11) := by
  simp [complaintOnTime, appealOnTime]

end LocalLaw.«长沙市».«轨道投诉»

/-!
《兰州牛肉拉面产业促进条例》 · 2026年6月23日通过，2026年9月23日甘肃省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9be2700573a

第23条第二款　兰州牛肉拉面生产经营者应依法检验自产产品。经检验不符合食品安全标准的产品不得销售，并应依法处置。

以本市行政区域内生产经营者自产的兰州牛肉拉面产品为对象。
检验结论和是否依法处置由外部核定。
-/

namespace LocalLaw.«甘肃省».«兰州市».«牛肉拉面»

/- 原文 · 第二十三条（全文）
第二十三条　市、县（区）人民政府市场监管部门应当对兰州牛肉拉面产品进行定期或者不定期的抽样检验，向社会公布检验结果。
兰州牛肉拉面生产经营者应当依法对其生产的兰州牛肉拉面产品开展食品检验，经检验不符合食品安全标准的，不得销售，并依法处置。
-/
inductive Inspection where
  | notInspected
  | meetsStandard
  | failsStandard

def meetsInspectionRule (result : Inspection) (sold lawfullyDisposed : Bool) : Prop :=
  match result with
  | .notInspected => False
  | .meetsStandard => True
  | .failsStandard => sold = false ∧ lawfullyDisposed = true

theorem failed_inspection_iff (sold lawfullyDisposed : Bool) :
    meetsInspectionRule .failsStandard sold lawfullyDisposed ↔
      sold = false ∧ lawfullyDisposed = true := by
  rfl

example : ¬ meetsInspectionRule .notInspected false false := by
  unfold meetsInspectionRule
  decide

example : meetsInspectionRule .meetsStandard true false := by
  unfold meetsInspectionRule
  decide

example : meetsInspectionRule .failsStandard false true := by
  unfold meetsInspectionRule
  decide

example : ¬ meetsInspectionRule .failsStandard true true := by
  unfold meetsInspectionRule
  decide

example : ¬ meetsInspectionRule .failsStandard false false := by
  unfold meetsInspectionRule
  decide

end LocalLaw.«甘肃省».«兰州市».«牛肉拉面»

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
按索引 2025-06-23 公布版本，2025-07-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«嘉峪关市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面的意见，听取意见可以采取座谈会、论证会、书面征询等多种形式。
常务委员会工作机构应当将法规草案发送有关机关、组织、基层立法联系点和相关领域的人大代表、专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«甘肃省».«嘉峪关市».«草案征求意见»

/- 《定西市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019416651c4a560a
按索引 2024-12-06 公布版本，2024-12-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«定西市».«草案征求意见»

/- 原文 · 第四十条
第四十条　列入市人民代表大会常务委员会会议议程的法规案，市人民代表大会法制委员会、有关的专门委员会和常务委员会工作机构应当听取各方面意见。听取意见可以采取座谈会、论证会、听证会等多种形式。并将法规草案发送有关单位和市人民代表大会常务委员会立法顾问、有关专家、基层立法联系点征求意见。
列入市人民代表大会常务委员会会议议程的法规案，应当在市人民代表大会常务委员会会议后将法规草案向社会公布，征求意见，但是经市人民代表大会常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。市人民代表大会常务委员会法制工作机构负责意见的收集、整理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«甘肃省».«定西市».«草案征求意见»

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
按索引 2024-08-01 公布版本，2024-09-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«平凉市».«草案征求意见»

/- 原文 · 第三十二条
第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«甘肃省».«平凉市».«草案征求意见»

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
按索引 2024-08-13 公布版本，2024-09-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«庆阳市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入市人民代表大会常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及起草、修改、废止的说明等向社会公布，征求意见，但经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或电子邮件等方式向常务委员会法制工作机构提出，由法制工作机构负责收集、整理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«甘肃省».«庆阳市».«草案征求意见»

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
按索引 2024-06-11 公布版本，2024-06-11 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«武威市».«草案征求意见»

/- 原文 · 第四十四条
第四十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改、废止的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或电子邮件等方式向常务委员会法制工作机构提出，由法制工作机构负责收集、整理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«甘肃省».«武威市».«草案征求意见»

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
按索引 2024-07-31 公布版本，2024-08-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«白银市».«草案征求意见»

/- 原文 · 第四十三条
第四十三条　列入常务委员会会议议程的法规案，应当在常务委员会第一次审议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«甘肃省».«白银市».«草案征求意见»

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
按索引 2024-08-13 公布版本，2024-08-13 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«酒泉市».«草案征求意见»

/- 原文 · 第三十八条
第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或电子邮件等方式提出，由常务委员会工作机构负责收集、整理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«甘肃省».«酒泉市».«草案征求意见»

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
按索引 2025-04-18 公布版本，2025-04-19 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«陇南市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或者电子邮件等方式向常务委员会工作机构提出，由常务委员会法制工作机构负责收集、整理。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«甘肃省».«陇南市».«草案征求意见»

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
按索引 2024-10-02 公布版本，2024-10-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«三明市».«草案征求意见»

/- 原文 · 第四十一条
第四十一条　列入常务委员会会议议程的法规案，应当将法规草案在三明人大网站或者《三明日报》等媒体上公布，向社会公开征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«三明市».«草案征求意见»

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
按索引 2024-12-01 公布版本，2024-12-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«南平市».«草案征求意见»

/- 原文 · 第三十八条
第三十八条　列入常务委员会会议议程的法规案，应当将法规草案在常务委员会门户网站或者本市的报纸上向社会公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«南平市».«草案征求意见»

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
按索引 2025-06-03 公布版本，2025-06-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«厦门市».«草案征求意见»

/- 原文 · 第四十二条
第四十二条　列入常务委员会会议议程的法规案，应当将法规草案在报纸或者网络上公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«厦门市».«草案征求意见»

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
按索引 2025-03-28 公布版本，2025-03-28 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«宁德市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当将法规草案在宁德人大网或者闽东日报上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«宁德市».«草案征求意见»

/- 《泉州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7ff153f6357
按索引 2024-12-06 公布版本，2024-12-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«泉州市».«草案征求意见»

/- 原文 · 第三十七条
第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«泉州市».«草案征求意见»

/- 《漳州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966738fb75542a
按索引 2025-04-01 公布版本，2025-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«漳州市».«草案征求意见»

/- 原文 · 第三十八条
第三十八条　列入常务委员会会议议程的法规案，应当将法规草案在漳州人大网或者本市的报纸上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«漳州市».«草案征求意见»

/-!
《福州市城市养犬管理条例》 · 2023年8月29日通过，2023年9月22日福建省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4237592e5f15
对照文本 https://rd.fuzhou.gov.cn/fzdfxfg/202311/t20231110_4714902.htm

第18条第一款　养犬登记证或犬牌遗失后，应在十五日内向原登记机关申请补发。

适用于养犬登记证或犬牌已遗失且已提出补发申请的情形。输入为依法计得的日数，以及申请是否向原登记机关提出。
-/

namespace LocalLaw.«福建省».«福州市».«城市养犬»

/- 原文 · 第十八条（全文）
第十八条　养犬登记证或者犬牌遗失的，养犬人应当自遗失之日起十五日内向原登记机关申请补发。
禁止伪造、变造、涂改、冒用、转让、买卖养犬登记证、犬牌、犬只身份识别信息、犬只狂犬病免疫证明。
-/
def timelyReplacement (days : Nat) (originalAuthority : Bool) : Prop :=
  days ≤ 15 ∧ originalAuthority = true

theorem late_replacement_application (days : Nat) (originalAuthority : Bool)
    (late : 15 < days) : ¬ timelyReplacement days originalAuthority := by
  intro timely
  exact Nat.not_lt_of_ge timely.1 late

example : timelyReplacement 15 true := by unfold timelyReplacement; decide
example : ¬ timelyReplacement 16 true := by unfold timelyReplacement; decide
example : ¬ timelyReplacement 15 false := by unfold timelyReplacement; decide

end LocalLaw.«福建省».«福州市».«城市养犬»

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
按索引 2025-03-28 公布版本，2025-03-28 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«莆田市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当将法规草案在莆田人大网或者本市的报纸等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«莆田市».«草案征求意见»

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
按索引 2025-04-02 公布版本，2025-04-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«龙岩市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案在常务委员会门户网站或者本市范围内发行的报纸上向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«龙岩市».«草案征求意见»

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
按索引 2019-03-27 公布版本，2019-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«西藏自治区».«山南市».«草案征求意见»

/- 原文 · 第三十九条
第三十九条　列入常务委员会会议议程的地方性法规案，法制委员会、有关专门委员会和常务委员会工作机构应当听取各方面的意见。听取意见可以采取座谈会、论证会、听证会等多种形式。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议审议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日，征求意见的情况应当向社会通报。
常务委员会工作机构应当收集整理分组审议的意见和各方面提出的意见以及其他有关资料，分送法制委员会和有关专门委员会，并根据需要，印发常务委员会会议。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«西藏自治区».«山南市».«草案征求意见»

/-!
《拉萨市机动车停车场条例》 · 2024年7月24日通过，2024年7月31日西藏自治区人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6

第7条　确需变更机动车停车场专项规划的，应报市人民政府批准，且不得减少停车泊位总数。

以确需变更的机动车停车场专项规划为对象，输入为变更前后各自的泊位总数及是否经市人民政府批准。
-/

namespace LocalLaw.«西藏自治区».«拉萨市».«机动车停车场»

/- 原文 · 第七条（全文）
第七条　市城市管理主管部门应当会同公安机关交通管理、交通运输、住房和城乡建设、发展改革和自然资源等主管部门组织编制机动车停车场专项规划，报市人民政府批准后实施。
任何单位和个人不得随意变更机动车停车场专项规划。确需变更的，应当报市人民政府批准，但不得减少停车泊位总数。
-/
def amendmentMeetsRule (beforeSpaces afterSpaces : Nat) (approved : Bool) : Prop :=
  approved = true ∧ beforeSpaces ≤ afterSpaces

theorem unchanged_total_iff (spaces : Nat) (approved : Bool) :
    amendmentMeetsRule spaces spaces approved ↔ approved = true := by
  simp [amendmentMeetsRule]

example : amendmentMeetsRule 80 80 true := by unfold amendmentMeetsRule; decide
example : ¬ amendmentMeetsRule 80 79 true := by unfold amendmentMeetsRule; decide
example : ¬ amendmentMeetsRule 80 81 false := by unfold amendmentMeetsRule; decide

end LocalLaw.«西藏自治区».«拉萨市».«机动车停车场»

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
按索引 2026-06-01 公布版本，2026-06-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«西藏自治区».«那曲市».«草案征求意见»

/- 原文 · 第四十六条
第四十六条　列入市人民代表大会常务委员会会议议程的法规案，应当在市人民代表大会常务委员会会议后，将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«西藏自治区».«那曲市».«草案征求意见»

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
按索引 2025-03-31 公布版本，2025-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«贵州省».«六盘水市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«贵州省».«六盘水市».«草案征求意见»

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
按索引 2024-03-28 公布版本，2024-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«贵州省».«安顺市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«贵州省».«安顺市».«草案征求意见»

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
按索引 2025-04-01 公布版本，2025-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«贵州省».«毕节市».«草案征求意见»

/- 原文 · 第三十八条
第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«贵州省».«毕节市».«草案征求意见»

/-!
《贵阳市停车场条例》 · 2022年12月9日通过，2023年3月25日贵州省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774

第17条　在道路停车泊位停放不超过15分钟，或在其他停车场停放不超过30分钟，免收机动车停放服务费。

以停放地点和实际停放时长为输入，时长单位为秒。本模型判定第一、二项的时长免收情形。
-/

namespace LocalLaw.«贵州省».«贵阳市».«停车场»

/- 原文 · 第十七条（全文）
第十七条　有下列情形之一的，免收机动车停放服务费：
（一）在道路停车泊位停放不超过15分钟的；
（二）在道路停车泊位以外的其他停车场停放不超过30分钟的；
（三）执行任务的军车、制式警车、消防车、抢险救灾车，执行紧急服务的救护车、市政设施维护维修车和殡葬车。
超过免费停放时长的，按照实际停放时长计费。
法律、法规对免收机动车停放服务费有其他规定的，从其规定。
-/
def durationExempt (onRoad : Bool) (seconds : Nat) : Prop :=
  seconds ≤ (if onRoad then 900 else 1800)

theorem over_fifteen_iff (onRoad : Bool) (seconds : Nat)
    (longer : 900 < seconds) (within : seconds ≤ 1800) :
    durationExempt onRoad seconds ↔ onRoad = false := by
  cases onRoad <;> simp [durationExempt, longer, within]

example : durationExempt true 900 := by unfold durationExempt; decide
example : ¬ durationExempt true 901 := by unfold durationExempt; decide
example : durationExempt false 1800 := by unfold durationExempt; decide
example : ¬ durationExempt false 1801 := by unfold durationExempt; decide

end LocalLaw.«贵州省».«贵阳市».«停车场»

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
按索引 2025-03-31 公布版本，2025-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«贵州省».«遵义市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«贵州省».«遵义市».«草案征求意见»

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
按索引 2025-04-01 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«贵州省».«铜仁市».«草案征求意见»

/- 原文 · 第三十七条
第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«贵州省».«铜仁市».«草案征求意见»

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
按索引 2026-04-11 公布版本，2026-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«贵州省».«黔南布依族苗族自治州».«草案征求意见»

/- 原文 · 第二十五条
第二十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后，将地方性法规草案及其说明等向社会公布、征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«贵州省».«黔南布依族苗族自治州».«草案征求意见»

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
按索引 2025-04-23 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«贵州省».«黔西南布依族苗族自治州».«草案征求意见»

/- 原文 · 第二十五条
第二十五条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后，将地方性法规草案及其说明等向社会公布、征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«贵州省».«黔西南布依族苗族自治州».«草案征求意见»

/-!
《大连市供热用热条例》 · 2024年8月23日大连市人大常委会通过修改决定，9月24日辽宁省人大常委会批准，第三次修正
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8

仅比较无特殊合同约定的居民用户，假定处在供热用热期内。
输入为以十分之一摄氏度表示的某次室温读数。单次达标不能推导全天达标，未达标也不直接推导退费。
-/

namespace LocalLaw.«辽宁省».«大连市».«供热用热»

/- 原文 · 第二十三条（全文）
第二十三条　供热用热期自当年十一月五日至次年四月五日。遇到异常低温天气，市人民政府可以根据气象变化情况，决定提前供热或者延长供热时间，并给予供热单位相应补偿。
供热用热期全天室内温度，居民用户卧室、客厅不得低于十八摄氏度，其他有用热设施的房间不得低于十六摄氏度；非居民用户（不含工业建筑）不得低于十六摄氏度。
对供热用热期限、温度有特殊要求的，由供热用热双方在合同中约定。
-/
inductive Room where
  | bedroom | livingRoom | otherHeated

def minimum : Room → Int
  | .bedroom | .livingRoom => 180
  | .otherHeated => 160

def meets (room : Room) (tenths : Int) : Prop :=
  minimum room ≤ tenths

theorem other_only_iff (t : Int) :
    (meets .otherHeated t ∧ ¬ meets .bedroom t ∧ ¬ meets .livingRoom t) ↔
      160 ≤ t ∧ t < 180 := by
  simp [meets, minimum]

example : ¬ meets .otherHeated 159 ∧ meets .otherHeated 160 := by
  simp [meets, minimum]
example : ¬ meets .bedroom 179 ∧ meets .livingRoom 180 := by
  simp [meets, minimum]

end LocalLaw.«辽宁省».«大连市».«供热用热»

/- 《沈阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196b3cbd14108ff
按索引 2025-04-01 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«辽宁省».«沈阳市».«草案征求意见»

/- 原文 · 第四十九条
第四十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«辽宁省».«沈阳市».«草案征求意见»

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
按索引 2024-08-07 公布版本，2024-08-07 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«咸阳市».«草案征求意见»

/- 原文 · 第三十三条
第三十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«咸阳市».«草案征求意见»

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
按索引 2025-04-14 公布版本，2025-04-14 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«商洛市».«草案征求意见»

/- 原文 · 第三十二条
第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
公民、法人和其他组织可以对法规草案或者法规草案审议稿提出书面意见和建议，送法制工作委员会。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«商洛市».«草案征求意见»

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
按索引 2024-03-26 公布版本，2024-03-26 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«安康市».«草案征求意见»

/- 原文 · 第三十三条
第三十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«安康市».«草案征求意见»

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
按索引 2024-09-29 公布版本，2024-09-29 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«宝鸡市».«草案征求意见»

/- 原文 · 第三十三条
第三十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«宝鸡市».«草案征求意见»

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
按索引 2024-10-09 公布版本，2024-10-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«延安市».«草案征求意见»

/- 原文 · 第三十八条
第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«延安市».«草案征求意见»

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
按索引 2024-06-04 公布版本，2024-06-04 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«榆林市».«草案征求意见»

/- 原文 · 第三十二条
第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«榆林市».«草案征求意见»

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
按索引 2024-05-30 公布版本，2024-05-30 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«汉中市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«汉中市».«草案征求意见»

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
按索引 2024-03-27 公布版本，2024-03-27 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«渭南市».«草案征求意见»

/- 原文 · 第三十二条
第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«渭南市».«草案征求意见»

/-
《西安市公共汽车客运条例》 · 2024年8月14日市人大常委会通过修改决定，9月27日省人大常委会批准，10月30日公布第二次修正文本
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
-/

namespace LocalLaw.«西安市».«公交投诉»

/- 原文 · 第六十条
第六十条　交通运输主管部门和运营企业应当建立投诉受理制度，公布受理方式。受理投诉、举报后，应当及时调查、处理，并在接到投诉、举报之日起十个工作日内将处理结果告知投诉、举报人。对不属于职责范围内的事项，及时移送有关部门，并将移交情况告知投诉、举报人。
-/

/- 只考虑属于本单位职责且已受理的事项。起点是接到投诉或举报之日。
lag 和 afterAcceptance 分别为接到至受理、受理至告知所用的工作日，
由外部按同一日历和计日规则拆分，分界日不重复计入。未判断调查处理是否及时。 -/
def withinNoticeLimit (lag afterAcceptance : Nat) : Prop :=
  lag + afterAcceptance ≤ 10

theorem remainingWindow (lag afterAcceptance : Nat) (h : lag ≤ 10) :
    withinNoticeLimit lag afterAcceptance ↔ afterAcceptance ≤ 10 - lag := by
  unfold withinNoticeLimit
  omega

example : withinNoticeLimit 3 7 ∧ ¬ withinNoticeLimit 3 8 := by
  simp [withinNoticeLimit]

end LocalLaw.«西安市».«公交投诉»

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
按索引 2024-08-06 公布版本，2024-08-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«陕西省».«铜川市».«草案征求意见»

/- 原文 · 第三十二条
第三十二条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案、法规草案审议稿及其起草、修改情况的说明等向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当通过适当方式向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«陕西省».«铜川市».«草案征求意见»

/-!
《西宁市节约用水条例》 · 2023年1月10日修订，2023年6月2日批准，国家库索引公布日2023年6月15日
https://flk.npc.gov.cn/detail?id=ff80818188d322d501895334a8ee126c

第15条　列入规定的重点监控名录且达到规定取水规模的用水单位，应依规定和规范安装用水计量在线监测设备、保存原始监测记录并保证设备正常运行。

列名和取水规模是否达到规定标准由外部核定。安装参数表示是否依国家有关规定和监测计量规范安装在线监测设备。
-/

namespace LocalLaw.«青海省».«西宁市».«节约用水»

/- 原文 · 第十五条（全文）
第十五条　列入国家、省、市级重点监控用水单位名录的取水量达到取水规模以上的用水单位应当按照国家有关规定和监测计量规范，安装用水计量在线监测设备，保存原始监测记录，并保证监测设备正常运行。
-/
def meetsMonitoringRequirement (listed scaleReached installed recordsRetained operating : Bool) : Prop :=
  (listed = true ∧ scaleReached = true) →
    installed = true ∧ recordsRetained = true ∧ operating = true

theorem missing_records_preclude_compliance (installed operating : Bool) :
    ¬ meetsMonitoringRequirement true true installed false operating := by
  intro meets
  cases (meets ⟨rfl, rfl⟩).2.1

example : meetsMonitoringRequirement true true true true true := by unfold meetsMonitoringRequirement; decide
example : ¬ meetsMonitoringRequirement true true true false true := by unfold meetsMonitoringRequirement; decide
example : ¬ meetsMonitoringRequirement true true true true false := by unfold meetsMonitoringRequirement; decide
example : meetsMonitoringRequirement false true false false false := by unfold meetsMonitoringRequirement; decide
example : meetsMonitoringRequirement true false false false false := by unfold meetsMonitoringRequirement; decide

end LocalLaw.«青海省».«西宁市».«节约用水»

/-!
《哈尔滨市电梯安全管理条例》 · 2020年6月30日修正，2020年10月22日黑龙江省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab

第28条　电梯使用管理单位应自电梯报废之日起三十日内向原登记部门办理使用登记证书注销手续。

以已经报废的电梯为对象。输入为从报废日起经过的天数及办理注销的部门是否为原登记部门。
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«电梯安全»

/- 原文 · 第二十八条（全文）
第二十八条  电梯存在无法消除的严重事故隐患，无改造、修理价值，或者达到安全技术规范规定的其他报废条件的，电梯使用管理单位应当按照相关规定予以报废，采取必要措施消除报废电梯及重要零部件的使用功能，并自报废之日起三十日内向原登记部门办理使用登记证书注销手续。
-/
def cancellationMeetsRule (daysSinceScrapping : Nat) (atOriginalAuthority : Bool) : Prop :=
  daysSinceScrapping ≤ 30 ∧ atOriginalAuthority = true

theorem cancellation_at_deadline (atOriginalAuthority : Bool) :
    cancellationMeetsRule 30 atOriginalAuthority ↔ atOriginalAuthority = true := by
  simp [cancellationMeetsRule]

example : cancellationMeetsRule 30 true := by
  unfold cancellationMeetsRule
  decide

example : ¬ cancellationMeetsRule 31 true := by
  unfold cancellationMeetsRule
  decide

example : ¬ cancellationMeetsRule 29 false := by
  unfold cancellationMeetsRule
  decide

end LocalLaw.«黑龙江省».«哈尔滨市».«电梯安全»

/- 《大庆市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34f25aa49c6
按索引 2025-04-01 公布版本，2025-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«黑龙江省».«大庆市».«草案征求意见»

/- 原文 · 第五十九条
第五十九条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议第一次审议后，将地方性法规草案修改文稿向相关领域的市人民代表大会代表以及有关部门、组织、专家和基层立法联系点征求意见，并向社会公布征求意见，但经主任会议决定不公布的除外。
向社会公布征求意见的时间一般不少于三十日，但特殊情况的除外。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«黑龙江省».«大庆市».«草案征求意见»
