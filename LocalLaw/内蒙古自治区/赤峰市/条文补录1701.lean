import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第六十二条（节选）　市人民代表大会专门委员会、常务委员会工作机构应当加强立法宣传工作，
加强工作
-/
def check_68191288a642_62 : Rule := ⟨"市人民代表大会专门委员会、常务委员会工作机构", .strengthen, "立法宣传工作"⟩
theorem rule_68191288a642_62 (e : Evidence) :
    review check_68191288a642_62 e = .missing ↔ gap check_68191288a642_62 e :=
  gap_iff check_68191288a642_62 e
example : tests check_68191288a642_62 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第四条（节选）　市、旗县区人民政府应当加强对优化营商环境工作的组织领导，
加强工作
-/
def check_f5e52353b555_4 : Rule := ⟨"市、旗县区人民政府", .strengthen, "对优化营商环境工作的组织领导"⟩
theorem rule_f5e52353b555_4 (e : Evidence) :
    review check_f5e52353b555_4 e = .missing ↔ gap check_f5e52353b555_4 e :=
  gap_iff check_f5e52353b555_4 e
example : tests check_f5e52353b555_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cf4ff72365a0
原文节选
第三十二条（节选）　市、旗县区人民政府应当加强数字基础设施建设，
加强工作
-/
def check_f5e52353b555_32 : Rule := ⟨"市、旗县区人民政府", .strengthen, "数字基础设施建设"⟩
theorem rule_f5e52353b555_32 (e : Evidence) :
    review check_f5e52353b555_32 e = .missing ↔ gap check_f5e52353b555_32 e :=
  gap_iff check_f5e52353b555_32 e
example : tests check_f5e52353b555_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第三十条（节选）　市、旗县区人民政府农牧、水行政、应急管理、气象等部门应当加强协调配合，
加强工作
-/
def check_d2e50ce4c58f_30 : Rule := ⟨"市、旗县区人民政府农牧、水行政、应急管理、气象等部门", .strengthen, "协调配合"⟩
theorem rule_d2e50ce4c58f_30 (e : Evidence) :
    review check_d2e50ce4c58f_30 e = .missing ↔ gap check_d2e50ce4c58f_30 e :=
  gap_iff check_d2e50ce4c58f_30 e
example : tests check_d2e50ce4c58f_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市促进小米产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192d58dfa18eb
原文节选
第三十四条（节选）　市、旗县区人民政府应当加强小米质量追溯体系建设，
加强工作
-/
def check_d2e50ce4c58f_34 : Rule := ⟨"市、旗县区人民政府", .strengthen, "小米质量追溯体系建设"⟩
theorem rule_d2e50ce4c58f_34 (e : Evidence) :
    review check_d2e50ce4c58f_34 e = .missing ↔ gap check_d2e50ce4c58f_34 e :=
  gap_iff check_d2e50ce4c58f_34 e
example : tests check_d2e50ce4c58f_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570db7097b79
原文节选
第五条（节选）　市、旗县区人民政府应当加强地下水保护法律法规和节约利用的宣传教育，
加强工作
-/
def check_793c0398bb33_5 : Rule := ⟨"市、旗县区人民政府", .strengthen, "地下水保护法律法规和节约利用的宣传教育"⟩
theorem rule_793c0398bb33_5 (e : Evidence) :
    review check_793c0398bb33_5 e = .missing ↔ gap check_793c0398bb33_5 e :=
  gap_iff check_793c0398bb33_5 e
example : tests check_793c0398bb33_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第五条（节选）　市、旗县区人民政府应当加强对供热工作的领导，
加强工作
-/
def check_8cfeb20a30c7_5 : Rule := ⟨"市、旗县区人民政府", .strengthen, "对供热工作的领导"⟩
theorem rule_8cfeb20a30c7_5 (e : Evidence) :
    review check_8cfeb20a30c7_5 e = .missing ↔ gap check_8cfeb20a30c7_5 e :=
  gap_iff check_8cfeb20a30c7_5 e
example : tests check_8cfeb20a30c7_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第五条（节选）　市、旗县区人民政府有关部门应当加强扬尘污染防治法律法规的宣传教育。
加强工作
-/
def check_ae57c8ed8677_5 : Rule := ⟨"市、旗县区人民政府有关部门", .strengthen, "扬尘污染防治法律法规的宣传教育"⟩
theorem rule_ae57c8ed8677_5 (e : Evidence) :
    review check_ae57c8ed8677_5 e = .missing ↔ gap check_ae57c8ed8677_5 e :=
  gap_iff check_ae57c8ed8677_5 e
example : tests check_ae57c8ed8677_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第四条（节选）　市、旗县区人民政府应当加强对旅游市场管理工作的组织领导，
加强工作
-/
def check_d778c271d5ab_4 : Rule := ⟨"市、旗县区人民政府", .strengthen, "对旅游市场管理工作的组织领导"⟩
theorem rule_d778c271d5ab_4 (e : Evidence) :
    review check_d778c271d5ab_4 e = .missing ↔ gap check_d778c271d5ab_4 e :=
  gap_iff check_d778c271d5ab_4 e
example : tests check_d778c271d5ab_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第七条（节选）　市、旗县区人民政府有关部门应当加强旅游法治宣传教育，
加强工作
-/
def check_d778c271d5ab_7 : Rule := ⟨"市、旗县区人民政府有关部门", .strengthen, "旅游法治宣传教育"⟩
theorem rule_d778c271d5ab_7 (e : Evidence) :
    review check_d778c271d5ab_7 e = .missing ↔ gap check_d778c271d5ab_7 e :=
  gap_iff check_d778c271d5ab_7 e
example : tests check_d778c271d5ab_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018923b498f4324a
原文节选
第七条（节选）　本市行政区域内的国家机关、企事业单位、社会团体应当加强对本单位人员电动车道路交通安全法律、法规和交通、消防安全常识的宣传教育。
加强工作
-/
def check_0519e3739ad1_7 : Rule := ⟨"本市行政区域内的国家机关、企事业单位、社会团体", .strengthen, "对本单位人员电动车道路交通安全法律、法规和交通、消防安全常识的宣传教育"⟩
theorem rule_0519e3739ad1_7 (e : Evidence) :
    review check_0519e3739ad1_7 e = .missing ↔ gap check_0519e3739ad1_7 e :=
  gap_iff check_0519e3739ad1_7 e
example : tests check_0519e3739ad1_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第二十一条（节选）　市、旗县区人民政府应当加强辽代都城州城帝陵遗址文物防盗工作，
加强工作
-/
def check_f4b4f5e90d3d_21 : Rule := ⟨"市、旗县区人民政府", .strengthen, "辽代都城州城帝陵遗址文物防盗工作"⟩
theorem rule_f4b4f5e90d3d_21 (e : Evidence) :
    review check_f4b4f5e90d3d_21 e = .missing ↔ gap check_f4b4f5e90d3d_21 e :=
  gap_iff check_f4b4f5e90d3d_21 e
example : tests check_f4b4f5e90d3d_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文节选
第十一条（节选）　市、旗县区人民政府及其有关部门应当加强祭祀用品市场管理，
加强工作
-/
def check_467676a4929c_11 : Rule := ⟨"市、旗县区人民政府及其有关部门", .strengthen, "祭祀用品市场管理"⟩
theorem rule_467676a4929c_11 (e : Evidence) :
    review check_467676a4929c_11 e = .missing ↔ gap check_467676a4929c_11 e :=
  gap_iff check_467676a4929c_11 e
example : tests check_467676a4929c_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第二十一条（节选）　市、长城所在地旗县区人民政府应当加强长城周边生态环境的保护，
加强工作
-/
def check_f87695877851_21 : Rule := ⟨"市、长城所在地旗县区人民政府", .strengthen, "长城周边生态环境的保护"⟩
theorem rule_f87695877851_21 (e : Evidence) :
    review check_f87695877851_21 e = .missing ↔ gap check_f87695877851_21 e :=
  gap_iff check_f87695877851_21 e
example : tests check_f87695877851_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
