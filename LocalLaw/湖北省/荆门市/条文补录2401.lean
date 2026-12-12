import LocalLaw.Communications

/- 按原文保留义务词前文、另列修饰语、动作前后内容、所涉程序和动作词。
结合全文确定责任主体、对象、收件人、条件、例外和核对时点。各项动作按原词核实，不可任意替换。
明列的时效、形式、依据或公开范围另核，其余修饰语在整句中核实。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Communications

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第五条（节选）　补充和修改情况应当向市人民代表大会报告。
报告报送要求
-/
def check_fcaf3647d60e_5 : Rule := ⟨"补充和修改情况", none, "向市人民代表大会", none, .report, "报告", ""⟩
theorem rule_fcaf3647d60e_5 (e : Evidence) :
    review check_fcaf3647d60e_5 e = .missing ↔ gap check_fcaf3647d60e_5 e :=
  gap_iff check_fcaf3647d60e_5 e
example : tests check_fcaf3647d60e_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第三十八条（节选）　论证情况应当向常务委员会报告。
报告报送要求
-/
def check_fcaf3647d60e_38 : Rule := ⟨"论证情况", none, "向常务委员会", none, .report, "报告", ""⟩
theorem rule_fcaf3647d60e_38 (e : Evidence) :
    review check_fcaf3647d60e_38 e = .missing ↔ gap check_fcaf3647d60e_38 e :=
  gap_iff check_fcaf3647d60e_38 e
example : tests check_fcaf3647d60e_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《荆门市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
原文节选
第二条（节选）　实行城市化管理的区域，城市人民政府应当向社会公布。
公示公开要求
-/
def check_0369012b6af4_2 : Rule := ⟨"实行城市化管理的区域，城市人民政府", none, "向社会", none, .publish, "公布", ""⟩
theorem rule_0369012b6af4_2 (e : Evidence) :
    review check_0369012b6af4_2 e = .missing ↔ gap check_0369012b6af4_2 e :=
  gap_iff check_0369012b6af4_2 e
example : tests check_0369012b6af4_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《荆门市屈家岭遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018497f2b15027cd
原文节选
第十三条（节选）　屈家岭遗址保护管理机构应当对保护对象进行调查登记，
登记备案要求
-/
def check_7f8ef39a9961_13 : Rule := ⟨"屈家岭遗址保护管理机构", none, "对保护对象进行调查", none, .register, "登记", ""⟩
theorem rule_7f8ef39a9961_13 (e : Evidence) :
    review check_7f8ef39a9961_13 e = .missing ↔ gap check_7f8ef39a9961_13 e :=
  gap_iff check_7f8ef39a9961_13 e
example : tests check_7f8ef39a9961_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《荆门市民用建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
原文节选
第二十一条（节选）　房地产开发企业交付已经统一进行装饰装修的商品住宅，应当向买受人提供装饰装修工程竣工图、室内环境质量检测报告，
报告报送要求
-/
def check_b688ea95188a_21 : Rule := ⟨"房地产开发企业交付已经统一进行装饰装修的商品住宅，", none, "向买受人提供装饰装修工程竣工图、室内环境质量检测", none, .report, "报告", ""⟩
theorem rule_b688ea95188a_21 (e : Evidence) :
    review check_b688ea95188a_21 e = .missing ↔ gap check_b688ea95188a_21 e :=
  gap_iff check_b688ea95188a_21 e
example : tests check_b688ea95188a_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .met, .outside, .pending] := by rfl

/- 《荆门市苏家垄遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb305019e06d95e873d83
原文节选
第八条（节选）　苏家垄遗址管理机构应当对保护对象进行调查登记，
登记备案要求
-/
def check_4fc121543f21_8 : Rule := ⟨"苏家垄遗址管理机构", none, "对保护对象进行调查", none, .register, "登记", ""⟩
theorem rule_4fc121543f21_8 (e : Evidence) :
    review check_4fc121543f21_8 e = .missing ↔ gap check_4fc121543f21_8 e :=
  gap_iff check_4fc121543f21_8 e
example : tests check_4fc121543f21_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .pending, .met, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
