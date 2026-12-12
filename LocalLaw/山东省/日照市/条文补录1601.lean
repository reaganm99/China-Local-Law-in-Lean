import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第六条（节选）　市、县（区）人民政府应当将热线工作所需经费列入本级财政预算。
纳入或列入事项
-/
def check_7cec47f9997d_6 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）人民政府", "热线工作所需经费"⟩
theorem rule_7cec47f9997d_6 (e : Evidence) :
    review check_7cec47f9997d_6 e = .missing ↔ gap check_7cec47f9997d_6 e :=
  gap_iff check_7cec47f9997d_6 e
example : tests check_7cec47f9997d_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第二十条（节选）　热线实行二十四小时（含节假日）全时段人工服务，承办单位应当建立健全值班值守制度。
建立与健全事项
-/
def check_7cec47f9997d_20 : Rule := ⟨.both, "热线实行二十四小时（含节假日）全时段人工服务，承办单位", "值班值守制度"⟩
theorem rule_7cec47f9997d_20 (e : Evidence) :
    review check_7cec47f9997d_20 e = .missing ↔ gap check_7cec47f9997d_20 e :=
  gap_iff check_7cec47f9997d_20 e
example : tests check_7cec47f9997d_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第四十条（节选）　市、县（区）人民政府应当完善自驾旅游服务保障体系，
健全或完善事项
-/
def check_6d8022041311_40 : Rule := ⟨.improve, "市、县（区）人民政府", "自驾旅游服务保障体系"⟩
theorem rule_6d8022041311_40 (e : Evidence) :
    review check_6d8022041311_40 e = .missing ↔ gap check_6d8022041311_40 e :=
  gap_iff check_6d8022041311_40 e
example : tests check_6d8022041311_40 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《日照市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e074a65687e05
原文节选
第四十六条（节选）　市、县（区）人民政府应当建立旅游投诉统一受理机制、快速处理机制和法律服务保障机制，
建立或设立事项
-/
def check_6d8022041311_46 : Rule := ⟨.establish, "市、县（区）人民政府", "旅游投诉统一受理机制、快速处理机制和法律服务保障机制"⟩
theorem rule_6d8022041311_46 (e : Evidence) :
    review check_6d8022041311_46 e = .missing ↔ gap check_6d8022041311_46 e :=
  gap_iff check_6d8022041311_46 e
example : tests check_6d8022041311_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
原文节选
第四条（节选）　市、县（区）人民政府应当将全民健身事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_786d8fad970a_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "全民健身事业"⟩
theorem rule_786d8fad970a_4 (e : Evidence) :
    review check_786d8fad970a_4 e = .missing ↔ gap check_786d8fad970a_4 e :=
  gap_iff check_786d8fad970a_4 e
example : tests check_786d8fad970a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第十八条（节选）　市、县（区）人民政府应当制定本行政区域锅炉、窑炉整治计划，
制定文件
-/
def check_0246cfbb068a_18 : Rule := ⟨.formulate, "市、县（区）人民政府", "本行政区域锅炉、窑炉整治计划"⟩
theorem rule_0246cfbb068a_18 (e : Evidence) :
    review check_0246cfbb068a_18 e = .missing ↔ gap check_0246cfbb068a_18 e :=
  gap_iff check_0246cfbb068a_18 e
example : tests check_0246cfbb068a_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第十九条（节选）　市、县（区）人民政府应当制定实施产业结构调整规划，
制定文件
-/
def check_0246cfbb068a_19 : Rule := ⟨.formulate, "市、县（区）人民政府", "实施产业结构调整规划"⟩
theorem rule_0246cfbb068a_19 (e : Evidence) :
    review check_0246cfbb068a_19 e = .missing ↔ gap check_0246cfbb068a_19 e :=
  gap_iff check_0246cfbb068a_19 e
example : tests check_0246cfbb068a_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第四十二条（节选）　达不到改造、提升要求的，应当制定搬迁计划，
制定文件
-/
def check_0246cfbb068a_42 : Rule := ⟨.formulate, "达不到改造、提升要求的，", "搬迁计划"⟩
theorem rule_0246cfbb068a_42 (e : Evidence) :
    review check_0246cfbb068a_42 e = .missing ↔ gap check_0246cfbb068a_42 e :=
  gap_iff check_0246cfbb068a_42 e
example : tests check_0246cfbb068a_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第五条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_bae0ef3174bd_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_bae0ef3174bd_5 (e : Evidence) :
    review check_bae0ef3174bd_5 e = .missing ↔ gap check_bae0ef3174bd_5 e :=
  gap_iff check_bae0ef3174bd_5 e
example : tests check_bae0ef3174bd_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第十六条（节选）　市、县（区）精神文明建设工作机构应当将文明行为促进工作纳入文明城市（县、区）动态管理考核和文明单位评选内容，
纳入或列入事项
-/
def check_bae0ef3174bd_16 : Rule := ⟨.includeIn "文明城市（县、区）动态管理考核和文明单位评选内容", "市、县（区）精神文明建设工作机构", "文明行为促进工作"⟩
theorem rule_bae0ef3174bd_16 (e : Evidence) :
    review check_bae0ef3174bd_16 e = .missing ↔ gap check_bae0ef3174bd_16 e :=
  gap_iff check_bae0ef3174bd_16 e
example : tests check_bae0ef3174bd_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801686000e86b12fc
原文节选
第十九条（节选）　公安、卫生健康、文化旅游、住房城乡建设、综合行政执法等有关部门应当建立健全联合执法机制，
建立与健全事项
-/
def check_bae0ef3174bd_19 : Rule := ⟨.both, "公安、卫生健康、文化旅游、住房城乡建设、综合行政执法等有关部门", "联合执法机制"⟩
theorem rule_bae0ef3174bd_19 (e : Evidence) :
    review check_bae0ef3174bd_19 e = .missing ↔ gap check_bae0ef3174bd_19 e :=
  gap_iff check_bae0ef3174bd_19 e
example : tests check_bae0ef3174bd_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第七条（节选）　市、县（区）人民政府应当建立文物保护专家咨询机制，
建立或设立事项
-/
def check_02008b6a3c1d_7 : Rule := ⟨.establish, "市、县（区）人民政府", "文物保护专家咨询机制"⟩
theorem rule_02008b6a3c1d_7 (e : Evidence) :
    review check_02008b6a3c1d_7 e = .missing ↔ gap check_02008b6a3c1d_7 e :=
  gap_iff check_02008b6a3c1d_7 e
example : tests check_02008b6a3c1d_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第三十四条（节选）　市、县（区）人民政府有关部门应当建立信息共享机制。
建立或设立事项
-/
def check_02008b6a3c1d_34 : Rule := ⟨.establish, "市、县（区）人民政府有关部门", "信息共享机制"⟩
theorem rule_02008b6a3c1d_34 (e : Evidence) :
    review check_02008b6a3c1d_34 e = .missing ↔ gap check_02008b6a3c1d_34 e :=
  gap_iff check_02008b6a3c1d_34 e
example : tests check_02008b6a3c1d_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第三十五条（节选）　不可移动文物保护管理机构、文物收藏单位和其他收藏文物的单位，应当建立健全文物安全制度，
建立与健全事项
-/
def check_02008b6a3c1d_35 : Rule := ⟨.both, "不可移动文物保护管理机构、文物收藏单位和其他收藏文物的单位，", "文物安全制度"⟩
theorem rule_02008b6a3c1d_35 (e : Evidence) :
    review check_02008b6a3c1d_35 e = .missing ↔ gap check_02008b6a3c1d_35 e :=
  gap_iff check_02008b6a3c1d_35 e
example : tests check_02008b6a3c1d_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市日照绿茶保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f79ff10a5e57
原文节选
第二十一条（节选）　市、县（区）人民政府应当建立日照绿茶品牌运行管理制度，
建立或设立事项
-/
def check_c8919a5c769c_21 : Rule := ⟨.establish, "市、县（区）人民政府", "日照绿茶品牌运行管理制度"⟩
theorem rule_c8919a5c769c_21 (e : Evidence) :
    review check_c8919a5c769c_21 e = .missing ↔ gap check_c8919a5c769c_21 e :=
  gap_iff check_c8919a5c769c_21 e
example : tests check_c8919a5c769c_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第七条（节选）　市、区人民政府应当将海上交通安全管理和搜救应急工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7d936bc43c44_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区人民政府", "海上交通安全管理和搜救应急工作"⟩
theorem rule_7d936bc43c44_7 (e : Evidence) :
    review check_7d936bc43c44_7 e = .missing ↔ gap check_7d936bc43c44_7 e :=
  gap_iff check_7d936bc43c44_7 e
example : tests check_7d936bc43c44_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第九条（节选）　市、区人民政府及其有关部门应当建立健全海上新兴产业、领域的海上交通安全监督管理制度，
建立与健全事项
-/
def check_7d936bc43c44_9 : Rule := ⟨.both, "市、区人民政府及其有关部门", "海上新兴产业、领域的海上交通安全监督管理制度"⟩
theorem rule_7d936bc43c44_9 (e : Evidence) :
    review check_7d936bc43c44_9 e = .missing ↔ gap check_7d936bc43c44_9 e :=
  gap_iff check_7d936bc43c44_9 e
example : tests check_7d936bc43c44_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第三十八条（节选）　市、区人民政府应当设立海上搜救中心，
建立或设立事项
-/
def check_7d936bc43c44_38 : Rule := ⟨.establish, "市、区人民政府", "海上搜救中心"⟩
theorem rule_7d936bc43c44_38 (e : Evidence) :
    review check_7d936bc43c44_38 e = .missing ↔ gap check_7d936bc43c44_38 e :=
  gap_iff check_7d936bc43c44_38 e
example : tests check_7d936bc43c44_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5494989e55cd
原文节选
第三十九条（节选）　海上搜救中心应当健全海上搜救值班值守制度，
健全或完善事项
-/
def check_7d936bc43c44_39 : Rule := ⟨.improve, "海上搜救中心", "海上搜救值班值守制度"⟩
theorem rule_7d936bc43c44_39 (e : Evidence) :
    review check_7d936bc43c44_39 e = .missing ↔ gap check_7d936bc43c44_39 e :=
  gap_iff check_7d936bc43c44_39 e
example : tests check_7d936bc43c44_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第四条（节选）　应当将物业服务业纳入现代服务业发展规划，
纳入或列入事项
-/
def check_72c390d7a7aa_4 : Rule := ⟨.includeIn "现代服务业发展规划", "", "物业服务业"⟩
theorem rule_72c390d7a7aa_4 (e : Evidence) :
    review check_72c390d7a7aa_4 e = .missing ↔ gap check_72c390d7a7aa_4 e :=
  gap_iff check_72c390d7a7aa_4 e
example : tests check_72c390d7a7aa_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第六十九条（节选）　市、县（区）人民政府应当建立和完善物业管理工作综合考核制度，
建立与健全事项
-/
def check_72c390d7a7aa_69 : Rule := ⟨.both, "市、县（区）人民政府", "物业管理工作综合考核制度"⟩
theorem rule_72c390d7a7aa_69 (e : Evidence) :
    review check_72c390d7a7aa_69 e = .missing ↔ gap check_72c390d7a7aa_69 e :=
  gap_iff check_72c390d7a7aa_69 e
example : tests check_72c390d7a7aa_69 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第七十五条（节选）　物业主管部门，公安、生态环境、综合行政执法等行政主管部门，乡镇人民政府、街道办事处应当建立信息共享制度，
建立或设立事项
-/
def check_72c390d7a7aa_75 : Rule := ⟨.establish, "物业主管部门，公安、生态环境、综合行政执法等行政主管部门，乡镇人民政府、街道办事处", "信息共享制度"⟩
theorem rule_72c390d7a7aa_75 (e : Evidence) :
    review check_72c390d7a7aa_75 e = .missing ↔ gap check_72c390d7a7aa_75 e :=
  gap_iff check_72c390d7a7aa_75 e
example : tests check_72c390d7a7aa_75 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《日照市阳光海岸生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a02411ad7f6154
原文节选
第二十七条（节选）　管理单位应当建立健全公共空间巡查和公共服务设施管理维护制度。
建立与健全事项
-/
def check_1fb9812f3fb9_27 : Rule := ⟨.both, "管理单位", "公共空间巡查和公共服务设施管理维护制度"⟩
theorem rule_1fb9812f3fb9_27 (e : Evidence) :
    review check_1fb9812f3fb9_27 e = .missing ↔ gap check_1fb9812f3fb9_27 e :=
  gap_iff check_1fb9812f3fb9_27 e
example : tests check_1fb9812f3fb9_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
