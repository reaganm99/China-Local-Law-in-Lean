import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第十七条（节选）　自贸试验区应当推动市场主体登记便利化改革，
推动职责核对
-/
def check_614625c854e5_17 : Rule := ⟨"自贸试验区", .promotion, "推动", "市场主体登记便利化改革"⟩
theorem rule_614625c854e5_17 (e : Evidence) :
    review check_614625c854e5_17 e = .met ↔ fulfilled check_614625c854e5_17 e :=
  met_iff check_614625c854e5_17 e
example : tests check_614625c854e5_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第五十六条（节选）　自贸试验区应当推进政府管理由注重审批转为注重服务和事中事后监管，
推进职责核对
-/
def check_614625c854e5_56 : Rule := ⟨"自贸试验区", .promotion, "推进", "政府管理由注重审批转为注重服务和事中事后监管"⟩
theorem rule_614625c854e5_56 (e : Evidence) :
    review check_614625c854e5_56 e = .met ↔ fulfilled check_614625c854e5_56 e :=
  met_iff check_614625c854e5_56 e
example : tests check_614625c854e5_56 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第六十九条（节选）　自贸试验区应当加强知识产权保护，
加强工作力度核对
-/
def check_614625c854e5_69 : Rule := ⟨"自贸试验区", .strengthen, "加强", "知识产权保护"⟩
theorem rule_614625c854e5_69 (e : Evidence) :
    review check_614625c854e5_69 e = .met ↔ fulfilled check_614625c854e5_69 e :=
  met_iff check_614625c854e5_69 e
example : tests check_614625c854e5_69 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省乡村规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128470cd90627
原文节选
第四十一条（节选）　县级以上建设行政主管部门，应当加强对村庄房屋的产权产籍管理，
加强工作力度核对
-/
def check_8cf4d2f42fa4_41 : Rule := ⟨"县级以上建设行政主管部门，", .strengthen, "加强", "对村庄房屋的产权产籍管理"⟩
theorem rule_8cf4d2f42fa4_41 (e : Evidence) :
    review check_8cf4d2f42fa4_41 e = .met ↔ fulfilled check_8cf4d2f42fa4_41 e :=
  met_iff check_8cf4d2f42fa4_41 e
example : tests check_8cf4d2f42fa4_41 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第四十四条（节选）　司法行政部门及司法所应当加强人民调解组织建设工作，
加强工作力度核对
-/
def check_5f75d21c9deb_44 : Rule := ⟨"司法行政部门及司法所", .strengthen, "加强", "人民调解组织建设工作"⟩
theorem rule_5f75d21c9deb_44 (e : Evidence) :
    review check_5f75d21c9deb_44 e = .met ↔ fulfilled check_5f75d21c9deb_44 e :=
  met_iff check_5f75d21c9deb_44 e
example : tests check_5f75d21c9deb_44 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e84a672787
原文节选
第四十五条（节选）　县级司法行政部门及司法所应当组织指导辖区内的人民调解委员会开展民间纠纷排查，
组织职责核对
-/
def check_5f75d21c9deb_45 : Rule := ⟨"县级司法行政部门及司法所", .coordination, "组织", "指导辖区内的人民调解委员会开展民间纠纷排查"⟩
theorem rule_5f75d21c9deb_45 (e : Evidence) :
    review check_5f75d21c9deb_45 e = .met ↔ fulfilled check_5f75d21c9deb_45 e :=
  met_iff check_5f75d21c9deb_45 e
example : tests check_5f75d21c9deb_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第二十二条（节选）　金融监管部门应当引导商业银行加大对民营企业、中小企业的贷款投放力度，
引导职责核对
-/
def check_7d5f79c19065_22 : Rule := ⟨"金融监管部门", .promotion, "引导", "商业银行加大对民营企业、中小企业的贷款投放力度"⟩
theorem rule_7d5f79c19065_22 (e : Evidence) :
    review check_7d5f79c19065_22 e = .met ↔ fulfilled check_7d5f79c19065_22 e :=
  met_iff check_7d5f79c19065_22 e
example : tests check_7d5f79c19065_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第九条（节选）　国家设立的研究开发机构、高等院校应当加强对科技成果转化的管理、组织、协调和服务，
加强工作力度核对
-/
def check_5ca6a00e416d_9 : Rule := ⟨"国家设立的研究开发机构、高等院校", .strengthen, "加强", "对科技成果转化的管理、组织、协调和服务"⟩
theorem rule_5ca6a00e416d_9 (e : Evidence) :
    review check_5ca6a00e416d_9 e = .met ↔ fulfilled check_5ca6a00e416d_9 e :=
  met_iff check_5ca6a00e416d_9 e
example : tests check_5ca6a00e416d_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第十一条（节选）　新建、改建公路，应当统筹规划客货运站（点）、服务区、养护道班、加油（气）站、超限检测站、交通流量观测站、交通标志标线、交通安全设施等公路附属设施，
统筹职责核对
-/
def check_d932bb9df816_11 : Rule := ⟨"新建、改建公路，", .coordination, "统筹", "规划客货运站（点）、服务区、养护道班、加油（气）站、超限检测站、交通流量观测站、交通标志标线、交通安全设施等公路附属设施"⟩
theorem rule_d932bb9df816_11 (e : Evidence) :
    review check_d932bb9df816_11 e = .met ↔ fulfilled check_d932bb9df816_11 e :=
  met_iff check_d932bb9df816_11 e
example : tests check_d932bb9df816_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第十二条（节选）　设区的市、县（市、区）编制国土空间总体规划，应当征求民政部门意见，
征求职责核对
-/
def check_a2b3d4085241_12 : Rule := ⟨"设区的市、县（市、区）编制国土空间总体规划，", .procedure, "征求", "民政部门意见"⟩
theorem rule_a2b3d4085241_12 (e : Evidence) :
    review check_a2b3d4085241_12 e = .met ↔ fulfilled check_a2b3d4085241_12 e :=
  met_iff check_a2b3d4085241_12 e
example : tests check_a2b3d4085241_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第二十条（节选）　县（市、区）人民政府应当统筹利用养老服务、医疗卫生等资源，
统筹职责核对
-/
def check_a2b3d4085241_20 : Rule := ⟨"县（市、区）人民政府", .coordination, "统筹", "利用养老服务、医疗卫生等资源"⟩
theorem rule_a2b3d4085241_20 (e : Evidence) :
    review check_a2b3d4085241_20 e = .met ↔ fulfilled check_a2b3d4085241_20 e :=
  met_iff check_a2b3d4085241_20 e
example : tests check_a2b3d4085241_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第三十九条（节选）　农村地区应当统筹规划乡镇卫生院与敬老院、村卫生室与农村互助幸福院建设。
统筹职责核对
-/
def check_a2b3d4085241_39 : Rule := ⟨"农村地区", .coordination, "统筹", "规划乡镇卫生院与敬老院、村卫生室与农村互助幸福院建设"⟩
theorem rule_a2b3d4085241_39 (e : Evidence) :
    review check_a2b3d4085241_39 e = .met ↔ fulfilled check_a2b3d4085241_39 e :=
  met_iff check_a2b3d4085241_39 e
example : tests check_a2b3d4085241_39 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第六十一条（节选）　县级以上民政、市场监督管理等部门应当支持发展品牌化养老服务机构，
支持职责核对
-/
def check_a2b3d4085241_61 : Rule := ⟨"县级以上民政、市场监督管理等部门", .assistance, "支持", "发展品牌化养老服务机构"⟩
theorem rule_a2b3d4085241_61 (e : Evidence) :
    review check_a2b3d4085241_61 e = .met ↔ fulfilled check_a2b3d4085241_61 e :=
  met_iff check_a2b3d4085241_61 e
example : tests check_a2b3d4085241_61 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省华山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd24707778d
原文节选
第三十条（节选）　华山风景名胜区管理机构应当会同市场监督管理、卫生健康等有关部门依法对景区内的经营者进行监督检查。
会同职责核对
-/
def check_c4b4f35d218b_30 : Rule := ⟨"华山风景名胜区管理机构", .coordination, "会同", "市场监督管理、卫生健康等有关部门依法对景区内的经营者进行监督检查"⟩
theorem rule_c4b4f35d218b_30 (e : Evidence) :
    review check_c4b4f35d218b_30 e = .met ↔ fulfilled check_c4b4f35d218b_30 e :=
  met_iff check_c4b4f35d218b_30 e
example : tests check_c4b4f35d218b_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第十七条（节选）　市、县历史文化名城名镇名村保护主管部门应当会同文物主管部门定期组织开展历史建筑普查，
会同职责核对
-/
def check_d3e0ed22b841_17 : Rule := ⟨"市、县历史文化名城名镇名村保护主管部门", .coordination, "会同", "文物主管部门定期组织开展历史建筑普查"⟩
theorem rule_d3e0ed22b841_17 (e : Evidence) :
    review check_d3e0ed22b841_17 e = .met ↔ fulfilled check_d3e0ed22b841_17 e :=
  met_iff check_d3e0ed22b841_17 e
example : tests check_d3e0ed22b841_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第四十一条（节选）　县级以上人民政府审计部门研究提出国有资产管理情况相关审计项目计划及重点审计内容、项目前，应当征求本级人民代表大会常务委员会的意见、建议。
征求职责核对
-/
def check_b507347d699a_41 : Rule := ⟨"县级以上人民政府审计部门研究提出国有资产管理情况相关审计项目计划及重点审计内容、项目前，", .procedure, "征求", "本级人民代表大会常务委员会的意见、建议"⟩
theorem rule_b507347d699a_41 (e : Evidence) :
    review check_b507347d699a_41 e = .met ↔ fulfilled check_b507347d699a_41 e :=
  met_iff check_b507347d699a_41 e
example : tests check_b507347d699a_41 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省国防教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db983fcdd512a
原文节选
第四条（节选）　国家机关、企业事业单位、社会组织、基层群众性自治组织等，都应当组织开展本地区、本部门、本单位国防教育。
组织开展职责核对
-/
def check_828322b7f24b_4 : Rule := ⟨"国家机关、企业事业单位、社会组织、基层群众性自治组织等，都", .combined, "组织开展", "本地区、本部门、本单位国防教育"⟩
theorem rule_828322b7f24b_4 (e : Evidence) :
    review check_828322b7f24b_4 e = .met ↔ fulfilled check_828322b7f24b_4 e :=
  met_iff check_828322b7f24b_4 e
example : tests check_828322b7f24b_4 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第十二条（节选）　编制地下水保护与利用规划应当征求专家、公众和相关单位的意见。
征求职责核对
-/
def check_5cbe3c1717c0_12 : Rule := ⟨"编制地下水保护与利用规划", .procedure, "征求", "专家、公众和相关单位的意见"⟩
theorem rule_5cbe3c1717c0_12 (e : Evidence) :
    review check_5cbe3c1717c0_12 e = .met ↔ fulfilled check_5cbe3c1717c0_12 e :=
  met_iff check_5cbe3c1717c0_12 e
example : tests check_5cbe3c1717c0_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第三十条（节选）　县级以上人民政府应当推进农村集中式供水工程建设，
推进职责核对
-/
def check_5cbe3c1717c0_30 : Rule := ⟨"县级以上人民政府", .promotion, "推进", "农村集中式供水工程建设"⟩
theorem rule_5cbe3c1717c0_30 (e : Evidence) :
    review check_5cbe3c1717c0_30 e = .met ↔ fulfilled check_5cbe3c1717c0_30 e :=
  met_iff check_5cbe3c1717c0_30 e
example : tests check_5cbe3c1717c0_30 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第十三条（节选）　专门委员会和工作委员会进行立法调研，应当邀请有关的省人民代表大会代表参加。
邀请职责核对
-/
def check_83bf6fcfef56_13 : Rule := ⟨"专门委员会和工作委员会进行立法调研，", .procedure, "邀请", "有关的省人民代表大会代表参加"⟩
theorem rule_83bf6fcfef56_13 (e : Evidence) :
    review check_83bf6fcfef56_13 e = .met ↔ fulfilled check_83bf6fcfef56_13 e :=
  met_iff check_83bf6fcfef56_13 e
example : tests check_83bf6fcfef56_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_83bf6fcfef56_15 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_83bf6fcfef56_15 (e : Evidence) :
    review check_83bf6fcfef56_15 e = .met ↔ fulfilled check_83bf6fcfef56_15 e :=
  met_iff check_83bf6fcfef56_15 e
example : tests check_83bf6fcfef56_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第二十八条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_83bf6fcfef56_28 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_83bf6fcfef56_28 (e : Evidence) :
    review check_83bf6fcfef56_28 e = .met ↔ fulfilled check_83bf6fcfef56_28 e :=
  met_iff check_83bf6fcfef56_28 e
example : tests check_83bf6fcfef56_28 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第四十九条（节选）　省人民代表大会有关的专门委员会、常务委员会有关的工作委员会和办公厅应当督促立法规划、立法计划落实。
督促职责核对
-/
def check_83bf6fcfef56_49 : Rule := ⟨"省人民代表大会有关的专门委员会、常务委员会有关的工作委员会和办公厅", .procedure, "督促", "立法规划、立法计划落实"⟩
theorem rule_83bf6fcfef56_49 (e : Evidence) :
    review check_83bf6fcfef56_49 e = .met ↔ fulfilled check_83bf6fcfef56_49 e :=
  met_iff check_83bf6fcfef56_49 e
example : tests check_83bf6fcfef56_49 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9bc85c2df2
原文节选
第四十九条（节选）　地下管线工程勘察、设计、施工、监理单位应当配合建设单位收集、整理地下管线工程竣工档案。
配合职责核对
-/
def check_9243aba48f93_49 : Rule := ⟨"地下管线工程勘察、设计、施工、监理单位", .assistance, "配合", "建设单位收集、整理地下管线工程竣工档案"⟩
theorem rule_9243aba48f93_49 (e : Evidence) :
    review check_9243aba48f93_49 e = .met ↔ fulfilled check_9243aba48f93_49 e :=
  met_iff check_9243aba48f93_49 e
example : tests check_9243aba48f93_49 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第四条（节选）　实行城镇化管理区域的乡（镇）人民政府、街道办事处应当协助做好城市管理综合执法工作。
协助职责核对
-/
def check_472d861e4bd9_4 : Rule := ⟨"实行城镇化管理区域的乡（镇）人民政府、街道办事处", .assistance, "协助", "做好城市管理综合执法工作"⟩
theorem rule_472d861e4bd9_4 (e : Evidence) :
    review check_472d861e4bd9_4 e = .met ↔ fulfilled check_472d861e4bd9_4 e :=
  met_iff check_472d861e4bd9_4 e
example : tests check_472d861e4bd9_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第八条（节选）　广播、电视、报刊和网络等媒体应当加强城市管理法律法规的宣传，
加强工作力度核对
-/
def check_472d861e4bd9_8 : Rule := ⟨"广播、电视、报刊和网络等媒体", .strengthen, "加强", "城市管理法律法规的宣传"⟩
theorem rule_472d861e4bd9_8 (e : Evidence) :
    review check_472d861e4bd9_8 e = .met ↔ fulfilled check_472d861e4bd9_8 e :=
  met_iff check_472d861e4bd9_8 e
example : tests check_472d861e4bd9_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第二十九条（节选）　设区的市、县（市、区）人民政府应当统筹规划城市建设，
统筹职责核对
-/
def check_580eaeaf8397_29 : Rule := ⟨"设区的市、县（市、区）人民政府", .coordination, "统筹", "规划城市建设"⟩
theorem rule_580eaeaf8397_29 (e : Evidence) :
    review check_580eaeaf8397_29 e = .met ↔ fulfilled check_580eaeaf8397_29 e :=
  met_iff check_580eaeaf8397_29 e
example : tests check_580eaeaf8397_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第七条（节选）　县级以上人民政府及其有关部门和报刊、广播电视、新闻出版、网络等媒体应当加强天然林保护修复的科普教育、生态文化宣传和舆论监督，
加强工作力度核对
-/
def check_06f6b2a2872b_7 : Rule := ⟨"县级以上人民政府及其有关部门和报刊、广播电视、新闻出版、网络等媒体", .strengthen, "加强", "天然林保护修复的科普教育、生态文化宣传和舆论监督"⟩
theorem rule_06f6b2a2872b_7 (e : Evidence) :
    review check_06f6b2a2872b_7 e = .met ↔ fulfilled check_06f6b2a2872b_7 e :=
  met_iff check_06f6b2a2872b_7 e
example : tests check_06f6b2a2872b_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第十九条（节选）　省人民政府应当推进高等学校等国有事业单位举办的义务教育学校管理体制改革，
推进职责核对
-/
def check_d267e6151080_19 : Rule := ⟨"省人民政府", .promotion, "推进", "高等学校等国有事业单位举办的义务教育学校管理体制改革"⟩
theorem rule_d267e6151080_19 (e : Evidence) :
    review check_d267e6151080_19 e = .met ↔ fulfilled check_d267e6151080_19 e :=
  met_iff check_d267e6151080_19 e
example : tests check_d267e6151080_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128346dd57480
原文节选
第六条（节选）　代表出席本级人民代表大会会议前，应当参加会前的专题调研、视察等代表活动，
参加职责核对
-/
def check_b2b4f1052571_6 : Rule := ⟨"代表出席本级人民代表大会会议前，", .procedure, "参加", "会前的专题调研、视察等代表活动"⟩
theorem rule_b2b4f1052571_6 (e : Evidence) :
    review check_b2b4f1052571_6 e = .met ↔ fulfilled check_b2b4f1052571_6 e :=
  met_iff check_b2b4f1052571_6 e
example : tests check_b2b4f1052571_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第三条（节选）　用人单位应当支持工会依法独立自主地开展工作。
支持职责核对
-/
def check_1e5dcf0eaa52_3 : Rule := ⟨"用人单位", .assistance, "支持", "工会依法独立自主地开展工作"⟩
theorem rule_1e5dcf0eaa52_3 (e : Evidence) :
    review check_1e5dcf0eaa52_3 e = .met ↔ fulfilled check_1e5dcf0eaa52_3 e :=
  met_iff check_1e5dcf0eaa52_3 e
example : tests check_1e5dcf0eaa52_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第九条（节选）　工会应当加强数智化建设，
加强工作力度核对
-/
def check_1e5dcf0eaa52_9 : Rule := ⟨"工会", .strengthen, "加强", "数智化建设"⟩
theorem rule_1e5dcf0eaa52_9 (e : Evidence) :
    review check_1e5dcf0eaa52_9 e = .met ↔ fulfilled check_1e5dcf0eaa52_9 e :=
  met_iff check_1e5dcf0eaa52_9 e
example : tests check_1e5dcf0eaa52_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第十一条（节选）　县级以上总工会应当推动建立区域性、行业性工会联合会，
推动职责核对
-/
def check_1e5dcf0eaa52_11 : Rule := ⟨"县级以上总工会", .promotion, "推动", "建立区域性、行业性工会联合会"⟩
theorem rule_1e5dcf0eaa52_11 (e : Evidence) :
    review check_1e5dcf0eaa52_11 e = .met ↔ fulfilled check_1e5dcf0eaa52_11 e :=
  met_iff check_1e5dcf0eaa52_11 e
example : tests check_1e5dcf0eaa52_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第三十四条（节选）　工会应当协助人民政府开展就业培训、职业介绍，
协助职责核对
-/
def check_1e5dcf0eaa52_34 : Rule := ⟨"工会", .assistance, "协助", "人民政府开展就业培训、职业介绍"⟩
theorem rule_1e5dcf0eaa52_34 (e : Evidence) :
    review check_1e5dcf0eaa52_34 e = .met ↔ fulfilled check_1e5dcf0eaa52_34 e :=
  met_iff check_1e5dcf0eaa52_34 e
example : tests check_1e5dcf0eaa52_34 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第三十七条（节选）　政府、社会、学校和家庭应当加强未成年人网络素养宣传教育，
加强工作力度核对
-/
def check_22c5cd8c48b6_37 : Rule := ⟨"政府、社会、学校和家庭", .strengthen, "加强", "未成年人网络素养宣传教育"⟩
theorem rule_22c5cd8c48b6_37 (e : Evidence) :
    review check_22c5cd8c48b6_37 e = .met ↔ fulfilled check_22c5cd8c48b6_37 e :=
  met_iff check_22c5cd8c48b6_37 e
example : tests check_22c5cd8c48b6_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第二十九条（节选）　县级以上应急管理办公室应当加强对应急演练的督察指导。
加强工作力度核对
-/
def check_8aee92e0b832_29 : Rule := ⟨"县级以上应急管理办公室", .strengthen, "加强", "对应急演练的督察指导"⟩
theorem rule_8aee92e0b832_29 (e : Evidence) :
    review check_8aee92e0b832_29 e = .met ↔ fulfilled check_8aee92e0b832_29 e :=
  met_iff check_8aee92e0b832_29 e
example : tests check_8aee92e0b832_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第五十三条（节选）　〔救灾款物管理与监督〕县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、居民委员会、村民委员会应当加强对抢险救灾、救济救助、社会捐助等款物的管理，
加强工作力度核对
-/
def check_8aee92e0b832_53 : Rule := ⟨"〔救灾款物管理与监督〕县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、居民委员会、村民委员会", .strengthen, "加强", "对抢险救灾、救济救助、社会捐助等款物的管理"⟩
theorem rule_8aee92e0b832_53 (e : Evidence) :
    review check_8aee92e0b832_53 e = .met ↔ fulfilled check_8aee92e0b832_53 e :=
  met_iff check_8aee92e0b832_53 e
example : tests check_8aee92e0b832_53 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b1090c73ae9
原文节选
第七条（节选）　上级红十字会应当加强对下级红十字会的日常业务指导、专项工作督查和募捐款物监督。
加强工作力度核对
-/
def check_16098ed68b90_7 : Rule := ⟨"上级红十字会", .strengthen, "加强", "对下级红十字会的日常业务指导、专项工作督查和募捐款物监督"⟩
theorem rule_16098ed68b90_7 (e : Evidence) :
    review check_16098ed68b90_7 e = .met ↔ fulfilled check_16098ed68b90_7 e :=
  met_iff check_16098ed68b90_7 e
example : tests check_16098ed68b90_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第九条（节选）　县级以上发展和改革、教育、科技等部门应当支持老龄科学研究。
支持职责核对
-/
def check_d8db80da7842_9 : Rule := ⟨"县级以上发展和改革、教育、科技等部门", .assistance, "支持", "老龄科学研究"⟩
theorem rule_d8db80da7842_9 (e : Evidence) :
    review check_d8db80da7842_9 e = .met ↔ fulfilled check_d8db80da7842_9 e :=
  met_iff check_d8db80da7842_9 e
example : tests check_d8db80da7842_9 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第八条（节选）　县级以上人民政府及其有关部门、职业学校、行业组织以及工会、中华职业教育社等群团组织等应当加强职业教育宣传，
加强工作力度核对
-/
def check_732fcf0854bd_8 : Rule := ⟨"县级以上人民政府及其有关部门、职业学校、行业组织以及工会、中华职业教育社等群团组织等", .strengthen, "加强", "职业教育宣传"⟩
theorem rule_732fcf0854bd_8 (e : Evidence) :
    review check_732fcf0854bd_8 e = .met ↔ fulfilled check_732fcf0854bd_8 e :=
  met_iff check_732fcf0854bd_8 e
example : tests check_732fcf0854bd_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b0e26d1
原文节选
第十六条（节选）　县级以上草原行政主管部门应当会同有关部门每五年进行一次草原生态以及基本状况调查，
会同职责核对
-/
def check_f7d01ea47b07_16 : Rule := ⟨"县级以上草原行政主管部门", .coordination, "会同有关部门", "每五年进行一次草原生态以及基本状况调查"⟩
theorem rule_f7d01ea47b07_16 (e : Evidence) :
    review check_f7d01ea47b07_16 e = .met ↔ fulfilled check_f7d01ea47b07_16 e :=
  met_iff check_f7d01ea47b07_16 e
example : tests check_f7d01ea47b07_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842311b01b4
原文节选
第六十七条（节选）　机动车应当参加机动车交通事故责任强制保险。
参加职责核对
-/
def check_d4eb0b0ee6bd_67 : Rule := ⟨"机动车", .procedure, "参加", "机动车交通事故责任强制保险"⟩
theorem rule_d4eb0b0ee6bd_67 (e : Evidence) :
    review check_d4eb0b0ee6bd_67 e = .met ↔ fulfilled check_d4eb0b0ee6bd_67 e :=
  met_iff check_d4eb0b0ee6bd_67 e
example : tests check_d4eb0b0ee6bd_67 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019347a4d6c67480
原文节选
第九条（节选）　工会应当加强普法宣传，
加强工作力度核对
-/
def check_30978083a6d0_9 : Rule := ⟨"工会", .strengthen, "加强", "普法宣传"⟩
theorem rule_30978083a6d0_9 (e : Evidence) :
    review check_30978083a6d0_9 e = .met ↔ fulfilled check_30978083a6d0_9 e :=
  met_iff check_30978083a6d0_9 e
example : tests check_30978083a6d0_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第二十一条（节选）　律师事务所应当加强对律师、申请律师执业人员的监督、指导和管理，
加强工作力度核对
-/
def check_90dd1051502b_21 : Rule := ⟨"律师事务所", .strengthen, "加强", "对律师、申请律师执业人员的监督、指导和管理"⟩
theorem rule_90dd1051502b_21 (e : Evidence) :
    review check_90dd1051502b_21 e = .met ↔ fulfilled check_90dd1051502b_21 e :=
  met_iff check_90dd1051502b_21 e
example : tests check_90dd1051502b_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第五条（节选）　全社会应当支持志愿服务活动，
支持职责核对
-/
def check_9a8640773da2_5 : Rule := ⟨"全社会", .assistance, "支持", "志愿服务活动"⟩
theorem rule_9a8640773da2_5 (e : Evidence) :
    review check_9a8640773da2_5 e = .met ↔ fulfilled check_9a8640773da2_5 e :=
  met_iff check_9a8640773da2_5 e
example : tests check_9a8640773da2_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第五十七条（节选）　县级以上旅游行政主管部门、人力资源和社会保障等部门，应当加强乡村旅游人才培养，
加强工作力度核对
-/
def check_115f71d614de_57 : Rule := ⟨"县级以上旅游行政主管部门、人力资源和社会保障等部门，", .strengthen, "加强", "乡村旅游人才培养"⟩
theorem rule_115f71d614de_57 (e : Evidence) :
    review check_115f71d614de_57 e = .met ↔ fulfilled check_115f71d614de_57 e :=
  met_iff check_115f71d614de_57 e
example : tests check_115f71d614de_57 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第十二条（节选）　使用单位履行办公用房安全管理主体责任，机关事务管理部门应当加强办公用房安全使用的监督检查。
加强工作力度核对
-/
def check_c400b3f14503_12 : Rule := ⟨"使用单位履行办公用房安全管理主体责任，机关事务管理部门", .strengthen, "加强", "办公用房安全使用的监督检查"⟩
theorem rule_c400b3f14503_12 (e : Evidence) :
    review check_c400b3f14503_12 e = .met ↔ fulfilled check_c400b3f14503_12 e :=
  met_iff check_c400b3f14503_12 e
example : tests check_c400b3f14503_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e456ce3a3b45
原文节选
第二十八条（节选）　县级以上机关事务管理部门和财政、发展改革、政务信息等有关部门应当统筹推进资产管理、办公用房、公务用车、公共机构节能和后勤服务等管理服务平台建设，
统筹推进职责核对
-/
def check_c400b3f14503_28 : Rule := ⟨"县级以上机关事务管理部门和财政、发展改革、政务信息等有关部门", .combined, "统筹推进", "资产管理、办公用房、公务用车、公共机构节能和后勤服务等管理服务平台建设"⟩
theorem rule_c400b3f14503_28 (e : Evidence) :
    review check_c400b3f14503_28 e = .met ↔ fulfilled check_c400b3f14503_28 e :=
  met_iff check_c400b3f14503_28 e
example : tests check_c400b3f14503_28 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第五条（节选）　各级林长应当组织领导责任区域森林资源保护发展工作，
组织职责核对
-/
def check_d5a3e04a9e1a_5 : Rule := ⟨"各级林长", .coordination, "组织", "领导责任区域森林资源保护发展工作"⟩
theorem rule_d5a3e04a9e1a_5 (e : Evidence) :
    review check_d5a3e04a9e1a_5 e = .met ↔ fulfilled check_d5a3e04a9e1a_5 e :=
  met_iff check_d5a3e04a9e1a_5 e
example : tests check_d5a3e04a9e1a_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a3923799f
原文节选
第二十三条（节选）　民兵、预备役人员的政治教育应当组织检查和考核。
组织职责核对
-/
def check_44d0d7093bf8_23 : Rule := ⟨"民兵、预备役人员的政治教育", .coordination, "组织", "检查和考核"⟩
theorem rule_44d0d7093bf8_23 (e : Evidence) :
    review check_44d0d7093bf8_23 e = .met ↔ fulfilled check_44d0d7093bf8_23 e :=
  met_iff check_44d0d7093bf8_23 e
example : tests check_44d0d7093bf8_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019afd1ac64b6f08
原文节选
第八条（节选）　新闻媒体应当加强对民生实事项目人大代表票决制工作的宣传报道，
加强工作力度核对
-/
def check_5eb254539494_8 : Rule := ⟨"新闻媒体", .strengthen, "加强", "对民生实事项目人大代表票决制工作的宣传报道"⟩
theorem rule_5eb254539494_8 (e : Evidence) :
    review check_5eb254539494_8 e = .met ↔ fulfilled check_5eb254539494_8 e :=
  met_iff check_5eb254539494_8 e
example : tests check_5eb254539494_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第三十一条（节选）　运行管理单位应当加强对装饰装修等活动的巡查和监督。
加强工作力度核对
-/
def check_60dc079f50f2_31 : Rule := ⟨"运行管理单位", .strengthen, "加强", "对装饰装修等活动的巡查和监督"⟩
theorem rule_60dc079f50f2_31 (e : Evidence) :
    review check_60dc079f50f2_31 e = .met ↔ fulfilled check_60dc079f50f2_31 e :=
  met_iff check_60dc079f50f2_31 e
example : tests check_60dc079f50f2_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第七条（节选）　各级人民政府及有关部门、气象主管机构和相关行业组织，应当组织开展气候资源保护和利用基本知识、法律法规的普及和宣传教育，
组织开展职责核对
-/
def check_d97334135891_7 : Rule := ⟨"各级人民政府及有关部门、气象主管机构和相关行业组织，", .combined, "组织开展", "气候资源保护和利用基本知识、法律法规的普及和宣传教育"⟩
theorem rule_d97334135891_7 (e : Evidence) :
    review check_d97334135891_7 e = .met ↔ fulfilled check_d97334135891_7 e :=
  met_iff check_d97334135891_7 e
example : tests check_d97334135891_7 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第二十五条（节选）　县级以上人民政府有关部门在重大建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目以及国土空间规划编制中，应当统筹考虑气候可行性和气象灾害的风险性，
统筹职责核对
-/
def check_12e4d23439a2_25 : Rule := ⟨"县级以上人民政府有关部门在重大建设工程、重大区域性经济开发项目和大型太阳能、风能等气候资源开发利用项目以及国土空间规划编制中，", .coordination, "统筹", "考虑气候可行性和气象灾害的风险性"⟩
theorem rule_12e4d23439a2_25 (e : Evidence) :
    review check_12e4d23439a2_25 e = .met ↔ fulfilled check_12e4d23439a2_25 e :=
  met_iff check_12e4d23439a2_25 e
example : tests check_12e4d23439a2_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第四十二条（节选）　气象灾害发生后，县级以上人民政府应当组织气象主管机构和有关部门进行气象灾害调查评估，
组织职责核对
-/
def check_12e4d23439a2_42 : Rule := ⟨"气象灾害发生后，县级以上人民政府", .coordination, "组织", "气象主管机构和有关部门进行气象灾害调查评估"⟩
theorem rule_12e4d23439a2_42 (e : Evidence) :
    review check_12e4d23439a2_42 e = .met ↔ fulfilled check_12e4d23439a2_42 e :=
  met_iff check_12e4d23439a2_42 e
example : tests check_12e4d23439a2_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第十三条（节选）　编制水土保持规划应当征求专家和公众的意见。
征求职责核对
-/
def check_882d21ad74e2_13 : Rule := ⟨"编制水土保持规划", .procedure, "征求", "专家和公众的意见"⟩
theorem rule_882d21ad74e2_13 (e : Evidence) :
    review check_882d21ad74e2_13 e = .met ↔ fulfilled check_882d21ad74e2_13 e :=
  met_iff check_882d21ad74e2_13 e
example : tests check_882d21ad74e2_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第十四条（节选）　发生特大洪涝灾害，库区水面产生大量漂浮物时，政府应当组织社会力量进行打捞和防治。
组织职责核对
-/
def check_57107dad1d56_14 : Rule := ⟨"发生特大洪涝灾害，库区水面产生大量漂浮物时，政府", .coordination, "组织", "社会力量进行打捞和防治"⟩
theorem rule_57107dad1d56_14 (e : Evidence) :
    review check_57107dad1d56_14 e = .met ↔ fulfilled check_57107dad1d56_14 e :=
  met_iff check_57107dad1d56_14 e
example : tests check_57107dad1d56_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第二十八条（节选）　各级水行政主管部门汛期应当组织巡堤查险，
组织职责核对
-/
def check_5ad3c0fecc48_28 : Rule := ⟨"各级水行政主管部门汛期", .coordination, "组织", "巡堤查险"⟩
theorem rule_5ad3c0fecc48_28 (e : Evidence) :
    review check_5ad3c0fecc48_28 e = .met ↔ fulfilled check_5ad3c0fecc48_28 e :=
  met_iff check_5ad3c0fecc48_28 e
example : tests check_5ad3c0fecc48_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第三十七条（节选）　食品生产加工、餐饮服务企业和单位食堂应当加强安全规范用火、用电、用气管理，
加强工作力度核对
-/
def check_a983eb2c3aed_37 : Rule := ⟨"食品生产加工、餐饮服务企业和单位食堂", .strengthen, "加强", "安全规范用火、用电、用气管理"⟩
theorem rule_a983eb2c3aed_37 (e : Evidence) :
    review check_a983eb2c3aed_37 e = .met ↔ fulfilled check_a983eb2c3aed_37 e :=
  met_iff check_a983eb2c3aed_37 e
example : tests check_a983eb2c3aed_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省清真食品生产经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcba261b82
原文节选
第八条（节选）　民族事务、文化、新闻出版部门以及大众传媒应当加强有关法律、法规和回族等少数民族清真饮食习俗的宣传，
加强工作力度核对
-/
def check_20aa1fb37fbd_8 : Rule := ⟨"民族事务、文化、新闻出版部门以及大众传媒", .strengthen, "加强", "有关法律、法规和回族等少数民族清真饮食习俗的宣传"⟩
theorem rule_20aa1fb37fbd_8 (e : Evidence) :
    review check_20aa1fb37fbd_8 e = .met ↔ fulfilled check_20aa1fb37fbd_8 e :=
  met_iff check_20aa1fb37fbd_8 e
example : tests check_20aa1fb37fbd_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第十条（节选）　省渭河流域统筹协调机制应当统筹协调省级有关部门在已经建立的台站和监测项目基础上，
统筹协调职责核对
-/
def check_872bf1468634_10 : Rule := ⟨"省渭河流域统筹协调机制", .coordination, "统筹协调", "省级有关部门在已经建立的台站和监测项目基础上"⟩
theorem rule_872bf1468634_10 (e : Evidence) :
    review check_872bf1468634_10 e = .met ↔ fulfilled check_872bf1468634_10 e :=
  met_iff check_872bf1468634_10 e
example : tests check_872bf1468634_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79dd2f0b0753
原文节选
第三十五条（节选）　建设单位及物业服务人应当协助业主大会筹备组工作，
协助职责核对
-/
def check_8fbd45f5ed53_35 : Rule := ⟨"建设单位及物业服务人", .assistance, "协助", "业主大会筹备组工作"⟩
theorem rule_8fbd45f5ed53_35 (e : Evidence) :
    review check_8fbd45f5ed53_35 e = .met ↔ fulfilled check_8fbd45f5ed53_35 e :=
  met_iff check_8fbd45f5ed53_35 e
example : tests check_8fbd45f5ed53_35 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第四十五条（节选）　省知识产权主管部门和设区的市人民政府应当推动知识产权保护中心、快速维权中心布局，
推动职责核对
-/
def check_4c67cd539f8b_45 : Rule := ⟨"省知识产权主管部门和设区的市人民政府", .promotion, "推动", "知识产权保护中心、快速维权中心布局"⟩
theorem rule_4c67cd539f8b_45 (e : Evidence) :
    review check_4c67cd539f8b_45 e = .met ↔ fulfilled check_4c67cd539f8b_45 e :=
  met_iff check_4c67cd539f8b_45 e
example : tests check_4c67cd539f8b_45 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d30507ca9
原文节选
第十一条（节选）　教育行政管理部门应当促进教育与科技结合，
促进职责核对
-/
def check_e3264b2340ff_11 : Rule := ⟨"教育行政管理部门", .promotion, "促进", "教育与科技结合"⟩
theorem rule_e3264b2340ff_11 (e : Evidence) :
    review check_e3264b2340ff_11 e = .met ↔ fulfilled check_e3264b2340ff_11 e :=
  met_iff check_e3264b2340ff_11 e
example : tests check_e3264b2340ff_11 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第三十八条（节选）　对不适宜继续从事原岗位的秦腔艺术戏曲武功等特殊岗位从业人员，县级以上人民政府有关行政主管部门应当加强转岗培训，
加强工作力度核对
-/
def check_e4bf013a2fbe_38 : Rule := ⟨"对不适宜继续从事原岗位的秦腔艺术戏曲武功等特殊岗位从业人员，县级以上人民政府有关行政主管部门", .strengthen, "加强", "转岗培训"⟩
theorem rule_e4bf013a2fbe_38 (e : Evidence) :
    review check_e4bf013a2fbe_38 e = .met ↔ fulfilled check_e4bf013a2fbe_38 e :=
  met_iff check_e4bf013a2fbe_38 e
example : tests check_e4bf013a2fbe_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第七条（节选）　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处应当加强节水法律法规、节水知识的宣传教育，
加强工作力度核对
-/
def check_d0ebfe740a93_7 : Rule := ⟨"县级以上人民政府及其有关部门、乡镇人民政府、街道办事处", .strengthen, "加强", "节水法律法规、节水知识的宣传教育"⟩
theorem rule_d0ebfe740a93_7 (e : Evidence) :
    review check_d0ebfe740a93_7 e = .met ↔ fulfilled check_d0ebfe740a93_7 e :=
  met_iff check_d0ebfe740a93_7 e
example : tests check_d0ebfe740a93_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第十二条（节选）　邮政企业应当指导和帮助村邮站的建设。
指导帮助职责核对
-/
def check_1dd78c77459d_12 : Rule := ⟨"邮政企业", .combined, "指导和帮助", "村邮站的建设"⟩
theorem rule_1dd78c77459d_12 (e : Evidence) :
    review check_1dd78c77459d_12 e = .met ↔ fulfilled check_1dd78c77459d_12 e :=
  met_iff check_1dd78c77459d_12 e
example : tests check_1dd78c77459d_12 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第二十九条（节选）　县级以上文化主管部门对本级人民政府批准公布的非物质文化遗产代表性项目应当组织制定保护规划。
组织职责核对
-/
def check_cd97ca87bbe7_29 : Rule := ⟨"县级以上文化主管部门对本级人民政府批准公布的非物质文化遗产代表性项目", .coordination, "组织", "制定保护规划"⟩
theorem rule_cd97ca87bbe7_29 (e : Evidence) :
    review check_cd97ca87bbe7_29 e = .met ↔ fulfilled check_cd97ca87bbe7_29 e :=
  met_iff check_cd97ca87bbe7_29 e
example : tests check_cd97ca87bbe7_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第八条（节选）　县级以上人民代表大会财政经济委员会和常务委员会预算工作机构开展预算审查监督工作，应当征求其他专门委员会和常务委员会其他工作机构的意见，
征求职责核对
-/
def check_6fa6cdae210a_8 : Rule := ⟨"县级以上人民代表大会财政经济委员会和常务委员会预算工作机构开展预算审查监督工作，", .procedure, "征求", "其他专门委员会和常务委员会其他工作机构的意见"⟩
theorem rule_6fa6cdae210a_8 (e : Evidence) :
    review check_6fa6cdae210a_8 e = .met ↔ fulfilled check_6fa6cdae210a_8 e :=
  met_iff check_6fa6cdae210a_8 e
example : tests check_6fa6cdae210a_8 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第二十二条（节选）　在保证加碘食盐供应和区域人群碘营养水平适宜的条件下，县级以上盐业主管部门应当指导食盐定点生产企业、批发企业生产供应一定比例的未加碘食盐，
指导职责核对
-/
def check_3dbf31db2e1d_22 : Rule := ⟨"在保证加碘食盐供应和区域人群碘营养水平适宜的条件下，县级以上盐业主管部门", .assistance, "指导", "食盐定点生产企业、批发企业生产供应一定比例的未加碘食盐"⟩
theorem rule_3dbf31db2e1d_22 (e : Evidence) :
    review check_3dbf31db2e1d_22 e = .met ↔ fulfilled check_3dbf31db2e1d_22 e :=
  met_iff check_3dbf31db2e1d_22 e
example : tests check_3dbf31db2e1d_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第二十七条（节选）　省、延安市、黄陵县人民政府应当促进黄帝文化、黄帝陵文化的对外交流与合作，
促进职责核对
-/
def check_8a1329c7f4f4_27 : Rule := ⟨"省、延安市、黄陵县人民政府", .promotion, "促进", "黄帝文化、黄帝陵文化的对外交流与合作"⟩
theorem rule_8a1329c7f4f4_27 (e : Evidence) :
    review check_8a1329c7f4f4_27 e = .met ↔ fulfilled check_8a1329c7f4f4_27 e :=
  met_iff check_8a1329c7f4f4_27 e
example : tests check_8a1329c7f4f4_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
