import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《巴中市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04781b00a3735
原文节选
第三十五条（节选）　县级人民政府相关主管部门、乡镇人民政府（街道办事处）应当公布举报方式，
公示公开要求
-/
def check_d3b3ec594ca7_35 : Rule := ⟨"县级人民政府相关主管部门、乡镇人民政府（街道办事处）", none, "", none, .publish, "公布", "举报方式"⟩
theorem rule_d3b3ec594ca7_35 (e : Evidence) :
    review check_d3b3ec594ca7_35 e = .missing ↔ gap check_d3b3ec594ca7_35 e :=
  gap_iff check_d3b3ec594ca7_35 e
example : tests check_d3b3ec594ca7_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第三十七条（节选）　地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位应当向有关的专门委员会、常务委员会工作机构报送法规草案文本及相关资料。
报告报送要求
-/
def check_a86a5b2b49ea_37 : Rule := ⟨"地方性法规案在报请主任会议决定列入常务委员会会议议程一个月前，起草单位", none, "向有关的专门委员会、常务委员会工作机构", none, .report, "报送", "法规草案文本及相关资料"⟩
theorem rule_a86a5b2b49ea_37 (e : Evidence) :
    review check_a86a5b2b49ea_37 e = .missing ↔ gap check_a86a5b2b49ea_37 e :=
  gap_iff check_a86a5b2b49ea_37 e
example : tests check_a86a5b2b49ea_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第四十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_a86a5b2b49ea_48 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_a86a5b2b49ea_48 (e : Evidence) :
    review check_a86a5b2b49ea_48 e = .missing ↔ gap check_a86a5b2b49ea_48 e :=
  gap_iff check_a86a5b2b49ea_48 e
example : tests check_a86a5b2b49ea_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《巴中市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477fdc287797
原文节选
第四十一条（节选）　市、县级人民政府污水处理主管部门、生态环境主管部门以及其他负有污水处理监督管理职责的部门应当将城乡污水处理监督检查情况向社会公开。
公示公开要求
-/
def check_fde7b61664bb_41 : Rule := ⟨"市、县级人民政府污水处理主管部门、生态环境主管部门以及其他负有污水处理监督管理职责的部门", none, "将城乡污水处理监督检查情况", some "向社会", .publish, "公开", ""⟩
theorem rule_fde7b61664bb_41 (e : Evidence) :
    review check_fde7b61664bb_41 e = .missing ↔ gap check_fde7b61664bb_41 e :=
  gap_iff check_fde7b61664bb_41 e
example : tests check_fde7b61664bb_41 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

/- 《巴中市石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5e79aa4e0f
原文节选
第十三条（节选）　保护范围、建设控制地带和环境协调区的划分与管理、主要保护措施、利用功能等规定内容，应当在石窟保护规划中予以载明。
登记备案要求
-/
def check_8a715ae5fc2c_13 : Rule := ⟨"保护范围、建设控制地带和环境协调区的划分与管理、主要保护措施、利用功能等规定内容，", none, "在石窟保护规划中", some "予以", .register, "载明", ""⟩
theorem rule_8a715ae5fc2c_13 (e : Evidence) :
    review check_8a715ae5fc2c_13 e = .missing ↔ gap check_8a715ae5fc2c_13 e :=
  gap_iff check_8a715ae5fc2c_13 e
example : tests check_8a715ae5fc2c_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
