import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《长治市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019cbbe40abc1c49
原文节选
第八条（节选）　市、县（区）人民政府和有关部门对在养老服务工作中取得显著成绩的组织、家庭和个人，按照国家和省有关规定给予表彰或者奖励。
两类引用要求核对
-/
def check_2a31c16b0e0b_8 : Rule :=
  ⟨"市、县（区）人民政府和有关部门对在养老服务工作中取得显著成绩的组织、家庭和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰或者奖励"⟩
theorem rule_2a31c16b0e0b_8 (e : Evidence) :
    review check_2a31c16b0e0b_8 e = .conforms ↔ aligned check_2a31c16b0e0b_8 e :=
  aligned_iff check_2a31c16b0e0b_8 e
example : tests check_2a31c16b0e0b_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第三条（节选）　其他类型的电动车依照有关法律、法规的规定进行管理。
两类引用要求核对
-/
def check_f3ddab4cf500_3 : Rule :=
  ⟨"其他类型的电动车", "依照有关法律、法规的规定", .laws, (some .regulations), "进行管理"⟩
theorem rule_f3ddab4cf500_3 (e : Evidence) :
    review check_f3ddab4cf500_3 e = .conforms ↔ aligned check_f3ddab4cf500_3 e :=
  aligned_iff check_f3ddab4cf500_3 e
example : tests check_f3ddab4cf500_3 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第十二条（节选）　电动车生产者应当按照国家有关规定，并严格按照国家标准组织生产。
单类引用要求核对
-/
def check_f3ddab4cf500_12 : Rule :=
  ⟨"电动车生产者应当", "按照国家有关规定", .national, none, "并严格按照国家标准组织生产"⟩
theorem rule_f3ddab4cf500_12 (e : Evidence) :
    review check_f3ddab4cf500_12 e = .conforms ↔ aligned check_f3ddab4cf500_12 e :=
  aligned_iff check_f3ddab4cf500_12 e
example : tests check_f3ddab4cf500_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长治市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345d1359a1752
原文节选
第一条（节选）　为了保护国家、集体财产和公民人身财产安全，防止环境污染，维护社会公共秩序，根据有关法律、行政法规的规定，结合本市实际，制定本规定。
两类引用要求核对
-/
def check_59d2ef7b74be_1 : Rule :=
  ⟨"为了保护国家、集体财产和公民人身财产安全，防止环境污染，维护社会公共秩序，", "根据有关法律、行政法规的规定", .laws, (some .administrative), "结合本市实际，制定本规定"⟩
theorem rule_59d2ef7b74be_1 (e : Evidence) :
    review check_59d2ef7b74be_1 e = .conforms ↔ aligned check_59d2ef7b74be_1 e :=
  aligned_iff check_59d2ef7b74be_1 e
example : tests check_59d2ef7b74be_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第三十三条（节选）　见义勇为人员因见义勇为获得的奖金、抚恤金、补助金、慰问金和奖品，按照国家规定享受税收优惠；
单类引用要求核对
-/
def check_510a1c28f8af_33 : Rule :=
  ⟨"见义勇为人员因见义勇为获得的奖金、抚恤金、补助金、慰问金和奖品，", "按照国家规定", .national, none, "享受税收优惠"⟩
theorem rule_510a1c28f8af_33 (e : Evidence) :
    review check_510a1c28f8af_33 e = .conforms ↔ aligned check_510a1c28f8af_33 e :=
  aligned_iff check_510a1c28f8af_33 e
example : tests check_510a1c28f8af_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
