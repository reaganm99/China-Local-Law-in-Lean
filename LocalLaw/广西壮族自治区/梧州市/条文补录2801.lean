import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文节选
第七条（节选）　物业服务企业、住宅小区管理单位应当协助乡镇人民政府、街道办事处和居（村）民委员会做好本居住区养犬管理工作，
协助职责核对
-/
def check_de6a1a24cc7b_7 : Rule := ⟨"物业服务企业、住宅小区管理单位", .assistance, "协助", "乡镇人民政府、街道办事处和居（村）民委员会做好本居住区养犬管理工作"⟩
theorem rule_de6a1a24cc7b_7 (e : Evidence) :
    review check_de6a1a24cc7b_7 e = .met ↔ fulfilled check_de6a1a24cc7b_7 e :=
  met_iff check_de6a1a24cc7b_7 e
example : tests check_de6a1a24cc7b_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文节选
第九条（节选）　报刊、广播、电视、网站等新闻媒体应当加强依法文明养犬公益宣传教育。
加强工作力度核对
-/
def check_de6a1a24cc7b_9 : Rule := ⟨"报刊、广播、电视、网站等新闻媒体", .strengthen, "加强", "依法文明养犬公益宣传教育"⟩
theorem rule_de6a1a24cc7b_9 (e : Evidence) :
    review check_de6a1a24cc7b_9 e = .met ↔ fulfilled check_de6a1a24cc7b_9 e :=
  met_iff check_de6a1a24cc7b_9 e
example : tests check_de6a1a24cc7b_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第六条（节选）　市、县（市、区）人民政府市容和环境卫生行政主管部门应当加强市容和环境卫生管理法律法规和相关知识的宣传教育。
加强工作力度核对
-/
def check_51a243f639ad_6 : Rule := ⟨"市、县（市、区）人民政府市容和环境卫生行政主管部门", .strengthen, "加强", "市容和环境卫生管理法律法规和相关知识的宣传教育"⟩
theorem rule_51a243f639ad_6 (e : Evidence) :
    review check_51a243f639ad_6 e = .met ↔ fulfilled check_51a243f639ad_6 e :=
  met_iff check_51a243f639ad_6 e
example : tests check_51a243f639ad_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第八条（节选）　市、县（市、区）人民政府发展改革部门应当统筹推进社会信用体系建设，
统筹推进职责核对
-/
def check_1e87e22ea954_8 : Rule := ⟨"市、县（市、区）人民政府发展改革部门", .combined, "统筹推进", "社会信用体系建设"⟩
theorem rule_1e87e22ea954_8 (e : Evidence) :
    review check_1e87e22ea954_8 e = .met ↔ fulfilled check_1e87e22ea954_8 e :=
  met_iff check_1e87e22ea954_8 e
example : tests check_1e87e22ea954_8 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第十八条（节选）　市、县（市、区）人民政府农业农村、生态环境、自然资源、住房城乡建设、城市管理、林业等部门以及乡镇人民政府、街道办事处应当推动村庄规划和建设，
推动职责核对
-/
def check_1e87e22ea954_18 : Rule := ⟨"市、县（市、区）人民政府农业农村、生态环境、自然资源、住房城乡建设、城市管理、林业等部门以及乡镇人民政府、街道办事处", .promotion, "推动", "村庄规划和建设"⟩
theorem rule_1e87e22ea954_18 (e : Evidence) :
    review check_1e87e22ea954_18 e = .met ↔ fulfilled check_1e87e22ea954_18 e :=
  met_iff check_1e87e22ea954_18 e
example : tests check_1e87e22ea954_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第十五条（节选）　市、县（市、区）人民政府应当推动文化旅游与传统制造业、现代产业融合发展，
推动职责核对
-/
def check_45404e6a94eb_15 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推动", "文化旅游与传统制造业、现代产业融合发展"⟩
theorem rule_45404e6a94eb_15 (e : Evidence) :
    review check_45404e6a94eb_15 e = .met ↔ fulfilled check_45404e6a94eb_15 e :=
  met_iff check_45404e6a94eb_15 e
example : tests check_45404e6a94eb_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第十六条（节选）　市、县（市、区）人民政府应当推进六堡茶国家地理标志保护示范区建设，
推进职责核对
-/
def check_45404e6a94eb_16 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "六堡茶国家地理标志保护示范区建设"⟩
theorem rule_45404e6a94eb_16 (e : Evidence) :
    review check_45404e6a94eb_16 e = .met ↔ fulfilled check_45404e6a94eb_16 e :=
  met_iff check_45404e6a94eb_16 e
example : tests check_45404e6a94eb_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第二十三条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_611093d40eb6_23 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_611093d40eb6_23 (e : Evidence) :
    review check_611093d40eb6_23 e = .met ↔ fulfilled check_611093d40eb6_23 e :=
  met_iff check_611093d40eb6_23 e
example : tests check_611093d40eb6_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第三十六条（节选）　常务委员会会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_611093d40eb6_36 : Rule := ⟨"常务委员会会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_611093d40eb6_36 (e : Evidence) :
    review check_611093d40eb6_36 e = .met ↔ fulfilled check_611093d40eb6_36 e :=
  met_iff check_611093d40eb6_36 e
example : tests check_611093d40eb6_36 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第十八条（节选）　梧州市、藤县人民政府文化、体育、教育等主管部门应当鼓励和支持高等学校、职业学校、科研机构、狮舞团队、行业专家开展藤县狮舞理论研究、学术交流和流派传承，
鼓励支持职责核对
-/
def check_e83b47643908_18 : Rule := ⟨"梧州市、藤县人民政府文化、体育、教育等主管部门", .combined, "鼓励和支持", "高等学校、职业学校、科研机构、狮舞团队、行业专家开展藤县狮舞理论研究、学术交流和流派传承"⟩
theorem rule_e83b47643908_18 (e : Evidence) :
    review check_e83b47643908_18 e = .met ↔ fulfilled check_e83b47643908_18 e :=
  met_iff check_e83b47643908_18 e
example : tests check_e83b47643908_18 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
