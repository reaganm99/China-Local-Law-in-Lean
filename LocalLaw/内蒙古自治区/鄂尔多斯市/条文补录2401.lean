import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第四十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_9a8ce6c14dde_42 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_9a8ce6c14dde_42 (e : Evidence) :
    review check_9a8ce6c14dde_42 e = .missing ↔ gap check_9a8ce6c14dde_42 e :=
  gap_iff check_9a8ce6c14dde_42 e
example : tests check_9a8ce6c14dde_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第五十四条（节选）　公布地方性法规的公告应当载明该地方性法规的制定机关、通过时间、批准机关、批准时间和施行日期。
登记备案要求
-/
def check_9a8ce6c14dde_54 : Rule := ⟨"公布地方性法规的公告", none, "", none, .register, "载明", "该地方性法规的制定机关、通过时间、批准机关、批准时间和施行日期"⟩
theorem rule_9a8ce6c14dde_54 (e : Evidence) :
    review check_9a8ce6c14dde_54 e = .missing ↔ gap check_9a8ce6c14dde_54 e :=
  gap_iff check_9a8ce6c14dde_54 e
example : tests check_9a8ce6c14dde_54 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第十三条（节选）　气田化学剂的使用量和成分应当向生态环境主管部门报告。
报告报送要求
-/
def check_f22cbfba19cb_13 : Rule := ⟨"气田化学剂的使用量和成分", none, "向生态环境主管部门", none, .report, "报告", ""⟩
theorem rule_f22cbfba19cb_13 (e : Evidence) :
    review check_f22cbfba19cb_13 e = .missing ↔ gap check_f22cbfba19cb_13 e :=
  gap_iff check_f22cbfba19cb_13 e
example : tests check_f22cbfba19cb_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第十条（节选）　政务服务事项目录清单和办事指南应当通过各级人民政府门户网站、网上政务服务平台和政务服务大厅等渠道及时向社会公布。
公示公开要求
-/
def check_6e673c210492_10 : Rule := ⟨"政务服务事项目录清单和办事指南", none, "通过各级人民政府门户网站、网上政务服务平台和政务服务大厅等渠道及时", some "向社会", .publish, "公布", ""⟩
theorem rule_6e673c210492_10 (e : Evidence) :
    review check_6e673c210492_10 e = .missing ↔ gap check_6e673c210492_10 e :=
  gap_iff check_6e673c210492_10 e
example : tests check_6e673c210492_10 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第二十四条（节选）　政务服务部门应当公开容缺受理的适用事项、缺项材料、办理条件等。
公示公开要求
-/
def check_6e673c210492_24 : Rule := ⟨"政务服务部门", none, "", none, .publish, "公开", "容缺受理的适用事项、缺项材料、办理条件等"⟩
theorem rule_6e673c210492_24 (e : Evidence) :
    review check_6e673c210492_24 e = .missing ↔ gap check_6e673c210492_24 e :=
  gap_iff check_6e673c210492_24 e
example : tests check_6e673c210492_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第二十九条（节选）　收费标准应当在运营方案中载明，
登记备案要求
-/
def check_f34818534d4b_29 : Rule := ⟨"收费标准", none, "在运营方案中", none, .register, "载明", ""⟩
theorem rule_f34818534d4b_29 (e : Evidence) :
    review check_f34818534d4b_29 e = .missing ↔ gap check_f34818534d4b_29 e :=
  gap_iff check_f34818534d4b_29 e
example : tests check_f34818534d4b_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第十三条（节选）　市、旗区人民政府水行政主管部门应当公布集中式饮用水水源名录和重要饮用水水源名录，
公示公开要求
-/
def check_97982fe04933_13 : Rule := ⟨"市、旗区人民政府水行政主管部门", none, "", none, .publish, "公布", "集中式饮用水水源名录和重要饮用水水源名录"⟩
theorem rule_97982fe04933_13 (e : Evidence) :
    review check_97982fe04933_13 e = .missing ↔ gap check_97982fe04933_13 e :=
  gap_iff check_97982fe04933_13 e
example : tests check_97982fe04933_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鄂尔多斯市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a057231cbf7cfb
原文节选
第二十四条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_97982fe04933_24 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_97982fe04933_24 (e : Evidence) :
    review check_97982fe04933_24 e = .missing ↔ gap check_97982fe04933_24 e :=
  gap_iff check_97982fe04933_24 e
example : tests check_97982fe04933_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《鄂尔多斯市黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05723fa9c7d2b
原文节选
第三十三条（节选）　河道管理信息应当向社会公开，
公示公开要求
-/
def check_149fc2916d13_33 : Rule := ⟨"河道管理信息", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_149fc2916d13_33 (e : Evidence) :
    review check_149fc2916d13_33 e = .missing ↔ gap check_149fc2916d13_33 e :=
  gap_iff check_149fc2916d13_33 e
example : tests check_149fc2916d13_33 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
