import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第十二条（节选）　市人民政府应当设立科技成果转化基金，建立科技金融信贷风险补偿机制，为科技型企业提供融资服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d65569935e14_12 : Rule :=
  ⟨"市人民政府", "市人民政府", "", "设立科技成果转化基金，建立科技金融信贷风险补偿机制，为科技型企业提供融资服务", .duty⟩
theorem rule_d65569935e14_12 (e : Evidence) :
    review check_d65569935e14_12 e = outcome check_d65569935e14_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_d65569935e14_12.context = .yes ∧ e.party check_d65569935e14_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d65569935e14_12.action = .yes ∧ qualification check_d65569935e14_12 e = .yes :=
  review_iff check_d65569935e14_12 e
example : tests check_d65569935e14_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第三十七条（节选）　中小学校、幼儿园、医院、商业聚集区、公共服务机构，以及车站、轨道交通站点等人员密集场所，应当安排专人配合公安机关、城市管理部门做好停车管理，确保机动车和非机动车停放规范、有序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_222aa06450e5_37 : Rule :=
  ⟨"中小学校、幼儿园、医院、商业聚集区、公共服务机构，以及车站、轨道交通站点等人员密集场所，", "本分句依上下文确定的适用主体", "", "安排专人配合公安机关、城市管理部门做好停车管理，确保机动车和非机动车停放规范、有序", .duty⟩
theorem rule_222aa06450e5_37 (e : Evidence) :
    review check_222aa06450e5_37 e = outcome check_222aa06450e5_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_222aa06450e5_37.context = .yes ∧ e.party check_222aa06450e5_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_222aa06450e5_37.action = .yes ∧ qualification check_222aa06450e5_37 e = .yes :=
  review_iff check_222aa06450e5_37 e
example : tests check_222aa06450e5_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第三十四条（节选）　城市绿化行政主管部门应当加强监督和技术指导，并建立古树名木档案，设置标志。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_025ff1eca78b_34 : Rule :=
  ⟨"城市绿化行政主管部门", "城市绿化行政主管部门", "", "加强监督和技术指导，并建立古树名木档案，设置标志", .duty⟩
theorem rule_025ff1eca78b_34 (e : Evidence) :
    review check_025ff1eca78b_34 e = outcome check_025ff1eca78b_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_025ff1eca78b_34.context = .yes ∧ e.party check_025ff1eca78b_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_025ff1eca78b_34.action = .yes ∧ qualification check_025ff1eca78b_34 e = .yes :=
  review_iff check_025ff1eca78b_34 e
example : tests check_025ff1eca78b_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
