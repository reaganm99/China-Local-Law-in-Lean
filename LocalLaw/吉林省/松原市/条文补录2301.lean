import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《松原市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a013adfc95181c
原文节选
第十六条（节选）　公园和广场内属于特种设备的设施，应当依法办理使用登记，设置安全警示标识、标志，配备专业技术人员和操作人员，并定期检查保养，
并列时效核对
-/
def check_eabaa9c45c24_16 : Rule := ⟨"公园和广场内属于特种设备的设施，", "依法办理使用登记，设置安全警示标识、标志，配备专业技术人员和操作人员", .timing "定期", "检查保养"⟩
theorem rule_eabaa9c45c24_16 (e : Evidence) :
    review check_eabaa9c45c24_16 e = .met ↔ fulfilled check_eabaa9c45c24_16 e :=
  met_iff check_eabaa9c45c24_16 e
example : tests check_eabaa9c45c24_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《松原市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b359638b11a3
原文节选
第十四条（节选）　各成员单位包括国家机关、企事业单位和其他组织应当结合本职工作特点和实际制定爱国卫生工作计划，实行目标管理责任制，并建立卫生管理制度，
并列行为核对
-/
def check_a3af22f897c6_14 : Rule := ⟨"各成员单位包括国家机关、企事业单位和其他组织", "结合本职工作特点和实际制定爱国卫生工作计划，实行目标管理责任制", .none, "建立卫生管理制度"⟩
theorem rule_a3af22f897c6_14 (e : Evidence) :
    review check_a3af22f897c6_14 e = .met ↔ fulfilled check_a3af22f897c6_14 e :=
  met_iff check_a3af22f897c6_14 e
example : tests check_a3af22f897c6_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
