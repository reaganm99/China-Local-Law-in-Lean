import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《毕节市乡村环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fffee402f2
原文节选
第九条（节选）　跨区域的，由共同的上一级人民政府确定责任人。
决定审批主体
-/
def check_a2992bc77491_9 : Rule := ⟨"跨区域的，", "共同的上一级人民政府", .decide, "确定责任人", false, false⟩
theorem rule_a2992bc77491_9 (e : Evidence) :
    review check_a2992bc77491_9 e = .missing ↔ gap check_a2992bc77491_9 e :=
  gap_iff check_a2992bc77491_9 e
example : tests check_a2992bc77491_9 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第十四条（节选）　公园、广场等市政场所中的公共体育设施，由市政场所的管理单位负责管理。
办理管理主体
-/
def check_00e1b4ab477f_14 : Rule := ⟨"公园、广场等市政场所中的公共体育设施，", "市政场所的管理单位", .administer, "负责管理", false, false⟩
theorem rule_00e1b4ab477f_14 (e : Evidence) :
    review check_00e1b4ab477f_14 e = .missing ↔ gap check_00e1b4ab477f_14 e :=
  gap_iff check_00e1b4ab477f_14 e
example : tests check_00e1b4ab477f_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第十三条（节选）　五年立法规划和年度立法计划需要进行调整的，由主任会议决定。
决定审批主体
-/
def check_637dda4ef60e_13 : Rule := ⟨"五年立法规划和年度立法计划需要进行调整的，", "主任会议", .decide, "决定", false, false⟩
theorem rule_637dda4ef60e_13 (e : Evidence) :
    review check_637dda4ef60e_13 e = .missing ↔ gap check_637dda4ef60e_13 e :=
  gap_iff check_637dda4ef60e_13 e
example : tests check_637dda4ef60e_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第六十三条（节选）　法制委、有关专门委员会、法工委对市人民政府制定的规章提出的审查意见，由主任会议决定交市人民代表大会常务委员会处理。
决定审批主体
-/
def check_637dda4ef60e_63 : Rule := ⟨"法制委、有关专门委员会、法工委对市人民政府制定的规章提出的审查意见，", "主任会议", .decide, "决定交市人民代表大会常务委员会处理", false, false⟩
theorem rule_637dda4ef60e_63 (e : Evidence) :
    review check_637dda4ef60e_63 e = .missing ↔ gap check_637dda4ef60e_63 e :=
  gap_iff check_637dda4ef60e_63 e
example : tests check_637dda4ef60e_63 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第十条（节选）　本市实行城市绿线管理制度，具体管理办法由市人民政府制定。
制定编制主体
-/
def check_5ffff0f50957_10 : Rule := ⟨"本市实行城市绿线管理制度，具体管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_5ffff0f50957_10 (e : Evidence) :
    review check_5ffff0f50957_10 e = .missing ↔ gap check_5ffff0f50957_10 e :=
  gap_iff check_5ffff0f50957_10 e
example : tests check_5ffff0f50957_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《毕节市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96
原文节选
第九条（节选）　重点单位、公共场所的确定及配备医疗急救设备、器械的种类、标准和经费来源的具体办法由市人民政府制定。
制定编制主体
-/
def check_e99eeb57e1a8_9 : Rule := ⟨"重点单位、公共场所的确定及配备医疗急救设备、器械的种类、标准和经费来源的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_e99eeb57e1a8_9 (e : Evidence) :
    review check_e99eeb57e1a8_9 e = .missing ↔ gap check_e99eeb57e1a8_9 e :=
  gap_iff check_e99eeb57e1a8_9 e
example : tests check_e99eeb57e1a8_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《毕节市韭菜坪景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a009e673751
原文节选
第十条（节选）　景区规划由赫章县人民政府组织编制，
组织实施主体
-/
def check_cf28c853c3ef_10 : Rule := ⟨"景区规划", "赫章县人民政府", .organize, "组织编制", false, false⟩
theorem rule_cf28c853c3ef_10 (e : Evidence) :
    review check_cf28c853c3ef_10 e = .missing ↔ gap check_cf28c853c3ef_10 e :=
  gap_iff check_cf28c853c3ef_10 e
example : tests check_cf28c853c3ef_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第十一条（节选）　备用饮用水水源由各级人民政府水行政主管部门负责建设，
办理管理主体
-/
def check_c65d18a93cf7_11 : Rule := ⟨"备用饮用水水源", "各级人民政府水行政主管部门", .administer, "负责建设", false, false⟩
theorem rule_c65d18a93cf7_11 (e : Evidence) :
    review check_c65d18a93cf7_11 e = .missing ↔ gap check_c65d18a93cf7_11 e :=
  gap_iff check_c65d18a93cf7_11 e
example : tests check_c65d18a93cf7_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
