import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《龙岩市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dfb2a190f4f9c
原文节选
第十三条（节选）　城镇新建住宅小区规划配套中小学校、幼儿园，自然资源主管部门在核发建设工程规划许可证前，应当征求县（市、区）教育主管部门意见。
征求职责核对
-/
def check_7629b2acbbe3_13 : Rule := ⟨"城镇新建住宅小区规划配套中小学校、幼儿园，自然资源主管部门在核发建设工程规划许可证前，", .procedure, "征求", "县（市、区）教育主管部门意见"⟩
theorem rule_7629b2acbbe3_13 (e : Evidence) :
    review check_7629b2acbbe3_13 e = .met ↔ fulfilled check_7629b2acbbe3_13 e :=
  met_iff check_7629b2acbbe3_13 e
example : tests check_7629b2acbbe3_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第二十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_b974e8d83f89_25 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b974e8d83f89_25 (e : Evidence) :
    review check_b974e8d83f89_25 e = .met ↔ fulfilled check_b974e8d83f89_25 e :=
  met_iff check_b974e8d83f89_25 e
example : tests check_b974e8d83f89_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第三十四条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_b974e8d83f89_34 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_b974e8d83f89_34 (e : Evidence) :
    review check_b974e8d83f89_34 e = .met ↔ fulfilled check_b974e8d83f89_34 e :=
  met_iff check_b974e8d83f89_34 e
example : tests check_b974e8d83f89_34 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第二十五条（节选）　县级人民政府有关主管部门、乡镇人民政府、街道办事处应当引导村民规范使用粪污无害化处理设施，
引导职责核对
-/
def check_3599a8bb4526_25 : Rule := ⟨"县级人民政府有关主管部门、乡镇人民政府、街道办事处", .promotion, "引导", "村民规范使用粪污无害化处理设施"⟩
theorem rule_3599a8bb4526_25 (e : Evidence) :
    review check_3599a8bb4526_25 e = .met ↔ fulfilled check_3599a8bb4526_25 e :=
  met_iff check_3599a8bb4526_25 e
example : tests check_3599a8bb4526_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第四十二条（节选）　基层河长应当加强对农村黑臭水体和生活污水治理的统筹监管。
加强工作力度核对
-/
def check_3599a8bb4526_42 : Rule := ⟨"基层河长", .strengthen, "加强", "对农村黑臭水体和生活污水治理的统筹监管"⟩
theorem rule_3599a8bb4526_42 (e : Evidence) :
    review check_3599a8bb4526_42 e = .met ↔ fulfilled check_3599a8bb4526_42 e :=
  met_iff check_3599a8bb4526_42 e
example : tests check_3599a8bb4526_42 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第四十五条（节选）　市、县两级有关主管部门应当推进实施村内道路硬化工程，
推进职责核对
-/
def check_3599a8bb4526_45 : Rule := ⟨"市、县两级有关主管部门", .promotion, "推进", "实施村内道路硬化工程"⟩
theorem rule_3599a8bb4526_45 (e : Evidence) :
    review check_3599a8bb4526_45 e = .met ↔ fulfilled check_3599a8bb4526_45 e :=
  met_iff check_3599a8bb4526_45 e
example : tests check_3599a8bb4526_45 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第五十条（节选）　市、县两级有关主管部门、乡镇人民政府和街道办事处应当指导村民委员会实施乡村绿化美化行动，
指导职责核对
-/
def check_3599a8bb4526_50 : Rule := ⟨"市、县两级有关主管部门、乡镇人民政府和街道办事处", .assistance, "指导", "村民委员会实施乡村绿化美化行动"⟩
theorem rule_3599a8bb4526_50 (e : Evidence) :
    review check_3599a8bb4526_50 e = .met ↔ fulfilled check_3599a8bb4526_50 e :=
  met_iff check_3599a8bb4526_50 e
example : tests check_3599a8bb4526_50 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第二十一条（节选）　报刊、广播、电视、网络媒体应当加强遗址保护的宣传，
加强工作力度核对
-/
def check_dc40a8f26159_21 : Rule := ⟨"报刊、广播、电视、网络媒体", .strengthen, "加强", "遗址保护的宣传"⟩
theorem rule_dc40a8f26159_21 (e : Evidence) :
    review check_dc40a8f26159_21 e = .met ↔ fulfilled check_dc40a8f26159_21 e :=
  met_iff check_dc40a8f26159_21 e
example : tests check_dc40a8f26159_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙岩市实施河长制条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a19b7a087a4e03
原文节选
第十七条（节选）　各级河长应当组织对水资源保护、河湖水域岸线管理保护、水污染防治、水环境治理、水生态修复、执法监管等事项进行巡查。
组织职责核对
-/
def check_7a4ff55686e5_17 : Rule := ⟨"各级河长", .coordination, "组织", "对水资源保护、河湖水域岸线管理保护、水污染防治、水环境治理、水生态修复、执法监管等事项进行巡查"⟩
theorem rule_7a4ff55686e5_17 (e : Evidence) :
    review check_7a4ff55686e5_17 e = .met ↔ fulfilled check_7a4ff55686e5_17 e :=
  met_iff check_7a4ff55686e5_17 e
example : tests check_7a4ff55686e5_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第十九条（节选）　公路和道路的管理者、产权人应当加强公路和道路的保洁与维护，
加强工作力度核对
-/
def check_87d2ab12bcb9_19 : Rule := ⟨"公路和道路的管理者、产权人", .strengthen, "加强", "公路和道路的保洁与维护"⟩
theorem rule_87d2ab12bcb9_19 (e : Evidence) :
    review check_87d2ab12bcb9_19 e = .met ↔ fulfilled check_87d2ab12bcb9_19 e :=
  met_iff check_87d2ab12bcb9_19 e
example : tests check_87d2ab12bcb9_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第二十一条（节选）　地质灾害气象风险预警、山洪灾害风险预警发布后，自然资源、水行政等部门应当组织人员重点巡查预警范围内的地质灾害隐患点、山洪灾害易发区，
组织职责核对
-/
def check_26d719a891ec_21 : Rule := ⟨"地质灾害气象风险预警、山洪灾害风险预警发布后，自然资源、水行政等部门", .coordination, "组织", "人员重点巡查预警范围内的地质灾害隐患点、山洪灾害易发区"⟩
theorem rule_26d719a891ec_21 (e : Evidence) :
    review check_26d719a891ec_21 e = .met ↔ fulfilled check_26d719a891ec_21 e :=
  met_iff check_26d719a891ec_21 e
example : tests check_26d719a891ec_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙岩市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0605cece753e
原文节选
第二十二条（节选）　市、县（市、区）人民政府及其有关部门应当加强水库、河道定期检查和监督管理，
加强工作力度核对
-/
def check_26d719a891ec_22 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "加强", "水库、河道定期检查和监督管理"⟩
theorem rule_26d719a891ec_22 (e : Evidence) :
    review check_26d719a891ec_22 e = .met ↔ fulfilled check_26d719a891ec_22 e :=
  met_iff check_26d719a891ec_22 e
example : tests check_26d719a891ec_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第二十四条（节选）　市、县、乡三级人民政府应当加强不可移动红色文化遗存周边区域的生态环境保护，
加强工作力度核对
-/
def check_099bab24fe28_24 : Rule := ⟨"市、县、乡三级人民政府", .strengthen, "加强", "不可移动红色文化遗存周边区域的生态环境保护"⟩
theorem rule_099bab24fe28_24 (e : Evidence) :
    review check_099bab24fe28_24 e = .met ↔ fulfilled check_099bab24fe28_24 e :=
  met_iff check_099bab24fe28_24 e
example : tests check_099bab24fe28_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第十条（节选）　县人民政府及其有关部门、名城保护管理机构应当加强历史文化名城保护的宣传教育，
加强工作力度核对
-/
def check_2a2e8e301f15_10 : Rule := ⟨"县人民政府及其有关部门、名城保护管理机构", .strengthen, "加强", "历史文化名城保护的宣传教育"⟩
theorem rule_2a2e8e301f15_10 (e : Evidence) :
    review check_2a2e8e301f15_10 e = .met ↔ fulfilled check_2a2e8e301f15_10 e :=
  met_iff check_2a2e8e301f15_10 e
example : tests check_2a2e8e301f15_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第十八条（节选）　历史城区外围区域应当支持历史城区的产业、交通、环境等的优化升级。
支持职责核对
-/
def check_2a2e8e301f15_18 : Rule := ⟨"历史城区外围区域", .assistance, "支持", "历史城区的产业、交通、环境等的优化升级"⟩
theorem rule_2a2e8e301f15_18 (e : Evidence) :
    review check_2a2e8e301f15_18 e = .met ↔ fulfilled check_2a2e8e301f15_18 e :=
  met_iff check_2a2e8e301f15_18 e
example : tests check_2a2e8e301f15_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第三十七条（节选）　历史城区外应当加大停车换乘设施建设，
加强工作力度核对
-/
def check_2a2e8e301f15_37 : Rule := ⟨"历史城区外", .strengthen, "加大", "停车换乘设施建设"⟩
theorem rule_2a2e8e301f15_37 (e : Evidence) :
    review check_2a2e8e301f15_37 e = .met ↔ fulfilled check_2a2e8e301f15_37 e :=
  met_iff check_2a2e8e301f15_37 e
example : tests check_2a2e8e301f15_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《龙岩市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b78f5c30bbc
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当组织生态环境、水行政、卫生健康等部门和水文机构，
组织职责核对
-/
def check_c2062644816b_28 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "生态环境、水行政、卫生健康等部门和水文机构"⟩
theorem rule_c2062644816b_28 (e : Evidence) :
    review check_c2062644816b_28 e = .met ↔ fulfilled check_c2062644816b_28 e :=
  met_iff check_c2062644816b_28 e
example : tests check_c2062644816b_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
