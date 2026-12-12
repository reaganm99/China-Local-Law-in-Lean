import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当协同推动跨区域、跨部门合作，
协同职责核对
-/
def check_f1694e5fcd24_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .coordination, "协同", "推动跨区域、跨部门合作"⟩
theorem rule_f1694e5fcd24_7 (e : Evidence) :
    review check_f1694e5fcd24_7 e = .met ↔ fulfilled check_f1694e5fcd24_7 e :=
  met_iff check_f1694e5fcd24_7 e
example : tests check_f1694e5fcd24_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉安市“井冈山”农产品区域公用品牌促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd0da62ef1834
原文节选
第十六条（节选）　市、县（市、区）人民政府及其有关部门应当推动科技创新和产业创新融合，
推动职责核对
-/
def check_f1694e5fcd24_16 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .promotion, "推动", "科技创新和产业创新融合"⟩
theorem rule_f1694e5fcd24_16 (e : Evidence) :
    review check_f1694e5fcd24_16 e = .met ↔ fulfilled check_f1694e5fcd24_16 e :=
  met_iff check_f1694e5fcd24_16 e
example : tests check_f1694e5fcd24_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉安市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a07925f70924
原文节选
第十二条（节选）　使用资金应当加强绩效管理和财会监督、审计监督，
加强工作力度核对
-/
def check_eae65785ef36_12 : Rule := ⟨"使用资金", .strengthen, "加强", "绩效管理和财会监督、审计监督"⟩
theorem rule_eae65785ef36_12 (e : Evidence) :
    review check_eae65785ef36_12 e = .met ↔ fulfilled check_eae65785ef36_12 e :=
  met_iff check_eae65785ef36_12 e
example : tests check_eae65785ef36_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第十条（节选）　各级人民政府及其有关部门、新闻媒体应当加强水库水质保护的宣传教育，
加强工作力度核对
-/
def check_63b72d68c5c6_10 : Rule := ⟨"各级人民政府及其有关部门、新闻媒体", .strengthen, "加强", "水库水质保护的宣传教育"⟩
theorem rule_63b72d68c5c6_10 (e : Evidence) :
    review check_63b72d68c5c6_10 e = .met ↔ fulfilled check_63b72d68c5c6_10 e :=
  met_iff check_63b72d68c5c6_10 e
example : tests check_63b72d68c5c6_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉安市水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177dd6190a867fa
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当推进市县河库保护管理地理信息系统平台建设，
推进职责核对
-/
def check_63b72d68c5c6_32 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推进", "市县河库保护管理地理信息系统平台建设"⟩
theorem rule_63b72d68c5c6_32 (e : Evidence) :
    review check_63b72d68c5c6_32 e = .met ↔ fulfilled check_63b72d68c5c6_32 e :=
  met_iff check_63b72d68c5c6_32 e
example : tests check_63b72d68c5c6_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第十三条（节选）　编制和调整立法规划项目库和年度立法计划，应当征求省人民代表大会常务委员会法制工作机构的意见，
征求职责核对
-/
def check_66c67b599b06_13 : Rule := ⟨"编制和调整立法规划项目库和年度立法计划，", .procedure, "征求", "省人民代表大会常务委员会法制工作机构的意见"⟩
theorem rule_66c67b599b06_13 (e : Evidence) :
    review check_66c67b599b06_13 e = .met ↔ fulfilled check_66c67b599b06_13 e :=
  met_iff check_66c67b599b06_13 e
example : tests check_66c67b599b06_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第十六条（节选）　有关的专门委员会和常务委员会工作机构组织起草的地方性法规草案，应当征求市人民政府和其他有关机关、组织的意见。
征求职责核对
-/
def check_66c67b599b06_16 : Rule := ⟨"有关的专门委员会和常务委员会工作机构组织起草的地方性法规草案，", .procedure, "征求", "市人民政府和其他有关机关、组织的意见"⟩
theorem rule_66c67b599b06_16 (e : Evidence) :
    review check_66c67b599b06_16 e = .met ↔ fulfilled check_66c67b599b06_16 e :=
  met_iff check_66c67b599b06_16 e
example : tests check_66c67b599b06_16 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第二十四条（节选）　审议时，提案人应当派人听取意见，
派员职责核对
-/
def check_66c67b599b06_24 : Rule := ⟨"审议时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_66c67b599b06_24 (e : Evidence) :
    review check_66c67b599b06_24 e = .met ↔ fulfilled check_66c67b599b06_24 e :=
  met_iff check_66c67b599b06_24 e
example : tests check_66c67b599b06_24 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
原文节选
第三十七条（节选）　常务委员会审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议，
邀请职责核对
-/
def check_66c67b599b06_37 : Rule := ⟨"常务委员会审议地方性法规案时，", .procedure, "邀请", "有关的市人民代表大会代表列席会议"⟩
theorem rule_66c67b599b06_37 (e : Evidence) :
    review check_66c67b599b06_37 e = .met ↔ fulfilled check_66c67b599b06_37 e :=
  met_iff check_66c67b599b06_37 e
example : tests check_66c67b599b06_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
