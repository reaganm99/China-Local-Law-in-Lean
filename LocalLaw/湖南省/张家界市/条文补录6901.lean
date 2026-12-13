import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第二十七条（节选）　未经法定许可，景区内不得设置另行收取门票的游览场所和区域。
明示同意或批准门槛核对
-/
def check_3511dabcf897_27 : Rule :=
  ⟨"未经法定许可，景区内不得", "法定", (some .permission), false, "设置另行收取门票的游览场所和区域"⟩
theorem rule_3511dabcf897_27 (e : Evidence) :
    review check_3511dabcf897_27 e = .triggered ↔ triggered check_3511dabcf897_27 e :=
  triggered_iff check_3511dabcf897_27 e
example : tests check_3511dabcf897_27 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .notTriggered] := by rfl

/- 《张家界市城乡建筑风貌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed85a3cf79ed
原文节选
第二十四条（节选）　既有建筑装饰装修等改造，应该经原设计单位或具有相应资质等级的设计单位出具方案并报自然资源、住房和城乡建设部门审查同意，不得擅自拆除、变动建筑主体和承重结构，
擅自行为禁止核对
-/
def check_bad13381ab3a_24 : Rule :=
  ⟨"既有建筑装饰装修等改造，应该经原设计单位或具有相应资质等级的设计单位出具方案并报自然资源、住房和城乡建设部门审查同意，不得擅自", "", none, true, "拆除、变动建筑主体和承重结构"⟩
theorem rule_bad13381ab3a_24 (e : Evidence) :
    review check_bad13381ab3a_24 e = .triggered ↔ triggered check_bad13381ab3a_24 e :=
  triggered_iff check_bad13381ab3a_24 e
example : tests check_bad13381ab3a_24 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement
