import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第七条（节选）　市人民政府应当对历史建筑和其他具有保护价值的建筑的保护责任人进行公示。
公示公开要求
-/
def check_c2d1111a3d47_7 : Rule := ⟨"市人民政府", none, "对历史建筑和其他具有保护价值的建筑的保护责任人", some "进行", .publish, "公示", ""⟩
theorem rule_c2d1111a3d47_7 (e : Evidence) :
    review check_c2d1111a3d47_7 e = .missing ↔ gap check_c2d1111a3d47_7 e :=
  gap_iff check_c2d1111a3d47_7 e
example : tests check_c2d1111a3d47_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《钦州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198caea4fd23b18
原文节选
第十三条（节选）　养犬管理服务费的收取和使用情况应当向社会公布。
公示公开要求
-/
def check_ac45902f3a66_13 : Rule := ⟨"养犬管理服务费的收取和使用情况", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_ac45902f3a66_13 (e : Evidence) :
    review check_ac45902f3a66_13 e = .missing ↔ gap check_ac45902f3a66_13 e :=
  gap_iff check_ac45902f3a66_13 e
example : tests check_ac45902f3a66_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第四十六条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_43791976b6d3_46 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_43791976b6d3_46 (e : Evidence) :
    review check_43791976b6d3_46 e = .missing ↔ gap check_43791976b6d3_46 e :=
  gap_iff check_43791976b6d3_46 e
example : tests check_43791976b6d3_46 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第十一条（节选）　保护名录应当载明保护对象的名称、区位、范围、类型等基础信息。
登记备案要求
-/
def check_6f5d7de4f754_11 : Rule := ⟨"保护名录", none, "", none, .register, "载明", "保护对象的名称、区位、范围、类型等基础信息"⟩
theorem rule_6f5d7de4f754_11 (e : Evidence) :
    review check_6f5d7de4f754_11 e = .missing ↔ gap check_6f5d7de4f754_11 e :=
  gap_iff check_6f5d7de4f754_11 e
example : tests check_6f5d7de4f754_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
