import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《青海省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
原文节选
第五条（节选）　重大建设工程、可能发生严重次生灾害的建设工程以及国家和本省规定的其他建设工程，必须进行地震安全性评价。
正向行为及其限定核对
-/
def check_7fb85d647a08_5 : Rule :=
  ⟨"重大建设工程、可能发生严重次生灾害的建设工程以及国家和本省规定的其他建设工程，", .duty, none, "进行", "地震安全性评价"⟩
theorem rule_7fb85d647a08_5 (e : Evidence) :
    review check_7fb85d647a08_5 e = .fulfilled ∨ review check_7fb85d647a08_5 e = .exercised ∨
      review check_7fb85d647a08_5 e = .prohibited ↔ occurred check_7fb85d647a08_5 e :=
  event_iff check_7fb85d647a08_5 e
example : tests check_7fb85d647a08_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410175c235cda
原文节选
第六条（节选）　建设单位对必须进行地震安全性评价的建设工程，
正向行为及其限定核对
-/
def check_7fb85d647a08_6 : Rule :=
  ⟨"建设单位对", .duty, none, "进行", "地震安全性评价的建设工程"⟩
theorem rule_7fb85d647a08_6 (e : Evidence) :
    review check_7fb85d647a08_6 e = .fulfilled ∨ review check_7fb85d647a08_6 e = .exercised ∨
      review check_7fb85d647a08_6 e = .prohibited ↔ occurred check_7fb85d647a08_6 e :=
  event_iff check_7fb85d647a08_6 e
example : tests check_7fb85d647a08_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第五条（节选）　乡级人民政府应当加强本行政区域内草原保护、建设和利用情况的监督检查，
正向行为及其限定核对
-/
def check_d4ff5d87c899_5 : Rule :=
  ⟨"乡级人民政府", .duty, none, "加强", "本行政区域内草原保护、建设和利用情况的监督检查"⟩
theorem rule_d4ff5d87c899_5 (e : Evidence) :
    review check_d4ff5d87c899_5 e = .fulfilled ∨ review check_d4ff5d87c899_5 e = .exercised ∨
      review check_d4ff5d87c899_5 e = .prohibited ↔ occurred check_d4ff5d87c899_5 e :=
  event_iff check_d4ff5d87c899_5 e
example : tests check_d4ff5d87c899_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
