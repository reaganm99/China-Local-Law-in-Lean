import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《丽江市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72
原文节选
第四条（节选）　市、县（区）人民政府应当加强对乡村清洁工作的组织领导，
加强工作
-/
def check_7f8750089561_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对乡村清洁工作的组织领导"⟩
theorem rule_7f8750089561_4 (e : Evidence) :
    review check_7f8750089561_4 e = .missing ↔ gap check_7f8750089561_4 e :=
  gap_iff check_7f8750089561_4 e
example : tests check_7f8750089561_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第二十二条（节选）　市、县（区）人民政府及有关部门应当加强农村环境整治和保护，
加强工作
-/
def check_7e89b130f6b0_22 : Rule := ⟨"市、县（区）人民政府及有关部门", .strengthen, "农村环境整治和保护"⟩
theorem rule_7e89b130f6b0_22 (e : Evidence) :
    review check_7e89b130f6b0_22 e = .missing ↔ gap check_7e89b130f6b0_22 e :=
  gap_iff check_7e89b130f6b0_22 e
example : tests check_7e89b130f6b0_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第三十二条（节选）　市、县（区）旅游行政主管部门应当加强旅游市场信用管理工作，
加强工作
-/
def check_d62a4ddcdbe3_32 : Rule := ⟨"市、县（区）旅游行政主管部门", .strengthen, "旅游市场信用管理工作"⟩
theorem rule_d62a4ddcdbe3_32 (e : Evidence) :
    review check_d62a4ddcdbe3_32 e = .missing ↔ gap check_d62a4ddcdbe3_32 e :=
  gap_iff check_d62a4ddcdbe3_32 e
example : tests check_d62a4ddcdbe3_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第十九条（节选）　市、县（区）人民政府市场监管主管部门应当加强漾弓江流域生产、销售和服务业经营者在经营中使用含磷洗涤用品的监督管理；
加强工作
-/
def check_05e1837b6982_19 : Rule := ⟨"市、县（区）人民政府市场监管主管部门", .strengthen, "漾弓江流域生产、销售和服务业经营者在经营中使用含磷洗涤用品的监督管理"⟩
theorem rule_05e1837b6982_19 (e : Evidence) :
    review check_05e1837b6982_19 e = .missing ↔ gap check_05e1837b6982_19 e :=
  gap_iff check_05e1837b6982_19 e
example : tests check_05e1837b6982_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第二十一条（节选）　市、县（区）人民政府农业农村主管部门应当加强漾弓江流域农业面源污染防治。
加强工作
-/
def check_05e1837b6982_21 : Rule := ⟨"市、县（区）人民政府农业农村主管部门", .strengthen, "漾弓江流域农业面源污染防治"⟩
theorem rule_05e1837b6982_21 (e : Evidence) :
    review check_05e1837b6982_21 e = .missing ↔ gap check_05e1837b6982_21 e :=
  gap_iff check_05e1837b6982_21 e
example : tests check_05e1837b6982_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第二十四条（节选）　市、县（区）人民政府及其有关部门应当加强城市节约用水，
加强工作
-/
def check_05e1837b6982_24 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "城市节约用水"⟩
theorem rule_05e1837b6982_24 (e : Evidence) :
    review check_05e1837b6982_24 e = .missing ↔ gap check_05e1837b6982_24 e :=
  gap_iff check_05e1837b6982_24 e
example : tests check_05e1837b6982_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第十条（节选）　市、县（区）人民政府应当加强备用集中式饮用水水源地建设，
加强工作
-/
def check_c3ea6ddcb00c_10 : Rule := ⟨"市、县（区）人民政府", .strengthen, "备用集中式饮用水水源地建设"⟩
theorem rule_c3ea6ddcb00c_10 (e : Evidence) :
    review check_c3ea6ddcb00c_10 e = .missing ↔ gap check_c3ea6ddcb00c_10 e :=
  gap_iff check_c3ea6ddcb00c_10 e
example : tests check_c3ea6ddcb00c_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽江市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176641d07c16d70
原文节选
第十四条（节选）　市、县（区）人民政府应当组织生态环境等有关部门按照法律、法规以及技术规范提出保护区划定方案，
组织活动
-/
def check_c3ea6ddcb00c_14 : Rule := ⟨"市、县（区）人民政府", .organize, "生态环境等有关部门按照法律、法规以及技术规范提出保护区划定方案"⟩
theorem rule_c3ea6ddcb00c_14 (e : Evidence) :
    review check_c3ea6ddcb00c_14 e = .missing ↔ gap check_c3ea6ddcb00c_14 e :=
  gap_iff check_c3ea6ddcb00c_14 e
example : tests check_c3ea6ddcb00c_14 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
