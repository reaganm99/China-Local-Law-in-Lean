import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第三十二条（节选）　供热设施在保修期内，由建设单位承担维修责任。
办理管理主体
-/
def check_4e48627bf47d_32 : Rule := ⟨"供热设施在保修期内，", "建设单位", .administer, "承担维修责任", false, false⟩
theorem rule_4e48627bf47d_32 (e : Evidence) :
    review check_4e48627bf47d_32 e = .missing ↔ gap check_4e48627bf47d_32 e :=
  gap_iff check_4e48627bf47d_32 e
example : tests check_4e48627bf47d_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第四十四条（节选）　常务委员会工作机构研究拟订的地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_8cc1596624e5_44 : Rule := ⟨"常务委员会工作机构研究拟订的地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_8cc1596624e5_44 (e : Evidence) :
    review check_8cc1596624e5_44 e = .missing ↔ gap check_8cc1596624e5_44 e :=
  gap_iff check_8cc1596624e5_44 e
example : tests check_8cc1596624e5_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第二十六条（节选）　历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落保护规划由市（县）人民政府组织编制。
组织实施主体
-/
def check_3fcc33cad437_26 : Rule := ⟨"历史文化名城、名镇、名村以及历史文化街区、传统风貌区、传统村落保护规划", "市（县）人民政府", .organize, "组织编制", false, false⟩
theorem rule_3fcc33cad437_26 (e : Evidence) :
    review check_3fcc33cad437_26 e = .missing ↔ gap check_3fcc33cad437_26 e :=
  gap_iff check_3fcc33cad437_26 e
example : tests check_3fcc33cad437_26 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《聊城市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017586fa728c4e85
原文节选
第三十一条（节选）　市（县）历史文化名村、传统村落保护规划由市（县）人民政府审批。
决定审批主体
-/
def check_3fcc33cad437_31 : Rule := ⟨"市（县）历史文化名村、传统村落保护规划", "市（县）人民政府", .decide, "审批", false, false⟩
theorem rule_3fcc33cad437_31 (e : Evidence) :
    review check_3fcc33cad437_31 e = .missing ↔ gap check_3fcc33cad437_31 e :=
  gap_iff check_3fcc33cad437_31 e
example : tests check_3fcc33cad437_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《聊城市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f799ac115fe3
原文节选
第八条（节选）　古树后备资源由县（市、区）人民政府林业主管部门组织认定，
组织实施主体
-/
def check_2933b2590f2b_8 : Rule := ⟨"古树后备资源", "县（市、区）人民政府林业主管部门", .organize, "组织认定", false, false⟩
theorem rule_2933b2590f2b_8 (e : Evidence) :
    review check_2933b2590f2b_8 e = .missing ↔ gap check_2933b2590f2b_8 e :=
  gap_iff check_2933b2590f2b_8 e
example : tests check_2933b2590f2b_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第十二条（节选）　市级文物保护单位由市人民政府报省人民政府备案。
办理管理主体
-/
def check_306def16cd77_12 : Rule := ⟨"市级文物保护单位", "市人民政府报省人民政府", .administer, "备案", false, false⟩
theorem rule_306def16cd77_12 (e : Evidence) :
    review check_306def16cd77_12 e = .missing ↔ gap check_306def16cd77_12 e :=
  gap_iff check_306def16cd77_12 e
example : tests check_306def16cd77_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第二十三条（节选）　实施重点保护管理的不可移动文物的调整由市人民政府确定。
决定审批主体
-/
def check_306def16cd77_23 : Rule := ⟨"实施重点保护管理的不可移动文物的调整", "市人民政府", .decide, "确定", false, false⟩
theorem rule_306def16cd77_23 (e : Evidence) :
    review check_306def16cd77_23 e = .missing ↔ gap check_306def16cd77_23 e :=
  gap_iff check_306def16cd77_23 e
example : tests check_306def16cd77_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《聊城市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0a8040dfd6830
原文节选
第七条（节选）　河湖长制的具体规定，由市、县（市、区）人民政府制定。
制定编制主体
-/
def check_c05b328b2e02_7 : Rule := ⟨"河湖长制的具体规定，", "市、县（市、区）人民政府", .prepare, "制定", false, false⟩
theorem rule_c05b328b2e02_7 (e : Evidence) :
    review check_c05b328b2e02_7 e = .missing ↔ gap check_c05b328b2e02_7 e :=
  gap_iff check_c05b328b2e02_7 e
example : tests check_c05b328b2e02_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《聊城市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc867f934c1a
原文节选
第十一条（节选）　建设工程消防设计审查及其结果由行政审批部门负责。
办理管理主体
-/
def check_3c46f8904565_11 : Rule := ⟨"建设工程消防设计审查及其结果", "行政审批部门", .administer, "负责", false, false⟩
theorem rule_3c46f8904565_11 (e : Evidence) :
    review check_3c46f8904565_11 e = .missing ↔ gap check_3c46f8904565_11 e :=
  gap_iff check_3c46f8904565_11 e
example : tests check_3c46f8904565_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
