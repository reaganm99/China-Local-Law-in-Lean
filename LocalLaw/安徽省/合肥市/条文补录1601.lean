import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第六条（节选）　市、县（市）区人民政府应当建立联席会议制度，
建立或设立事项
-/
def check_ff2f8f34ec24_6 : Rule := ⟨.establish, "市、县（市）区人民政府", "联席会议制度"⟩
theorem rule_ff2f8f34ec24_6 (e : Evidence) :
    review check_ff2f8f34ec24_6 e = .missing ↔ gap check_ff2f8f34ec24_6 e :=
  gap_iff check_ff2f8f34ec24_6 e
example : tests check_ff2f8f34ec24_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第二十三条（节选）　市、县（市）区人民政府应当建立行政审批服务平台，
建立或设立事项
-/
def check_ff2f8f34ec24_23 : Rule := ⟨.establish, "市、县（市）区人民政府", "行政审批服务平台"⟩
theorem rule_ff2f8f34ec24_23 (e : Evidence) :
    review check_ff2f8f34ec24_23 e = .missing ↔ gap check_ff2f8f34ec24_23 e :=
  gap_iff check_ff2f8f34ec24_23 e
example : tests check_ff2f8f34ec24_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第三十五条（节选）　市、县（市）区人民政府应当建立优化投资环境评价制度，
建立或设立事项
-/
def check_ff2f8f34ec24_35 : Rule := ⟨.establish, "市、县（市）区人民政府", "优化投资环境评价制度"⟩
theorem rule_ff2f8f34ec24_35 (e : Evidence) :
    review check_ff2f8f34ec24_35 e = .missing ↔ gap check_ff2f8f34ec24_35 e :=
  gap_iff check_ff2f8f34ec24_35 e
example : tests check_ff2f8f34ec24_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第十九条（节选）　市、县（市）区人民政府及其有关部门应当编制证明事项清单，
编制文件
-/
def check_b99e924cb398_19 : Rule := ⟨.compile, "市、县（市）区人民政府及其有关部门", "证明事项清单"⟩
theorem rule_b99e924cb398_19 (e : Evidence) :
    review check_b99e924cb398_19 e = .missing ↔ gap check_b99e924cb398_19 e :=
  gap_iff check_b99e924cb398_19 e
example : tests check_b99e924cb398_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第四十二条（节选）　市、县（市）区人民政府及其有关部门应当建立审批、监督管理、执法、司法相互衔接的协同联动机制。
建立或设立事项
-/
def check_b99e924cb398_42 : Rule := ⟨.establish, "市、县（市）区人民政府及其有关部门", "审批、监督管理、执法、司法相互衔接的协同联动机制"⟩
theorem rule_b99e924cb398_42 (e : Evidence) :
    review check_b99e924cb398_42 e = .missing ↔ gap check_b99e924cb398_42 e :=
  gap_iff check_b99e924cb398_42 e
example : tests check_b99e924cb398_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第五十一条（节选）　市、县（市）区人民政府及其有关部门应当建立公平竞争内部审查机制，
建立或设立事项
-/
def check_b99e924cb398_51 : Rule := ⟨.establish, "市、县（市）区人民政府及其有关部门", "公平竞争内部审查机制"⟩
theorem rule_b99e924cb398_51 (e : Evidence) :
    review check_b99e924cb398_51 e = .missing ↔ gap check_b99e924cb398_51 e :=
  gap_iff check_b99e924cb398_51 e
example : tests check_b99e924cb398_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第五十六条（节选）　市、县（市）区人民政府及其有关部门应当建立优化营商环境监督员制度，
建立或设立事项
-/
def check_b99e924cb398_56 : Rule := ⟨.establish, "市、县（市）区人民政府及其有关部门", "优化营商环境监督员制度"⟩
theorem rule_b99e924cb398_56 (e : Evidence) :
    review check_b99e924cb398_56 e = .missing ↔ gap check_b99e924cb398_56 e :=
  gap_iff check_b99e924cb398_56 e
example : tests check_b99e924cb398_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第四十五条（节选）　街道办事处、乡镇人民政府应当建立住宅小区隐患排查机制，
建立或设立事项
-/
def check_acefd529c497_45 : Rule := ⟨.establish, "街道办事处、乡镇人民政府", "住宅小区隐患排查机制"⟩
theorem rule_acefd529c497_45 (e : Evidence) :
    review check_acefd529c497_45 e = .missing ↔ gap check_acefd529c497_45 e :=
  gap_iff check_acefd529c497_45 e
example : tests check_acefd529c497_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第三十条（节选）　市、县（市）区人民政府应当建立民营经济统计监测制度和扶持民营经济发展的工作协调机制，
建立或设立事项
-/
def check_a9054735f30c_30 : Rule := ⟨.establish, "市、县（市）区人民政府", "民营经济统计监测制度和扶持民营经济发展的工作协调机制"⟩
theorem rule_a9054735f30c_30 (e : Evidence) :
    review check_a9054735f30c_30 e = .missing ↔ gap check_a9054735f30c_30 e :=
  gap_iff check_a9054735f30c_30 e
example : tests check_a9054735f30c_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第三十二条（节选）　市、县（市）区人民政府应当建立中小企业公共服务体系，
建立或设立事项
-/
def check_a9054735f30c_32 : Rule := ⟨.establish, "市、县（市）区人民政府", "中小企业公共服务体系"⟩
theorem rule_a9054735f30c_32 (e : Evidence) :
    review check_a9054735f30c_32 e = .missing ↔ gap check_a9054735f30c_32 e :=
  gap_iff check_a9054735f30c_32 e
example : tests check_a9054735f30c_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第三十八条（节选）　市、县（市）区人民政府应当建立统一的信用信息平台，
建立或设立事项
-/
def check_a9054735f30c_38 : Rule := ⟨.establish, "市、县（市）区人民政府", "统一的信用信息平台"⟩
theorem rule_a9054735f30c_38 (e : Evidence) :
    review check_a9054735f30c_38 e = .missing ↔ gap check_a9054735f30c_38 e :=
  gap_iff check_a9054735f30c_38 e
example : tests check_a9054735f30c_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第十六条（节选）　公共资源交易应当建立网络信息平台，
建立或设立事项
-/
def check_8d9ba4f5e1fb_16 : Rule := ⟨.establish, "公共资源交易", "网络信息平台"⟩
theorem rule_8d9ba4f5e1fb_16 (e : Evidence) :
    review check_8d9ba4f5e1fb_16 e = .missing ↔ gap check_8d9ba4f5e1fb_16 e :=
  gap_iff check_8d9ba4f5e1fb_16 e
example : tests check_8d9ba4f5e1fb_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第十九条（节选）　单位食堂应当建立制止食品浪费工作成效评估和通报制度，
建立或设立事项
-/
def check_19c55b744c7d_19 : Rule := ⟨.establish, "单位食堂", "制止食品浪费工作成效评估和通报制度"⟩
theorem rule_19c55b744c7d_19 (e : Evidence) :
    review check_19c55b744c7d_19 e = .missing ↔ gap check_19c55b744c7d_19 e :=
  gap_iff check_19c55b744c7d_19 e
example : tests check_19c55b744c7d_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第二十八条（节选）　市、县（市）区人民政府应当建立、健全协调劳动关系三方机制，
建立与健全事项
-/
def check_6b6e6808be09_28 : Rule := ⟨.both, "市、县（市）区人民政府", "协调劳动关系三方机制"⟩
theorem rule_6b6e6808be09_28 (e : Evidence) :
    review check_6b6e6808be09_28 e = .missing ↔ gap check_6b6e6808be09_28 e :=
  gap_iff check_6b6e6808be09_28 e
example : tests check_6b6e6808be09_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第十二条（节选）　市、县（市）区古树名木保护主管部门应当制定专业养护计划，
制定文件
-/
def check_982f50e8f9d3_12 : Rule := ⟨.formulate, "市、县（市）区古树名木保护主管部门", "专业养护计划"⟩
theorem rule_982f50e8f9d3_12 (e : Evidence) :
    review check_982f50e8f9d3_12 e = .missing ↔ gap check_982f50e8f9d3_12 e :=
  gap_iff check_982f50e8f9d3_12 e
example : tests check_982f50e8f9d3_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第十条（节选）　市、县（市）区人民政府应当将噪声污染防治目标完成情况纳入考核评价内容，
纳入或列入事项
-/
def check_c18dfeedc321_10 : Rule := ⟨.includeIn "考核评价内容", "市、县（市）区人民政府", "噪声污染防治目标完成情况"⟩
theorem rule_c18dfeedc321_10 (e : Evidence) :
    review check_c18dfeedc321_10 e = .missing ↔ gap check_c18dfeedc321_10 e :=
  gap_iff check_c18dfeedc321_10 e
example : tests check_c18dfeedc321_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市地下管线条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bb4aa100293
原文节选
第三十三条（节选）　市、县（市）人民政府应当建立地下管线综合管理信息系统，
建立或设立事项
-/
def check_7e4dea7042cf_33 : Rule := ⟨.establish, "市、县（市）人民政府", "地下管线综合管理信息系统"⟩
theorem rule_7e4dea7042cf_33 (e : Evidence) :
    review check_7e4dea7042cf_33 e = .missing ↔ gap check_7e4dea7042cf_33 e :=
  gap_iff check_7e4dea7042cf_33 e
example : tests check_7e4dea7042cf_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文节选
第四条（节选）　市、县（市）区应当建立网格化服务管理领导协调机制，
建立或设立事项
-/
def check_82f0cc302c97_4 : Rule := ⟨.establish, "市、县（市）区", "网格化服务管理领导协调机制"⟩
theorem rule_82f0cc302c97_4 (e : Evidence) :
    review check_82f0cc302c97_4 e = .missing ↔ gap check_82f0cc302c97_4 e :=
  gap_iff check_82f0cc302c97_4 e
example : tests check_82f0cc302c97_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第七条（节选）　市、县（市）区人民政府应当建立城市更新公众参与机制，
建立或设立事项
-/
def check_efbf6f3cbffc_7 : Rule := ⟨.establish, "市、县（市）区人民政府", "城市更新公众参与机制"⟩
theorem rule_efbf6f3cbffc_7 (e : Evidence) :
    review check_efbf6f3cbffc_7 e = .missing ↔ gap check_efbf6f3cbffc_7 e :=
  gap_iff check_efbf6f3cbffc_7 e
example : tests check_efbf6f3cbffc_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第十四条（节选）　市、县（市）区人民政府应当建立统筹主体遴选机制，
建立或设立事项
-/
def check_efbf6f3cbffc_14 : Rule := ⟨.establish, "市、县（市）区人民政府", "统筹主体遴选机制"⟩
theorem rule_efbf6f3cbffc_14 (e : Evidence) :
    review check_efbf6f3cbffc_14 e = .missing ↔ gap check_efbf6f3cbffc_14 e :=
  gap_iff check_efbf6f3cbffc_14 e
example : tests check_efbf6f3cbffc_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第三十七条（节选）　市、县（市）人民政府应当制定更新项目建设工程规划许可豁免清单。
制定文件
-/
def check_efbf6f3cbffc_37 : Rule := ⟨.formulate, "市、县（市）人民政府", "更新项目建设工程规划许可豁免清单"⟩
theorem rule_efbf6f3cbffc_37 (e : Evidence) :
    review check_efbf6f3cbffc_37 e = .missing ↔ gap check_efbf6f3cbffc_37 e :=
  gap_iff check_efbf6f3cbffc_37 e
example : tests check_efbf6f3cbffc_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第二十九条（节选）　城市管理行政主管部门应当建立建筑垃圾运输企业以及从业人员信用管理机制，
建立或设立事项
-/
def check_c30e87c6a164_29 : Rule := ⟨.establish, "城市管理行政主管部门", "建筑垃圾运输企业以及从业人员信用管理机制"⟩
theorem rule_c30e87c6a164_29 (e : Evidence) :
    review check_c30e87c6a164_29 e = .missing ↔ gap check_c30e87c6a164_29 e :=
  gap_iff check_c30e87c6a164_29 e
example : tests check_c30e87c6a164_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第三条（节选）　市、县（市）区人民政府应当把城市绿化建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b01603cd0151_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）区人民政府", "城市绿化建设"⟩
theorem rule_b01603cd0151_3 (e : Evidence) :
    review check_b01603cd0151_3 e = .missing ↔ gap check_b01603cd0151_3 e :=
  gap_iff check_b01603cd0151_3 e
example : tests check_b01603cd0151_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第十二条（节选）　有关部门应当制定具体收费和管理办法，
制定文件
-/
def check_218386b4a27e_12 : Rule := ⟨.formulate, "有关部门", "具体收费和管理办法"⟩
theorem rule_218386b4a27e_12 (e : Evidence) :
    review check_218386b4a27e_12 e = .missing ↔ gap check_218386b4a27e_12 e :=
  gap_iff check_218386b4a27e_12 e
example : tests check_218386b4a27e_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第四条（节选）　市、县（市）人民政府应当将集中供热事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_ee7cbd50941c_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）人民政府", "集中供热事业"⟩
theorem rule_ee7cbd50941c_4 (e : Evidence) :
    review check_ee7cbd50941c_4 e = .missing ↔ gap check_ee7cbd50941c_4 e :=
  gap_iff check_ee7cbd50941c_4 e
example : tests check_ee7cbd50941c_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第三十八条（节选）　城乡建设行政主管部门以及供热企业、热源企业应当制定供热应急预案，
制定文件
-/
def check_ee7cbd50941c_38 : Rule := ⟨.formulate, "城乡建设行政主管部门以及供热企业、热源企业", "供热应急预案"⟩
theorem rule_ee7cbd50941c_38 (e : Evidence) :
    review check_ee7cbd50941c_38 e = .missing ↔ gap check_ee7cbd50941c_38 e :=
  gap_iff check_ee7cbd50941c_38 e
example : tests check_ee7cbd50941c_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第二十八条（节选）　市、县（市）区人民政府应当建立特殊困难老年人关爱服务机制，
建立或设立事项
-/
def check_de787ca0874e_28 : Rule := ⟨.establish, "市、县（市）区人民政府", "特殊困难老年人关爱服务机制"⟩
theorem rule_de787ca0874e_28 (e : Evidence) :
    review check_de787ca0874e_28 e = .missing ↔ gap check_de787ca0874e_28 e :=
  gap_iff check_de787ca0874e_28 e
example : tests check_de787ca0874e_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第五条（节选）　市、县（市）区人民政府应当把市容和环境卫生事业发展纳入国民经济和社会发展计划。
纳入或列入事项
-/
def check_de04d8fbddfd_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市）区人民政府", "市容和环境卫生事业发展"⟩
theorem rule_de04d8fbddfd_5 (e : Evidence) :
    review check_de04d8fbddfd_5 e = .missing ↔ gap check_de04d8fbddfd_5 e :=
  gap_iff check_de04d8fbddfd_5 e
example : tests check_de04d8fbddfd_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文节选
第十四条（节选）　市中级人民法院、市人民检察院、市公安局、市司法局应当制定本系统集中转任的实施方案，
制定文件
-/
def check_0f53aeecd945_14 : Rule := ⟨.formulate, "市中级人民法院、市人民检察院、市公安局、市司法局", "本系统集中转任的实施方案"⟩
theorem rule_0f53aeecd945_14 (e : Evidence) :
    review check_0f53aeecd945_14 e = .missing ↔ gap check_0f53aeecd945_14 e :=
  gap_iff check_0f53aeecd945_14 e
example : tests check_0f53aeecd945_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第八条（节选）　监理单位应当将建筑垃圾处理的相关要求和措施纳入监理范围。
纳入或列入事项
-/
def check_5a8f058c4f93_8 : Rule := ⟨.includeIn "监理范围", "监理单位", "建筑垃圾处理的相关要求和措施"⟩
theorem rule_5a8f058c4f93_8 (e : Evidence) :
    review check_5a8f058c4f93_8 e = .missing ↔ gap check_5a8f058c4f93_8 e :=
  gap_iff check_5a8f058c4f93_8 e
example : tests check_5a8f058c4f93_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第二十八条（节选）　市、县（市）区人民政府应当制定建筑垃圾资源化利用激励措施，
制定文件
-/
def check_5a8f058c4f93_28 : Rule := ⟨.formulate, "市、县（市）区人民政府", "建筑垃圾资源化利用激励措施"⟩
theorem rule_5a8f058c4f93_28 (e : Evidence) :
    review check_5a8f058c4f93_28 e = .missing ↔ gap check_5a8f058c4f93_28 e :=
  gap_iff check_5a8f058c4f93_28 e
example : tests check_5a8f058c4f93_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第二十六条（节选）　学校、家庭和社会应当将培养青少年志愿服务意识纳入公民道德教育的范围。
纳入或列入事项
-/
def check_badc40058ed6_26 : Rule := ⟨.includeIn "公民道德教育的范围", "学校、家庭和社会", "培养青少年志愿服务意识"⟩
theorem rule_badc40058ed6_26 (e : Evidence) :
    review check_badc40058ed6_26 e = .missing ↔ gap check_badc40058ed6_26 e :=
  gap_iff check_badc40058ed6_26 e
example : tests check_badc40058ed6_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第三条（节选）　市、县（市）区人民政府应当将技术经理人培育发展工作纳入科技创新发展规划和科技创新工作体系，
纳入或列入事项
-/
def check_efe234ed0d7d_3 : Rule := ⟨.includeIn "科技创新发展规划和科技创新工作体系", "市、县（市）区人民政府", "技术经理人培育发展工作"⟩
theorem rule_efe234ed0d7d_3 (e : Evidence) :
    review check_efe234ed0d7d_3 e = .missing ↔ gap check_efe234ed0d7d_3 e :=
  gap_iff check_efe234ed0d7d_3 e
example : tests check_efe234ed0d7d_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第五条（节选）　市、县（市）区人民政府应当建立技术经理人培育体系，
建立或设立事项
-/
def check_efe234ed0d7d_5 : Rule := ⟨.establish, "市、县（市）区人民政府", "技术经理人培育体系"⟩
theorem rule_efe234ed0d7d_5 (e : Evidence) :
    review check_efe234ed0d7d_5 e = .missing ↔ gap check_efe234ed0d7d_5 e :=
  gap_iff check_efe234ed0d7d_5 e
example : tests check_efe234ed0d7d_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市技术经理人培育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c453772a04ec5
原文节选
第十五条（节选）　政府财政投入的科技项目，市科学技术主管部门应当建立技术经理人参与科技项目全程管理机制，
建立或设立事项
-/
def check_efe234ed0d7d_15 : Rule := ⟨.establish, "政府财政投入的科技项目，市科学技术主管部门", "技术经理人参与科技项目全程管理机制"⟩
theorem rule_efe234ed0d7d_15 (e : Evidence) :
    review check_efe234ed0d7d_15 e = .missing ↔ gap check_efe234ed0d7d_15 e :=
  gap_iff check_efe234ed0d7d_15 e
example : tests check_efe234ed0d7d_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第十七条（节选）　水工程兼有防洪、供水等综合利用功能的，应当制定合理的水量调配方案、度汛方案及工程汛期调度运用计划，
制定文件
-/
def check_5f508ca6ec35_17 : Rule := ⟨.formulate, "水工程兼有防洪、供水等综合利用功能的，", "合理的水量调配方案、度汛方案及工程汛期调度运用计划"⟩
theorem rule_5f508ca6ec35_17 (e : Evidence) :
    review check_5f508ca6ec35_17 e = .missing ↔ gap check_5f508ca6ec35_17 e :=
  gap_iff check_5f508ca6ec35_17 e
example : tests check_5f508ca6ec35_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第六条（节选）　市、县（市）区人民政府应当建立水环境保护联合执法、信息共享、公众参与和生态补偿等工作机制。
建立或设立事项
-/
def check_9dc5c5065217_6 : Rule := ⟨.establish, "市、县（市）区人民政府", "水环境保护联合执法、信息共享、公众参与和生态补偿等工作机制"⟩
theorem rule_9dc5c5065217_6 (e : Evidence) :
    review check_9dc5c5065217_6 e = .missing ↔ gap check_9dc5c5065217_6 e :=
  gap_iff check_9dc5c5065217_6 e
example : tests check_9dc5c5065217_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第二十一条（节选）　市人民政府应当设立节水专项资金，
建立或设立事项
-/
def check_9dc5c5065217_21 : Rule := ⟨.establish, "市人民政府", "节水专项资金"⟩
theorem rule_9dc5c5065217_21 (e : Evidence) :
    review check_9dc5c5065217_21 e = .missing ↔ gap check_9dc5c5065217_21 e :=
  gap_iff check_9dc5c5065217_21 e
example : tests check_9dc5c5065217_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第四十四条（节选）　在山区、丘陵区以及水土保持规划确定易发生水土流失的区域内开办生产建设项目，生产建设单位应当编制水土保持方案，
编制文件
-/
def check_9dc5c5065217_44 : Rule := ⟨.compile, "在山区、丘陵区以及水土保持规划确定易发生水土流失的区域内开办生产建设项目，生产建设单位", "水土保持方案"⟩
theorem rule_9dc5c5065217_44 (e : Evidence) :
    review check_9dc5c5065217_44 e = .missing ↔ gap check_9dc5c5065217_44 e :=
  gap_iff check_9dc5c5065217_44 e
example : tests check_9dc5c5065217_44 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《合肥市水资源管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe7cf471553
原文节选
第三十二条（节选）　市、县（市）人民政府应当将污水处理及污水处理再利用设施建设纳入本行政区域发展规划，
纳入或列入事项
-/
def check_c6737056e579_32 : Rule := ⟨.includeIn "本行政区域发展规划", "市、县（市）人民政府", "污水处理及污水处理再利用设施建设"⟩
theorem rule_c6737056e579_32 (e : Evidence) :
    review check_c6737056e579_32 e = .missing ↔ gap check_c6737056e579_32 e :=
  gap_iff check_c6737056e579_32 e
example : tests check_c6737056e579_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第二十五条（节选）　非居民用户应当建立健全安全管理制度，
建立与健全事项
-/
def check_4025f028eb97_25 : Rule := ⟨.both, "非居民用户", "安全管理制度"⟩
theorem rule_4025f028eb97_25 (e : Evidence) :
    review check_4025f028eb97_25 e = .missing ↔ gap check_4025f028eb97_25 e :=
  gap_iff check_4025f028eb97_25 e
example : tests check_4025f028eb97_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第二十七条（节选）　环城公园管理机构应当制定安全应急预案，
制定文件
-/
def check_f0ff3d26269a_27 : Rule := ⟨.formulate, "环城公园管理机构", "安全应急预案"⟩
theorem rule_f0ff3d26269a_27 (e : Evidence) :
    review check_f0ff3d26269a_27 e = .missing ↔ gap check_f0ff3d26269a_27 e :=
  gap_iff check_f0ff3d26269a_27 e
example : tests check_f0ff3d26269a_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第九条（节选）　市知识产权主管部门、有关部门应当建立知识产权保护预警机制。
建立或设立事项
-/
def check_f5d3abf38a96_9 : Rule := ⟨.establish, "市知识产权主管部门、有关部门", "知识产权保护预警机制"⟩
theorem rule_f5d3abf38a96_9 (e : Evidence) :
    review check_f5d3abf38a96_9 e = .missing ↔ gap check_f5d3abf38a96_9 e :=
  gap_iff check_f5d3abf38a96_9 e
example : tests check_f5d3abf38a96_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第十五条（节选）　市、县（市）区知识产权主管部门、有关部门应当建立知识产权案件快速调解、裁决工作机制，
建立或设立事项
-/
def check_f5d3abf38a96_15 : Rule := ⟨.establish, "市、县（市）区知识产权主管部门、有关部门", "知识产权案件快速调解、裁决工作机制"⟩
theorem rule_f5d3abf38a96_15 (e : Evidence) :
    review check_f5d3abf38a96_15 e = .missing ↔ gap check_f5d3abf38a96_15 e :=
  gap_iff check_f5d3abf38a96_15 e
example : tests check_f5d3abf38a96_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第十九条（节选）　市知识产权主管部门、有关部门应当建立年度知识产权保护典型案例发布制度，
建立或设立事项
-/
def check_f5d3abf38a96_19 : Rule := ⟨.establish, "市知识产权主管部门、有关部门", "年度知识产权保护典型案例发布制度"⟩
theorem rule_f5d3abf38a96_19 (e : Evidence) :
    review check_f5d3abf38a96_19 e = .missing ↔ gap check_f5d3abf38a96_19 e :=
  gap_iff check_f5d3abf38a96_19 e
example : tests check_f5d3abf38a96_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第二十六条（节选）　市知识产权主管部门、有关部门应当建立市场导向的存量专利筛选评价、供需对接、推广应用、跟踪反馈机制，
建立或设立事项
-/
def check_f5d3abf38a96_26 : Rule := ⟨.establish, "市知识产权主管部门、有关部门", "市场导向的存量专利筛选评价、供需对接、推广应用、跟踪反馈机制"⟩
theorem rule_f5d3abf38a96_26 (e : Evidence) :
    review check_f5d3abf38a96_26 e = .missing ↔ gap check_f5d3abf38a96_26 e :=
  gap_iff check_f5d3abf38a96_26 e
example : tests check_f5d3abf38a96_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第三十八条（节选）　市、县（市）区人民政府应当建立政府监管、社会监督、行业自律、机构自治的知识产权服务业管理体系。
建立或设立事项
-/
def check_f5d3abf38a96_38 : Rule := ⟨.establish, "市、县（市）区人民政府", "政府监管、社会监督、行业自律、机构自治的知识产权服务业管理体系"⟩
theorem rule_f5d3abf38a96_38 (e : Evidence) :
    review check_f5d3abf38a96_38 e = .missing ↔ gap check_f5d3abf38a96_38 e :=
  gap_iff check_f5d3abf38a96_38 e
example : tests check_f5d3abf38a96_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第四十条（节选）　市、县（市）区人民政府应当建立知识产权保护与促进工作考核评价机制，
建立或设立事项
-/
def check_f5d3abf38a96_40 : Rule := ⟨.establish, "市、县（市）区人民政府", "知识产权保护与促进工作考核评价机制"⟩
theorem rule_f5d3abf38a96_40 (e : Evidence) :
    review check_f5d3abf38a96_40 e = .missing ↔ gap check_f5d3abf38a96_40 e :=
  gap_iff check_f5d3abf38a96_40 e
example : tests check_f5d3abf38a96_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第四十一条（节选）　市、县（市）区人民政府应当建立一体化知识产权信息公共服务体系，
建立或设立事项
-/
def check_f5d3abf38a96_41 : Rule := ⟨.establish, "市、县（市）区人民政府", "一体化知识产权信息公共服务体系"⟩
theorem rule_f5d3abf38a96_41 (e : Evidence) :
    review check_f5d3abf38a96_41 e = .missing ↔ gap check_f5d3abf38a96_41 e :=
  gap_iff check_f5d3abf38a96_41 e
example : tests check_f5d3abf38a96_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第四十六条（节选）　市、县（市）区人民政府应当设立知识产权保护专项资金，
建立或设立事项
-/
def check_f5d3abf38a96_46 : Rule := ⟨.establish, "市、县（市）区人民政府", "知识产权保护专项资金"⟩
theorem rule_f5d3abf38a96_46 (e : Evidence) :
    review check_f5d3abf38a96_46 e = .missing ↔ gap check_f5d3abf38a96_46 e :=
  gap_iff check_f5d3abf38a96_46 e
example : tests check_f5d3abf38a96_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第四十八条（节选）　市知识产权主管部门、有关部门应当建立技术调查专家制度，
建立或设立事项
-/
def check_f5d3abf38a96_48 : Rule := ⟨.establish, "市知识产权主管部门、有关部门", "技术调查专家制度"⟩
theorem rule_f5d3abf38a96_48 (e : Evidence) :
    review check_f5d3abf38a96_48 e = .missing ↔ gap check_f5d3abf38a96_48 e :=
  gap_iff check_f5d3abf38a96_48 e
example : tests check_f5d3abf38a96_48 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第五十条（节选）　市知识产权主管部门、有关部门应当建立人才保障和激励机制，
建立或设立事项
-/
def check_f5d3abf38a96_50 : Rule := ⟨.establish, "市知识产权主管部门、有关部门", "人才保障和激励机制"⟩
theorem rule_f5d3abf38a96_50 (e : Evidence) :
    review check_f5d3abf38a96_50 e = .missing ↔ gap check_f5d3abf38a96_50 e :=
  gap_iff check_f5d3abf38a96_50 e
example : tests check_f5d3abf38a96_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第八条（节选）　高等院校、科研院所、职业学校等应当建立科普工作组织和激励机制，
建立或设立事项
-/
def check_b98b59b26b32_8 : Rule := ⟨.establish, "高等院校、科研院所、职业学校等", "科普工作组织和激励机制"⟩
theorem rule_b98b59b26b32_8 (e : Evidence) :
    review check_b98b59b26b32_8 e = .missing ↔ gap check_b98b59b26b32_8 e :=
  gap_iff check_b98b59b26b32_8 e
example : tests check_b98b59b26b32_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第十八条（节选）　有条件的应当建立科学顾问制度。
建立或设立事项
-/
def check_b98b59b26b32_18 : Rule := ⟨.establish, "有条件的", "科学顾问制度"⟩
theorem rule_b98b59b26b32_18 (e : Evidence) :
    review check_b98b59b26b32_18 e = .missing ↔ gap check_b98b59b26b32_18 e :=
  gap_iff check_b98b59b26b32_18 e
example : tests check_b98b59b26b32_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第四十一条（节选）　市、县（市）区人民政府应当建立科技创新专家咨询制度，
建立或设立事项
-/
def check_9f4cb42d018c_41 : Rule := ⟨.establish, "市、县（市）区人民政府", "科技创新专家咨询制度"⟩
theorem rule_9f4cb42d018c_41 (e : Evidence) :
    review check_9f4cb42d018c_41 e = .missing ↔ gap check_9f4cb42d018c_41 e :=
  gap_iff check_9f4cb42d018c_41 e
example : tests check_9f4cb42d018c_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第二十条（节选）　市、县（市）区人民政府城乡建设行政主管部门应当将绿色建筑的要求纳入建设工程质量和安全监督管理体系，
纳入或列入事项
-/
def check_70211215ceab_20 : Rule := ⟨.includeIn "建设工程质量和安全监督管理体系", "市、县（市）区人民政府城乡建设行政主管部门", "绿色建筑的要求"⟩
theorem rule_70211215ceab_20 (e : Evidence) :
    review check_70211215ceab_20 e = .missing ↔ gap check_70211215ceab_20 e :=
  gap_iff check_70211215ceab_20 e
example : tests check_70211215ceab_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e18f65f65
原文节选
第四十一条（节选）　市、县（市）区人民政府科技行政主管部门应当将绿色建筑关键技术列入科技研发的重点内容，
纳入或列入事项
-/
def check_70211215ceab_41 : Rule := ⟨.includeIn "科技研发的重点内容", "市、县（市）区人民政府科技行政主管部门", "绿色建筑关键技术"⟩
theorem rule_70211215ceab_41 (e : Evidence) :
    review check_70211215ceab_41 e = .missing ↔ gap check_70211215ceab_41 e :=
  gap_iff check_70211215ceab_41 e
example : tests check_70211215ceab_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第三条（节选）　市、县（市）区人民政府及其有关部门，应当将道路交通安全事故隐患治理、道路交通事故社会救助、道路交通安全宣传教育及道路智能交通建设、道路交通安全设施建设纳入道路交通安全管理规划，
纳入或列入事项
-/
def check_c8b59d605363_3 : Rule := ⟨.includeIn "道路交通安全管理规划", "市、县（市）区人民政府及其有关部门，", "道路交通安全事故隐患治理、道路交通事故社会救助、道路交通安全宣传教育及道路智能交通建设、道路交通安全设施建设"⟩
theorem rule_c8b59d605363_3 (e : Evidence) :
    review check_c8b59d605363_3 e = .missing ↔ gap check_c8b59d605363_3 e :=
  gap_iff check_c8b59d605363_3 e
example : tests check_c8b59d605363_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第六条（节选）　市、县（市）区人民政府应当将防震减灾工作纳入本级国民经济与社会发展规划，
纳入或列入事项
-/
def check_4c977261ece8_6 : Rule := ⟨.includeIn "本级国民经济与社会发展规划", "市、县（市）区人民政府", "防震减灾工作"⟩
theorem rule_4c977261ece8_6 (e : Evidence) :
    review check_4c977261ece8_6 e = .missing ↔ gap check_4c977261ece8_6 e :=
  gap_iff check_4c977261ece8_6 e
example : tests check_4c977261ece8_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第七条（节选）　市、县（市）区人民政府应当将防震减灾工作纳入年度目标考核，
纳入或列入事项
-/
def check_4c977261ece8_7 : Rule := ⟨.includeIn "年度目标考核", "市、县（市）区人民政府", "防震减灾工作"⟩
theorem rule_4c977261ece8_7 (e : Evidence) :
    review check_4c977261ece8_7 e = .missing ↔ gap check_4c977261ece8_7 e :=
  gap_iff check_4c977261ece8_7 e
example : tests check_4c977261ece8_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第三十二条（节选）　市、县（市）区、乡镇人民政府以及街道办事处应当建立健全地震应急救援协作联动机制，
建立与健全事项
-/
def check_4c977261ece8_32 : Rule := ⟨.both, "市、县（市）区、乡镇人民政府以及街道办事处", "地震应急救援协作联动机制"⟩
theorem rule_4c977261ece8_32 (e : Evidence) :
    review check_4c977261ece8_32 e = .missing ↔ gap check_4c977261ece8_32 e :=
  gap_iff check_4c977261ece8_32 e
example : tests check_4c977261ece8_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第三十四条（节选）　市、县（市）区人民政府应当建立地震灾害专业应急救援队伍，
建立或设立事项
-/
def check_4c977261ece8_34 : Rule := ⟨.establish, "市、县（市）区人民政府", "地震灾害专业应急救援队伍"⟩
theorem rule_4c977261ece8_34 (e : Evidence) :
    review check_4c977261ece8_34 e = .missing ↔ gap check_4c977261ece8_34 e :=
  gap_iff check_4c977261ece8_34 e
example : tests check_4c977261ece8_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
