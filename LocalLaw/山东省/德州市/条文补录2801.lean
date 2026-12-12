import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第六条（节选）　市、乐陵市人民政府及有关部门以及广播、电视、报刊、互联网等媒体应当加强乐陵金丝小枣的宣传推介，
加强工作力度核对
-/
def check_44f21b9e8bee_6 : Rule := ⟨"市、乐陵市人民政府及有关部门以及广播、电视、报刊、互联网等媒体", .strengthen, "加强", "乐陵金丝小枣的宣传推介"⟩
theorem rule_44f21b9e8bee_6 (e : Evidence) :
    review check_44f21b9e8bee_6 e = .met ↔ fulfilled check_44f21b9e8bee_6 e :=
  met_iff check_44f21b9e8bee_6 e
example : tests check_44f21b9e8bee_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第八条（节选）　各级人民政府和有关部门以及新闻媒体应当加强优化营商环境的法律、法规、规章和政策措施的宣传，
加强工作力度核对
-/
def check_8c5dca763ec2_8 : Rule := ⟨"各级人民政府和有关部门以及新闻媒体", .strengthen, "加强", "优化营商环境的法律、法规、规章和政策措施的宣传"⟩
theorem rule_8c5dca763ec2_8 (e : Evidence) :
    review check_8c5dca763ec2_8 e = .met ↔ fulfilled check_8c5dca763ec2_8 e :=
  met_iff check_8c5dca763ec2_8 e
example : tests check_8c5dca763ec2_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第十条（节选）　市、县（市、区）人民政府有关部门应当加大反不正当竞争执法力度，
加强工作力度核对
-/
def check_8c5dca763ec2_10 : Rule := ⟨"市、县（市、区）人民政府有关部门", .strengthen, "加大", "反不正当竞争执法力度"⟩
theorem rule_8c5dca763ec2_10 (e : Evidence) :
    review check_8c5dca763ec2_10 e = .met ↔ fulfilled check_8c5dca763ec2_10 e :=
  met_iff check_8c5dca763ec2_10 e
example : tests check_8c5dca763ec2_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第十五条（节选）　市、县(市、区)人民政府及其有关部门应当引导支持金融机构和地方金融组织在依法合规、风险可控的基础上创新金融产品，
引导职责核对
-/
def check_8c5dca763ec2_15 : Rule := ⟨"市、县(市、区)人民政府及其有关部门", .promotion, "引导", "支持金融机构和地方金融组织在依法合规、风险可控的基础上创新金融产品"⟩
theorem rule_8c5dca763ec2_15 (e : Evidence) :
    review check_8c5dca763ec2_15 e = .met ↔ fulfilled check_8c5dca763ec2_15 e :=
  met_iff check_8c5dca763ec2_15 e
example : tests check_8c5dca763ec2_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当组织有关部门完善调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制，
组织职责核对
-/
def check_8c5dca763ec2_39 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "有关部门完善调解、仲裁、行政裁决、行政复议、诉讼等有机衔接、相互协调的多元化纠纷解决机制"⟩
theorem rule_8c5dca763ec2_39 (e : Evidence) :
    review check_8c5dca763ec2_39 e = .met ↔ fulfilled check_8c5dca763ec2_39 e :=
  met_iff check_8c5dca763ec2_39 e
example : tests check_8c5dca763ec2_39 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第四十四条（节选）　市、县（市、区）人民政府及其有关部门应当推进社会信用体系建设，
推进职责核对
-/
def check_8c5dca763ec2_44 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .promotion, "推进", "社会信用体系建设"⟩
theorem rule_8c5dca763ec2_44 (e : Evidence) :
    review check_8c5dca763ec2_44 e = .met ↔ fulfilled check_8c5dca763ec2_44 e :=
  met_iff check_8c5dca763ec2_44 e
example : tests check_8c5dca763ec2_44 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第二十四条（节选）　国家全民健身日、省全民健身月、市全民健身周期间，市、县（市、区）人民政府及其体育主管部门和其他有关部门应当加强全民健身宣传，
加强工作力度核对
-/
def check_01a8c92a13f5_24 : Rule := ⟨"国家全民健身日、省全民健身月、市全民健身周期间，市、县（市、区）人民政府及其体育主管部门和其他有关部门", .strengthen, "加强", "全民健身宣传"⟩
theorem rule_01a8c92a13f5_24 (e : Evidence) :
    review check_01a8c92a13f5_24 e = .met ↔ fulfilled check_01a8c92a13f5_24 e :=
  met_iff check_01a8c92a13f5_24 e
example : tests check_01a8c92a13f5_24 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第二十三条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_36473c9b213a_23 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_36473c9b213a_23 (e : Evidence) :
    review check_36473c9b213a_23 e = .met ↔ fulfilled check_36473c9b213a_23 e :=
  met_iff check_36473c9b213a_23 e
example : tests check_36473c9b213a_23 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第三十六条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_36473c9b213a_36 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_36473c9b213a_36 (e : Evidence) :
    review check_36473c9b213a_36 e = .met ↔ fulfilled check_36473c9b213a_36 e :=
  met_iff check_36473c9b213a_36 e
example : tests check_36473c9b213a_36 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第六条（节选）　机关、企业事业单位、新闻媒体等应当加强绿化法律法规和绿化科学知识的宣传教育，
加强工作力度核对
-/
def check_fc2b1d646032_6 : Rule := ⟨"机关、企业事业单位、新闻媒体等", .strengthen, "加强", "绿化法律法规和绿化科学知识的宣传教育"⟩
theorem rule_fc2b1d646032_6 (e : Evidence) :
    review check_fc2b1d646032_6 e = .met ↔ fulfilled check_fc2b1d646032_6 e :=
  met_iff check_fc2b1d646032_6 e
example : tests check_fc2b1d646032_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第十二条（节选）　城市绿化应当加大市树、市花推广保护力度，
加强工作力度核对
-/
def check_fc2b1d646032_12 : Rule := ⟨"城市绿化", .strengthen, "加大", "市树、市花推广保护力度"⟩
theorem rule_fc2b1d646032_12 (e : Evidence) :
    review check_fc2b1d646032_12 e = .met ↔ fulfilled check_fc2b1d646032_12 e :=
  met_iff check_fc2b1d646032_12 e
example : tests check_fc2b1d646032_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第十六条（节选）　市、大运河沿线县（区）人民政府及其有关部门应当指导保护责任人履行保护责任，
指导职责核对
-/
def check_c277aa3a10cc_16 : Rule := ⟨"市、大运河沿线县（区）人民政府及其有关部门", .assistance, "指导", "保护责任人履行保护责任"⟩
theorem rule_c277aa3a10cc_16 (e : Evidence) :
    review check_c277aa3a10cc_16 e = .met ↔ fulfilled check_c277aa3a10cc_16 e :=
  met_iff check_c277aa3a10cc_16 e
example : tests check_c277aa3a10cc_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed8c63d364b3f
原文节选
第十八条（节选）　发展改革部门确定和调整管道燃气销售价格，应当征求管道燃气用户、管道燃气经营企业和有关方面的意见。
征求职责核对
-/
def check_02cc5790fb53_18 : Rule := ⟨"发展改革部门确定和调整管道燃气销售价格，", .procedure, "征求", "管道燃气用户、管道燃气经营企业和有关方面的意见"⟩
theorem rule_02cc5790fb53_18 (e : Evidence) :
    review check_02cc5790fb53_18 e = .met ↔ fulfilled check_02cc5790fb53_18 e :=
  met_iff check_02cc5790fb53_18 e
example : tests check_02cc5790fb53_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02423e3be6aa4
原文节选
第二十条（节选）　市、县（市、区）人民政府应当统筹安排建设城乡生活垃圾收集、运输、处理设施，
统筹职责核对
-/
def check_5258097beab7_20 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "安排建设城乡生活垃圾收集、运输、处理设施"⟩
theorem rule_5258097beab7_20 (e : Evidence) :
    review check_5258097beab7_20 e = .met ↔ fulfilled check_5258097beab7_20 e :=
  met_iff check_5258097beab7_20 e
example : tests check_5258097beab7_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第六条（节选）　市、县（市、区）人民政府应当统筹本行政区域内粮食生产发展，
统筹职责核对
-/
def check_26e356267ebd_6 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "统筹", "本行政区域内粮食生产发展"⟩
theorem rule_26e356267ebd_6 (e : Evidence) :
    review check_26e356267ebd_6 e = .met ↔ fulfilled check_26e356267ebd_6 e :=
  met_iff check_26e356267ebd_6 e
example : tests check_26e356267ebd_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
