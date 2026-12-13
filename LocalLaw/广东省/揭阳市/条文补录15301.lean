import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第三十九条（节选）　在揭阳古城内开展行彩桥、破门楼郑翁仔灯习俗、城隍庙会、舞狮以及其他传统民俗文化活动，市人民政府应急管理、公安、城市管理和综合执法等部门以及榕城区人民政府和活动所在地的街道办事处，应当按照职责做好消防安全、治安维稳、市容市貌和环境卫生等工作，保障相关民俗活动有序开展。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_be9b879c95b4_39 : Rule :=
  ⟨"在揭阳古城内开展行彩桥、破门楼郑翁仔灯习俗、城隍庙会、舞狮以及其他传统民俗文化活动，市人民政府应急管理、公安、城市管理和综合执法等部门以及榕城区人民政府和活动所在地的街道办事处，", "本分句依上下文确定的适用主体", "", "按照职责做好消防安全、治安维稳、市容市貌和环境卫生等工作，保障相关民俗活动有序开展", .duty⟩
theorem rule_be9b879c95b4_39 (e : Evidence) :
    review check_be9b879c95b4_39 e = outcome check_be9b879c95b4_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_be9b879c95b4_39.context = .yes ∧ e.party check_be9b879c95b4_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be9b879c95b4_39.action = .yes ∧ qualification check_be9b879c95b4_39 e = .yes :=
  review_iff check_be9b879c95b4_39 e
example : tests check_be9b879c95b4_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《揭阳市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd78d39412cd4
原文节选
第二十七条（节选）　公安机关交通管理部门、城市管理和综合执法部门应当根据道路交通状况和停车需求，施划适当数量的免费道路临时停车泊位。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_218ae6f58736_27 : Rule :=
  ⟨"公安机关交通管理部门、城市管理和综合执法部门", "公安机关交通管理部门、城市管理和综合执法部门", "", "根据道路交通状况和停车需求，施划适当数量的免费道路临时停车泊位", .duty⟩
theorem rule_218ae6f58736_27 (e : Evidence) :
    review check_218ae6f58736_27 e = outcome check_218ae6f58736_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_218ae6f58736_27.context = .yes ∧ e.party check_218ae6f58736_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_218ae6f58736_27.action = .yes ∧ qualification check_218ae6f58736_27 e = .yes :=
  review_iff check_218ae6f58736_27 e
example : tests check_218ae6f58736_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《揭阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21087c8b604ef
原文节选
第三十五条（节选）　生活垃圾处理设施选址方案应当采取论证会、听证会等方式公开征求周边居民、专家和社会有关方面的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f77949ce1559_35 : Rule :=
  ⟨"生活垃圾处理设施选址方案", "生活垃圾处理设施选址方案", "", "采取论证会、听证会等方式公开征求周边居民、专家和社会有关方面的意见", .duty⟩
theorem rule_f77949ce1559_35 (e : Evidence) :
    review check_f77949ce1559_35 e = outcome check_f77949ce1559_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_f77949ce1559_35.context = .yes ∧ e.party check_f77949ce1559_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f77949ce1559_35.action = .yes ∧ qualification check_f77949ce1559_35 e = .yes :=
  review_iff check_f77949ce1559_35 e
example : tests check_f77949ce1559_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
