import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第二十一条（节选）　市人民代表大会主席团交市人民代表大会常务委员会审议的地方性法规案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_75fba41cc3e6_21 : Rule := ⟨"市人民代表大会主席团交市人民代表大会常务委员会审议的地方性法规案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_75fba41cc3e6_21 (e : Evidence) :
    review check_75fba41cc3e6_21 e = .missing ↔ gap check_75fba41cc3e6_21 e :=
  gap_iff check_75fba41cc3e6_21 e
example : tests check_75fba41cc3e6_21 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
原文节选
第三十九条（节选）　市人民代表大会常务委员会法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_75fba41cc3e6_39 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_75fba41cc3e6_39 (e : Evidence) :
    review check_75fba41cc3e6_39 e = .missing ↔ gap check_75fba41cc3e6_39 e :=
  gap_iff check_75fba41cc3e6_39 e
example : tests check_75fba41cc3e6_39 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邵阳市农村集中式饮用水安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900e7fdd91fca
原文节选
第五条（节选）　新建、改建、扩建农村集中式饮用水供水工程项目，由县（市、区）人民政府水行政主管部门负责组织选址、设计审查和竣工验收，
办理管理主体
-/
def check_8f59b241da07_5 : Rule := ⟨"新建、改建、扩建农村集中式饮用水供水工程项目，", "县（市、区）人民政府水行政主管部门", .administer, "负责组织选址、设计审查和竣工验收", false, false⟩
theorem rule_8f59b241da07_5 (e : Evidence) :
    review check_8f59b241da07_5 e = .missing ↔ gap check_8f59b241da07_5 e :=
  gap_iff check_8f59b241da07_5 e
example : tests check_8f59b241da07_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第三十一条（节选）　实施乡镇综合行政执法的，依法由乡镇人民政府实施。
组织实施主体
-/
def check_a75f9036b285_31 : Rule := ⟨"实施乡镇综合行政执法的，依法", "乡镇人民政府", .organize, "实施", false, false⟩
theorem rule_a75f9036b285_31 (e : Evidence) :
    review check_a75f9036b285_31 e = .missing ↔ gap check_a75f9036b285_31 e :=
  gap_iff check_a75f9036b285_31 e
example : tests check_a75f9036b285_31 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邵阳市小广告发布管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018aac9a45243732
原文节选
第六条（节选）　未实行物业管理的，由乡（镇）人民政府、街道办事处和村（居）民委员会负责设置；
办理管理主体
-/
def check_e0c8da5680cb_6 : Rule := ⟨"未实行物业管理的，", "乡（镇）人民政府、街道办事处和村（居）民委员会", .administer, "负责设置", false, false⟩
theorem rule_e0c8da5680cb_6 (e : Evidence) :
    review check_e0c8da5680cb_6 e = .missing ↔ gap check_e0c8da5680cb_6 e :=
  gap_iff check_e0c8da5680cb_6 e
example : tests check_e0c8da5680cb_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第十七条（节选）　资江干流及其支流城区河道垃圾、漂浮物、有害藻类的清理打捞、转运工作由城市管理部门负责；
办理管理主体
-/
def check_35b2af2797c6_17 : Rule := ⟨"资江干流及其支流城区河道垃圾、漂浮物、有害藻类的清理打捞、转运工作", "城市管理部门", .administer, "负责", false, false⟩
theorem rule_35b2af2797c6_17 (e : Evidence) :
    review check_35b2af2797c6_17 e = .missing ↔ gap check_35b2af2797c6_17 e :=
  gap_iff check_35b2af2797c6_17 e
example : tests check_35b2af2797c6_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
