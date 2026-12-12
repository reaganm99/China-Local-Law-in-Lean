import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《杭州城西科创大走廊条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a8694bf46b3
原文节选
第二十五条（节选）　大走廊管委会应当建立招商引资工作体系，
建立或设立事项
-/
def check_22c08332ab1d_25 : Rule := ⟨.establish, "大走廊管委会", "招商引资工作体系"⟩
theorem rule_22c08332ab1d_25 (e : Evidence) :
    review check_22c08332ab1d_25 e = .missing ↔ gap check_22c08332ab1d_25 e :=
  gap_iff check_22c08332ab1d_25 e
example : tests check_22c08332ab1d_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第三条（节选）　市和区、县（市）人民政府应当将专利工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_515045575a24_3 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市和区、县（市）人民政府", "专利工作"⟩
theorem rule_515045575a24_3 (e : Evidence) :
    review check_515045575a24_3 e = .missing ↔ gap check_515045575a24_3 e :=
  gap_iff check_515045575a24_3 e
example : tests check_515045575a24_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第六条（节选）　市和区、县（市）人民政府应当设立专利专项资金。
建立或设立事项
-/
def check_515045575a24_6 : Rule := ⟨.establish, "市和区、县（市）人民政府", "专利专项资金"⟩
theorem rule_515045575a24_6 (e : Evidence) :
    review check_515045575a24_6 e = .missing ↔ gap check_515045575a24_6 e :=
  gap_iff check_515045575a24_6 e
example : tests check_515045575a24_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第九条（节选）　政府采购部门在政府采购活动中应当建立专利有效性审查制度，
建立或设立事项
-/
def check_515045575a24_9 : Rule := ⟨.establish, "政府采购部门在政府采购活动中", "专利有效性审查制度"⟩
theorem rule_515045575a24_9 (e : Evidence) :
    review check_515045575a24_9 e = .missing ↔ gap check_515045575a24_9 e :=
  gap_iff check_515045575a24_9 e
example : tests check_515045575a24_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文节选
第五条（节选）　市人民政府应当将会展业发展情况纳入部门和地区考核。
纳入或列入事项
-/
def check_4334ea68a10f_5 : Rule := ⟨.includeIn "部门和地区考核", "市人民政府", "会展业发展情况"⟩
theorem rule_4334ea68a10f_5 (e : Evidence) :
    review check_4334ea68a10f_5 e = .missing ↔ gap check_4334ea68a10f_5 e :=
  gap_iff check_4334ea68a10f_5 e
example : tests check_4334ea68a10f_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第十四条（节选）　市和区、县（市）人民政府应当建立健全包括健康教育、预防保健、中医药服务、疾病诊治、康复护理、长期照护、安宁疗护等方面的老年人健康服务体系。
建立与健全事项
-/
def check_f7979d994ea1_14 : Rule := ⟨.both, "市和区、县（市）人民政府", "包括健康教育、预防保健、中医药服务、疾病诊治、康复护理、长期照护、安宁疗护等方面的老年人健康服务体系"⟩
theorem rule_f7979d994ea1_14 (e : Evidence) :
    review check_f7979d994ea1_14 e = .missing ↔ gap check_f7979d994ea1_14 e :=
  gap_iff check_f7979d994ea1_14 e
example : tests check_f7979d994ea1_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文节选
第十五条（节选）　市和区、县（市）人民政府应当建立健全残疾人康复服务体系。
建立与健全事项
-/
def check_f7979d994ea1_15 : Rule := ⟨.both, "市和区、县（市）人民政府", "残疾人康复服务体系"⟩
theorem rule_f7979d994ea1_15 (e : Evidence) :
    review check_f7979d994ea1_15 e = .missing ↔ gap check_f7979d994ea1_15 e :=
  gap_iff check_f7979d994ea1_15 e
example : tests check_f7979d994ea1_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd1292d95
原文节选
第四条（节选）　市和区、县（市）人民政府应当将公路建设和管理经费纳入同级财政预算。
纳入或列入事项
-/
def check_a731c7e7d414_4 : Rule := ⟨.includeIn "同级财政预算", "市和区、县（市）人民政府", "公路建设和管理经费"⟩
theorem rule_a731c7e7d414_4 (e : Evidence) :
    review check_a731c7e7d414_4 e = .missing ↔ gap check_a731c7e7d414_4 e :=
  gap_iff check_a731c7e7d414_4 e
example : tests check_a731c7e7d414_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第三十八条（节选）　区、县（市）人民政府应当建立健全农村物流基础设施和配送网络体系，
建立与健全事项
-/
def check_70255d153d62_38 : Rule := ⟨.both, "区、县（市）人民政府", "农村物流基础设施和配送网络体系"⟩
theorem rule_70255d153d62_38 (e : Evidence) :
    review check_70255d153d62_38 e = .missing ↔ gap check_70255d153d62_38 e :=
  gap_iff check_70255d153d62_38 e
example : tests check_70255d153d62_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文节选
第二十四条（节选）　市和区、县（市）人民政府应当制定补助和奖励办法，
制定文件
-/
def check_054605e2efb7_24 : Rule := ⟨.formulate, "市和区、县（市）人民政府", "补助和奖励办法"⟩
theorem rule_054605e2efb7_24 (e : Evidence) :
    review check_054605e2efb7_24 e = .missing ↔ gap check_054605e2efb7_24 e :=
  gap_iff check_054605e2efb7_24 e
example : tests check_054605e2efb7_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市土地管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecceac2c8d
原文节选
第十一条（节选）　市、县（市）人民政府应当建立社会保障制度，
建立或设立事项
-/
def check_05bb26118c4f_11 : Rule := ⟨.establish, "市、县（市）人民政府", "社会保障制度"⟩
theorem rule_05bb26118c4f_11 (e : Evidence) :
    review check_05bb26118c4f_11 e = .missing ↔ gap check_05bb26118c4f_11 e :=
  gap_iff check_05bb26118c4f_11 e
example : tests check_05bb26118c4f_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第四十五条（节选）　市和区、县（市）人民政府应当建立对外宣传和城市国际形象推广机制，
建立或设立事项
-/
def check_b7fbb9fe4361_45 : Rule := ⟨.establish, "市和区、县（市）人民政府", "对外宣传和城市国际形象推广机制"⟩
theorem rule_b7fbb9fe4361_45 (e : Evidence) :
    review check_b7fbb9fe4361_45 e = .missing ↔ gap check_b7fbb9fe4361_45 e :=
  gap_iff check_b7fbb9fe4361_45 e
example : tests check_b7fbb9fe4361_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文节选
第五十五条（节选）　市和区、县（市）人民政府应当建立城市国际化目标责任制和考核评价制度，
建立或设立事项
-/
def check_b7fbb9fe4361_55 : Rule := ⟨.establish, "市和区、县（市）人民政府", "城市国际化目标责任制和考核评价制度"⟩
theorem rule_b7fbb9fe4361_55 (e : Evidence) :
    review check_b7fbb9fe4361_55 e = .missing ↔ gap check_b7fbb9fe4361_55 e :=
  gap_iff check_b7fbb9fe4361_55 e
example : tests check_b7fbb9fe4361_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第二十九条（节选）　居民委员会必须建立健全财务管理制度，
建立与健全事项
-/
def check_ce621314ae84_29 : Rule := ⟨.both, "居民委员会", "财务管理制度"⟩
theorem rule_ce621314ae84_29 (e : Evidence) :
    review check_ce621314ae84_29 e = .missing ↔ gap check_ce621314ae84_29 e :=
  gap_iff check_ce621314ae84_29 e
example : tests check_ce621314ae84_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文节选
第四十二条（节选）　道路运输管理机构应当建立服务质量信誉考核制度，
建立或设立事项
-/
def check_4aceeae286f2_42 : Rule := ⟨.establish, "道路运输管理机构", "服务质量信誉考核制度"⟩
theorem rule_4aceeae286f2_42 (e : Evidence) :
    review check_4aceeae286f2_42 e = .missing ↔ gap check_4aceeae286f2_42 e :=
  gap_iff check_4aceeae286f2_42 e
example : tests check_4aceeae286f2_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第二十九条（节选）　市和区、县（市）人民政府应当将居家养老服务所需经费列入本级财政预算。
纳入或列入事项
-/
def check_c8036594617d_29 : Rule := ⟨.includeIn "本级财政预算", "市和区、县（市）人民政府", "居家养老服务所需经费"⟩
theorem rule_c8036594617d_29 (e : Evidence) :
    review check_c8036594617d_29 e = .missing ↔ gap check_c8036594617d_29 e :=
  gap_iff check_c8036594617d_29 e
example : tests check_c8036594617d_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第三十条（节选）　市和区、县（市）人民政府应当建立健全向养老机构、医疗机构、医养结合机构等购买居家养老服务制度，
建立与健全事项
-/
def check_c8036594617d_30 : Rule := ⟨.both, "市和区、县（市）人民政府", "向养老机构、医疗机构、医养结合机构等购买居家养老服务制度"⟩
theorem rule_c8036594617d_30 (e : Evidence) :
    review check_c8036594617d_30 e = .missing ↔ gap check_c8036594617d_30 e :=
  gap_iff check_c8036594617d_30 e
example : tests check_c8036594617d_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第三十四条（节选）　市和区、县（市）人民政府应当建立养老服务人员培养、使用、评价和激励机制，
建立或设立事项
-/
def check_c8036594617d_34 : Rule := ⟨.establish, "市和区、县（市）人民政府", "养老服务人员培养、使用、评价和激励机制"⟩
theorem rule_c8036594617d_34 (e : Evidence) :
    review check_c8036594617d_34 e = .missing ↔ gap check_c8036594617d_34 e :=
  gap_iff check_c8036594617d_34 e
example : tests check_c8036594617d_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文节选
第二十八条（节选）　市价格主管部门应当建立定期审价制度，
建立或设立事项
-/
def check_e7856c8760e3_28 : Rule := ⟨.establish, "市价格主管部门", "定期审价制度"⟩
theorem rule_e7856c8760e3_28 (e : Evidence) :
    review check_e7856c8760e3_28 e = .missing ↔ gap check_e7856c8760e3_28 e :=
  gap_iff check_e7856c8760e3_28 e
example : tests check_e7856c8760e3_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文节选
第四十一条（节选）　因工程建设需要拆除、改动城市排水设施的，建设单位应当制定拆除、改动方案，
制定文件
-/
def check_8afb9d0ad596_41 : Rule := ⟨.formulate, "因工程建设需要拆除、改动城市排水设施的，建设单位", "拆除、改动方案"⟩
theorem rule_8afb9d0ad596_41 (e : Evidence) :
    review check_8afb9d0ad596_41 e = .missing ↔ gap check_8afb9d0ad596_41 e :=
  gap_iff check_8afb9d0ad596_41 e
example : tests check_8afb9d0ad596_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市建设工程消防管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a91d50c1632
原文节选
第六条（节选）　施工单位应当编制施工现场防火技术方案，
编制文件
-/
def check_6c3ca6275f7b_6 : Rule := ⟨.compile, "施工单位", "施工现场防火技术方案"⟩
theorem rule_6c3ca6275f7b_6 (e : Evidence) :
    review check_6c3ca6275f7b_6 e = .missing ↔ gap check_6c3ca6275f7b_6 e :=
  gap_iff check_6c3ca6275f7b_6 e
example : tests check_6c3ca6275f7b_6 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第四条（节选）　市和各区、县（市）应当建立志愿服务工作委员会，
建立或设立事项
-/
def check_1798c800d825_4 : Rule := ⟨.establish, "市和各区、县（市）", "志愿服务工作委员会"⟩
theorem rule_1798c800d825_4 (e : Evidence) :
    review check_1798c800d825_4 e = .missing ↔ gap check_1798c800d825_4 e :=
  gap_iff check_1798c800d825_4 e
example : tests check_1798c800d825_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市慈善促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ce59ef84453f
原文节选
第三条（节选）　市和区、县（市）人民政府应当将慈善事业纳入国民经济和社会发展规划纲要、计划，
纳入或列入事项
-/
def check_c8125479719f_3 : Rule := ⟨.includeIn "国民经济和社会发展规划纲要、计划", "市和区、县（市）人民政府", "慈善事业"⟩
theorem rule_c8125479719f_3 (e : Evidence) :
    review check_c8125479719f_3 e = .missing ↔ gap check_c8125479719f_3 e :=
  gap_iff check_c8125479719f_3 e
example : tests check_c8125479719f_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文节选
第三十四条（节选）　市和区、县（市）人民政府应当建立常态化的与数字贸易市场主体沟通联系机制，
建立或设立事项
-/
def check_eb661f87f076_34 : Rule := ⟨.establish, "市和区、县（市）人民政府", "常态化的与数字贸易市场主体沟通联系机制"⟩
theorem rule_eb661f87f076_34 (e : Evidence) :
    review check_eb661f87f076_34 e = .missing ↔ gap check_eb661f87f076_34 e :=
  gap_iff check_eb661f87f076_34 e
example : tests check_eb661f87f076_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第二十五条（节选）　生态环境、水利、园林、绿化等部门应当将文明行为促进工作纳入各自管理职责范围，
纳入或列入事项
-/
def check_6f77528500ac_25 : Rule := ⟨.includeIn "各自管理职责范围", "生态环境、水利、园林、绿化等部门", "文明行为促进工作"⟩
theorem rule_6f77528500ac_25 (e : Evidence) :
    review check_6f77528500ac_25 e = .missing ↔ gap check_6f77528500ac_25 e :=
  gap_iff check_6f77528500ac_25 e
example : tests check_6f77528500ac_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文节选
第三十九条（节选）　市和区、县（市）应当建立健全文明建设目标责任制，
建立与健全事项
-/
def check_6f77528500ac_39 : Rule := ⟨.both, "市和区、县（市）", "文明建设目标责任制"⟩
theorem rule_6f77528500ac_39 (e : Evidence) :
    review check_6f77528500ac_39 e = .missing ↔ gap check_6f77528500ac_39 e :=
  gap_iff check_6f77528500ac_39 e
example : tests check_6f77528500ac_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市智慧经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edd5192d99
原文节选
第五条（节选）　各级人民政府应当将智慧经济发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f7d7a0ce10e0_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "各级人民政府", "智慧经济发展"⟩
theorem rule_f7d7a0ce10e0_5 (e : Evidence) :
    review check_f7d7a0ce10e0_5 e = .missing ↔ gap check_f7d7a0ce10e0_5 e :=
  gap_iff check_f7d7a0ce10e0_5 e
example : tests check_f7d7a0ce10e0_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第五条（节选）　各机关对本机关运行资产管理承担主体责任，应当完善资产使用管理制度，
健全或完善事项
-/
def check_12d462e179fe_5 : Rule := ⟨.improve, "各机关对本机关运行资产管理承担主体责任，", "资产使用管理制度"⟩
theorem rule_12d462e179fe_5 (e : Evidence) :
    review check_12d462e179fe_5 e = .missing ↔ gap check_12d462e179fe_5 e :=
  gap_iff check_12d462e179fe_5 e
example : tests check_12d462e179fe_5 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第十二条（节选）　市和区、县（市）人民政府应当建立健全闲置不动产盘活利用机制，
建立与健全事项
-/
def check_12d462e179fe_12 : Rule := ⟨.both, "市和区、县（市）人民政府", "闲置不动产盘活利用机制"⟩
theorem rule_12d462e179fe_12 (e : Evidence) :
    review check_12d462e179fe_12 e = .missing ↔ gap check_12d462e179fe_12 e :=
  gap_iff check_12d462e179fe_12 e
example : tests check_12d462e179fe_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第二十条（节选）　市和区、县（市）机关事务主管部门应当建立健全联动机制，
建立与健全事项
-/
def check_12d462e179fe_20 : Rule := ⟨.both, "市和区、县（市）机关事务主管部门", "联动机制"⟩
theorem rule_12d462e179fe_20 (e : Evidence) :
    review check_12d462e179fe_20 e = .missing ↔ gap check_12d462e179fe_20 e :=
  gap_iff check_12d462e179fe_20 e
example : tests check_12d462e179fe_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市机关运行资产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a6f348a2e85
原文节选
第二十二条（节选）　市和区、县（市）人民政府应当建立健全机关运行资产应急保障机制。
建立与健全事项
-/
def check_12d462e179fe_22 : Rule := ⟨.both, "市和区、县（市）人民政府", "机关运行资产应急保障机制"⟩
theorem rule_12d462e179fe_22 (e : Evidence) :
    review check_12d462e179fe_22 e = .missing ↔ gap check_12d462e179fe_22 e :=
  gap_iff check_12d462e179fe_22 e
example : tests check_12d462e179fe_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第二十三条（节选）　经营性教练场应当制定教练场管理制度，
制定文件
-/
def check_fd259e612740_23 : Rule := ⟨.formulate, "经营性教练场", "教练场管理制度"⟩
theorem rule_fd259e612740_23 (e : Evidence) :
    review check_fd259e612740_23 e = .missing ↔ gap check_fd259e612740_23 e :=
  gap_iff check_fd259e612740_23 e
example : tests check_fd259e612740_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市机动车驾驶员培训管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a73d79609c1
原文节选
第二十四条（节选）　交通运输主管部门、公安机关交通管理部门等应当建立健全协同监管机制，
建立与健全事项
-/
def check_fd259e612740_24 : Rule := ⟨.both, "交通运输主管部门、公安机关交通管理部门等", "协同监管机制"⟩
theorem rule_fd259e612740_24 (e : Evidence) :
    review check_fd259e612740_24 e = .missing ↔ gap check_fd259e612740_24 e :=
  gap_iff check_fd259e612740_24 e
example : tests check_fd259e612740_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文节选
第二十一条（节选）　国家档案馆应当建立档案信息资源数据库和档案信息网络，
建立或设立事项
-/
def check_36b6f5904303_21 : Rule := ⟨.establish, "国家档案馆", "档案信息资源数据库和档案信息网络"⟩
theorem rule_36b6f5904303_21 (e : Evidence) :
    review check_36b6f5904303_21 e = .missing ↔ gap check_36b6f5904303_21 e :=
  gap_iff check_36b6f5904303_21 e
example : tests check_36b6f5904303_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第三条（节选）　市、县（市）人民政府应当将民用建筑节能工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_847d4b1e5572_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市）人民政府", "民用建筑节能工作"⟩
theorem rule_847d4b1e5572_3 (e : Evidence) :
    review check_847d4b1e5572_3 e = .missing ↔ gap check_847d4b1e5572_3 e :=
  gap_iff check_847d4b1e5572_3 e
example : tests check_847d4b1e5572_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市水上交通发展与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a13e5cd513254
原文节选
第四条（节选）　市和区、县（市）人民政府应当将水上交通发展纳入国民经济和社会发展规划纲要、计划，
纳入或列入事项
-/
def check_c5fc6d525c75_4 : Rule := ⟨.includeIn "国民经济和社会发展规划纲要、计划", "市和区、县（市）人民政府", "水上交通发展"⟩
theorem rule_c5fc6d525c75_4 (e : Evidence) :
    review check_c5fc6d525c75_4 e = .missing ↔ gap check_c5fc6d525c75_4 e :=
  gap_iff check_c5fc6d525c75_4 e
example : tests check_c5fc6d525c75_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
原文节选
第三十四条（节选）　在河湖管理范围内开展生态旅游、体育运动、休闲娱乐等活动（以下简称滨水活动）的，区、县（市）人民政府应当建立联合监管工作机制，
建立或设立事项
-/
def check_71edcb100373_34 : Rule := ⟨.establish, "在河湖管理范围内开展生态旅游、体育运动、休闲娱乐等活动（以下简称滨水活动）的，区、县（市）人民政府", "联合监管工作机制"⟩
theorem rule_71edcb100373_34 (e : Evidence) :
    review check_71edcb100373_34 e = .missing ↔ gap check_71edcb100373_34 e :=
  gap_iff check_71edcb100373_34 e
example : tests check_71edcb100373_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市流动人口服务管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbd40dd3595b
原文节选
第七条（节选）　市、区人民政府应当建立流动人口信息化管理体系，
建立或设立事项
-/
def check_d2bfdacd0b66_7 : Rule := ⟨.establish, "市、区人民政府", "流动人口信息化管理体系"⟩
theorem rule_d2bfdacd0b66_7 (e : Evidence) :
    review check_d2bfdacd0b66_7 e = .missing ↔ gap check_d2bfdacd0b66_7 e :=
  gap_iff check_d2bfdacd0b66_7 e
example : tests check_d2bfdacd0b66_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第九条（节选）　淳安县人民政府应当建立规划评估机制，
建立或设立事项
-/
def check_a1529ebaba4b_9 : Rule := ⟨.establish, "淳安县人民政府", "规划评估机制"⟩
theorem rule_a1529ebaba4b_9 (e : Evidence) :
    review check_a1529ebaba4b_9 e = .missing ↔ gap check_a1529ebaba4b_9 e :=
  gap_iff check_a1529ebaba4b_9 e
example : tests check_a1529ebaba4b_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市淳安特别生态功能区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfa6cb05ac5
原文节选
第三十三条（节选）　市人民政府应当将分类供水纳入城市供水管网建设、改造计划，
纳入或列入事项
-/
def check_a1529ebaba4b_33 : Rule := ⟨.includeIn "城市供水管网建设、改造计划", "市人民政府", "分类供水"⟩
theorem rule_a1529ebaba4b_33 (e : Evidence) :
    review check_a1529ebaba4b_33 e = .missing ↔ gap check_a1529ebaba4b_33 e :=
  gap_iff check_a1529ebaba4b_33 e
example : tests check_a1529ebaba4b_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第六条（节选）　市和区、县（市）人民政府应当将湿地面积、湿地保护率、湿地生态状况等保护成效指标纳入高质量发展、生态文明建设综合绩效评价体系，
纳入或列入事项
-/
def check_c2bb5514f5c1_6 : Rule := ⟨.includeIn "高质量发展、生态文明建设综合绩效评价体系", "市和区、县（市）人民政府", "湿地面积、湿地保护率、湿地生态状况等保护成效指标"⟩
theorem rule_c2bb5514f5c1_6 (e : Evidence) :
    review check_c2bb5514f5c1_6 e = .missing ↔ gap check_c2bb5514f5c1_6 e :=
  gap_iff check_c2bb5514f5c1_6 e
example : tests check_c2bb5514f5c1_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文节选
第二十四条（节选）　市和区、县（市）人民政府应当建立湿地补水机制，
建立或设立事项
-/
def check_c2bb5514f5c1_24 : Rule := ⟨.establish, "市和区、县（市）人民政府", "湿地补水机制"⟩
theorem rule_c2bb5514f5c1_24 (e : Evidence) :
    review check_c2bb5514f5c1_24 e = .missing ↔ gap check_c2bb5514f5c1_24 e :=
  gap_iff check_c2bb5514f5c1_24 e
example : tests check_c2bb5514f5c1_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第九条（节选）　市和区、县（市）人民政府应当编制本行政区域的生态文明建设规划。
编制文件
-/
def check_f0b4232fc984_9 : Rule := ⟨.compile, "市和区、县（市）人民政府", "本行政区域的生态文明建设规划"⟩
theorem rule_f0b4232fc984_9 (e : Evidence) :
    review check_f0b4232fc984_9 e = .missing ↔ gap check_f0b4232fc984_9 e :=
  gap_iff check_f0b4232fc984_9 e
example : tests check_f0b4232fc984_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第二十七条（节选）　市和区、县（市）人民政府应当建立反映市场供求和资源稀缺程度、体现生态价值和环境损害成本的资源环境价格体系，
建立或设立事项
-/
def check_f0b4232fc984_27 : Rule := ⟨.establish, "市和区、县（市）人民政府", "反映市场供求和资源稀缺程度、体现生态价值和环境损害成本的资源环境价格体系"⟩
theorem rule_f0b4232fc984_27 (e : Evidence) :
    review check_f0b4232fc984_27 e = .missing ↔ gap check_f0b4232fc984_27 e :=
  gap_iff check_f0b4232fc984_27 e
example : tests check_f0b4232fc984_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第四十一条（节选）　市和区、县（市）人民政府应当健全以自然保护区为基础、各类自然公园为补充的自然保护地体系，
健全或完善事项
-/
def check_f0b4232fc984_41 : Rule := ⟨.improve, "市和区、县（市）人民政府", "以自然保护区为基础、各类自然公园为补充的自然保护地体系"⟩
theorem rule_f0b4232fc984_41 (e : Evidence) :
    review check_f0b4232fc984_41 e = .missing ↔ gap check_f0b4232fc984_41 e :=
  gap_iff check_f0b4232fc984_41 e
example : tests check_f0b4232fc984_41 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第五十四条（节选）　市和区、县（市）人民政府应当编制绿道建设规划，
编制文件
-/
def check_f0b4232fc984_54 : Rule := ⟨.compile, "市和区、县（市）人民政府", "绿道建设规划"⟩
theorem rule_f0b4232fc984_54 (e : Evidence) :
    review check_f0b4232fc984_54 e = .missing ↔ gap check_f0b4232fc984_54 e :=
  gap_iff check_f0b4232fc984_54 e
example : tests check_f0b4232fc984_54 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第六十三条（节选）　市和区、县（市）人民政府应当将生态文明教育纳入国民教育体系和公职人员培训体系。
纳入或列入事项
-/
def check_f0b4232fc984_63 : Rule := ⟨.includeIn "国民教育体系和公职人员培训体系", "市和区、县（市）人民政府", "生态文明教育"⟩
theorem rule_f0b4232fc984_63 (e : Evidence) :
    review check_f0b4232fc984_63 e = .missing ↔ gap check_f0b4232fc984_63 e :=
  gap_iff check_f0b4232fc984_63 e
example : tests check_f0b4232fc984_63 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第六十八条（节选）　市和区、县（市）人民政府应当建立健全多元化、立体化、智能化的生态环境全要素监测体系。
建立与健全事项
-/
def check_f0b4232fc984_68 : Rule := ⟨.both, "市和区、县（市）人民政府", "多元化、立体化、智能化的生态环境全要素监测体系"⟩
theorem rule_f0b4232fc984_68 (e : Evidence) :
    review check_f0b4232fc984_68 e = .missing ↔ gap check_f0b4232fc984_68 e :=
  gap_iff check_f0b4232fc984_68 e
example : tests check_f0b4232fc984_68 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第七十八条（节选）　市和区、县（市）人民政府应当健全环境保护目标责任制。
健全或完善事项
-/
def check_f0b4232fc984_78 : Rule := ⟨.improve, "市和区、县（市）人民政府", "环境保护目标责任制"⟩
theorem rule_f0b4232fc984_78 (e : Evidence) :
    review check_f0b4232fc984_78 e = .missing ↔ gap check_f0b4232fc984_78 e :=
  gap_iff check_f0b4232fc984_78 e
example : tests check_f0b4232fc984_78 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《杭州市生态文明之都建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e027055609e6
原文节选
第八十条（节选）　市和区、县（市）人民政府应当将保护和改善生态环境、防治污染和其他公害所必需的资金按照规定纳入本级财政预算，
纳入或列入事项
-/
def check_f0b4232fc984_80 : Rule := ⟨.includeIn "本级财政预算", "市和区、县（市）人民政府", "保护和改善生态环境、防治污染和其他公害所必需的资金按照规定"⟩
theorem rule_f0b4232fc984_80 (e : Evidence) :
    review check_f0b4232fc984_80 e = .missing ↔ gap check_f0b4232fc984_80 e :=
  gap_iff check_f0b4232fc984_80 e
example : tests check_f0b4232fc984_80 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第七条（节选）　市和区、县（市）人民政府应当建立生活垃圾管理协调机制，
建立或设立事项
-/
def check_29d522835563_7 : Rule := ⟨.establish, "市和区、县（市）人民政府", "生活垃圾管理协调机制"⟩
theorem rule_29d522835563_7 (e : Evidence) :
    review check_29d522835563_7 e = .missing ↔ gap check_29d522835563_7 e :=
  gap_iff check_29d522835563_7 e
example : tests check_29d522835563_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文节选
第五十六条（节选）　市和区、县（市）市容环卫主管部门应当建立本区域生活垃圾分类与减量全流程管理制度，
建立或设立事项
-/
def check_29d522835563_56 : Rule := ⟨.establish, "市和区、县（市）市容环卫主管部门", "本区域生活垃圾分类与减量全流程管理制度"⟩
theorem rule_29d522835563_56 (e : Evidence) :
    review check_29d522835563_56 e = .missing ↔ gap check_29d522835563_56 e :=
  gap_iff check_29d522835563_56 e
example : tests check_29d522835563_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文节选
第三十六条（节选）　市场监督管理部门应当将履行职责过程中采集的电梯生产、经营、使用、维护保养单位和检验、检测机构的信用信息按照规定及时纳入公共信用信息系统，
纳入或列入事项
-/
def check_def53be66664_36 : Rule := ⟨.includeIn "公共信用信息系统", "市场监督管理部门", "履行职责过程中采集的电梯生产、经营、使用、维护保养单位和检验、检测机构的信用信息按照规定及时"⟩
theorem rule_def53be66664_36 (e : Evidence) :
    review check_def53be66664_36 e = .missing ↔ gap check_def53be66664_36 e :=
  gap_iff check_def53be66664_36 e
example : tests check_def53be66664_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文节选
第四条（节选）　市和区、县（市）人民政府应当将矛盾纠纷预防和多元化解工作纳入国民经济和社会发展规划、法治政府建设规划，
纳入或列入事项
-/
def check_903ecd00d8eb_4 : Rule := ⟨.includeIn "国民经济和社会发展规划、法治政府建设规划", "市和区、县（市）人民政府", "矛盾纠纷预防和多元化解工作"⟩
theorem rule_903ecd00d8eb_4 (e : Evidence) :
    review check_903ecd00d8eb_4 e = .missing ↔ gap check_903ecd00d8eb_4 e :=
  gap_iff check_903ecd00d8eb_4 e
example : tests check_903ecd00d8eb_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b8b65bbb4b4f
原文节选
第五条（节选）　市和区、县（市）人民政府应当将社会信用体系建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0c87d3256e78_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区、县（市）人民政府", "社会信用体系建设"⟩
theorem rule_0c87d3256e78_5 (e : Evidence) :
    review check_0c87d3256e78_5 e = .missing ↔ gap check_0c87d3256e78_5 e :=
  gap_iff check_0c87d3256e78_5 e
example : tests check_0c87d3256e78_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文节选
第七条（节选）　市和区、县（市）人民政府应当将科普和公民科学素质提升工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_beb278225c00_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区、县（市）人民政府", "科普和公民科学素质提升工作"⟩
theorem rule_beb278225c00_7 (e : Evidence) :
    review check_beb278225c00_7 e = .missing ↔ gap check_beb278225c00_7 e :=
  gap_iff check_beb278225c00_7 e
example : tests check_beb278225c00_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a3173707
原文节选
第十七条（节选）　市和区、县（市）人民政府应当将科普场馆建设纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_36a13ff6c870_17 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区、县（市）人民政府", "科普场馆建设"⟩
theorem rule_36a13ff6c870_17 (e : Evidence) :
    review check_36a13ff6c870_17 e = .missing ↔ gap check_36a13ff6c870_17 e :=
  gap_iff check_36a13ff6c870_17 e
example : tests check_36a13ff6c870_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市第二水源千岛湖配水供水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8e4ed4b50cba
原文节选
第三十二条（节选）　本市各级水行政、生态环境、城市供水、卫生健康等部门以及千岛湖配水供水工程建设管理单位应当建立水质自动监测监控体系和水质预警机制，
建立或设立事项
-/
def check_85b8c9d86de7_32 : Rule := ⟨.establish, "本市各级水行政、生态环境、城市供水、卫生健康等部门以及千岛湖配水供水工程建设管理单位", "水质自动监测监控体系和水质预警机制"⟩
theorem rule_85b8c9d86de7_32 (e : Evidence) :
    review check_85b8c9d86de7_32 e = .missing ↔ gap check_85b8c9d86de7_32 e :=
  gap_iff check_85b8c9d86de7_32 e
example : tests check_85b8c9d86de7_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文节选
第二十六条（节选）　绩效管理机构应当建立公众评价意见反馈机制。
建立或设立事项
-/
def check_1fa10459c64f_26 : Rule := ⟨.establish, "绩效管理机构", "公众评价意见反馈机制"⟩
theorem rule_1fa10459c64f_26 (e : Evidence) :
    review check_1fa10459c64f_26 e = .missing ↔ gap check_1fa10459c64f_26 e :=
  gap_iff check_1fa10459c64f_26 e
example : tests check_1fa10459c64f_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第八条（节选）　市人民政府、余杭区人民政府应当将良渚古城遗址保护管理相关经费列入本级财政预算，
纳入或列入事项
-/
def check_89cebb83f849_8 : Rule := ⟨.includeIn "本级财政预算", "市人民政府、余杭区人民政府", "良渚古城遗址保护管理相关经费"⟩
theorem rule_89cebb83f849_8 (e : Evidence) :
    review check_89cebb83f849_8 e = .missing ↔ gap check_89cebb83f849_8 e :=
  gap_iff check_89cebb83f849_8 e
example : tests check_89cebb83f849_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市良渚古城遗址世界文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdb84f872a15
原文节选
第二十六条（节选）　余杭区人民政府应当建立农村村民住宅外迁补偿机制，
建立或设立事项
-/
def check_89cebb83f849_26 : Rule := ⟨.establish, "余杭区人民政府", "农村村民住宅外迁补偿机制"⟩
theorem rule_89cebb83f849_26 (e : Evidence) :
    review check_89cebb83f849_26 e = .missing ↔ gap check_89cebb83f849_26 e :=
  gap_iff check_89cebb83f849_26 e
example : tests check_89cebb83f849_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第七条（节选）　度假区管委会应当建立旅游投诉制度，
建立或设立事项
-/
def check_88206e577cde_7 : Rule := ⟨.establish, "度假区管委会", "旅游投诉制度"⟩
theorem rule_88206e577cde_7 (e : Evidence) :
    review check_88206e577cde_7 e = .missing ↔ gap check_88206e577cde_7 e :=
  gap_iff check_88206e577cde_7 e
example : tests check_88206e577cde_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市萧山湘湖旅游度假区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130167073089931472
原文节选
第二十二条（节选）　度假区管委会应当完善应急管理制度，
健全或完善事项
-/
def check_88206e577cde_22 : Rule := ⟨.improve, "度假区管委会", "应急管理制度"⟩
theorem rule_88206e577cde_22 (e : Evidence) :
    review check_88206e577cde_22 e = .missing ↔ gap check_88206e577cde_22 e :=
  gap_iff check_88206e577cde_22 e
example : tests check_88206e577cde_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第二十条（节选）　杭州跨境电商综试区应当建立跨境电子商务信用评价系统、信用监管系统和信用负面清单系统，
建立或设立事项
-/
def check_1397956036ca_20 : Rule := ⟨.establish, "杭州跨境电商综试区", "跨境电子商务信用评价系统、信用监管系统和信用负面清单系统"⟩
theorem rule_1397956036ca_20 (e : Evidence) :
    review check_1397956036ca_20 e = .missing ↔ gap check_1397956036ca_20 e :=
  gap_iff check_1397956036ca_20 e
example : tests check_1397956036ca_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第二十一条（节选）　杭州跨境电商综试区应当建立健全跨境电子商务统计监测体系，
建立与健全事项
-/
def check_1397956036ca_21 : Rule := ⟨.both, "杭州跨境电商综试区", "跨境电子商务统计监测体系"⟩
theorem rule_1397956036ca_21 (e : Evidence) :
    review check_1397956036ca_21 e = .missing ↔ gap check_1397956036ca_21 e :=
  gap_iff check_1397956036ca_21 e
example : tests check_1397956036ca_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第二十二条（节选）　杭州跨境电商综试区应当建立跨境电子商务风险信息采集、评估分析、预警处置和复查完善机制，
建立或设立事项
-/
def check_1397956036ca_22 : Rule := ⟨.establish, "杭州跨境电商综试区", "跨境电子商务风险信息采集、评估分析、预警处置和复查完善机制"⟩
theorem rule_1397956036ca_22 (e : Evidence) :
    review check_1397956036ca_22 e = .missing ↔ gap check_1397956036ca_22 e :=
  gap_iff check_1397956036ca_22 e
example : tests check_1397956036ca_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第三十一条（节选）　杭州跨境电商综试区应当建立跨境电子商务信用信息平台和信用数据库，
建立或设立事项
-/
def check_1397956036ca_31 : Rule := ⟨.establish, "杭州跨境电商综试区", "跨境电子商务信用信息平台和信用数据库"⟩
theorem rule_1397956036ca_31 (e : Evidence) :
    review check_1397956036ca_31 e = .missing ↔ gap check_1397956036ca_31 e :=
  gap_iff check_1397956036ca_31 e
example : tests check_1397956036ca_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市跨境电子商务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
原文节选
第三十三条（节选）　杭州跨境电商综试区应当建立跨境电子商务大数据中心，
建立或设立事项
-/
def check_1397956036ca_33 : Rule := ⟨.establish, "杭州跨境电商综试区", "跨境电子商务大数据中心"⟩
theorem rule_1397956036ca_33 (e : Evidence) :
    review check_1397956036ca_33 e = .missing ↔ gap check_1397956036ca_33 e :=
  gap_iff check_1397956036ca_33 e
example : tests check_1397956036ca_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第三条（节选）　各级人民政府应当将道路交通安全事故隐患治理、道路交通事故社会救助、道路交通安全宣传教育及道路智能交通建设、道路交通安全设施建设纳入道路交通安全管理规划，
纳入或列入事项
-/
def check_77762c64847f_3 : Rule := ⟨.includeIn "道路交通安全管理规划", "各级人民政府", "道路交通安全事故隐患治理、道路交通事故社会救助、道路交通安全宣传教育及道路智能交通建设、道路交通安全设施建设"⟩
theorem rule_77762c64847f_3 (e : Evidence) :
    review check_77762c64847f_3 e = .missing ↔ gap check_77762c64847f_3 e :=
  gap_iff check_77762c64847f_3 e
example : tests check_77762c64847f_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市钱塘江综合保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174ce4854b709e3
原文节选
第二十九条（节选）　市和区、县（市）人民政府应当将钱塘江综合保护与发展工作所需经费纳入同级财政预算。
纳入或列入事项
-/
def check_151e28daca59_29 : Rule := ⟨.includeIn "同级财政预算", "市和区、县（市）人民政府", "钱塘江综合保护与发展工作所需经费"⟩
theorem rule_151e28daca59_29 (e : Evidence) :
    review check_151e28daca59_29 e = .missing ↔ gap check_151e28daca59_29 e :=
  gap_iff check_151e28daca59_29 e
example : tests check_151e28daca59_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7577f37d3
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位应当将预防和制止家庭暴力工作纳入其法制宣传教育、精神文明建设和社会治安综合治理工作范围，
纳入或列入事项
-/
def check_2b9df8162897_9 : Rule := ⟨.includeIn "其法制宣传教育、精神文明建设和社会治安综合治理工作范围", "国家机关、社会团体、企业事业单位", "预防和制止家庭暴力工作"⟩
theorem rule_2b9df8162897_9 (e : Evidence) :
    review check_2b9df8162897_9 e = .missing ↔ gap check_2b9df8162897_9 e :=
  gap_iff check_2b9df8162897_9 e
example : tests check_2b9df8162897_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第十五条（节选）　风景区管委会应当设立必要的机构，
建立或设立事项
-/
def check_c7039608f55f_15 : Rule := ⟨.establish, "风景区管委会", "必要的机构"⟩
theorem rule_c7039608f55f_15 (e : Evidence) :
    review check_c7039608f55f_15 e = .missing ↔ gap check_c7039608f55f_15 e :=
  gap_iff check_c7039608f55f_15 e
example : tests check_c7039608f55f_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第四十二条（节选）　风景区管委会应当制定风景区安全管理制度，
制定文件
-/
def check_c7039608f55f_42 : Rule := ⟨.formulate, "风景区管委会", "风景区安全管理制度"⟩
theorem rule_c7039608f55f_42 (e : Evidence) :
    review check_c7039608f55f_42 e = .missing ↔ gap check_c7039608f55f_42 e :=
  gap_iff check_c7039608f55f_42 e
example : tests check_c7039608f55f_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州西溪国家湿地公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0dc70683ba6
原文节选
第八条（节选）　市人民政府和西湖区、余杭区人民政府应当将湿地公园保护和管理所需经费按照规定纳入财政预算，
纳入或列入事项
-/
def check_4a4ad3f009f2_8 : Rule := ⟨.includeIn "财政预算", "市人民政府和西湖区、余杭区人民政府", "湿地公园保护和管理所需经费按照规定"⟩
theorem rule_4a4ad3f009f2_8 (e : Evidence) :
    review check_4a4ad3f009f2_8 e = .missing ↔ gap check_4a4ad3f009f2_8 e :=
  gap_iff check_4a4ad3f009f2_8 e
example : tests check_4a4ad3f009f2_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第十二条（节选）　钱塘新区应当建立低效工业用地综合整治、重新开发利用的激励机制，
建立或设立事项
-/
def check_00a0a3d1088b_12 : Rule := ⟨.establish, "钱塘新区", "低效工业用地综合整治、重新开发利用的激励机制"⟩
theorem rule_00a0a3d1088b_12 (e : Evidence) :
    review check_00a0a3d1088b_12 e = .missing ↔ gap check_00a0a3d1088b_12 e :=
  gap_iff check_00a0a3d1088b_12 e
example : tests check_00a0a3d1088b_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第十七条（节选）　钱塘新区管委会应当制定产学研合作专项政策，
制定文件
-/
def check_00a0a3d1088b_17 : Rule := ⟨.formulate, "钱塘新区管委会", "产学研合作专项政策"⟩
theorem rule_00a0a3d1088b_17 (e : Evidence) :
    review check_00a0a3d1088b_17 e = .missing ↔ gap check_00a0a3d1088b_17 e :=
  gap_iff check_00a0a3d1088b_17 e
example : tests check_00a0a3d1088b_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州钱塘新区条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900a7869238de
原文节选
第二十五条（节选）　钱塘新区管委会应当建立健全信用监管体系，
建立与健全事项
-/
def check_00a0a3d1088b_25 : Rule := ⟨.both, "钱塘新区管委会", "信用监管体系"⟩
theorem rule_00a0a3d1088b_25 (e : Evidence) :
    review check_00a0a3d1088b_25 e = .missing ↔ gap check_00a0a3d1088b_25 e :=
  gap_iff check_00a0a3d1088b_25 e
example : tests check_00a0a3d1088b_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第十三条（节选）　高新区应当建立以企业为主体、市场为导向、政产学研用深度融合的科技创新体系，
建立或设立事项
-/
def check_d85438399aa2_13 : Rule := ⟨.establish, "高新区", "以企业为主体、市场为导向、政产学研用深度融合的科技创新体系"⟩
theorem rule_d85438399aa2_13 (e : Evidence) :
    review check_d85438399aa2_13 e = .missing ↔ gap check_d85438399aa2_13 e :=
  gap_iff check_d85438399aa2_13 e
example : tests check_d85438399aa2_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第二十八条（节选）　高新区应当建立以亩均增加值等指标为导向的产业用地监管制度，
建立或设立事项
-/
def check_d85438399aa2_28 : Rule := ⟨.establish, "高新区", "以亩均增加值等指标为导向的产业用地监管制度"⟩
theorem rule_d85438399aa2_28 (e : Evidence) :
    review check_d85438399aa2_28 e = .missing ↔ gap check_d85438399aa2_28 e :=
  gap_iff check_d85438399aa2_28 e
example : tests check_d85438399aa2_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《杭州高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f3bbf078337c0
原文节选
第三十一条（节选）　高新区应当建立健全政策性担保机构风险补偿机制。
建立与健全事项
-/
def check_d85438399aa2_31 : Rule := ⟨.both, "高新区", "政策性担保机构风险补偿机制"⟩
theorem rule_d85438399aa2_31 (e : Evidence) :
    review check_d85438399aa2_31 e = .missing ↔ gap check_d85438399aa2_31 e :=
  gap_iff check_d85438399aa2_31 e
example : tests check_d85438399aa2_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
