import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_125278d274f5_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_125278d274f5_38 (e : Evidence) :
    review check_125278d274f5_38 e = .missing ↔ gap check_125278d274f5_38 e :=
  gap_iff check_125278d274f5_38 e
example : tests check_125278d274f5_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第五十二条（节选）　经过修改的，应当载明修改机关、批准机关，
登记备案要求
-/
def check_125278d274f5_52 : Rule := ⟨"经过修改的，", none, "", none, .register, "载明", "修改机关、批准机关"⟩
theorem rule_125278d274f5_52 (e : Evidence) :
    review check_125278d274f5_52 e = .missing ↔ gap check_125278d274f5_52 e :=
  gap_iff check_125278d274f5_52 e
example : tests check_125278d274f5_52 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第十九条（节选）　公共绿地建设工程、工程建设项目附属绿化工程竣工验收合格后，建设单位应当自竣工验收合格之日起3个月内将绿化工程竣工资料报送城建档案管理部门存档，
登记备案要求
-/
def check_1ee5a8e4eebe_19 : Rule := ⟨"公共绿地建设工程、工程建设项目附属绿化工程竣工验收合格后，建设单位", none, "自竣工验收合格之日起3个月内将绿化工程竣工资料报送城建档案管理部门", none, .register, "存档", ""⟩
theorem rule_1ee5a8e4eebe_19 (e : Evidence) :
    review check_1ee5a8e4eebe_19 e = .missing ↔ gap check_1ee5a8e4eebe_19 e :=
  gap_iff check_1ee5a8e4eebe_19 e
example : tests check_1ee5a8e4eebe_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《遵义市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818186266c7a01862ee6cb092b52
原文节选
第三十三条（节选）　申请砍伐树木，应当提交拟砍伐树木的品种、数量、规格、位置和权属人意见等材料。
报告报送要求
-/
def check_1ee5a8e4eebe_33 : Rule := ⟨"申请砍伐树木，", none, "", none, .report, "提交", "拟砍伐树木的品种、数量、规格、位置和权属人意见等材料"⟩
theorem rule_1ee5a8e4eebe_33 (e : Evidence) :
    review check_1ee5a8e4eebe_33 e = .missing ↔ gap check_1ee5a8e4eebe_33 e :=
  gap_iff check_1ee5a8e4eebe_33 e
example : tests check_1ee5a8e4eebe_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第二十三条（节选）　文物考古发掘活动结束，考古单位应当向海龙屯管理机构提交考古调查、勘探、发掘情况报告书以及出土文物清单和保护建议，
报告报送要求
-/
def check_8fba0bbacc4f_23 : Rule := ⟨"文物考古发掘活动结束，考古单位", none, "向海龙屯管理机构", none, .report, "提交", "考古调查、勘探、发掘情况报告书以及出土文物清单和保护建议"⟩
theorem rule_8fba0bbacc4f_23 (e : Evidence) :
    review check_8fba0bbacc4f_23 e = .missing ↔ gap check_8fba0bbacc4f_23 e :=
  gap_iff check_8fba0bbacc4f_23 e
example : tests check_8fba0bbacc4f_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
