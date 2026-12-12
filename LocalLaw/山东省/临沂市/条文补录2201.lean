import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第十三条（节选）　具体移交办法由市人民政府制定。
制定编制主体
-/
def check_48a761f06ac4_13 : Rule := ⟨"具体移交办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_48a761f06ac4_13 (e : Evidence) :
    review check_48a761f06ac4_13 e = .missing ↔ gap check_48a761f06ac4_13 e :=
  gap_iff check_48a761f06ac4_13 e
example : tests check_48a761f06ac4_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第四十六条（节选）　常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_a839ff582847_46 : Rule := ⟨"常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_a839ff582847_46 (e : Evidence) :
    review check_a839ff582847_46 e = .missing ↔ gap check_a839ff582847_46 e :=
  gap_iff check_a839ff582847_46 e
example : tests check_a839ff582847_46 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临沂市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195132367fe1e5b
原文节选
第九条（节选）　预付卡协同监管服务平台运行管理的具体办法由市人民政府制定。
制定编制主体
-/
def check_dc396c7c52fb_9 : Rule := ⟨"预付卡协同监管服务平台运行管理的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_dc396c7c52fb_9 (e : Evidence) :
    review check_dc396c7c52fb_9 e = .missing ↔ gap check_dc396c7c52fb_9 e :=
  gap_iff check_dc396c7c52fb_9 e
example : tests check_dc396c7c52fb_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第六条（节选）　城乡规划委员会的产生、任期和议事规则由本级人民政府规定。
制定编制主体
-/
def check_d85671a16a8c_6 : Rule := ⟨"城乡规划委员会的产生、任期和议事规则", "本级人民政府", .prepare, "规定", false, false⟩
theorem rule_d85671a16a8c_6 (e : Evidence) :
    review check_d85671a16a8c_6 e = .missing ↔ gap check_d85671a16a8c_6 e :=
  gap_iff check_d85671a16a8c_6 e
example : tests check_d85671a16a8c_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第十一条（节选）　乡规划、村庄规划由乡（镇）人民政府组织编制。
组织实施主体
-/
def check_d85671a16a8c_11 : Rule := ⟨"乡规划、村庄规划", "乡（镇）人民政府", .organize, "组织编制", false, false⟩
theorem rule_d85671a16a8c_11 (e : Evidence) :
    review check_d85671a16a8c_11 e = .missing ↔ gap check_d85671a16a8c_11 e :=
  gap_iff check_d85671a16a8c_11 e
example : tests check_d85671a16a8c_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第十二条（节选）　市城市总体规划建设用地范围内和其他重点区域的控制性详细规划，由市城乡规划主管部门组织编制，
组织实施主体
-/
def check_d85671a16a8c_12 : Rule := ⟨"市城市总体规划建设用地范围内和其他重点区域的控制性详细规划，", "市城乡规划主管部门", .organize, "组织编制", false, false⟩
theorem rule_d85671a16a8c_12 (e : Evidence) :
    review check_d85671a16a8c_12 e = .missing ↔ gap check_d85671a16a8c_12 e :=
  gap_iff check_d85671a16a8c_12 e
example : tests check_d85671a16a8c_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第二条（节选）　实行城镇化管理区域的具体范围，由市、县人民政府确定并公布。
决定审批主体
-/
def check_0321c164980a_2 : Rule := ⟨"实行城镇化管理区域的具体范围，", "市、县人民政府", .decide, "确定并公布", false, false⟩
theorem rule_0321c164980a_2 (e : Evidence) :
    review check_0321c164980a_2 e = .missing ↔ gap check_0321c164980a_2 e :=
  gap_iff check_0321c164980a_2 e
example : tests check_0321c164980a_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第十九条（节选）　物业管理委员会组建、运行的具体办法由市人民政府制定。
制定编制主体
-/
def check_690be2bd64f6_19 : Rule := ⟨"物业管理委员会组建、运行的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_690be2bd64f6_19 (e : Evidence) :
    review check_690be2bd64f6_19 e = .missing ↔ gap check_690be2bd64f6_19 e :=
  gap_iff check_690be2bd64f6_19 e
example : tests check_690be2bd64f6_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临沂市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019153e10ae90490
原文节选
第二十三条（节选）　物业承接查验的具体办法由市人民政府住房城乡建设部门制定。
制定编制主体
-/
def check_690be2bd64f6_23 : Rule := ⟨"物业承接查验的具体办法", "市人民政府住房城乡建设部门", .prepare, "制定", false, false⟩
theorem rule_690be2bd64f6_23 (e : Evidence) :
    review check_690be2bd64f6_23 e = .missing ↔ gap check_690be2bd64f6_23 e :=
  gap_iff check_690be2bd64f6_23 e
example : tests check_690be2bd64f6_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第十二条（节选）　具体补偿标准由市、县（区）人民政府制定。
制定编制主体
-/
def check_a47a0798b4f2_12 : Rule := ⟨"具体补偿标准", "市、县（区）人民政府", .prepare, "制定", false, false⟩
theorem rule_a47a0798b4f2_12 (e : Evidence) :
    review check_a47a0798b4f2_12 e = .missing ↔ gap check_a47a0798b4f2_12 e :=
  gap_iff check_a47a0798b4f2_12 e
example : tests check_a47a0798b4f2_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
