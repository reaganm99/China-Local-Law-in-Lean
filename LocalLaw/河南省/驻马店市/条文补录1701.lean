import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第九条（节选）　市、县（区）人才管理机构应当开展针对中小企业经营管理及生产技术等方面人员的免费培训，
开展活动
-/
def check_d031c4f9c2b2_9 : Rule := ⟨"市、县（区）人才管理机构", .conduct, "针对中小企业经营管理及生产技术等方面人员的免费培训"⟩
theorem rule_d031c4f9c2b2_9 (e : Evidence) :
    review check_d031c4f9c2b2_9 e = .missing ↔ gap check_d031c4f9c2b2_9 e :=
  gap_iff check_d031c4f9c2b2_9 e
example : tests check_d031c4f9c2b2_9 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第十三条（节选）　市、县人民政府应当组织交通运输主管部门和公安机关交通管理等部门，
组织活动
-/
def check_a33f5a33cc2b_13 : Rule := ⟨"市、县人民政府", .organize, "交通运输主管部门和公安机关交通管理等部门"⟩
theorem rule_a33f5a33cc2b_13 (e : Evidence) :
    review check_a33f5a33cc2b_13 e = .missing ↔ gap check_a33f5a33cc2b_13 e :=
  gap_iff check_a33f5a33cc2b_13 e
example : tests check_a33f5a33cc2b_13 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第四十条（节选）　住房城乡建设、自然资源和规划、生态环境、市场监管、交通管理、水务管理等部门应当加强市容环境卫生管理方面许可、管理事项的监督检查，
加强工作
-/
def check_6e0584873b33_40 : Rule := ⟨"住房城乡建设、自然资源和规划、生态环境、市场监管、交通管理、水务管理等部门", .strengthen, "市容环境卫生管理方面许可、管理事项的监督检查"⟩
theorem rule_6e0584873b33_40 (e : Evidence) :
    review check_6e0584873b33_40 e = .missing ↔ gap check_6e0584873b33_40 e :=
  gap_iff check_6e0584873b33_40 e
example : tests check_6e0584873b33_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第四条（节选）　市、县（区）人民政府应当加强对城市绿化工作的领导，
加强工作
-/
def check_7b62e7946981_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对城市绿化工作的领导"⟩
theorem rule_7b62e7946981_4 (e : Evidence) :
    review check_7b62e7946981_4 e = .missing ↔ gap check_7b62e7946981_4 e :=
  gap_iff check_7b62e7946981_4 e
example : tests check_7b62e7946981_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第二十六条（节选）　市、县（区）人民政府应当加强绕城公路建设，
加强工作
-/
def check_814908832c88_26 : Rule := ⟨"市、县（区）人民政府", .strengthen, "绕城公路建设"⟩
theorem rule_814908832c88_26 (e : Evidence) :
    review check_814908832c88_26 e = .missing ↔ gap check_814908832c88_26 e :=
  gap_iff check_814908832c88_26 e
example : tests check_814908832c88_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第六条（节选）　市、县（区）、乡（镇）人民政府应当组织做好辖区内的燃气安全和节约使用的宣传。
组织活动
-/
def check_7a125f218c58_6 : Rule := ⟨"市、县（区）、乡（镇）人民政府", .organize, "做好辖区内的燃气安全和节约使用的宣传"⟩
theorem rule_7a125f218c58_6 (e : Evidence) :
    review check_7a125f218c58_6 e = .missing ↔ gap check_7a125f218c58_6 e :=
  gap_iff check_7a125f218c58_6 e
example : tests check_7a125f218c58_6 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
