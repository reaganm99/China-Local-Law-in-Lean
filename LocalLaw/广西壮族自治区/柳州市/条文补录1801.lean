import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《柳州市公园广场条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181482a3d4d3c94
原文节选
第二十八条（节选）　承担防灾避险功能的公园广场，应当根据灾害类型、承担的主要功能以及相应的规划建设要求，建设应急避护场所和设施，
依明示要求办理
-/
def check_fdcc39418e9d_28 : Rule := ⟨"承担防灾避险功能的公园广场，", .instruction, "根据灾害类型、承担的主要功能以及相应的规划建设要求", "建设应急避护场所和设施"⟩
theorem rule_fdcc39418e9d_28 (e : Evidence) :
    review check_fdcc39418e9d_28 e = .missing ↔ gap check_fdcc39418e9d_28 e :=
  gap_iff check_fdcc39418e9d_28 e
example : tests check_fdcc39418e9d_28 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第十条（节选）　县（区）人民政府应当根据市级充电基础设施建设专项规划，制定本县（区）充电基础设施建设实施方案，
依明示要求办理
-/
def check_3d6189a46710_10 : Rule := ⟨"县（区）人民政府", .instruction, "根据市级充电基础设施建设专项规划", "制定本县（区）充电基础设施建设实施方案"⟩
theorem rule_3d6189a46710_10 (e : Evidence) :
    review check_3d6189a46710_10 e = .missing ↔ gap check_3d6189a46710_10 e :=
  gap_iff check_3d6189a46710_10 e
example : tests check_3d6189a46710_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《柳州市新能源汽车充电基础设施条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a04a3c0d16
原文节选
第二十四条（节选）　市、县（区）人民政府应当根据充电基础设施高质量发展需要，制定具体的支持政策。
根据实际情况办理
-/
def check_3d6189a46710_24 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据充电基础设施高质量发展需要", "制定具体的支持政策"⟩
theorem rule_3d6189a46710_24 (e : Evidence) :
    review check_3d6189a46710_24 e = .missing ↔ gap check_3d6189a46710_24 e :=
  gap_iff check_3d6189a46710_24 e
example : tests check_3d6189a46710_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第五条（节选）　市场监督管理、工业和信息化、农业农村、发展改革、林业和园林、科学技术、文化广电和旅游、财政、人力资源和社会保障、自然资源和规划、卫生健康、生态环境等部门应当按照各自职责，做好柳州螺蛳粉产业发展的相关工作。
依明示要求办理
-/
def check_5515cb2c5de3_5 : Rule := ⟨"市场监督管理、工业和信息化、农业农村、发展改革、林业和园林、科学技术、文化广电和旅游、财政、人力资源和社会保障、自然资源和规划、卫生健康、生态环境等部门", .instruction, "按照各自职责", "做好柳州螺蛳粉产业发展的相关工作"⟩
theorem rule_5515cb2c5de3_5 (e : Evidence) :
    review check_5515cb2c5de3_5 e = .missing ↔ gap check_5515cb2c5de3_5 e :=
  gap_iff check_5515cb2c5de3_5 e
example : tests check_5515cb2c5de3_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第二十条（节选）　市、县（区）人民政府及其相关部门应当根据产业发展需要，推动批发零售交易市场、电子商务和信息平台建设，
根据实际情况办理
-/
def check_5515cb2c5de3_20 : Rule := ⟨"市、县（区）人民政府及其相关部门", .circumstance, "根据产业发展需要", "推动批发零售交易市场、电子商务和信息平台建设"⟩
theorem rule_5515cb2c5de3_20 (e : Evidence) :
    review check_5515cb2c5de3_20 e = .missing ↔ gap check_5515cb2c5de3_20 e :=
  gap_iff check_5515cb2c5de3_20 e
example : tests check_5515cb2c5de3_20 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《柳州市柳州螺蛳粉产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552cdd993669f
原文节选
第三十七条（节选）　市、县（区）人民政府应当根据柳州螺蛳粉产业高质量发展需要，制定具体扶持政策。
根据实际情况办理
-/
def check_5515cb2c5de3_37 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据柳州螺蛳粉产业高质量发展需要", "制定具体扶持政策"⟩
theorem rule_5515cb2c5de3_37 (e : Evidence) :
    review check_5515cb2c5de3_37 e = .missing ↔ gap check_5515cb2c5de3_37 e :=
  gap_iff check_5515cb2c5de3_37 e
example : tests check_5515cb2c5de3_37 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第五条（节选）　市人民政府发展改革、公安、民政、财政、国土资源、环境保护、住房城乡建设、规划、交通运输、水利、农业、林业、旅游、园林、畜牧、文物等有关主管部门及莲花山所在城区人民政府应当按照各自职责，共同做好莲花山保护的相关工作。
依明示要求办理
-/
def check_eea38aadb2d2_5 : Rule := ⟨"市人民政府发展改革、公安、民政、财政、国土资源、环境保护、住房城乡建设、规划、交通运输、水利、农业、林业、旅游、园林、畜牧、文物等有关主管部门及莲花山所在城区人民政府", .instruction, "按照各自职责", "共同做好莲花山保护的相关工作"⟩
theorem rule_eea38aadb2d2_5 (e : Evidence) :
    review check_eea38aadb2d2_5 e = .missing ↔ gap check_eea38aadb2d2_5 e :=
  gap_iff check_eea38aadb2d2_5 e
example : tests check_eea38aadb2d2_5 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《柳州市莲花山保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fad373e91014c
原文节选
第二十一条（节选）　原有的畜禽养殖场、养殖小区应当根据污染防治需要，配套建设粪便、污水处置设施并保障其正常运转。
根据实际情况办理
-/
def check_eea38aadb2d2_21 : Rule := ⟨"原有的畜禽养殖场、养殖小区", .circumstance, "根据污染防治需要", "配套建设粪便、污水处置设施并保障其正常运转"⟩
theorem rule_eea38aadb2d2_21 (e : Evidence) :
    review check_eea38aadb2d2_21 e = .missing ↔ gap check_eea38aadb2d2_21 e :=
  gap_iff check_eea38aadb2d2_21 e
example : tests check_eea38aadb2d2_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
