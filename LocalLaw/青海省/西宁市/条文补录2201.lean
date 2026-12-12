import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第四十三条（节选）　市人民政府提出的地方性法规案，由市人民政府有关部门负责起草。
办理管理主体
-/
def check_7e740532c39c_43 : Rule := ⟨"市人民政府提出的地方性法规案，", "市人民政府有关部门", .administer, "负责起草", false, false⟩
theorem rule_7e740532c39c_43 (e : Evidence) :
    review check_7e740532c39c_43 e = .missing ↔ gap check_7e740532c39c_43 e :=
  gap_iff check_7e740532c39c_43 e
example : tests check_7e740532c39c_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西宁市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef459d32a2d9f
原文节选
第五十条（节选）　经省人民代表大会常务委员会批准的地方性法规文本以及草案的说明、审议结果报告和地方性法规修改、废止决定及解释，由常务委员会公布，
公告发布主体
-/
def check_7e740532c39c_50 : Rule := ⟨"经省人民代表大会常务委员会批准的地方性法规文本以及草案的说明、审议结果报告和地方性法规修改、废止决定及解释，", "常务委员会", .publish, "公布", false, false⟩
theorem rule_7e740532c39c_50 (e : Evidence) :
    review check_7e740532c39c_50 e = .missing ↔ gap check_7e740532c39c_50 e :=
  gap_iff check_7e740532c39c_50 e
example : tests check_7e740532c39c_50 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第二条（节选）　南北山绿化的规划区域，由市人民政府确定，
决定审批主体
-/
def check_313ea1f1c963_2 : Rule := ⟨"南北山绿化的规划区域，", "市人民政府", .decide, "确定", false, false⟩
theorem rule_313ea1f1c963_2 (e : Evidence) :
    review check_313ea1f1c963_2 e = .missing ↔ gap check_313ea1f1c963_2 e :=
  gap_iff check_313ea1f1c963_2 e
example : tests check_313ea1f1c963_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西宁市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f401537f76e2
原文节选
第十条（节选）　南北山绿化规划区域内的国有土地，作为绿化用地，由市、区（县）人民政府负责组织绿化。
办理管理主体
-/
def check_313ea1f1c963_10 : Rule := ⟨"南北山绿化规划区域内的国有土地，作为绿化用地，", "市、区（县）人民政府", .administer, "负责组织绿化", false, false⟩
theorem rule_313ea1f1c963_10 (e : Evidence) :
    review check_313ea1f1c963_10 e = .missing ↔ gap check_313ea1f1c963_10 e :=
  gap_iff check_313ea1f1c963_10 e
example : tests check_313ea1f1c963_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西宁市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd9a6181729
原文节选
第十七条（节选）　已建成使用的居民住宅区电梯、水泵、变压器等共用设施、设备由专业运营单位负责维护管理，
办理管理主体
-/
def check_c2cb99ba4d3c_17 : Rule := ⟨"已建成使用的居民住宅区电梯、水泵、变压器等共用设施、设备", "专业运营单位", .administer, "负责维护管理", false, false⟩
theorem rule_c2cb99ba4d3c_17 (e : Evidence) :
    review check_c2cb99ba4d3c_17 e = .missing ↔ gap check_c2cb99ba4d3c_17 e :=
  gap_iff check_c2cb99ba4d3c_17 e
example : tests check_c2cb99ba4d3c_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第七条（节选）　县人民政府所在地镇的总体规划由县人民政府组织编制，
组织实施主体
-/
def check_162beafa22b5_7 : Rule := ⟨"县人民政府所在地镇的总体规划", "县人民政府", .organize, "组织编制", false, false⟩
theorem rule_162beafa22b5_7 (e : Evidence) :
    review check_162beafa22b5_7 e = .missing ↔ gap check_162beafa22b5_7 e :=
  gap_iff check_162beafa22b5_7 e
example : tests check_162beafa22b5_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第三十二条（节选）　建筑外部整体装修的，由产权单位报自然资源规划主管部门审批。
决定审批主体
-/
def check_162beafa22b5_32 : Rule := ⟨"建筑外部整体装修的，", "产权单位报自然资源规划主管部门", .decide, "审批", false, false⟩
theorem rule_162beafa22b5_32 (e : Evidence) :
    review check_162beafa22b5_32 e = .missing ↔ gap check_162beafa22b5_32 e :=
  gap_iff check_162beafa22b5_32 e
example : tests check_162beafa22b5_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第十七条（节选）　商品房预售实行商品房预售资金监管制度，具体工作措施由西宁市人民政府规定。
制定编制主体
-/
def check_9fb75a0608cc_17 : Rule := ⟨"商品房预售实行商品房预售资金监管制度，具体工作措施", "西宁市人民政府", .prepare, "规定", false, false⟩
theorem rule_9fb75a0608cc_17 (e : Evidence) :
    review check_9fb75a0608cc_17 e = .missing ↔ gap check_9fb75a0608cc_17 e :=
  gap_iff check_9fb75a0608cc_17 e
example : tests check_9fb75a0608cc_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西宁市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cda30c906293
原文节选
第二十五条（节选）　具体办法由西宁市人民政府制定。
制定编制主体
-/
def check_9fb75a0608cc_25 : Rule := ⟨"具体办法", "西宁市人民政府", .prepare, "制定", false, false⟩
theorem rule_9fb75a0608cc_25 (e : Evidence) :
    review check_9fb75a0608cc_25 e = .missing ↔ gap check_9fb75a0608cc_25 e :=
  gap_iff check_9fb75a0608cc_25 e
example : tests check_9fb75a0608cc_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第九条（节选）　具体期限由市、县人民政府规定。
制定编制主体
-/
def check_907ec1880fad_9 : Rule := ⟨"具体期限", "市、县人民政府", .prepare, "规定", false, false⟩
theorem rule_907ec1880fad_9 (e : Evidence) :
    review check_907ec1880fad_9 e = .missing ↔ gap check_907ec1880fad_9 e :=
  gap_iff check_907ec1880fad_9 e
example : tests check_907ec1880fad_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第三十条（节选）　待建地块，由产权单位负责；
办理管理主体
-/
def check_31c67b253720_30 : Rule := ⟨"待建地块，", "产权单位", .administer, "负责", false, false⟩
theorem rule_31c67b253720_30 (e : Evidence) :
    review check_31c67b253720_30 e = .missing ↔ gap check_31c67b253720_30 e :=
  gap_iff check_31c67b253720_30 e
example : tests check_31c67b253720_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
