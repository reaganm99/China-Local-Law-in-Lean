import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《聊城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a104f56dd2f21
原文节选
第三十一条（节选）　新建住宅小区交房后的首个采暖供热期，建设单位应当会同供热企业对小区内供热设施进行联合试运调试，
会同职责核对
-/
def check_4e48627bf47d_31 : Rule := ⟨"新建住宅小区交房后的首个采暖供热期，建设单位", .coordination, "会同", "供热企业对小区内供热设施进行联合试运调试"⟩
theorem rule_4e48627bf47d_31 (e : Evidence) :
    review check_4e48627bf47d_31 e = .met ↔ fulfilled check_4e48627bf47d_31 e :=
  met_iff check_4e48627bf47d_31 e
example : tests check_4e48627bf47d_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第十五条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_8cc1596624e5_15 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_8cc1596624e5_15 (e : Evidence) :
    review check_8cc1596624e5_15 e = .met ↔ fulfilled check_8cc1596624e5_15 e :=
  met_iff check_8cc1596624e5_15 e
example : tests check_8cc1596624e5_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
原文节选
第二十八条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_8cc1596624e5_28 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_8cc1596624e5_28 (e : Evidence) :
    review check_8cc1596624e5_28 e = .met ↔ fulfilled check_8cc1596624e5_28 e :=
  met_iff check_8cc1596624e5_28 e
example : tests check_8cc1596624e5_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第六条（节选）　新闻媒体应当加强对网格化服务管理工作的宣传，
加强工作力度核对
-/
def check_2e5a840703cc_6 : Rule := ⟨"新闻媒体", .strengthen, "加强", "对网格化服务管理工作的宣传"⟩
theorem rule_2e5a840703cc_6 (e : Evidence) :
    review check_2e5a840703cc_6 e = .met ↔ fulfilled check_2e5a840703cc_6 e :=
  met_iff check_2e5a840703cc_6 e
example : tests check_2e5a840703cc_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《聊城市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f537105113e
原文节选
第十七条（节选）　市、县（市、区）、乡镇（街道）网格化服务管理机构，应当加强对本辖区网格化服务管理事项的组织协调、指挥调度、联动处置、跟踪反馈和监督检查。
加强工作力度核对
-/
def check_2e5a840703cc_17 : Rule := ⟨"市、县（市、区）、乡镇（街道）网格化服务管理机构，", .strengthen, "加强", "对本辖区网格化服务管理事项的组织协调、指挥调度、联动处置、跟踪反馈和监督检查"⟩
theorem rule_2e5a840703cc_17 (e : Evidence) :
    review check_2e5a840703cc_17 e = .met ↔ fulfilled check_2e5a840703cc_17 e :=
  met_iff check_2e5a840703cc_17 e
example : tests check_2e5a840703cc_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第十七条（节选）　在大气污染防治重点区域和重污染天气集中出现的采暖季节，市、县（市、区）人民政府应当组织推行错峰生产制度。
组织职责核对
-/
def check_f51297b3b9c9_17 : Rule := ⟨"在大气污染防治重点区域和重污染天气集中出现的采暖季节，市、县（市、区）人民政府", .coordination, "组织", "推行错峰生产制度"⟩
theorem rule_f51297b3b9c9_17 (e : Evidence) :
    review check_f51297b3b9c9_17 e = .met ↔ fulfilled check_f51297b3b9c9_17 e :=
  met_iff check_f51297b3b9c9_17 e
example : tests check_f51297b3b9c9_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《聊城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0242d901c6ace
原文节选
第二十六条（节选）　火电、焦化、制药、钢铁、建材等粉尘和气态污染物排放企业，应当强化大气污染治理，
加强工作力度核对
-/
def check_f51297b3b9c9_26 : Rule := ⟨"火电、焦化、制药、钢铁、建材等粉尘和气态污染物排放企业，", .strengthen, "强化", "大气污染治理"⟩
theorem rule_f51297b3b9c9_26 (e : Evidence) :
    review check_f51297b3b9c9_26 e = .met ↔ fulfilled check_f51297b3b9c9_26 e :=
  met_iff check_f51297b3b9c9_26 e
example : tests check_f51297b3b9c9_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《聊城市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0244aff346b03
原文节选
第二十二条（节选）　市、大运河沿线县（市、区）人民政府应当统筹各类财政资金，
统筹职责核对
-/
def check_3f97e241c666_22 : Rule := ⟨"市、大运河沿线县（市、区）人民政府", .coordination, "统筹", "各类财政资金"⟩
theorem rule_3f97e241c666_22 (e : Evidence) :
    review check_3f97e241c666_22 e = .met ↔ fulfilled check_3f97e241c666_22 e :=
  met_iff check_3f97e241c666_22 e
example : tests check_3f97e241c666_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第五条（节选）　市、县（市、区）应当加强对精神文明建设工作的组织领导，
加强工作力度核对
-/
def check_fe26c23acc48_5 : Rule := ⟨"市、县（市、区）", .strengthen, "加强", "对精神文明建设工作的组织领导"⟩
theorem rule_fe26c23acc48_5 (e : Evidence) :
    review check_fe26c23acc48_5 e = .met ↔ fulfilled check_fe26c23acc48_5 e :=
  met_iff check_fe26c23acc48_5 e
example : tests check_fe26c23acc48_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《聊城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02430e3606adc
原文节选
第三十七条（节选）　机场、车站、医院、大型商场等公共场所，应当加强引导管理，
加强工作力度核对
-/
def check_fe26c23acc48_37 : Rule := ⟨"机场、车站、医院、大型商场等公共场所，", .strengthen, "加强", "引导管理"⟩
theorem rule_fe26c23acc48_37 (e : Evidence) :
    review check_fe26c23acc48_37 e = .met ↔ fulfilled check_fe26c23acc48_37 e :=
  met_iff check_fe26c23acc48_37 e
example : tests check_fe26c23acc48_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《聊城市文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8945017b6280f56c093e
原文节选
第三十七条（节选）　市、县（市、区）文物主管部门以及其他负有文物保护管理相关职责的部门，应当加强对文物保护管理人员的监督管理，
加强工作力度核对
-/
def check_306def16cd77_37 : Rule := ⟨"市、县（市、区）文物主管部门以及其他负有文物保护管理相关职责的部门，", .strengthen, "加强", "对文物保护管理人员的监督管理"⟩
theorem rule_306def16cd77_37 (e : Evidence) :
    review check_306def16cd77_37 e = .met ↔ fulfilled check_306def16cd77_37 e :=
  met_iff check_306def16cd77_37 e
example : tests check_306def16cd77_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《聊城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca1737c95580
原文节选
第六十二条（节选）　供水、供电、供气、供热等专业性服务组织应当配合县（市、区）人民政府对旧住宅区采取措施逐步改造，
配合职责核对
-/
def check_1d5ed61d42c6_62 : Rule := ⟨"供水、供电、供气、供热等专业性服务组织", .assistance, "配合", "县（市、区）人民政府对旧住宅区采取措施逐步改造"⟩
theorem rule_1d5ed61d42c6_62 (e : Evidence) :
    review check_1d5ed61d42c6_62 e = .met ↔ fulfilled check_1d5ed61d42c6_62 e :=
  met_iff check_1d5ed61d42c6_62 e
example : tests check_1d5ed61d42c6_62 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第十七条（节选）　机动车驾驶人在道路交通安全违法行为处理完毕后，在一个记分周期内道路交通安全违法行为累积记分达到十二分的，应当参加道路交通安全法律法规和相关知识的学习。
参加职责核对
-/
def check_c558358b5288_17 : Rule := ⟨"机动车驾驶人在道路交通安全违法行为处理完毕后，在一个记分周期内道路交通安全违法行为累积记分达到十二分的，", .procedure, "参加", "道路交通安全法律法规和相关知识的学习"⟩
theorem rule_c558358b5288_17 (e : Evidence) :
    review check_c558358b5288_17 e = .met ↔ fulfilled check_c558358b5288_17 e :=
  met_iff check_c558358b5288_17 e
example : tests check_c558358b5288_17 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第六十条（节选）　县（市、区）人民政府应当组织有关部门、街道办事处对城区支路、小街、窄巷等容易引起交通拥堵的路段进行交通疏导。
组织职责核对
-/
def check_c558358b5288_60 : Rule := ⟨"县（市、区）人民政府", .coordination, "组织", "有关部门、街道办事处对城区支路、小街、窄巷等容易引起交通拥堵的路段进行交通疏导"⟩
theorem rule_c558358b5288_60 (e : Evidence) :
    review check_c558358b5288_60 e = .met ↔ fulfilled check_c558358b5288_60 e :=
  met_iff check_c558358b5288_60 e
example : tests check_c558358b5288_60 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《聊城市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11d45ad71a1
原文节选
第十七条（节选）　工业集聚区、化工园区等应当统筹规划建设集中式污水处理设施和再生水利用系统，
统筹职责核对
-/
def check_6f6df8c23dc0_17 : Rule := ⟨"工业集聚区、化工园区等", .coordination, "统筹", "规划建设集中式污水处理设施和再生水利用系统"⟩
theorem rule_6f6df8c23dc0_17 (e : Evidence) :
    review check_6f6df8c23dc0_17 e = .met ↔ fulfilled check_6f6df8c23dc0_17 e :=
  met_iff check_6f6df8c23dc0_17 e
example : tests check_6f6df8c23dc0_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
