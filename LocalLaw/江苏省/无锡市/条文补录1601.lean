import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第四条（节选）　市、县级市、区人民政府应当把义务教育均衡发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_823bd5d3c5d8_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级市、区人民政府", "义务教育均衡发展"⟩
theorem rule_823bd5d3c5d8_4 (e : Evidence) :
    review check_823bd5d3c5d8_4 e = .missing ↔ gap check_823bd5d3c5d8_4 e :=
  gap_iff check_823bd5d3c5d8_4 e
example : tests check_823bd5d3c5d8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第十三条（节选）　市、县级市、区人民政府应当制定完善家庭经济困难学生生活费补助政策，
制定文件
-/
def check_823bd5d3c5d8_13 : Rule := ⟨.formulate, "市、县级市、区人民政府", "完善家庭经济困难学生生活费补助政策"⟩
theorem rule_823bd5d3c5d8_13 (e : Evidence) :
    review check_823bd5d3c5d8_13 e = .missing ↔ gap check_823bd5d3c5d8_13 e :=
  gap_iff check_823bd5d3c5d8_13 e
example : tests check_823bd5d3c5d8_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市义务教育均衡发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf72c50f51
原文节选
第三十三条（节选）　市财政、教育行政部门应当制定城乡统一且不低于省定标准的学生人均公用经费基本标准，
制定文件
-/
def check_823bd5d3c5d8_33 : Rule := ⟨.formulate, "市财政、教育行政部门", "城乡统一且不低于省定标准的学生人均公用经费基本标准"⟩
theorem rule_823bd5d3c5d8_33 (e : Evidence) :
    review check_823bd5d3c5d8_33 e = .missing ↔ gap check_823bd5d3c5d8_33 e :=
  gap_iff check_823bd5d3c5d8_33 e
example : tests check_823bd5d3c5d8_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第十六条（节选）　市、县级市、区人民政府及其有关部门应当建立健全劳动关系协商协调机制，
建立与健全事项
-/
def check_fdb5285a6d90_16 : Rule := ⟨.both, "市、县级市、区人民政府及其有关部门", "劳动关系协商协调机制"⟩
theorem rule_fdb5285a6d90_16 (e : Evidence) :
    review check_fdb5285a6d90_16 e = .missing ↔ gap check_fdb5285a6d90_16 e :=
  gap_iff check_fdb5285a6d90_16 e
example : tests check_fdb5285a6d90_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第六十五条（节选）　市、县级市、区人民政府应当完善多主体供给、多渠道保障、租购并举的住房制度，
健全或完善事项
-/
def check_fdb5285a6d90_65 : Rule := ⟨.improve, "市、县级市、区人民政府", "多主体供给、多渠道保障、租购并举的住房制度"⟩
theorem rule_fdb5285a6d90_65 (e : Evidence) :
    review check_fdb5285a6d90_65 e = .missing ↔ gap check_fdb5285a6d90_65 e :=
  gap_iff check_fdb5285a6d90_65 e
example : tests check_fdb5285a6d90_65 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第七十四条（节选）　行政机关、司法机关和仲裁机构应当完善调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、协调联动的多元化纠纷解决机制，
健全或完善事项
-/
def check_fdb5285a6d90_74 : Rule := ⟨.improve, "行政机关、司法机关和仲裁机构", "调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、协调联动的多元化纠纷解决机制"⟩
theorem rule_fdb5285a6d90_74 (e : Evidence) :
    review check_fdb5285a6d90_74 e = .missing ↔ gap check_fdb5285a6d90_74 e :=
  gap_iff check_fdb5285a6d90_74 e
example : tests check_fdb5285a6d90_74 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第二十四条（节选）　市、县级市、区人民政府应当建立体育执法机制，
建立或设立事项
-/
def check_5ca36d02107e_24 : Rule := ⟨.establish, "市、县级市、区人民政府", "体育执法机制"⟩
theorem rule_5ca36d02107e_24 (e : Evidence) :
    review check_5ca36d02107e_24 e = .missing ↔ gap check_5ca36d02107e_24 e :=
  gap_iff check_5ca36d02107e_24 e
example : tests check_5ca36d02107e_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第四条（节选）　市、县级市、区人民政府应当将供水事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6c0c2b241c1d_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级市、区人民政府", "供水事业"⟩
theorem rule_6c0c2b241c1d_4 (e : Evidence) :
    review check_6c0c2b241c1d_4 e = .missing ↔ gap check_6c0c2b241c1d_4 e :=
  gap_iff check_6c0c2b241c1d_4 e
example : tests check_6c0c2b241c1d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第六条（节选）　市、县级市、区人民政府及其有关部门应当建立供水应急管理制度，
建立或设立事项
-/
def check_6c0c2b241c1d_6 : Rule := ⟨.establish, "市、县级市、区人民政府及其有关部门", "供水应急管理制度"⟩
theorem rule_6c0c2b241c1d_6 (e : Evidence) :
    review check_6c0c2b241c1d_6 e = .missing ↔ gap check_6c0c2b241c1d_6 e :=
  gap_iff check_6c0c2b241c1d_6 e
example : tests check_6c0c2b241c1d_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第二十二条（节选）　市、县级市供水行政主管部门应当建立健全供水水质监测制度，
建立与健全事项
-/
def check_6c0c2b241c1d_22 : Rule := ⟨.both, "市、县级市供水行政主管部门", "供水水质监测制度"⟩
theorem rule_6c0c2b241c1d_22 (e : Evidence) :
    review check_6c0c2b241c1d_22 e = .missing ↔ gap check_6c0c2b241c1d_22 e :=
  gap_iff check_6c0c2b241c1d_22 e
example : tests check_6c0c2b241c1d_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第三条（节选）　市、县级市、区人民政府应当把促进中小企业转型发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_f3e718aa6b43_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级市、区人民政府", "促进中小企业转型发展"⟩
theorem rule_f3e718aa6b43_3 (e : Evidence) :
    review check_f3e718aa6b43_3 e = .missing ↔ gap check_f3e718aa6b43_3 e :=
  gap_iff check_f3e718aa6b43_3 e
example : tests check_f3e718aa6b43_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第六条（节选）　市、县级市、区人民政府及其有关部门应当建立和完善扶持中小企业创业的政策体系，
建立与健全事项
-/
def check_f3e718aa6b43_6 : Rule := ⟨.both, "市、县级市、区人民政府及其有关部门", "扶持中小企业创业的政策体系"⟩
theorem rule_f3e718aa6b43_6 (e : Evidence) :
    review check_f3e718aa6b43_6 e = .missing ↔ gap check_f3e718aa6b43_6 e :=
  gap_iff check_f3e718aa6b43_6 e
example : tests check_f3e718aa6b43_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第三十一条（节选）　市、县级市、区人民政府应当设立促进中小企业发展的专项资金，
建立或设立事项
-/
def check_f3e718aa6b43_31 : Rule := ⟨.establish, "市、县级市、区人民政府", "促进中小企业发展的专项资金"⟩
theorem rule_f3e718aa6b43_31 (e : Evidence) :
    review check_f3e718aa6b43_31 e = .missing ↔ gap check_f3e718aa6b43_31 e :=
  gap_iff check_f3e718aa6b43_31 e
example : tests check_f3e718aa6b43_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文节选
第十七条（节选）　市、不设区的市、区人民政府应当设立用于扶助、支持行业协会发展的专项资金。
建立或设立事项
-/
def check_67a330f6da48_17 : Rule := ⟨.establish, "市、不设区的市、区人民政府", "用于扶助、支持行业协会发展的专项资金"⟩
theorem rule_67a330f6da48_17 (e : Evidence) :
    review check_67a330f6da48_17 e = .missing ↔ gap check_67a330f6da48_17 e :=
  gap_iff check_67a330f6da48_17 e
example : tests check_67a330f6da48_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第四十二条（节选）　市、县级市、区人民政府应当建立公共交通设施用地优先保障制度，
建立或设立事项
-/
def check_2d1b19d5a5cd_42 : Rule := ⟨.establish, "市、县级市、区人民政府", "公共交通设施用地优先保障制度"⟩
theorem rule_2d1b19d5a5cd_42 (e : Evidence) :
    review check_2d1b19d5a5cd_42 e = .missing ↔ gap check_2d1b19d5a5cd_42 e :=
  gap_iff check_2d1b19d5a5cd_42 e
example : tests check_2d1b19d5a5cd_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
原文节选
第五十四条（节选）　有重型货物装载配载作业的生产企业、运输企业、贸易市场，以及港口、货运站场等货物集散地和建筑工地的经营人、管理人（以下统称货物装载源头单位），应当建立健全车辆装载配载安全管理制度，
建立与健全事项
-/
def check_583625fa1c80_54 : Rule := ⟨.both, "有重型货物装载配载作业的生产企业、运输企业、贸易市场，以及港口、货运站场等货物集散地和建筑工地的经营人、管理人（以下统称货物装载源头单位），", "车辆装载配载安全管理制度"⟩
theorem rule_583625fa1c80_54 (e : Evidence) :
    review check_583625fa1c80_54 e = .missing ↔ gap check_583625fa1c80_54 e :=
  gap_iff check_583625fa1c80_54 e
example : tests check_583625fa1c80_54 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第三十一条（节选）　运输管理机构和出租汽车经营企业应当建立投诉受理制度，
建立或设立事项
-/
def check_75b813b18933_31 : Rule := ⟨.establish, "运输管理机构和出租汽车经营企业", "投诉受理制度"⟩
theorem rule_75b813b18933_31 (e : Evidence) :
    review check_75b813b18933_31 e = .missing ↔ gap check_75b813b18933_31 e :=
  gap_iff check_75b813b18933_31 e
example : tests check_75b813b18933_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第三十八条（节选）　市、县级市、区人民政府应当将经济技术开发区、高新技术产业开发区的建设和发展纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_f20523b276f8_38 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级市、区人民政府", "经济技术开发区、高新技术产业开发区的建设和发展"⟩
theorem rule_f20523b276f8_38 (e : Evidence) :
    review check_f20523b276f8_38 e = .missing ↔ gap check_f20523b276f8_38 e :=
  gap_iff check_f20523b276f8_38 e
example : tests check_f20523b276f8_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第五十二条（节选）　市、县级市、区人民政府应当健全完善生态补偿机制，
健全或完善事项
-/
def check_11cef00b7965_52 : Rule := ⟨.improve, "市、县级市、区人民政府", "完善生态补偿机制"⟩
theorem rule_11cef00b7965_52 (e : Evidence) :
    review check_11cef00b7965_52 e = .missing ↔ gap check_11cef00b7965_52 e :=
  gap_iff check_11cef00b7965_52 e
example : tests check_11cef00b7965_52 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第五十九条（节选）　镇人民政府、街道办事处应当建立基层公共就业服务平台，
建立或设立事项
-/
def check_11cef00b7965_59 : Rule := ⟨.establish, "镇人民政府、街道办事处", "基层公共就业服务平台"⟩
theorem rule_11cef00b7965_59 (e : Evidence) :
    review check_11cef00b7965_59 e = .missing ↔ gap check_11cef00b7965_59 e :=
  gap_iff check_11cef00b7965_59 e
example : tests check_11cef00b7965_59 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第三十七条（节选）　市、县级市城市照明管理机构应当建立本级城市照明智能控制系统。
建立或设立事项
-/
def check_40e31bcb6950_37 : Rule := ⟨.establish, "市、县级市城市照明管理机构", "本级城市照明智能控制系统"⟩
theorem rule_40e31bcb6950_37 (e : Evidence) :
    review check_40e31bcb6950_37 e = .missing ↔ gap check_40e31bcb6950_37 e :=
  gap_iff check_40e31bcb6950_37 e
example : tests check_40e31bcb6950_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第十六条（节选）　城市道路养护、维修作业单位应当建立健全城市道路养护、维修信息档案，
建立与健全事项
-/
def check_c208b48f7dc5_16 : Rule := ⟨.both, "城市道路养护、维修作业单位", "城市道路养护、维修信息档案"⟩
theorem rule_c208b48f7dc5_16 (e : Evidence) :
    review check_c208b48f7dc5_16 e = .missing ↔ gap check_c208b48f7dc5_16 e :=
  gap_iff check_c208b48f7dc5_16 e
example : tests check_c208b48f7dc5_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第七条（节选）　市人民政府有关部门、两河沿岸区人民政府、园区管理机构等应当建立健全滨水公共空间规划、建设、开放、保护和管理的社会公众参与机制，
建立与健全事项
-/
def check_411d801f030f_7 : Rule := ⟨.both, "市人民政府有关部门、两河沿岸区人民政府、园区管理机构等", "滨水公共空间规划、建设、开放、保护和管理的社会公众参与机制"⟩
theorem rule_411d801f030f_7 (e : Evidence) :
    review check_411d801f030f_7 e = .missing ↔ gap check_411d801f030f_7 e :=
  gap_iff check_411d801f030f_7 e
example : tests check_411d801f030f_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第四条（节选）　市、县级市、区人民政府应当将见义勇为人员奖励和保护经费纳入同级财政预算。
纳入或列入事项
-/
def check_58f8394d5e5b_4 : Rule := ⟨.includeIn "同级财政预算", "市、县级市、区人民政府", "见义勇为人员奖励和保护经费"⟩
theorem rule_58f8394d5e5b_4 (e : Evidence) :
    review check_58f8394d5e5b_4 e = .missing ↔ gap check_58f8394d5e5b_4 e :=
  gap_iff check_58f8394d5e5b_4 e
example : tests check_58f8394d5e5b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第四十三条（节选）　市、县级市、区人民政府以及见义勇为基金会应当建立见义勇为人身意外伤害无记名保险和获得见义勇为称号的人员大病医疗保险等制度。
建立或设立事项
-/
def check_58f8394d5e5b_43 : Rule := ⟨.establish, "市、县级市、区人民政府以及见义勇为基金会", "见义勇为人身意外伤害无记名保险和获得见义勇为称号的人员大病医疗保险等制度"⟩
theorem rule_58f8394d5e5b_43 (e : Evidence) :
    review check_58f8394d5e5b_43 e = .missing ↔ gap check_58f8394d5e5b_43 e :=
  gap_iff check_58f8394d5e5b_43 e
example : tests check_58f8394d5e5b_43 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第五十条（节选）　见义勇为基金会应当建立健全基金管理制度，
建立与健全事项
-/
def check_58f8394d5e5b_50 : Rule := ⟨.both, "见义勇为基金会", "基金管理制度"⟩
theorem rule_58f8394d5e5b_50 (e : Evidence) :
    review check_58f8394d5e5b_50 e = .missing ↔ gap check_58f8394d5e5b_50 e :=
  gap_iff check_58f8394d5e5b_50 e
example : tests check_58f8394d5e5b_50 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第五条（节选）　市、县级市、区人民政府应当将安全生产工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_3f1138a69e6d_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级市、区人民政府", "安全生产工作"⟩
theorem rule_3f1138a69e6d_5 (e : Evidence) :
    review check_3f1138a69e6d_5 e = .missing ↔ gap check_3f1138a69e6d_5 e :=
  gap_iff check_3f1138a69e6d_5 e
example : tests check_3f1138a69e6d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第五十六条（节选）　教育、人力资源社会保障等部门应当将安全知识普及纳入国民教育，
纳入或列入事项
-/
def check_3f1138a69e6d_56 : Rule := ⟨.includeIn "国民教育", "教育、人力资源社会保障等部门", "安全知识普及"⟩
theorem rule_3f1138a69e6d_56 (e : Evidence) :
    review check_3f1138a69e6d_56 e = .missing ↔ gap check_3f1138a69e6d_56 e :=
  gap_iff check_3f1138a69e6d_56 e
example : tests check_3f1138a69e6d_56 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第六十五条（节选）　市、县级市、区人民政府应当建立、健全安全生产应急救援体系，
建立与健全事项
-/
def check_3f1138a69e6d_65 : Rule := ⟨.both, "市、县级市、区人民政府", "安全生产应急救援体系"⟩
theorem rule_3f1138a69e6d_65 (e : Evidence) :
    review check_3f1138a69e6d_65 e = .missing ↔ gap check_3f1138a69e6d_65 e :=
  gap_iff check_3f1138a69e6d_65 e
example : tests check_3f1138a69e6d_65 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第十六条（节选）　市、宜兴市人力资源社会保障、工业和信息化、文化旅游等部门应当建立适合宜兴紫砂行业特点、体现宜兴紫砂制作技艺水平的人才评价体系。
建立或设立事项
-/
def check_922c826c40d6_16 : Rule := ⟨.establish, "市、宜兴市人力资源社会保障、工业和信息化、文化旅游等部门", "适合宜兴紫砂行业特点、体现宜兴紫砂制作技艺水平的人才评价体系"⟩
theorem rule_922c826c40d6_16 (e : Evidence) :
    review check_922c826c40d6_16 e = .missing ↔ gap check_922c826c40d6_16 e :=
  gap_iff check_922c826c40d6_16 e
example : tests check_922c826c40d6_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第四条（节选）　市、县级市、区人民政府应当将居家养老服务工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_61d4f2868fa2_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级市、区人民政府", "居家养老服务工作"⟩
theorem rule_61d4f2868fa2_4 (e : Evidence) :
    review check_61d4f2868fa2_4 e = .missing ↔ gap check_61d4f2868fa2_4 e :=
  gap_iff check_61d4f2868fa2_4 e
example : tests check_61d4f2868fa2_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第三十一条（节选）　市、县级市、区人民政府应当建立健全医养康养相结合的工作机制，
建立与健全事项
-/
def check_61d4f2868fa2_31 : Rule := ⟨.both, "市、县级市、区人民政府", "医养康养相结合的工作机制"⟩
theorem rule_61d4f2868fa2_31 (e : Evidence) :
    review check_61d4f2868fa2_31 e = .missing ↔ gap check_61d4f2868fa2_31 e :=
  gap_iff check_61d4f2868fa2_31 e
example : tests check_61d4f2868fa2_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第三十九条（节选）　市、县级市、区人民政府应当将居家养老公共服务所需经费列入本级财政预算。
纳入或列入事项
-/
def check_61d4f2868fa2_39 : Rule := ⟨.includeIn "本级财政预算", "市、县级市、区人民政府", "居家养老公共服务所需经费"⟩
theorem rule_61d4f2868fa2_39 (e : Evidence) :
    review check_61d4f2868fa2_39 e = .missing ↔ gap check_61d4f2868fa2_39 e :=
  gap_iff check_61d4f2868fa2_39 e
example : tests check_61d4f2868fa2_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第四十条（节选）　市、县级市、区人民政府应当建立健全居家养老服务政府补贴制度。
建立与健全事项
-/
def check_61d4f2868fa2_40 : Rule := ⟨.both, "市、县级市、区人民政府", "居家养老服务政府补贴制度"⟩
theorem rule_61d4f2868fa2_40 (e : Evidence) :
    review check_61d4f2868fa2_40 e = .missing ↔ gap check_61d4f2868fa2_40 e :=
  gap_iff check_61d4f2868fa2_40 e
example : tests check_61d4f2868fa2_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第五十二条（节选）　民政、卫生健康、医疗保障、市场监管、司法行政等部门应当建立健全居家养老服务举报投诉机制，
建立与健全事项
-/
def check_61d4f2868fa2_52 : Rule := ⟨.both, "民政、卫生健康、医疗保障、市场监管、司法行政等部门", "居家养老服务举报投诉机制"⟩
theorem rule_61d4f2868fa2_52 (e : Evidence) :
    review check_61d4f2868fa2_52 e = .missing ↔ gap check_61d4f2868fa2_52 e :=
  gap_iff check_61d4f2868fa2_52 e
example : tests check_61d4f2868fa2_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第四条（节选）　镇人民政府、街道办事处应当建立健全城市管理工作推进机制，
建立与健全事项
-/
def check_c19bf90261c5_4 : Rule := ⟨.both, "镇人民政府、街道办事处", "城市管理工作推进机制"⟩
theorem rule_c19bf90261c5_4 (e : Evidence) :
    review check_c19bf90261c5_4 e = .missing ↔ gap check_c19bf90261c5_4 e :=
  gap_iff check_c19bf90261c5_4 e
example : tests check_c19bf90261c5_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第三十二条（节选）　建设、施工、监理等单位应当建立材料进场登记制度，
建立或设立事项
-/
def check_baea46f1855e_32 : Rule := ⟨.establish, "建设、施工、监理等单位", "材料进场登记制度"⟩
theorem rule_baea46f1855e_32 (e : Evidence) :
    review check_baea46f1855e_32 e = .missing ↔ gap check_baea46f1855e_32 e :=
  gap_iff check_baea46f1855e_32 e
example : tests check_baea46f1855e_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第三十四条（节选）　市、县级市、区住房城乡建设部门应当建立房屋安全检查制度，
建立或设立事项
-/
def check_f073d67d341c_34 : Rule := ⟨.establish, "市、县级市、区住房城乡建设部门", "房屋安全检查制度"⟩
theorem rule_f073d67d341c_34 (e : Evidence) :
    review check_f073d67d341c_34 e = .missing ↔ gap check_f073d67d341c_34 e :=
  gap_iff check_f073d67d341c_34 e
example : tests check_f073d67d341c_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第四十四条（节选）　市、县级市、区人民政府及其有关部门应当制定数字人才培养与引进计划，
制定文件
-/
def check_0274cc242b2c_44 : Rule := ⟨.formulate, "市、县级市、区人民政府及其有关部门", "数字人才培养与引进计划"⟩
theorem rule_0274cc242b2c_44 (e : Evidence) :
    review check_0274cc242b2c_44 e = .missing ↔ gap check_0274cc242b2c_44 e :=
  gap_iff check_0274cc242b2c_44 e
example : tests check_0274cc242b2c_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第三条（节选）　文明行为促进工作应当完善党委统一领导、政府组织实施、各方分工负责、社会积极参与的工作机制，
健全或完善事项
-/
def check_f8e4ccbfedfb_3 : Rule := ⟨.improve, "文明行为促进工作", "党委统一领导、政府组织实施、各方分工负责、社会积极参与的工作机制"⟩
theorem rule_f8e4ccbfedfb_3 (e : Evidence) :
    review check_f8e4ccbfedfb_3 e = .missing ↔ gap check_f8e4ccbfedfb_3 e :=
  gap_iff check_f8e4ccbfedfb_3 e
example : tests check_f8e4ccbfedfb_3 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第四条（节选）　市、县级市、区人民政府应当将文明行为促进工作纳入国民经济和社会发展规划以及年度计划，
纳入或列入事项
-/
def check_f8e4ccbfedfb_4 : Rule := ⟨.includeIn "国民经济和社会发展规划以及年度计划", "市、县级市、区人民政府", "文明行为促进工作"⟩
theorem rule_f8e4ccbfedfb_4 (e : Evidence) :
    review check_f8e4ccbfedfb_4 e = .missing ↔ gap check_f8e4ccbfedfb_4 e :=
  gap_iff check_f8e4ccbfedfb_4 e
example : tests check_f8e4ccbfedfb_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第二十五条（节选）　市、县级市、区人民政府应当建立健全综合整治工作机制和查处协调联动机制，
建立与健全事项
-/
def check_f8e4ccbfedfb_25 : Rule := ⟨.both, "市、县级市、区人民政府", "综合整治工作机制和查处协调联动机制"⟩
theorem rule_f8e4ccbfedfb_25 (e : Evidence) :
    review check_f8e4ccbfedfb_25 e = .missing ↔ gap check_f8e4ccbfedfb_25 e :=
  gap_iff check_f8e4ccbfedfb_25 e
example : tests check_f8e4ccbfedfb_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第四十五条（节选）　市、县级市、区人民政府应当建立健全文明行为促进工作目标责任制和考评制度，
建立与健全事项
-/
def check_f8e4ccbfedfb_45 : Rule := ⟨.both, "市、县级市、区人民政府", "文明行为促进工作目标责任制和考评制度"⟩
theorem rule_f8e4ccbfedfb_45 (e : Evidence) :
    review check_f8e4ccbfedfb_45 e = .missing ↔ gap check_f8e4ccbfedfb_45 e :=
  gap_iff check_f8e4ccbfedfb_45 e
example : tests check_f8e4ccbfedfb_45 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第四十二条（节选）　旅游主管部门应当建立旅游经营者诚信档案，
建立或设立事项
-/
def check_f83dc4fde213_42 : Rule := ⟨.establish, "旅游主管部门", "旅游经营者诚信档案"⟩
theorem rule_f83dc4fde213_42 (e : Evidence) :
    review check_f83dc4fde213_42 e = .missing ↔ gap check_f83dc4fde213_42 e :=
  gap_iff check_f83dc4fde213_42 e
example : tests check_f83dc4fde213_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第三十条（节选）　举办旅游节庆活动的，应当制定安全方案和应急预案，
制定文件
-/
def check_59f5b49100cd_30 : Rule := ⟨.formulate, "举办旅游节庆活动的，", "安全方案和应急预案"⟩
theorem rule_59f5b49100cd_30 (e : Evidence) :
    review check_59f5b49100cd_30 e = .missing ↔ gap check_59f5b49100cd_30 e :=
  gap_iff check_59f5b49100cd_30 e
example : tests check_59f5b49100cd_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第三十三条（节选）　旅游、民族宗教、公安、交通运输、市场监管、城市管理等部门，应当完善证据收集规则和互认标准、跨领域违法行为处理规则和案件移送程序，
健全或完善事项
-/
def check_59f5b49100cd_33 : Rule := ⟨.improve, "旅游、民族宗教、公安、交通运输、市场监管、城市管理等部门，", "证据收集规则和互认标准、跨领域违法行为处理规则和案件移送程序"⟩
theorem rule_59f5b49100cd_33 (e : Evidence) :
    review check_59f5b49100cd_33 e = .missing ↔ gap check_59f5b49100cd_33 e :=
  gap_iff check_59f5b49100cd_33 e
example : tests check_59f5b49100cd_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第十七条（节选）　市、县级市、区人民政府应当将残疾人教育纳入教育发展总体规划和教育发展评价考核体系，
纳入或列入事项
-/
def check_cd04728146cd_17 : Rule := ⟨.includeIn "教育发展总体规划和教育发展评价考核体系", "市、县级市、区人民政府", "残疾人教育"⟩
theorem rule_cd04728146cd_17 (e : Evidence) :
    review check_cd04728146cd_17 e = .missing ↔ gap check_cd04728146cd_17 e :=
  gap_iff check_cd04728146cd_17 e
example : tests check_cd04728146cd_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市水土保持规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
原文节选
第六条（节选）　一个生产建设项目应当编制一个水土保持方案。
编制文件
-/
def check_75a4bf7afca4_6 : Rule := ⟨.compile, "一个生产建设项目", "一个水土保持方案"⟩
theorem rule_75a4bf7afca4_6 (e : Evidence) :
    review check_75a4bf7afca4_6 e = .missing ↔ gap check_75a4bf7afca4_6 e :=
  gap_iff check_75a4bf7afca4_6 e
example : tests check_75a4bf7afca4_6 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第四条（节选）　市、县级市、区人民政府应当将水生态环境保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_163d6b0a7b41_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级市、区人民政府", "水生态环境保护工作"⟩
theorem rule_163d6b0a7b41_4 (e : Evidence) :
    review check_163d6b0a7b41_4 e = .missing ↔ gap check_163d6b0a7b41_4 e :=
  gap_iff check_163d6b0a7b41_4 e
example : tests check_163d6b0a7b41_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第五十一条（节选）　市、县级市人民政府应当制定水域禁捕、限捕管理办法，
制定文件
-/
def check_163d6b0a7b41_51 : Rule := ⟨.formulate, "市、县级市人民政府", "水域禁捕、限捕管理办法"⟩
theorem rule_163d6b0a7b41_51 (e : Evidence) :
    review check_163d6b0a7b41_51 e = .missing ↔ gap check_163d6b0a7b41_51 e :=
  gap_iff check_163d6b0a7b41_51 e
example : tests check_163d6b0a7b41_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第十三条（节选）　计划用水户应当建立健全取用水记录和取用水统计分析等节约用水管理制度，
建立与健全事项
-/
def check_27c77244cd8b_13 : Rule := ⟨.both, "计划用水户", "取用水记录和取用水统计分析等节约用水管理制度"⟩
theorem rule_27c77244cd8b_13 (e : Evidence) :
    review check_27c77244cd8b_13 e = .missing ↔ gap check_27c77244cd8b_13 e :=
  gap_iff check_27c77244cd8b_13 e
example : tests check_27c77244cd8b_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第二十七条（节选）　海绵城市设施运行维护主体应当建立健全管理制度，
建立与健全事项
-/
def check_7af869af640b_27 : Rule := ⟨.both, "海绵城市设施运行维护主体", "管理制度"⟩
theorem rule_7af869af640b_27 (e : Evidence) :
    review check_7af869af640b_27 e = .missing ↔ gap check_7af869af640b_27 e :=
  gap_iff check_7af869af640b_27 e
example : tests check_7af869af640b_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第三十七条（节选）　市、县级市、区人民政府应当建立海绵城市建设定期评估制度，
建立或设立事项
-/
def check_7af869af640b_37 : Rule := ⟨.establish, "市、县级市、区人民政府", "海绵城市建设定期评估制度"⟩
theorem rule_7af869af640b_37 (e : Evidence) :
    review check_7af869af640b_37 e = .missing ↔ gap check_7af869af640b_37 e :=
  gap_iff check_7af869af640b_37 e
example : tests check_7af869af640b_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第四十九条（节选）　市、县级市、区人民政府应当完善社会保障资源应急筹措和联勤联动保障机制，
健全或完善事项
-/
def check_93335003cc38_49 : Rule := ⟨.improve, "市、县级市、区人民政府", "社会保障资源应急筹措和联勤联动保障机制"⟩
theorem rule_93335003cc38_49 (e : Evidence) :
    review check_93335003cc38_49 e = .missing ↔ gap check_93335003cc38_49 e :=
  gap_iff check_93335003cc38_49 e
example : tests check_93335003cc38_49 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第四十一条（节选）　市、县级市、区人民政府应当建立和完善湿地保护工作考核制度，
建立与健全事项
-/
def check_11af47361a40_41 : Rule := ⟨.both, "市、县级市、区人民政府", "湿地保护工作考核制度"⟩
theorem rule_11af47361a40_41 (e : Evidence) :
    review check_11af47361a40_41 e = .missing ↔ gap check_11af47361a40_41 e :=
  gap_iff check_11af47361a40_41 e
example : tests check_11af47361a40_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第十条（节选）　市、县级市、区人民政府应当建立健全燃气应急储备制度，
建立与健全事项
-/
def check_4034f05c8b82_10 : Rule := ⟨.both, "市、县级市、区人民政府", "燃气应急储备制度"⟩
theorem rule_4034f05c8b82_10 (e : Evidence) :
    review check_4034f05c8b82_10 e = .missing ↔ gap check_4034f05c8b82_10 e :=
  gap_iff check_4034f05c8b82_10 e
example : tests check_4034f05c8b82_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第五十四条（节选）　镇人民政府（街道办事处）、开发区（园区）管理机构应当建立燃气安全协管员制度，
建立或设立事项
-/
def check_4034f05c8b82_54 : Rule := ⟨.establish, "镇人民政府（街道办事处）、开发区（园区）管理机构", "燃气安全协管员制度"⟩
theorem rule_4034f05c8b82_54 (e : Evidence) :
    review check_4034f05c8b82_54 e = .missing ↔ gap check_4034f05c8b82_54 e :=
  gap_iff check_4034f05c8b82_54 e
example : tests check_4034f05c8b82_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第四十条（节选）　市、县级市物业管理行政主管部门应当建立物业服务企业考核体系和信用评价体系，
建立或设立事项
-/
def check_0ff0fc08b1af_40 : Rule := ⟨.establish, "市、县级市物业管理行政主管部门", "物业服务企业考核体系和信用评价体系"⟩
theorem rule_0ff0fc08b1af_40 (e : Evidence) :
    review check_0ff0fc08b1af_40 e = .missing ↔ gap check_0ff0fc08b1af_40 e :=
  gap_iff check_0ff0fc08b1af_40 e
example : tests check_0ff0fc08b1af_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc5fc5d783a3d
原文节选
第六十三条（节选）　县级市、区人民政府以及街道办事处（镇人民政府）应当建立拆迁安置房小区管理服务经费的保障机制。
建立或设立事项
-/
def check_0ff0fc08b1af_63 : Rule := ⟨.establish, "县级市、区人民政府以及街道办事处（镇人民政府）", "拆迁安置房小区管理服务经费的保障机制"⟩
theorem rule_0ff0fc08b1af_63 (e : Evidence) :
    review check_0ff0fc08b1af_63 e = .missing ↔ gap check_0ff0fc08b1af_63 e :=
  gap_iff check_0ff0fc08b1af_63 e
example : tests check_0ff0fc08b1af_63 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a4bcacf3fbd
原文节选
第三十七条（节选）　国家机关、企业事业单位、社会团体、村（居）民委员会应当建立健全献血激励机制，
建立与健全事项
-/
def check_9dd445fd9ce9_37 : Rule := ⟨.both, "国家机关、企业事业单位、社会团体、村（居）民委员会", "献血激励机制"⟩
theorem rule_9dd445fd9ce9_37 (e : Evidence) :
    review check_9dd445fd9ce9_37 e = .missing ↔ gap check_9dd445fd9ce9_37 e :=
  gap_iff check_9dd445fd9ce9_37 e
example : tests check_9dd445fd9ce9_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市生态补偿条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a68cda3cd0784
原文节选
第二十一条（节选）　市、县级市、区人民政府应当建立生态补偿工作考核评价体系，
建立或设立事项
-/
def check_1699a8a9a1bc_21 : Rule := ⟨.establish, "市、县级市、区人民政府", "生态补偿工作考核评价体系"⟩
theorem rule_1699a8a9a1bc_21 (e : Evidence) :
    review check_1699a8a9a1bc_21 e = .missing ↔ gap check_1699a8a9a1bc_21 e :=
  gap_iff check_1699a8a9a1bc_21 e
example : tests check_1699a8a9a1bc_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第四条（节选）　市、县级市、区人民政府应当将生活垃圾分类管理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9e42d22ba14c_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级市、区人民政府", "生活垃圾分类管理工作"⟩
theorem rule_9e42d22ba14c_4 (e : Evidence) :
    review check_9e42d22ba14c_4 e = .missing ↔ gap check_9e42d22ba14c_4 e :=
  gap_iff check_9e42d22ba14c_4 e
example : tests check_9e42d22ba14c_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第十一条（节选）　市、县级市人民政府应当将生活垃圾分类专项规划确定的可回收物分拣中心、有害垃圾分拣场所等转运设施、场所和生活垃圾处理设施、场所纳入控制性详细规划。
纳入或列入事项
-/
def check_9e42d22ba14c_11 : Rule := ⟨.includeIn "控制性详细规划", "市、县级市人民政府", "生活垃圾分类专项规划确定的可回收物分拣中心、有害垃圾分拣场所等转运设施、场所和生活垃圾处理设施、场所"⟩
theorem rule_9e42d22ba14c_11 (e : Evidence) :
    review check_9e42d22ba14c_11 e = .missing ↔ gap check_9e42d22ba14c_11 e :=
  gap_iff check_9e42d22ba14c_11 e
example : tests check_9e42d22ba14c_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第四十六条（节选）　机关、企事业单位和社会团体，应当将生活垃圾分类纳入本单位职工日常教育管理内容。
纳入或列入事项
-/
def check_9e42d22ba14c_46 : Rule := ⟨.includeIn "本单位职工日常教育管理内容", "机关、企事业单位和社会团体，", "生活垃圾分类"⟩
theorem rule_9e42d22ba14c_46 (e : Evidence) :
    review check_9e42d22ba14c_46 e = .missing ↔ gap check_9e42d22ba14c_46 e :=
  gap_iff check_9e42d22ba14c_46 e
example : tests check_9e42d22ba14c_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第三十九条（节选）　市、县级市、区人民政府应当建立电梯应急救援体系，
建立或设立事项
-/
def check_899c1a097606_39 : Rule := ⟨.establish, "市、县级市、区人民政府", "电梯应急救援体系"⟩
theorem rule_899c1a097606_39 (e : Evidence) :
    review check_899c1a097606_39 e = .missing ↔ gap check_899c1a097606_39 e :=
  gap_iff check_899c1a097606_39 e
example : tests check_899c1a097606_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第四十一条（节选）　电梯使用单位、维护保养单位应当制定电梯事故应急专项预案，
制定文件
-/
def check_899c1a097606_41 : Rule := ⟨.formulate, "电梯使用单位、维护保养单位", "电梯事故应急专项预案"⟩
theorem rule_899c1a097606_41 (e : Evidence) :
    review check_899c1a097606_41 e = .missing ↔ gap check_899c1a097606_41 e :=
  gap_iff check_899c1a097606_41 e
example : tests check_899c1a097606_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第十九条（节选）　市、县级市、区人民政府应当将知识产权人才纳入人才计划体系，
纳入或列入事项
-/
def check_dbbea5e914b4_19 : Rule := ⟨.includeIn "人才计划体系", "市、县级市、区人民政府", "知识产权人才"⟩
theorem rule_dbbea5e914b4_19 (e : Evidence) :
    review check_dbbea5e914b4_19 e = .missing ↔ gap check_dbbea5e914b4_19 e :=
  gap_iff check_dbbea5e914b4_19 e
example : tests check_dbbea5e914b4_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第四条（节选）　市、县级市、区人民政府应当将社会治理工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_db966d46a0bc_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级市、区人民政府", "社会治理工作"⟩
theorem rule_db966d46a0bc_4 (e : Evidence) :
    review check_db966d46a0bc_4 e = .missing ↔ gap check_db966d46a0bc_4 e :=
  gap_iff check_db966d46a0bc_4 e
example : tests check_db966d46a0bc_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第三十二条（节选）　市、县级市、区人民政府应当建立和完善流动人口权益保障机制、社会保障体系和公共服务网络，
建立与健全事项
-/
def check_db966d46a0bc_32 : Rule := ⟨.both, "市、县级市、区人民政府", "流动人口权益保障机制、社会保障体系和公共服务网络"⟩
theorem rule_db966d46a0bc_32 (e : Evidence) :
    review check_db966d46a0bc_32 e = .missing ↔ gap check_db966d46a0bc_32 e :=
  gap_iff check_db966d46a0bc_32 e
example : tests check_db966d46a0bc_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第二十八条（节选）　市、县级市、区人民政府应当将社区戒毒康复工作纳入社会治安综合治理和平安建设考核内容，
纳入或列入事项
-/
def check_53e35a4c877b_28 : Rule := ⟨.includeIn "社会治安综合治理和平安建设考核内容", "市、县级市、区人民政府", "社区戒毒康复工作"⟩
theorem rule_53e35a4c877b_28 (e : Evidence) :
    review check_53e35a4c877b_28 e = .missing ↔ gap check_53e35a4c877b_28 e :=
  gap_iff check_53e35a4c877b_28 e
example : tests check_53e35a4c877b_28 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第十三条（节选）　市、县级市、区人民政府应当完善技术攻关项目的形成和组织实施机制，
健全或完善事项
-/
def check_89eadd110cc4_13 : Rule := ⟨.improve, "市、县级市、区人民政府", "技术攻关项目的形成和组织实施机制"⟩
theorem rule_89eadd110cc4_13 (e : Evidence) :
    review check_89eadd110cc4_13 e = .missing ↔ gap check_89eadd110cc4_13 e :=
  gap_iff check_89eadd110cc4_13 e
example : tests check_89eadd110cc4_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第十六条（节选）　市、县级市、区人民政府应当完善首台（套）重大技术装备制度，
健全或完善事项
-/
def check_89eadd110cc4_16 : Rule := ⟨.improve, "市、县级市、区人民政府", "首台（套）重大技术装备制度"⟩
theorem rule_89eadd110cc4_16 (e : Evidence) :
    review check_89eadd110cc4_16 e = .missing ↔ gap check_89eadd110cc4_16 e :=
  gap_iff check_89eadd110cc4_16 e
example : tests check_89eadd110cc4_16 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第三十八条（节选）　市、县级市、区人民政府应当完善一站式人才服务平台，
健全或完善事项
-/
def check_89eadd110cc4_38 : Rule := ⟨.improve, "市、县级市、区人民政府", "一站式人才服务平台"⟩
theorem rule_89eadd110cc4_38 (e : Evidence) :
    review check_89eadd110cc4_38 e = .missing ↔ gap check_89eadd110cc4_38 e :=
  gap_iff check_89eadd110cc4_38 e
example : tests check_89eadd110cc4_38 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第五十五条（节选）　市、县级市、区人民政府应当建立知识产权分析评议制度，
建立或设立事项
-/
def check_89eadd110cc4_55 : Rule := ⟨.establish, "市、县级市、区人民政府", "知识产权分析评议制度"⟩
theorem rule_89eadd110cc4_55 (e : Evidence) :
    review check_89eadd110cc4_55 e = .missing ↔ gap check_89eadd110cc4_55 e :=
  gap_iff check_89eadd110cc4_55 e
example : tests check_89eadd110cc4_55 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第六十七条（节选）　市、县级市、区人民政府应当建立科普工作协调制度，
建立或设立事项
-/
def check_89eadd110cc4_67 : Rule := ⟨.establish, "市、县级市、区人民政府", "科普工作协调制度"⟩
theorem rule_89eadd110cc4_67 (e : Evidence) :
    review check_89eadd110cc4_67 e = .missing ↔ gap check_89eadd110cc4_67 e :=
  gap_iff check_89eadd110cc4_67 e
example : tests check_89eadd110cc4_67 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第七十条（节选）　市、县级市、区人民政府应当建立和完善科技创新促进工作考核制度，
建立与健全事项
-/
def check_89eadd110cc4_70 : Rule := ⟨.both, "市、县级市、区人民政府", "科技创新促进工作考核制度"⟩
theorem rule_89eadd110cc4_70 (e : Evidence) :
    review check_89eadd110cc4_70 e = .missing ↔ gap check_89eadd110cc4_70 e :=
  gap_iff check_89eadd110cc4_70 e
example : tests check_89eadd110cc4_70 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第四条（节选）　镇人民政府、街道办事处应当将心理健康服务纳入城乡社区服务内容，
纳入或列入事项
-/
def check_e19c0cc1029a_4 : Rule := ⟨.includeIn "城乡社区服务内容", "镇人民政府、街道办事处", "心理健康服务"⟩
theorem rule_e19c0cc1029a_4 (e : Evidence) :
    review check_e19c0cc1029a_4 e = .missing ↔ gap check_e19c0cc1029a_4 e :=
  gap_iff check_e19c0cc1029a_4 e
example : tests check_e19c0cc1029a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第七条（节选）　市、县级市、区人民政府应当完善心理健康教育、心理咨询、心理治疗、精神科治疗等有效衔接的心理健康促进与服务机制，
健全或完善事项
-/
def check_e19c0cc1029a_7 : Rule := ⟨.improve, "市、县级市、区人民政府", "心理健康教育、心理咨询、心理治疗、精神科治疗等有效衔接的心理健康促进与服务机制"⟩
theorem rule_e19c0cc1029a_7 (e : Evidence) :
    review check_e19c0cc1029a_7 e = .missing ↔ gap check_e19c0cc1029a_7 e :=
  gap_iff check_e19c0cc1029a_7 e
example : tests check_e19c0cc1029a_7 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《无锡市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601954124aafd6596
原文节选
第三十五条（节选）　市、县级市、区人民政府应当将精神卫生事业发展经费列入本级财政预算，
纳入或列入事项
-/
def check_e19c0cc1029a_35 : Rule := ⟨.includeIn "本级财政预算", "市、县级市、区人民政府", "精神卫生事业发展经费"⟩
theorem rule_e19c0cc1029a_35 (e : Evidence) :
    review check_e19c0cc1029a_35 e = .missing ↔ gap check_e19c0cc1029a_35 e :=
  gap_iff check_e19c0cc1029a_35 e
example : tests check_e19c0cc1029a_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第二十六条（节选）　教育、人力资源社会保障部门应当将职业教育教师的培养培训纳入教师队伍建设规划，
纳入或列入事项
-/
def check_1b9d89d6a25f_26 : Rule := ⟨.includeIn "教师队伍建设规划", "教育、人力资源社会保障部门", "职业教育教师的培养培训"⟩
theorem rule_1b9d89d6a25f_26 (e : Evidence) :
    review check_1b9d89d6a25f_26 e = .missing ↔ gap check_1b9d89d6a25f_26 e :=
  gap_iff check_1b9d89d6a25f_26 e
example : tests check_1b9d89d6a25f_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第三十二条（节选）　教育、人力资源社会保障等部门应当建立健全职业学校毕业生就业创业促进机制和服务体系。
建立与健全事项
-/
def check_1b9d89d6a25f_32 : Rule := ⟨.both, "教育、人力资源社会保障等部门", "职业学校毕业生就业创业促进机制和服务体系"⟩
theorem rule_1b9d89d6a25f_32 (e : Evidence) :
    review check_1b9d89d6a25f_32 e = .missing ↔ gap check_1b9d89d6a25f_32 e :=
  gap_iff check_1b9d89d6a25f_32 e
example : tests check_1b9d89d6a25f_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第四十条（节选）　市教育、人力资源社会保障、数据等部门应当建立全市统一的产教融合信息服务平台，
建立或设立事项
-/
def check_1b9d89d6a25f_40 : Rule := ⟨.establish, "市教育、人力资源社会保障、数据等部门", "全市统一的产教融合信息服务平台"⟩
theorem rule_1b9d89d6a25f_40 (e : Evidence) :
    review check_1b9d89d6a25f_40 e = .missing ↔ gap check_1b9d89d6a25f_40 e :=
  gap_iff check_1b9d89d6a25f_40 e
example : tests check_1b9d89d6a25f_40 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第四十六条（节选）　教育、人力资源社会保障部门应当建立完善符合职业教育办学特点和人才培养规律的质量评价体系，
建立与健全事项
-/
def check_1b9d89d6a25f_46 : Rule := ⟨.both, "教育、人力资源社会保障部门", "符合职业教育办学特点和人才培养规律的质量评价体系"⟩
theorem rule_1b9d89d6a25f_46 (e : Evidence) :
    review check_1b9d89d6a25f_46 e = .missing ↔ gap check_1b9d89d6a25f_46 e :=
  gap_iff check_1b9d89d6a25f_46 e
example : tests check_1b9d89d6a25f_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第三十五条（节选）　车联网领域相关主体应当建立车联网设施设备安全管理制度，
建立或设立事项
-/
def check_1449a441bb63_35 : Rule := ⟨.establish, "车联网领域相关主体", "车联网设施设备安全管理制度"⟩
theorem rule_1449a441bb63_35 (e : Evidence) :
    review check_1449a441bb63_35 e = .missing ↔ gap check_1449a441bb63_35 e :=
  gap_iff check_1449a441bb63_35 e
example : tests check_1449a441bb63_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市锡剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a521e15381ce0
原文节选
第十六条（节选）　市、县级市、区人民政府应当将锡剧惠民演出纳入基本公共文化服务目录，
纳入或列入事项
-/
def check_dfae19bd5462_16 : Rule := ⟨.includeIn "基本公共文化服务目录", "市、县级市、区人民政府", "锡剧惠民演出"⟩
theorem rule_dfae19bd5462_16 (e : Evidence) :
    review check_dfae19bd5462_16 e = .missing ↔ gap check_dfae19bd5462_16 e :=
  gap_iff check_dfae19bd5462_16 e
example : tests check_dfae19bd5462_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第七条（节选）　国家机关和国有公司、企业、事业单位、人民团体应当将预防职务犯罪工作列入本单位社会主义精神文明建设和普及法律知识教育的目标管理，
纳入或列入事项
-/
def check_5aa3f0165e47_7 : Rule := ⟨.includeIn "本单位社会主义精神文明建设和普及法律知识教育的目标管理", "国家机关和国有公司、企业、事业单位、人民团体", "预防职务犯罪工作"⟩
theorem rule_5aa3f0165e47_7 (e : Evidence) :
    review check_5aa3f0165e47_7 e = .missing ↔ gap check_5aa3f0165e47_7 e :=
  gap_iff check_5aa3f0165e47_7 e
example : tests check_5aa3f0165e47_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第八条（节选）　司法机关、监察、审计、人事、财政、新闻、文化、出版等有关部门应当建立预防职务犯罪的联席会议制度，
建立或设立事项
-/
def check_5aa3f0165e47_8 : Rule := ⟨.establish, "司法机关、监察、审计、人事、财政、新闻、文化、出版等有关部门", "预防职务犯罪的联席会议制度"⟩
theorem rule_5aa3f0165e47_8 (e : Evidence) :
    review check_5aa3f0165e47_8 e = .missing ↔ gap check_5aa3f0165e47_8 e :=
  gap_iff check_5aa3f0165e47_8 e
example : tests check_5aa3f0165e47_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《无锡市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c68ce80758
原文节选
第十八条（节选）　国家机关和国有公司、企业、事业单位、人民团体应当将预防职务犯罪教育纳入培训计划，
纳入或列入事项
-/
def check_5aa3f0165e47_18 : Rule := ⟨.includeIn "培训计划", "国家机关和国有公司、企业、事业单位、人民团体", "预防职务犯罪教育"⟩
theorem rule_5aa3f0165e47_18 (e : Evidence) :
    review check_5aa3f0165e47_18 e = .missing ↔ gap check_5aa3f0165e47_18 e :=
  gap_iff check_5aa3f0165e47_18 e
example : tests check_5aa3f0165e47_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
