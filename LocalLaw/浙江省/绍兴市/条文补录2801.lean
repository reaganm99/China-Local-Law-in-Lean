import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第三十三条（节选）　市人民政府应当统筹规划古城的合理利用，
统筹职责核对
-/
def check_d94837381a7b_33 : Rule := ⟨"市人民政府", .coordination, "统筹", "规划古城的合理利用"⟩
theorem rule_d94837381a7b_33 (e : Evidence) :
    review check_d94837381a7b_33 e = .met ↔ fulfilled check_d94837381a7b_33 e :=
  met_iff check_d94837381a7b_33 e
example : tests check_d94837381a7b_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第十二条（节选）　专门委员会和常务委员会工作机构开展立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_1d643f0b43b8_12 : Rule := ⟨"专门委员会和常务委员会工作机构开展立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_1d643f0b43b8_12 (e : Evidence) :
    review check_1d643f0b43b8_12 e = .met ↔ fulfilled check_1d643f0b43b8_12 e :=
  met_iff check_1d643f0b43b8_12 e
example : tests check_1d643f0b43b8_12 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第十四条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_1d643f0b43b8_14 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_1d643f0b43b8_14 (e : Evidence) :
    review check_1d643f0b43b8_14 e = .met ↔ fulfilled check_1d643f0b43b8_14 e :=
  met_iff check_1d643f0b43b8_14 e
example : tests check_1d643f0b43b8_14 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第三十一条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_1d643f0b43b8_31 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_1d643f0b43b8_31 (e : Evidence) :
    review check_1d643f0b43b8_31 e = .met ↔ fulfilled check_1d643f0b43b8_31 e :=
  met_iff check_1d643f0b43b8_31 e
example : tests check_1d643f0b43b8_31 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281080bb50e2
原文节选
第三十二条（节选）　常务委员会会议审议地方性法规案，应当邀请有关的市人民代表大会代表列席会议；
邀请职责核对
-/
def check_1d643f0b43b8_32 : Rule := ⟨"常务委员会会议审议地方性法规案，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_1d643f0b43b8_32 (e : Evidence) :
    review check_1d643f0b43b8_32 e = .met ↔ fulfilled check_1d643f0b43b8_32 e :=
  met_iff check_1d643f0b43b8_32 e
example : tests check_1d643f0b43b8_32 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e9207a4d07437
原文节选
第十九条（节选）　对列入保护名录的古镇、古村、古街等运河聚落进行保护修缮以及环境风貌综合整治的，区人民政府应当加强评估论证、有序组织实施，
加强工作力度核对
-/
def check_635aa00eeb3c_19 : Rule := ⟨"对列入保护名录的古镇、古村、古街等运河聚落进行保护修缮以及环境风貌综合整治的，区人民政府", .strengthen, "加强", "评估论证、有序组织实施"⟩
theorem rule_635aa00eeb3c_19 (e : Evidence) :
    review check_635aa00eeb3c_19 e = .met ↔ fulfilled check_635aa00eeb3c_19 e :=
  met_iff check_635aa00eeb3c_19 e
example : tests check_635aa00eeb3c_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0ba561f1b52
原文节选
第二十九条（节选）　老年人患病住院期间，赡养人、扶养人所在单位应当支持其护理照料老年人，
支持职责核对
-/
def check_289913d1a614_29 : Rule := ⟨"老年人患病住院期间，赡养人、扶养人所在单位", .assistance, "支持", "其护理照料老年人"⟩
theorem rule_289913d1a614_29 (e : Evidence) :
    review check_289913d1a614_29 e = .met ↔ fulfilled check_289913d1a614_29 e :=
  met_iff check_289913d1a614_29 e
example : tests check_289913d1a614_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第二十二条（节选）　市和区、县(市)人民政府应当推进诚信体系建设，
推进职责核对
-/
def check_77715e9478cf_22 : Rule := ⟨"市和区、县(市)人民政府", .promotion, "推进", "诚信体系建设"⟩
theorem rule_77715e9478cf_22 (e : Evidence) :
    review check_77715e9478cf_22 e = .met ↔ fulfilled check_77715e9478cf_22 e :=
  met_iff check_77715e9478cf_22 e
example : tests check_77715e9478cf_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f18c17287
原文节选
第二十六条（节选）　市和区、县（市）教育行政主管部门应当推进文明校园建设，
推进职责核对
-/
def check_77715e9478cf_26 : Rule := ⟨"市和区、县（市）教育行政主管部门", .promotion, "推进", "文明校园建设"⟩
theorem rule_77715e9478cf_26 (e : Evidence) :
    review check_77715e9478cf_26 e = .met ↔ fulfilled check_77715e9478cf_26 e :=
  met_iff check_77715e9478cf_26 e
example : tests check_77715e9478cf_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当统筹推进浙东唐诗之路文化设施完善、研究创作、传播交流，
统筹推进职责核对
-/
def check_4f57cfc90048_21 : Rule := ⟨"市、县（市、区）人民政府", .combined, "统筹推进", "浙东唐诗之路文化设施完善、研究创作、传播交流"⟩
theorem rule_4f57cfc90048_21 (e : Evidence) :
    review check_4f57cfc90048_21 e = .met ↔ fulfilled check_4f57cfc90048_21 e :=
  met_iff check_4f57cfc90048_21 e
example : tests check_4f57cfc90048_21 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当推进重点旅游景区提升工程，
推进职责核对
-/
def check_4f57cfc90048_25 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "重点旅游景区提升工程"⟩
theorem rule_4f57cfc90048_25 (e : Evidence) :
    review check_4f57cfc90048_25 e = .met ↔ fulfilled check_4f57cfc90048_25 e :=
  met_iff check_4f57cfc90048_25 e
example : tests check_4f57cfc90048_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴市浙东唐诗之路文化资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ea0a731477a
原文节选
第二十六条（节选）　历史文化名城应当加强对浙东唐诗之路文化相关的空间尺度、历史形态的保护和管理，
加强工作力度核对
-/
def check_4f57cfc90048_26 : Rule := ⟨"历史文化名城", .strengthen, "加强", "对浙东唐诗之路文化相关的空间尺度、历史形态的保护和管理"⟩
theorem rule_4f57cfc90048_26 (e : Evidence) :
    review check_4f57cfc90048_26 e = .met ↔ fulfilled check_4f57cfc90048_26 e :=
  met_iff check_4f57cfc90048_26 e
example : tests check_4f57cfc90048_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第六条（节选）　本市应当加强知识产权保护和促进体系建设，
加强工作力度核对
-/
def check_aeebc9a1b2d1_6 : Rule := ⟨"本市", .strengthen, "加强", "知识产权保护和促进体系建设"⟩
theorem rule_aeebc9a1b2d1_6 (e : Evidence) :
    review check_aeebc9a1b2d1_6 e = .met ↔ fulfilled check_aeebc9a1b2d1_6 e :=
  met_iff check_aeebc9a1b2d1_6 e
example : tests check_aeebc9a1b2d1_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第十七条（节选）　市、县（市、区）人民政府应当推动建立企业主导、政府引导、社会参与、产学研相结合的创新体系，
推动职责核对
-/
def check_aeebc9a1b2d1_17 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推动", "建立企业主导、政府引导、社会参与、产学研相结合的创新体系"⟩
theorem rule_aeebc9a1b2d1_17 (e : Evidence) :
    review check_aeebc9a1b2d1_17 e = .met ↔ fulfilled check_aeebc9a1b2d1_17 e :=
  met_iff check_aeebc9a1b2d1_17 e
example : tests check_aeebc9a1b2d1_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b914dc8c14388
原文节选
第二十九条（节选）　市、县（市、区）人民政府及其有关部门应当支持知识产权保护公共服务平台的规划和建设。
支持职责核对
-/
def check_aeebc9a1b2d1_29 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .assistance, "支持", "知识产权保护公共服务平台的规划和建设"⟩
theorem rule_aeebc9a1b2d1_29 (e : Evidence) :
    review check_aeebc9a1b2d1_29 e = .met ↔ fulfilled check_aeebc9a1b2d1_29 e :=
  met_iff check_aeebc9a1b2d1_29 e
example : tests check_aeebc9a1b2d1_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第十六条（节选）　市、县（市、区）人民政府及其文化旅游主管部门应当推动体制机制创新，
推动职责核对
-/
def check_da67583dbcee_16 : Rule := ⟨"市、县（市、区）人民政府及其文化旅游主管部门", .promotion, "推动", "体制机制创新"⟩
theorem rule_da67583dbcee_16 (e : Evidence) :
    review check_da67583dbcee_16 e = .met ↔ fulfilled check_da67583dbcee_16 e :=
  met_iff check_da67583dbcee_16 e
example : tests check_da67583dbcee_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴市越剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f1a0d49b4353
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其有关部门应当推动越剧与相关产业融合，
推动职责核对
-/
def check_da67583dbcee_21 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .promotion, "推动", "越剧与相关产业融合"⟩
theorem rule_da67583dbcee_21 (e : Evidence) :
    review check_da67583dbcee_21 e = .met ↔ fulfilled check_da67583dbcee_21 e :=
  met_iff check_da67583dbcee_21 e
example : tests check_da67583dbcee_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴老字号保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965795959156c3
原文节选
第十五条（节选）　市场监督管理部门、商务主管部门应当引导绍兴老字号市场主体，
引导职责核对
-/
def check_bb72ebc40a63_15 : Rule := ⟨"市场监督管理部门、商务主管部门", .promotion, "引导", "绍兴老字号市场主体"⟩
theorem rule_bb72ebc40a63_15 (e : Evidence) :
    review check_bb72ebc40a63_15 e = .met ↔ fulfilled check_bb72ebc40a63_15 e :=
  met_iff check_bb72ebc40a63_15 e
example : tests check_bb72ebc40a63_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文节选
第二十一条（节选）　每年农历立冬所在周为绍兴黄酒周，市和县（市、区）人民政府应当组织开展宣传活动。
组织开展职责核对
-/
def check_6d4f9e0783da_21 : Rule := ⟨"每年农历立冬所在周为绍兴黄酒周，市和县（市、区）人民政府", .combined, "组织开展", "宣传活动"⟩
theorem rule_6d4f9e0783da_21 (e : Evidence) :
    review check_6d4f9e0783da_21 e = .met ↔ fulfilled check_6d4f9e0783da_21 e :=
  met_iff check_6d4f9e0783da_21 e
example : tests check_6d4f9e0783da_21 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《绍兴黄酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ef7dcd04bbd
原文节选
第二十二条（节选）　市和县（市、区）人民政府应当支持有条件的高等院校和中职学校加强黄酒相关专业学科建设，
支持职责核对
-/
def check_6d4f9e0783da_22 : Rule := ⟨"市和县（市、区）人民政府", .assistance, "支持", "有条件的高等院校和中职学校加强黄酒相关专业学科建设"⟩
theorem rule_6d4f9e0783da_22 (e : Evidence) :
    review check_6d4f9e0783da_22 e = .met ↔ fulfilled check_6d4f9e0783da_22 e :=
  met_iff check_6d4f9e0783da_22 e
example : tests check_6d4f9e0783da_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
