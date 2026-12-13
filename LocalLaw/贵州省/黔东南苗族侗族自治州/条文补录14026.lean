import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第八条（节选）　州、流域内县级人民政府有关行政主管部门应当组织做好本行政区域㵲阳河水系、水域的基础调查，
正向行为及其限定核对
-/
def check_5a1b3fc336a1_8 : Rule :=
  ⟨"州、流域内县级人民政府有关行政主管部门", .duty, none, "组织", "做好本行政区域㵲阳河水系、水域的基础调查"⟩
theorem rule_5a1b3fc336a1_8 (e : Evidence) :
    review check_5a1b3fc336a1_8 e = .fulfilled ∨ review check_5a1b3fc336a1_8 e = .exercised ∨
      review check_5a1b3fc336a1_8 e = .prohibited ↔ occurred check_5a1b3fc336a1_8 e :=
  event_iff check_5a1b3fc336a1_8 e
example : tests check_5a1b3fc336a1_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黔东南苗族侗族自治州㵲阳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069d871ff0009
原文节选
第二十七条（节选）　㵲阳河流域内的采砂活动，必须符合法律法规有关采砂许可和禁采区、禁采期的相关规定，
正向行为及其限定核对
-/
def check_5a1b3fc336a1_27 : Rule :=
  ⟨"㵲阳河流域内的采砂活动，", .duty, none, "符合", "法律法规有关采砂许可和禁采区、禁采期的相关规定"⟩
theorem rule_5a1b3fc336a1_27 (e : Evidence) :
    review check_5a1b3fc336a1_27 e = .fulfilled ∨ review check_5a1b3fc336a1_27 e = .exercised ∨
      review check_5a1b3fc336a1_27 e = .prohibited ↔ occurred check_5a1b3fc336a1_27 e :=
  event_iff check_5a1b3fc336a1_27 e
example : tests check_5a1b3fc336a1_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黔东南苗族侗族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069d7a39c25b5
原文节选
第三十一条（节选）　各级人民政府应当建立乡村清洁考核评价机制，
正向行为及其限定核对
-/
def check_1b92b0c33d88_31 : Rule :=
  ⟨"各级人民政府", .duty, none, "建立", "乡村清洁考核评价机制"⟩
theorem rule_1b92b0c33d88_31 (e : Evidence) :
    review check_1b92b0c33d88_31 e = .fulfilled ∨ review check_1b92b0c33d88_31 e = .exercised ∨
      review check_1b92b0c33d88_31 e = .prohibited ↔ occurred check_1b92b0c33d88_31 e :=
  event_iff check_1b92b0c33d88_31 e
example : tests check_1b92b0c33d88_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
