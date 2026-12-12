import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文节选
第十六条（节选）　市和柯桥区、诸暨市、嵊州市人民政府应当加强针对古香榧群的灾害监测预警，
加强工作
-/
def check_f2245953167f_16 : Rule := ⟨"市和柯桥区、诸暨市、嵊州市人民政府", .strengthen, "针对古香榧群的灾害监测预警"⟩
theorem rule_f2245953167f_16 (e : Evidence) :
    review check_f2245953167f_16 e = .missing ↔ gap check_f2245953167f_16 e :=
  gap_iff check_f2245953167f_16 e
example : tests check_f2245953167f_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第十一条（节选）　市、越城区人民政府应当组织开展古城保护的宣传教育活动，
组织开展活动
-/
def check_d94837381a7b_11 : Rule := ⟨"市、越城区人民政府", .organizeConduct, "古城保护的宣传教育活动"⟩
theorem rule_d94837381a7b_11 (e : Evidence) :
    review check_d94837381a7b_11 e = .missing ↔ gap check_d94837381a7b_11 e :=
  gap_iff check_d94837381a7b_11 e
example : tests check_d94837381a7b_11 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第十一条（节选）　市、县（市、区）人民政府应当加强人才工作者队伍建设，
加强工作
-/
def check_cfb2d66d102a_11 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "人才工作者队伍建设"⟩
theorem rule_cfb2d66d102a_11 (e : Evidence) :
    review check_cfb2d66d102a_11 e = .missing ↔ gap check_cfb2d66d102a_11 e :=
  gap_iff check_cfb2d66d102a_11 e
example : tests check_cfb2d66d102a_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cc854cf4001
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当加强创新型越商精英人才培养，
加强工作
-/
def check_cfb2d66d102a_23 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "创新型越商精英人才培养"⟩
theorem rule_cfb2d66d102a_23 (e : Evidence) :
    review check_cfb2d66d102a_23 e = .missing ↔ gap check_cfb2d66d102a_23 e :=
  gap_iff check_cfb2d66d102a_23 e
example : tests check_cfb2d66d102a_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市名人文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a13f3b020637d
原文节选
第二十九条（节选）　市、县（市、区）人民政府以及名人文化资源相关管理部门应当加强名人文化资源保护利用领域人才培养，
加强工作
-/
def check_2a953d9968cd_29 : Rule := ⟨"市、县（市、区）人民政府以及名人文化资源相关管理部门", .strengthen, "名人文化资源保护利用领域人才培养"⟩
theorem rule_2a953d9968cd_29 (e : Evidence) :
    review check_2a953d9968cd_29 e = .missing ↔ gap check_2a953d9968cd_29 e :=
  gap_iff check_2a953d9968cd_29 e
example : tests check_2a953d9968cd_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第三十八条（节选）　运营单位应当加强对广告设施、商业网点的安全检查。
加强工作
-/
def check_1cd8e404c84f_38 : Rule := ⟨"运营单位", .strengthen, "对广告设施、商业网点的安全检查"⟩
theorem rule_1cd8e404c84f_38 (e : Evidence) :
    review check_1cd8e404c84f_38 e = .missing ↔ gap check_1cd8e404c84f_38 e :=
  gap_iff check_1cd8e404c84f_38 e
example : tests check_1cd8e404c84f_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de1783ca80f51
原文节选
第四十二条（节选）　建设单位、运营单位应当加强应急救援队伍建设，
加强工作
-/
def check_1cd8e404c84f_42 : Rule := ⟨"建设单位、运营单位", .strengthen, "应急救援队伍建设"⟩
theorem rule_1cd8e404c84f_42 (e : Evidence) :
    review check_1cd8e404c84f_42 e = .missing ↔ gap check_1cd8e404c84f_42 e :=
  gap_iff check_1cd8e404c84f_42 e
example : tests check_1cd8e404c84f_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第四条（节选）　区人民政府应当组织本级相关部门、镇人民政府和街道办事处开展保护、管理和利用相关具体工作。
组织活动
-/
def check_635aa00eeb3c_4 : Rule := ⟨"区人民政府", .organize, "本级相关部门、镇人民政府和街道办事处开展保护、管理和利用相关具体工作"⟩
theorem rule_635aa00eeb3c_4 (e : Evidence) :
    review check_635aa00eeb3c_4 e = .missing ↔ gap check_635aa00eeb3c_4 e :=
  gap_iff check_635aa00eeb3c_4 e
example : tests check_635aa00eeb3c_4 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第三条（节选）　市和县（市、区）人民政府应当加强对养老服务工作的领导，
加强工作
-/
def check_289913d1a614_3 : Rule := ⟨"市和县（市、区）人民政府", .strengthen, "对养老服务工作的领导"⟩
theorem rule_289913d1a614_3 (e : Evidence) :
    review check_289913d1a614_3 e = .missing ↔ gap check_289913d1a614_3 e :=
  gap_iff check_289913d1a614_3 e
example : tests check_289913d1a614_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第二十三条（节选）　市和区、县(市)人民政府应当加强文明行为促进工作基础设施的规划、建设、管理和经费保障。
加强工作
-/
def check_77715e9478cf_23 : Rule := ⟨"市和区、县(市)人民政府", .strengthen, "文明行为促进工作基础设施的规划、建设、管理和经费保障"⟩
theorem rule_77715e9478cf_23 (e : Evidence) :
    review check_77715e9478cf_23 e = .missing ↔ gap check_77715e9478cf_23 e :=
  gap_iff check_77715e9478cf_23 e
example : tests check_77715e9478cf_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第十五条（节选）　市、县（市、区）人民政府应当加强对浙东唐诗之路文化资源所依存的山峦、河流、湖泊、森林、草地、湿地等自然环境和文物古迹、名镇古村等人文环境的保护，
加强工作
-/
def check_4f57cfc90048_15 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对浙东唐诗之路文化资源所依存的山峦、河流、湖泊、森林、草地、湿地等自然环境和文物古迹、名镇古村等人文环境的保护"⟩
theorem rule_4f57cfc90048_15 (e : Evidence) :
    review check_4f57cfc90048_15 e = .missing ↔ gap check_4f57cfc90048_15 e :=
  gap_iff check_4f57cfc90048_15 e
example : tests check_4f57cfc90048_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第十六条（节选）　市、县（市、区）人民政府应当加强对浙东唐诗之路物质文化资源的科学监测、抢救修缮和日常保养，
加强工作
-/
def check_4f57cfc90048_16 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对浙东唐诗之路物质文化资源的科学监测、抢救修缮和日常保养"⟩
theorem rule_4f57cfc90048_16 (e : Evidence) :
    review check_4f57cfc90048_16 e = .missing ↔ gap check_4f57cfc90048_16 e :=
  gap_iff check_4f57cfc90048_16 e
example : tests check_4f57cfc90048_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第二十二条（节选）　市、县（市、区）文化旅游主管部门以及社科联、文联、高等院校等机构应当加强浙东唐诗之路文化研究，
加强工作
-/
def check_4f57cfc90048_22 : Rule := ⟨"市、县（市、区）文化旅游主管部门以及社科联、文联、高等院校等机构", .strengthen, "浙东唐诗之路文化研究"⟩
theorem rule_4f57cfc90048_22 (e : Evidence) :
    review check_4f57cfc90048_22 e = .missing ↔ gap check_4f57cfc90048_22 e :=
  gap_iff check_4f57cfc90048_22 e
example : tests check_4f57cfc90048_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第二十三条（节选）　市、县（市、区）人民政府和有关主管部门应当加强浙东唐诗之路文化宣传工作，
加强工作
-/
def check_4f57cfc90048_23 : Rule := ⟨"市、县（市、区）人民政府和有关主管部门", .strengthen, "浙东唐诗之路文化宣传工作"⟩
theorem rule_4f57cfc90048_23 (e : Evidence) :
    review check_4f57cfc90048_23 e = .missing ↔ gap check_4f57cfc90048_23 e :=
  gap_iff check_4f57cfc90048_23 e
example : tests check_4f57cfc90048_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当加强浙东唐诗之路文化人才培养和引进，
加强工作
-/
def check_4f57cfc90048_28 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "浙东唐诗之路文化人才培养和引进"⟩
theorem rule_4f57cfc90048_28 (e : Evidence) :
    review check_4f57cfc90048_28 e = .missing ↔ gap check_4f57cfc90048_28 e :=
  gap_iff check_4f57cfc90048_28 e
example : tests check_4f57cfc90048_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c6a0e4e5300
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对电梯安全管理工作的领导，
加强工作
-/
def check_34aa106691ef_3 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对电梯安全管理工作的领导"⟩
theorem rule_34aa106691ef_3 (e : Evidence) :
    review check_34aa106691ef_3 e = .missing ↔ gap check_34aa106691ef_3 e :=
  gap_iff check_34aa106691ef_3 e
example : tests check_34aa106691ef_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当加强知识产权宣传、教育和培训，
加强工作
-/
def check_aeebc9a1b2d1_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "知识产权宣传、教育和培训"⟩
theorem rule_aeebc9a1b2d1_7 (e : Evidence) :
    review check_aeebc9a1b2d1_7 e = .missing ↔ gap check_aeebc9a1b2d1_7 e :=
  gap_iff check_aeebc9a1b2d1_7 e
example : tests check_aeebc9a1b2d1_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第二十二条（节选）　市、县（市、区）人民政府及其有关部门应当加强越剧艺术传播，
加强工作
-/
def check_da67583dbcee_22 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "越剧艺术传播"⟩
theorem rule_da67583dbcee_22 (e : Evidence) :
    review check_da67583dbcee_22 e = .missing ↔ gap check_da67583dbcee_22 e :=
  gap_iff check_da67583dbcee_22 e
example : tests check_da67583dbcee_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文节选
第二十条（节选）　市和县（市、区）人民政府应当加强对绍兴黄酒历史文化遗产的活化利用，
加强工作
-/
def check_6d4f9e0783da_20 : Rule := ⟨"市和县（市、区）人民政府", .strengthen, "对绍兴黄酒历史文化遗产的活化利用"⟩
theorem rule_6d4f9e0783da_20 (e : Evidence) :
    review check_6d4f9e0783da_20 e = .missing ↔ gap check_6d4f9e0783da_20 e :=
  gap_iff check_6d4f9e0783da_20 e
example : tests check_6d4f9e0783da_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
