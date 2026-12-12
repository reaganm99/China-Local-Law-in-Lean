import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第十条（节选）　经营者应当建立健全内部经营管理制度，
建立与健全事项
-/
def check_cb23beb2c0ac_10 : Rule := ⟨.both, "经营者", "内部经营管理制度"⟩
theorem rule_cb23beb2c0ac_10 (e : Evidence) :
    review check_cb23beb2c0ac_10 e = .missing ↔ gap check_cb23beb2c0ac_10 e :=
  gap_iff check_cb23beb2c0ac_10 e
example : tests check_cb23beb2c0ac_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市促进旅游产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747be4430e142c
原文节选
第九条（节选）　市、县（区）人民政府应当设立旅游产业发展专项资金，
建立或设立事项
-/
def check_81282ad65c31_9 : Rule := ⟨.establish, "市、县（区）人民政府", "旅游产业发展专项资金"⟩
theorem rule_81282ad65c31_9 (e : Evidence) :
    review check_81282ad65c31_9 e = .missing ↔ gap check_81282ad65c31_9 e :=
  gap_iff check_81282ad65c31_9 e
example : tests check_81282ad65c31_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第四条（节选）　市、县(区)人民政府应当将促进民营经济发展纳入国民经济和社会发展总体规划，
纳入或列入事项
-/
def check_80aaaaa7d9dc_4 : Rule := ⟨.includeIn "国民经济和社会发展总体规划", "市、县(区)人民政府", "促进民营经济发展"⟩
theorem rule_80aaaaa7d9dc_4 (e : Evidence) :
    review check_80aaaaa7d9dc_4 e = .missing ↔ gap check_80aaaaa7d9dc_4 e :=
  gap_iff check_80aaaaa7d9dc_4 e
example : tests check_80aaaaa7d9dc_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第六条（节选）　市、县（区）人民政府应当建立民营经济公共服务平台，
建立或设立事项
-/
def check_80aaaaa7d9dc_6 : Rule := ⟨.establish, "市、县（区）人民政府", "民营经济公共服务平台"⟩
theorem rule_80aaaaa7d9dc_6 (e : Evidence) :
    review check_80aaaaa7d9dc_6 e = .missing ↔ gap check_80aaaaa7d9dc_6 e :=
  gap_iff check_80aaaaa7d9dc_6 e
example : tests check_80aaaaa7d9dc_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
原文节选
第十九条（节选）　市、县（区）人民政府应当设立促进民营经济发展专项资金，
建立或设立事项
-/
def check_80aaaaa7d9dc_19 : Rule := ⟨.establish, "市、县（区）人民政府", "促进民营经济发展专项资金"⟩
theorem rule_80aaaaa7d9dc_19 (e : Evidence) :
    review check_80aaaaa7d9dc_19 e = .missing ↔ gap check_80aaaaa7d9dc_19 e :=
  gap_iff check_80aaaaa7d9dc_19 e
example : tests check_80aaaaa7d9dc_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第十一条（节选）　起草地方性法规草案，应当建立工作责任制度，
建立或设立事项
-/
def check_b5313527971d_11 : Rule := ⟨.establish, "起草地方性法规草案，", "工作责任制度"⟩
theorem rule_b5313527971d_11 (e : Evidence) :
    review check_b5313527971d_11 e = .missing ↔ gap check_b5313527971d_11 e :=
  gap_iff check_b5313527971d_11 e
example : tests check_b5313527971d_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第三条（节选）　市、县（区）人民政府应当将噪声污染防治工作纳入国民经济和社会发展规划、生态环境保护规划，
纳入或列入事项
-/
def check_eddb072bf372_3 : Rule := ⟨.includeIn "国民经济和社会发展规划、生态环境保护规划", "市、县（区）人民政府", "噪声污染防治工作"⟩
theorem rule_eddb072bf372_3 (e : Evidence) :
    review check_eddb072bf372_3 e = .missing ↔ gap check_eddb072bf372_3 e :=
  gap_iff check_eddb072bf372_3 e
example : tests check_eddb072bf372_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa58e34593538
原文节选
第二十六条（节选）　运营企业是城市公共汽车客运安全生产的责任主体，应当建立健全企业安全管理制度，
建立与健全事项
-/
def check_3b5b6e0a5ba0_26 : Rule := ⟨.both, "运营企业是城市公共汽车客运安全生产的责任主体，", "企业安全管理制度"⟩
theorem rule_3b5b6e0a5ba0_26 (e : Evidence) :
    review check_3b5b6e0a5ba0_26 e = .missing ↔ gap check_3b5b6e0a5ba0_26 e :=
  gap_iff check_3b5b6e0a5ba0_26 e
example : tests check_3b5b6e0a5ba0_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第十六条（节选）　市、县（区）人民政府应当建立健全购买居家养老服务制度，
建立与健全事项
-/
def check_2adb98857260_16 : Rule := ⟨.both, "市、县（区）人民政府", "购买居家养老服务制度"⟩
theorem rule_2adb98857260_16 (e : Evidence) :
    review check_2adb98857260_16 e = .missing ↔ gap check_2adb98857260_16 e :=
  gap_iff check_2adb98857260_16 e
example : tests check_2adb98857260_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第二十三条（节选）　市、县（区）人民政府应当将居家养老服务人才培养纳入人才培养规划，
纳入或列入事项
-/
def check_2adb98857260_23 : Rule := ⟨.includeIn "人才培养规划", "市、县（区）人民政府", "居家养老服务人才培养"⟩
theorem rule_2adb98857260_23 (e : Evidence) :
    review check_2adb98857260_23 e = .missing ↔ gap check_2adb98857260_23 e :=
  gap_iff check_2adb98857260_23 e
example : tests check_2adb98857260_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019469d68b4577d5
原文节选
第二十六条（节选）　市、县（区）人民政府应当建立健全居家养老服务和老年人护理需求评估制度，
建立与健全事项
-/
def check_2adb98857260_26 : Rule := ⟨.both, "市、县（区）人民政府", "居家养老服务和老年人护理需求评估制度"⟩
theorem rule_2adb98857260_26 (e : Evidence) :
    review check_2adb98857260_26 e = .missing ↔ gap check_2adb98857260_26 e :=
  gap_iff check_2adb98857260_26 e
example : tests check_2adb98857260_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128191b8259e8
原文节选
第九条（节选）　街道（乡镇）应当设立志愿服务工作站；
建立或设立事项
-/
def check_50f6d1ab0b4c_9 : Rule := ⟨.establish, "街道（乡镇）", "志愿服务工作站"⟩
theorem rule_50f6d1ab0b4c_9 (e : Evidence) :
    review check_50f6d1ab0b4c_9 e = .missing ↔ gap check_50f6d1ab0b4c_9 e :=
  gap_iff check_50f6d1ab0b4c_9 e
example : tests check_50f6d1ab0b4c_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第五条（节选）　市、县（区）人民政府应当将政务数据资源共享开放工作所需经费纳入同级财政预算。
纳入或列入事项
-/
def check_8ba5de0378f8_5 : Rule := ⟨.includeIn "同级财政预算", "市、县（区）人民政府", "政务数据资源共享开放工作所需经费"⟩
theorem rule_8ba5de0378f8_5 (e : Evidence) :
    review check_8ba5de0378f8_5 e = .missing ↔ gap check_8ba5de0378f8_5 e :=
  gap_iff check_8ba5de0378f8_5 e
example : tests check_8ba5de0378f8_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第十六条（节选）　市、县（区）人民政府应当建立文明行为表彰制度，
建立或设立事项
-/
def check_87b01219eacf_16 : Rule := ⟨.establish, "市、县（区）人民政府", "文明行为表彰制度"⟩
theorem rule_87b01219eacf_16 (e : Evidence) :
    review check_87b01219eacf_16 e = .missing ↔ gap check_87b01219eacf_16 e :=
  gap_iff check_87b01219eacf_16 e
example : tests check_87b01219eacf_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6e5f43754
原文节选
第十八条（节选）　市、县（区）人民政府有关部门应当设立公益广告和警示标识，
建立或设立事项
-/
def check_010531181eae_18 : Rule := ⟨.establish, "市、县（区）人民政府有关部门", "公益广告和警示标识"⟩
theorem rule_010531181eae_18 (e : Evidence) :
    review check_010531181eae_18 e = .missing ↔ gap check_010531181eae_18 e :=
  gap_iff check_010531181eae_18 e
example : tests check_010531181eae_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第八条（节选）　市、县（区）住房和城乡建设主管部门应当建立公共停车场经营管理者、机动车停放者的信用记录。
建立或设立事项
-/
def check_6ed75a1ca7b4_8 : Rule := ⟨.establish, "市、县（区）住房和城乡建设主管部门", "公共停车场经营管理者、机动车停放者的信用记录"⟩
theorem rule_6ed75a1ca7b4_8 (e : Evidence) :
    review check_6ed75a1ca7b4_8 e = .missing ↔ gap check_6ed75a1ca7b4_8 e :=
  gap_iff check_6ed75a1ca7b4_8 e
example : tests check_6ed75a1ca7b4_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
原文节选
第三十一条（节选）　政府举办的大型活动，公安机关交通管理部门应当制定机动车停放及疏导方案；
制定文件
-/
def check_6ed75a1ca7b4_31 : Rule := ⟨.formulate, "政府举办的大型活动，公安机关交通管理部门", "机动车停放及疏导方案"⟩
theorem rule_6ed75a1ca7b4_31 (e : Evidence) :
    review check_6ed75a1ca7b4_31 e = .missing ↔ gap check_6ed75a1ca7b4_31 e :=
  gap_iff check_6ed75a1ca7b4_31 e
example : tests check_6ed75a1ca7b4_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第二十四条（节选）　城市河道整治应当将园林、休闲、游乐设施建设纳入规划。
纳入或列入事项
-/
def check_7bc2d5dfc859_24 : Rule := ⟨.includeIn "规划", "城市河道整治", "园林、休闲、游乐设施建设"⟩
theorem rule_7bc2d5dfc859_24 (e : Evidence) :
    review check_7bc2d5dfc859_24 e = .missing ↔ gap check_7bc2d5dfc859_24 e :=
  gap_iff check_7bc2d5dfc859_24 e
example : tests check_7bc2d5dfc859_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第十一条（节选）　组织、人事部门应当将法律知识列入领导干部和公务员培训计划，
纳入或列入事项
-/
def check_f7b888c6c7c2_11 : Rule := ⟨.includeIn "领导干部和公务员培训计划", "组织、人事部门", "法律知识"⟩
theorem rule_f7b888c6c7c2_11 (e : Evidence) :
    review check_f7b888c6c7c2_11 e = .missing ↔ gap check_f7b888c6c7c2_11 e :=
  gap_iff check_f7b888c6c7c2_11 e
example : tests check_f7b888c6c7c2_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282feaf67370
原文节选
第十四条（节选）　工会、共青团、妇联等群众团体应当把法治宣传教育列入工作规划，
纳入或列入事项
-/
def check_f7b888c6c7c2_14 : Rule := ⟨.includeIn "工作规划", "工会、共青团、妇联等群众团体", "法治宣传教育"⟩
theorem rule_f7b888c6c7c2_14 (e : Evidence) :
    review check_f7b888c6c7c2_14 e = .missing ↔ gap check_f7b888c6c7c2_14 e :=
  gap_iff check_f7b888c6c7c2_14 e
example : tests check_f7b888c6c7c2_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第三十五条（节选）　市、县（区）人民政府应当建立生活垃圾分类管理考核制度，
建立或设立事项
-/
def check_5bd3e7a2b4f3_35 : Rule := ⟨.establish, "市、县（区）人民政府", "生活垃圾分类管理考核制度"⟩
theorem rule_5bd3e7a2b4f3_35 (e : Evidence) :
    review check_5bd3e7a2b4f3_35 e = .missing ↔ gap check_5bd3e7a2b4f3_35 e :=
  gap_iff check_5bd3e7a2b4f3_35 e
example : tests check_5bd3e7a2b4f3_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第三十六条（节选）　市、县（区）住房和城乡建设部门应当建立生活垃圾分类管理监督评价制度，
建立或设立事项
-/
def check_5bd3e7a2b4f3_36 : Rule := ⟨.establish, "市、县（区）住房和城乡建设部门", "生活垃圾分类管理监督评价制度"⟩
theorem rule_5bd3e7a2b4f3_36 (e : Evidence) :
    review check_5bd3e7a2b4f3_36 e = .missing ↔ gap check_5bd3e7a2b4f3_36 e :=
  gap_iff check_5bd3e7a2b4f3_36 e
example : tests check_5bd3e7a2b4f3_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第三十七条（节选）　市、县（区）住房和城乡建设部门应当建立生活垃圾分类管理信息系统，
建立或设立事项
-/
def check_5bd3e7a2b4f3_37 : Rule := ⟨.establish, "市、县（区）住房和城乡建设部门", "生活垃圾分类管理信息系统"⟩
theorem rule_5bd3e7a2b4f3_37 (e : Evidence) :
    review check_5bd3e7a2b4f3_37 e = .missing ↔ gap check_5bd3e7a2b4f3_37 e :=
  gap_iff check_5bd3e7a2b4f3_37 e
example : tests check_5bd3e7a2b4f3_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第三十九条（节选）　市场监督管理、生态环境、城市管理综合行政执法等部门应当将厨余垃圾的排放和流向纳入对餐饮服务单位的日常监督管理范围；
纳入或列入事项
-/
def check_5bd3e7a2b4f3_39 : Rule := ⟨.includeIn "对餐饮服务单位的日常监督管理范围", "市场监督管理、生态环境、城市管理综合行政执法等部门", "厨余垃圾的排放和流向"⟩
theorem rule_5bd3e7a2b4f3_39 (e : Evidence) :
    review check_5bd3e7a2b4f3_39 e = .missing ↔ gap check_5bd3e7a2b4f3_39 e :=
  gap_iff check_5bd3e7a2b4f3_39 e
example : tests check_5bd3e7a2b4f3_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第三十一条（节选）　市、县（区）文化和旅游、教育、退役军人事务等行政主管部门应当建立红色文化精品扶持机制，
建立或设立事项
-/
def check_b828ce1a951d_31 : Rule := ⟨.establish, "市、县（区）文化和旅游、教育、退役军人事务等行政主管部门", "红色文化精品扶持机制"⟩
theorem rule_b828ce1a951d_31 (e : Evidence) :
    review check_b828ce1a951d_31 e = .missing ↔ gap check_b828ce1a951d_31 e :=
  gap_iff check_b828ce1a951d_31 e
example : tests check_b828ce1a951d_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第五条（节选）　市、县（区）人民政府应当将老龄事业纳入本地经济和社会发展规划，
纳入或列入事项
-/
def check_1d737ae02982_5 : Rule := ⟨.includeIn "本地经济和社会发展规划", "市、县（区）人民政府", "老龄事业"⟩
theorem rule_1d737ae02982_5 (e : Evidence) :
    review check_1d737ae02982_5 e = .missing ↔ gap check_1d737ae02982_5 e :=
  gap_iff check_1d737ae02982_5 e
example : tests check_1d737ae02982_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9408739f1
原文节选
第十二条（节选）　市、县（区）人民政府应当将老龄事业发展资金列入年度财政预算。
纳入或列入事项
-/
def check_1d737ae02982_12 : Rule := ⟨.includeIn "年度财政预算", "市、县（区）人民政府", "老龄事业发展资金"⟩
theorem rule_1d737ae02982_12 (e : Evidence) :
    review check_1d737ae02982_12 e = .missing ↔ gap check_1d737ae02982_12 e :=
  gap_iff check_1d737ae02982_12 e
example : tests check_1d737ae02982_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第二十九条（节选）　市和县（区）人民政府应当制定农村能源发展规划，
制定文件
-/
def check_8cf206011961_29 : Rule := ⟨.formulate, "市和县（区）人民政府", "农村能源发展规划"⟩
theorem rule_8cf206011961_29 (e : Evidence) :
    review check_8cf206011961_29 e = .missing ↔ gap check_8cf206011961_29 e :=
  gap_iff check_8cf206011961_29 e
example : tests check_8cf206011961_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《抚顺市非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801566342d1
原文节选
第七条（节选）　市、县人民政府应当建立非税收入收缴管理的考核制度。
建立或设立事项
-/
def check_4b58b5f2d0f0_7 : Rule := ⟨.establish, "市、县人民政府", "非税收入收缴管理的考核制度"⟩
theorem rule_4b58b5f2d0f0_7 (e : Evidence) :
    review check_4b58b5f2d0f0_7 e = .missing ↔ gap check_4b58b5f2d0f0_7 e :=
  gap_iff check_4b58b5f2d0f0_7 e
example : tests check_4b58b5f2d0f0_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
