import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第十五条（节选）　专门委员会和常务委员会工作机构进行立法调研，应当邀请有关的市人民代表大会代表参加。
邀请职责核对
-/
def check_9b09218cc756_15 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", .procedure, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_9b09218cc756_15 (e : Evidence) :
    review check_9b09218cc756_15 e = .met ↔ fulfilled check_9b09218cc756_15 e :=
  met_iff check_9b09218cc756_15 e
example : tests check_9b09218cc756_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第十七条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_9b09218cc756_17 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_9b09218cc756_17 (e : Evidence) :
    review check_9b09218cc756_17 e = .met ↔ fulfilled check_9b09218cc756_17 e :=
  met_iff check_9b09218cc756_17 e
example : tests check_9b09218cc756_17 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第三十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_9b09218cc756_33 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_9b09218cc756_33 (e : Evidence) :
    review check_9b09218cc756_33 e = .met ↔ fulfilled check_9b09218cc756_33 e :=
  met_iff check_9b09218cc756_33 e
example : tests check_9b09218cc756_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第七条（节选）　机关、企事业单位和新闻媒体应当加强城市绿化保护的宣传，
加强工作力度核对
-/
def check_76c62f684cd1_7 : Rule := ⟨"机关、企事业单位和新闻媒体", .strengthen, "加强", "城市绿化保护的宣传"⟩
theorem rule_76c62f684cd1_7 (e : Evidence) :
    review check_76c62f684cd1_7 e = .met ↔ fulfilled check_76c62f684cd1_7 e :=
  met_iff check_76c62f684cd1_7 e
example : tests check_76c62f684cd1_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第十七条（节选）　政府储备的土地，市、县（市、区）人民政府应当组织有关单位进行临时绿化。
组织职责核对
-/
def check_76c62f684cd1_17 : Rule := ⟨"政府储备的土地，市、县（市、区）人民政府", .coordination, "组织", "有关单位进行临时绿化"⟩
theorem rule_76c62f684cd1_17 (e : Evidence) :
    review check_76c62f684cd1_17 e = .met ↔ fulfilled check_76c62f684cd1_17 e :=
  met_iff check_76c62f684cd1_17 e
example : tests check_76c62f684cd1_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第十二条（节选）　易扬尘天气，环境卫生作业单位应当加大对运输车辆行驶路线的机扫及冲洗频次。
加强工作力度核对
-/
def check_ff0cf2901f4f_12 : Rule := ⟨"易扬尘天气，环境卫生作业单位", .strengthen, "加大", "对运输车辆行驶路线的机扫及冲洗频次"⟩
theorem rule_ff0cf2901f4f_12 (e : Evidence) :
    review check_ff0cf2901f4f_12 e = .met ↔ fulfilled check_ff0cf2901f4f_12 e :=
  met_iff check_ff0cf2901f4f_12 e
example : tests check_ff0cf2901f4f_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《金华市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
原文节选
第二十四条（节选）　为排放大气污染物的企业事业单位和其他生产经营者提供生产经营场所的出租人，应当配合负有大气环境保护监督管理职责的部门对出租场所内排放大气污染物的企业事业单位和其他生产经营者进行的监督检查。
配合职责核对
-/
def check_ff0cf2901f4f_24 : Rule := ⟨"为排放大气污染物的企业事业单位和其他生产经营者提供生产经营场所的出租人，", .assistance, "配合", "负有大气环境保护监督管理职责的部门对出租场所内排放大气污染物的企业事业单位和其他生产经营者进行的监督检查"⟩
theorem rule_ff0cf2901f4f_24 (e : Evidence) :
    review check_ff0cf2901f4f_24 e = .met ↔ fulfilled check_ff0cf2901f4f_24 e :=
  met_iff check_ff0cf2901f4f_24 e
example : tests check_ff0cf2901f4f_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第十九条（节选）　高等院校、社会科学研究机构等应当加强对红色资源的研究、阐释，
加强工作力度核对
-/
def check_c75a32c3a4b7_19 : Rule := ⟨"高等院校、社会科学研究机构等", .strengthen, "加强", "对红色资源的研究、阐释"⟩
theorem rule_c75a32c3a4b7_19 (e : Evidence) :
    review check_c75a32c3a4b7_19 e = .met ↔ fulfilled check_c75a32c3a4b7_19 e :=
  met_iff check_c75a32c3a4b7_19 e
example : tests check_c75a32c3a4b7_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第二十三条（节选）　发展和改革、经信等主管部门应当支持红色资源保护利用产业项目申请国家、省、市有关产业投资基金。
支持职责核对
-/
def check_c75a32c3a4b7_23 : Rule := ⟨"发展和改革、经信等主管部门", .assistance, "支持", "红色资源保护利用产业项目申请国家、省、市有关产业投资基金"⟩
theorem rule_c75a32c3a4b7_23 (e : Evidence) :
    review check_c75a32c3a4b7_23 e = .met ↔ fulfilled check_c75a32c3a4b7_23 e :=
  met_iff check_c75a32c3a4b7_23 e
example : tests check_c75a32c3a4b7_23 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第十四条（节选）　轨道交通运营单位应当推进信息化、数字化方式的运用，
推进职责核对
-/
def check_f0df844969d1_14 : Rule := ⟨"轨道交通运营单位", .promotion, "推进", "信息化、数字化方式的运用"⟩
theorem rule_f0df844969d1_14 (e : Evidence) :
    review check_f0df844969d1_14 e = .met ↔ fulfilled check_f0df844969d1_14 e :=
  met_iff check_f0df844969d1_14 e
example : tests check_f0df844969d1_14 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
