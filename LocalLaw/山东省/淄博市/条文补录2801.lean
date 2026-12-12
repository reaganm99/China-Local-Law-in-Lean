import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第七条（节选）　企业工会应当组织职工依法开展企业民主管理工作，
组织职责核对
-/
def check_450c1c9ee4cc_7 : Rule := ⟨"企业工会", .coordination, "组织", "职工依法开展企业民主管理工作"⟩
theorem rule_450c1c9ee4cc_7 (e : Evidence) :
    review check_450c1c9ee4cc_7 e = .met ↔ fulfilled check_450c1c9ee4cc_7 e :=
  met_iff check_450c1c9ee4cc_7 e
example : tests check_450c1c9ee4cc_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第三十一条（节选）　企业工会应当组织职工对企业实行厂务公开的情况进行民主监督。
组织职责核对
-/
def check_450c1c9ee4cc_31 : Rule := ⟨"企业工会", .coordination, "组织", "职工对企业实行厂务公开的情况进行民主监督"⟩
theorem rule_450c1c9ee4cc_31 (e : Evidence) :
    review check_450c1c9ee4cc_31 e = .met ↔ fulfilled check_450c1c9ee4cc_31 e :=
  met_iff check_450c1c9ee4cc_31 e
example : tests check_450c1c9ee4cc_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第九条（节选）　编制信息网络基础设施建设专项规划，应当征求通信业务经营者的意见。
征求职责核对
-/
def check_a29dac7b1305_9 : Rule := ⟨"编制信息网络基础设施建设专项规划，", .procedure, "征求", "通信业务经营者的意见"⟩
theorem rule_a29dac7b1305_9 (e : Evidence) :
    review check_a29dac7b1305_9 e = .met ↔ fulfilled check_a29dac7b1305_9 e :=
  met_iff check_a29dac7b1305_9 e
example : tests check_a29dac7b1305_9 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第二十六条（节选）　市、区县信息化主管部门应当统筹规划信息系统灾难备份建设，
统筹职责核对
-/
def check_a29dac7b1305_26 : Rule := ⟨"市、区县信息化主管部门", .coordination, "统筹", "规划信息系统灾难备份建设"⟩
theorem rule_a29dac7b1305_26 (e : Evidence) :
    review check_a29dac7b1305_26 e = .met ↔ fulfilled check_a29dac7b1305_26 e :=
  met_iff check_a29dac7b1305_26 e
example : tests check_a29dac7b1305_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第七条（节选）　市、区县人民政府及其有关部门、新闻媒体应当加强生态文明科普教育，
加强工作力度核对
-/
def check_4e77e667146b_7 : Rule := ⟨"市、区县人民政府及其有关部门、新闻媒体", .strengthen, "加强", "生态文明科普教育"⟩
theorem rule_4e77e667146b_7 (e : Evidence) :
    review check_4e77e667146b_7 e = .met ↔ fulfilled check_4e77e667146b_7 e :=
  met_iff check_4e77e667146b_7 e
example : tests check_4e77e667146b_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第十条（节选）　编制全域公园城市建设规划，应当统筹生态、生活、经济、安全需要，
统筹职责核对
-/
def check_4e77e667146b_10 : Rule := ⟨"编制全域公园城市建设规划，", .coordination, "统筹", "生态、生活、经济、安全需要"⟩
theorem rule_4e77e667146b_10 (e : Evidence) :
    review check_4e77e667146b_10 e = .met ↔ fulfilled check_4e77e667146b_10 e :=
  met_iff check_4e77e667146b_10 e
example : tests check_4e77e667146b_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第二十七条（节选）　住房城乡建设、交通运输部门应当推进城市快速通道建设，
推进职责核对
-/
def check_4e77e667146b_27 : Rule := ⟨"住房城乡建设、交通运输部门", .promotion, "推进", "城市快速通道建设"⟩
theorem rule_4e77e667146b_27 (e : Evidence) :
    review check_4e77e667146b_27 e = .met ↔ fulfilled check_4e77e667146b_27 e :=
  met_iff check_4e77e667146b_27 e
example : tests check_4e77e667146b_27 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第三十二条（节选）　市、区县人民政府应当引导市场主体发展生态产品深加工，
引导职责核对
-/
def check_4e77e667146b_32 : Rule := ⟨"市、区县人民政府", .promotion, "引导", "市场主体发展生态产品深加工"⟩
theorem rule_4e77e667146b_32 (e : Evidence) :
    review check_4e77e667146b_32 e = .met ↔ fulfilled check_4e77e667146b_32 e :=
  met_iff check_4e77e667146b_32 e
example : tests check_4e77e667146b_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第四十二条（节选）　住房城乡建设、文化和旅游、自然资源和规划等部门应当统筹历史文物保护和城市更新工作，
统筹职责核对
-/
def check_4e77e667146b_42 : Rule := ⟨"住房城乡建设、文化和旅游、自然资源和规划等部门", .coordination, "统筹", "历史文物保护和城市更新工作"⟩
theorem rule_4e77e667146b_42 (e : Evidence) :
    review check_4e77e667146b_42 e = .met ↔ fulfilled check_4e77e667146b_42 e :=
  met_iff check_4e77e667146b_42 e
example : tests check_4e77e667146b_42 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3aa5122b5
原文节选
第十五条（节选）　驾驶员、乘务员和调度员应当参加专业培训，
参加职责核对
-/
def check_84ff438e164a_15 : Rule := ⟨"驾驶员、乘务员和调度员", .procedure, "参加", "专业培训"⟩
theorem rule_84ff438e164a_15 (e : Evidence) :
    review check_84ff438e164a_15 e = .met ↔ fulfilled check_84ff438e164a_15 e :=
  met_iff check_84ff438e164a_15 e
example : tests check_84ff438e164a_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第十三条（节选）　产业化经营项目的管理，由项目建设单位负责区县农业综合开发机构应当加强指导和检查。
加强工作力度核对
-/
def check_214e34e24580_13 : Rule := ⟨"产业化经营项目的管理，由项目建设单位负责区县农业综合开发机构", .strengthen, "加强", "指导和检查"⟩
theorem rule_214e34e24580_13 (e : Evidence) :
    review check_214e34e24580_13 e = .met ↔ fulfilled check_214e34e24580_13 e :=
  met_iff check_214e34e24580_13 e
example : tests check_214e34e24580_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第三十七条（节选）　市、区县人民政府应当统筹地下综合管廊规划、建设和运营的管理工作。
统筹职责核对
-/
def check_c7fd25d443ef_37 : Rule := ⟨"市、区县人民政府", .coordination, "统筹", "地下综合管廊规划、建设和运营的管理工作"⟩
theorem rule_c7fd25d443ef_37 (e : Evidence) :
    review check_c7fd25d443ef_37 e = .met ↔ fulfilled check_c7fd25d443ef_37 e :=
  met_iff check_c7fd25d443ef_37 e
example : tests check_c7fd25d443ef_37 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第十条（节选）　广播、电视、报刊、网络等媒体应当加强老年人权益保障法律、法规和养老服务政策公益宣传，
加强工作力度核对
-/
def check_027ede070cb1_10 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "老年人权益保障法律、法规和养老服务政策公益宣传"⟩
theorem rule_027ede070cb1_10 (e : Evidence) :
    review check_027ede070cb1_10 e = .met ↔ fulfilled check_027ede070cb1_10 e :=
  met_iff check_027ede070cb1_10 e
example : tests check_027ede070cb1_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第二十二条（节选）　市、区县人民政府及其有关部门应当支持老年协会建设，
支持职责核对
-/
def check_027ede070cb1_22 : Rule := ⟨"市、区县人民政府及其有关部门", .assistance, "支持", "老年协会建设"⟩
theorem rule_027ede070cb1_22 (e : Evidence) :
    review check_027ede070cb1_22 e = .met ↔ fulfilled check_027ede070cb1_22 e :=
  met_iff check_027ede070cb1_22 e
example : tests check_027ede070cb1_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第二十九条（节选）　六十周岁以上的老年人患病住院的，其子女所在单位应当支持护理照料，
支持职责核对
-/
def check_027ede070cb1_29 : Rule := ⟨"六十周岁以上的老年人患病住院的，其子女所在单位", .assistance, "支持", "护理照料"⟩
theorem rule_027ede070cb1_29 (e : Evidence) :
    review check_027ede070cb1_29 e = .met ↔ fulfilled check_027ede070cb1_29 e :=
  met_iff check_027ede070cb1_29 e
example : tests check_027ede070cb1_29 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第六条（节选）　市、区县、镇人民政府和街道办事处应当加强宣传教育，
加强工作力度核对
-/
def check_a8d377d02356_6 : Rule := ⟨"市、区县、镇人民政府和街道办事处", .strengthen, "加强", "宣传教育"⟩
theorem rule_a8d377d02356_6 (e : Evidence) :
    review check_a8d377d02356_6 e = .met ↔ fulfilled check_a8d377d02356_6 e :=
  met_iff check_a8d377d02356_6 e
example : tests check_a8d377d02356_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第二十八条（节选）　报刊、广播、电视、网站等新闻媒体应当加强对志愿服务活动的宣传。
加强工作力度核对
-/
def check_f9c9473f78d8_28 : Rule := ⟨"报刊、广播、电视、网站等新闻媒体", .strengthen, "加强", "对志愿服务活动的宣传"⟩
theorem rule_f9c9473f78d8_28 (e : Evidence) :
    review check_f9c9473f78d8_28 e = .met ↔ fulfilled check_f9c9473f78d8_28 e :=
  met_iff check_f9c9473f78d8_28 e
example : tests check_f9c9473f78d8_28 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第六条（节选）　市、区县文物行政部门和有关部门以及新闻媒体应当加强对文物保护的宣传教育工作，
加强工作力度核对
-/
def check_da961abc1585_6 : Rule := ⟨"市、区县文物行政部门和有关部门以及新闻媒体", .strengthen, "加强", "对文物保护的宣传教育工作"⟩
theorem rule_da961abc1585_6 (e : Evidence) :
    review check_da961abc1585_6 e = .met ↔ fulfilled check_da961abc1585_6 e :=
  met_iff check_da961abc1585_6 e
example : tests check_da961abc1585_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第七条（节选）　市、区县人民政府及其有关部门应当鼓励支持有关单位加强水土保持科技成果转化和技术推广，
鼓励职责核对
-/
def check_24f50eb6686a_7 : Rule := ⟨"市、区县人民政府及其有关部门", .promotion, "鼓励", "支持有关单位加强水土保持科技成果转化和技术推广"⟩
theorem rule_24f50eb6686a_7 (e : Evidence) :
    review check_24f50eb6686a_7 e = .met ↔ fulfilled check_24f50eb6686a_7 e :=
  met_iff check_24f50eb6686a_7 e
example : tests check_24f50eb6686a_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第二十二条（节选）　在南部低山丘陵区，各级人民政府及其有关部门应当组织单位和个人以小流域为单元，
组织职责核对
-/
def check_24f50eb6686a_22 : Rule := ⟨"在南部低山丘陵区，各级人民政府及其有关部门", .coordination, "组织", "单位和个人以小流域为单元"⟩
theorem rule_24f50eb6686a_22 (e : Evidence) :
    review check_24f50eb6686a_22 e = .met ↔ fulfilled check_24f50eb6686a_22 e :=
  met_iff check_24f50eb6686a_22 e
example : tests check_24f50eb6686a_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第五条（节选）　市、区县人民政府应当鼓励节约和保护水资源。
鼓励职责核对
-/
def check_dc53312064fc_5 : Rule := ⟨"市、区县人民政府", .promotion, "鼓励", "节约和保护水资源"⟩
theorem rule_dc53312064fc_5 (e : Evidence) :
    review check_dc53312064fc_5 e = .met ↔ fulfilled check_dc53312064fc_5 e :=
  met_iff check_dc53312064fc_5 e
example : tests check_dc53312064fc_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第四十四条（节选）　市、区县人民政府应当鼓励实行分质用水，
鼓励职责核对
-/
def check_dc53312064fc_44 : Rule := ⟨"市、区县人民政府", .promotion, "鼓励", "实行分质用水"⟩
theorem rule_dc53312064fc_44 (e : Evidence) :
    review check_dc53312064fc_44 e = .met ↔ fulfilled check_dc53312064fc_44 e :=
  met_iff check_dc53312064fc_44 e
example : tests check_dc53312064fc_44 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第六十一条（节选）　对于设置站点的管道建设选线方案，自然资源和规划部门在审核时还应当征求住房城乡建设主管部门的意见。
征求职责核对
-/
def check_01e3bef050d1_61 : Rule := ⟨"对于设置站点的管道建设选线方案，自然资源和规划部门在审核时还", .procedure, "征求", "住房城乡建设主管部门的意见"⟩
theorem rule_01e3bef050d1_61 (e : Evidence) :
    review check_01e3bef050d1_61 e = .met ↔ fulfilled check_01e3bef050d1_61 e :=
  met_iff check_01e3bef050d1_61 e
example : tests check_01e3bef050d1_61 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市生活饮用水卫生监督管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712942ee37398a
原文节选
第六条（节选）　市、区县卫生健康主管部门以及有关部门、新闻媒体应当加强生活饮用水卫生安全宣传，
加强工作力度核对
-/
def check_7b057df54041_6 : Rule := ⟨"市、区县卫生健康主管部门以及有关部门、新闻媒体", .strengthen, "加强", "生活饮用水卫生安全宣传"⟩
theorem rule_7b057df54041_6 (e : Evidence) :
    review check_7b057df54041_6 e = .met ↔ fulfilled check_7b057df54041_6 e :=
  met_iff check_7b057df54041_6 e
example : tests check_7b057df54041_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第十一条（节选）　事关群众切身利益、可能引发影响社会稳定的重大改革举措出台、重大政策制定调整、重大项目建设、重大活动举办等事项，决策事项承办部门应当组织开展社会稳定风险评估，
组织开展职责核对
-/
def check_20d9fd2edc59_11 : Rule := ⟨"事关群众切身利益、可能引发影响社会稳定的重大改革举措出台、重大政策制定调整、重大项目建设、重大活动举办等事项，决策事项承办部门", .combined, "组织开展", "社会稳定风险评估"⟩
theorem rule_20d9fd2edc59_11 (e : Evidence) :
    review check_20d9fd2edc59_11 e = .met ↔ fulfilled check_20d9fd2edc59_11 e :=
  met_iff check_20d9fd2edc59_11 e
example : tests check_20d9fd2edc59_11 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第二十条（节选）　承担平安建设日常工作的机构应当统筹建立矛盾纠纷排查预警工作体系，
统筹职责核对
-/
def check_20d9fd2edc59_20 : Rule := ⟨"承担平安建设日常工作的机构", .coordination, "统筹", "建立矛盾纠纷排查预警工作体系"⟩
theorem rule_20d9fd2edc59_20 (e : Evidence) :
    review check_20d9fd2edc59_20 e = .met ↔ fulfilled check_20d9fd2edc59_20 e :=
  met_iff check_20d9fd2edc59_20 e
example : tests check_20d9fd2edc59_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第二十一条（节选）　村（居）民委员会应当配合落实网格化服务管理措施，
配合职责核对
-/
def check_20d9fd2edc59_21 : Rule := ⟨"村（居）民委员会", .assistance, "配合", "落实网格化服务管理措施"⟩
theorem rule_20d9fd2edc59_21 (e : Evidence) :
    review check_20d9fd2edc59_21 e = .met ↔ fulfilled check_20d9fd2edc59_21 e :=
  met_iff check_20d9fd2edc59_21 e
example : tests check_20d9fd2edc59_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第四十二条（节选）　承担平安建设日常工作的机构应当加强矛盾纠纷信息化平台推广应用，
加强工作力度核对
-/
def check_20d9fd2edc59_42 : Rule := ⟨"承担平安建设日常工作的机构", .strengthen, "加强", "矛盾纠纷信息化平台推广应用"⟩
theorem rule_20d9fd2edc59_42 (e : Evidence) :
    review check_20d9fd2edc59_42 e = .met ↔ fulfilled check_20d9fd2edc59_42 e :=
  met_iff check_20d9fd2edc59_42 e
example : tests check_20d9fd2edc59_42 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第十五条（节选）　市、区县人民政府应当支持陶瓷琉璃企业通过新建优质项目、实施技术改造、加大创新研发、推广品牌文化、拓展新兴市场等方式做大做强做优；
支持职责核对
-/
def check_d51f1da6bd51_15 : Rule := ⟨"市、区县人民政府", .assistance, "支持", "陶瓷琉璃企业通过新建优质项目、实施技术改造、加大创新研发、推广品牌文化、拓展新兴市场等方式做大做强做优"⟩
theorem rule_d51f1da6bd51_15 (e : Evidence) :
    review check_d51f1da6bd51_15 e = .met ↔ fulfilled check_d51f1da6bd51_15 e :=
  met_iff check_d51f1da6bd51_15 e
example : tests check_d51f1da6bd51_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第二十二条（节选）　市、区县人民政府应当强化资金保障，
加强工作力度核对
-/
def check_d51f1da6bd51_22 : Rule := ⟨"市、区县人民政府", .strengthen, "强化", "资金保障"⟩
theorem rule_d51f1da6bd51_22 (e : Evidence) :
    review check_d51f1da6bd51_22 e = .met ↔ fulfilled check_d51f1da6bd51_22 e :=
  met_iff check_d51f1da6bd51_22 e
example : tests check_d51f1da6bd51_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第十三条（节选）　市、区县人民政府应当强化服务业节水管理，
加强工作力度核对
-/
def check_1dbdd09f77f2_13 : Rule := ⟨"市、区县人民政府", .strengthen, "强化", "服务业节水管理"⟩
theorem rule_1dbdd09f77f2_13 (e : Evidence) :
    review check_1dbdd09f77f2_13 e = .met ↔ fulfilled check_1dbdd09f77f2_13 e :=
  met_iff check_1dbdd09f77f2_13 e
example : tests check_1dbdd09f77f2_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第十六条（节选）　市、区县人民政府和有关部门，应当组织开展黄河水资源节约集约利用宣传教育。
组织开展职责核对
-/
def check_1dbdd09f77f2_16 : Rule := ⟨"市、区县人民政府和有关部门，", .combined, "组织开展", "黄河水资源节约集约利用宣传教育"⟩
theorem rule_1dbdd09f77f2_16 (e : Evidence) :
    review check_1dbdd09f77f2_16 e = .met ↔ fulfilled check_1dbdd09f77f2_16 e :=
  met_iff check_1dbdd09f77f2_16 e
example : tests check_1dbdd09f77f2_16 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
