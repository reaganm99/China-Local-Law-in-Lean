import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文节选
第十条（节选）　市、区（市）人民政府应当完善公共资源交易制度，
健全或完善事项
-/
def check_8fb5e13079f6_10 : Rule := ⟨.improve, "市、区（市）人民政府", "公共资源交易制度"⟩
theorem rule_8fb5e13079f6_10 (e : Evidence) :
    review check_8fb5e13079f6_10 e = .missing ↔ gap check_8fb5e13079f6_10 e :=
  gap_iff check_8fb5e13079f6_10 e
example : tests check_8fb5e13079f6_10 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文节选
第二十条（节选）　市、区（市）人民政府应当建立畅通有效的政企沟通机制，
建立或设立事项
-/
def check_8fb5e13079f6_20 : Rule := ⟨.establish, "市、区（市）人民政府", "畅通有效的政企沟通机制"⟩
theorem rule_8fb5e13079f6_20 (e : Evidence) :
    review check_8fb5e13079f6_20 e = .missing ↔ gap check_8fb5e13079f6_20 e :=
  gap_iff check_8fb5e13079f6_20 e
example : tests check_8fb5e13079f6_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a102fafd52d38
原文节选
第十九条（节选）　公安机关交通管理部门应当制定活动举办场所及其周边区域的车辆疏导方案，
制定文件
-/
def check_1bd7a1e7e2e0_19 : Rule := ⟨.formulate, "公安机关交通管理部门", "活动举办场所及其周边区域的车辆疏导方案"⟩
theorem rule_1bd7a1e7e2e0_19 (e : Evidence) :
    review check_1bd7a1e7e2e0_19 e = .missing ↔ gap check_1bd7a1e7e2e0_19 e :=
  gap_iff check_1bd7a1e7e2e0_19 e
example : tests check_1bd7a1e7e2e0_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第四条（节选）　市、县（市、区）人民政府应当将全民阅读促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_0c6c2b6f14c4_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "全民阅读促进工作"⟩
theorem rule_0c6c2b6f14c4_4 (e : Evidence) :
    review check_0c6c2b6f14c4_4 e = .missing ↔ gap check_0c6c2b6f14c4_4 e :=
  gap_iff check_0c6c2b6f14c4_4 e
example : tests check_0c6c2b6f14c4_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第二十五条（节选）　市、县（市、区）人民政府承担全民阅读职责的主管部门应当建立全民阅读推广人队伍，
建立或设立事项
-/
def check_0c6c2b6f14c4_25 : Rule := ⟨.establish, "市、县（市、区）人民政府承担全民阅读职责的主管部门", "全民阅读推广人队伍"⟩
theorem rule_0c6c2b6f14c4_25 (e : Evidence) :
    review check_0c6c2b6f14c4_25 e = .missing ↔ gap check_0c6c2b6f14c4_25 e :=
  gap_iff check_0c6c2b6f14c4_25 e
example : tests check_0c6c2b6f14c4_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第三十四条（节选）　市、县（市、区）人民政府应当将全民阅读促进工作经费纳入本级财政预算，
纳入或列入事项
-/
def check_0c6c2b6f14c4_34 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "全民阅读促进工作经费"⟩
theorem rule_0c6c2b6f14c4_34 (e : Evidence) :
    review check_0c6c2b6f14c4_34 e = .missing ↔ gap check_0c6c2b6f14c4_34 e :=
  gap_iff check_0c6c2b6f14c4_34 e
example : tests check_0c6c2b6f14c4_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016979f0406f635e
原文节选
第三十六条（节选）　市、县（市、区）人民政府承担全民阅读职责的主管部门应当建立全民阅读调查制度，
建立或设立事项
-/
def check_0c6c2b6f14c4_36 : Rule := ⟨.establish, "市、县（市、区）人民政府承担全民阅读职责的主管部门", "全民阅读调查制度"⟩
theorem rule_0c6c2b6f14c4_36 (e : Evidence) :
    review check_0c6c2b6f14c4_36 e = .missing ↔ gap check_0c6c2b6f14c4_36 e :=
  gap_iff check_0c6c2b6f14c4_36 e
example : tests check_0c6c2b6f14c4_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第二十三条（节选）　对损坏的生态环境，修复治理责任人应当编制修复治理方案，
编制文件
-/
def check_9f80de44b6b3_23 : Rule := ⟨.compile, "对损坏的生态环境，修复治理责任人", "修复治理方案"⟩
theorem rule_9f80de44b6b3_23 (e : Evidence) :
    review check_9f80de44b6b3_23 e = .missing ↔ gap check_9f80de44b6b3_23 e :=
  gap_iff check_9f80de44b6b3_23 e
example : tests check_9f80de44b6b3_23 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第五条（节选）　市、区（市）人民政府应当将城市供水事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_331ac3496683_5 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、区（市）人民政府", "城市供水事业"⟩
theorem rule_331ac3496683_5 (e : Evidence) :
    review check_331ac3496683_5 e = .missing ↔ gap check_331ac3496683_5 e :=
  gap_iff check_331ac3496683_5 e
example : tests check_331ac3496683_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第十三条（节选）　生产经营单位应当建立安全生产教育和培训制度，
建立或设立事项
-/
def check_a3518b1c0700_13 : Rule := ⟨.establish, "生产经营单位", "安全生产教育和培训制度"⟩
theorem rule_a3518b1c0700_13 (e : Evidence) :
    review check_a3518b1c0700_13 e = .missing ↔ gap check_a3518b1c0700_13 e :=
  gap_iff check_a3518b1c0700_13 e
example : tests check_a3518b1c0700_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea35db2f1223
原文节选
第二十八条（节选）　市、区（市）人民政府负有安全生产监督管理职责的部门应当制定本部门应急救援预案，
制定文件
-/
def check_a3518b1c0700_28 : Rule := ⟨.formulate, "市、区（市）人民政府负有安全生产监督管理职责的部门", "本部门应急救援预案"⟩
theorem rule_a3518b1c0700_28 (e : Evidence) :
    review check_a3518b1c0700_28 e = .missing ↔ gap check_a3518b1c0700_28 e :=
  gap_iff check_a3518b1c0700_28 e
example : tests check_a3518b1c0700_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第六条（节选）　市、县（市、区）人民政府应当建立山体保护联席会议制度，
建立或设立事项
-/
def check_7fc810291c8b_6 : Rule := ⟨.establish, "市、县（市、区）人民政府", "山体保护联席会议制度"⟩
theorem rule_7fc810291c8b_6 (e : Evidence) :
    review check_7fc810291c8b_6 e = .missing ↔ gap check_7fc810291c8b_6 e :=
  gap_iff check_7fc810291c8b_6 e
example : tests check_7fc810291c8b_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第十八条（节选）　在重点保护名录山体保护控制线内，市、县（市、区）人民政府应当制定采矿企业退出规划，
制定文件
-/
def check_7fc810291c8b_18 : Rule := ⟨.formulate, "在重点保护名录山体保护控制线内，市、县（市、区）人民政府", "采矿企业退出规划"⟩
theorem rule_7fc810291c8b_18 (e : Evidence) :
    review check_7fc810291c8b_18 e = .missing ↔ gap check_7fc810291c8b_18 e :=
  gap_iff check_7fc810291c8b_18 e
example : tests check_7fc810291c8b_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7b5454e5edf
原文节选
第二十八条（节选）　数据交易平台运营者应当制定数据交易、信息披露、自律监管等规则，
制定文件
-/
def check_2e22afbcfe0a_28 : Rule := ⟨.formulate, "数据交易平台运营者", "数据交易、信息披露、自律监管等规则"⟩
theorem rule_2e22afbcfe0a_28 (e : Evidence) :
    review check_2e22afbcfe0a_28 e = .missing ↔ gap check_2e22afbcfe0a_28 e :=
  gap_iff check_2e22afbcfe0a_28 e
example : tests check_2e22afbcfe0a_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第五条（节选）　市、区（市）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_b4325cb4e769_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（市）人民政府", "文明行为促进工作"⟩
theorem rule_b4325cb4e769_5 (e : Evidence) :
    review check_b4325cb4e769_5 e = .missing ↔ gap check_b4325cb4e769_5 e :=
  gap_iff check_b4325cb4e769_5 e
example : tests check_b4325cb4e769_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第十四条（节选）　市、县（市、区）人民政府应当建立政府、金融机构、民营经济组织三方会商协调机制，
建立或设立事项
-/
def check_e5b0635233d0_14 : Rule := ⟨.establish, "市、县（市、区）人民政府", "政府、金融机构、民营经济组织三方会商协调机制"⟩
theorem rule_e5b0635233d0_14 (e : Evidence) :
    review check_e5b0635233d0_14 e = .missing ↔ gap check_e5b0635233d0_14 e :=
  gap_iff check_e5b0635233d0_14 e
example : tests check_e5b0635233d0_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第十八条（节选）　市、县（市、区）人民政府应当建立政务服务平台，
建立或设立事项
-/
def check_e5b0635233d0_18 : Rule := ⟨.establish, "市、县（市、区）人民政府", "政务服务平台"⟩
theorem rule_e5b0635233d0_18 (e : Evidence) :
    review check_e5b0635233d0_18 e = .missing ↔ gap check_e5b0635233d0_18 e :=
  gap_iff check_e5b0635233d0_18 e
example : tests check_e5b0635233d0_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c5ac0a85339
原文节选
第二十六条（节选）　市、沿海县(市、区)人民政府有关部门，应当建立海岸带管理信息共享和工作联动机制，
建立或设立事项
-/
def check_3b89890049c7_26 : Rule := ⟨.establish, "市、沿海县(市、区)人民政府有关部门，", "海岸带管理信息共享和工作联动机制"⟩
theorem rule_3b89890049c7_26 (e : Evidence) :
    review check_3b89890049c7_26 e = .missing ↔ gap check_3b89890049c7_26 e :=
  gap_iff check_3b89890049c7_26 e
example : tests check_3b89890049c7_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文节选
第十九条（节选）　市、沿海区（市）应当建立海洋牧场管理联合执法机制，
建立或设立事项
-/
def check_2775d25e9fc9_19 : Rule := ⟨.establish, "市、沿海区（市）", "海洋牧场管理联合执法机制"⟩
theorem rule_2775d25e9fc9_19 (e : Evidence) :
    review check_2775d25e9fc9_19 e = .missing ↔ gap check_2775d25e9fc9_19 e :=
  gap_iff check_2775d25e9fc9_19 e
example : tests check_2775d25e9fc9_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24df89a81fe8
原文节选
第二十条（节选）　渔业、公安、自然资源和规划、生态环境、交通运输、文化和旅游、应急管理、消防、海事、海警、气象等部门和单位应当建立海洋牧场信息沟通和重大事件通报制度，
建立或设立事项
-/
def check_2775d25e9fc9_20 : Rule := ⟨.establish, "渔业、公安、自然资源和规划、生态环境、交通运输、文化和旅游、应急管理、消防、海事、海警、气象等部门和单位", "海洋牧场信息沟通和重大事件通报制度"⟩
theorem rule_2775d25e9fc9_20 (e : Evidence) :
    review check_2775d25e9fc9_20 e = .missing ↔ gap check_2775d25e9fc9_20 e :=
  gap_iff check_2775d25e9fc9_20 e
example : tests check_2775d25e9fc9_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第三条（节选）　市、沿海区（市）人民政府应当将海洋生态建设与修复、海洋生态环境监测、应急管理等海洋生态环境保护所需经费纳入同级财政预算。
纳入或列入事项
-/
def check_e4c982dcb40d_3 : Rule := ⟨.includeIn "同级财政预算", "市、沿海区（市）人民政府", "海洋生态建设与修复、海洋生态环境监测、应急管理等海洋生态环境保护所需经费"⟩
theorem rule_e4c982dcb40d_3 (e : Evidence) :
    review check_e4c982dcb40d_3 e = .missing ↔ gap check_e4c982dcb40d_3 e :=
  gap_iff check_e4c982dcb40d_3 e
example : tests check_e4c982dcb40d_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第四十三条（节选）　市人民政府应当健全联合应急响应机制，
健全或完善事项
-/
def check_e4c982dcb40d_43 : Rule := ⟨.improve, "市人民政府", "联合应急响应机制"⟩
theorem rule_e4c982dcb40d_43 (e : Evidence) :
    review check_e4c982dcb40d_43 e = .missing ↔ gap check_e4c982dcb40d_43 e :=
  gap_iff check_e4c982dcb40d_43 e
example : tests check_e4c982dcb40d_43 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第四条（节选）　市人民政府应当建立健全海绵城市建设管理考核机制，
建立与健全事项
-/
def check_dc5d019adc77_4 : Rule := ⟨.both, "市人民政府", "海绵城市建设管理考核机制"⟩
theorem rule_dc5d019adc77_4 (e : Evidence) :
    review check_dc5d019adc77_4 e = .missing ↔ gap check_dc5d019adc77_4 e :=
  gap_iff check_dc5d019adc77_4 e
example : tests check_dc5d019adc77_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第十五条（节选）　市、区（市）人民政府应当建立健全科技成果转化机制，
建立与健全事项
-/
def check_fe5095ff7cc8_15 : Rule := ⟨.both, "市、区（市）人民政府", "科技成果转化机制"⟩
theorem rule_fe5095ff7cc8_15 (e : Evidence) :
    review check_fe5095ff7cc8_15 e = .missing ↔ gap check_fe5095ff7cc8_15 e :=
  gap_iff check_fe5095ff7cc8_15 e
example : tests check_fe5095ff7cc8_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第二十二条（节选）　市、区（市）人民政府应当建立健全科技成果评价机制，
建立与健全事项
-/
def check_fe5095ff7cc8_22 : Rule := ⟨.both, "市、区（市）人民政府", "科技成果评价机制"⟩
theorem rule_fe5095ff7cc8_22 (e : Evidence) :
    review check_fe5095ff7cc8_22 e = .missing ↔ gap check_fe5095ff7cc8_22 e :=
  gap_iff check_fe5095ff7cc8_22 e
example : tests check_fe5095ff7cc8_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第四十五条（节选）　市、区（市）人民政府应当完善人才公共服务体系，
健全或完善事项
-/
def check_fe5095ff7cc8_45 : Rule := ⟨.improve, "市、区（市）人民政府", "人才公共服务体系"⟩
theorem rule_fe5095ff7cc8_45 (e : Evidence) :
    review check_fe5095ff7cc8_45 e = .missing ↔ gap check_fe5095ff7cc8_45 e :=
  gap_iff check_fe5095ff7cc8_45 e
example : tests check_fe5095ff7cc8_45 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第六十三条（节选）　市、区（市）人民政府应当建立科技创新决策咨询机制，
建立或设立事项
-/
def check_fe5095ff7cc8_63 : Rule := ⟨.establish, "市、区（市）人民政府", "科技创新决策咨询机制"⟩
theorem rule_fe5095ff7cc8_63 (e : Evidence) :
    review check_fe5095ff7cc8_63 e = .missing ↔ gap check_fe5095ff7cc8_63 e :=
  gap_iff check_fe5095ff7cc8_63 e
example : tests check_fe5095ff7cc8_63 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第十六条（节选）　市、区（市）人民政府应当建立完善农业农村节约用水管理体制和机制，
建立与健全事项
-/
def check_6401d47f0ce9_16 : Rule := ⟨.both, "市、区（市）人民政府", "农业农村节约用水管理体制和机制"⟩
theorem rule_6401d47f0ce9_16 (e : Evidence) :
    review check_6401d47f0ce9_16 e = .missing ↔ gap check_6401d47f0ce9_16 e :=
  gap_iff check_6401d47f0ce9_16 e
example : tests check_6401d47f0ce9_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第二十二条（节选）　对损坏的生态环境，修复治理责任人应当编制修复治理方案，
编制文件
-/
def check_80597f13aeed_22 : Rule := ⟨.compile, "对损坏的生态环境，修复治理责任人", "修复治理方案"⟩
theorem rule_80597f13aeed_22 (e : Evidence) :
    review check_80597f13aeed_22 e = .missing ↔ gap check_80597f13aeed_22 e :=
  gap_iff check_80597f13aeed_22 e
example : tests check_80597f13aeed_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文节选
第五条（节选）　市、区（市）人民政府应当将饮用水水源保护纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_d9ce413369ea_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、区（市）人民政府", "饮用水水源保护"⟩
theorem rule_d9ce413369ea_5 (e : Evidence) :
    review check_d9ce413369ea_5 e = .missing ↔ gap check_d9ce413369ea_5 e :=
  gap_iff check_d9ce413369ea_5 e
example : tests check_d9ce413369ea_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
