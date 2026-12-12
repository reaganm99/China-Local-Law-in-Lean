import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《咸阳市促进中医药发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa29b4a52d12
原文节选
第十六条（节选）　卫生健康、人力资源和社会保障等主管部门应当支持我市省级名中医等申报国医大师、全国名中医、岐黄学者。
支持职责核对
-/
def check_40391aadfa6d_16 : Rule := ⟨"卫生健康、人力资源和社会保障等主管部门", .assistance, "支持", "我市省级名中医等申报国医大师、全国名中医、岐黄学者"⟩
theorem rule_40391aadfa6d_16 (e : Evidence) :
    review check_40391aadfa6d_16 e = .met ↔ fulfilled check_40391aadfa6d_16 e :=
  met_iff check_40391aadfa6d_16 e
example : tests check_40391aadfa6d_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第十一条（节选）　在制定相关科技成果转化规划、年度计划和编制项目指南时应当听取相关行业、企业的意见。
听取职责核对
-/
def check_736701d5a470_11 : Rule := ⟨"在制定相关科技成果转化规划、年度计划和编制项目指南时", .procedure, "听取", "相关行业、企业的意见"⟩
theorem rule_736701d5a470_11 (e : Evidence) :
    review check_736701d5a470_11 e = .met ↔ fulfilled check_736701d5a470_11 e :=
  met_iff check_736701d5a470_11 e
example : tests check_736701d5a470_11 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第十八条（节选）　市、县（市、区）人民政府科技成果转化有关部门应当支持中试基地的建设，
支持职责核对
-/
def check_736701d5a470_18 : Rule := ⟨"市、县（市、区）人民政府科技成果转化有关部门", .assistance, "支持", "中试基地的建设"⟩
theorem rule_736701d5a470_18 (e : Evidence) :
    review check_736701d5a470_18 e = .met ↔ fulfilled check_736701d5a470_18 e :=
  met_iff check_736701d5a470_18 e
example : tests check_736701d5a470_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第三十一条（节选）　市、县（市、区）人民政府及其有关部门应当推动技术经理人、技术经纪人等科技成果转化专业人才队伍建设。
推动职责核对
-/
def check_736701d5a470_31 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .promotion, "推动", "技术经理人、技术经纪人等科技成果转化专业人才队伍建设"⟩
theorem rule_736701d5a470_31 (e : Evidence) :
    review check_736701d5a470_31 e = .met ↔ fulfilled check_736701d5a470_31 e :=
  met_iff check_736701d5a470_31 e
example : tests check_736701d5a470_31 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《咸阳市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914ee6ddb62726
原文节选
第四十三条（节选）　市中级人民法院和市人民检察院应当加大知识产权司法保护力度，
加强工作力度核对
-/
def check_736701d5a470_43 : Rule := ⟨"市中级人民法院和市人民检察院", .strengthen, "加大", "知识产权司法保护力度"⟩
theorem rule_736701d5a470_43 (e : Evidence) :
    review check_736701d5a470_43 e = .met ↔ fulfilled check_736701d5a470_43 e :=
  met_iff check_736701d5a470_43 e
example : tests check_736701d5a470_43 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第十五条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_6cb0dcf265d9_15 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_6cb0dcf265d9_15 (e : Evidence) :
    review check_6cb0dcf265d9_15 e = .met ↔ fulfilled check_6cb0dcf265d9_15 e :=
  met_iff check_6cb0dcf265d9_15 e
example : tests check_6cb0dcf265d9_15 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第二十七条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_6cb0dcf265d9_27 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_6cb0dcf265d9_27 (e : Evidence) :
    review check_6cb0dcf265d9_27 e = .met ↔ fulfilled check_6cb0dcf265d9_27 e :=
  met_iff check_6cb0dcf265d9_27 e
example : tests check_6cb0dcf265d9_27 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第五十二条（节选）　市人民代表大会有关的专门委员会、常务委员会有关的工作委员会和办公室应当督促立法规划、立法计划的落实。
督促职责核对
-/
def check_6cb0dcf265d9_52 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会有关的工作委员会和办公室", .procedure, "督促", "立法规划、立法计划的落实"⟩
theorem rule_6cb0dcf265d9_52 (e : Evidence) :
    review check_6cb0dcf265d9_52 e = .met ↔ fulfilled check_6cb0dcf265d9_52 e :=
  met_iff check_6cb0dcf265d9_52 e
example : tests check_6cb0dcf265d9_52 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第四条（节选）　镇人民政府、街道办事处应当组织本辖区内的养犬人做好犬狂犬病强制免疫工作，
组织职责核对
-/
def check_8c3326efec32_4 : Rule := ⟨"镇人民政府、街道办事处", .coordination, "组织", "本辖区内的养犬人做好犬狂犬病强制免疫工作"⟩
theorem rule_8c3326efec32_4 (e : Evidence) :
    review check_8c3326efec32_4 e = .met ↔ fulfilled check_8c3326efec32_4 e :=
  met_iff check_8c3326efec32_4 e
example : tests check_8c3326efec32_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第三条（节选）　防治大气污染，应当加强对燃煤、工业、移动源、扬尘、农业等大气污染的综合防治，
加强工作力度核对
-/
def check_56768805f4ca_3 : Rule := ⟨"防治大气污染，", .strengthen, "加强", "对燃煤、工业、移动源、扬尘、农业等大气污染的综合防治"⟩
theorem rule_56768805f4ca_3 (e : Evidence) :
    review check_56768805f4ca_3 e = .met ↔ fulfilled check_56768805f4ca_3 e :=
  met_iff check_56768805f4ca_3 e
example : tests check_56768805f4ca_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第二十九条（节选）　市、县（市、区）工业和信息化主管部门应当加大工业企业生产季节性调控力度，
加强工作力度核对
-/
def check_56768805f4ca_29 : Rule := ⟨"市、县（市、区）工业和信息化主管部门", .strengthen, "加大", "工业企业生产季节性调控力度"⟩
theorem rule_56768805f4ca_29 (e : Evidence) :
    review check_56768805f4ca_29 e = .met ↔ fulfilled check_56768805f4ca_29 e :=
  met_iff check_56768805f4ca_29 e
example : tests check_56768805f4ca_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《咸阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bb9b16c344b
原文节选
第十六条（节选）　市、县（市、区）人民政府及其有关部门组织编制国土空间规划，应当统筹考虑减少生活垃圾产生量、促进生活垃圾资源化利用和无害化处理。
统筹职责核对
-/
def check_ae5fe15a34b6_16 : Rule := ⟨"市、县（市、区）人民政府及其有关部门组织编制国土空间规划，", .coordination, "统筹", "考虑减少生活垃圾产生量、促进生活垃圾资源化利用和无害化处理"⟩
theorem rule_ae5fe15a34b6_16 (e : Evidence) :
    review check_ae5fe15a34b6_16 e = .met ↔ fulfilled check_ae5fe15a34b6_16 e :=
  met_iff check_ae5fe15a34b6_16 e
example : tests check_ae5fe15a34b6_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《咸阳市秸秆露天焚烧管理和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64b8bf4343c
原文节选
第十条（节选）　市、县（市、区）人民政府及其农业农村等有关主管部门应当组织推广秸秆综合利用先进适用技术，
组织职责核对
-/
def check_c3614a2155ae_10 : Rule := ⟨"市、县（市、区）人民政府及其农业农村等有关主管部门", .coordination, "组织", "推广秸秆综合利用先进适用技术"⟩
theorem rule_c3614a2155ae_10 (e : Evidence) :
    review check_c3614a2155ae_10 e = .met ↔ fulfilled check_c3614a2155ae_10 e :=
  met_iff check_c3614a2155ae_10 e
example : tests check_c3614a2155ae_10 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
