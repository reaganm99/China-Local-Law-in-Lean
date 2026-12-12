import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《汕头市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca
原文节选
第四条（节选）　法律、法规规定须向市人大常委会备案的事项，市人民政府应当依法报市人大常委会备案。
登记备案要求
-/
def check_a3f05af6d4be_4 : Rule := ⟨"法律、法规规定须向市人大常委会备案的事项，市人民政府", some "依法", "报市人大常委会", none, .register, "备案", ""⟩
theorem rule_a3f05af6d4be_4 (e : Evidence) :
    review check_a3f05af6d4be_4 e = .missing ↔ gap check_a3f05af6d4be_4 e :=
  gap_iff check_a3f05af6d4be_4 e
example : tests check_a3f05af6d4be_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《汕头市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6eb23911718a
原文节选
第三十九条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当按照规定时间向常务委员会提交研究处理情况报告。
报告报送要求
-/
def check_bc010170df86_39 : Rule := ⟨"专题询问中提出的意见交由有关机关研究处理，有关机关", none, "按照规定时间向常务委员会提交研究处理情况", none, .report, "报告", ""⟩
theorem rule_bc010170df86_39 (e : Evidence) :
    review check_bc010170df86_39 e = .missing ↔ gap check_bc010170df86_39 e :=
  gap_iff check_bc010170df86_39 e
example : tests check_bc010170df86_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第三十三条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_93fd6904b1ab_33 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_93fd6904b1ab_33 (e : Evidence) :
    review check_93fd6904b1ab_33 e = .missing ↔ gap check_93fd6904b1ab_33 e :=
  gap_iff check_93fd6904b1ab_33 e
example : tests check_93fd6904b1ab_33 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
原文节选
第六十四条（节选）　评估情况应当向常务委员会报告。
报告报送要求
-/
def check_93fd6904b1ab_64 : Rule := ⟨"评估情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_93fd6904b1ab_64 (e : Evidence) :
    review check_93fd6904b1ab_64 e = .missing ↔ gap check_93fd6904b1ab_64 e :=
  gap_iff check_93fd6904b1ab_64 e
example : tests check_93fd6904b1ab_64 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《汕头市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d471e71384
原文节选
第十七条（节选）　本市颁布的法规在施行一年后的三个月内，市、区（县）人民政府应当向本级人民代表大会常务委员会报告法规的实施情况。
报告报送要求
-/
def check_b08768e9fe3f_17 : Rule := ⟨"本市颁布的法规在施行一年后的三个月内，市、区（县）人民政府", none, "向本级人民代表大会常务委员会", none, .report, "报告", "法规的实施情况"⟩
theorem rule_b08768e9fe3f_17 (e : Evidence) :
    review check_b08768e9fe3f_17 e = .missing ↔ gap check_b08768e9fe3f_17 e :=
  gap_iff check_b08768e9fe3f_17 e
example : tests check_b08768e9fe3f_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《汕头市青年志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2cd0d21c4
原文节选
第二十条（节选）　青年志愿服务组织应当对有关单位、个人提出的志愿服务申请及时予以答复，
通知告知要求
-/
def check_5c67d4ab7ea2_20 : Rule := ⟨"青年志愿服务组织", none, "对有关单位、个人提出的志愿服务申请及时", some "予以", .notify, "答复", ""⟩
theorem rule_5c67d4ab7ea2_20 (e : Evidence) :
    review check_5c67d4ab7ea2_20 e = .missing ↔ gap check_5c67d4ab7ea2_20 e :=
  gap_iff check_5c67d4ab7ea2_20 e
example : tests check_5c67d4ab7ea2_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
