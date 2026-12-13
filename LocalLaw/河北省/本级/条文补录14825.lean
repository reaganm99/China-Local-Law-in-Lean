import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第二十八条（节选）　各级税务机关应当依法执行国家规定的优惠政策，
正向行为及其限定核对
-/
def check_3fa898fd068d_28 : Rule :=
  ⟨"各级税务机关", .duty, (some "依法"), "执行", "国家规定的优惠政策"⟩
theorem rule_3fa898fd068d_28 (e : Evidence) :
    review check_3fa898fd068d_28 e = .fulfilled ∨ review check_3fa898fd068d_28 e = .exercised ∨
      review check_3fa898fd068d_28 e = .prohibited ↔ occurred check_3fa898fd068d_28 e :=
  event_iff check_3fa898fd068d_28 e
example : tests check_3fa898fd068d_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第三十七条（节选）　货运、邮政、快递、仓储等物流运营单位，应当建立健全安全管理制度，
正向行为及其限定核对
-/
def check_64f30e7d3c81_37 : Rule :=
  ⟨"货运、邮政、快递、仓储等物流运营单位，", .duty, none, "建立健全", "安全管理制度"⟩
theorem rule_64f30e7d3c81_37 (e : Evidence) :
    review check_64f30e7d3c81_37 e = .fulfilled ∨ review check_64f30e7d3c81_37 e = .exercised ∨
      review check_64f30e7d3c81_37 e = .prohibited ↔ occurred check_64f30e7d3c81_37 e :=
  event_iff check_64f30e7d3c81_37 e
example : tests check_64f30e7d3c81_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
