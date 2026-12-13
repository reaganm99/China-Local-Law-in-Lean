import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《岳阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b71973602792
原文节选
第十一条（节选）　市、县（市、区）人民政府应当设立或者支持社会力量设立犬只收容场所，用于接收、检验和处置流浪、走失的犬只。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_76c4aca612f7_11 : Rule :=
  ⟨"市、县（市、区）人民政府", "市、县（市、区）人民政府", "", "设立或者支持社会力量设立犬只收容场所，用于接收、检验和处置流浪、走失的犬只", .duty⟩
theorem rule_76c4aca612f7_11 (e : Evidence) :
    review check_76c4aca612f7_11 e = outcome check_76c4aca612f7_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_76c4aca612f7_11.context = .yes ∧ e.party check_76c4aca612f7_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_76c4aca612f7_11.action = .yes ∧ qualification check_76c4aca612f7_11 e = .yes :=
  review_iff check_76c4aca612f7_11 e
example : tests check_76c4aca612f7_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《岳阳市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018de49f3bed10d5
原文节选
第十四条（节选）　居家养老服务机构应当与接受服务的老年人或者其赡养人、扶养人订立服务协议，明确服务内容、权利和义务、违约责任等事项，建立服务档案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_aa3aadd37932_14 : Rule :=
  ⟨"居家养老服务机构", "居家养老服务机构", "", "与接受服务的老年人或者其赡养人、扶养人订立服务协议，明确服务内容、权利和义务、违约责任等事项，建立服务档案", .duty⟩
theorem rule_aa3aadd37932_14 (e : Evidence) :
    review check_aa3aadd37932_14 e = outcome check_aa3aadd37932_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_aa3aadd37932_14.context = .yes ∧ e.party check_aa3aadd37932_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aa3aadd37932_14.action = .yes ∧ qualification check_aa3aadd37932_14 e = .yes :=
  review_iff check_aa3aadd37932_14 e
example : tests check_aa3aadd37932_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《岳阳市樟树港辣椒保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87d719a26b7c
原文节选
第七条（节选）　市、湘阴县农业农村部门应当推广樟树港辣椒标准化种植技术，支持建设绿色、有机辣椒基地。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fffe3d2c5382_7 : Rule :=
  ⟨"市、湘阴县农业农村部门", "市、湘阴县农业农村部门", "", "推广樟树港辣椒标准化种植技术，支持建设绿色、有机辣椒基地", .duty⟩
theorem rule_fffe3d2c5382_7 (e : Evidence) :
    review check_fffe3d2c5382_7 e = outcome check_fffe3d2c5382_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_fffe3d2c5382_7.context = .yes ∧ e.party check_fffe3d2c5382_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fffe3d2c5382_7.action = .yes ∧ qualification check_fffe3d2c5382_7 e = .yes :=
  review_iff check_fffe3d2c5382_7 e
example : tests check_fffe3d2c5382_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文节选
第九条（节选）　铁山水库饮用水水源一级保护区、二级保护区的地表水水质，不得低于国家《地表水环境质量标准》中的Ⅱ类水质标准；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_827314f744c9_9 : Rule :=
  ⟨"铁山水库饮用水水源一级保护区、二级保护区的地表水水质，", "本分句依上下文确定的适用主体", "", "低于国家《地表水环境质量标准》中的Ⅱ类水质标准", .ban⟩
theorem rule_827314f744c9_9 (e : Evidence) :
    review check_827314f744c9_9 e = outcome check_827314f744c9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_827314f744c9_9.context = .yes ∧ e.party check_827314f744c9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_827314f744c9_9.action = .yes ∧ qualification check_827314f744c9_9 e = .yes :=
  review_iff check_827314f744c9_9 e
example : tests check_827314f744c9_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

end LocalLaw.Supplement
