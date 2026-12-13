import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文节选
第十二条（节选）　农贸市场开办者或者土地权利人不得擅自改变农贸市场土地使用权用途；
禁止行为明示修饰语核对
-/
def check_114f15131365_12 : Rule :=
  ⟨"农贸市场开办者或者土地权利人", .ban, (some "擅自"), "改变", "农贸市场土地使用权用途"⟩
theorem rule_114f15131365_12 (e : Evidence) :
    review check_114f15131365_12 e = .fulfilled ∨ review check_114f15131365_12 e = .exercised ∨
      review check_114f15131365_12 e = .prohibited ↔ occurred check_114f15131365_12 e :=
  event_iff check_114f15131365_12 e
example : tests check_114f15131365_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第十二条（节选）　城市二次供水设施设计方案应当符合工程建设强制性标准和相关技术规范要求，
正向行为及其限定核对
-/
def check_e378c312b932_12 : Rule :=
  ⟨"城市二次供水设施设计方案", .duty, none, "符合", "工程建设强制性标准和相关技术规范要求"⟩
theorem rule_e378c312b932_12 (e : Evidence) :
    review check_e378c312b932_12 e = .fulfilled ∨ review check_e378c312b932_12 e = .exercised ∨
      review check_e378c312b932_12 e = .prohibited ↔ occurred check_e378c312b932_12 e :=
  event_iff check_e378c312b932_12 e
example : tests check_e378c312b932_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第八条（节选）　立法工作所需经费，应当列入本级预算。
正向行为及其限定核对
-/
def check_7e25c278474b_8 : Rule :=
  ⟨"立法工作所需经费，", .duty, none, "列入", "本级预算"⟩
theorem rule_7e25c278474b_8 (e : Evidence) :
    review check_7e25c278474b_8 e = .fulfilled ∨ review check_7e25c278474b_8 e = .exercised ∨
      review check_7e25c278474b_8 e = .prohibited ↔ occurred check_7e25c278474b_8 e :=
  event_iff check_7e25c278474b_8 e
example : tests check_7e25c278474b_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第六十五条（节选）　法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_7e25c278474b_65 : Rule :=
  ⟨"法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_7e25c278474b_65 (e : Evidence) :
    review check_7e25c278474b_65 e = .fulfilled ∨ review check_7e25c278474b_65 e = .exercised ∨
      review check_7e25c278474b_65 e = .prohibited ↔ occurred check_7e25c278474b_65 e :=
  event_iff check_7e25c278474b_65 e
example : tests check_7e25c278474b_65 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
