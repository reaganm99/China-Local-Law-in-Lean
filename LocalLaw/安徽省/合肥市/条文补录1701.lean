import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《合肥市三河历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dda0a41c69
原文节选
第十三条（节选）　三河镇人民政府应当加强水乡生态保护和水环境治理工作，
加强工作
-/
def check_bc246a44de47_13 : Rule := ⟨"三河镇人民政府", .strengthen, "水乡生态保护和水环境治理工作"⟩
theorem rule_bc246a44de47_13 (e : Evidence) :
    review check_bc246a44de47_13 e = .missing ↔ gap check_bc246a44de47_13 e :=
  gap_iff check_bc246a44de47_13 e
example : tests check_bc246a44de47_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第三条（节选）　市、县（市）区人民政府应当加强对优化营商环境工作的领导，
加强工作
-/
def check_b99e924cb398_3 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对优化营商环境工作的领导"⟩
theorem rule_b99e924cb398_3 (e : Evidence) :
    review check_b99e924cb398_3 e = .missing ↔ gap check_b99e924cb398_3 e :=
  gap_iff check_b99e924cb398_3 e
example : tests check_b99e924cb398_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第七条（节选）　市、县（市）区人民政府及其有关部门应当加强优化营商环境有关法律、法规和政策措施的宣传，
加强工作
-/
def check_b99e924cb398_7 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .strengthen, "优化营商环境有关法律、法规和政策措施的宣传"⟩
theorem rule_b99e924cb398_7 (e : Evidence) :
    review check_b99e924cb398_7 e = .missing ↔ gap check_b99e924cb398_7 e :=
  gap_iff check_b99e924cb398_7 e
example : tests check_b99e924cb398_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a1f5ad167e9
原文节选
第三十六条（节选）　市、县（市）区人民政府及其有关部门应当加强场景建设，
加强工作
-/
def check_b99e924cb398_36 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .strengthen, "场景建设"⟩
theorem rule_b99e924cb398_36 (e : Evidence) :
    review check_b99e924cb398_36 e = .missing ↔ gap check_b99e924cb398_36 e :=
  gap_iff check_b99e924cb398_36 e
example : tests check_b99e924cb398_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第四条（节选）　市、县（市）区人民政府应当加强对住宅小区物业管理工作的领导，
加强工作
-/
def check_acefd529c497_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对住宅小区物业管理工作的领导"⟩
theorem rule_acefd529c497_4 (e : Evidence) :
    review check_acefd529c497_4 e = .missing ↔ gap check_acefd529c497_4 e :=
  gap_iff check_acefd529c497_4 e
example : tests check_acefd529c497_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第三十六条（节选）　市、县（市）区人民政府应当加强对侵害民营经济组织合法权益行为的监督，
加强工作
-/
def check_a9054735f30c_36 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对侵害民营经济组织合法权益行为的监督"⟩
theorem rule_a9054735f30c_36 (e : Evidence) :
    review check_a9054735f30c_36 e = .missing ↔ gap check_a9054735f30c_36 e :=
  gap_iff check_a9054735f30c_36 e
example : tests check_a9054735f30c_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市全民健身场地设施条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932d5dceca5a14
原文节选
第五条（节选）　市、县（市）区人民政府应当加强对全民健身场地设施建设和管理工作的组织领导，
加强工作
-/
def check_f42f52b7c44c_5 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "对全民健身场地设施建设和管理工作的组织领导"⟩
theorem rule_f42f52b7c44c_5 (e : Evidence) :
    review check_f42f52b7c44c_5 e = .missing ↔ gap check_f42f52b7c44c_5 e :=
  gap_iff check_f42f52b7c44c_5 e
example : tests check_f42f52b7c44c_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市公园条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf2add86046
原文节选
第六条（节选）　市林业和园林部门应当组织编制公园名录，
组织活动
-/
def check_d615cb1ded8d_6 : Rule := ⟨"市林业和园林部门", .organize, "编制公园名录"⟩
theorem rule_d615cb1ded8d_6 (e : Evidence) :
    review check_d615cb1ded8d_6 e = .missing ↔ gap check_d615cb1ded8d_6 e :=
  gap_iff check_d615cb1ded8d_6 e
example : tests check_d615cb1ded8d_6 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第七条（节选）　市、县（市）区人民政府及其有关部门应当加强制止餐饮浪费宣传工作，
加强工作
-/
def check_19c55b744c7d_7 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .strengthen, "制止餐饮浪费宣传工作"⟩
theorem rule_19c55b744c7d_7 (e : Evidence) :
    review check_19c55b744c7d_7 e = .missing ↔ gap check_19c55b744c7d_7 e :=
  gap_iff check_19c55b744c7d_7 e
example : tests check_19c55b744c7d_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第四条（节选）　市、县（市）区人民政府应当加强组织领导，
加强工作
-/
def check_982f50e8f9d3_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "组织领导"⟩
theorem rule_982f50e8f9d3_4 (e : Evidence) :
    review check_982f50e8f9d3_4 e = .missing ↔ gap check_982f50e8f9d3_4 e :=
  gap_iff check_982f50e8f9d3_4 e
example : tests check_982f50e8f9d3_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e14d122632
原文节选
第八条（节选）　县（市）区古树名木保护主管部门应当组织开展古树后备资源的鉴定、认定及公布工作。
组织开展活动
-/
def check_982f50e8f9d3_8 : Rule := ⟨"县（市）区古树名木保护主管部门", .organizeConduct, "古树后备资源的鉴定、认定及公布工作"⟩
theorem rule_982f50e8f9d3_8 (e : Evidence) :
    review check_982f50e8f9d3_8 e = .missing ↔ gap check_982f50e8f9d3_8 e :=
  gap_iff check_982f50e8f9d3_8 e
example : tests check_982f50e8f9d3_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第十五条（节选）　居家养老服务机构应当加强对从业人员的职业道德教育和服务技能培训，
加强工作
-/
def check_de787ca0874e_15 : Rule := ⟨"居家养老服务机构", .strengthen, "对从业人员的职业道德教育和服务技能培训"⟩
theorem rule_de787ca0874e_15 (e : Evidence) :
    review check_de787ca0874e_15 e = .missing ↔ gap check_de787ca0874e_15 e :=
  gap_iff check_de787ca0874e_15 e
example : tests check_de787ca0874e_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第七条（节选）　市、县（市）区人民政府以及有关部门应当加强市容和环境卫生管理方面法律、法规的宣传教育工作，
加强工作
-/
def check_de04d8fbddfd_7 : Rule := ⟨"市、县（市）区人民政府以及有关部门", .strengthen, "市容和环境卫生管理方面法律、法规的宣传教育工作"⟩
theorem rule_de04d8fbddfd_7 (e : Evidence) :
    review check_de04d8fbddfd_7 e = .missing ↔ gap check_de04d8fbddfd_7 e :=
  gap_iff check_de04d8fbddfd_7 e
example : tests check_de04d8fbddfd_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第二十九条（节选）　市、县（市）区人民政府应当组织城市管理、公安、生态环境、城乡建设、交通运输、住房保障和房产管理等部门建立建筑垃圾处理联合执法工作机制，
组织活动
-/
def check_5a8f058c4f93_29 : Rule := ⟨"市、县（市）区人民政府", .organize, "城市管理、公安、生态环境、城乡建设、交通运输、住房保障和房产管理等部门建立建筑垃圾处理联合执法工作机制"⟩
theorem rule_5a8f058c4f93_29 (e : Evidence) :
    review check_5a8f058c4f93_29 e = .missing ↔ gap check_5a8f058c4f93_29 e :=
  gap_iff check_5a8f058c4f93_29 e
example : tests check_5a8f058c4f93_29 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
原文节选
第五条（节选）　市、县（市）区人民政府及其有关部门应当加强机动车和非道路移动机械排放污染防治有关法律法规的宣传教育，
加强工作
-/
def check_9fa3009e1518_5 : Rule := ⟨"市、县（市）区人民政府及其有关部门", .strengthen, "机动车和非道路移动机械排放污染防治有关法律法规的宣传教育"⟩
theorem rule_9fa3009e1518_5 (e : Evidence) :
    review check_9fa3009e1518_5 e = .missing ↔ gap check_9fa3009e1518_5 e :=
  gap_iff check_9fa3009e1518_5 e
example : tests check_9fa3009e1518_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第十条（节选）　市、县（市）区、开发区排水管理机构应当组织编制辖区排水专项规划，
组织活动
-/
def check_9dc5c5065217_10 : Rule := ⟨"市、县（市）区、开发区排水管理机构", .organize, "编制辖区排水专项规划"⟩
theorem rule_9dc5c5065217_10 (e : Evidence) :
    review check_9dc5c5065217_10 e = .missing ↔ gap check_9dc5c5065217_10 e :=
  gap_iff check_9dc5c5065217_10 e
example : tests check_9dc5c5065217_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第四十八条（节选）　市、县（市）区人民政府应当组织编制水污染事故处理应急预案。
组织活动
-/
def check_9dc5c5065217_48 : Rule := ⟨"市、县（市）区人民政府", .organize, "编制水污染事故处理应急预案"⟩
theorem rule_9dc5c5065217_48 (e : Evidence) :
    review check_9dc5c5065217_48 e = .missing ↔ gap check_9dc5c5065217_48 e :=
  gap_iff check_9dc5c5065217_48 e
example : tests check_9dc5c5065217_48 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《合肥市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ced99bd4024
原文节选
第二十六条（节选）　市、县（市）区生态环境、农业农村等有关部门应当加强农业面源污染防治；
加强工作
-/
def check_537a7c9d3a5a_26 : Rule := ⟨"市、县（市）区生态环境、农业农村等有关部门", .strengthen, "农业面源污染防治"⟩
theorem rule_537a7c9d3a5a_26 (e : Evidence) :
    review check_537a7c9d3a5a_26 e = .missing ↔ gap check_537a7c9d3a5a_26 e :=
  gap_iff check_537a7c9d3a5a_26 e
example : tests check_537a7c9d3a5a_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第四条（节选）　市、县（市）区人民政府应当加强知识产权保护与促进工作的领导，
加强工作
-/
def check_f5d3abf38a96_4 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "知识产权保护与促进工作的领导"⟩
theorem rule_f5d3abf38a96_4 (e : Evidence) :
    review check_f5d3abf38a96_4 e = .missing ↔ gap check_f5d3abf38a96_4 e :=
  gap_iff check_f5d3abf38a96_4 e
example : tests check_f5d3abf38a96_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第六条（节选）　市、县（市）区人民政府应当加强知识产权法律、法规的宣传与普及教育，
加强工作
-/
def check_f5d3abf38a96_6 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "知识产权法律、法规的宣传与普及教育"⟩
theorem rule_f5d3abf38a96_6 (e : Evidence) :
    review check_f5d3abf38a96_6 e = .missing ↔ gap check_f5d3abf38a96_6 e :=
  gap_iff check_f5d3abf38a96_6 e
example : tests check_f5d3abf38a96_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第十三条（节选）　市、县（市）区人民政府应当实施长三角区域知识产权保护联动工作机制，
实施事项
-/
def check_f5d3abf38a96_13 : Rule := ⟨"市、县（市）区人民政府", .implement, "长三角区域知识产权保护联动工作机制"⟩
theorem rule_f5d3abf38a96_13 (e : Evidence) :
    review check_f5d3abf38a96_13 e = .missing ↔ gap check_f5d3abf38a96_13 e :=
  gap_iff check_f5d3abf38a96_13 e
example : tests check_f5d3abf38a96_13 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《合肥市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190819565032205
原文节选
第二十八条（节选）　市、县（市）区知识产权主管部门、有关部门应当开展专利转化运用精准对接服务。
开展活动
-/
def check_f5d3abf38a96_28 : Rule := ⟨"市、县（市）区知识产权主管部门、有关部门", .conduct, "专利转化运用精准对接服务"⟩
theorem rule_f5d3abf38a96_28 (e : Evidence) :
    review check_f5d3abf38a96_28 e = .missing ↔ gap check_f5d3abf38a96_28 e :=
  gap_iff check_f5d3abf38a96_28 e
example : tests check_f5d3abf38a96_28 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《合肥市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dcf28f1849e4
原文节选
第二十条（节选）　市、县（市）区人民政府应当加强科普场馆、科普基地等基础设施建设，
加强工作
-/
def check_b98b59b26b32_20 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "科普场馆、科普基地等基础设施建设"⟩
theorem rule_b98b59b26b32_20 (e : Evidence) :
    review check_b98b59b26b32_20 e = .missing ↔ gap check_b98b59b26b32_20 e :=
  gap_iff check_b98b59b26b32_20 e
example : tests check_b98b59b26b32_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第三十五条（节选）　市、县（市）区人民政府应当加强融资服务平台建设，
加强工作
-/
def check_9f4cb42d018c_35 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "融资服务平台建设"⟩
theorem rule_9f4cb42d018c_35 (e : Evidence) :
    review check_9f4cb42d018c_35 e = .missing ↔ gap check_9f4cb42d018c_35 e :=
  gap_iff check_9f4cb42d018c_35 e
example : tests check_9f4cb42d018c_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b4b048703ab
原文节选
第四十七条（节选）　市、县（市）区人民政府应当加强科学普及工作。
加强工作
-/
def check_9f4cb42d018c_47 : Rule := ⟨"市、县（市）区人民政府", .strengthen, "科学普及工作"⟩
theorem rule_9f4cb42d018c_47 (e : Evidence) :
    review check_9f4cb42d018c_47 e = .missing ↔ gap check_9f4cb42d018c_47 e :=
  gap_iff check_9f4cb42d018c_47 e
example : tests check_9f4cb42d018c_47 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第二十四条（节选）　市、县（市）区人民政府应当组织地震、城乡建设、国土资源、水利、房产等部门，
组织活动
-/
def check_4c977261ece8_24 : Rule := ⟨"市、县（市）区人民政府", .organize, "地震、城乡建设、国土资源、水利、房产等部门"⟩
theorem rule_4c977261ece8_24 (e : Evidence) :
    review check_4c977261ece8_24 e = .missing ↔ gap check_4c977261ece8_24 e :=
  gap_iff check_4c977261ece8_24 e
example : tests check_4c977261ece8_24 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《合肥市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca98ba0b12
原文节选
第三十八条（节选）　市、县（市）区人民政府卫生、食品药品监督、工商、质监、物价等部门应当加强对抗震救灾所需的食品、药品、建筑材料等物资的质量、价格的监督检查；
加强工作
-/
def check_4c977261ece8_38 : Rule := ⟨"市、县（市）区人民政府卫生、食品药品监督、工商、质监、物价等部门", .strengthen, "对抗震救灾所需的食品、药品、建筑材料等物资的质量、价格的监督检查"⟩
theorem rule_4c977261ece8_38 (e : Evidence) :
    review check_4c977261ece8_38 e = .missing ↔ gap check_4c977261ece8_38 e :=
  gap_iff check_4c977261ece8_38 e
example : tests check_4c977261ece8_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《合肥市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa293e9742bbb
原文节选
第二十一条（节选）　市、县（市）自然资源和规划部门应当加强对饮用水水源保护区内建设项目的规划管理。
加强工作
-/
def check_a377b3df02c0_21 : Rule := ⟨"市、县（市）自然资源和规划部门", .strengthen, "对饮用水水源保护区内建设项目的规划管理"⟩
theorem rule_a377b3df02c0_21 (e : Evidence) :
    review check_a377b3df02c0_21 e = .missing ↔ gap check_a377b3df02c0_21 e :=
  gap_iff check_a377b3df02c0_21 e
example : tests check_a377b3df02c0_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
