import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《朝阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b45203c35d48
原文节选
第三十二条（节选）　各县（市）区人民政府应当针对各类保护对象，制定本地区保护利用的正负面清单，并对清单定期评估，动态调整。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5a7a2972cd09_32 : Rule :=
  ⟨"各县（市）区人民政府", "各县（市）区人民政府", "", "针对各类保护对象，制定本地区保护利用的正负面清单，并对清单定期评估，动态调整", .duty⟩
theorem rule_5a7a2972cd09_32 (e : Evidence) :
    review check_5a7a2972cd09_32 e = outcome check_5a7a2972cd09_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_5a7a2972cd09_32.context = .yes ∧ e.party check_5a7a2972cd09_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5a7a2972cd09_32.action = .yes ∧ qualification check_5a7a2972cd09_32 e = .yes :=
  review_iff check_5a7a2972cd09_32 e
example : tests check_5a7a2972cd09_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第六条（节选）　停车设施的规划与建设应当坚持“配建停车设施为主，路外公共停车设施为辅，路内停车为补充”的原则，将老旧小区、学校、大型医院、重点商务地区等供需矛盾突出区域列为规划和建设重点。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5464e99e9e12_6 : Rule :=
  ⟨"停车设施的规划与建设", "停车设施的规划与建设", "", "坚持“配建停车设施为主，路外公共停车设施为辅，路内停车为补充”的原则，将老旧小区、学校、大型医院、重点商务地区等供需矛盾突出区域列为规划和建设重点", .duty⟩
theorem rule_5464e99e9e12_6 (e : Evidence) :
    review check_5464e99e9e12_6 e = outcome check_5464e99e9e12_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_5464e99e9e12_6.context = .yes ∧ e.party check_5464e99e9e12_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5464e99e9e12_6.action = .yes ∧ qualification check_5464e99e9e12_6 e = .yes :=
  review_iff check_5464e99e9e12_6 e
example : tests check_5464e99e9e12_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第十四条（节选）　在保障交通环境和通行条件的情况下，公安机关交通管理部门和城市管理综合行政执法部门按照职责分工，可以在城市道路上依法设置道路停车泊位，明示使用时间和停放秩序。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5464e99e9e12_14 : Rule :=
  ⟨"在保障交通环境和通行条件的情况下，公安机关交通管理部门和城市管理综合行政执法部门按照职责分工，", "本分句依上下文确定的适用主体", "", "在城市道路上依法设置道路停车泊位，明示使用时间和停放秩序", .choice⟩
theorem rule_5464e99e9e12_14 (e : Evidence) :
    review check_5464e99e9e12_14 e = outcome check_5464e99e9e12_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_5464e99e9e12_14.context = .yes ∧ e.party check_5464e99e9e12_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5464e99e9e12_14.action = .yes ∧ qualification check_5464e99e9e12_14 e = .yes :=
  review_iff check_5464e99e9e12_14 e
example : tests check_5464e99e9e12_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《朝阳市城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814b8df7fa4972
原文节选
第十七条（节选）　居民住宅区及周边停车设施无法满足停车需求的，在不影响交通通行的情况下，公安机关交通管理部门可以在居民住宅区周边支路及其等级以下的道路依法设置道路停车泊位。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5464e99e9e12_17 : Rule :=
  ⟨"居民住宅区及周边停车设施无法满足停车需求的，在不影响交通通行的情况下", "公安机关交通管理部门", "", "在居民住宅区周边支路及其等级以下的道路依法设置道路停车泊位", .choice⟩
theorem rule_5464e99e9e12_17 (e : Evidence) :
    review check_5464e99e9e12_17 e = outcome check_5464e99e9e12_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_5464e99e9e12_17.context = .yes ∧ e.party check_5464e99e9e12_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5464e99e9e12_17.action = .yes ∧ qualification check_5464e99e9e12_17 e = .yes :=
  review_iff check_5464e99e9e12_17 e
example : tests check_5464e99e9e12_17 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第十八条（节选）　公安、交通运输、住房和城乡建设、城市管理行政执法、电力、通信等有关部门和单位，应当按照各自职责做好积雪（冰）清理、交通疏导，组织开展电力、通信线路的巡查等工作，预防暴雪、冰冻灾害。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5f9258328499_18 : Rule :=
  ⟨"公安、交通运输、住房和城乡建设、城市管理行政执法、电力、通信等有关部门和单位，", "本分句依上下文确定的适用主体", "", "按照各自职责做好积雪（冰）清理、交通疏导，组织开展电力、通信线路的巡查等工作，预防暴雪、冰冻灾害", .duty⟩
theorem rule_5f9258328499_18 (e : Evidence) :
    review check_5f9258328499_18 e = outcome check_5f9258328499_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f9258328499_18.context = .yes ∧ e.party check_5f9258328499_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f9258328499_18.action = .yes ∧ qualification check_5f9258328499_18 e = .yes :=
  review_iff check_5f9258328499_18 e
example : tests check_5f9258328499_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《朝阳市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba0b3d2875491
原文节选
第二十条（节选）　投入使用后的雷电防护装置应当根据国家有关建筑物雷电防护标准实行定期检测制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5f9258328499_20 : Rule :=
  ⟨"投入使用后的雷电防护装置", "本分句依上下文确定的适用主体", "", "根据国家有关建筑物雷电防护标准实行定期检测制度", .duty⟩
theorem rule_5f9258328499_20 (e : Evidence) :
    review check_5f9258328499_20 e = outcome check_5f9258328499_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5f9258328499_20.context = .yes ∧ e.party check_5f9258328499_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5f9258328499_20.action = .yes ∧ qualification check_5f9258328499_20 e = .yes :=
  review_iff check_5f9258328499_20 e
example : tests check_5f9258328499_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
