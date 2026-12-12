import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第十六条（节选）　村民委员会、居民委员会应当协助对本区域内老年人的健康状况、家庭情况和服务需求等进行调查；
协助职责核对
-/
def check_43f60a68e5f4_16 : Rule := ⟨"村民委员会、居民委员会", .assistance, "协助", "对本区域内老年人的健康状况、家庭情况和服务需求等进行调查"⟩
theorem rule_43f60a68e5f4_16 (e : Evidence) :
    review check_43f60a68e5f4_16 e = .met ↔ fulfilled check_43f60a68e5f4_16 e :=
  met_iff check_43f60a68e5f4_16 e
example : tests check_43f60a68e5f4_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第三十一条（节选）　市、县级人民政府应当组织水行政、农业农村、气象、供电、水文等有关部门和单位，
组织职责核对
-/
def check_c03a27a1bde6_31 : Rule := ⟨"市、县级人民政府", .coordination, "组织", "水行政、农业农村、气象、供电、水文等有关部门和单位"⟩
theorem rule_c03a27a1bde6_31 (e : Evidence) :
    review check_c03a27a1bde6_31 e = .met ↔ fulfilled check_c03a27a1bde6_31 e :=
  met_iff check_c03a27a1bde6_31 e
example : tests check_c03a27a1bde6_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第三十八条（节选）　负责农田水利工程运行维护的单位和个人应当加强对农田水利工程的日常巡查、维修和养护，
加强工作力度核对
-/
def check_c03a27a1bde6_38 : Rule := ⟨"负责农田水利工程运行维护的单位和个人", .strengthen, "加强", "对农田水利工程的日常巡查、维修和养护"⟩
theorem rule_c03a27a1bde6_38 (e : Evidence) :
    review check_c03a27a1bde6_38 e = .met ↔ fulfilled check_c03a27a1bde6_38 e :=
  met_iff check_c03a27a1bde6_38 e
example : tests check_c03a27a1bde6_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第十七条（节选）　新建、改建、扩建工程项目涉及城市供水工程的，用水建设方案应当征求城市供水、卫生健康、水行政主管部门及供水单位意见。
征求职责核对
-/
def check_08883c70dd4b_17 : Rule := ⟨"新建、改建、扩建工程项目涉及城市供水工程的，用水建设方案", .procedure, "征求", "城市供水、卫生健康、水行政主管部门及供水单位意见"⟩
theorem rule_08883c70dd4b_17 (e : Evidence) :
    review check_08883c70dd4b_17 e = .met ↔ fulfilled check_08883c70dd4b_17 e :=
  met_iff check_08883c70dd4b_17 e
example : tests check_08883c70dd4b_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第七条（节选）　市、县级人民政府以及有关部门、新闻媒体应当加强海绵城市建设宣传，
加强工作力度核对
-/
def check_a9f786702985_7 : Rule := ⟨"市、县级人民政府以及有关部门、新闻媒体", .strengthen, "加强", "海绵城市建设宣传"⟩
theorem rule_a9f786702985_7 (e : Evidence) :
    review check_a9f786702985_7 e = .met ↔ fulfilled check_a9f786702985_7 e :=
  met_iff check_a9f786702985_7 e
example : tests check_a9f786702985_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第二十五条（节选）　城市管理、住房城乡建设、水行政等相关部门应当加强海绵城市建设联合监督检查，
加强工作力度核对
-/
def check_a9f786702985_25 : Rule := ⟨"城市管理、住房城乡建设、水行政等相关部门", .strengthen, "加强", "海绵城市建设联合监督检查"⟩
theorem rule_a9f786702985_25 (e : Evidence) :
    review check_a9f786702985_25 e = .met ↔ fulfilled check_a9f786702985_25 e :=
  met_iff check_a9f786702985_25 e
example : tests check_a9f786702985_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第二十九条（节选）　市、县级爱卫会应当组织开展控制吸烟工作，
组织开展职责核对
-/
def check_2373aea15ba2_29 : Rule := ⟨"市、县级爱卫会", .combined, "组织开展", "控制吸烟工作"⟩
theorem rule_2373aea15ba2_29 (e : Evidence) :
    review check_2373aea15ba2_29 e = .met ↔ fulfilled check_2373aea15ba2_29 e :=
  met_iff check_2373aea15ba2_29 e
example : tests check_2373aea15ba2_29 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第六条（节选）　价格主管部门应当会同有关部门积极探索建立农业农村用水价格调控机制，
会同职责核对
-/
def check_3c866d3e024b_6 : Rule := ⟨"价格主管部门", .coordination, "会同有关部门", "积极探索建立农业农村用水价格调控机制"⟩
theorem rule_3c866d3e024b_6 (e : Evidence) :
    review check_3c866d3e024b_6 e = .met ↔ fulfilled check_3c866d3e024b_6 e :=
  met_iff check_3c866d3e024b_6 e
example : tests check_3c866d3e024b_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第三十八条（节选）　园林和公共消防给水设施产权人，应当加强给水设施管理，
加强工作力度核对
-/
def check_3c866d3e024b_38 : Rule := ⟨"园林和公共消防给水设施产权人，", .strengthen, "加强", "给水设施管理"⟩
theorem rule_3c866d3e024b_38 (e : Evidence) :
    review check_3c866d3e024b_38 e = .met ↔ fulfilled check_3c866d3e024b_38 e :=
  met_iff check_3c866d3e024b_38 e
example : tests check_3c866d3e024b_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《衡水湖水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a7177ae60854
原文节选
第七条（节选）　市、有关县级人民政府应当加大衡水湖水质保护投入，
加强工作力度核对
-/
def check_d15d64d8fec7_7 : Rule := ⟨"市、有关县级人民政府", .strengthen, "加大", "衡水湖水质保护投入"⟩
theorem rule_d15d64d8fec7_7 (e : Evidence) :
    review check_d15d64d8fec7_7 e = .met ↔ fulfilled check_d15d64d8fec7_7 e :=
  met_iff check_d15d64d8fec7_7 e
example : tests check_d15d64d8fec7_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
