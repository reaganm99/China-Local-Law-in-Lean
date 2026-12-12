import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第十四条（节选）　道路运输证应当载明车辆业户名称、地址、车辆号牌、经营许可证号、车辆类型和经营范围等信息。
登记备案要求
-/
def check_339beb2e424b_14 : Rule := ⟨"道路运输证", none, "", none, .register, "载明", "车辆业户名称、地址、车辆号牌、经营许可证号、车辆类型和经营范围等信息"⟩
theorem rule_339beb2e424b_14 (e : Evidence) :
    review check_339beb2e424b_14 e = .missing ↔ gap check_339beb2e424b_14 e :=
  gap_iff check_339beb2e424b_14 e
example : tests check_339beb2e424b_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第十九条（节选）　广告内容应当载明企业名称、商品房位置、预售项目名称、预售范围及批准文号；
登记备案要求
-/
def check_988c0010ec3c_19 : Rule := ⟨"广告内容", none, "", none, .register, "载明", "企业名称、商品房位置、预售项目名称、预售范围及批准文号"⟩
theorem rule_988c0010ec3c_19 (e : Evidence) :
    review check_988c0010ec3c_19 e = .missing ↔ gap check_988c0010ec3c_19 e :=
  gap_iff check_988c0010ec3c_19 e
example : tests check_988c0010ec3c_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第三十八条（节选）　非道路移动机械应当在检测合格后进行信息编码登记。
登记备案要求
-/
def check_f9474c35c808_38 : Rule := ⟨"非道路移动机械", none, "在检测合格后进行信息编码", none, .register, "登记", ""⟩
theorem rule_f9474c35c808_38 (e : Evidence) :
    review check_f9474c35c808_38 e = .missing ↔ gap check_f9474c35c808_38 e :=
  gap_iff check_f9474c35c808_38 e
example : tests check_f9474c35c808_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第四十一条（节选）　市、县级人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门，应当依法公开生态环境信息，
公示公开要求
-/
def check_f9474c35c808_41 : Rule := ⟨"市、县级人民政府生态环境主管部门和其他负有生态环境保护监督管理职责的部门，", some "依法", "", none, .publish, "公开", "生态环境信息"⟩
theorem rule_f9474c35c808_41 (e : Evidence) :
    review check_f9474c35c808_41 e = .missing ↔ gap check_f9474c35c808_41 e :=
  gap_iff check_f9474c35c808_41 e
example : tests check_f9474c35c808_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第二十五条（节选）　企业、行业、区域工会应当在工资集体协商开始的五个工作日之前向上一级工会报告，
报告报送要求
-/
def check_eebbfd0624f9_25 : Rule := ⟨"企业、行业、区域工会", none, "在工资集体协商开始的五个工作日之前向上一级工会", none, .report, "报告", ""⟩
theorem rule_eebbfd0624f9_25 (e : Evidence) :
    review check_eebbfd0624f9_25 e = .missing ↔ gap check_eebbfd0624f9_25 e :=
  gap_iff check_eebbfd0624f9_25 e
example : tests check_eebbfd0624f9_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
