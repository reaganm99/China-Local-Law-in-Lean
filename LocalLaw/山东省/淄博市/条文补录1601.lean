import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《淄博市专利管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854c8c5143a
原文节选
第五条（节选）　市、区县人民政府应当将专利工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_c70014a067ec_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "专利工作"⟩
theorem rule_c70014a067ec_5 (e : Evidence) :
    review check_c70014a067ec_5 e = .missing ↔ gap check_c70014a067ec_5 e :=
  gap_iff check_c70014a067ec_5 e
example : tests check_c70014a067ec_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第五条（节选）　市、区县、镇人民政府应当将企业民主管理工作纳入国民经济社会发展规划。
纳入或列入事项
-/
def check_450c1c9ee4cc_5 : Rule := ⟨.includeIn "国民经济社会发展规划", "市、区县、镇人民政府", "企业民主管理工作"⟩
theorem rule_450c1c9ee4cc_5 (e : Evidence) :
    review check_450c1c9ee4cc_5 e = .missing ↔ gap check_450c1c9ee4cc_5 e :=
  gap_iff check_450c1c9ee4cc_5 e
example : tests check_450c1c9ee4cc_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第十条（节选）　职工人数在一百人以上的企业应当建立职工代表大会制度；
建立或设立事项
-/
def check_450c1c9ee4cc_10 : Rule := ⟨.establish, "职工人数在一百人以上的企业", "职工代表大会制度"⟩
theorem rule_450c1c9ee4cc_10 (e : Evidence) :
    review check_450c1c9ee4cc_10 e = .missing ↔ gap check_450c1c9ee4cc_10 e :=
  gap_iff check_450c1c9ee4cc_10 e
example : tests check_450c1c9ee4cc_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第六条（节选）　市、区县人民政府应当制定具体的优惠政策和措施，
制定文件
-/
def check_a29dac7b1305_6 : Rule := ⟨.formulate, "市、区县人民政府", "具体的优惠政策和措施"⟩
theorem rule_a29dac7b1305_6 (e : Evidence) :
    review check_a29dac7b1305_6 e = .missing ↔ gap check_a29dac7b1305_6 e :=
  gap_iff check_a29dac7b1305_6 e
example : tests check_a29dac7b1305_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第七条（节选）　市、区县人民政府应当将信息化发展纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_a29dac7b1305_7 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "信息化发展"⟩
theorem rule_a29dac7b1305_7 (e : Evidence) :
    review check_a29dac7b1305_7 e = .missing ↔ gap check_a29dac7b1305_7 e :=
  gap_iff check_a29dac7b1305_7 e
example : tests check_a29dac7b1305_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第四条（节选）　市、区县人民政府应当将全域公园城市建设管理纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_4e77e667146b_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "全域公园城市建设管理"⟩
theorem rule_4e77e667146b_4 (e : Evidence) :
    review check_4e77e667146b_4 e = .missing ↔ gap check_4e77e667146b_4 e :=
  gap_iff check_4e77e667146b_4 e
example : tests check_4e77e667146b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第四十九条（节选）　市、区县人民政府应当建立全域公园城市建设管理目标责任体系，
建立或设立事项
-/
def check_4e77e667146b_49 : Rule := ⟨.establish, "市、区县人民政府", "全域公园城市建设管理目标责任体系"⟩
theorem rule_4e77e667146b_49 (e : Evidence) :
    review check_4e77e667146b_49 e = .missing ↔ gap check_4e77e667146b_49 e :=
  gap_iff check_4e77e667146b_49 e
example : tests check_4e77e667146b_49 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第五十条（节选）　市、区县人民政府应当制定全域公园城市评估办法，
制定文件
-/
def check_4e77e667146b_50 : Rule := ⟨.formulate, "市、区县人民政府", "全域公园城市评估办法"⟩
theorem rule_4e77e667146b_50 (e : Evidence) :
    review check_4e77e667146b_50 e = .missing ↔ gap check_4e77e667146b_50 e :=
  gap_iff check_4e77e667146b_50 e
example : tests check_4e77e667146b_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第十条（节选）　依法登记的犬类保护协会、动物保护组织等社会团体和组织应当制定行业规范，
制定文件
-/
def check_6b7c0005acd7_10 : Rule := ⟨.formulate, "依法登记的犬类保护协会、动物保护组织等社会团体和组织", "行业规范"⟩
theorem rule_6b7c0005acd7_10 (e : Evidence) :
    review check_6b7c0005acd7_10 e = .missing ↔ gap check_6b7c0005acd7_10 e :=
  gap_iff check_6b7c0005acd7_10 e
example : tests check_6b7c0005acd7_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d120f1536727
原文节选
第三十八条（节选）　犬只收容留检场所应当建立犬只领养制度，
建立或设立事项
-/
def check_6b7c0005acd7_38 : Rule := ⟨.establish, "犬只收容留检场所", "犬只领养制度"⟩
theorem rule_6b7c0005acd7_38 (e : Evidence) :
    review check_6b7c0005acd7_38 e = .missing ↔ gap check_6b7c0005acd7_38 e :=
  gap_iff check_6b7c0005acd7_38 e
example : tests check_6b7c0005acd7_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第四十一条（节选）　地下综合管廊运营单位应当建立安全管理制度和应急处置工作机制，
建立或设立事项
-/
def check_c7fd25d443ef_41 : Rule := ⟨.establish, "地下综合管廊运营单位", "安全管理制度和应急处置工作机制"⟩
theorem rule_c7fd25d443ef_41 (e : Evidence) :
    review check_c7fd25d443ef_41 e = .missing ↔ gap check_c7fd25d443ef_41 e :=
  gap_iff check_c7fd25d443ef_41 e
example : tests check_c7fd25d443ef_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第四条（节选）　市、区（县）人民政府应当将基本农田保护工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_ec16154cc421_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区（县）人民政府", "基本农田保护工作"⟩
theorem rule_ec16154cc421_4 (e : Evidence) :
    review check_ec16154cc421_4 e = .missing ↔ gap check_ec16154cc421_4 e :=
  gap_iff check_ec16154cc421_4 e
example : tests check_ec16154cc421_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市太河水库饮用水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236da73a59c2
原文节选
第五条（节选）　市和博山区、淄川区人民政府应当将水源地保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_9e3a5f471a41_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市和博山区、淄川区人民政府", "水源地保护"⟩
theorem rule_9e3a5f471a41_5 (e : Evidence) :
    review check_9e3a5f471a41_5 e = .missing ↔ gap check_9e3a5f471a41_5 e :=
  gap_iff check_9e3a5f471a41_5 e
example : tests check_9e3a5f471a41_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第四条（节选）　市、区县人民政府应当将养老服务纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_027ede070cb1_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区县人民政府", "养老服务"⟩
theorem rule_027ede070cb1_4 (e : Evidence) :
    review check_027ede070cb1_4 e = .missing ↔ gap check_027ede070cb1_4 e :=
  gap_iff check_027ede070cb1_4 e
example : tests check_027ede070cb1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第三十条（节选）　市、区县人民政府应当将老年教育纳入终身教育体系，
纳入或列入事项
-/
def check_027ede070cb1_30 : Rule := ⟨.includeIn "终身教育体系", "市、区县人民政府", "老年教育"⟩
theorem rule_027ede070cb1_30 (e : Evidence) :
    review check_027ede070cb1_30 e = .missing ↔ gap check_027ede070cb1_30 e :=
  gap_iff check_027ede070cb1_30 e
example : tests check_027ede070cb1_30 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第三十九条（节选）　市、区县人民政府应当建立健全养老服务综合监督管理机制，
建立与健全事项
-/
def check_027ede070cb1_39 : Rule := ⟨.both, "市、区县人民政府", "养老服务综合监督管理机制"⟩
theorem rule_027ede070cb1_39 (e : Evidence) :
    review check_027ede070cb1_39 e = .missing ↔ gap check_027ede070cb1_39 e :=
  gap_iff check_027ede070cb1_39 e
example : tests check_027ede070cb1_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第四条（节选）　市、区县人民政府应当将市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_a8d377d02356_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区县人民政府", "市容和环境卫生事业"⟩
theorem rule_a8d377d02356_4 (e : Evidence) :
    review check_a8d377d02356_4 e = .missing ↔ gap check_a8d377d02356_4 e :=
  gap_iff check_a8d377d02356_4 e
example : tests check_a8d377d02356_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第五条（节选）　市、区县人民政府应当将市容和环境卫生事业所需经费列入年度财政预算。
纳入或列入事项
-/
def check_a8d377d02356_5 : Rule := ⟨.includeIn "年度财政预算", "市、区县人民政府", "市容和环境卫生事业所需经费"⟩
theorem rule_a8d377d02356_5 (e : Evidence) :
    review check_a8d377d02356_5 e = .missing ↔ gap check_a8d377d02356_5 e :=
  gap_iff check_a8d377d02356_5 e
example : tests check_a8d377d02356_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市市政基础设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c51047c784124
原文节选
第三十四条（节选）　市政基础设施养护、维修单位应当编制养护、维修计划，
编制文件
-/
def check_a706f4520460_34 : Rule := ⟨.compile, "市政基础设施养护、维修单位", "养护、维修计划"⟩
theorem rule_a706f4520460_34 (e : Evidence) :
    review check_a706f4520460_34 e = .missing ↔ gap check_a706f4520460_34 e :=
  gap_iff check_a706f4520460_34 e
example : tests check_a706f4520460_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第二十三条（节选）　房地产开发项目应当建立资本金制度，
建立或设立事项
-/
def check_a18af50f8859_23 : Rule := ⟨.establish, "房地产开发项目", "资本金制度"⟩
theorem rule_a18af50f8859_23 (e : Evidence) :
    review check_a18af50f8859_23 e = .missing ↔ gap check_a18af50f8859_23 e :=
  gap_iff check_a18af50f8859_23 e
example : tests check_a18af50f8859_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市散装水泥管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758c0b6bc958a4
原文节选
第五条（节选）　市、区县人民政府应当把发展散装水泥纳入国民经济与社会发展规划。
纳入或列入事项
-/
def check_a452a06586d9_5 : Rule := ⟨.includeIn "国民经济与社会发展规划", "市、区县人民政府", "发展散装水泥"⟩
theorem rule_a452a06586d9_5 (e : Evidence) :
    review check_a452a06586d9_5 e = .missing ↔ gap check_a452a06586d9_5 e :=
  gap_iff check_a452a06586d9_5 e
example : tests check_a452a06586d9_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第五条（节选）　市、区县人民政府应当将文物保护事业纳入国民经济和社会发展规划以及国土空间规划，
纳入或列入事项
-/
def check_da961abc1585_5 : Rule := ⟨.includeIn "国民经济和社会发展规划以及国土空间规划", "市、区县人民政府", "文物保护事业"⟩
theorem rule_da961abc1585_5 (e : Evidence) :
    review check_da961abc1585_5 e = .missing ↔ gap check_da961abc1585_5 e :=
  gap_iff check_da961abc1585_5 e
example : tests check_da961abc1585_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第三十九条（节选）　单位燃气用户应当建立安全管理制度，
建立或设立事项
-/
def check_01e3bef050d1_39 : Rule := ⟨.establish, "单位燃气用户", "安全管理制度"⟩
theorem rule_01e3bef050d1_39 (e : Evidence) :
    review check_01e3bef050d1_39 e = .missing ↔ gap check_01e3bef050d1_39 e :=
  gap_iff check_01e3bef050d1_39 e
example : tests check_01e3bef050d1_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第五十二条（节选）　对配套设施不齐全、环境较差的城镇老旧小区，市、区县人民政府应当制定改造规划和年度实施计划，
制定文件
-/
def check_a19fcb1ab656_52 : Rule := ⟨.formulate, "对配套设施不齐全、环境较差的城镇老旧小区，市、区县人民政府", "改造规划和年度实施计划"⟩
theorem rule_a19fcb1ab656_52 (e : Evidence) :
    review check_a19fcb1ab656_52 e = .missing ↔ gap check_a19fcb1ab656_52 e :=
  gap_iff check_a19fcb1ab656_52 e
example : tests check_a19fcb1ab656_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第十九条（节选）　集中式供水单位和二次供水单位、现制现售饮用水经营者以及涉水产品生产企业，应当建立岗前培训制度，
建立或设立事项
-/
def check_7b057df54041_19 : Rule := ⟨.establish, "集中式供水单位和二次供水单位、现制现售饮用水经营者以及涉水产品生产企业，", "岗前培训制度"⟩
theorem rule_7b057df54041_19 (e : Evidence) :
    review check_7b057df54041_19 e = .missing ↔ gap check_7b057df54041_19 e :=
  gap_iff check_7b057df54041_19 e
example : tests check_7b057df54041_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第十二条（节选）　电梯安装、改造、修理单位应当编制施工方案，
编制文件
-/
def check_67190466cbb5_12 : Rule := ⟨.compile, "电梯安装、改造、修理单位", "施工方案"⟩
theorem rule_67190466cbb5_12 (e : Evidence) :
    review check_67190466cbb5_12 e = .missing ↔ gap check_67190466cbb5_12 e :=
  gap_iff check_67190466cbb5_12 e
example : tests check_67190466cbb5_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第十四条（节选）　电梯改造、修理、维护保养和使用管理单位，应当建立电梯零部件和安全保护装置质量追溯制度，
建立或设立事项
-/
def check_67190466cbb5_14 : Rule := ⟨.establish, "电梯改造、修理、维护保养和使用管理单位，", "电梯零部件和安全保护装置质量追溯制度"⟩
theorem rule_67190466cbb5_14 (e : Evidence) :
    review check_67190466cbb5_14 e = .missing ↔ gap check_67190466cbb5_14 e :=
  gap_iff check_67190466cbb5_14 e
example : tests check_67190466cbb5_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第四十二条（节选）　公众聚集场所、住宅电梯的使用管理单位应当制定电梯专项应急预案，
制定文件
-/
def check_67190466cbb5_42 : Rule := ⟨.formulate, "公众聚集场所、住宅电梯的使用管理单位", "电梯专项应急预案"⟩
theorem rule_67190466cbb5_42 (e : Evidence) :
    review check_67190466cbb5_42 e = .missing ↔ gap check_67190466cbb5_42 e :=
  gap_iff check_67190466cbb5_42 e
example : tests check_67190466cbb5_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
原文节选
第四十五条（节选）　市、区县人民政府应当建立电梯使用管理单位、维护保养单位和应急救援机构联动配合的电梯安全应急救援机制。
建立或设立事项
-/
def check_67190466cbb5_45 : Rule := ⟨.establish, "市、区县人民政府", "电梯使用管理单位、维护保养单位和应急救援机构联动配合的电梯安全应急救援机制"⟩
theorem rule_67190466cbb5_45 (e : Evidence) :
    review check_67190466cbb5_45 e = .missing ↔ gap check_67190466cbb5_45 e :=
  gap_iff check_67190466cbb5_45 e
example : tests check_67190466cbb5_45 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be94fe0580e
原文节选
第三十四条（节选）　钢铁、有色金属、建材、化工等行业重点用能单位应当建立适合自身行业特点的能源管理信息系统。
建立或设立事项
-/
def check_95c5e029e881_34 : Rule := ⟨.establish, "钢铁、有色金属、建材、化工等行业重点用能单位", "适合自身行业特点的能源管理信息系统"⟩
theorem rule_95c5e029e881_34 (e : Evidence) :
    review check_95c5e029e881_34 e = .missing ↔ gap check_95c5e029e881_34 e :=
  gap_iff check_95c5e029e881_34 e
example : tests check_95c5e029e881_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第五条（节选）　市、区县人民政府应当将院前医疗急救纳入本级医疗卫生事业发展规划，
纳入或列入事项
-/
def check_a3808cc90842_5 : Rule := ⟨.includeIn "本级医疗卫生事业发展规划", "市、区县人民政府", "院前医疗急救"⟩
theorem rule_a3808cc90842_5 (e : Evidence) :
    review check_a3808cc90842_5 e = .missing ↔ gap check_a3808cc90842_5 e :=
  gap_iff check_a3808cc90842_5 e
example : tests check_a3808cc90842_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第二十二条（节选）　市、区县人民政府应当建立老年人公共服务信息平台与市医疗急救指挥平台信息和资源共享机制，
建立或设立事项
-/
def check_a3808cc90842_22 : Rule := ⟨.establish, "市、区县人民政府", "老年人公共服务信息平台与市医疗急救指挥平台信息和资源共享机制"⟩
theorem rule_a3808cc90842_22 (e : Evidence) :
    review check_a3808cc90842_22 e = .missing ↔ gap check_a3808cc90842_22 e :=
  gap_iff check_a3808cc90842_22 e
example : tests check_a3808cc90842_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a18b5d0971730
原文节选
第三十八条（节选）　市、区县卫生健康主管部门、红十字会应当制定社会急救培训计划，
制定文件
-/
def check_a3808cc90842_38 : Rule := ⟨.formulate, "市、区县卫生健康主管部门、红十字会", "社会急救培训计划"⟩
theorem rule_a3808cc90842_38 (e : Evidence) :
    review check_a3808cc90842_38 e = .missing ↔ gap check_a3808cc90842_38 e :=
  gap_iff check_a3808cc90842_38 e
example : tests check_a3808cc90842_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第八条（节选）　市、区县人民政府及其相关部门应当制定宣传推介方案，
制定文件
-/
def check_d51f1da6bd51_8 : Rule := ⟨.formulate, "市、区县人民政府及其相关部门", "宣传推介方案"⟩
theorem rule_d51f1da6bd51_8 (e : Evidence) :
    review check_d51f1da6bd51_8 e = .missing ↔ gap check_d51f1da6bd51_8 e :=
  gap_iff check_d51f1da6bd51_8 e
example : tests check_d51f1da6bd51_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第五条（节选）　市、区县人民政府应当建立用水总量和强度控制目标体系。
建立或设立事项
-/
def check_1dbdd09f77f2_5 : Rule := ⟨.establish, "市、区县人民政府", "用水总量和强度控制目标体系"⟩
theorem rule_1dbdd09f77f2_5 (e : Evidence) :
    review check_1dbdd09f77f2_5 e = .missing ↔ gap check_1dbdd09f77f2_5 e :=
  gap_iff check_1dbdd09f77f2_5 e
example : tests check_1dbdd09f77f2_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第十五条（节选）　市、区县人民政府应当建立完善再生水利用的体制机制，
建立与健全事项
-/
def check_1dbdd09f77f2_15 : Rule := ⟨.both, "市、区县人民政府", "再生水利用的体制机制"⟩
theorem rule_1dbdd09f77f2_15 (e : Evidence) :
    review check_1dbdd09f77f2_15 e = .missing ↔ gap check_1dbdd09f77f2_15 e :=
  gap_iff check_1dbdd09f77f2_15 e
example : tests check_1dbdd09f77f2_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第十八条（节选）　水行政主管部门、黄河河务主管部门和其他有关部门应当建立执法协调机制，
建立或设立事项
-/
def check_1dbdd09f77f2_18 : Rule := ⟨.establish, "水行政主管部门、黄河河务主管部门和其他有关部门", "执法协调机制"⟩
theorem rule_1dbdd09f77f2_18 (e : Evidence) :
    review check_1dbdd09f77f2_18 e = .missing ↔ gap check_1dbdd09f77f2_18 e :=
  gap_iff check_1dbdd09f77f2_18 e
example : tests check_1dbdd09f77f2_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
