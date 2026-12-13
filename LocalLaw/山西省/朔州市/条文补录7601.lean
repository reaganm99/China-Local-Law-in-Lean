import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《朔州市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8b6e2971b3e
原文节选
第十六条（节选）　建房人应当选择符合要求的设计图、施工方和监理方。
正向行为及其限定核对
-/
def check_32cec86be6e9_16 : Rule :=
  ⟨"建房人", .duty, none, "选择", "符合要求的设计图、施工方和监理方"⟩
theorem rule_32cec86be6e9_16 (e : Evidence) :
    review check_32cec86be6e9_16 e = .fulfilled ∨ review check_32cec86be6e9_16 e = .exercised ∨
      review check_32cec86be6e9_16 e = .prohibited ↔ occurred check_32cec86be6e9_16 e :=
  event_iff check_32cec86be6e9_16 e
example : tests check_32cec86be6e9_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第十二条（节选）　产生、收集、贮存、运输、利用、处置固体废物的单位和其他生产经营者，应当采取防扬散、防流失、防渗漏或者其他防止污染环境的措施。
正向行为及其限定核对
-/
def check_ed87aab0dcb2_12 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置固体废物的单位和其他生产经营者，", .duty, none, "采取", "防扬散、防流失、防渗漏或者其他防止污染环境的措施"⟩
theorem rule_ed87aab0dcb2_12 (e : Evidence) :
    review check_ed87aab0dcb2_12 e = .fulfilled ∨ review check_ed87aab0dcb2_12 e = .exercised ∨
      review check_ed87aab0dcb2_12 e = .prohibited ↔ occurred check_ed87aab0dcb2_12 e :=
  event_iff check_ed87aab0dcb2_12 e
example : tests check_ed87aab0dcb2_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第五条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_c616770fb9e7_5 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_c616770fb9e7_5 (e : Evidence) :
    review check_c616770fb9e7_5 e = .fulfilled ∨ review check_c616770fb9e7_5 e = .exercised ∨
      review check_c616770fb9e7_5 e = .prohibited ↔ occurred check_c616770fb9e7_5 e :=
  event_iff check_c616770fb9e7_5 e
example : tests check_c616770fb9e7_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第十一条（节选）　在市人民代表大会闭会期间，常务委员会对市人民代表大会制定的法规可以进行部分补充和修改，
可选行为及其限定核对
-/
def check_c616770fb9e7_11 : Rule :=
  ⟨"在市人民代表大会闭会期间，常务委员会对市人民代表大会制定的法规", .option, none, "进行", "部分补充和修改"⟩
theorem rule_c616770fb9e7_11 (e : Evidence) :
    review check_c616770fb9e7_11 e = .fulfilled ∨ review check_c616770fb9e7_11 e = .exercised ∨
      review check_c616770fb9e7_11 e = .prohibited ↔ occurred check_c616770fb9e7_11 e :=
  event_iff check_c616770fb9e7_11 e
example : tests check_c616770fb9e7_11 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《朔州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e821f3e022115
原文节选
第八条（节选）　从事可能产生扬尘污染活动的企业事业单位或者其他经营者应当依法履行扬尘污染防治义务，
正向行为及其限定核对
-/
def check_3aa44e4adc25_8 : Rule :=
  ⟨"从事可能产生扬尘污染活动的企业事业单位或者其他经营者", .duty, (some "依法"), "履行", "扬尘污染防治义务"⟩
theorem rule_3aa44e4adc25_8 (e : Evidence) :
    review check_3aa44e4adc25_8 e = .fulfilled ∨ review check_3aa44e4adc25_8 e = .exercised ∨
      review check_3aa44e4adc25_8 e = .prohibited ↔ occurred check_3aa44e4adc25_8 e :=
  event_iff check_3aa44e4adc25_8 e
example : tests check_3aa44e4adc25_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《朔州市神头泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997fdb1299598e
原文节选
第十九条（节选）　神头泉域水资源的开发利用，应当实行泉域用水总量控制和定额管理，
正向行为及其限定核对
-/
def check_06ea2ab4fc2d_19 : Rule :=
  ⟨"神头泉域水资源的开发利用，", .duty, none, "实行", "泉域用水总量控制和定额管理"⟩
theorem rule_06ea2ab4fc2d_19 (e : Evidence) :
    review check_06ea2ab4fc2d_19 e = .fulfilled ∨ review check_06ea2ab4fc2d_19 e = .exercised ∨
      review check_06ea2ab4fc2d_19 e = .prohibited ↔ occurred check_06ea2ab4fc2d_19 e :=
  event_iff check_06ea2ab4fc2d_19 e
example : tests check_06ea2ab4fc2d_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
