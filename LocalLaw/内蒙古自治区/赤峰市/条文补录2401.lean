import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第十条（节选）　立法规划和立法计划及其在执行过程中的调整情况，应当报自治区人民代表大会常务委员会备案。
登记备案要求
-/
def check_68191288a642_10 : Rule := ⟨"立法规划和立法计划及其在执行过程中的调整情况，", none, "报自治区人民代表大会常务委员会", none, .register, "备案", ""⟩
theorem rule_68191288a642_10 (e : Evidence) :
    review check_68191288a642_10 e = .missing ↔ gap check_68191288a642_10 e :=
  gap_iff check_68191288a642_10 e
example : tests check_68191288a642_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第三十二条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_68191288a642_32 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_68191288a642_32 (e : Evidence) :
    review check_68191288a642_32 e = .missing ↔ gap check_68191288a642_32 e :=
  gap_iff check_68191288a642_32 e
example : tests check_68191288a642_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第四十三条（节选）　公布地方性法规的公告应当载明该法规的制定机关、批准机关，
登记备案要求
-/
def check_68191288a642_43 : Rule := ⟨"公布地方性法规的公告", none, "", none, .register, "载明", "该法规的制定机关、批准机关"⟩
theorem rule_68191288a642_43 (e : Evidence) :
    review check_68191288a642_43 e = .missing ↔ gap check_68191288a642_43 e :=
  gap_iff check_68191288a642_43 e
example : tests check_68191288a642_43 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第十二条（节选）　景区应当公布景区主管部门核定的最大承载量，
公示公开要求
-/
def check_d778c271d5ab_12 : Rule := ⟨"景区", none, "", none, .publish, "公布", "景区主管部门核定的最大承载量"⟩
theorem rule_d778c271d5ab_12 (e : Evidence) :
    review check_d778c271d5ab_12 e = .missing ↔ gap check_d778c271d5ab_12 e :=
  gap_iff check_d778c271d5ab_12 e
example : tests check_d778c271d5ab_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
