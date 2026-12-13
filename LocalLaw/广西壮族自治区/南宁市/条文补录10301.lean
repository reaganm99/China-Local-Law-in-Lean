import LocalLaw.TwinClauses

/- 以同一句的两处规范词为界，分别核对每个分句。主体省略时必须从完整原文补足，
两处的共同前提、各自条件、例外和行为细节由外部逐项确认。同一分句的多个动作整体核实。
权利不行使和选项未选用不作违反义务处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TwinClauses
open LocalLaw.Conditional (Fact)

/- 《南宁市中小学校幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc1827de82eab
原文节选
第十条（节选）　中小学校、幼儿园应当在地质安全、交通便利、公共设施完善的地段选址，不得毗邻影响教育教学和学生身心健康，或者可能危及学校安全的场所。
义务和禁令分句分别核对
-/
def check_b0480dd66ff8_10 : Rule :=
  ⟨⟨"中小学校、幼儿园", .duty, "在地质安全、交通便利、公共设施完善的地段选址"⟩, ⟨"", .ban, "毗邻影响教育教学和学生身心健康，或者可能危及学校安全的场所"⟩⟩
theorem rule_b0480dd66ff8_10 (a b : Evidence) :
    verified check_b0480dd66ff8_10.first a (review check_b0480dd66ff8_10 a b).1 ∧
    verified check_b0480dd66ff8_10.second b (review check_b0480dd66ff8_10 a b).2 :=
  verified_pair check_b0480dd66ff8_10 a b
example : tests check_b0480dd66ff8_10 =
    [.fulfilled, .prohibitedSeen, .fulfilled, .notSeen, .missing, .prohibitedSeen, .missing, .notSeen, .outside, .prohibitedSeen,
     .missing, .outside, .pending, .prohibitedSeen, .missing, .pending] := by rfl

/- 《南宁市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e632c1e03f9
原文节选
第十七条（节选）　在城市交通枢纽和城市轨道交通换乘站、游客集散地等可以实现自驾车辆与公共交通换乘的地段，应当规划建设公共停车场，引导公众换乘公共交通工具出行。
选项和义务分句分别核对
-/
def check_22daafd5699d_17 : Rule :=
  ⟨⟨"在城市交通枢纽和城市轨道交通换乘站、游客集散地等", .option, "实现自驾车辆与公共交通换乘的地段"⟩, ⟨"", .duty, "规划建设公共停车场，引导公众换乘公共交通工具出行"⟩⟩
theorem rule_22daafd5699d_17 (a b : Evidence) :
    verified check_22daafd5699d_17.first a (review check_22daafd5699d_17 a b).1 ∧
    verified check_22daafd5699d_17.second b (review check_22daafd5699d_17 a b).2 :=
  verified_pair check_22daafd5699d_17 a b
example : tests check_22daafd5699d_17 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《南宁市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbea683821485
原文节选
第十一条（节选）　编制立法规划、立法计划，应当向市级国家机关、县（区）人民代表大会常务委员会、市人民代表大会专门委员会、民主党派、人民团体、市人民代表大会代表征集立法项目建议，还应当通过基层立法联系点、互联网以及新闻媒体等向社会公开征集建议。
义务和义务分句分别核对
-/
def check_1cf7b48db569_11 : Rule :=
  ⟨⟨"编制立法规划、立法计划，", .duty, "向市级国家机关、县（区）人民代表大会常务委员会、市人民代表大会专门委员会、民主党派、人民团体、市人民代表大会代表征集立法项目建议"⟩, ⟨"还", .duty, "通过基层立法联系点、互联网以及新闻媒体等向社会公开征集建议"⟩⟩
theorem rule_1cf7b48db569_11 (a b : Evidence) :
    verified check_1cf7b48db569_11.first a (review check_1cf7b48db569_11 a b).1 ∧
    verified check_1cf7b48db569_11.second b (review check_1cf7b48db569_11 a b).2 :=
  verified_pair check_1cf7b48db569_11 a b
example : tests check_1cf7b48db569_11 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《南宁市民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845942604d2
原文节选
第二十六条（节选）　贫困、边远的民族地区的学校教师专业技术职务岗位指标应当略高于其他普通学校；各类民族学校、民族班的中级、高级教师专业技术职务岗位指标应当高于正常分配指标的百分之二十。
义务和义务分句分别核对
-/
def check_e5cc2164df2d_26 : Rule :=
  ⟨⟨"贫困、边远的民族地区的学校教师专业技术职务岗位指标", .duty, "略高于其他普通学校"⟩, ⟨"各类民族学校、民族班的中级、高级教师专业技术职务岗位指标", .duty, "高于正常分配指标的百分之二十"⟩⟩
theorem rule_e5cc2164df2d_26 (a b : Evidence) :
    verified check_e5cc2164df2d_26.first a (review check_e5cc2164df2d_26 a b).1 ∧
    verified check_e5cc2164df2d_26.second b (review check_e5cc2164df2d_26 a b).2 :=
  verified_pair check_e5cc2164df2d_26 a b
example : tests check_e5cc2164df2d_26 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第五条（节选）　居住小区业主大会可以在管理规约中依法约定本物业管理区域内环境噪声污染防治的权利和义务，全体业主应当共同遵守。
选项和义务分句分别核对
-/
def check_19822b9404c3_5 : Rule :=
  ⟨⟨"居住小区业主大会", .option, "在管理规约中依法约定本物业管理区域内环境噪声污染防治的权利和义务"⟩, ⟨"全体业主", .duty, "共同遵守"⟩⟩
theorem rule_19822b9404c3_5 (a b : Evidence) :
    verified check_19822b9404c3_5.first a (review check_19822b9404c3_5 a b).1 ∧
    verified check_19822b9404c3_5.second b (review check_19822b9404c3_5 a b).2 :=
  verified_pair check_19822b9404c3_5 a b
example : tests check_19822b9404c3_5 =
    [.chosen, .fulfilled, .chosen, .missing, .unused, .fulfilled, .unused, .missing, .outside, .fulfilled,
     .unused, .outside, .pending, .fulfilled, .unused, .pending] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第二十一条（节选）　厨余垃圾、其他垃圾应当每日定时收集；可回收物、有害垃圾应当按照生活垃圾收集单位与管理责任人约定的时间定期收集或者预约收集。
义务和义务分句分别核对
-/
def check_6a263c1c4962_21 : Rule :=
  ⟨⟨"厨余垃圾、其他垃圾", .duty, "每日定时收集"⟩, ⟨"可回收物、有害垃圾", .duty, "按照生活垃圾收集单位与管理责任人约定的时间定期收集或者预约收集"⟩⟩
theorem rule_6a263c1c4962_21 (a b : Evidence) :
    verified check_6a263c1c4962_21.first a (review check_6a263c1c4962_21 a b).1 ∧
    verified check_6a263c1c4962_21.second b (review check_6a263c1c4962_21 a b).2 :=
  verified_pair check_6a263c1c4962_21 a b
example : tests check_6a263c1c4962_21 =
    [.fulfilled, .fulfilled, .fulfilled, .missing, .missing, .fulfilled, .missing, .missing, .outside, .fulfilled,
     .missing, .outside, .pending, .fulfilled, .missing, .pending] := by rfl

end LocalLaw.Supplement
