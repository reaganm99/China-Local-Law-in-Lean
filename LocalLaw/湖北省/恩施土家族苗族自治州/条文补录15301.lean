import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第三十条（节选）　州级、县级传统村落、民族村寨因保护不力致使其历史、文化、科学、艺术、生态等价值受到严重影响的，应当由批准机关予以警示并责成所在地下一级人民政府整改。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d877b82cdf5d_30 : Rule :=
  ⟨"州级、县级传统村落、民族村寨因保护不力致使其历史、文化、科学、艺术、生态等价值受到严重影响的，", "本分句依上下文确定的适用主体", "", "由批准机关予以警示并责成所在地下一级人民政府整改", .duty⟩
theorem rule_d877b82cdf5d_30 (e : Evidence) :
    review check_d877b82cdf5d_30 e = outcome check_d877b82cdf5d_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d877b82cdf5d_30.context = .yes ∧ e.party check_d877b82cdf5d_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d877b82cdf5d_30.action = .yes ∧ qualification check_d877b82cdf5d_30 e = .yes :=
  review_iff check_d877b82cdf5d_30 e
example : tests check_d877b82cdf5d_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第十条（节选）　国家机关、企业事业单位、村（居）民委员会和其他组织应当采取多种形式开展健康教育与健康促进工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5dcd7165284e_10 : Rule :=
  ⟨"国家机关、企业事业单位、村（居）民委员会和其他组织", "国家机关、企业事业单位、村（居）民委员会和其他组织", "", "采取多种形式开展健康教育与健康促进工作", .duty⟩
theorem rule_5dcd7165284e_10 (e : Evidence) :
    review check_5dcd7165284e_10 e = outcome check_5dcd7165284e_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dcd7165284e_10.context = .yes ∧ e.party check_5dcd7165284e_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dcd7165284e_10.action = .yes ∧ qualification check_5dcd7165284e_10 e = .yes :=
  review_iff check_5dcd7165284e_10 e
example : tests check_5dcd7165284e_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第二十条（节选）　各级人民政府应当加强农（集）贸市场标准化建设和管理，健全卫生管理制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5dcd7165284e_20 : Rule :=
  ⟨"各级人民政府", "各级人民政府", "", "加强农（集）贸市场标准化建设和管理，健全卫生管理制度", .duty⟩
theorem rule_5dcd7165284e_20 (e : Evidence) :
    review check_5dcd7165284e_20 e = outcome check_5dcd7165284e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dcd7165284e_20.context = .yes ∧ e.party check_5dcd7165284e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dcd7165284e_20.action = .yes ∧ qualification check_5dcd7165284e_20 e = .yes :=
  review_iff check_5dcd7165284e_20 e
example : tests check_5dcd7165284e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第二十四条（节选）　国家机关、企业事业单位、村（居）民委员会和其他组织应当建立老鼠、苍蝇、蚊子、蟑螂等病媒生物的日常预防控制制度，控制病媒生物密度，清除病媒生物孳生地，避免和减少病媒生物危害的发生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5dcd7165284e_24 : Rule :=
  ⟨"国家机关、企业事业单位、村（居）民委员会和其他组织", "国家机关、企业事业单位、村（居）民委员会和其他组织", "", "建立老鼠、苍蝇、蚊子、蟑螂等病媒生物的日常预防控制制度，控制病媒生物密度，清除病媒生物孳生地，避免和减少病媒生物危害的发生", .duty⟩
theorem rule_5dcd7165284e_24 (e : Evidence) :
    review check_5dcd7165284e_24 e = outcome check_5dcd7165284e_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dcd7165284e_24.context = .yes ∧ e.party check_5dcd7165284e_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dcd7165284e_24.action = .yes ∧ qualification check_5dcd7165284e_24 e = .yes :=
  review_iff check_5dcd7165284e_24 e
example : tests check_5dcd7165284e_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e006dec4953
原文节选
第二十五条（节选）　爱卫会应当组织专业机构对病媒生物预防控制效果进行评估，对发现的问题及时采取措施予以解决。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5dcd7165284e_25 : Rule :=
  ⟨"爱卫会", "本分句依上下文确定的适用主体", "", "组织专业机构对病媒生物预防控制效果进行评估，对发现的问题及时采取措施予以解决", .duty⟩
theorem rule_5dcd7165284e_25 (e : Evidence) :
    review check_5dcd7165284e_25 e = outcome check_5dcd7165284e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dcd7165284e_25.context = .yes ∧ e.party check_5dcd7165284e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dcd7165284e_25.action = .yes ∧ qualification check_5dcd7165284e_25 e = .yes :=
  review_iff check_5dcd7165284e_25 e
example : tests check_5dcd7165284e_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州酉水河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e017d586c51
原文节选
第二十四条（节选）　穿越饮用水水源保护区的道路应当配备安保设施和警示标识。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d43e321c21c_24 : Rule :=
  ⟨"穿越饮用水水源保护区的道路", "穿越饮用水水源保护区的道路", "", "配备安保设施和警示标识", .duty⟩
theorem rule_7d43e321c21c_24 (e : Evidence) :
    review check_7d43e321c21c_24 e = outcome check_7d43e321c21c_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d43e321c21c_24.context = .yes ∧ e.party check_7d43e321c21c_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d43e321c21c_24.action = .yes ∧ qualification check_7d43e321c21c_24 e = .yes :=
  review_iff check_7d43e321c21c_24 e
example : tests check_7d43e321c21c_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第二十五条（节选）　农业农村主管部门应当负责饮用水水源保护区和保护范围内农药、化肥、农膜、畜禽粪便及其他农业废弃物使用、处置的监督管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ed6b243ef825_25 : Rule :=
  ⟨"农业农村主管部门", "农业农村主管部门", "", "负责饮用水水源保护区和保护范围内农药、化肥、农膜、畜禽粪便及其他农业废弃物使用、处置的监督管理", .duty⟩
theorem rule_ed6b243ef825_25 (e : Evidence) :
    review check_ed6b243ef825_25 e = outcome check_ed6b243ef825_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed6b243ef825_25.context = .yes ∧ e.party check_ed6b243ef825_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed6b243ef825_25.action = .yes ∧ qualification check_ed6b243ef825_25 e = .yes :=
  review_iff check_ed6b243ef825_25 e
example : tests check_ed6b243ef825_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第三十一条（节选）　生态环境、水行政、卫生健康、住房城乡建设主管部门，应当按照各自职责对饮用水水质、水量等进行监测，及时发布监测信息。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ed6b243ef825_31 : Rule :=
  ⟨"生态环境、水行政、卫生健康、住房城乡建设主管部门，", "本分句依上下文确定的适用主体", "", "按照各自职责对饮用水水质、水量等进行监测，及时发布监测信息", .duty⟩
theorem rule_ed6b243ef825_31 (e : Evidence) :
    review check_ed6b243ef825_31 e = outcome check_ed6b243ef825_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_ed6b243ef825_31.context = .yes ∧ e.party check_ed6b243ef825_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ed6b243ef825_31.action = .yes ∧ qualification check_ed6b243ef825_31 e = .yes :=
  review_iff check_ed6b243ef825_31 e
example : tests check_ed6b243ef825_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
