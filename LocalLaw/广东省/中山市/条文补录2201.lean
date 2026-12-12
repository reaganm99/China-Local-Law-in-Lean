import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《中山市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce72135715db0
原文节选
第三十六条（节选）　具体实施办法由市工业和信息化等主管部门另行制定。
制定编制主体
-/
def check_cc1e4a14e134_36 : Rule := ⟨"具体实施办法", "市工业和信息化等主管部门", .prepare, "制定", false, true⟩
theorem rule_cc1e4a14e134_36 (e : Evidence) :
    review check_cc1e4a14e134_36 e = .missing ↔ gap check_cc1e4a14e134_36 e :=
  gap_iff check_cc1e4a14e134_36 e
example : tests check_cc1e4a14e134_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《中山市前山河流域协同保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429cd144f2c16
原文节选
第五条（节选）　联席会议日常工作由市水行政主管部门负责。
办理管理主体
-/
def check_07cf58786979_5 : Rule := ⟨"联席会议日常工作", "市水行政主管部门", .administer, "负责", false, false⟩
theorem rule_07cf58786979_5 (e : Evidence) :
    review check_07cf58786979_5 e = .missing ↔ gap check_07cf58786979_5 e :=
  gap_iff check_07cf58786979_5 e
example : tests check_07cf58786979_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《中山市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda55862342ef
原文节选
第五条（节选）　日常协调工作由市生态环境主管部门负责。
办理管理主体
-/
def check_aaae104b5097_5 : Rule := ⟨"日常协调工作", "市生态环境主管部门", .administer, "负责", false, false⟩
theorem rule_aaae104b5097_5 (e : Evidence) :
    review check_aaae104b5097_5 e = .missing ↔ gap check_aaae104b5097_5 e :=
  gap_iff check_aaae104b5097_5 e
example : tests check_aaae104b5097_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《中山市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b802c406cfa
原文节选
第十九条（节选）　本市建立固体废物信息管理平台，与国家和省固体废物污染防治信息平台对接，具体建设和运行维护工作由市生态环境主管部门负责。
办理管理主体
-/
def check_1d254aee1dd1_19 : Rule := ⟨"本市建立固体废物信息管理平台，与国家和省固体废物污染防治信息平台对接，具体建设和运行维护工作", "市生态环境主管部门", .administer, "负责", false, false⟩
theorem rule_1d254aee1dd1_19 (e : Evidence) :
    review check_1d254aee1dd1_19 e = .missing ↔ gap check_1d254aee1dd1_19 e :=
  gap_iff check_1d254aee1dd1_19 e
example : tests check_1d254aee1dd1_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《中山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105ca1605c88
原文节选
第十条（节选）　市容和环境卫生责任区跨行政区域的，由市城市管理和综合执法部门确定责任人。
决定审批主体
-/
def check_1efbe0267573_10 : Rule := ⟨"市容和环境卫生责任区跨行政区域的，", "市城市管理和综合执法部门", .decide, "确定责任人", false, false⟩
theorem rule_1efbe0267573_10 (e : Evidence) :
    review check_1efbe0267573_10 e = .missing ↔ gap check_1efbe0267573_10 e :=
  gap_iff check_1efbe0267573_10 e
example : tests check_1efbe0267573_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《中山市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b83bbe26d4f
原文节选
第二十八条（节选）　排水户分类管理办法由市排水主管部门制定。
制定编制主体
-/
def check_90f6773ccffc_28 : Rule := ⟨"排水户分类管理办法", "市排水主管部门", .prepare, "制定", false, false⟩
theorem rule_90f6773ccffc_28 (e : Evidence) :
    review check_90f6773ccffc_28 e = .missing ↔ gap check_90f6773ccffc_28 e :=
  gap_iff check_90f6773ccffc_28 e
example : tests check_90f6773ccffc_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《中山市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b892c716968
原文节选
第二十七条（节选）　经批准的水（环境）功能区划由市生态环境主管部门公布，
公告发布主体
-/
def check_a0789d8a85d8_27 : Rule := ⟨"经批准的水（环境）功能区划", "市生态环境主管部门", .publish, "公布", false, false⟩
theorem rule_a0789d8a85d8_27 (e : Evidence) :
    review check_a0789d8a85d8_27 e = .missing ↔ gap check_a0789d8a85d8_27 e :=
  gap_iff check_a0789d8a85d8_27 e
example : tests check_a0789d8a85d8_27 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
