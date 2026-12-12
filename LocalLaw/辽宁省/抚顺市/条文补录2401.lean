import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第三十三条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_b5313527971d_33 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_b5313527971d_33 (e : Evidence) :
    review check_b5313527971d_33 e = .missing ↔ gap check_b5313527971d_33 e :=
  gap_iff check_b5313527971d_33 e
example : tests check_b5313527971d_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第四十二条（节选）　公布地方性法规的公告应当载明该地方性法规的制定机关、批准机关和通过、批准、施行日期。
登记备案要求
-/
def check_b5313527971d_42 : Rule := ⟨"公布地方性法规的公告", none, "", none, .register, "载明", "该地方性法规的制定机关、批准机关和通过、批准、施行日期"⟩
theorem rule_b5313527971d_42 (e : Evidence) :
    review check_b5313527971d_42 e = .missing ↔ gap check_b5313527971d_42 e :=
  gap_iff check_b5313527971d_42 e
example : tests check_b5313527971d_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第十条（节选）　划定的声环境功能区范围和噪声敏感建筑物集中区域范围应当向社会公布。
公示公开要求
-/
def check_eddb072bf372_10 : Rule := ⟨"划定的声环境功能区范围和噪声敏感建筑物集中区域范围", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_eddb072bf372_10 (e : Evidence) :
    review check_eddb072bf372_10 e = .missing ↔ gap check_eddb072bf372_10 e :=
  gap_iff check_eddb072bf372_10 e
example : tests check_eddb072bf372_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第九条（节选）　建设工程涉及城市公共汽车客运服务设施的，建设单位在组织竣工验收时，应当通知交通运输主管部门参加。
通知告知要求
-/
def check_3b5b6e0a5ba0_9 : Rule := ⟨"建设工程涉及城市公共汽车客运服务设施的，建设单位在组织竣工验收时，", none, "", none, .notify, "通知", "交通运输主管部门参加"⟩
theorem rule_3b5b6e0a5ba0_9 (e : Evidence) :
    review check_3b5b6e0a5ba0_9 e = .missing ↔ gap check_3b5b6e0a5ba0_9 e :=
  gap_iff check_3b5b6e0a5ba0_9 e
example : tests check_3b5b6e0a5ba0_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
