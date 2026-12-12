import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《营口市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019bf82b28287df8
原文节选
第十五条（节选）　市、县（市）区人民政府应当支持人才留乡返乡创新创业，
支持职责核对
-/
def check_cb17a89e187d_15 : Rule := ⟨"市、县（市）区人民政府", .assistance, "支持", "人才留乡返乡创新创业"⟩
theorem rule_cb17a89e187d_15 (e : Evidence) :
    review check_cb17a89e187d_15 e = .met ↔ fulfilled check_cb17a89e187d_15 e :=
  met_iff check_cb17a89e187d_15 e
example : tests check_cb17a89e187d_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第三十一条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0bcc604ae9f4_31 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0bcc604ae9f4_31 (e : Evidence) :
    review check_0bcc604ae9f4_31 e = .met ↔ fulfilled check_0bcc604ae9f4_31 e :=
  met_iff check_0bcc604ae9f4_31 e
example : tests check_0bcc604ae9f4_31 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第四十六条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_0bcc604ae9f4_46 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_0bcc604ae9f4_46 (e : Evidence) :
    review check_0bcc604ae9f4_46 e = .met ↔ fulfilled check_0bcc604ae9f4_46 e :=
  met_iff check_0bcc604ae9f4_46 e
example : tests check_0bcc604ae9f4_46 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第五十条（节选）　列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和法制工作委员会应当听取各方面的意见。
听取职责核对
-/
def check_0bcc604ae9f4_50 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，法制委员会、有关的专门委员会和法制工作委员会", .procedure, "听取", "各方面的意见"⟩
theorem rule_0bcc604ae9f4_50 (e : Evidence) :
    review check_0bcc604ae9f4_50 e = .met ↔ fulfilled check_0bcc604ae9f4_50 e :=
  met_iff check_0bcc604ae9f4_50 e
example : tests check_0bcc604ae9f4_50 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《营口市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf83752877ff1
原文节选
第十五条（节选）　市、县（市）区人民政府应当支持民营经济组织建设现代化产业体系，
支持职责核对
-/
def check_f29c50d73e8b_15 : Rule := ⟨"市、县（市）区人民政府", .assistance, "支持", "民营经济组织建设现代化产业体系"⟩
theorem rule_f29c50d73e8b_15 (e : Evidence) :
    review check_f29c50d73e8b_15 e = .met ↔ fulfilled check_f29c50d73e8b_15 e :=
  met_iff check_f29c50d73e8b_15 e
example : tests check_f29c50d73e8b_15 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第二十四条（节选）　市、县（市）区人民政府应当鼓励支持有条件的家政服务企业、物业服务企业、餐饮企业等参与提供居家养老服务，
鼓励职责核对
-/
def check_55da72512b7b_24 : Rule := ⟨"市、县（市）区人民政府", .promotion, "鼓励", "支持有条件的家政服务企业、物业服务企业、餐饮企业等参与提供居家养老服务"⟩
theorem rule_55da72512b7b_24 (e : Evidence) :
    review check_55da72512b7b_24 e = .met ↔ fulfilled check_55da72512b7b_24 e :=
  met_iff check_55da72512b7b_24 e
example : tests check_55da72512b7b_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第二十五条（节选）　市、县（市）区人民政府应当鼓励符合条件的养老服务机构按照养老机构服务内容和标准，
鼓励职责核对
-/
def check_55da72512b7b_25 : Rule := ⟨"市、县（市）区人民政府", .promotion, "鼓励", "符合条件的养老服务机构按照养老机构服务内容和标准"⟩
theorem rule_55da72512b7b_25 (e : Evidence) :
    review check_55da72512b7b_25 e = .met ↔ fulfilled check_55da72512b7b_25 e :=
  met_iff check_55da72512b7b_25 e
example : tests check_55da72512b7b_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第四十九条（节选）　市、县（市）区人民政府应当鼓励支持各类社会资本投资养老服务业，
鼓励职责核对
-/
def check_55da72512b7b_49 : Rule := ⟨"市、县（市）区人民政府", .promotion, "鼓励", "支持各类社会资本投资养老服务业"⟩
theorem rule_55da72512b7b_49 (e : Evidence) :
    review check_55da72512b7b_49 e = .met ↔ fulfilled check_55da72512b7b_49 e :=
  met_iff check_55da72512b7b_49 e
example : tests check_55da72512b7b_49 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第五十一条（节选）　市、县（市）区人民政府应当鼓励支持市场主体建设智能感知、安全监护、健康管理等智慧养老社区服务信息系统，
鼓励职责核对
-/
def check_55da72512b7b_51 : Rule := ⟨"市、县（市）区人民政府", .promotion, "鼓励", "支持市场主体建设智能感知、安全监护、健康管理等智慧养老社区服务信息系统"⟩
theorem rule_55da72512b7b_51 (e : Evidence) :
    review check_55da72512b7b_51 e = .met ↔ fulfilled check_55da72512b7b_51 e :=
  met_iff check_55da72512b7b_51 e
example : tests check_55da72512b7b_51 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《营口市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d710a22c229d7
原文节选
第五十二条（节选）　市、县（市）区人民政府应当鼓励和支持行业组织和市场主体发展旅居养老服务，
鼓励支持职责核对
-/
def check_55da72512b7b_52 : Rule := ⟨"市、县（市）区人民政府", .combined, "鼓励和支持", "行业组织和市场主体发展旅居养老服务"⟩
theorem rule_55da72512b7b_52 (e : Evidence) :
    review check_55da72512b7b_52 e = .met ↔ fulfilled check_55da72512b7b_52 e :=
  met_iff check_55da72512b7b_52 e
example : tests check_55da72512b7b_52 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第八条（节选）　机关、社会团体、学校、新闻媒体、基层群众性自治组织等，应当加强大气环境保护宣传和教育，
加强工作力度核对
-/
def check_326ad5b7b7fa_8 : Rule := ⟨"机关、社会团体、学校、新闻媒体、基层群众性自治组织等，", .strengthen, "加强", "大气环境保护宣传和教育"⟩
theorem rule_326ad5b7b7fa_8 (e : Evidence) :
    review check_326ad5b7b7fa_8 e = .met ↔ fulfilled check_326ad5b7b7fa_8 e :=
  met_iff check_326ad5b7b7fa_8 e
example : tests check_326ad5b7b7fa_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第四条（节选）　居民委员会（社区）、村民委员会应当协助各级人民政府做好河流水污染防治相关工作。
协助职责核对
-/
def check_9fe317f3f6e9_4 : Rule := ⟨"居民委员会（社区）、村民委员会", .assistance, "协助", "各级人民政府做好河流水污染防治相关工作"⟩
theorem rule_9fe317f3f6e9_4 (e : Evidence) :
    review check_9fe317f3f6e9_4 e = .met ↔ fulfilled check_9fe317f3f6e9_4 e :=
  met_iff check_9fe317f3f6e9_4 e
example : tests check_9fe317f3f6e9_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《营口市河流水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181983198da01983f8cef515a43
原文节选
第十条（节选）　机关、社会团体、学校、新闻媒体、基层群众性自治组织，应当加强水环境保护宣传和教育，
加强工作力度核对
-/
def check_9fe317f3f6e9_10 : Rule := ⟨"机关、社会团体、学校、新闻媒体、基层群众性自治组织，", .strengthen, "加强", "水环境保护宣传和教育"⟩
theorem rule_9fe317f3f6e9_10 (e : Evidence) :
    review check_9fe317f3f6e9_10 e = .met ↔ fulfilled check_9fe317f3f6e9_10 e :=
  met_iff check_9fe317f3f6e9_10 e
example : tests check_9fe317f3f6e9_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
