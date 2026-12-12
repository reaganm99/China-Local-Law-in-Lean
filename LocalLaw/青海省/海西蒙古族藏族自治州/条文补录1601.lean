import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第四条（节选）　州、市（县）人民政府、行委应当将水资源的开发、利用、节约和保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0c97cf09bbbb_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "州、市（县）人民政府、行委", "水资源的开发、利用、节约和保护"⟩
theorem rule_0c97cf09bbbb_4 (e : Evidence) :
    review check_0c97cf09bbbb_4 e = .missing ↔ gap check_0c97cf09bbbb_4 e :=
  gap_iff check_0c97cf09bbbb_4 e
example : tests check_0c97cf09bbbb_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州水资源管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b97a1bd9a27d7
原文节选
第十五条（节选）　新建、扩建、改建项目应当制定节水措施方案，
制定文件
-/
def check_0c97cf09bbbb_15 : Rule := ⟨.formulate, "新建、扩建、改建项目", "节水措施方案"⟩
theorem rule_0c97cf09bbbb_15 (e : Evidence) :
    review check_0c97cf09bbbb_15 e = .missing ↔ gap check_0c97cf09bbbb_15 e :=
  gap_iff check_0c97cf09bbbb_15 e
example : tests check_0c97cf09bbbb_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第四条（节选）　州、县（市）人民政府、大柴旦行委应当将生态旅游高质量发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4c63a627c2ee_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "州、县（市）人民政府、大柴旦行委", "生态旅游高质量发展"⟩
theorem rule_4c63a627c2ee_4 (e : Evidence) :
    review check_4c63a627c2ee_4 e = .missing ↔ gap check_4c63a627c2ee_4 e :=
  gap_iff check_4c63a627c2ee_4 e
example : tests check_4c63a627c2ee_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州生态旅游高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a831f6c3b7456
原文节选
第六条（节选）　州、县（市）人民政府、大柴旦行委应当建立健全社会参与利益共享机制，
建立与健全事项
-/
def check_4c63a627c2ee_6 : Rule := ⟨.both, "州、县（市）人民政府、大柴旦行委", "社会参与利益共享机制"⟩
theorem rule_4c63a627c2ee_6 (e : Evidence) :
    review check_4c63a627c2ee_6 e = .missing ↔ gap check_4c63a627c2ee_6 e :=
  gap_iff check_4c63a627c2ee_6 e
example : tests check_4c63a627c2ee_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
原文节选
第十四条（节选）　自治州人民政府、县（市）人民政府，大柴旦行政委员会、乡（镇）人民政府、街道办事处应当建立健全移风易俗促进工作目标责任制和考评制度，
建立与健全事项
-/
def check_23e49bfa13ee_14 : Rule := ⟨.both, "自治州人民政府、县（市）人民政府，大柴旦行政委员会、乡（镇）人民政府、街道办事处", "移风易俗促进工作目标责任制和考评制度"⟩
theorem rule_23e49bfa13ee_14 (e : Evidence) :
    review check_23e49bfa13ee_14 e = .missing ↔ gap check_23e49bfa13ee_14 e :=
  gap_iff check_23e49bfa13ee_14 e
example : tests check_23e49bfa13ee_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《海西蒙古族藏族自治州移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01939b1ab17e3280
原文节选
第十六条（节选）　县（市）人民政府、大柴旦行政委员会及其有关部门、乡（镇）人民政府、街道办事处应当建立监督举报制度，
建立或设立事项
-/
def check_23e49bfa13ee_16 : Rule := ⟨.establish, "县（市）人民政府、大柴旦行政委员会及其有关部门、乡（镇）人民政府、街道办事处", "监督举报制度"⟩
theorem rule_23e49bfa13ee_16 (e : Evidence) :
    review check_23e49bfa13ee_16 e = .missing ↔ gap check_23e49bfa13ee_16 e :=
  gap_iff check_23e49bfa13ee_16 e
example : tests check_23e49bfa13ee_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
