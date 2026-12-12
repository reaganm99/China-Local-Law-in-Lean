import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第四十条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_c00845561029_40 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_c00845561029_40 (e : Evidence) :
    review check_c00845561029_40 e = .missing ↔ gap check_c00845561029_40 e :=
  gap_iff check_c00845561029_40 e
example : tests check_c00845561029_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第十七条（节选）　出租公有非住宅房屋，出租人应当依法向市、县（市）、上街区房产管理部门登记备案。
登记备案要求
-/
def check_412aa4014a8c_17 : Rule := ⟨"出租公有非住宅房屋，出租人", some "依法", "向市、县（市）、上街区房产管理部门", none, .register, "登记", "备案"⟩
theorem rule_412aa4014a8c_17 (e : Evidence) :
    review check_412aa4014a8c_17 e = .missing ↔ gap check_412aa4014a8c_17 e :=
  gap_iff check_412aa4014a8c_17 e
example : tests check_412aa4014a8c_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《郑州市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed8b0dadb503c
原文节选
第十三条（节选）　养犬人每年应当按照市城市市容环境卫生行政主管部门的公告，
公示公开要求
-/
def check_09c82f26625d_13 : Rule := ⟨"养犬人每年", none, "按照市城市市容环境卫生行政主管部门的", none, .publish, "公告", ""⟩
theorem rule_09c82f26625d_13 (e : Evidence) :
    review check_09c82f26625d_13 e = .missing ↔ gap check_09c82f26625d_13 e :=
  gap_iff check_09c82f26625d_13 e
example : tests check_09c82f26625d_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第十一条（节选）　预售商品房应当向市、县（市）、上街区房地产市场行政主管部门办理预售登记。
登记备案要求
-/
def check_1f60d6f30c91_11 : Rule := ⟨"预售商品房", none, "向市、县（市）、上街区房地产市场行政主管部门办理预售", none, .register, "登记", ""⟩
theorem rule_1f60d6f30c91_11 (e : Evidence) :
    review check_1f60d6f30c91_11 e = .missing ↔ gap check_1f60d6f30c91_11 e :=
  gap_iff check_1f60d6f30c91_11 e
example : tests check_1f60d6f30c91_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《郑州市城市房地产市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d8b470c45
原文节选
第三十六条（节选）　房地产拍卖前，拍卖人应当公告拍卖地点、时间、规则。
公示公开要求
-/
def check_1f60d6f30c91_36 : Rule := ⟨"房地产拍卖前，拍卖人", none, "", none, .publish, "公告", "拍卖地点、时间、规则"⟩
theorem rule_1f60d6f30c91_36 (e : Evidence) :
    review check_1f60d6f30c91_36 e = .missing ↔ gap check_1f60d6f30c91_36 e :=
  gap_iff check_1f60d6f30c91_36 e
example : tests check_1f60d6f30c91_36 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第二十二条（节选）　实施主体应当将实施方案报县（市）、区人民政府审定、公示，
公示公开要求
-/
def check_acfc08276f16_22 : Rule := ⟨"实施主体", none, "将实施方案报县（市）、区人民政府审定、", none, .publish, "公示", ""⟩
theorem rule_acfc08276f16_22 (e : Evidence) :
    review check_acfc08276f16_22 e = .missing ↔ gap check_acfc08276f16_22 e :=
  gap_iff check_acfc08276f16_22 e
example : tests check_acfc08276f16_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第五条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_9879d3c21ec6_5 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_9879d3c21ec6_5 (e : Evidence) :
    review check_9879d3c21ec6_5 e = .missing ↔ gap check_9879d3c21ec6_5 e :=
  gap_iff check_9879d3c21ec6_5 e
example : tests check_9879d3c21ec6_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第十五条（节选）　机动车辆大修、总成修理、二级维护以及维修预算费用达一千元以上的维修业务，承修方应当告知托修方并与之签订书面合同。
通知告知要求
-/
def check_cb80a7714523_15 : Rule := ⟨"机动车辆大修、总成修理、二级维护以及维修预算费用达一千元以上的维修业务，承修方", none, "", none, .notify, "告知", "托修方并与之签订书面合同"⟩
theorem rule_cb80a7714523_15 (e : Evidence) :
    review check_cb80a7714523_15 e = .missing ↔ gap check_cb80a7714523_15 e :=
  gap_iff check_cb80a7714523_15 e
example : tests check_cb80a7714523_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第二十四条（节选）　收费标准应当向社会公示。
公示公开要求
-/
def check_1fed1a9eb02e_24 : Rule := ⟨"收费标准", none, "向社会", none, .publish, "公示", ""⟩
theorem rule_1fed1a9eb02e_24 (e : Evidence) :
    review check_1fed1a9eb02e_24 e = .missing ↔ gap check_1fed1a9eb02e_24 e :=
  gap_iff check_1fed1a9eb02e_24 e
example : tests check_1fed1a9eb02e_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
