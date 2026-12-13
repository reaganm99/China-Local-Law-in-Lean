import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第十三条（节选）　生产经营单位的决策机构、主要负责人或者个人经营的投资人应当保证安全生产条件所必需的资金投入，
正向行为及其限定核对
-/
def check_6bddf5aebdfd_13 : Rule :=
  ⟨"生产经营单位的决策机构、主要负责人或者个人经营的投资人", .duty, none, "保证", "安全生产条件所必需的资金投入"⟩
theorem rule_6bddf5aebdfd_13 (e : Evidence) :
    review check_6bddf5aebdfd_13 e = .fulfilled ∨ review check_6bddf5aebdfd_13 e = .exercised ∨
      review check_6bddf5aebdfd_13 e = .prohibited ↔ occurred check_6bddf5aebdfd_13 e :=
  event_iff check_6bddf5aebdfd_13 e
example : tests check_6bddf5aebdfd_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《张家口市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6118f7632ce4
原文节选
第三十五条（节选）　业主委员会应当建立信息公开制度，
正向行为及其限定核对
-/
def check_499e39475d2a_35 : Rule :=
  ⟨"业主委员会", .duty, none, "建立", "信息公开制度"⟩
theorem rule_499e39475d2a_35 (e : Evidence) :
    review check_499e39475d2a_35 e = .fulfilled ∨ review check_499e39475d2a_35 e = .exercised ∨
      review check_499e39475d2a_35 e = .prohibited ↔ occurred check_499e39475d2a_35 e :=
  event_iff check_499e39475d2a_35 e
example : tests check_499e39475d2a_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
