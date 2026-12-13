import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《海东市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192702454e37586
原文节选
第二十条（节选）　网络运营者及其代理服务商应当建立健全服务规则和管理制度，
正向行为及其限定核对
-/
def check_f044ec505346_20 : Rule :=
  ⟨"网络运营者及其代理服务商", .duty, none, "建立健全", "服务规则和管理制度"⟩
theorem rule_f044ec505346_20 (e : Evidence) :
    review check_f044ec505346_20 e = .fulfilled ∨ review check_f044ec505346_20 e = .exercised ∨
      review check_f044ec505346_20 e = .prohibited ↔ occurred check_f044ec505346_20 e :=
  event_iff check_f044ec505346_20 e
example : tests check_f044ec505346_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
