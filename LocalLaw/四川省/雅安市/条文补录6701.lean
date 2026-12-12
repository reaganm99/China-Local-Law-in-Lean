import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第四十七条（节选）　专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_6a796ffe9ec2_47 : Rule :=
  ⟨"专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_6a796ffe9ec2_47 (e : Evidence) :
    review check_6a796ffe9ec2_47 e = .matched ↔ backed check_6a796ffe9ec2_47 e :=
  matched_iff check_6a796ffe9ec2_47 e
example : tests check_6a796ffe9ec2_47 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第六十条（节选）　地方性法规应当明确规定施行日期。
同一记录办理事项核对
-/
def check_6a796ffe9ec2_60 : Rule :=
  ⟨"地方性法规应当", false, .actSpecify, "规定施行日期"⟩
theorem rule_6a796ffe9ec2_60 (e : Evidence) :
    review check_6a796ffe9ec2_60 e = .matched ↔ backed check_6a796ffe9ec2_60 e :=
  matched_iff check_6a796ffe9ec2_60 e
example : tests check_6a796ffe9ec2_60 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《雅安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194070974ed266b
原文节选
第七十三条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_6a796ffe9ec2_73 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_6a796ffe9ec2_73 (e : Evidence) :
    review check_6a796ffe9ec2_73 e = .matched ↔ backed check_6a796ffe9ec2_73 e :=
  matched_iff check_6a796ffe9ec2_73 e
example : tests check_6a796ffe9ec2_73 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第十九条（节选）　单位或者个人对房屋建筑进行装修和维护，或者利用房屋从事经营活动，应当告知自主管理委员会并接受监督。
同一记录办理事项核对
-/
def check_4242d7f52e37_19 : Rule :=
  ⟨"单位或者个人对房屋建筑进行装修和维护，或者利用房屋从事经营活动，应当", false, .actInform, "自主管理委员会并接受监督"⟩
theorem rule_4242d7f52e37_19 (e : Evidence) :
    review check_4242d7f52e37_19 e = .matched ↔ backed check_4242d7f52e37_19 e :=
  matched_iff check_4242d7f52e37_19 e
example : tests check_4242d7f52e37_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《雅安市新村聚居点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e90f271f8
原文节选
第二十一条（节选）　新村聚居点电力设施、应急避难场所、公共停车场等公共设施应当设置明显标识。
同一记录办理事项核对
-/
def check_4242d7f52e37_21 : Rule :=
  ⟨"新村聚居点电力设施、应急避难场所、公共停车场等公共设施应当", false, .actSetUp, "明显标识"⟩
theorem rule_4242d7f52e37_21 (e : Evidence) :
    review check_4242d7f52e37_21 e = .matched ↔ backed check_4242d7f52e37_21 e :=
  matched_iff check_4242d7f52e37_21 e
example : tests check_4242d7f52e37_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《雅安市自然灾害应急避险若干规定》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b26f6e53eff
原文节选
第四条（节选）　市、县（区）人民政府和乡（镇）人民政府、街道办事处应当履行防灾减灾主体责任，
同一记录办理事项核对
-/
def check_fadea460627b_4 : Rule :=
  ⟨"市、县（区）人民政府和乡（镇）人民政府、街道办事处应当", false, .actFulfill, "防灾减灾主体责任"⟩
theorem rule_fadea460627b_4 (e : Evidence) :
    review check_fadea460627b_4 e = .matched ↔ backed check_fadea460627b_4 e :=
  matched_iff check_fadea460627b_4 e
example : tests check_fadea460627b_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《雅安市青衣江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1570325674324
原文节选
第八条（节选）　市、县（区）、乡（镇）和街道办事处应当实施河（湖）长制，
同一记录办理事项核对
-/
def check_8eb83104e554_8 : Rule :=
  ⟨"市、县（区）、乡（镇）和街道办事处应当", false, .actApply, "河（湖）长制"⟩
theorem rule_8eb83104e554_8 (e : Evidence) :
    review check_8eb83104e554_8 e = .matched ↔ backed check_8eb83104e554_8 e :=
  matched_iff check_8eb83104e554_8 e
example : tests check_8eb83104e554_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
