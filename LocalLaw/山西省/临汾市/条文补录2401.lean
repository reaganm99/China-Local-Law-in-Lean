import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第三十七条（节选）　市人民代表大会每年举行会议时，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院应当向会议提出工作报告，
报告报送要求
-/
def check_b6a7b4277352_37 : Rule := ⟨"市人民代表大会每年举行会议时，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院", none, "向会议提出工作", none, .report, "报告", ""⟩
theorem rule_b6a7b4277352_37 (e : Evidence) :
    review check_b6a7b4277352_37 e = .missing ↔ gap check_b6a7b4277352_37 e :=
  gap_iff check_b6a7b4277352_37 e
example : tests check_b6a7b4277352_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第二十条（节选）　准运证应当载明车辆信息、运输建筑垃圾的路线、时间等。
登记备案要求
-/
def check_c74753939a5b_20 : Rule := ⟨"准运证", none, "", none, .register, "载明", "车辆信息、运输建筑垃圾的路线、时间等"⟩
theorem rule_c74753939a5b_20 (e : Evidence) :
    review check_c74753939a5b_20 e = .missing ↔ gap check_c74753939a5b_20 e :=
  gap_iff check_c74753939a5b_20 e
example : tests check_c74753939a5b_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第三十四条（节选）　建筑垃圾消纳场所运营单位、资源化利用特许经营单位达到设计容量的，经营单位应当在停止消纳之日起前三十日向市人民政府城市管理主管部门进行报告，
报告报送要求
-/
def check_c74753939a5b_34 : Rule := ⟨"建筑垃圾消纳场所运营单位、资源化利用特许经营单位达到设计容量的，经营单位", none, "在停止消纳之日起前三十日向市人民政府城市管理主管部门", some "进行", .report, "报告", ""⟩
theorem rule_c74753939a5b_34 (e : Evidence) :
    review check_c74753939a5b_34 e = .missing ↔ gap check_c74753939a5b_34 e :=
  gap_iff check_c74753939a5b_34 e
example : tests check_c74753939a5b_34 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第六条（节选）　考核结果应当向社会公开。
公示公开要求
-/
def check_d442be7e0010_6 : Rule := ⟨"考核结果", none, "向社会", none, .publish, "公开", ""⟩
theorem rule_d442be7e0010_6 (e : Evidence) :
    review check_d442be7e0010_6 e = .missing ↔ gap check_d442be7e0010_6 e :=
  gap_iff check_d442be7e0010_6 e
example : tests check_d442be7e0010_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第十五条（节选）　旅游景区（点）编制和修改的详细规划，应当报送所在地县（市、区）旅游主管部门，
报告报送要求
-/
def check_02a3183be6c9_15 : Rule := ⟨"旅游景区（点）编制和修改的详细规划，", none, "", none, .report, "报送", "所在地县（市、区）旅游主管部门"⟩
theorem rule_02a3183be6c9_15 (e : Evidence) :
    review check_02a3183be6c9_15 e = .missing ↔ gap check_02a3183be6c9_15 e :=
  gap_iff check_02a3183be6c9_15 e
example : tests check_02a3183be6c9_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第四十四条（节选）　市、区域内县级人民政府有关部门应当公开晋西太德塬生态保护工作信息，
公示公开要求
-/
def check_0653bb47e2a6_44 : Rule := ⟨"市、区域内县级人民政府有关部门", none, "", none, .publish, "公开", "晋西太德塬生态保护工作信息"⟩
theorem rule_0653bb47e2a6_44 (e : Evidence) :
    review check_0653bb47e2a6_44 e = .missing ↔ gap check_0653bb47e2a6_44 e :=
  gap_iff check_0653bb47e2a6_44 e
example : tests check_0653bb47e2a6_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
