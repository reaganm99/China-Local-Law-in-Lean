import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第四十七条（节选）　常务委员会法制工作机构研究拟定法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_d308f6e77b95_47 : Rule := ⟨"常务委员会法制工作机构研究拟定法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_d308f6e77b95_47 (e : Evidence) :
    review check_d308f6e77b95_47 e = .missing ↔ gap check_d308f6e77b95_47 e :=
  gap_iff check_d308f6e77b95_47 e
example : tests check_d308f6e77b95_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第四十条（节选）　应急接管的具体办法由市人民政府另行制定。
制定编制主体
-/
def check_940757cafb8c_40 : Rule := ⟨"应急接管的具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_940757cafb8c_40 (e : Evidence) :
    review check_940757cafb8c_40 e = .missing ↔ gap check_940757cafb8c_40 e :=
  gap_iff check_940757cafb8c_40 e
example : tests check_940757cafb8c_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《松原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfc7e25314eb
原文节选
第十八条（节选）　没有建设单位的，由城市绿化主管部门负责。
办理管理主体
-/
def check_30543a89d603_18 : Rule := ⟨"没有建设单位的，", "城市绿化主管部门", .administer, "负责", false, false⟩
theorem rule_30543a89d603_18 (e : Evidence) :
    review check_30543a89d603_18 e = .missing ↔ gap check_30543a89d603_18 e :=
  gap_iff check_30543a89d603_18 e
example : tests check_30543a89d603_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《松原市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a112db14eef
原文节选
第二十一条（节选）　市政道路、市政园林绿地、市政排水设施等市政设施中的海绵城市设施，由相关行政主管部门负责运营维护。
办理管理主体
-/
def check_cf90b48eede3_21 : Rule := ⟨"市政道路、市政园林绿地、市政排水设施等市政设施中的海绵城市设施，", "相关行政主管部门", .administer, "负责运营维护", false, false⟩
theorem rule_cf90b48eede3_21 (e : Evidence) :
    review check_cf90b48eede3_21 e = .missing ↔ gap check_cf90b48eede3_21 e :=
  gap_iff check_cf90b48eede3_21 e
example : tests check_cf90b48eede3_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《松原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f06e1df55f40
原文节选
第十八条（节选）　本行政区内生活垃圾由市、县（市、区）人民政府城市管理主管部门负责组织分类收集、分类运输和分类处理。
办理管理主体
-/
def check_ce6447a3e0bb_18 : Rule := ⟨"本行政区内生活垃圾", "市、县（市、区）人民政府城市管理主管部门", .administer, "负责组织分类收集、分类运输和分类处理", false, false⟩
theorem rule_ce6447a3e0bb_18 (e : Evidence) :
    review check_ce6447a3e0bb_18 e = .missing ↔ gap check_ce6447a3e0bb_18 e :=
  gap_iff check_ce6447a3e0bb_18 e
example : tests check_ce6447a3e0bb_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第十四条（节选）　市中心城区（含前郭尔罗斯蒙古族自治县城区）集中式饮用水水源保护区的划定，由市人民政府提出方案，
制定编制主体
-/
def check_b01c60b5529a_14 : Rule := ⟨"市中心城区（含前郭尔罗斯蒙古族自治县城区）集中式饮用水水源保护区的划定，", "市人民政府", .prepare, "提出方案", false, false⟩
theorem rule_b01c60b5529a_14 (e : Evidence) :
    review check_b01c60b5529a_14 e = .missing ↔ gap check_b01c60b5529a_14 e :=
  gap_iff check_b01c60b5529a_14 e
example : tests check_b01c60b5529a_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《松原市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166d21e60ab1037
原文节选
第十五条（节选）　百人以上分散式饮用水水源保护范围的划定，由县（市、区）人民政府组织饮用水水源所在地的乡（镇）人民政府参照国家相关技术规范提出划定方案，
组织实施主体
-/
def check_b01c60b5529a_15 : Rule := ⟨"百人以上分散式饮用水水源保护范围的划定，", "县（市、区）人民政府", .organize, "组织饮用水水源所在地的乡（镇）人民政府参照国家相关技术规范提出划定方案", false, false⟩
theorem rule_b01c60b5529a_15 (e : Evidence) :
    review check_b01c60b5529a_15 e = .missing ↔ gap check_b01c60b5529a_15 e :=
  gap_iff check_b01c60b5529a_15 e
example : tests check_b01c60b5529a_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
