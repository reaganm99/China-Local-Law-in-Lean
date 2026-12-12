import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第四条（节选）　市人民政府各行政管理部门以及相关区人民政府应当在各自的职责范围内，协助推进知识城的建设和发展。
职责分工事项
-/
def check_49c462488d24_4 : Rule := ⟨.allocated, "市人民政府各行政管理部门以及相关区人民政府", "协助推进知识城的建设和发展"⟩
theorem rule_49c462488d24_4 (x : Record) :
    assess check_49c462488d24_4 x = .missing ↔
      x.inScope check_49c462488d24_4.office check_49c462488d24_4.matter = .yes ∧
      allocation check_49c462488d24_4 x = .yes ∧ x.performed check_49c462488d24_4.office check_49c462488d24_4.matter = .no :=
  missing_iff _ _
example : tests check_49c462488d24_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第六条（节选）　市人民政府相关职能部门、属地区人民政府应当按照各自职责协同推进临空经济区的建设和发展。
职责分工事项
-/
def check_4c678874e1e1_6 : Rule := ⟨.allocated, "市人民政府相关职能部门、属地区人民政府", "协同推进临空经济区的建设和发展"⟩
theorem rule_4c678874e1e1_6 (x : Record) :
    assess check_4c678874e1e1_6 x = .missing ↔
      x.inScope check_4c678874e1e1_6.office check_4c678874e1e1_6.matter = .yes ∧
      allocation check_4c678874e1e1_6 x = .yes ∧ x.performed check_4c678874e1e1_6.office check_4c678874e1e1_6.matter = .no :=
  missing_iff _ _
example : tests check_4c678874e1e1_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市传统风貌建筑保护规定》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892e26c908628a
原文节选
第五条（节选）　住房城乡建设部门负责传统风貌建筑的工程质量监管、限额以上工程施工审批和房屋使用、结构安全、修缮的监管等工作。
直接负责事项
-/
def check_c6754fa86e76_5 : Rule := ⟨.direct, "住房城乡建设部门", "传统风貌建筑的工程质量监管、限额以上工程施工审批和房屋使用、结构安全、修缮的监管等工作"⟩
theorem rule_c6754fa86e76_5 (x : Record) :
    assess check_c6754fa86e76_5 x = .missing ↔
      x.inScope check_c6754fa86e76_5.office check_c6754fa86e76_5.matter = .yes ∧
      allocation check_c6754fa86e76_5 x = .yes ∧ x.performed check_c6754fa86e76_5.office check_c6754fa86e76_5.matter = .no :=
  missing_iff _ _
example : tests check_c6754fa86e76_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第四条（节选）　公安机关负责对违反飞行管理规定、扰乱公共秩序或者危及公共安全的无人驾驶航空器依法采取处置措施。
直接负责事项
-/
def check_565ba11932a5_4 : Rule := ⟨.direct, "公安机关", "对违反飞行管理规定、扰乱公共秩序或者危及公共安全的无人驾驶航空器依法采取处置措施"⟩
theorem rule_565ba11932a5_4 (x : Record) :
    assess check_565ba11932a5_4 x = .missing ↔
      x.inScope check_565ba11932a5_4.office check_565ba11932a5_4.matter = .yes ∧
      allocation check_565ba11932a5_4 x = .yes ∧ x.performed check_565ba11932a5_4.office check_565ba11932a5_4.matter = .no :=
  missing_iff _ _
example : tests check_565ba11932a5_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016be00b4e9930f7
原文节选
第五条（节选）　区供水行政主管部门负责本行政区域内供水用水的行政管理工作。
直接负责事项
-/
def check_4e2181b9fd90_5 : Rule := ⟨.direct, "区供水行政主管部门", "本行政区域内供水用水的行政管理工作"⟩
theorem rule_4e2181b9fd90_5 (x : Record) :
    assess check_4e2181b9fd90_5 x = .missing ↔
      x.inScope check_4e2181b9fd90_5.office check_4e2181b9fd90_5.matter = .yes ∧
      allocation check_4e2181b9fd90_5 x = .yes ∧ x.performed check_4e2181b9fd90_5.office check_4e2181b9fd90_5.matter = .no :=
  missing_iff _ _
example : tests check_4e2181b9fd90_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第五条（节选）　区电力行政主管部门负责本行政区域内的供用电管理工作。
直接负责事项
-/
def check_29dd1a75d8ad_5 : Rule := ⟨.direct, "区电力行政主管部门", "本行政区域内的供用电管理工作"⟩
theorem rule_29dd1a75d8ad_5 (x : Record) :
    assess check_29dd1a75d8ad_5 x = .missing ↔
      x.inScope check_29dd1a75d8ad_5.office check_29dd1a75d8ad_5.matter = .yes ∧
      allocation check_29dd1a75d8ad_5 x = .yes ∧ x.performed check_29dd1a75d8ad_5.office check_29dd1a75d8ad_5.matter = .no :=
  missing_iff _ _
example : tests check_29dd1a75d8ad_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第五条（节选）　区司法行政部门负责本行政区域依法行政的规划、协调、指导、监督、考核等工作。
直接负责事项
-/
def check_d6ee9170b8fc_5 : Rule := ⟨.direct, "区司法行政部门", "本行政区域依法行政的规划、协调、指导、监督、考核等工作"⟩
theorem rule_d6ee9170b8fc_5 (x : Record) :
    assess check_d6ee9170b8fc_5 x = .missing ↔
      x.inScope check_d6ee9170b8fc_5.office check_d6ee9170b8fc_5.matter = .yes ∧
      allocation check_d6ee9170b8fc_5 x = .yes ∧ x.performed check_d6ee9170b8fc_5.office check_d6ee9170b8fc_5.matter = .no :=
  missing_iff _ _
example : tests check_d6ee9170b8fc_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第三条（节选）　区交通运输行政主管部门负责本行政区域内停车场管理工作。
直接负责事项
-/
def check_bf1f06d0e7b9_3 : Rule := ⟨.direct, "区交通运输行政主管部门", "本行政区域内停车场管理工作"⟩
theorem rule_bf1f06d0e7b9_3 (x : Record) :
    assess check_bf1f06d0e7b9_3 x = .missing ↔
      x.inScope check_bf1f06d0e7b9_3.office check_bf1f06d0e7b9_3.matter = .yes ∧
      allocation check_bf1f06d0e7b9_3 x = .yes ∧ x.performed check_bf1f06d0e7b9_3.office check_bf1f06d0e7b9_3.matter = .no :=
  missing_iff _ _
example : tests check_bf1f06d0e7b9_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市公共休闲场地安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce70e73a52ee0
原文节选
第五条（节选）　园林行政管理部门负责公园内车辆、滑行工具以及其他用具的监督管理工作。
直接负责事项
-/
def check_30aecd2efb42_5 : Rule := ⟨.direct, "园林行政管理部门", "公园内车辆、滑行工具以及其他用具的监督管理工作"⟩
theorem rule_30aecd2efb42_5 (x : Record) :
    assess check_30aecd2efb42_5 x = .missing ↔
      x.inScope check_30aecd2efb42_5.office check_30aecd2efb42_5.matter = .yes ∧
      allocation check_30aecd2efb42_5 x = .yes ∧ x.performed check_30aecd2efb42_5.office check_30aecd2efb42_5.matter = .no :=
  missing_iff _ _
example : tests check_30aecd2efb42_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第四条（节选）　区文化行政主管部门负责本行政区域内公共图书馆事业的管理工作。
直接负责事项
-/
def check_c0555304d246_4 : Rule := ⟨.direct, "区文化行政主管部门", "本行政区域内公共图书馆事业的管理工作"⟩
theorem rule_c0555304d246_4 (x : Record) :
    assess check_c0555304d246_4 x = .missing ↔
      x.inScope check_c0555304d246_4.office check_c0555304d246_4.matter = .yes ∧
      allocation check_c0555304d246_4 x = .yes ∧ x.performed check_c0555304d246_4.office check_c0555304d246_4.matter = .no :=
  missing_iff _ _
example : tests check_c0555304d246_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第十八条（节选）　市交通行政主管部门负责组织本市越秀、荔湾、海珠、天河、黄埔、白云等区和跨区公共汽车电车线路经营许可的招标。
直接负责事项
-/
def check_ac70a1a9a5c4_18 : Rule := ⟨.direct, "市交通行政主管部门", "组织本市越秀、荔湾、海珠、天河、黄埔、白云等区和跨区公共汽车电车线路经营许可的招标"⟩
theorem rule_ac70a1a9a5c4_18 (x : Record) :
    assess check_ac70a1a9a5c4_18 x = .missing ↔
      x.inScope check_ac70a1a9a5c4_18.office check_ac70a1a9a5c4_18.matter = .yes ∧
      allocation check_ac70a1a9a5c4_18 x = .yes ∧ x.performed check_ac70a1a9a5c4_18.office check_ac70a1a9a5c4_18.matter = .no :=
  missing_iff _ _
example : tests check_ac70a1a9a5c4_18 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第五条（节选）　区园林行政主管部门负责本行政区域内公园的管理工作。
直接负责事项
-/
def check_7f49e8eb3eca_5 : Rule := ⟨.direct, "区园林行政主管部门", "本行政区域内公园的管理工作"⟩
theorem rule_7f49e8eb3eca_5 (x : Record) :
    assess check_7f49e8eb3eca_5 x = .missing ↔
      x.inScope check_7f49e8eb3eca_5.office check_7f49e8eb3eca_5.matter = .yes ∧
      allocation check_7f49e8eb3eca_5 x = .yes ∧ x.performed check_7f49e8eb3eca_5.office check_7f49e8eb3eca_5.matter = .no :=
  missing_iff _ _
example : tests check_7f49e8eb3eca_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第六条（节选）　公园管理机构负责公园的日常管理和服务工作。
直接负责事项
-/
def check_7f49e8eb3eca_6 : Rule := ⟨.direct, "公园管理机构", "公园的日常管理和服务工作"⟩
theorem rule_7f49e8eb3eca_6 (x : Record) :
    assess check_7f49e8eb3eca_6 x = .missing ↔
      x.inScope check_7f49e8eb3eca_6.office check_7f49e8eb3eca_6.matter = .yes ∧
      allocation check_7f49e8eb3eca_6 x = .yes ∧ x.performed check_7f49e8eb3eca_6.office check_7f49e8eb3eca_6.matter = .no :=
  missing_iff _ _
example : tests check_7f49e8eb3eca_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a36ee7e8803fd
原文节选
第五条（节选）　政府其他部门按照各自职责，做好养老服务相关工作。
职责分工事项
-/
def check_9082bdd79955_5 : Rule := ⟨.allocated, "政府其他部门", "做好养老服务相关工作"⟩
theorem rule_9082bdd79955_5 (x : Record) :
    assess check_9082bdd79955_5 x = .missing ↔
      x.inScope check_9082bdd79955_5.office check_9082bdd79955_5.matter = .yes ∧
      allocation check_9082bdd79955_5 x = .yes ∧ x.performed check_9082bdd79955_5.office check_9082bdd79955_5.matter = .no :=
  missing_iff _ _
example : tests check_9082bdd79955_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第三条（节选）　区文物行政主管部门负责本辖区范围内博物馆的监督管理工作。
直接负责事项
-/
def check_a7d4bffbd845_3 : Rule := ⟨.direct, "区文物行政主管部门", "本辖区范围内博物馆的监督管理工作"⟩
theorem rule_a7d4bffbd845_3 (x : Record) :
    assess check_a7d4bffbd845_3 x = .missing ↔
      x.inScope check_a7d4bffbd845_3.office check_a7d4bffbd845_3.matter = .yes ∧
      allocation check_a7d4bffbd845_3 x = .yes ∧ x.performed check_a7d4bffbd845_3.office check_a7d4bffbd845_3.matter = .no :=
  missing_iff _ _
example : tests check_a7d4bffbd845_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第六条（节选）　文化广电旅游部门负责文物、非物质文化遗产等的保护和监督管理工作。
直接负责事项
-/
def check_f9130055c8cc_6 : Rule := ⟨.direct, "文化广电旅游部门", "文物、非物质文化遗产等的保护和监督管理工作"⟩
theorem rule_f9130055c8cc_6 (x : Record) :
    assess check_f9130055c8cc_6 x = .missing ↔
      x.inScope check_f9130055c8cc_6.office check_f9130055c8cc_6.matter = .yes ∧
      allocation check_f9130055c8cc_6 x = .yes ∧ x.performed check_f9130055c8cc_6.office check_f9130055c8cc_6.matter = .no :=
  missing_iff _ _
example : tests check_f9130055c8cc_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692ed91aa22bf
原文节选
第五条（节选）　发展和改革、工业和信息化、农业农村、城市管理和综合执法等部门按照各自职责做好反餐饮浪费相关工作。
职责分工事项
-/
def check_dda2d2695802_5 : Rule := ⟨.allocated, "发展和改革、工业和信息化、农业农村、城市管理和综合执法等部门", "做好反餐饮浪费相关工作"⟩
theorem rule_dda2d2695802_5 (x : Record) :
    assess check_dda2d2695802_5 x = .missing ↔
      x.inScope check_dda2d2695802_5.office check_dda2d2695802_5.matter = .yes ∧
      allocation check_dda2d2695802_5 x = .yes ∧ x.performed check_dda2d2695802_5.office check_dda2d2695802_5.matter = .no :=
  missing_iff _ _
example : tests check_dda2d2695802_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第四条（节选）　区民政部门负责本行政区域内的地名管理工作。
直接负责事项
-/
def check_0bddd17f4d7f_4 : Rule := ⟨.direct, "区民政部门", "本行政区域内的地名管理工作"⟩
theorem rule_0bddd17f4d7f_4 (x : Record) :
    assess check_0bddd17f4d7f_4 x = .missing ↔
      x.inScope check_0bddd17f4d7f_4.office check_0bddd17f4d7f_4.matter = .yes ∧
      allocation check_0bddd17f4d7f_4 x = .yes ∧ x.performed check_0bddd17f4d7f_4.office check_0bddd17f4d7f_4.matter = .no :=
  missing_iff _ _
example : tests check_0bddd17f4d7f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第五条（节选）　区人民政府负责组织实施本行政区域内的城中村改造工作。
直接负责事项
-/
def check_b0f3d1000090_5 : Rule := ⟨.direct, "区人民政府", "组织实施本行政区域内的城中村改造工作"⟩
theorem rule_b0f3d1000090_5 (x : Record) :
    assess check_b0f3d1000090_5 x = .missing ↔
      x.inScope check_b0f3d1000090_5.office check_b0f3d1000090_5.matter = .yes ∧
      allocation check_b0f3d1000090_5 x = .yes ∧ x.performed check_b0f3d1000090_5.office check_b0f3d1000090_5.matter = .no :=
  missing_iff _ _
example : tests check_b0f3d1000090_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市城中村改造条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4ce617317377
原文节选
第六条（节选）　市规划和自然资源部门负责城中村改造规划和用地管理工作。
直接负责事项
-/
def check_b0f3d1000090_6 : Rule := ⟨.direct, "市规划和自然资源部门", "城中村改造规划和用地管理工作"⟩
theorem rule_b0f3d1000090_6 (x : Record) :
    assess check_b0f3d1000090_6 x = .missing ↔
      x.inScope check_b0f3d1000090_6.office check_b0f3d1000090_6.matter = .yes ∧
      allocation check_b0f3d1000090_6 x = .yes ∧ x.performed check_b0f3d1000090_6.office check_b0f3d1000090_6.matter = .no :=
  missing_iff _ _
example : tests check_b0f3d1000090_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市城市快速路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668
原文节选
第三条（节选）　规划、建设、国土、市场监督管理等有关部门应当依照各自的职责，协助做好城市快速路路政管理工作。
职责分工事项
-/
def check_2697bb2360ec_3 : Rule := ⟨.allocated, "规划、建设、国土、市场监督管理等有关部门", "协助做好城市快速路路政管理工作"⟩
theorem rule_2697bb2360ec_3 (x : Record) :
    assess check_2697bb2360ec_3 x = .missing ↔
      x.inScope check_2697bb2360ec_3.office check_2697bb2360ec_3.matter = .yes ∧
      allocation check_2697bb2360ec_3 x = .yes ∧ x.performed check_2697bb2360ec_3.office check_2697bb2360ec_3.matter = .no :=
  missing_iff _ _
example : tests check_2697bb2360ec_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第六条（节选）　市发展改革部门和市财政部门负责政府投资的城市轨道交通建设资金的筹集和管理。
直接负责事项
-/
def check_bd6d64d17615_6 : Rule := ⟨.direct, "市发展改革部门和市财政部门", "政府投资的城市轨道交通建设资金的筹集和管理"⟩
theorem rule_bd6d64d17615_6 (x : Record) :
    assess check_bd6d64d17615_6 x = .missing ↔
      x.inScope check_bd6d64d17615_6.office check_bd6d64d17615_6.matter = .yes ∧
      allocation check_bd6d64d17615_6 x = .yes ∧ x.performed check_bd6d64d17615_6.office check_bd6d64d17615_6.matter = .no :=
  missing_iff _ _
example : tests check_bd6d64d17615_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第四条（节选）　市自然资源行政主管部门负责房地产登记管理工作和本办法的组织实施。
直接负责事项
-/
def check_05334fdfe300_4 : Rule := ⟨.direct, "市自然资源行政主管部门", "房地产登记管理工作和本办法的组织实施"⟩
theorem rule_05334fdfe300_4 (x : Record) :
    assess check_05334fdfe300_4 x = .missing ↔
      x.inScope check_05334fdfe300_4.office check_05334fdfe300_4.matter = .yes ∧
      allocation check_05334fdfe300_4 x = .yes ∧ x.performed check_05334fdfe300_4.office check_05334fdfe300_4.matter = .no :=
  missing_iff _ _
example : tests check_05334fdfe300_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第四条（节选）　区教育行政主管部门负责本行政区域内学校的安全管理工作。
直接负责事项
-/
def check_ae4730b3c2da_4 : Rule := ⟨.direct, "区教育行政主管部门", "本行政区域内学校的安全管理工作"⟩
theorem rule_ae4730b3c2da_4 (x : Record) :
    assess check_ae4730b3c2da_4 x = .missing ↔
      x.inScope check_ae4730b3c2da_4.office check_ae4730b3c2da_4.matter = .yes ∧
      allocation check_ae4730b3c2da_4 x = .yes ∧ x.performed check_ae4730b3c2da_4.office check_ae4730b3c2da_4.matter = .no :=
  missing_iff _ _
example : tests check_ae4730b3c2da_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a4ae65283527
原文节选
第三十八条（节选）　文化广电旅游、市场监督管理、公安、民政、体育、烟草专卖、城市管理综合执法等部门应当按照各自职责，对学校周边违法经营行为进行监督管理。
职责分工事项
-/
def check_ae4730b3c2da_38 : Rule := ⟨.allocated, "文化广电旅游、市场监督管理、公安、民政、体育、烟草专卖、城市管理综合执法等部门", "对学校周边违法经营行为进行监督管理"⟩
theorem rule_ae4730b3c2da_38 (x : Record) :
    assess check_ae4730b3c2da_38 x = .missing ↔
      x.inScope check_ae4730b3c2da_38.office check_ae4730b3c2da_38.matter = .yes ∧
      allocation check_ae4730b3c2da_38 x = .yes ∧ x.performed check_ae4730b3c2da_38.office check_ae4730b3c2da_38.matter = .no :=
  missing_iff _ _
example : tests check_ae4730b3c2da_38 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第五条（节选）　区宗教事务部门负责本行政区域的宗教事务管理工作。
直接负责事项
-/
def check_e73e734fcea9_5 : Rule := ⟨.direct, "区宗教事务部门", "本行政区域的宗教事务管理工作"⟩
theorem rule_e73e734fcea9_5 (x : Record) :
    assess check_e73e734fcea9_5 x = .missing ↔
      x.inScope check_e73e734fcea9_5.office check_e73e734fcea9_5.matter = .yes ∧
      allocation check_e73e734fcea9_5 x = .yes ∧ x.performed check_e73e734fcea9_5.office check_e73e734fcea9_5.matter = .no :=
  missing_iff _ _
example : tests check_e73e734fcea9_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第四条（节选）　区城市管理行政主管部门负责本行政区域的市容环境卫生管理工作。
直接负责事项
-/
def check_96bfb17d468d_4 : Rule := ⟨.direct, "区城市管理行政主管部门", "本行政区域的市容环境卫生管理工作"⟩
theorem rule_96bfb17d468d_4 (x : Record) :
    assess check_96bfb17d468d_4 x = .missing ↔
      x.inScope check_96bfb17d468d_4.office check_96bfb17d468d_4.matter = .yes ∧
      allocation check_96bfb17d468d_4 x = .yes ∧ x.performed check_96bfb17d468d_4.office check_96bfb17d468d_4.matter = .no :=
  missing_iff _ _
example : tests check_96bfb17d468d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市建筑废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019908422a5a26b1
原文节选
第四条（节选）　区城市管理综合执法部门负责本行政区域内建筑废弃物的具体管理工作。
直接负责事项
-/
def check_a50098e4f01b_4 : Rule := ⟨.direct, "区城市管理综合执法部门", "本行政区域内建筑废弃物的具体管理工作"⟩
theorem rule_a50098e4f01b_4 (x : Record) :
    assess check_a50098e4f01b_4 x = .missing ↔
      x.inScope check_a50098e4f01b_4.office check_a50098e4f01b_4.matter = .yes ∧
      allocation check_a50098e4f01b_4 x = .yes ∧ x.performed check_a50098e4f01b_4.office check_a50098e4f01b_4.matter = .no :=
  missing_iff _ _
example : tests check_a50098e4f01b_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市快递条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892e212ae06655
原文节选
第四条（节选）　发展改革、公安、人力资源社会保障、规划和自然资源、生态环境、住房城乡建设、交通运输、商务等部门在各自职责范围内做好对快递业的监督管理工作。
职责分工事项
-/
def check_66dcc5a3f5d9_4 : Rule := ⟨.allocated, "发展改革、公安、人力资源社会保障、规划和自然资源、生态环境、住房城乡建设、交通运输、商务等部门", "做好对快递业的监督管理工作"⟩
theorem rule_66dcc5a3f5d9_4 (x : Record) :
    assess check_66dcc5a3f5d9_4 x = .missing ↔
      x.inScope check_66dcc5a3f5d9_4.office check_66dcc5a3f5d9_4.matter = .yes ∧
      allocation check_66dcc5a3f5d9_4 x = .yes ∧ x.performed check_66dcc5a3f5d9_4.office check_66dcc5a3f5d9_4.matter = .no :=
  missing_iff _ _
example : tests check_66dcc5a3f5d9_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36f2629d044e
原文节选
第四条（节选）　区民政部门负责本行政区域内的慈善工作。
直接负责事项
-/
def check_c057acaf272e_4 : Rule := ⟨.direct, "区民政部门", "本行政区域内的慈善工作"⟩
theorem rule_c057acaf272e_4 (x : Record) :
    assess check_c057acaf272e_4 x = .missing ↔
      x.inScope check_c057acaf272e_4.office check_c057acaf272e_4.matter = .yes ∧
      allocation check_c057acaf272e_4 x = .yes ∧ x.performed check_c057acaf272e_4.office check_c057acaf272e_4.matter = .no :=
  missing_iff _ _
example : tests check_c057acaf272e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a765699f6188b
原文节选
第三条（节选）　区住房城乡建设行政主管部门负责具体管理、监督本行政区域内房屋使用安全工作。
直接负责事项
-/
def check_f9097eda5949_3 : Rule := ⟨.direct, "区住房城乡建设行政主管部门", "具体管理、监督本行政区域内房屋使用安全工作"⟩
theorem rule_f9097eda5949_3 (x : Record) :
    assess check_f9097eda5949_3 x = .missing ↔
      x.inScope check_f9097eda5949_3.office check_f9097eda5949_3.matter = .yes ∧
      allocation check_f9097eda5949_3 x = .yes ∧ x.performed check_f9097eda5949_3.office check_f9097eda5949_3.matter = .no :=
  missing_iff _ _
example : tests check_f9097eda5949_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市房屋租赁管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174099f4b89500a
原文节选
第三条（节选）　公安机关负责房屋租赁的治安管理和房屋租赁当事人的居住登记。
直接负责事项
-/
def check_10f9a8bd0f4f_3 : Rule := ⟨.direct, "公安机关", "房屋租赁的治安管理和房屋租赁当事人的居住登记"⟩
theorem rule_10f9a8bd0f4f_3 (x : Record) :
    assess check_10f9a8bd0f4f_3 x = .missing ↔
      x.inScope check_10f9a8bd0f4f_3.office check_10f9a8bd0f4f_3.matter = .yes ∧
      allocation check_10f9a8bd0f4f_3 x = .yes ∧ x.performed check_10f9a8bd0f4f_3.office check_10f9a8bd0f4f_3.matter = .no :=
  missing_iff _ _
example : tests check_10f9a8bd0f4f_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第五条（节选）　区水务行政主管部门负责本行政区域内排水日常监督管理工作。
直接负责事项
-/
def check_a15888d3b283_5 : Rule := ⟨.direct, "区水务行政主管部门", "本行政区域内排水日常监督管理工作"⟩
theorem rule_a15888d3b283_5 (x : Record) :
    assess check_a15888d3b283_5 x = .missing ↔
      x.inScope check_a15888d3b283_5.office check_a15888d3b283_5.matter = .yes ∧
      allocation check_a15888d3b283_5 x = .yes ∧ x.performed check_a15888d3b283_5.office check_a15888d3b283_5.matter = .no :=
  missing_iff _ _
example : tests check_a15888d3b283_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fa9fb883a70
原文节选
第三条（节选）　行政机关按照各自职责做好政务服务工作。
职责分工事项
-/
def check_8965c6c24b5d_3 : Rule := ⟨.allocated, "行政机关", "做好政务服务工作"⟩
theorem rule_8965c6c24b5d_3 (x : Record) :
    assess check_8965c6c24b5d_3 x = .missing ↔
      x.inScope check_8965c6c24b5d_3.office check_8965c6c24b5d_3.matter = .yes ∧
      allocation check_8965c6c24b5d_3 x = .yes ∧ x.performed check_8965c6c24b5d_3.office check_8965c6c24b5d_3.matter = .no :=
  missing_iff _ _
example : tests check_8965c6c24b5d_3 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第三条（节选）　市、区数据主管部门负责推进、指导、监督本行政区域内数据管理工作。
直接负责事项
-/
def check_97846c2bffa8_3 : Rule := ⟨.direct, "市、区数据主管部门", "推进、指导、监督本行政区域内数据管理工作"⟩
theorem rule_97846c2bffa8_3 (x : Record) :
    assess check_97846c2bffa8_3 x = .missing ↔
      x.inScope check_97846c2bffa8_3.office check_97846c2bffa8_3.matter = .yes ∧
      allocation check_97846c2bffa8_3 x = .yes ∧ x.performed check_97846c2bffa8_3.office check_97846c2bffa8_3.matter = .no :=
  missing_iff _ _
example : tests check_97846c2bffa8_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市文物保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b97c79df4eaf
原文节选
第三条（节选）　市、区人民政府负责本行政区域内的文物保护工作。
直接负责事项
-/
def check_e055e87aa3da_3 : Rule := ⟨.direct, "市、区人民政府", "本行政区域内的文物保护工作"⟩
theorem rule_e055e87aa3da_3 (x : Record) :
    assess check_e055e87aa3da_3 x = .missing ↔
      x.inScope check_e055e87aa3da_3.office check_e055e87aa3da_3.matter = .yes ∧
      allocation check_e055e87aa3da_3 x = .yes ∧ x.performed check_e055e87aa3da_3.office check_e055e87aa3da_3.matter = .no :=
  missing_iff _ _
example : tests check_e055e87aa3da_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第四条（节选）　区旅游行政主管部门负责本辖区内旅游管理工作。
直接负责事项
-/
def check_f7b9a5611aae_4 : Rule := ⟨.direct, "区旅游行政主管部门", "本辖区内旅游管理工作"⟩
theorem rule_f7b9a5611aae_4 (x : Record) :
    assess check_f7b9a5611aae_4 x = .missing ↔
      x.inScope check_f7b9a5611aae_4.office check_f7b9a5611aae_4.matter = .yes ∧
      allocation check_f7b9a5611aae_4 x = .yes ∧ x.performed check_f7b9a5611aae_4.office check_f7b9a5611aae_4.matter = .no :=
  missing_iff _ _
example : tests check_f7b9a5611aae_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第十二条（节选）　区旅游行政主管部门负责组织本地区的旅游宣传推广活动。
直接负责事项
-/
def check_f7b9a5611aae_12 : Rule := ⟨.direct, "区旅游行政主管部门", "组织本地区的旅游宣传推广活动"⟩
theorem rule_f7b9a5611aae_12 (x : Record) :
    assess check_f7b9a5611aae_12 x = .missing ↔
      x.inScope check_f7b9a5611aae_12.office check_f7b9a5611aae_12.matter = .yes ∧
      allocation check_f7b9a5611aae_12 x = .yes ∧ x.performed check_f7b9a5611aae_12.office check_f7b9a5611aae_12.matter = .no :=
  missing_iff _ _
example : tests check_f7b9a5611aae_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第五条（节选）　市公安机关负责智能网联汽车道路交通安全管理等工作。
直接负责事项
-/
def check_892ede9c75cb_5 : Rule := ⟨.direct, "市公安机关", "智能网联汽车道路交通安全管理等工作"⟩
theorem rule_892ede9c75cb_5 (x : Record) :
    assess check_892ede9c75cb_5 x = .missing ↔
      x.inScope check_892ede9c75cb_5.office check_892ede9c75cb_5.matter = .yes ∧
      allocation check_892ede9c75cb_5 x = .yes ∧ x.performed check_892ede9c75cb_5.office check_892ede9c75cb_5.matter = .no :=
  missing_iff _ _
example : tests check_892ede9c75cb_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第四条（节选）　区环境保护行政主管部门负责对所辖区域内的机动车排气污染防治实施监督管理。
直接负责事项
-/
def check_a1515c96c81a_4 : Rule := ⟨.direct, "区环境保护行政主管部门", "对所辖区域内的机动车排气污染防治实施监督管理"⟩
theorem rule_a1515c96c81a_4 (x : Record) :
    assess check_a1515c96c81a_4 x = .missing ↔
      x.inScope check_a1515c96c81a_4.office check_a1515c96c81a_4.matter = .yes ∧
      allocation check_a1515c96c81a_4 x = .yes ∧ x.performed check_a1515c96c81a_4.office check_a1515c96c81a_4.matter = .no :=
  missing_iff _ _
example : tests check_a1515c96c81a_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第四条（节选）　区林业行政主管部门负责本辖区所属森林公园管理工作。
直接负责事项
-/
def check_0b64f3448075_4 : Rule := ⟨.direct, "区林业行政主管部门", "本辖区所属森林公园管理工作"⟩
theorem rule_0b64f3448075_4 (x : Record) :
    assess check_0b64f3448075_4 x = .missing ↔
      x.inScope check_0b64f3448075_4.office check_0b64f3448075_4.matter = .yes ∧
      allocation check_0b64f3448075_4 x = .yes ∧ x.performed check_0b64f3448075_4.office check_0b64f3448075_4.matter = .no :=
  missing_iff _ _
example : tests check_0b64f3448075_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第四十一条（节选）　市水务行政主管部门负责流溪河流域水资源的统一管理和监督工作。
直接负责事项
-/
def check_d74ff28c1361_41 : Rule := ⟨.direct, "市水务行政主管部门", "流溪河流域水资源的统一管理和监督工作"⟩
theorem rule_d74ff28c1361_41 (x : Record) :
    assess check_d74ff28c1361_41 x = .missing ↔
      x.inScope check_d74ff28c1361_41.office check_d74ff28c1361_41.matter = .yes ∧
      allocation check_d74ff28c1361_41 x = .yes ∧ x.performed check_d74ff28c1361_41.office check_d74ff28c1361_41.matter = .no :=
  missing_iff _ _
example : tests check_d74ff28c1361_41 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第三条（节选）　市、区人民政府负责本行政区域内的消防工作。
直接负责事项
-/
def check_6ed59a425910_3 : Rule := ⟨.direct, "市、区人民政府", "本行政区域内的消防工作"⟩
theorem rule_6ed59a425910_3 (x : Record) :
    assess check_6ed59a425910_3 x = .missing ↔
      x.inScope check_6ed59a425910_3.office check_6ed59a425910_3.matter = .yes ∧
      allocation check_6ed59a425910_3 x = .yes ∧ x.performed check_6ed59a425910_3.office check_6ed59a425910_3.matter = .no :=
  missing_iff _ _
example : tests check_6ed59a425910_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市烟花爆竹安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176219334634cb6
原文节选
第三条（节选）　区公安机关负责本行政区域内烟花爆竹非经营性储存、运输、携带、燃放的公共安全管理工作。
直接负责事项
-/
def check_f869bbc21598_3 : Rule := ⟨.direct, "区公安机关", "本行政区域内烟花爆竹非经营性储存、运输、携带、燃放的公共安全管理工作"⟩
theorem rule_f869bbc21598_3 (x : Record) :
    assess check_f869bbc21598_3 x = .missing ↔
      x.inScope check_f869bbc21598_3.office check_f869bbc21598_3.matter = .yes ∧
      allocation check_f869bbc21598_3 x = .yes ∧ x.performed check_f869bbc21598_3.office check_f869bbc21598_3.matter = .no :=
  missing_iff _ _
example : tests check_f869bbc21598_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第三条（节选）　交通运输部门负责对燃气道路运输依法实施监督管理。
直接负责事项
-/
def check_bec106dd19b2_3 : Rule := ⟨.direct, "交通运输部门", "对燃气道路运输依法实施监督管理"⟩
theorem rule_bec106dd19b2_3 (x : Record) :
    assess check_bec106dd19b2_3 x = .missing ↔
      x.inScope check_bec106dd19b2_3.office check_bec106dd19b2_3.matter = .yes ∧
      allocation check_bec106dd19b2_3 x = .yes ∧ x.performed check_bec106dd19b2_3.office check_bec106dd19b2_3.matter = .no :=
  missing_iff _ _
example : tests check_bec106dd19b2_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第十二条（节选）　燃气管理部门负责市政管道燃气设施建设工程的监督管理。
直接负责事项
-/
def check_bec106dd19b2_12 : Rule := ⟨.direct, "燃气管理部门", "市政管道燃气设施建设工程的监督管理"⟩
theorem rule_bec106dd19b2_12 (x : Record) :
    assess check_bec106dd19b2_12 x = .missing ↔
      x.inScope check_bec106dd19b2_12.office check_bec106dd19b2_12.matter = .yes ∧
      allocation check_bec106dd19b2_12 x = .yes ∧ x.performed check_bec106dd19b2_12.office check_bec106dd19b2_12.matter = .no :=
  missing_iff _ _
example : tests check_bec106dd19b2_12 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市物业小区电动汽车充电设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d0971010781
原文节选
第四条（节选）　区工业和信息化主管部门负责本行政区域内充电设施工作的指导、协调和监督管理。
直接负责事项
-/
def check_1fe36ad3fe2d_4 : Rule := ⟨.direct, "区工业和信息化主管部门", "本行政区域内充电设施工作的指导、协调和监督管理"⟩
theorem rule_1fe36ad3fe2d_4 (x : Record) :
    assess check_1fe36ad3fe2d_4 x = .missing ↔
      x.inScope check_1fe36ad3fe2d_4.office check_1fe36ad3fe2d_4.matter = .yes ∧
      allocation check_1fe36ad3fe2d_4 x = .yes ∧ x.performed check_1fe36ad3fe2d_4.office check_1fe36ad3fe2d_4.matter = .no :=
  missing_iff _ _
example : tests check_1fe36ad3fe2d_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第六条（节选）　土地、规划、财政、市场监督管理、应急管理、公安、消防、价格、交通、水务、城市管理综合执法、生态环境、卫生健康等相关行政管理部门应当按照各自职责，做好物业管理活动的监督管理工作。
职责分工事项
-/
def check_0297df22a88d_6 : Rule := ⟨.allocated, "土地、规划、财政、市场监督管理、应急管理、公安、消防、价格、交通、水务、城市管理综合执法、生态环境、卫生健康等相关行政管理部门", "做好物业管理活动的监督管理工作"⟩
theorem rule_0297df22a88d_6 (x : Record) :
    assess check_0297df22a88d_6 x = .missing ↔
      x.inScope check_0297df22a88d_6.office check_0297df22a88d_6.matter = .yes ∧
      allocation check_0297df22a88d_6 x = .yes ∧ x.performed check_0297df22a88d_6.office check_0297df22a88d_6.matter = .no :=
  missing_iff _ _
example : tests check_0297df22a88d_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第五条（节选）　区林业行政主管部门负责本行政区域内生态公益林的建设、保护、管理、补偿和利用工作。
直接负责事项
-/
def check_94541b94951b_5 : Rule := ⟨.direct, "区林业行政主管部门", "本行政区域内生态公益林的建设、保护、管理、补偿和利用工作"⟩
theorem rule_94541b94951b_5 (x : Record) :
    assess check_94541b94951b_5 x = .missing ↔
      x.inScope check_94541b94951b_5.office check_94541b94951b_5.matter = .yes ∧
      allocation check_94541b94951b_5 x = .yes ∧ x.performed check_94541b94951b_5.office check_94541b94951b_5.matter = .no :=
  missing_iff _ _
example : tests check_94541b94951b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第六条（节选）　区城市管理行政主管部门负责本行政区域内生活垃圾的分类管理工作。
直接负责事项
-/
def check_b0306e9adc9d_6 : Rule := ⟨.direct, "区城市管理行政主管部门", "本行政区域内生活垃圾的分类管理工作"⟩
theorem rule_b0306e9adc9d_6 (x : Record) :
    assess check_b0306e9adc9d_6 x = .missing ↔
      x.inScope check_b0306e9adc9d_6.office check_b0306e9adc9d_6.matter = .yes ∧
      allocation check_b0306e9adc9d_6 x = .yes ∧ x.performed check_b0306e9adc9d_6.office check_b0306e9adc9d_6.matter = .no :=
  missing_iff _ _
example : tests check_b0306e9adc9d_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444ca1195746e
原文节选
第三条（节选）　公安机关交通管理部门负责电动自行车的登记和通行管理。
直接负责事项
-/
def check_4d4de3aad202_3 : Rule := ⟨.direct, "公安机关交通管理部门", "电动自行车的登记和通行管理"⟩
theorem rule_4d4de3aad202_3 (x : Record) :
    assess check_4d4de3aad202_3 x = .missing ↔
      x.inScope check_4d4de3aad202_3.office check_4d4de3aad202_3.matter = .yes ∧
      allocation check_4d4de3aad202_3 x = .yes ∧ x.performed check_4d4de3aad202_3.office check_4d4de3aad202_3.matter = .no :=
  missing_iff _ _
example : tests check_4d4de3aad202_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965c7e9e0e7734
原文节选
第三条（节选）　平安建设组织协调机构负责矛盾纠纷多元化解的组织协调、督导检查和评估等工作。
直接负责事项
-/
def check_ebb6bed89426_3 : Rule := ⟨.direct, "平安建设组织协调机构", "矛盾纠纷多元化解的组织协调、督导检查和评估等工作"⟩
theorem rule_ebb6bed89426_3 (x : Record) :
    assess check_ebb6bed89426_3 x = .missing ↔
      x.inScope check_ebb6bed89426_3.office check_ebb6bed89426_3.matter = .yes ∧
      allocation check_ebb6bed89426_3 x = .yes ∧ x.performed check_ebb6bed89426_3.office check_ebb6bed89426_3.matter = .no :=
  missing_iff _ _
example : tests check_ebb6bed89426_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第七条（节选）　本市社会保险经办机构负责社会医疗保险的参保登记、权益记录、待遇支付、咨询等日常服务和对定点医疗机构、定点零售药店的监督管理及业务指导等工作。
直接负责事项
-/
def check_c44b958f285e_7 : Rule := ⟨.direct, "本市社会保险经办机构", "社会医疗保险的参保登记、权益记录、待遇支付、咨询等日常服务和对定点医疗机构、定点零售药店的监督管理及业务指导等工作"⟩
theorem rule_c44b958f285e_7 (x : Record) :
    assess check_c44b958f285e_7 x = .missing ↔
      x.inScope check_c44b958f285e_7.office check_c44b958f285e_7.matter = .yes ∧
      allocation check_c44b958f285e_7 x = .yes ∧ x.performed check_c44b958f285e_7.office check_c44b958f285e_7.matter = .no :=
  missing_iff _ _
example : tests check_c44b958f285e_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第五十条（节选）　市社会保险行政主管部门负责对社会医疗保险费的征缴和社会医疗保险基金的收支、管理和运营情况进行监督检查。
直接负责事项
-/
def check_c44b958f285e_50 : Rule := ⟨.direct, "市社会保险行政主管部门", "对社会医疗保险费的征缴和社会医疗保险基金的收支、管理和运营情况进行监督检查"⟩
theorem rule_c44b958f285e_50 (x : Record) :
    assess check_c44b958f285e_50 x = .missing ↔
      x.inScope check_c44b958f285e_50.office check_c44b958f285e_50.matter = .yes ∧
      allocation check_c44b958f285e_50 x = .yes ∧ x.performed check_c44b958f285e_50.office check_c44b958f285e_50.matter = .no :=
  missing_iff _ _
example : tests check_c44b958f285e_50 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第六条（节选）　区民政部门负责本行政区域内社会工作服务的业务管理和服务监督工作。
直接负责事项
-/
def check_6b7cfa451e48_6 : Rule := ⟨.direct, "区民政部门", "本行政区域内社会工作服务的业务管理和服务监督工作"⟩
theorem rule_6b7cfa451e48_6 (x : Record) :
    assess check_6b7cfa451e48_6 x = .missing ↔
      x.inScope check_6b7cfa451e48_6.office check_6b7cfa451e48_6.matter = .yes ∧
      allocation check_6b7cfa451e48_6 x = .yes ∧ x.performed check_6b7cfa451e48_6.office check_6b7cfa451e48_6.matter = .no :=
  missing_iff _ _
example : tests check_6b7cfa451e48_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87d8c5cf72c0
原文节选
第五条（节选）　区科学技术行政主管部门负责本辖区范围内科普工作的组织实施、综合协调和督促检查。
直接负责事项
-/
def check_4b067e99f7ea_5 : Rule := ⟨.direct, "区科学技术行政主管部门", "本辖区范围内科普工作的组织实施、综合协调和督促检查"⟩
theorem rule_4b067e99f7ea_5 (x : Record) :
    assess check_4b067e99f7ea_5 x = .missing ↔
      x.inScope check_4b067e99f7ea_5.office check_4b067e99f7ea_5.matter = .yes ∧
      allocation check_4b067e99f7ea_5 x = .yes ∧ x.performed check_4b067e99f7ea_5.office check_4b067e99f7ea_5.matter = .no :=
  missing_iff _ _
example : tests check_4b067e99f7ea_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790820d5f562d6
原文节选
第六十八条（节选）　科技行政主管部门负责统筹和协调财政科研资金跨境使用。
直接负责事项
-/
def check_ff3556877d73_68 : Rule := ⟨.direct, "科技行政主管部门", "统筹和协调财政科研资金跨境使用"⟩
theorem rule_ff3556877d73_68 (x : Record) :
    assess check_ff3556877d73_68 x = .missing ↔
      x.inScope check_ff3556877d73_68.office check_ff3556877d73_68.matter = .yes ∧
      allocation check_ff3556877d73_68 x = .yes ∧ x.performed check_ff3556877d73_68.office check_ff3556877d73_68.matter = .no :=
  missing_iff _ _
example : tests check_ff3556877d73_68 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第五条（节选）　区绿化行政主管部门负责本行政区域内的绿化工作。
直接负责事项
-/
def check_68e198947cb1_5 : Rule := ⟨.direct, "区绿化行政主管部门", "本行政区域内的绿化工作"⟩
theorem rule_68e198947cb1_5 (x : Record) :
    assess check_68e198947cb1_5 x = .missing ↔
      x.inScope check_68e198947cb1_5.office check_68e198947cb1_5.matter = .yes ∧
      allocation check_68e198947cb1_5 x = .yes ∧ x.performed check_68e198947cb1_5.office check_68e198947cb1_5.matter = .no :=
  missing_iff _ _
example : tests check_68e198947cb1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市职业教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fd9e5553336
原文节选
第三条（节选）　教育行政主管部门负责职业教育的统筹协调和综合管理。
直接负责事项
-/
def check_3b41dc34f9c9_3 : Rule := ⟨.direct, "教育行政主管部门", "职业教育的统筹协调和综合管理"⟩
theorem rule_3b41dc34f9c9_3 (x : Record) :
    assess check_3b41dc34f9c9_3 x = .missing ↔
      x.inScope check_3b41dc34f9c9_3.office check_3b41dc34f9c9_3.matter = .yes ∧
      allocation check_3b41dc34f9c9_3 x = .yes ∧ x.performed check_3b41dc34f9c9_3.office check_3b41dc34f9c9_3.matter = .no :=
  missing_iff _ _
example : tests check_3b41dc34f9c9_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市野生动物放生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72537fd1ab8
原文节选
第三条（节选）　区林业部门、区农业农村部门负责本行政区域内陆生、水生野生动物放生行为的具体监督管理工作。
直接负责事项
-/
def check_6e6f504ab947_3 : Rule := ⟨.direct, "区林业部门、区农业农村部门", "本行政区域内陆生、水生野生动物放生行为的具体监督管理工作"⟩
theorem rule_6e6f504ab947_3 (x : Record) :
    assess check_6e6f504ab947_3 x = .missing ↔
      x.inScope check_6e6f504ab947_3.office check_6e6f504ab947_3.matter = .yes ∧
      allocation check_6e6f504ab947_3 x = .yes ∧ x.performed check_6e6f504ab947_3.office check_6e6f504ab947_3.matter = .no :=
  missing_iff _ _
example : tests check_6e6f504ab947_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市野生动物放生管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb72537fd1ab8
原文节选
第八条（节选）　区林业部门、区农业农村部门应当按照各自职责及时进行核查、处理。
职责分工事项
-/
def check_6e6f504ab947_8 : Rule := ⟨.allocated, "区林业部门、区农业农村部门", "及时进行核查、处理"⟩
theorem rule_6e6f504ab947_8 (x : Record) :
    assess check_6e6f504ab947_8 x = .missing ↔
      x.inScope check_6e6f504ab947_8.office check_6e6f504ab947_8.matter = .yes ∧
      allocation check_6e6f504ab947_8 x = .yes ∧ x.performed check_6e6f504ab947_8.office check_6e6f504ab947_8.matter = .no :=
  missing_iff _ _
example : tests check_6e6f504ab947_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第三条（节选）　公安机关负责非机动车和摩托车的登记和通行管理。
直接负责事项
-/
def check_670724c0a563_3 : Rule := ⟨.direct, "公安机关", "非机动车和摩托车的登记和通行管理"⟩
theorem rule_670724c0a563_3 (x : Record) :
    assess check_670724c0a563_3 x = .missing ↔
      x.inScope check_670724c0a563_3.office check_670724c0a563_3.matter = .yes ∧
      allocation check_670724c0a563_3 x = .yes ∧ x.performed check_670724c0a563_3.office check_670724c0a563_3.matter = .no :=
  missing_iff _ _
example : tests check_670724c0a563_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第四条（节选）　市场监督管理、水务、规划和自然资源、住房和城乡建设、商务、公安、城市管理综合执法等部门和消防救援机构按照各自职责做好餐饮场所污染防治工作。
职责分工事项
-/
def check_daa0d0b27457_4 : Rule := ⟨.allocated, "市场监督管理、水务、规划和自然资源、住房和城乡建设、商务、公安、城市管理综合执法等部门和消防救援机构", "做好餐饮场所污染防治工作"⟩
theorem rule_daa0d0b27457_4 (x : Record) :
    assess check_daa0d0b27457_4 x = .missing ↔
      x.inScope check_daa0d0b27457_4.office check_daa0d0b27457_4.matter = .yes ∧
      allocation check_daa0d0b27457_4 x = .yes ∧ x.performed check_daa0d0b27457_4.office check_daa0d0b27457_4.matter = .no :=
  missing_iff _ _
example : tests check_daa0d0b27457_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《广州市饮用水水源污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71401f10a0d
原文节选
第四条（节选）　水务、规划和自然资源、住房城乡建设、公安、城市管理综合执法、农业农村、林业园林、卫生健康、交通运输、港务等有关行政管理部门应当按照各自职责，做好饮用水水源污染防治的监督管理工作。
职责分工事项
-/
def check_3f6dbab5c7fe_4 : Rule := ⟨.allocated, "水务、规划和自然资源、住房城乡建设、公安、城市管理综合执法、农业农村、林业园林、卫生健康、交通运输、港务等有关行政管理部门", "做好饮用水水源污染防治的监督管理工作"⟩
theorem rule_3f6dbab5c7fe_4 (x : Record) :
    assess check_3f6dbab5c7fe_4 x = .missing ↔
      x.inScope check_3f6dbab5c7fe_4.office check_3f6dbab5c7fe_4.matter = .yes ∧
      allocation check_3f6dbab5c7fe_4 x = .yes ∧ x.performed check_3f6dbab5c7fe_4.office check_3f6dbab5c7fe_4.matter = .no :=
  missing_iff _ _
example : tests check_3f6dbab5c7fe_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
