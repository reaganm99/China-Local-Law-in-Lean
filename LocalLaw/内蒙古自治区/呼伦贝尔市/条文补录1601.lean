import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第十一条（节选）　历史文化名村和传统村落应当编制历史文化名村保护规划和传统村落保护发展规划。
编制文件
-/
def check_23f7c63f326b_11 : Rule := ⟨.compile, "历史文化名村和传统村落", "历史文化名村保护规划和传统村落保护发展规划"⟩
theorem rule_23f7c63f326b_11 (e : Evidence) :
    review check_23f7c63f326b_11 e = .missing ↔ gap check_23f7c63f326b_11 e :=
  gap_iff check_23f7c63f326b_11 e
example : tests check_23f7c63f326b_11 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第十七条（节选）　旗（市、区）人民政府应当建立乡村人居环境建设管理绩效考核体系，
建立或设立事项
-/
def check_23f7c63f326b_17 : Rule := ⟨.establish, "旗（市、区）人民政府", "乡村人居环境建设管理绩效考核体系"⟩
theorem rule_23f7c63f326b_17 (e : Evidence) :
    review check_23f7c63f326b_17 e = .missing ↔ gap check_23f7c63f326b_17 e :=
  gap_iff check_23f7c63f326b_17 e
example : tests check_23f7c63f326b_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第四十四条（节选）　旗（市、区）人民政府有关部门、苏木乡镇人民政府和街道办事处，应当建立厕所管护机制和维修服务体系。
建立或设立事项
-/
def check_23f7c63f326b_44 : Rule := ⟨.establish, "旗（市、区）人民政府有关部门、苏木乡镇人民政府和街道办事处，", "厕所管护机制和维修服务体系"⟩
theorem rule_23f7c63f326b_44 (e : Evidence) :
    review check_23f7c63f326b_44 e = .missing ↔ gap check_23f7c63f326b_44 e :=
  gap_iff check_23f7c63f326b_44 e
example : tests check_23f7c63f326b_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
原文节选
第二十四条（节选）　城镇绿地管理单位，应当建立、健全管理制度，
建立与健全事项
-/
def check_716b915a4f5e_24 : Rule := ⟨.both, "城镇绿地管理单位，", "管理制度"⟩
theorem rule_716b915a4f5e_24 (e : Evidence) :
    review check_716b915a4f5e_24 e = .missing ↔ gap check_716b915a4f5e_24 e :=
  gap_iff check_716b915a4f5e_24 e
example : tests check_716b915a4f5e_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第九条（节选）　市人民政府生态环境主管部门和市、旗（市、区）人民政府其他负有大气污染防治监督管理职责的部门，应当将企业事业单位和其他生产经营者大气环境违法信息纳入统一的征信信息系统，
纳入或列入事项
-/
def check_41f11edd2e60_9 : Rule := ⟨.includeIn "统一的征信信息系统", "市人民政府生态环境主管部门和市、旗（市、区）人民政府其他负有大气污染防治监督管理职责的部门，", "企业事业单位和其他生产经营者大气环境违法信息"⟩
theorem rule_41f11edd2e60_9 (e : Evidence) :
    review check_41f11edd2e60_9 e = .missing ↔ gap check_41f11edd2e60_9 e :=
  gap_iff check_41f11edd2e60_9 e
example : tests check_41f11edd2e60_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f143e03706
原文节选
第十五条（节选）　市、旗（市、区）人民政府应当制定重污染天气应对预案，
制定文件
-/
def check_41f11edd2e60_15 : Rule := ⟨.formulate, "市、旗（市、区）人民政府", "重污染天气应对预案"⟩
theorem rule_41f11edd2e60_15 (e : Evidence) :
    review check_41f11edd2e60_15 e = .missing ↔ gap check_41f11edd2e60_15 e :=
  gap_iff check_41f11edd2e60_15 e
example : tests check_41f11edd2e60_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
原文节选
第六条（节选）　苏木乡镇人民政府、街道办事处应当建立联防联控机制，
建立或设立事项
-/
def check_d0747b4b4e1d_6 : Rule := ⟨.establish, "苏木乡镇人民政府、街道办事处", "联防联控机制"⟩
theorem rule_d0747b4b4e1d_6 (e : Evidence) :
    review check_d0747b4b4e1d_6 e = .missing ↔ gap check_d0747b4b4e1d_6 e :=
  gap_iff check_d0747b4b4e1d_6 e
example : tests check_d0747b4b4e1d_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第六条（节选）　学校、幼儿园等教育机构应当将电梯安全知识纳入安全教育内容，
纳入或列入事项
-/
def check_cfd7fc1dd184_6 : Rule := ⟨.includeIn "安全教育内容", "学校、幼儿园等教育机构", "电梯安全知识"⟩
theorem rule_cfd7fc1dd184_6 (e : Evidence) :
    review check_cfd7fc1dd184_6 e = .missing ↔ gap check_cfd7fc1dd184_6 e :=
  gap_iff check_cfd7fc1dd184_6 e
example : tests check_cfd7fc1dd184_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第三十一条（节选）　市、旗（市、区）人民政府市场监督管理部门应当建立投诉、举报制度，
建立或设立事项
-/
def check_cfd7fc1dd184_31 : Rule := ⟨.establish, "市、旗（市、区）人民政府市场监督管理部门", "投诉、举报制度"⟩
theorem rule_cfd7fc1dd184_31 (e : Evidence) :
    review check_cfd7fc1dd184_31 e = .missing ↔ gap check_cfd7fc1dd184_31 e :=
  gap_iff check_cfd7fc1dd184_31 e
example : tests check_cfd7fc1dd184_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbc2e65043f2
原文节选
第三十四条（节选）　市、旗（市、区）人民政府应当将电梯应急救援纳入应急处置与救援体系，
纳入或列入事项
-/
def check_cfd7fc1dd184_34 : Rule := ⟨.includeIn "应急处置与救援体系", "市、旗（市、区）人民政府", "电梯应急救援"⟩
theorem rule_cfd7fc1dd184_34 (e : Evidence) :
    review check_cfd7fc1dd184_34 e = .missing ↔ gap check_cfd7fc1dd184_34 e :=
  gap_iff check_cfd7fc1dd184_34 e
example : tests check_cfd7fc1dd184_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第二十条（节选）　采矿权人应当建立生产全过程能耗核算体系，
建立或设立事项
-/
def check_9440267c77ff_20 : Rule := ⟨.establish, "采矿权人", "生产全过程能耗核算体系"⟩
theorem rule_9440267c77ff_20 (e : Evidence) :
    review check_9440267c77ff_20 e = .missing ↔ gap check_9440267c77ff_20 e :=
  gap_iff check_9440267c77ff_20 e
example : tests check_9440267c77ff_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第三十二条（节选）　市、旗（市、区）人民政府应当编制本行政区域的绿色矿山建设规划。
编制文件
-/
def check_9440267c77ff_32 : Rule := ⟨.compile, "市、旗（市、区）人民政府", "本行政区域的绿色矿山建设规划"⟩
theorem rule_9440267c77ff_32 (e : Evidence) :
    review check_9440267c77ff_32 e = .missing ↔ gap check_9440267c77ff_32 e :=
  gap_iff check_9440267c77ff_32 e
example : tests check_9440267c77ff_32 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056f1eaf1370b
原文节选
第十九条（节选）　市、旗（市、区）人民政府应当建立集中式饮用水水源保护安全巡查制度。
建立或设立事项
-/
def check_0e6a442b04a8_19 : Rule := ⟨.establish, "市、旗（市、区）人民政府", "集中式饮用水水源保护安全巡查制度"⟩
theorem rule_0e6a442b04a8_19 (e : Evidence) :
    review check_0e6a442b04a8_19 e = .missing ↔ gap check_0e6a442b04a8_19 e :=
  gap_iff check_0e6a442b04a8_19 e
example : tests check_0e6a442b04a8_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第五条（节选）　市、旗（市、区）人民政府应当将开展非物质文化遗产代表性传承人保护管理工作所需的经费列入本级财政预算。
纳入或列入事项
-/
def check_091e3df74af0_5 : Rule := ⟨.includeIn "本级财政预算", "市、旗（市、区）人民政府", "开展非物质文化遗产代表性传承人保护管理工作所需的经费"⟩
theorem rule_091e3df74af0_5 (e : Evidence) :
    review check_091e3df74af0_5 e = .missing ↔ gap check_091e3df74af0_5 e :=
  gap_iff check_091e3df74af0_5 e
example : tests check_091e3df74af0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
