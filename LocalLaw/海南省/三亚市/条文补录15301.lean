import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第六条（节选）　历史文化名镇、名村所在地的大社区综合服务机构、村（居）民委员会应当教育、引导居民遵守保护规划，爱护文物、历史建筑，支持历史文化名镇、名村保护工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f3a2a7d50f39_6 : Rule :=
  ⟨"历史文化名镇、名村所在地的大社区综合服务机构、村（居）民委员会", "历史文化名镇、名村所在地的大社区综合服务机构、村（居）民委员会", "", "教育、引导居民遵守保护规划，爱护文物、历史建筑，支持历史文化名镇、名村保护工作", .duty⟩
theorem rule_f3a2a7d50f39_6 (e : Evidence) :
    review check_f3a2a7d50f39_6 e = outcome check_f3a2a7d50f39_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_f3a2a7d50f39_6.context = .yes ∧ e.party check_f3a2a7d50f39_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f3a2a7d50f39_6.action = .yes ∧ qualification check_f3a2a7d50f39_6 e = .yes :=
  review_iff check_f3a2a7d50f39_6 e
example : tests check_f3a2a7d50f39_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第十一条（节选）　拆除施工应当全程采取湿法作业，抑制扬尘产生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b054d8ec9ad5_11 : Rule :=
  ⟨"拆除施工", "本分句依上下文确定的适用主体", "", "全程采取湿法作业，抑制扬尘产生", .duty⟩
theorem rule_b054d8ec9ad5_11 (e : Evidence) :
    review check_b054d8ec9ad5_11 e = outcome check_b054d8ec9ad5_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_b054d8ec9ad5_11.context = .yes ∧ e.party check_b054d8ec9ad5_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b054d8ec9ad5_11.action = .yes ∧ qualification check_b054d8ec9ad5_11 e = .yes :=
  review_iff check_b054d8ec9ad5_11 e
example : tests check_b054d8ec9ad5_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《三亚市烟花爆竹燃放安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af6317b108ae
原文节选
第十条（节选）　公安机关接到举报后应及时予以处理，对举报人可以给予适当奖励。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_138ff6dea0f9_10 : Rule :=
  ⟨"公安机关接到举报后应及时予以处理，对举报人", "本分句依上下文确定的适用主体", "", "给予适当奖励", .choice⟩
theorem rule_138ff6dea0f9_10 (e : Evidence) :
    review check_138ff6dea0f9_10 e = outcome check_138ff6dea0f9_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_138ff6dea0f9_10.context = .yes ∧ e.party check_138ff6dea0f9_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_138ff6dea0f9_10.action = .yes ∧ qualification check_138ff6dea0f9_10 e = .yes :=
  review_iff check_138ff6dea0f9_10 e
example : tests check_138ff6dea0f9_10 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第三十二条（节选）　医疗卫生机构、学校、宾馆、饭店、单位食堂等人员聚集场所，粮库、农贸市场、食品生产经营场所、建筑工地、建筑物管线、市政管井、下水道系统、公共厕所、废品收购站、垃圾中转站、垃圾处理厂等易孳生病媒生物场所，应当建立健全病媒生物预防控制制度，设置病媒生物控制设施，落实专人负责病媒生物预防控制工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d457c7ee24ad_32 : Rule :=
  ⟨"医疗卫生机构、学校、宾馆、饭店、单位食堂等人员聚集场所，粮库、农贸市场、食品生产经营场所、建筑工地、建筑物管线、市政管井、下水道系统、公共厕所、废品收购站、垃圾中转站、垃圾处理厂等易孳生病媒生物场所，", "本分句依上下文确定的适用主体", "", "建立健全病媒生物预防控制制度，设置病媒生物控制设施，落实专人负责病媒生物预防控制工作", .duty⟩
theorem rule_d457c7ee24ad_32 (e : Evidence) :
    review check_d457c7ee24ad_32 e = outcome check_d457c7ee24ad_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_d457c7ee24ad_32.context = .yes ∧ e.party check_d457c7ee24ad_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d457c7ee24ad_32.action = .yes ∧ qualification check_d457c7ee24ad_32 e = .yes :=
  review_iff check_d457c7ee24ad_32 e
example : tests check_d457c7ee24ad_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第三十四条（节选）　市、区爱卫会办事机构应当加强对病媒生物预防控制服务单位服务能力和服务水平的监测和评估，对预防控制效果不达标、服务质量差、违法违规的单位责令限期整改。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d457c7ee24ad_34 : Rule :=
  ⟨"市、区爱卫会办事机构", "市、区爱卫会办事机构", "", "加强对病媒生物预防控制服务单位服务能力和服务水平的监测和评估，对预防控制效果不达标、服务质量差、违法违规的单位责令限期整改", .duty⟩
theorem rule_d457c7ee24ad_34 (e : Evidence) :
    review check_d457c7ee24ad_34 e = outcome check_d457c7ee24ad_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_d457c7ee24ad_34.context = .yes ∧ e.party check_d457c7ee24ad_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d457c7ee24ad_34.action = .yes ∧ qualification check_d457c7ee24ad_34 e = .yes :=
  review_iff check_d457c7ee24ad_34 e
example : tests check_d457c7ee24ad_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
