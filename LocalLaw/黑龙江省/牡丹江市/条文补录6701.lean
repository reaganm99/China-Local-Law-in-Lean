import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第三十六条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_6a4070e826e5_36 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_6a4070e826e5_36 (e : Evidence) :
    review check_6a4070e826e5_36 e = .matched ↔ backed check_6a4070e826e5_36 e :=
  matched_iff check_6a4070e826e5_36 e
example : tests check_6a4070e826e5_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第二十一条（节选）　对列入常务委员会会议议程的议案，提议案的机关、有关的专门委员会、常务委员会有关工作机构和办事机构应当提供有关的资料。
同一记录办理事项核对
-/
def check_10f051256158_21 : Rule :=
  ⟨"对列入常务委员会会议议程的议案，提议案的机关、有关的专门委员会、常务委员会有关工作机构和办事机构应当", false, .actSupply, "有关的资料"⟩
theorem rule_10f051256158_21 (e : Evidence) :
    review check_10f051256158_21 e = .matched ↔ backed check_10f051256158_21 e :=
  matched_iff check_10f051256158_21 e
example : tests check_10f051256158_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《牡丹江市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d85cb7246396a
原文节选
第二十八条（节选）　列入会议议程的议案，提案人、市人民代表大会有关的专门委员会、市人民代表大会常务委员会有关的工作机构和办事机构，应当提供有关的资料。
同一记录办理事项核对
-/
def check_4644d65bf309_28 : Rule :=
  ⟨"列入会议议程的议案，提案人、市人民代表大会有关的专门委员会、市人民代表大会常务委员会有关的工作机构和办事机构，应当", false, .actSupply, "有关的资料"⟩
theorem rule_4644d65bf309_28 (e : Evidence) :
    review check_4644d65bf309_28 e = .matched ↔ backed check_4644d65bf309_28 e :=
  matched_iff check_4644d65bf309_28 e
example : tests check_4644d65bf309_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第十条（节选）　对纳入名录管理的不可移动红色文化遗存，应当设置保护标志，
同一记录办理事项核对
-/
def check_a2f0d393d55a_10 : Rule :=
  ⟨"对纳入名录管理的不可移动红色文化遗存，应当", false, .actSetUp, "保护标志"⟩
theorem rule_a2f0d393d55a_10 (e : Evidence) :
    review check_a2f0d393d55a_10 e = .matched ↔ backed check_a2f0d393d55a_10 e :=
  matched_iff check_a2f0d393d55a_10 e
example : tests check_a2f0d393d55a_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第二十二条（节选）　博物馆、纪念馆、陈列馆、档案馆、图书馆等收藏研究机构，应当设置馆藏红色文化遗存档案，
同一记录办理事项核对
-/
def check_a2f0d393d55a_22 : Rule :=
  ⟨"博物馆、纪念馆、陈列馆、档案馆、图书馆等收藏研究机构，应当", false, .actSetUp, "馆藏红色文化遗存档案"⟩
theorem rule_a2f0d393d55a_22 (e : Evidence) :
    review check_a2f0d393d55a_22 e = .matched ↔ backed check_a2f0d393d55a_22 e :=
  matched_iff check_a2f0d393d55a_22 e
example : tests check_a2f0d393d55a_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
