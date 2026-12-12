import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《临沂商城国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166c5c73b263f
原文节选
第二十条（节选）　市、县（区）人民政府商务部门应当支持市场主体开拓海外市场，
支持职责核对
-/
def check_83876447cc30_20 : Rule := ⟨"市、县（区）人民政府商务部门", .assistance, "支持", "市场主体开拓海外市场"⟩
theorem rule_83876447cc30_20 (e : Evidence) :
    review check_83876447cc30_20 e = .met ↔ fulfilled check_83876447cc30_20 e :=
  met_iff check_83876447cc30_20 e
example : tests check_83876447cc30_20 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第五十六条（节选）　市、县（区）人民政府应当组织有关部门建立调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的纠纷解决机制，
组织职责核对
-/
def check_4042fff46363_56 : Rule := ⟨"市、县（区）人民政府", .coordination, "组织", "有关部门建立调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的纠纷解决机制"⟩
theorem rule_4042fff46363_56 (e : Evidence) :
    review check_4042fff46363_56 e = .met ↔ fulfilled check_4042fff46363_56 e :=
  met_iff check_4042fff46363_56 e
example : tests check_4042fff46363_56 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第八条（节选）　广播、电视、报刊、网络等媒体应当加强健康乡村工作的公益性宣传，
加强工作力度核对
-/
def check_a2182ab675fe_8 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "健康乡村工作的公益性宣传"⟩
theorem rule_a2182ab675fe_8 (e : Evidence) :
    review check_a2182ab675fe_8 e = .met ↔ fulfilled check_a2182ab675fe_8 e :=
  met_iff check_a2182ab675fe_8 e
example : tests check_a2182ab675fe_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第三十七条（节选）　市、县（区）人民政府卫生健康主管部门应当指导乡镇卫生院（社区卫生服务中心）、村卫生室为村民建立健康档案，
指导职责核对
-/
def check_a2182ab675fe_37 : Rule := ⟨"市、县（区）人民政府卫生健康主管部门", .assistance, "指导", "乡镇卫生院（社区卫生服务中心）、村卫生室为村民建立健康档案"⟩
theorem rule_a2182ab675fe_37 (e : Evidence) :
    review check_a2182ab675fe_37 e = .met ↔ fulfilled check_a2182ab675fe_37 e :=
  met_iff check_a2182ab675fe_37 e
example : tests check_a2182ab675fe_37 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第三十八条（节选）　乡镇卫生院（社区卫生服务中心）、村卫生室应当加强健康档案的数据分析和研究应用，
加强工作力度核对
-/
def check_a2182ab675fe_38 : Rule := ⟨"乡镇卫生院（社区卫生服务中心）、村卫生室", .strengthen, "加强", "健康档案的数据分析和研究应用"⟩
theorem rule_a2182ab675fe_38 (e : Evidence) :
    review check_a2182ab675fe_38 e = .met ↔ fulfilled check_a2182ab675fe_38 e :=
  met_iff check_a2182ab675fe_38 e
example : tests check_a2182ab675fe_38 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第六十条（节选）　市、县（区）人民政府应当推进养老服务信息平台建设，
推进职责核对
-/
def check_dfa819ccc36d_60 : Rule := ⟨"市、县（区）人民政府", .promotion, "推进", "养老服务信息平台建设"⟩
theorem rule_dfa819ccc36d_60 (e : Evidence) :
    review check_dfa819ccc36d_60 e = .met ↔ fulfilled check_dfa819ccc36d_60 e :=
  met_iff check_dfa819ccc36d_60 e
example : tests check_dfa819ccc36d_60 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第十三条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_a839ff582847_13 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_a839ff582847_13 (e : Evidence) :
    review check_a839ff582847_13 e = .met ↔ fulfilled check_a839ff582847_13 e :=
  met_iff check_a839ff582847_13 e
example : tests check_a839ff582847_13 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第二十六条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_a839ff582847_26 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_a839ff582847_26 (e : Evidence) :
    review check_a839ff582847_26 e = .met ↔ fulfilled check_a839ff582847_26 e :=
  met_iff check_a839ff582847_26 e
example : tests check_a839ff582847_26 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195132367fe1e5b
原文节选
第十三条（节选）　广播、电视、报刊、网络等媒体应当加强预付卡消费的公益性宣传，
加强工作力度核对
-/
def check_dc396c7c52fb_13 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "预付卡消费的公益性宣传"⟩
theorem rule_dc396c7c52fb_13 (e : Evidence) :
    review check_dc396c7c52fb_13 e = .met ↔ fulfilled check_dc396c7c52fb_13 e :=
  met_iff check_dc396c7c52fb_13 e
example : tests check_dc396c7c52fb_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第十七条（节选）　在大气污染防治重点区域和重污染天气集中出现的季节，市、县（区）人民政府应当组织推行错峰生产。
组织职责核对
-/
def check_e9af02c37e22_17 : Rule := ⟨"在大气污染防治重点区域和重污染天气集中出现的季节，市、县（区）人民政府", .coordination, "组织", "推行错峰生产"⟩
theorem rule_e9af02c37e22_17 (e : Evidence) :
    review check_e9af02c37e22_17 e = .met ↔ fulfilled check_e9af02c37e22_17 e :=
  met_iff check_e9af02c37e22_17 e
example : tests check_e9af02c37e22_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第二十八条（节选）　市、县（区）人民政府应当统筹城乡道路建设，
统筹职责核对
-/
def check_e9af02c37e22_28 : Rule := ⟨"市、县（区）人民政府", .coordination, "统筹", "城乡道路建设"⟩
theorem rule_e9af02c37e22_28 (e : Evidence) :
    review check_e9af02c37e22_28 e = .met ↔ fulfilled check_e9af02c37e22_28 e :=
  met_iff check_e9af02c37e22_28 e
example : tests check_e9af02c37e22_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第八条（节选）　报刊、广播、电视、网络等媒体应当加强文明乡村宣传教育，
加强工作力度核对
-/
def check_5697bfb4a235_8 : Rule := ⟨"报刊、广播、电视、网络等媒体", .strengthen, "加强", "文明乡村宣传教育"⟩
theorem rule_5697bfb4a235_8 (e : Evidence) :
    review check_5697bfb4a235_8 e = .met ↔ fulfilled check_5697bfb4a235_8 e :=
  met_iff check_5697bfb4a235_8 e
example : tests check_5697bfb4a235_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市文明乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c44e208314cb
原文节选
第四十四条（节选）　县（区）人民政府及其有关部门和乡镇人民政府、街道办事处应当支持有条件的村，
支持职责核对
-/
def check_5697bfb4a235_44 : Rule := ⟨"县（区）人民政府及其有关部门和乡镇人民政府、街道办事处", .assistance, "支持", "有条件的村"⟩
theorem rule_5697bfb4a235_44 (e : Evidence) :
    review check_5697bfb4a235_44 e = .met ↔ fulfilled check_5697bfb4a235_44 e :=
  met_iff check_5697bfb4a235_44 e
example : tests check_5697bfb4a235_44 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第十五条（节选）　市、县（区）人民政府应当推动法治文化与沂蒙红色文化、民俗文化、乡土文化融合发展，
推动职责核对
-/
def check_a625f311ba97_15 : Rule := ⟨"市、县（区）人民政府", .promotion, "推动", "法治文化与沂蒙红色文化、民俗文化、乡土文化融合发展"⟩
theorem rule_a625f311ba97_15 (e : Evidence) :
    review check_a625f311ba97_15 e = .met ↔ fulfilled check_a625f311ba97_15 e :=
  met_iff check_a625f311ba97_15 e
example : tests check_a625f311ba97_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第十七条（节选）　广播、电视、报刊、网络等媒体应当加强法治乡村建设的公益性宣传，
加强工作力度核对
-/
def check_a625f311ba97_17 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "法治乡村建设的公益性宣传"⟩
theorem rule_a625f311ba97_17 (e : Evidence) :
    review check_a625f311ba97_17 e = .met ↔ fulfilled check_a625f311ba97_17 e :=
  met_iff check_a625f311ba97_17 e
example : tests check_a625f311ba97_17 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市电力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019513209e361e31
原文节选
第十条（节选）　新建、改建、扩建城市道路、桥梁、隧道、涵洞等基础设施时，应当统筹考虑地下电力电缆和其他地下电力设施，
统筹职责核对
-/
def check_a47a0798b4f2_10 : Rule := ⟨"新建、改建、扩建城市道路、桥梁、隧道、涵洞等基础设施时，", .coordination, "统筹", "考虑地下电力电缆和其他地下电力设施"⟩
theorem rule_a47a0798b4f2_10 (e : Evidence) :
    review check_a47a0798b4f2_10 e = .met ↔ fulfilled check_a47a0798b4f2_10 e :=
  met_iff check_a47a0798b4f2_10 e
example : tests check_a47a0798b4f2_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第四十条（节选）　市、县（区）有关部门、单位应当组织编辑出版沂蒙精神系列读物，
组织职责核对
-/
def check_8f262eb76525_40 : Rule := ⟨"市、县（区）有关部门、单位", .coordination, "组织", "编辑出版沂蒙精神系列读物"⟩
theorem rule_8f262eb76525_40 (e : Evidence) :
    review check_8f262eb76525_40 e = .met ↔ fulfilled check_8f262eb76525_40 e :=
  met_iff check_8f262eb76525_40 e
example : tests check_8f262eb76525_40 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市蒙山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241dbb6e6a8f
原文节选
第十九条（节选）　蒙山风景名胜区管理机构在重点保护区内从事建设活动，在依法办理许可前，应当征求市风景名胜区主管部门的意见。
征求职责核对
-/
def check_211ac0401dbe_19 : Rule := ⟨"蒙山风景名胜区管理机构在重点保护区内从事建设活动，在依法办理许可前，", .procedure, "征求", "市风景名胜区主管部门的意见"⟩
theorem rule_211ac0401dbe_19 (e : Evidence) :
    review check_211ac0401dbe_19 e = .met ↔ fulfilled check_211ac0401dbe_19 e :=
  met_iff check_211ac0401dbe_19 e
example : tests check_211ac0401dbe_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第九条（节选）　饮用水水源地的确定应当统筹安排地表水和地下水，
统筹职责核对
-/
def check_24b216551924_9 : Rule := ⟨"饮用水水源地的确定", .coordination, "统筹", "安排地表水和地下水"⟩
theorem rule_24b216551924_9 (e : Evidence) :
    review check_24b216551924_9 e = .met ↔ fulfilled check_24b216551924_9 e :=
  met_iff check_24b216551924_9 e
example : tests check_24b216551924_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
