import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《广西壮族自治区专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4f69623fc
原文节选
第十九条（节选）　专利管理部门以及县级以上人民政府有关部门应当加强专利保护工作，
加强工作力度核对
-/
def check_eff5ff5e8164_19 : Rule := ⟨"专利管理部门以及县级以上人民政府有关部门", .strengthen, "加强", "专利保护工作"⟩
theorem rule_eff5ff5e8164_19 (e : Evidence) :
    review check_eff5ff5e8164_19 e = .met ↔ fulfilled check_eff5ff5e8164_19 e :=
  met_iff check_eff5ff5e8164_19 e
example : tests check_eff5ff5e8164_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bb874be56a4
原文节选
第十五条（节选）　县级以上人民政府及其有关部门应当推进人力资源市场开放合作，
推进职责核对
-/
def check_9384ca51bc0b_15 : Rule := ⟨"县级以上人民政府及其有关部门", .promotion, "推进", "人力资源市场开放合作"⟩
theorem rule_9384ca51bc0b_15 (e : Evidence) :
    review check_9384ca51bc0b_15 e = .met ↔ fulfilled check_9384ca51bc0b_15 e :=
  met_iff check_9384ca51bc0b_15 e
example : tests check_9384ca51bc0b_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第三条（节选）　自治区人民政府和六堡茶产区设区的市、县级人民政府（以下简称六堡茶产区人民政府）应当加强对六堡茶发展工作的领导，
加强工作力度核对
-/
def check_8100787380ef_3 : Rule := ⟨"自治区人民政府和六堡茶产区设区的市、县级人民政府（以下简称六堡茶产区人民政府）", .strengthen, "加强", "对六堡茶发展工作的领导"⟩
theorem rule_8100787380ef_3 (e : Evidence) :
    review check_8100787380ef_3 e = .met ↔ fulfilled check_8100787380ef_3 e :=
  met_iff check_8100787380ef_3 e
example : tests check_8100787380ef_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区六堡茶发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b00b152a97ae3
原文节选
第二十三条（节选）　自治区人民政府和六堡茶产区人民政府应当统筹安排资金，
统筹职责核对
-/
def check_8100787380ef_23 : Rule := ⟨"自治区人民政府和六堡茶产区人民政府", .coordination, "统筹", "安排资金"⟩
theorem rule_8100787380ef_23 (e : Evidence) :
    review check_8100787380ef_23 e = .met ↔ fulfilled check_8100787380ef_23 e :=
  met_iff check_8100787380ef_23 e
example : tests check_8100787380ef_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d3e2674b2ab4
原文节选
第二十三条（节选）　各级人民政府应当加强以政府推广为主导的公益性农业机械化技术推广体系建设，
加强工作力度核对
-/
def check_b059cde410f3_23 : Rule := ⟨"各级人民政府", .strengthen, "加强", "以政府推广为主导的公益性农业机械化技术推广体系建设"⟩
theorem rule_b059cde410f3_23 (e : Evidence) :
    review check_b059cde410f3_23 e = .met ↔ fulfilled check_b059cde410f3_23 e :=
  met_iff check_b059cde410f3_23 e
example : tests check_b059cde410f3_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754fb295a81f76
原文节选
第二十一条（节选）　自治区人民政府地方金融监督管理部门应当统筹建立自治区统一的地方金融监督管理平台，
统筹职责核对
-/
def check_5d3eb1b531dd_21 : Rule := ⟨"自治区人民政府地方金融监督管理部门", .coordination, "统筹", "建立自治区统一的地方金融监督管理平台"⟩
theorem rule_5d3eb1b531dd_21 (e : Evidence) :
    review check_5d3eb1b531dd_21 e = .met ↔ fulfilled check_5d3eb1b531dd_21 e :=
  met_iff check_5d3eb1b531dd_21 e
example : tests check_5d3eb1b531dd_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017ba0b8e5d45078
原文节选
第四十二条（节选）　城市管理综合执法部门应当加强执法队伍规范化、制度化建设和管理，
加强工作力度核对
-/
def check_168518b7c9d2_42 : Rule := ⟨"城市管理综合执法部门", .strengthen, "加强", "执法队伍规范化、制度化建设和管理"⟩
theorem rule_168518b7c9d2_42 (e : Evidence) :
    review check_168518b7c9d2_42 e = .met ↔ fulfilled check_168518b7c9d2_42 e :=
  met_iff check_168518b7c9d2_42 e
example : tests check_168518b7c9d2_42 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed50019e30bc3
原文节选
第十二条（节选）　县级以上红十字会应当加强红十字青少年工作，
加强工作力度核对
-/
def check_bedbd3cbe742_12 : Rule := ⟨"县级以上红十字会", .strengthen, "加强", "红十字青少年工作"⟩
theorem rule_bedbd3cbe742_12 (e : Evidence) :
    review check_bedbd3cbe742_12 e = .met ↔ fulfilled check_bedbd3cbe742_12 e :=
  met_iff check_bedbd3cbe742_12 e
example : tests check_bedbd3cbe742_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb14a2cfa6145
原文节选
第二十二条（节选）　县级以上人民政府应当加强对雷电灾害防御工作的领导，
加强工作力度核对
-/
def check_9444dac13ef7_22 : Rule := ⟨"县级以上人民政府", .strengthen, "加强", "对雷电灾害防御工作的领导"⟩
theorem rule_9444dac13ef7_22 (e : Evidence) :
    review check_9444dac13ef7_22 e = .met ↔ fulfilled check_9444dac13ef7_22 e :=
  met_iff check_9444dac13ef7_22 e
example : tests check_9444dac13ef7_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第三条（节选）　县级以上人民政府应当加强对气象灾害防御工作的组织、领导和协调，
加强工作力度核对
-/
def check_9f0c7729a1d4_3 : Rule := ⟨"县级以上人民政府", .strengthen, "加强", "对气象灾害防御工作的组织、领导和协调"⟩
theorem rule_9f0c7729a1d4_3 (e : Evidence) :
    review check_9f0c7729a1d4_3 e = .met ↔ fulfilled check_9f0c7729a1d4_3 e :=
  met_iff check_9f0c7729a1d4_3 e
example : tests check_9f0c7729a1d4_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第五条（节选）　县级以上人民政府和有关部门应当推进气象科学技术能力现代化，
推进职责核对
-/
def check_9f0c7729a1d4_5 : Rule := ⟨"县级以上人民政府和有关部门", .promotion, "推进", "气象科学技术能力现代化"⟩
theorem rule_9f0c7729a1d4_5 (e : Evidence) :
    review check_9f0c7729a1d4_5 e = .met ↔ fulfilled check_9f0c7729a1d4_5 e :=
  met_iff check_9f0c7729a1d4_5 e
example : tests check_9f0c7729a1d4_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d3dd4133b00c2
原文节选
第十三条（节选）　发展改革、自然资源、住房城乡建设、交通运输、通信等有关部门和单位应当会同气象主管机构科学规划城市通风廊道，
会同职责核对
-/
def check_9f0c7729a1d4_13 : Rule := ⟨"发展改革、自然资源、住房城乡建设、交通运输、通信等有关部门和单位", .coordination, "会同", "气象主管机构科学规划城市通风廊道"⟩
theorem rule_9f0c7729a1d4_13 (e : Evidence) :
    review check_9f0c7729a1d4_13 e = .met ↔ fulfilled check_9f0c7729a1d4_13 e :=
  met_iff check_9f0c7729a1d4_13 e
example : tests check_9f0c7729a1d4_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c7932cd017c92bdf834462c
原文节选
第三十条（节选）　各级人民政府及其有关部门应当加强法治乡村建设，
加强工作力度核对
-/
def check_577d70d66d58_30 : Rule := ⟨"各级人民政府及其有关部门", .strengthen, "加强", "法治乡村建设"⟩
theorem rule_577d70d66d58_30 (e : Evidence) :
    review check_577d70d66d58_30 e = .met ↔ fulfilled check_577d70d66d58_30 e :=
  met_iff check_577d70d66d58_30 e
example : tests check_577d70d66d58_30 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e9e41f5482
原文节选
第五十二条（节选）　消费者权益保护委员会应当强化服务意识，
加强工作力度核对
-/
def check_806d2f66e240_52 : Rule := ⟨"消费者权益保护委员会", .strengthen, "强化", "服务意识"⟩
theorem rule_806d2f66e240_52 (e : Evidence) :
    review check_806d2f66e240_52 e = .met ↔ fulfilled check_806d2f66e240_52 e :=
  met_iff check_806d2f66e240_52 e
example : tests check_806d2f66e240_52 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第三十一条（节选）　县级以上人民政府应当统筹经济社会发展和科技创新人才储备，
统筹职责核对
-/
def check_54b7a84fb807_31 : Rule := ⟨"县级以上人民政府", .coordination, "统筹", "经济社会发展和科技创新人才储备"⟩
theorem rule_54b7a84fb807_31 (e : Evidence) :
    review check_54b7a84fb807_31 e = .met ↔ fulfilled check_54b7a84fb807_31 e :=
  met_iff check_54b7a84fb807_31 e
example : tests check_54b7a84fb807_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181eaeec8e906cf
原文节选
第五十三条（节选）　县级以上人民政府应当加强社会发展领域科技创新，
加强工作力度核对
-/
def check_54b7a84fb807_53 : Rule := ⟨"县级以上人民政府", .strengthen, "加强", "社会发展领域科技创新"⟩
theorem rule_54b7a84fb807_53 (e : Evidence) :
    review check_54b7a84fb807_53 e = .met ↔ fulfilled check_54b7a84fb807_53 e :=
  met_iff check_54b7a84fb807_53 e
example : tests check_54b7a84fb807_53 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
原文节选
第三十二条（节选）　县级以上人民政府应当鼓励和支持重要建设工程，
鼓励支持职责核对
-/
def check_1bc0869c33b6_32 : Rule := ⟨"县级以上人民政府", .combined, "鼓励和支持", "重要建设工程"⟩
theorem rule_1bc0869c33b6_32 (e : Evidence) :
    review check_1bc0869c33b6_32 e = .met ↔ fulfilled check_1bc0869c33b6_32 e :=
  met_iff check_1bc0869c33b6_32 e
example : tests check_1bc0869c33b6_32 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb4b372ae1
原文节选
第四十四条（节选）　县级以上人民政府应当加强非物质文化遗产保护人才队伍建设，
加强工作力度核对
-/
def check_f7666d3403b1_44 : Rule := ⟨"县级以上人民政府", .strengthen, "加强", "非物质文化遗产保护人才队伍建设"⟩
theorem rule_f7666d3403b1_44 (e : Evidence) :
    review check_f7666d3403b1_44 e = .met ↔ fulfilled check_f7666d3403b1_44 e :=
  met_iff check_f7666d3403b1_44 e
example : tests check_f7666d3403b1_44 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第四条（节选）　鼓励、支持企业事业单位和社会工作服务机构等社会组织，以及未成年人事务社会工作者、志愿者等个人参与预防未成年人犯罪工作，相关部门应当加强指导和监督。
加强工作力度核对
-/
def check_7fb4ee274020_4 : Rule := ⟨"鼓励、支持企业事业单位和社会工作服务机构等社会组织，以及未成年人事务社会工作者、志愿者等个人参与预防未成年人犯罪工作，相关部门", .strengthen, "加强", "指导和监督"⟩
theorem rule_7fb4ee274020_4 (e : Evidence) :
    review check_7fb4ee274020_4 e = .met ↔ fulfilled check_7fb4ee274020_4 e :=
  met_iff check_7fb4ee274020_4 e
example : tests check_7fb4ee274020_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
