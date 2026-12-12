import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第二十三条（节选）　市人民代表大会常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_85032ca7f8cb_23 : Rule := ⟨"市人民代表大会常务委员会会议审议法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_85032ca7f8cb_23 (e : Evidence) :
    review check_85032ca7f8cb_23 e = .met ↔ fulfilled check_85032ca7f8cb_23 e :=
  met_iff check_85032ca7f8cb_23 e
example : tests check_85032ca7f8cb_23 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第十条（节选）　市、县（市）区人民政府应当统筹规划、建设创业基地，
统筹职责核对
-/
def check_a9054735f30c_10 : Rule := ⟨"市、县（市）区人民政府", .coordination, "统筹", "规划、建设创业基地"⟩
theorem rule_a9054735f30c_10 (e : Evidence) :
    review check_a9054735f30c_10 e = .met ↔ fulfilled check_a9054735f30c_10 e :=
  met_iff check_a9054735f30c_10 e
example : tests check_a9054735f30c_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第十一条（节选）　公园建设应当统筹城市与山水林田湖草沙生命共同体，
统筹职责核对
-/
def check_d615cb1ded8d_11 : Rule := ⟨"公园建设", .coordination, "统筹", "城市与山水林田湖草沙生命共同体"⟩
theorem rule_d615cb1ded8d_11 (e : Evidence) :
    review check_d615cb1ded8d_11 e = .met ↔ fulfilled check_d615cb1ded8d_11 e :=
  met_iff check_d615cb1ded8d_11 e
example : tests check_d615cb1ded8d_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第八条（节选）　新闻媒体应当加强制止餐饮浪费、爱粮节粮等公益广告宣传，
加强工作力度核对
-/
def check_19c55b744c7d_8 : Rule := ⟨"新闻媒体", .strengthen, "加强", "制止餐饮浪费、爱粮节粮等公益广告宣传"⟩
theorem rule_19c55b744c7d_8 (e : Evidence) :
    review check_19c55b744c7d_8 e = .met ↔ fulfilled check_19c55b744c7d_8 e :=
  met_iff check_19c55b744c7d_8 e
example : tests check_19c55b744c7d_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b18f472a518c
原文节选
第四十条（节选）　市、县（市）区人民政府及其有关部门，应当配合民用机场管理机构，
配合职责核对
-/
def check_c18dfeedc321_40 : Rule := ⟨"市、县（市）区人民政府及其有关部门，", .assistance, "配合", "民用机场管理机构"⟩
theorem rule_c18dfeedc321_40 (e : Evidence) :
    review check_c18dfeedc321_40 e = .met ↔ fulfilled check_c18dfeedc321_40 e :=
  met_iff check_c18dfeedc321_40 e
example : tests check_c18dfeedc321_40 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197521e9dd929e4
原文节选
第四十二条（节选）　所在地物业服务企业应当协助城市供水单位做好防涝、防火、防盗、防鼠、防漏电、防破坏等工作。
协助职责核对
-/
def check_26073ceee461_42 : Rule := ⟨"所在地物业服务企业", .assistance, "协助", "城市供水单位做好防涝、防火、防盗、防鼠、防漏电、防破坏等工作"⟩
theorem rule_26073ceee461_42 (e : Evidence) :
    review check_26073ceee461_42 e = .met ↔ fulfilled check_26073ceee461_42 e :=
  met_iff check_26073ceee461_42 e
example : tests check_26073ceee461_42 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第八条（节选）　市、县（市）人民政府应当组织有关部门定期开展城市体检工作。
组织职责核对
-/
def check_efbf6f3cbffc_8 : Rule := ⟨"市、县（市）人民政府", .coordination, "组织", "有关部门定期开展城市体检工作"⟩
theorem rule_efbf6f3cbffc_8 (e : Evidence) :
    review check_efbf6f3cbffc_8 e = .met ↔ fulfilled check_efbf6f3cbffc_8 e :=
  met_iff check_efbf6f3cbffc_8 e
example : tests check_efbf6f3cbffc_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第十条（节选）　编制城市更新专项规划、片区策划、项目实施方案应当加强城市设计和建筑设计管理，
加强工作力度核对
-/
def check_efbf6f3cbffc_10 : Rule := ⟨"编制城市更新专项规划、片区策划、项目实施方案", .strengthen, "加强", "城市设计和建筑设计管理"⟩
theorem rule_efbf6f3cbffc_10 (e : Evidence) :
    review check_efbf6f3cbffc_10 e = .met ↔ fulfilled check_efbf6f3cbffc_10 e :=
  met_iff check_efbf6f3cbffc_10 e
example : tests check_efbf6f3cbffc_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa28f39f927a2
原文节选
第十八条（节选）　节约用水设施投入使用后，应当加强维护管理，
加强工作力度核对
-/
def check_218386b4a27e_18 : Rule := ⟨"节约用水设施投入使用后，", .strengthen, "加强", "维护管理"⟩
theorem rule_218386b4a27e_18 (e : Evidence) :
    review check_218386b4a27e_18 e = .met ↔ fulfilled check_218386b4a27e_18 e :=
  met_iff check_218386b4a27e_18 e
example : tests check_218386b4a27e_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第七条（节选）　有关部门以及报刊、广播、电视、互联网等媒体，应当加强城市轨道交通安全、文明出行的公益宣传。
加强工作力度核对
-/
def check_e1d4b77b5a38_7 : Rule := ⟨"有关部门以及报刊、广播、电视、互联网等媒体，", .strengthen, "加强", "城市轨道交通安全、文明出行的公益宣传"⟩
theorem rule_e1d4b77b5a38_7 (e : Evidence) :
    review check_e1d4b77b5a38_7 e = .met ↔ fulfilled check_e1d4b77b5a38_7 e :=
  met_iff check_e1d4b77b5a38_7 e
example : tests check_e1d4b77b5a38_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第八条（节选）　市、县（市）发展和改革部门应当会同有关部门依据集中供热等专项规划编制热电联产规划，
会同职责核对
-/
def check_ee7cbd50941c_8 : Rule := ⟨"市、县（市）发展和改革部门", .coordination, "会同有关部门", "依据集中供热等专项规划编制热电联产规划"⟩
theorem rule_ee7cbd50941c_8 (e : Evidence) :
    review check_ee7cbd50941c_8 e = .met ↔ fulfilled check_ee7cbd50941c_8 e :=
  met_iff check_ee7cbd50941c_8 e
example : tests check_ee7cbd50941c_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第六条（节选）　市、县（市）区人民政府应当鼓励、支持市容和环境卫生科学研究与技术开发，
鼓励支持职责核对
-/
def check_de04d8fbddfd_6 : Rule := ⟨"市、县（市）区人民政府", .combined, "鼓励、支持", "市容和环境卫生科学研究与技术开发"⟩
theorem rule_de04d8fbddfd_6 (e : Evidence) :
    review check_de04d8fbddfd_6 e = .met ↔ fulfilled check_de04d8fbddfd_6 e :=
  met_iff check_de04d8fbddfd_6 e
example : tests check_de04d8fbddfd_6 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市智能网联汽车应用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194da0584e162e1
原文节选
第二十二条（节选）　市、县（市）区人民政府应当统筹规划建设智能网联汽车、功能型无人车通用的通信设施、感知设施、计算设施等车路协同基础设施，
统筹职责核对
-/
def check_58d4255729b2_22 : Rule := ⟨"市、县（市）区人民政府", .coordination, "统筹", "规划建设智能网联汽车、功能型无人车通用的通信设施、感知设施、计算设施等车路协同基础设施"⟩
theorem rule_58d4255729b2_22 (e : Evidence) :
    review check_58d4255729b2_22 e = .met ↔ fulfilled check_58d4255729b2_22 e :=
  met_iff check_58d4255729b2_22 e
example : tests check_58d4255729b2_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第六条（节选）　有关部门、新闻媒体应当加强河道管理和保护的宣传，
加强工作力度核对
-/
def check_537a7c9d3a5a_6 : Rule := ⟨"有关部门、新闻媒体", .strengthen, "加强", "河道管理和保护的宣传"⟩
theorem rule_537a7c9d3a5a_6 (e : Evidence) :
    review check_537a7c9d3a5a_6 e = .met ↔ fulfilled check_537a7c9d3a5a_6 e :=
  met_iff check_537a7c9d3a5a_6 e
example : tests check_537a7c9d3a5a_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第十六条（节选）　市、县（市）区人民政府应当支持仲裁机构依法开展知识产权纠纷仲裁，
支持职责核对
-/
def check_f5d3abf38a96_16 : Rule := ⟨"市、县（市）区人民政府", .assistance, "支持", "仲裁机构依法开展知识产权纠纷仲裁"⟩
theorem rule_f5d3abf38a96_16 (e : Evidence) :
    review check_f5d3abf38a96_16 e = .met ↔ fulfilled check_f5d3abf38a96_16 e :=
  met_iff check_f5d3abf38a96_16 e
example : tests check_f5d3abf38a96_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第二十二条（节选）　市、县（市）区、乡镇人民政府应当推动建立基层科普组织动员体系，
推动职责核对
-/
def check_b98b59b26b32_22 : Rule := ⟨"市、县（市）区、乡镇人民政府", .promotion, "推动", "建立基层科普组织动员体系"⟩
theorem rule_b98b59b26b32_22 (e : Evidence) :
    review check_b98b59b26b32_22 e = .met ↔ fulfilled check_b98b59b26b32_22 e :=
  met_iff check_b98b59b26b32_22 e
example : tests check_b98b59b26b32_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第十三条（节选）　市、县（市）区人民政府应当支持合作共建科学研究、技术创新、成果转化和研发服务的新型研发机构，
支持职责核对
-/
def check_9f4cb42d018c_13 : Rule := ⟨"市、县（市）区人民政府", .assistance, "支持", "合作共建科学研究、技术创新、成果转化和研发服务的新型研发机构"⟩
theorem rule_9f4cb42d018c_13 (e : Evidence) :
    review check_9f4cb42d018c_13 e = .met ↔ fulfilled check_9f4cb42d018c_13 e :=
  met_iff check_9f4cb42d018c_13 e
example : tests check_9f4cb42d018c_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第二十一条（节选）　市、县（市）区人民政府应当支持科技服务机构和技术经理人队伍建设，
支持职责核对
-/
def check_9f4cb42d018c_21 : Rule := ⟨"市、县（市）区人民政府", .assistance, "支持", "科技服务机构和技术经理人队伍建设"⟩
theorem rule_9f4cb42d018c_21 (e : Evidence) :
    review check_9f4cb42d018c_21 e = .met ↔ fulfilled check_9f4cb42d018c_21 e :=
  met_iff check_9f4cb42d018c_21 e
example : tests check_9f4cb42d018c_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第三十七条（节选）　市、县（市）区人民政府应当引导高等院校、科研院所等创新主体转化自主创新成果知识产权，
引导职责核对
-/
def check_9f4cb42d018c_37 : Rule := ⟨"市、县（市）区人民政府", .promotion, "引导", "高等院校、科研院所等创新主体转化自主创新成果知识产权"⟩
theorem rule_9f4cb42d018c_37 (e : Evidence) :
    review check_9f4cb42d018c_37 e = .met ↔ fulfilled check_9f4cb42d018c_37 e :=
  met_iff check_9f4cb42d018c_37 e
example : tests check_9f4cb42d018c_37 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第四十二条（节选）　市、县（市）区人民政府应当推进产业投资项目承诺制审批，
推进职责核对
-/
def check_9f4cb42d018c_42 : Rule := ⟨"市、县（市）区人民政府", .promotion, "推进", "产业投资项目承诺制审批"⟩
theorem rule_9f4cb42d018c_42 (e : Evidence) :
    review check_9f4cb42d018c_42 e = .met ↔ fulfilled check_9f4cb42d018c_42 e :=
  met_iff check_9f4cb42d018c_42 e
example : tests check_9f4cb42d018c_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第五条（节选）　市、县（市）区人民政府、有关部门、企业事业组织，应当加强统计工作的领导和监督，
加强工作力度核对
-/
def check_5a98621ecafb_5 : Rule := ⟨"市、县（市）区人民政府、有关部门、企业事业组织，", .strengthen, "加强", "统计工作的领导和监督"⟩
theorem rule_5a98621ecafb_5 (e : Evidence) :
    review check_5a98621ecafb_5 e = .met ↔ fulfilled check_5a98621ecafb_5 e :=
  met_iff check_5a98621ecafb_5 e
example : tests check_5a98621ecafb_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第二十三条（节选）　市、县（市）区农业农村部门应当配合做好饮用水水源保护区农业面源污染防治工作；
配合职责核对
-/
def check_a377b3df02c0_23 : Rule := ⟨"市、县（市）区农业农村部门", .assistance, "配合", "做好饮用水水源保护区农业面源污染防治工作"⟩
theorem rule_a377b3df02c0_23 (e : Evidence) :
    review check_a377b3df02c0_23 e = .met ↔ fulfilled check_a377b3df02c0_23 e :=
  met_iff check_a377b3df02c0_23 e
example : tests check_a377b3df02c0_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第二十七条（节选）　市、县（市）区人民政府应当组织有关部门监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况。
组织职责核对
-/
def check_a377b3df02c0_27 : Rule := ⟨"市、县（市）区人民政府", .coordination, "组织", "有关部门监测、评估本行政区域内饮用水水源、供水单位供水和用户水龙头出水的水质等饮用水安全状况"⟩
theorem rule_a377b3df02c0_27 (e : Evidence) :
    review check_a377b3df02c0_27 e = .met ↔ fulfilled check_a377b3df02c0_27 e :=
  met_iff check_a377b3df02c0_27 e
example : tests check_a377b3df02c0_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
