import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《北海市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784364a8515f20
原文节选
第十五条（节选）　道路红线外两侧零星空地，由当地人民政府组织有关部门进行简易绿化。
组织实施主体
-/
def check_5beb8b9688e2_15 : Rule := ⟨"道路红线外两侧零星空地，", "当地人民政府", .organize, "组织有关部门进行简易绿化", false, false⟩
theorem rule_5beb8b9688e2_15 (e : Evidence) :
    review check_5beb8b9688e2_15 e = .missing ↔ gap check_5beb8b9688e2_15 e :=
  gap_iff check_5beb8b9688e2_15 e
example : tests check_5beb8b9688e2_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第十条（节选）　矿区范围跨县级行政区域的，由市人民政府矿产资源行政主管部门审批登记，
决定审批主体
-/
def check_acc68d3d4573_10 : Rule := ⟨"矿区范围跨县级行政区域的，", "市人民政府矿产资源行政主管部门", .decide, "审批登记", false, false⟩
theorem rule_acc68d3d4573_10 (e : Evidence) :
    review check_acc68d3d4573_10 e = .missing ↔ gap check_acc68d3d4573_10 e :=
  gap_iff check_acc68d3d4573_10 e
example : tests check_acc68d3d4573_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第十三条（节选）　立法规划和年度立法计划需要调整的，由主任会议决定。
决定审批主体
-/
def check_321b9ca12ad7_13 : Rule := ⟨"立法规划和年度立法计划需要调整的，", "主任会议", .decide, "决定", false, false⟩
theorem rule_321b9ca12ad7_13 (e : Evidence) :
    review check_321b9ca12ad7_13 e = .missing ↔ gap check_321b9ca12ad7_13 e :=
  gap_iff check_321b9ca12ad7_13 e
example : tests check_321b9ca12ad7_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第十九条（节选）　对列入年度立法计划的立法项目，由市人民代表大会有关的专门委员会、常务委员会有关的工作机构、办事机构组织做好立法调研活动。
组织实施主体
-/
def check_321b9ca12ad7_19 : Rule := ⟨"对列入年度立法计划的立法项目，", "市人民代表大会有关的专门委员会、常务委员会有关的工作机构、办事机构", .organize, "组织做好立法调研活动", false, false⟩
theorem rule_321b9ca12ad7_19 (e : Evidence) :
    review check_321b9ca12ad7_19 e = .missing ↔ gap check_321b9ca12ad7_19 e :=
  gap_iff check_321b9ca12ad7_19 e
example : tests check_321b9ca12ad7_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会审议，
决定审批主体
-/
def check_321b9ca12ad7_26 : Rule := ⟨"列入市人民代表大会会议议程的法规案，", "有关的专门委员会", .decide, "审议", false, false⟩
theorem rule_321b9ca12ad7_26 (e : Evidence) :
    review check_321b9ca12ad7_26 e = .missing ↔ gap check_321b9ca12ad7_26 e :=
  gap_iff check_321b9ca12ad7_26 e
example : tests check_321b9ca12ad7_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第三十二条（节选）　主任会议向常务委员会提出的法规案，由常务委员会会议审议。
决定审批主体
-/
def check_321b9ca12ad7_32 : Rule := ⟨"主任会议向常务委员会提出的法规案，", "常务委员会会议", .decide, "审议", false, false⟩
theorem rule_321b9ca12ad7_32 (e : Evidence) :
    review check_321b9ca12ad7_32 e = .missing ↔ gap check_321b9ca12ad7_32 e :=
  gap_iff check_321b9ca12ad7_32 e
example : tests check_321b9ca12ad7_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第五十四条（节选）　公布法规、报送法规备案材料的具体工作由常务委员会法制工作机构负责。
办理管理主体
-/
def check_321b9ca12ad7_54 : Rule := ⟨"公布法规、报送法规备案材料的具体工作", "常务委员会法制工作机构", .administer, "负责", false, false⟩
theorem rule_321b9ca12ad7_54 (e : Evidence) :
    review check_321b9ca12ad7_54 e = .missing ↔ gap check_321b9ca12ad7_54 e :=
  gap_iff check_321b9ca12ad7_54 e
example : tests check_321b9ca12ad7_54 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第六十二条（节选）　报送市人民代表大会常务委员会备案的市人民政府规章，由常务委员会法制工作机构负责接收、登记、分送等日常工作，
办理管理主体
-/
def check_321b9ca12ad7_62 : Rule := ⟨"报送市人民代表大会常务委员会备案的市人民政府规章，", "常务委员会法制工作机构", .administer, "负责接收、登记、分送等日常工作", false, false⟩
theorem rule_321b9ca12ad7_62 (e : Evidence) :
    review check_321b9ca12ad7_62 e = .missing ↔ gap check_321b9ca12ad7_62 e :=
  gap_iff check_321b9ca12ad7_62 e
example : tests check_321b9ca12ad7_62 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第八条（节选）　保护资金管理使用办法由市人民政府另行制定。
制定编制主体
-/
def check_8ac48433caf4_8 : Rule := ⟨"保护资金管理使用办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_8ac48433caf4_8 (e : Evidence) :
    review check_8ac48433caf4_8 e = .missing ↔ gap check_8ac48433caf4_8 e :=
  gap_iff check_8ac48433caf4_8 e
example : tests check_8ac48433caf4_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
