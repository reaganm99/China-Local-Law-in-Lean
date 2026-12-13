import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第二十七条（节选）　重大城乡人居环境基础设施应当做到区域共享、城乡共享、优化配置。
正向行为及其限定核对
-/
def check_37343e54f7f2_27 : Rule :=
  ⟨"重大城乡人居环境基础设施", .duty, none, "做到", "区域共享、城乡共享、优化配置"⟩
theorem rule_37343e54f7f2_27 (e : Evidence) :
    review check_37343e54f7f2_27 e = .fulfilled ∨ review check_37343e54f7f2_27 e = .exercised ∨
      review check_37343e54f7f2_27 e = .prohibited ↔ occurred check_37343e54f7f2_27 e :=
  event_iff check_37343e54f7f2_27 e
example : tests check_37343e54f7f2_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第三十二条（节选）　公共服务设施应当保持整洁美观，
正向行为及其限定核对
-/
def check_37343e54f7f2_32 : Rule :=
  ⟨"公共服务设施", .duty, none, "保持", "整洁美观"⟩
theorem rule_37343e54f7f2_32 (e : Evidence) :
    review check_37343e54f7f2_32 e = .fulfilled ∨ review check_37343e54f7f2_32 e = .exercised ∨
      review check_37343e54f7f2_32 e = .prohibited ↔ occurred check_37343e54f7f2_32 e :=
  event_iff check_37343e54f7f2_32 e
example : tests check_37343e54f7f2_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第九条（节选）　公民应当维护公共秩序，
正向行为及其限定核对
-/
def check_75bcef496782_9 : Rule :=
  ⟨"公民", .duty, none, "维护", "公共秩序"⟩
theorem rule_75bcef496782_9 (e : Evidence) :
    review check_75bcef496782_9 e = .fulfilled ∨ review check_75bcef496782_9 e = .exercised ∨
      review check_75bcef496782_9 e = .prohibited ↔ occurred check_75bcef496782_9 e :=
  event_iff check_75bcef496782_9 e
example : tests check_75bcef496782_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第十一条（节选）　公民应当维护社区文明，
正向行为及其限定核对
-/
def check_75bcef496782_11 : Rule :=
  ⟨"公民", .duty, none, "维护", "社区文明"⟩
theorem rule_75bcef496782_11 (e : Evidence) :
    review check_75bcef496782_11 e = .fulfilled ∨ review check_75bcef496782_11 e = .exercised ∨
      review check_75bcef496782_11 e = .prohibited ↔ occurred check_75bcef496782_11 e :=
  event_iff check_75bcef496782_11 e
example : tests check_75bcef496782_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第三十一条（节选）　报纸、广播、电视、网络等媒体应当宣传文明行为促进工作，
正向行为及其限定核对
-/
def check_75bcef496782_31 : Rule :=
  ⟨"报纸、广播、电视、网络等媒体", .duty, none, "宣传", "文明行为促进工作"⟩
theorem rule_75bcef496782_31 (e : Evidence) :
    review check_75bcef496782_31 e = .fulfilled ∨ review check_75bcef496782_31 e = .exercised ∨
      review check_75bcef496782_31 e = .prohibited ↔ occurred check_75bcef496782_31 e :=
  event_iff check_75bcef496782_31 e
example : tests check_75bcef496782_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
