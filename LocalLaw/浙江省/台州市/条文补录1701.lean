import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《台州市传统村落保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168e5a5b7c50d4a
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对本行政区域内传统村落保护和利用工作的领导，
加强工作
-/
def check_eb7ff3bd2059_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内传统村落保护和利用工作的领导"⟩
theorem rule_eb7ff3bd2059_4 (e : Evidence) :
    review check_eb7ff3bd2059_4 e = .missing ↔ gap check_eb7ff3bd2059_4 e :=
  gap_iff check_eb7ff3bd2059_4 e
example : tests check_eb7ff3bd2059_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市促进乡村片区组团发展规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196579a5d246baf
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对片区组团发展工作的领导，
加强工作
-/
def check_09e0775738ae_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对片区组团发展工作的领导"⟩
theorem rule_09e0775738ae_4 (e : Evidence) :
    review check_09e0775738ae_4 e = .missing ↔ gap check_09e0775738ae_4 e :=
  gap_iff check_09e0775738ae_4 e
example : tests check_09e0775738ae_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de15e00ac2f64
原文节选
第五条（节选）　市和县（市、区）人民政府应当加强对养犬管理工作的组织领导，
加强工作
-/
def check_de02767fde9a_5 : Rule := ⟨"市和县（市、区）人民政府", .strengthen, "对养犬管理工作的组织领导"⟩
theorem rule_de02767fde9a_5 (e : Evidence) :
    review check_de02767fde9a_5 e = .missing ↔ gap check_de02767fde9a_5 e :=
  gap_iff check_de02767fde9a_5 e
example : tests check_de02767fde9a_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第十三条（节选）　市、县（市）自然资源和规划主管部门应当加强城市设计在城市更新中的应用。
加强工作
-/
def check_4464008d9449_13 : Rule := ⟨"市、县（市）自然资源和规划主管部门", .strengthen, "城市设计在城市更新中的应用"⟩
theorem rule_4464008d9449_13 (e : Evidence) :
    review check_4464008d9449_13 e = .missing ↔ gap check_4464008d9449_13 e :=
  gap_iff check_4464008d9449_13 e
example : tests check_4464008d9449_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第十八条（节选）　市、县（市、区）相关部门应当加强对城市更新项目实施方案编制的指导。
加强工作
-/
def check_4464008d9449_18 : Rule := ⟨"市、县（市、区）相关部门", .strengthen, "对城市更新项目实施方案编制的指导"⟩
theorem rule_4464008d9449_18 (e : Evidence) :
    review check_4464008d9449_18 e = .missing ↔ gap check_4464008d9449_18 e :=
  gap_iff check_4464008d9449_18 e
example : tests check_4464008d9449_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第三十二条（节选）　市、县（市、区）人民政府及其有关部门应当加强对本行政区域内城市更新活动的监督。
加强工作
-/
def check_4464008d9449_32 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "对本行政区域内城市更新活动的监督"⟩
theorem rule_4464008d9449_32 (e : Evidence) :
    review check_4464008d9449_32 e = .missing ↔ gap check_4464008d9449_32 e :=
  gap_iff check_4464008d9449_32 e
example : tests check_4464008d9449_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第八条（节选）　市、城市轨道交通沿线县（市、区）人民政府及其有关部门、台州湾新区管委会、城市轨道交通运营单位应当组织开展城市轨道交通安全教育和文明乘车等宣传活动。
组织开展活动
-/
def check_b709531ec42e_8 : Rule := ⟨"市、城市轨道交通沿线县（市、区）人民政府及其有关部门、台州湾新区管委会、城市轨道交通运营单位", .organizeConduct, "城市轨道交通安全教育和文明乘车等宣传活动"⟩
theorem rule_b709531ec42e_8 (e : Evidence) :
    review check_b709531ec42e_8 e = .missing ↔ gap check_b709531ec42e_8 e :=
  gap_iff check_b709531ec42e_8 e
example : tests check_b709531ec42e_8 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《台州市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449c4ff030fc6
原文节选
第二十八条（节选）　城市轨道交通运营单位应当加强对广告设施、商业网点的安全检查。
加强工作
-/
def check_b709531ec42e_28 : Rule := ⟨"城市轨道交通运营单位", .strengthen, "对广告设施、商业网点的安全检查"⟩
theorem rule_b709531ec42e_28 (e : Evidence) :
    review check_b709531ec42e_28 e = .missing ↔ gap check_b709531ec42e_28 e :=
  gap_iff check_b709531ec42e_28 e
example : tests check_b709531ec42e_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对本行政区域内小微企业普惠金融服务促进工作的领导，
加强工作
-/
def check_bc11b548a2a2_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内小微企业普惠金融服务促进工作的领导"⟩
theorem rule_bc11b548a2a2_4 (e : Evidence) :
    review check_bc11b548a2a2_4 e = .missing ↔ gap check_bc11b548a2a2_4 e :=
  gap_iff check_bc11b548a2a2_4 e
example : tests check_bc11b548a2a2_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市小微企业普惠金融服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900d1668a3a46
原文节选
第二十二条（节选）　市、县（市、区）人民政府有关部门应当加强对小微企业的上市培育，
加强工作
-/
def check_bc11b548a2a2_22 : Rule := ⟨"市、县（市、区）人民政府有关部门", .strengthen, "对小微企业的上市培育"⟩
theorem rule_bc11b548a2a2_22 (e : Evidence) :
    review check_bc11b548a2a2_22 e = .missing ↔ gap check_bc11b548a2a2_22 e :=
  gap_iff check_bc11b548a2a2_22 e
example : tests check_bc11b548a2a2_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第十六条（节选）　市、相关县（市、区）人民政府应当加强对浙东唐诗之路文化资源所依存的山峦、河流、湖泊、森林、草地、湿地等自然环境和文物古迹、名镇古村等人文环境的保护，
加强工作
-/
def check_ac19a48ff19b_16 : Rule := ⟨"市、相关县（市、区）人民政府", .strengthen, "对浙东唐诗之路文化资源所依存的山峦、河流、湖泊、森林、草地、湿地等自然环境和文物古迹、名镇古村等人文环境的保护"⟩
theorem rule_ac19a48ff19b_16 (e : Evidence) :
    review check_ac19a48ff19b_16 e = .missing ↔ gap check_ac19a48ff19b_16 e :=
  gap_iff check_ac19a48ff19b_16 e
example : tests check_ac19a48ff19b_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第十七条（节选）　市、相关县（市、区）人民政府应当加强对浙东唐诗之路物质文化资源的科学监测、抢救修缮和日常保养，
加强工作
-/
def check_ac19a48ff19b_17 : Rule := ⟨"市、相关县（市、区）人民政府", .strengthen, "对浙东唐诗之路物质文化资源的科学监测、抢救修缮和日常保养"⟩
theorem rule_ac19a48ff19b_17 (e : Evidence) :
    review check_ac19a48ff19b_17 e = .missing ↔ gap check_ac19a48ff19b_17 e :=
  gap_iff check_ac19a48ff19b_17 e
example : tests check_ac19a48ff19b_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第二十三条（节选）　市、相关县（市、区）人民政府应当加强浙东唐诗之路文化人才培养和引进，
加强工作
-/
def check_ac19a48ff19b_23 : Rule := ⟨"市、相关县（市、区）人民政府", .strengthen, "浙东唐诗之路文化人才培养和引进"⟩
theorem rule_ac19a48ff19b_23 (e : Evidence) :
    review check_ac19a48ff19b_23 e = .missing ↔ gap check_ac19a48ff19b_23 e :=
  gap_iff check_ac19a48ff19b_23 e
example : tests check_ac19a48ff19b_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea69c405751
原文节选
第三十条（节选）　市、县（市、区）人民政府应当加强浙东唐诗之路文化宣传工作，
加强工作
-/
def check_ac19a48ff19b_30 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "浙东唐诗之路文化宣传工作"⟩
theorem rule_ac19a48ff19b_30 (e : Evidence) :
    review check_ac19a48ff19b_30 e = .missing ↔ gap check_ac19a48ff19b_30 e :=
  gap_iff check_ac19a48ff19b_30 e
example : tests check_ac19a48ff19b_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第五条（节选）　市、县（市、区）人民政府应当加强对海洋塑料废弃物治理工作的领导，
加强工作
-/
def check_938631de3541_5 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对海洋塑料废弃物治理工作的领导"⟩
theorem rule_938631de3541_5 (e : Evidence) :
    review check_938631de3541_5 e = .missing ↔ gap check_938631de3541_5 e :=
  gap_iff check_938631de3541_5 e
example : tests check_938631de3541_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第十八条（节选）　市、县（市、区）人民政府应当加强数字化建设，
加强工作
-/
def check_938631de3541_18 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "数字化建设"⟩
theorem rule_938631de3541_18 (e : Evidence) :
    review check_938631de3541_18 e = .missing ↔ gap check_938631de3541_18 e :=
  gap_iff check_938631de3541_18 e
example : tests check_938631de3541_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市海洋塑料废弃物治理规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0574de82928
原文节选
第二十三条（节选）　市、沿海县（市、区）人民政府及其有关部门应当加强对海洋塑料废弃物治理工作的监督检查。
加强工作
-/
def check_938631de3541_23 : Rule := ⟨"市、沿海县（市、区）人民政府及其有关部门", .strengthen, "对海洋塑料废弃物治理工作的监督检查"⟩
theorem rule_938631de3541_23 (e : Evidence) :
    review check_938631de3541_23 e = .missing ↔ gap check_938631de3541_23 e :=
  gap_iff check_938631de3541_23 e
example : tests check_938631de3541_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对物业管理工作的组织领导，
加强工作
-/
def check_2a6797460486_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对物业管理工作的组织领导"⟩
theorem rule_2a6797460486_3 (e : Evidence) :
    review check_2a6797460486_3 e = .missing ↔ gap check_2a6797460486_3 e :=
  gap_iff check_2a6797460486_3 e
example : tests check_2a6797460486_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168d003f000c2
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对电梯安全工作的领导，
加强工作
-/
def check_8fe19cdc3d45_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对电梯安全工作的领导"⟩
theorem rule_8fe19cdc3d45_3 (e : Evidence) :
    review check_8fe19cdc3d45_3 e = .missing ↔ gap check_8fe19cdc3d45_3 e :=
  gap_iff check_8fe19cdc3d45_3 e
example : tests check_8fe19cdc3d45_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《台州市长潭水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301907c9d646d5cf3
原文节选
第十九条（节选）　台州市人民政府应当组织设立饮用水水源生态补偿资金和生态建设补偿资金，
组织活动
-/
def check_b34c6488b7fd_19 : Rule := ⟨"台州市人民政府", .organize, "设立饮用水水源生态补偿资金和生态建设补偿资金"⟩
theorem rule_b34c6488b7fd_19 (e : Evidence) :
    review check_b34c6488b7fd_19 e = .missing ↔ gap check_b34c6488b7fd_19 e :=
  gap_iff check_b34c6488b7fd_19 e
example : tests check_b34c6488b7fd_19 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第十九条（节选）　临海市人民政府应当加强对城墙的安全评估，
加强工作
-/
def check_898bf84f1a66_19 : Rule := ⟨"临海市人民政府", .strengthen, "对城墙的安全评估"⟩
theorem rule_898bf84f1a66_19 (e : Evidence) :
    review check_898bf84f1a66_19 e = .missing ↔ gap check_898bf84f1a66_19 e :=
  gap_iff check_898bf84f1a66_19 e
example : tests check_898bf84f1a66_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
