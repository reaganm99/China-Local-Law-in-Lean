import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《滁州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fa8c5956fbe
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当将乡村旅游安全纳入政府应急管理体系，
纳入或列入事项
-/
def check_6aea984817b4_25 : Rule := ⟨.includeIn "政府应急管理体系", "市、县（市、区）人民政府", "乡村旅游安全"⟩
theorem rule_6aea984817b4_25 (e : Evidence) :
    review check_6aea984817b4_25 e = .missing ↔ gap check_6aea984817b4_25 e :=
  gap_iff check_6aea984817b4_25 e
example : tests check_6aea984817b4_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立优化营商环境工作考核与激励机制，
建立或设立事项
-/
def check_3a4a2cfe2c46_6 : Rule := ⟨.establish, "市、县（市、区）人民政府", "优化营商环境工作考核与激励机制"⟩
theorem rule_3a4a2cfe2c46_6 (e : Evidence) :
    review check_3a4a2cfe2c46_6 e = .missing ↔ gap check_3a4a2cfe2c46_6 e :=
  gap_iff check_3a4a2cfe2c46_6 e
example : tests check_3a4a2cfe2c46_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc62941790842
原文节选
第七条（节选）　市、县（市、区）人民政府应当建立专业化的企业服务机构，
建立或设立事项
-/
def check_3a4a2cfe2c46_7 : Rule := ⟨.establish, "市、县（市、区）人民政府", "专业化的企业服务机构"⟩
theorem rule_3a4a2cfe2c46_7 (e : Evidence) :
    review check_3a4a2cfe2c46_7 e = .missing ↔ gap check_3a4a2cfe2c46_7 e :=
  gap_iff check_3a4a2cfe2c46_7 e
example : tests check_3a4a2cfe2c46_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第四条（节选）　市、县（市、区）人民政府应当将物业服务纳入现代服务业发展规划、社区建设和基层治理体系；
纳入或列入事项
-/
def check_a25b383dc692_4 : Rule := ⟨.includeIn "现代服务业发展规划、社区建设和基层治理体系", "市、县（市、区）人民政府", "物业服务"⟩
theorem rule_a25b383dc692_4 (e : Evidence) :
    review check_a25b383dc692_4 e = .missing ↔ gap check_a25b383dc692_4 e :=
  gap_iff check_a25b383dc692_4 e
example : tests check_a25b383dc692_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立健全人民调解、行业调解、行政调解、司法调解构成的多元纠纷化解机制，
建立与健全事项
-/
def check_a25b383dc692_8 : Rule := ⟨.both, "市、县（市、区）人民政府", "人民调解、行业调解、行政调解、司法调解构成的多元纠纷化解机制"⟩
theorem rule_a25b383dc692_8 (e : Evidence) :
    review check_a25b383dc692_8 e = .missing ↔ gap check_a25b383dc692_8 e :=
  gap_iff check_a25b383dc692_8 e
example : tests check_a25b383dc692_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第三十四条（节选）　街道办事处、乡镇人民政府应当建立住宅小区隐患排查机制，
建立或设立事项
-/
def check_a25b383dc692_34 : Rule := ⟨.establish, "街道办事处、乡镇人民政府", "住宅小区隐患排查机制"⟩
theorem rule_a25b383dc692_34 (e : Evidence) :
    review check_a25b383dc692_34 e = .missing ↔ gap check_a25b383dc692_34 e :=
  gap_iff check_a25b383dc692_34 e
example : tests check_a25b383dc692_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第九条（节选）　市、县（市、区）人民政府应当制定支持、鼓励、引导政策，
制定文件
-/
def check_0b0baaf00115_9 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "支持、鼓励、引导政策"⟩
theorem rule_0b0baaf00115_9 (e : Evidence) :
    review check_0b0baaf00115_9 e = .missing ↔ gap check_0b0baaf00115_9 e :=
  gap_iff check_0b0baaf00115_9 e
example : tests check_0b0baaf00115_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第二十条（节选）　市、县（市、区）人民政府应当建立健全老年教育网络，
建立与健全事项
-/
def check_0b0baaf00115_20 : Rule := ⟨.both, "市、县（市、区）人民政府", "老年教育网络"⟩
theorem rule_0b0baaf00115_20 (e : Evidence) :
    review check_0b0baaf00115_20 e = .missing ↔ gap check_0b0baaf00115_20 e :=
  gap_iff check_0b0baaf00115_20 e
example : tests check_0b0baaf00115_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019752275c352a6f
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当建立特殊困难老年人关爱服务机制，
建立或设立事项
-/
def check_0b0baaf00115_21 : Rule := ⟨.establish, "市、县（市、区）人民政府", "特殊困难老年人关爱服务机制"⟩
theorem rule_0b0baaf00115_21 (e : Evidence) :
    review check_0b0baaf00115_21 e = .missing ↔ gap check_0b0baaf00115_21 e :=
  gap_iff check_0b0baaf00115_21 e
example : tests check_0b0baaf00115_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第四条（节选）　市、县级人民政府应当将城市绿化纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_49cd2bc0ffd3_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "城市绿化"⟩
theorem rule_49cd2bc0ffd3_4 (e : Evidence) :
    review check_49cd2bc0ffd3_4 e = .missing ↔ gap check_49cd2bc0ffd3_4 e :=
  gap_iff check_49cd2bc0ffd3_4 e
example : tests check_49cd2bc0ffd3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第三条（节选）　饮用水水源所在地的市、县、区人民政府（以下简称市、县、区人民政府）应当将饮用水水源保护工作纳入国民经济和社会发展规划、土地利用总体规划、城乡规划和水资源综合规划，
纳入或列入事项
-/
def check_ce9b5e1b2b82_3 : Rule := ⟨.includeIn "国民经济和社会发展规划、土地利用总体规划、城乡规划和水资源综合规划", "饮用水水源所在地的市、县、区人民政府（以下简称市、县、区人民政府）", "饮用水水源保护工作"⟩
theorem rule_ce9b5e1b2b82_3 (e : Evidence) :
    review check_ce9b5e1b2b82_3 e = .missing ↔ gap check_ce9b5e1b2b82_3 e :=
  gap_iff check_ce9b5e1b2b82_3 e
example : tests check_ce9b5e1b2b82_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第二十二条（节选）　市、县、区人民政府林业部门应当制定退耕还林专项规划，
制定文件
-/
def check_ce9b5e1b2b82_22 : Rule := ⟨.formulate, "市、县、区人民政府林业部门", "退耕还林专项规划"⟩
theorem rule_ce9b5e1b2b82_22 (e : Evidence) :
    review check_ce9b5e1b2b82_22 e = .missing ↔ gap check_ce9b5e1b2b82_22 e :=
  gap_iff check_ce9b5e1b2b82_22 e
example : tests check_ce9b5e1b2b82_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第四条（节选）　扬尘污染防治应当建立政府负责、部门监管、单位施治、公众参与、综合治理的工作机制。
建立或设立事项
-/
def check_ad7f44e6dc70_4 : Rule := ⟨.establish, "扬尘污染防治", "政府负责、部门监管、单位施治、公众参与、综合治理的工作机制"⟩
theorem rule_ad7f44e6dc70_4 (e : Evidence) :
    review check_ad7f44e6dc70_4 e = .missing ↔ gap check_ad7f44e6dc70_4 e :=
  gap_iff check_ad7f44e6dc70_4 e
example : tests check_ad7f44e6dc70_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第二十六条（节选）　环境保护主管部门应当建立扬尘污染环境监测网络，
建立或设立事项
-/
def check_ad7f44e6dc70_26 : Rule := ⟨.establish, "环境保护主管部门", "扬尘污染环境监测网络"⟩
theorem rule_ad7f44e6dc70_26 (e : Evidence) :
    review check_ad7f44e6dc70_26 e = .missing ↔ gap check_ad7f44e6dc70_26 e :=
  gap_iff check_ad7f44e6dc70_26 e
example : tests check_ad7f44e6dc70_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第十一条（节选）　市、县级人民政府对重点治理的不文明行为应当制定综合治理方案，
制定文件
-/
def check_1b32cbeff3d9_11 : Rule := ⟨.formulate, "市、县级人民政府对重点治理的不文明行为", "综合治理方案"⟩
theorem rule_1b32cbeff3d9_11 (e : Evidence) :
    review check_1b32cbeff3d9_11 e = .missing ↔ gap check_1b32cbeff3d9_11 e :=
  gap_iff check_1b32cbeff3d9_11 e
example : tests check_1b32cbeff3d9_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第二十一条（节选）　窗口服务行业、单位应当制定优质服务标准和文明行为规范引导措施，
制定文件
-/
def check_1b32cbeff3d9_21 : Rule := ⟨.formulate, "窗口服务行业、单位", "优质服务标准和文明行为规范引导措施"⟩
theorem rule_1b32cbeff3d9_21 (e : Evidence) :
    review check_1b32cbeff3d9_21 e = .missing ↔ gap check_1b32cbeff3d9_21 e :=
  gap_iff check_1b32cbeff3d9_21 e
example : tests check_1b32cbeff3d9_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcb1e1dc21a32
原文节选
第二十七条（节选）　有关部门和单位应当建立文明行为记录、评价和时间储蓄制度，
建立或设立事项
-/
def check_1b32cbeff3d9_27 : Rule := ⟨.establish, "有关部门和单位", "文明行为记录、评价和时间储蓄制度"⟩
theorem rule_1b32cbeff3d9_27 (e : Evidence) :
    review check_1b32cbeff3d9_27 e = .missing ↔ gap check_1b32cbeff3d9_27 e :=
  gap_iff check_1b32cbeff3d9_27 e
example : tests check_1b32cbeff3d9_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f435060b2
原文节选
第九条（节选）　市、县（市、区）人民政府应当制定本级代表性项目认定与管理办法，
制定文件
-/
def check_a13211c19c37_9 : Rule := ⟨.formulate, "市、县（市、区）人民政府", "本级代表性项目认定与管理办法"⟩
theorem rule_a13211c19c37_9 (e : Evidence) :
    review check_a13211c19c37_9 e = .missing ↔ gap check_a13211c19c37_9 e :=
  gap_iff check_a13211c19c37_9 e
example : tests check_a13211c19c37_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立餐厨垃圾管理激励和考核机制，
建立或设立事项
-/
def check_c34574dd3030_6 : Rule := ⟨.establish, "市、县（市、区）人民政府", "餐厨垃圾管理激励和考核机制"⟩
theorem rule_c34574dd3030_6 (e : Evidence) :
    review check_c34574dd3030_6 e = .missing ↔ gap check_c34574dd3030_6 e :=
  gap_iff check_c34574dd3030_6 e
example : tests check_c34574dd3030_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a169b8f58f4
原文节选
第七条（节选）　市、县（市、区）人民政府城市管理部门应当建立餐厨垃圾产生、收运、处置联单制度，
建立或设立事项
-/
def check_c34574dd3030_7 : Rule := ⟨.establish, "市、县（市、区）人民政府城市管理部门", "餐厨垃圾产生、收运、处置联单制度"⟩
theorem rule_c34574dd3030_7 (e : Evidence) :
    review check_c34574dd3030_7 e = .missing ↔ gap check_c34574dd3030_7 e :=
  gap_iff check_c34574dd3030_7 e
example : tests check_c34574dd3030_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《滁州市高标准农田建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c4552fa917ddc
原文节选
第三条（节选）　市、县（市、区）人民政府应当将高标准农田建设和保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_3e5cfa2a25a7_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "高标准农田建设和保护"⟩
theorem rule_3e5cfa2a25a7_3 (e : Evidence) :
    review check_3e5cfa2a25a7_3 e = .missing ↔ gap check_3e5cfa2a25a7_3 e :=
  gap_iff check_3e5cfa2a25a7_3 e
example : tests check_3e5cfa2a25a7_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
