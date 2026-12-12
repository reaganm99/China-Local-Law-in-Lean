import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第三条（节选）　有关机关、团体、组织提出立法项目建议，应当提交《立法项目建议书》，
报告报送要求
-/
def check_e41234da860d_3 : Rule := ⟨"有关机关、团体、组织提出立法项目建议，", none, "", none, .report, "提交", "《立法项目建议书》"⟩
theorem rule_e41234da860d_3 (e : Evidence) :
    review check_e41234da860d_3 e = .missing ↔ gap check_e41234da860d_3 e :=
  gap_iff check_e41234da860d_3 e
example : tests check_e41234da860d_3 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
原文节选
第二十条（节选）　论证、听证的情况应当向常务委员会报告。
报告报送要求
-/
def check_e41234da860d_20 : Rule := ⟨"论证、听证的情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_e41234da860d_20 (e : Evidence) :
    review check_e41234da860d_20 e = .missing ↔ gap check_e41234da860d_20 e :=
  gap_iff check_e41234da860d_20 e
example : tests check_e41234da860d_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《阜阳市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bfbe36f06
原文节选
第十六条（节选）　建设单位负责组织实施排水设施竣工验收，竣工验收应当提前通知排水主管部门参加。
通知告知要求
-/
def check_7cad9ed62e72_16 : Rule := ⟨"建设单位负责组织实施排水设施竣工验收，竣工验收", some "提前", "", none, .notify, "通知", "排水主管部门参加"⟩
theorem rule_7cad9ed62e72_16 (e : Evidence) :
    review check_7cad9ed62e72_16 e = .missing ↔ gap check_7cad9ed62e72_16 e :=
  gap_iff check_7cad9ed62e72_16 e
example : tests check_7cad9ed62e72_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第四十五条（节选）　市、县（市、区）人民政府燃气管理部门应当对燃气经营企业及其从业人员在燃气经营活动中的违法行为建立信用记录。
登记备案要求
-/
def check_20b1da958355_45 : Rule := ⟨"市、县（市、区）人民政府燃气管理部门", none, "对燃气经营企业及其从业人员在燃气经营活动中的违法行为建立信用", none, .register, "记录", ""⟩
theorem rule_20b1da958355_45 (e : Evidence) :
    review check_20b1da958355_45 e = .missing ↔ gap check_20b1da958355_45 e :=
  gap_iff check_20b1da958355_45 e
example : tests check_20b1da958355_45 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
