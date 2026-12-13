import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《武汉市再生资源回收管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223759d0823d2
原文节选
第十五条（节选）　再生资源集散交易市场应当保持场内道路畅通；
正向行为及其限定核对
-/
def check_365204189779_15 : Rule :=
  ⟨"再生资源集散交易市场", .duty, none, "保持", "场内道路畅通"⟩
theorem rule_365204189779_15 (e : Evidence) :
    review check_365204189779_15 e = .fulfilled ∨ review check_365204189779_15 e = .exercised ∨
      review check_365204189779_15 e = .prohibited ↔ occurred check_365204189779_15 e :=
  event_iff check_365204189779_15 e
example : tests check_365204189779_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第三十四条（节选）　运输建筑垃圾、生活垃圾、泥浆、粪便和其他流体、散装物品，应当使用密闭车辆运输；
正向行为及其限定核对
-/
def check_9ac0f760eb03_34 : Rule :=
  ⟨"运输建筑垃圾、生活垃圾、泥浆、粪便和其他流体、散装物品，", .duty, none, "使用", "密闭车辆运输"⟩
theorem rule_9ac0f760eb03_34 (e : Evidence) :
    review check_9ac0f760eb03_34 e = .fulfilled ∨ review check_9ac0f760eb03_34 e = .exercised ∨
      review check_9ac0f760eb03_34 e = .prohibited ↔ occurred check_9ac0f760eb03_34 e :=
  event_iff check_9ac0f760eb03_34 e
example : tests check_9ac0f760eb03_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
