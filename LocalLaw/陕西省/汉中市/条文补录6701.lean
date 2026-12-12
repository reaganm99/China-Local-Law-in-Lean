import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第四条（节选）　地方立法应当遵循《中华人民共和国立法法》确定的立法基本原则，
同一记录办理事项核对
-/
def check_38e1a8e9af7a_4 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "《中华人民共和国立法法》确定的立法基本原则"⟩
theorem rule_38e1a8e9af7a_4 (e : Evidence) :
    review check_38e1a8e9af7a_4 e = .matched ↔ backed check_38e1a8e9af7a_4 e :=
  matched_iff check_38e1a8e9af7a_4 e
example : tests check_38e1a8e9af7a_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第九条（节选）　市人民代表大会及其常务委员会制定地方性法规时，需要设定或者规定行政许可、行政处罚和行政强制的，应当遵守《中华人民共和国行政许可法》《中华人民共和国行政处罚法》和《中华人民共和国行政强制法》等法律有关立法权限和罚款限额的规定。
同一记录办理事项核对
-/
def check_38e1a8e9af7a_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定地方性法规时，需要设定或者规定行政许可、行政处罚和行政强制的，应当", false, .actObserve, "《中华人民共和国行政许可法》《中华人民共和国行政处罚法》和《中华人民共和国行政强制法》等法律有关立法权限和罚款限额的规定"⟩
theorem rule_38e1a8e9af7a_9 (e : Evidence) :
    review check_38e1a8e9af7a_9 e = .matched ↔ backed check_38e1a8e9af7a_9 e :=
  matched_iff check_38e1a8e9af7a_9 e
example : tests check_38e1a8e9af7a_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第三十一条（节选）　专门委员会和工作委员会审议、审查法规案时，应当召开全体会议，
同一记录办理事项核对
-/
def check_38e1a8e9af7a_31 : Rule :=
  ⟨"专门委员会和工作委员会审议、审查法规案时，应当", false, .actConvene, "全体会议"⟩
theorem rule_38e1a8e9af7a_31 (e : Evidence) :
    review check_38e1a8e9af7a_31 e = .matched ↔ backed check_38e1a8e9af7a_31 e :=
  matched_iff check_38e1a8e9af7a_31 e
example : tests check_38e1a8e9af7a_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第二十四条（节选）　城市主要道路、广场等公共场所清扫保洁应当采取清扫车负压清洁，
同一记录办理事项核对
-/
def check_dec71b6852e1_24 : Rule :=
  ⟨"城市主要道路、广场等公共场所清扫保洁应当", false, .actTake, "清扫车负压清洁"⟩
theorem rule_dec71b6852e1_24 (e : Evidence) :
    review check_dec71b6852e1_24 e = .matched ↔ backed check_dec71b6852e1_24 e :=
  matched_iff check_dec71b6852e1_24 e
example : tests check_dec71b6852e1_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第四十二条（节选）　市、县（区）、镇人民政府、街道办事处应当落实绿化责任制，
同一记录办理事项核对
-/
def check_dec71b6852e1_42 : Rule :=
  ⟨"市、县（区）、镇人民政府、街道办事处应当", false, .actImplement, "绿化责任制"⟩
theorem rule_dec71b6852e1_42 (e : Evidence) :
    review check_dec71b6852e1_42 e = .matched ↔ backed check_dec71b6852e1_42 e :=
  matched_iff check_dec71b6852e1_42 e
example : tests check_dec71b6852e1_42 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第四十三条（节选）　市人民政府以及可能发生重污染天气的县（区）人民政府，应当制定重污染天气应对预案并适时修订，
同一记录办理事项核对
-/
def check_dec71b6852e1_43 : Rule :=
  ⟨"市人民政府以及可能发生重污染天气的县（区）人民政府，应当", false, .actMake, "重污染天气应对预案并适时修订"⟩
theorem rule_dec71b6852e1_43 (e : Evidence) :
    review check_dec71b6852e1_43 e = .matched ↔ backed check_dec71b6852e1_43 e :=
  matched_iff check_dec71b6852e1_43 e
example : tests check_dec71b6852e1_43 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
