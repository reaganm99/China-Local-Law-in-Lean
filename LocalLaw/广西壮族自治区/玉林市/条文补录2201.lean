import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第二条（节选）　具体范围由市人民政府确定，
决定审批主体
-/
def check_5958eb69a7e1_2 : Rule := ⟨"具体范围", "市人民政府", .decide, "确定", false, false⟩
theorem rule_5958eb69a7e1_2 (e : Evidence) :
    review check_5958eb69a7e1_2 e = .missing ↔ gap check_5958eb69a7e1_2 e :=
  gap_iff check_5958eb69a7e1_2 e
example : tests check_5958eb69a7e1_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《玉林市九洲江流域水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638abaf1f54c78
原文节选
第五十四条（节选）　畜禽养殖专业户的最低养殖规模标准由县人民政府确定。
决定审批主体
-/
def check_5958eb69a7e1_54 : Rule := ⟨"畜禽养殖专业户的最低养殖规模标准", "县人民政府", .decide, "确定", false, false⟩
theorem rule_5958eb69a7e1_54 (e : Evidence) :
    review check_5958eb69a7e1_54 e = .missing ↔ gap check_5958eb69a7e1_54 e :=
  gap_iff check_5958eb69a7e1_54 e
example : tests check_5958eb69a7e1_54 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《玉林市优化营商环境规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2ab1c3f4e81
原文节选
第十七条（节选）　市、县（市、区）人民政府建立优化营商环境投诉问题清单制度，实行动态调整，由优化营商环境工作主管部门负责督促办理。
办理管理主体
-/
def check_5098b20a3cfb_17 : Rule := ⟨"市、县（市、区）人民政府建立优化营商环境投诉问题清单制度，实行动态调整，", "优化营商环境工作主管部门", .administer, "负责督促办理", false, false⟩
theorem rule_5098b20a3cfb_17 (e : Evidence) :
    review check_5098b20a3cfb_17 e = .missing ↔ gap check_5098b20a3cfb_17 e :=
  gap_iff check_5098b20a3cfb_17 e
example : tests check_5098b20a3cfb_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《玉林市南流江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
原文节选
第二条（节选）　具体范围由市人民政府确定，
决定审批主体
-/
def check_1a77aa2fed82_2 : Rule := ⟨"具体范围", "市人民政府", .decide, "确定", false, false⟩
theorem rule_1a77aa2fed82_2 (e : Evidence) :
    review check_1a77aa2fed82_2 e = .missing ↔ gap check_1a77aa2fed82_2 e :=
  gap_iff check_1a77aa2fed82_2 e
example : tests check_1a77aa2fed82_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第十三条（节选）　责任范围跨区域的，由上一级人民政府确定。
决定审批主体
-/
def check_cd9587d1fa35_13 : Rule := ⟨"责任范围跨区域的，", "上一级人民政府", .decide, "确定", false, false⟩
theorem rule_cd9587d1fa35_13 (e : Evidence) :
    review check_cd9587d1fa35_13 e = .missing ↔ gap check_cd9587d1fa35_13 e :=
  gap_iff check_cd9587d1fa35_13 e
example : tests check_cd9587d1fa35_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第十四条（节选）　责任人不明确的，由市、县（市、区）人民政府确定责任人。
决定审批主体
-/
def check_cd9587d1fa35_14 : Rule := ⟨"责任人不明确的，", "市、县（市、区）人民政府", .decide, "确定责任人", false, false⟩
theorem rule_cd9587d1fa35_14 (e : Evidence) :
    review check_cd9587d1fa35_14 e = .missing ↔ gap check_cd9587d1fa35_14 e :=
  gap_iff check_cd9587d1fa35_14 e
example : tests check_cd9587d1fa35_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第十九条（节选）　市人民政府提出的法规案，由市人民政府确定有关部门起草。
决定审批主体
-/
def check_ff8c0b74d175_19 : Rule := ⟨"市人民政府提出的法规案，", "市人民政府", .decide, "确定有关部门起草", false, false⟩
theorem rule_ff8c0b74d175_19 (e : Evidence) :
    review check_ff8c0b74d175_19 e = .missing ↔ gap check_ff8c0b74d175_19 e :=
  gap_iff check_ff8c0b74d175_19 e
example : tests check_ff8c0b74d175_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第三十条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会审议，
决定审批主体
-/
def check_ff8c0b74d175_30 : Rule := ⟨"列入市人民代表大会会议议程的法规案，", "有关的专门委员会", .decide, "审议", false, false⟩
theorem rule_ff8c0b74d175_30 (e : Evidence) :
    review check_ff8c0b74d175_30 e = .missing ↔ gap check_ff8c0b74d175_30 e :=
  gap_iff check_ff8c0b74d175_30 e
example : tests check_ff8c0b74d175_30 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第五十八条（节选）　公布法规、报送法规备案材料的具体工作由常务委员会法制工作机构负责。
办理管理主体
-/
def check_ff8c0b74d175_58 : Rule := ⟨"公布法规、报送法规备案材料的具体工作", "常务委员会法制工作机构", .administer, "负责", false, false⟩
theorem rule_ff8c0b74d175_58 (e : Evidence) :
    review check_ff8c0b74d175_58 e = .missing ↔ gap check_ff8c0b74d175_58 e :=
  gap_iff check_ff8c0b74d175_58 e
example : tests check_ff8c0b74d175_58 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
