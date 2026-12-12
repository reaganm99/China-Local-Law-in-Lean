import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第五条（节选）　市和县（市）、区人民政府应当设立专利专项资金。
建立或设立事项
-/
def check_459260f1d5f9_5 : Rule := ⟨.establish, "市和县（市）、区人民政府", "专利专项资金"⟩
theorem rule_459260f1d5f9_5 (e : Evidence) :
    review check_459260f1d5f9_5 e = .missing ↔ gap check_459260f1d5f9_5 e :=
  gap_iff check_459260f1d5f9_5 e
example : tests check_459260f1d5f9_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第十三条（节选）　已经建立协调劳动关系三方协调机制的地区应当建立工资集体协商指导员队伍。
建立或设立事项
-/
def check_724d51797d69_13 : Rule := ⟨.establish, "已经建立协调劳动关系三方协调机制的地区", "工资集体协商指导员队伍"⟩
theorem rule_724d51797d69_13 (e : Evidence) :
    review check_724d51797d69_13 e = .missing ↔ gap check_724d51797d69_13 e :=
  gap_iff check_724d51797d69_13 e
example : tests check_724d51797d69_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市企业技术秘密保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79
原文节选
第十四条（节选）　市场监督管理部门、公安机关应当建立健全技术秘密违法案件协调联动和线上线下快速办理机制，
建立与健全事项
-/
def check_5bdcca577067_14 : Rule := ⟨.both, "市场监督管理部门、公安机关", "技术秘密违法案件协调联动和线上线下快速办理机制"⟩
theorem rule_5bdcca577067_14 (e : Evidence) :
    review check_5bdcca577067_14 e = .missing ↔ gap check_5bdcca577067_14 e :=
  gap_iff check_5bdcca577067_14 e
example : tests check_5bdcca577067_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第六条（节选）　区（县、市）、镇（乡）人民政府和街道办事处应当建立健全物业管理争议化解和矛盾纠纷调处机制，
建立与健全事项
-/
def check_b4d71d310d83_6 : Rule := ⟨.both, "区（县、市）、镇（乡）人民政府和街道办事处", "物业管理争议化解和矛盾纠纷调处机制"⟩
theorem rule_b4d71d310d83_6 (e : Evidence) :
    review check_b4d71d310d83_6 e = .missing ↔ gap check_b4d71d310d83_6 e :=
  gap_iff check_b4d71d310d83_6 e
example : tests check_b4d71d310d83_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第七十四条（节选）　市物业主管部门应当建立健全物业管理综合信息平台，
建立与健全事项
-/
def check_b4d71d310d83_74 : Rule := ⟨.both, "市物业主管部门", "物业管理综合信息平台"⟩
theorem rule_b4d71d310d83_74 (e : Evidence) :
    review check_b4d71d310d83_74 e = .missing ↔ gap check_b4d71d310d83_74 e :=
  gap_iff check_b4d71d310d83_74 e
example : tests check_b4d71d310d83_74 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第十六条（节选）　城镇公共供水管网未全域覆盖的区域，区（县、市）人民政府应当建立健全村级水站的统一管理制度，
建立与健全事项
-/
def check_6a34b440c0dd_16 : Rule := ⟨.both, "城镇公共供水管网未全域覆盖的区域，区（县、市）人民政府", "村级水站的统一管理制度"⟩
theorem rule_6a34b440c0dd_16 (e : Evidence) :
    review check_6a34b440c0dd_16 e = .missing ↔ gap check_6a34b440c0dd_16 e :=
  gap_iff check_6a34b440c0dd_16 e
example : tests check_6a34b440c0dd_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第三十五条（节选）　市、区（县、市）发展和改革主管部门应当建立城镇公共供水企业成本监审制度，
建立或设立事项
-/
def check_6a34b440c0dd_35 : Rule := ⟨.establish, "市、区（县、市）发展和改革主管部门", "城镇公共供水企业成本监审制度"⟩
theorem rule_6a34b440c0dd_35 (e : Evidence) :
    review check_6a34b440c0dd_35 e = .missing ↔ gap check_6a34b440c0dd_35 e :=
  gap_iff check_6a34b440c0dd_35 e
example : tests check_6a34b440c0dd_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第五条（节选）　市和县（市）、区人民政府应当将信息化发展规划列入国民经济和社会发展总体规划。
纳入或列入事项
-/
def check_ee8ab006d478_5 : Rule := ⟨.includeIn "国民经济和社会发展总体规划", "市和县（市）、区人民政府", "信息化发展规划"⟩
theorem rule_ee8ab006d478_5 (e : Evidence) :
    review check_ee8ab006d478_5 e = .missing ↔ gap check_ee8ab006d478_5 e :=
  gap_iff check_ee8ab006d478_5 e
example : tests check_ee8ab006d478_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第十七条（节选）　市和县（市）、区人民政府应当制定具体措施，
制定文件
-/
def check_ee8ab006d478_17 : Rule := ⟨.formulate, "市和县（市）、区人民政府", "具体措施"⟩
theorem rule_ee8ab006d478_17 (e : Evidence) :
    review check_ee8ab006d478_17 e = .missing ↔ gap check_ee8ab006d478_17 e :=
  gap_iff check_ee8ab006d478_17 e
example : tests check_ee8ab006d478_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第二十八条（节选）　市和县（市）、区人民政府应当制定具体的扶持政策和措施，
制定文件
-/
def check_ee8ab006d478_28 : Rule := ⟨.formulate, "市和县（市）、区人民政府", "具体的扶持政策和措施"⟩
theorem rule_ee8ab006d478_28 (e : Evidence) :
    review check_ee8ab006d478_28 e = .missing ↔ gap check_ee8ab006d478_28 e :=
  gap_iff check_ee8ab006d478_28 e
example : tests check_ee8ab006d478_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第三十四条（节选）　信息系统的主管部门和运营、使用单位应当建立信息安全保护管理制度，
建立或设立事项
-/
def check_ee8ab006d478_34 : Rule := ⟨.establish, "信息系统的主管部门和运营、使用单位", "信息安全保护管理制度"⟩
theorem rule_ee8ab006d478_34 (e : Evidence) :
    review check_ee8ab006d478_34 e = .missing ↔ gap check_ee8ab006d478_34 e :=
  gap_iff check_ee8ab006d478_34 e
example : tests check_ee8ab006d478_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808eb884ad6
原文节选
第三十五条（节选）　信息化、公安、国家安全、保密等行政部门应当建立信息安全情况通报和应急处理协调机制，
建立或设立事项
-/
def check_ee8ab006d478_35 : Rule := ⟨.establish, "信息化、公安、国家安全、保密等行政部门", "信息安全情况通报和应急处理协调机制"⟩
theorem rule_ee8ab006d478_35 (e : Evidence) :
    review check_ee8ab006d478_35 e = .missing ↔ gap check_ee8ab006d478_35 e :=
  gap_iff check_ee8ab006d478_35 e
example : tests check_ee8ab006d478_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第二十七条（节选）　经营性公共停车场应当制定相应的管理制度，
制定文件
-/
def check_26dac7a75827_27 : Rule := ⟨.formulate, "经营性公共停车场", "相应的管理制度"⟩
theorem rule_26dac7a75827_27 (e : Evidence) :
    review check_26dac7a75827_27 e = .missing ↔ gap check_26dac7a75827_27 e :=
  gap_iff check_26dac7a75827_27 e
example : tests check_26dac7a75827_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第三十三条（节选）　市和区县（市）体育总会应当制定年度工作计划，
制定文件
-/
def check_9278970dc434_33 : Rule := ⟨.formulate, "市和区县（市）体育总会", "年度工作计划"⟩
theorem rule_9278970dc434_33 (e : Evidence) :
    review check_9278970dc434_33 e = .missing ↔ gap check_9278970dc434_33 e :=
  gap_iff check_9278970dc434_33 e
example : tests check_9278970dc434_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第三十二条（节选）　管理单位应当制定运营管理制度，
制定文件
-/
def check_0c395085d9ab_32 : Rule := ⟨.formulate, "管理单位", "运营管理制度"⟩
theorem rule_0c395085d9ab_32 (e : Evidence) :
    review check_0c395085d9ab_32 e = .missing ↔ gap check_0c395085d9ab_32 e :=
  gap_iff check_0c395085d9ab_32 e
example : tests check_0c395085d9ab_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b38701735a4d84820760
原文节选
第四十条（节选）　公安、综合行政执法、农业农村、市场监督管理、卫生健康等部门和乡镇人民政府、街道办事处，应当建立执法协作机制。
建立或设立事项
-/
def check_7b35da58f37a_40 : Rule := ⟨.establish, "公安、综合行政执法、农业农村、市场监督管理、卫生健康等部门和乡镇人民政府、街道办事处，", "执法协作机制"⟩
theorem rule_7b35da58f37a_40 (e : Evidence) :
    review check_7b35da58f37a_40 e = .missing ↔ gap check_7b35da58f37a_40 e :=
  gap_iff check_7b35da58f37a_40 e
example : tests check_7b35da58f37a_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文节选
第十九条（节选）　农业机械销售者应当完善进货检查验收制度，
健全或完善事项
-/
def check_4c123555cc00_19 : Rule := ⟨.improve, "农业机械销售者", "进货检查验收制度"⟩
theorem rule_4c123555cc00_19 (e : Evidence) :
    review check_4c123555cc00_19 e = .missing ↔ gap check_4c123555cc00_19 e :=
  gap_iff check_4c123555cc00_19 e
example : tests check_4c123555cc00_19 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第七条（节选）　市人民政府和历史文化名城、街区、名镇、名村以及历史建筑所在地区（县、市）人民政府应当建立保护资金多渠道筹集机制，
建立或设立事项
-/
def check_584f3ba643b1_7 : Rule := ⟨.establish, "市人民政府和历史文化名城、街区、名镇、名村以及历史建筑所在地区（县、市）人民政府", "保护资金多渠道筹集机制"⟩
theorem rule_584f3ba643b1_7 (e : Evidence) :
    review check_584f3ba643b1_7 e = .missing ↔ gap check_584f3ba643b1_7 e :=
  gap_iff check_584f3ba643b1_7 e
example : tests check_584f3ba643b1_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第三十条（节选）　历史文化街区应当编制消防专项规划，
编制文件
-/
def check_584f3ba643b1_30 : Rule := ⟨.compile, "历史文化街区", "消防专项规划"⟩
theorem rule_584f3ba643b1_30 (e : Evidence) :
    review check_584f3ba643b1_30 e = .missing ↔ gap check_584f3ba643b1_30 e :=
  gap_iff check_584f3ba643b1_30 e
example : tests check_584f3ba643b1_30 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第七条（节选）　市和区（县、市）地名行政主管部门和专业主管部门应当建立地名管理公众参与、专家咨询制度。
建立或设立事项
-/
def check_f0863ea7d5ca_7 : Rule := ⟨.establish, "市和区（县、市）地名行政主管部门和专业主管部门", "地名管理公众参与、专家咨询制度"⟩
theorem rule_f0863ea7d5ca_7 (e : Evidence) :
    review check_f0863ea7d5ca_7 e = .missing ↔ gap check_f0863ea7d5ca_7 e :=
  gap_iff check_f0863ea7d5ca_7 e
example : tests check_f0863ea7d5ca_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第十九条（节选）　市和区（县、市）网格化主管单位应当建立健全网格、微网格应急响应机制。
建立与健全事项
-/
def check_17b46ae77474_19 : Rule := ⟨.both, "市和区（县、市）网格化主管单位", "网格、微网格应急响应机制"⟩
theorem rule_17b46ae77474_19 (e : Evidence) :
    review check_17b46ae77474_19 e = .missing ↔ gap check_17b46ae77474_19 e :=
  gap_iff check_17b46ae77474_19 e
example : tests check_17b46ae77474_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第二十三条（节选）　市和区（县、市）人民政府应当建立健全网格长、专职网格员的职业发展机制，
建立与健全事项
-/
def check_17b46ae77474_23 : Rule := ⟨.both, "市和区（县、市）人民政府", "网格长、专职网格员的职业发展机制"⟩
theorem rule_17b46ae77474_23 (e : Evidence) :
    review check_17b46ae77474_23 e = .missing ↔ gap check_17b46ae77474_23 e :=
  gap_iff check_17b46ae77474_23 e
example : tests check_17b46ae77474_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第二十四条（节选）　市和区（县、市）网格化主管单位以及镇（乡）人民政府、街道办事处应当建立健全分级培训机制，
建立与健全事项
-/
def check_17b46ae77474_24 : Rule := ⟨.both, "市和区（县、市）网格化主管单位以及镇（乡）人民政府、街道办事处", "分级培训机制"⟩
theorem rule_17b46ae77474_24 (e : Evidence) :
    review check_17b46ae77474_24 e = .missing ↔ gap check_17b46ae77474_24 e :=
  gap_iff check_17b46ae77474_24 e
example : tests check_17b46ae77474_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第十八条（节选）　对学校、医院、文化娱乐场所、体育场馆、大型商场、专业市场、宾馆、饭店、工业厂房、交通场站、养老设施等公共建筑，应当建立定期检查制度和房屋使用安全信息档案。
建立或设立事项
-/
def check_2106932b6914_18 : Rule := ⟨.establish, "对学校、医院、文化娱乐场所、体育场馆、大型商场、专业市场、宾馆、饭店、工业厂房、交通场站、养老设施等公共建筑，", "定期检查制度和房屋使用安全信息档案"⟩
theorem rule_2106932b6914_18 (e : Evidence) :
    review check_2106932b6914_18 e = .missing ↔ gap check_2106932b6914_18 e :=
  gap_iff check_2106932b6914_18 e
example : tests check_2106932b6914_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第九条（节选）　市和区（县、市）人民政府应当建立综合体检、片区体检、专项体检等多层次的城市体检制度，
建立或设立事项
-/
def check_f29068d5e79f_9 : Rule := ⟨.establish, "市和区（县、市）人民政府", "综合体检、片区体检、专项体检等多层次的城市体检制度"⟩
theorem rule_f29068d5e79f_9 (e : Evidence) :
    review check_f29068d5e79f_9 e = .missing ↔ gap check_f29068d5e79f_9 e :=
  gap_iff check_f29068d5e79f_9 e
example : tests check_f29068d5e79f_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第三条（节选）　市和区县（市）人民政府应当把城市绿化建设纳入国民经济和社会发展规划、年度计划，
纳入或列入事项
-/
def check_ff74d3ef57ae_3 : Rule := ⟨.includeIn "国民经济和社会发展规划、年度计划", "市和区县（市）人民政府", "城市绿化建设"⟩
theorem rule_ff74d3ef57ae_3 (e : Evidence) :
    review check_ff74d3ef57ae_3 e = .missing ↔ gap check_ff74d3ef57ae_3 e :=
  gap_iff check_ff74d3ef57ae_3 e
example : tests check_ff74d3ef57ae_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第三十一条（节选）　市和区（县、市）人民政府应当建立健全突发公共卫生事件应急工作机制，
建立与健全事项
-/
def check_13ec7d6d111d_31 : Rule := ⟨.both, "市和区（县、市）人民政府", "突发公共卫生事件应急工作机制"⟩
theorem rule_13ec7d6d111d_31 (e : Evidence) :
    review check_13ec7d6d111d_31 e = .missing ↔ gap check_13ec7d6d111d_31 e :=
  gap_iff check_13ec7d6d111d_31 e
example : tests check_13ec7d6d111d_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第六条（节选）　市和县（市、区）人民政府应当将大气环境质量改善目标、大气污染防治重点任务完成情况纳入对有关部门及其负责人和下级人民政府及其负责人的考核内容，
纳入或列入事项
-/
def check_32273f68a95a_6 : Rule := ⟨.includeIn "对有关部门及其负责人和下级人民政府及其负责人的考核内容", "市和县（市、区）人民政府", "大气环境质量改善目标、大气污染防治重点任务完成情况"⟩
theorem rule_32273f68a95a_6 (e : Evidence) :
    review check_32273f68a95a_6 e = .missing ↔ gap check_32273f68a95a_6 e :=
  gap_iff check_32273f68a95a_6 e
example : tests check_32273f68a95a_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第十二条（节选）　宗教活动场所应当建立健全居住人员管理档案。
建立与健全事项
-/
def check_674c77bc9eb8_12 : Rule := ⟨.both, "宗教活动场所", "居住人员管理档案"⟩
theorem rule_674c77bc9eb8_12 (e : Evidence) :
    review check_674c77bc9eb8_12 e = .missing ↔ gap check_674c77bc9eb8_12 e :=
  gap_iff check_674c77bc9eb8_12 e
example : tests check_674c77bc9eb8_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第八条（节选）　地方总工会及产业、乡镇（街道）工会应当设立工会劳动保障法律监督委员会。
建立或设立事项
-/
def check_832f856add25_8 : Rule := ⟨.establish, "地方总工会及产业、乡镇（街道）工会", "工会劳动保障法律监督委员会"⟩
theorem rule_832f856add25_8 (e : Evidence) :
    review check_832f856add25_8 e = .missing ↔ gap check_832f856add25_8 e :=
  gap_iff check_832f856add25_8 e
example : tests check_832f856add25_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市工会劳动保障法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d7b384ded
原文节选
第十七条（节选）　地方总工会和有条件的产业、乡镇（街道）工会劳动保障法律监督委员会应当建立投诉、举报制度，
建立或设立事项
-/
def check_832f856add25_17 : Rule := ⟨.establish, "地方总工会和有条件的产业、乡镇（街道）工会劳动保障法律监督委员会", "投诉、举报制度"⟩
theorem rule_832f856add25_17 (e : Evidence) :
    review check_832f856add25_17 e = .missing ↔ gap check_832f856add25_17 e :=
  gap_iff check_832f856add25_17 e
example : tests check_832f856add25_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第十条（节选）　城市新区开发、旧城改造和住宅区建设，应当把规划确定的配套市政设施建设项目及其与外部市政设施衔接部分纳入综合开发和改造计划。
纳入或列入事项
-/
def check_d9814042bbfa_10 : Rule := ⟨.includeIn "综合开发和改造计划", "城市新区开发、旧城改造和住宅区建设，", "规划确定的配套市政设施建设项目及其与外部市政设施衔接部分"⟩
theorem rule_d9814042bbfa_10 (e : Evidence) :
    review check_d9814042bbfa_10 e = .missing ↔ gap check_d9814042bbfa_10 e :=
  gap_iff check_d9814042bbfa_10 e
example : tests check_d9814042bbfa_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第六条（节选）　学校等教育机构应当将慈善文化纳入教育教学内容，
纳入或列入事项
-/
def check_f432637d663b_6 : Rule := ⟨.includeIn "教育教学内容", "学校等教育机构", "慈善文化"⟩
theorem rule_f432637d663b_6 (e : Evidence) :
    review check_f432637d663b_6 e = .missing ↔ gap check_f432637d663b_6 e :=
  gap_iff check_f432637d663b_6 e
example : tests check_f432637d663b_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第二十一条（节选）　市和区（县、市）人民政府应当将应急慈善活动纳入突发事件应对体系，
纳入或列入事项
-/
def check_f432637d663b_21 : Rule := ⟨.includeIn "突发事件应对体系", "市和区（县、市）人民政府", "应急慈善活动"⟩
theorem rule_f432637d663b_21 (e : Evidence) :
    review check_f432637d663b_21 e = .missing ↔ gap check_f432637d663b_21 e :=
  gap_iff check_f432637d663b_21 e
example : tests check_f432637d663b_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第三十四条（节选）　市和区（县、市）发展和改革、数据、统计、数字经济等部门应当建立数据产业运行监测机制，
建立或设立事项
-/
def check_17a0f069791d_34 : Rule := ⟨.establish, "市和区（县、市）发展和改革、数据、统计、数字经济等部门", "数据产业运行监测机制"⟩
theorem rule_17a0f069791d_34 (e : Evidence) :
    review check_17a0f069791d_34 e = .missing ↔ gap check_17a0f069791d_34 e :=
  gap_iff check_17a0f069791d_34 e
example : tests check_17a0f069791d_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第五条（节选）　市和区（县、市）应当建立文明行为促进工作联席会议制度，
建立或设立事项
-/
def check_c76c2ac3b521_5 : Rule := ⟨.establish, "市和区（县、市）", "文明行为促进工作联席会议制度"⟩
theorem rule_c76c2ac3b521_5 (e : Evidence) :
    review check_c76c2ac3b521_5 e = .missing ↔ gap check_c76c2ac3b521_5 e :=
  gap_iff check_c76c2ac3b521_5 e
example : tests check_c76c2ac3b521_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第二十条（节选）　市和区（县、市）应当建立文明行为记录制度，
建立或设立事项
-/
def check_c76c2ac3b521_20 : Rule := ⟨.establish, "市和区（县、市）", "文明行为记录制度"⟩
theorem rule_c76c2ac3b521_20 (e : Evidence) :
    review check_c76c2ac3b521_20 e = .missing ↔ gap check_c76c2ac3b521_20 e :=
  gap_iff check_c76c2ac3b521_20 e
example : tests check_c76c2ac3b521_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第十条（节选）　地方国家综合档案馆应当建立本地人民政府的现行文件查阅中心。
建立或设立事项
-/
def check_3cae32e0732e_10 : Rule := ⟨.establish, "地方国家综合档案馆", "本地人民政府的现行文件查阅中心"⟩
theorem rule_3cae32e0732e_10 (e : Evidence) :
    review check_3cae32e0732e_10 e = .missing ↔ gap check_3cae32e0732e_10 e :=
  gap_iff check_3cae32e0732e_10 e
example : tests check_3cae32e0732e_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第四条（节选）　市和县（市）、区人民政府应当将民办教育事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_3ee3c60b51c1_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和县（市）、区人民政府", "民办教育事业"⟩
theorem rule_3ee3c60b51c1_4 (e : Evidence) :
    review check_3ee3c60b51c1_4 e = .missing ↔ gap check_3ee3c60b51c1_4 e :=
  gap_iff check_3ee3c60b51c1_4 e
example : tests check_3ee3c60b51c1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第三十条（节选）　市和县（市）、区人民政府及其有关部门应当建立、完善有关制度，
建立与健全事项
-/
def check_3ee3c60b51c1_30 : Rule := ⟨.both, "市和县（市）、区人民政府及其有关部门", "有关制度"⟩
theorem rule_3ee3c60b51c1_30 (e : Evidence) :
    review check_3ee3c60b51c1_30 e = .missing ↔ gap check_3ee3c60b51c1_30 e :=
  gap_iff check_3ee3c60b51c1_30 e
example : tests check_3ee3c60b51c1_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第十一条（节选）　各级各类干部培训机构应当把法律知识列入初任培训、后备干部培训、任职培训和更新知识培训等培训的内容。
纳入或列入事项
-/
def check_ad434c1bc0a2_11 : Rule := ⟨.includeIn "初任培训、后备干部培训、任职培训和更新知识培训等培训的内容", "各级各类干部培训机构", "法律知识"⟩
theorem rule_ad434c1bc0a2_11 (e : Evidence) :
    review check_ad434c1bc0a2_11 e = .missing ↔ gap check_ad434c1bc0a2_11 e :=
  gap_iff check_ad434c1bc0a2_11 e
example : tests check_ad434c1bc0a2_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第二十一条（节选）　燃气经营者应当建立健全服务制度和用户档案，
建立与健全事项
-/
def check_96e9ff15fea7_21 : Rule := ⟨.both, "燃气经营者", "服务制度和用户档案"⟩
theorem rule_96e9ff15fea7_21 (e : Evidence) :
    review check_96e9ff15fea7_21 e = .missing ↔ gap check_96e9ff15fea7_21 e :=
  gap_iff check_96e9ff15fea7_21 e
example : tests check_96e9ff15fea7_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第五条（节选）　市和县（市）、区人民政府应当把爱国卫生工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6189c2d16e07_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和县（市）、区人民政府", "爱国卫生工作"⟩
theorem rule_6189c2d16e07_5 (e : Evidence) :
    review check_6189c2d16e07_5 e = .missing ↔ gap check_6189c2d16e07_5 e :=
  gap_iff check_6189c2d16e07_5 e
example : tests check_6189c2d16e07_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处和具有法定行政管理职能的园区管理委员会应当设立爱国卫生组织，
建立或设立事项
-/
def check_6189c2d16e07_8 : Rule := ⟨.establish, "乡（镇）人民政府、街道办事处和具有法定行政管理职能的园区管理委员会", "爱国卫生组织"⟩
theorem rule_6189c2d16e07_8 (e : Evidence) :
    review check_6189c2d16e07_8 e = .missing ↔ gap check_6189c2d16e07_8 e :=
  gap_iff check_6189c2d16e07_8 e
example : tests check_6189c2d16e07_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第十一条（节选）　国家机关、社会团体、企事业单位和村（居）民委员会应当建立健全爱国卫生管理制度，
建立与健全事项
-/
def check_6189c2d16e07_11 : Rule := ⟨.both, "国家机关、社会团体、企事业单位和村（居）民委员会", "爱国卫生管理制度"⟩
theorem rule_6189c2d16e07_11 (e : Evidence) :
    review check_6189c2d16e07_11 e = .missing ↔ gap check_6189c2d16e07_11 e :=
  gap_iff check_6189c2d16e07_11 e
example : tests check_6189c2d16e07_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第三十六条（节选）　其他教育机构应当把生活垃圾分类知识纳入日常教育，
纳入或列入事项
-/
def check_1532cc55f251_36 : Rule := ⟨.includeIn "日常教育", "其他教育机构", "生活垃圾分类知识"⟩
theorem rule_1532cc55f251_36 (e : Evidence) :
    review check_1532cc55f251_36 e = .missing ↔ gap check_1532cc55f251_36 e :=
  gap_iff check_1532cc55f251_36 e
example : tests check_1532cc55f251_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第三十七条（节选）　机关、团体、企事业单位和其他组织，应当把学习掌握生活垃圾分类知识和履行分类投放义务等内容纳入本系统、本单位对工作人员日常教育、管理的内容，
纳入或列入事项
-/
def check_1532cc55f251_37 : Rule := ⟨.includeIn "本系统、本单位对工作人员日常教育、管理的内容", "机关、团体、企事业单位和其他组织，", "学习掌握生活垃圾分类知识和履行分类投放义务等内容"⟩
theorem rule_1532cc55f251_37 (e : Evidence) :
    review check_1532cc55f251_37 e = .missing ↔ gap check_1532cc55f251_37 e :=
  gap_iff check_1532cc55f251_37 e
example : tests check_1532cc55f251_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第十一条（节选）　市和区（县、市）人民政府及其有关部门应当建立健全矛盾纠纷排查预警机制，
建立与健全事项
-/
def check_0e4e72e7324c_11 : Rule := ⟨.both, "市和区（县、市）人民政府及其有关部门", "矛盾纠纷排查预警机制"⟩
theorem rule_0e4e72e7324c_11 (e : Evidence) :
    review check_0e4e72e7324c_11 e = .missing ↔ gap check_0e4e72e7324c_11 e :=
  gap_iff check_0e4e72e7324c_11 e
example : tests check_0e4e72e7324c_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第三十八条（节选）　市和区（县、市）应当将矛盾纠纷化解工作纳入平安建设指标体系、法治建设重点任务清单，
纳入或列入事项
-/
def check_0e4e72e7324c_38 : Rule := ⟨.includeIn "平安建设指标体系、法治建设重点任务清单", "市和区（县、市）", "矛盾纠纷化解工作"⟩
theorem rule_0e4e72e7324c_38 (e : Evidence) :
    review check_0e4e72e7324c_38 e = .missing ↔ gap check_0e4e72e7324c_38 e :=
  gap_iff check_0e4e72e7324c_38 e
example : tests check_0e4e72e7324c_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第二十六条（节选）　市和区（县、市）人民政府应当建立健全以市场为导向的科技成果转化机制，
建立与健全事项
-/
def check_934c12544aa9_26 : Rule := ⟨.both, "市和区（县、市）人民政府", "以市场为导向的科技成果转化机制"⟩
theorem rule_934c12544aa9_26 (e : Evidence) :
    review check_934c12544aa9_26 e = .missing ↔ gap check_934c12544aa9_26 e :=
  gap_iff check_934c12544aa9_26 e
example : tests check_934c12544aa9_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第四十九条（节选）　市和区（县、市）人民政府应当设立科技发展专项资金，
建立或设立事项
-/
def check_934c12544aa9_49 : Rule := ⟨.establish, "市和区（县、市）人民政府", "科技发展专项资金"⟩
theorem rule_934c12544aa9_49 (e : Evidence) :
    review check_934c12544aa9_49 e = .missing ↔ gap check_934c12544aa9_49 e :=
  gap_iff check_934c12544aa9_49 e
example : tests check_934c12544aa9_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第五十五条（节选）　市和区（县、市）人民政府应当建立科技创新决策咨询制度，
建立或设立事项
-/
def check_934c12544aa9_55 : Rule := ⟨.establish, "市和区（县、市）人民政府", "科技创新决策咨询制度"⟩
theorem rule_934c12544aa9_55 (e : Evidence) :
    review check_934c12544aa9_55 e = .missing ↔ gap check_934c12544aa9_55 e :=
  gap_iff check_934c12544aa9_55 e
example : tests check_934c12544aa9_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第五十六条（节选）　科技主管部门应当建立验收后成果转化跟踪评估制度。
建立或设立事项
-/
def check_934c12544aa9_56 : Rule := ⟨.establish, "科技主管部门", "验收后成果转化跟踪评估制度"⟩
theorem rule_934c12544aa9_56 (e : Evidence) :
    review check_934c12544aa9_56 e = .missing ↔ gap check_934c12544aa9_56 e :=
  gap_iff check_934c12544aa9_56 e
example : tests check_934c12544aa9_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第二十条（节选）　市和县（市）区人民政府应当将终身教育经费列入相关经费预算，
纳入或列入事项
-/
def check_c6d7483ef278_20 : Rule := ⟨.includeIn "相关经费预算", "市和县（市）区人民政府", "终身教育经费"⟩
theorem rule_c6d7483ef278_20 (e : Evidence) :
    review check_c6d7483ef278_20 e = .missing ↔ gap check_c6d7483ef278_20 e :=
  gap_iff check_c6d7483ef278_20 e
example : tests check_c6d7483ef278_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第十三条（节选）　职业学校、职业技能培训机构应当健全组织机构、管理制度和培训质量评价制度，
健全或完善事项
-/
def check_f6abd23a9fe9_13 : Rule := ⟨.improve, "职业学校、职业技能培训机构", "组织机构、管理制度和培训质量评价制度"⟩
theorem rule_f6abd23a9fe9_13 (e : Evidence) :
    review check_f6abd23a9fe9_13 e = .missing ↔ gap check_f6abd23a9fe9_13 e :=
  gap_iff check_f6abd23a9fe9_13 e
example : tests check_f6abd23a9fe9_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第二十九条（节选）　市和区（县、市）人民政府应当建立健全多层次的技能人才工作机制，
建立与健全事项
-/
def check_f6abd23a9fe9_29 : Rule := ⟨.both, "市和区（县、市）人民政府", "多层次的技能人才工作机制"⟩
theorem rule_f6abd23a9fe9_29 (e : Evidence) :
    review check_f6abd23a9fe9_29 e = .missing ↔ gap check_f6abd23a9fe9_29 e :=
  gap_iff check_f6abd23a9fe9_29 e
example : tests check_f6abd23a9fe9_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第五条（节选）　市和区县（市）人民政府应当将促进职业教育校企合作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e16403980e23_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和区县（市）人民政府", "促进职业教育校企合作"⟩
theorem rule_e16403980e23_5 (e : Evidence) :
    review check_e16403980e23_5 e = .missing ↔ gap check_e16403980e23_5 e :=
  gap_iff check_e16403980e23_5 e
example : tests check_e16403980e23_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第二十九条（节选）　公共机构应当建立节能组织管理体系，
建立或设立事项
-/
def check_1787aa1f89ec_29 : Rule := ⟨.establish, "公共机构", "节能组织管理体系"⟩
theorem rule_1787aa1f89ec_29 (e : Evidence) :
    review check_1787aa1f89ec_29 e = .missing ↔ gap check_1787aa1f89ec_29 e :=
  gap_iff check_1787aa1f89ec_29 e
example : tests check_1787aa1f89ec_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第八条（节选）　市和沿象山港县（市）、区人民政府应当将象山港环境保护和生态建设所需经费纳入同级财政预算。
纳入或列入事项
-/
def check_28c97f0a803d_8 : Rule := ⟨.includeIn "同级财政预算", "市和沿象山港县（市）、区人民政府", "象山港环境保护和生态建设所需经费"⟩
theorem rule_28c97f0a803d_8 (e : Evidence) :
    review check_28c97f0a803d_8 e = .missing ↔ gap check_28c97f0a803d_8 e :=
  gap_iff check_28c97f0a803d_8 e
example : tests check_28c97f0a803d_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第二十四条（节选）　市渔业行政主管部门应当制定网箱养殖总量控制指标和布局规划，
制定文件
-/
def check_28c97f0a803d_24 : Rule := ⟨.formulate, "市渔业行政主管部门", "网箱养殖总量控制指标和布局规划"⟩
theorem rule_28c97f0a803d_24 (e : Evidence) :
    review check_28c97f0a803d_24 e = .missing ↔ gap check_28c97f0a803d_24 e :=
  gap_iff check_28c97f0a803d_24 e
example : tests check_28c97f0a803d_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第二十六条（节选）　各级防汛指挥机构和各有关部门必须建立健全险情、灾情报告制度，
建立与健全事项
-/
def check_80df588a594a_26 : Rule := ⟨.both, "各级防汛指挥机构和各有关部门", "险情、灾情报告制度"⟩
theorem rule_80df588a594a_26 (e : Evidence) :
    review check_80df588a594a_26 e = .missing ↔ gap check_80df588a594a_26 e :=
  gap_iff check_80df588a594a_26 e
example : tests check_80df588a594a_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第二十八条（节选）　市和区（县、市）卫生健康主管部门、红十字会应当建立急救志愿者队伍。
建立或设立事项
-/
def check_459dbc8a5f25_28 : Rule := ⟨.establish, "市和区（县、市）卫生健康主管部门、红十字会", "急救志愿者队伍"⟩
theorem rule_459dbc8a5f25_28 (e : Evidence) :
    review check_459dbc8a5f25_28 e = .missing ↔ gap check_459dbc8a5f25_28 e :=
  gap_iff check_459dbc8a5f25_28 e
example : tests check_459dbc8a5f25_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文节选
第十二条（节选）　市和区县（市）人民政府应当制定非物质文化遗产普查计划，
制定文件
-/
def check_518174251823_12 : Rule := ⟨.formulate, "市和区县（市）人民政府", "非物质文化遗产普查计划"⟩
theorem rule_518174251823_12 (e : Evidence) :
    review check_518174251823_12 e = .missing ↔ gap check_518174251823_12 e :=
  gap_iff check_518174251823_12 e
example : tests check_518174251823_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第八条（节选）　新区和慈溪市应当建立定期沟通、协商工作机制，
建立或设立事项
-/
def check_434b2668630b_8 : Rule := ⟨.establish, "新区和慈溪市", "定期沟通、协商工作机制"⟩
theorem rule_434b2668630b_8 (e : Evidence) :
    review check_434b2668630b_8 e = .missing ↔ gap check_434b2668630b_8 e :=
  gap_iff check_434b2668630b_8 e
example : tests check_434b2668630b_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第二十九条（节选）　新区应当建立社会工作者职业水平评价制度、人才登记服务和保护制度以及考核评估制度，
建立或设立事项
-/
def check_434b2668630b_29 : Rule := ⟨.establish, "新区", "社会工作者职业水平评价制度、人才登记服务和保护制度以及考核评估制度"⟩
theorem rule_434b2668630b_29 (e : Evidence) :
    review check_434b2668630b_29 e = .missing ↔ gap check_434b2668630b_29 e :=
  gap_iff check_434b2668630b_29 e
example : tests check_434b2668630b_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
