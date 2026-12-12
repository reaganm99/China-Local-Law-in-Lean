import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《贵阳市健康医疗大数据应用发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d4510f76a0
原文节选
第二十五条（节选）　各级人民政府、卫生健康主管部门、街道办事处应当加强人才队伍建设，
加强工作力度核对
-/
def check_704c7a13bc7c_25 : Rule := ⟨"各级人民政府、卫生健康主管部门、街道办事处", .strengthen, "加强", "人才队伍建设"⟩
theorem rule_704c7a13bc7c_25 (e : Evidence) :
    review check_704c7a13bc7c_25 e = .met ↔ fulfilled check_704c7a13bc7c_25 e :=
  met_iff check_704c7a13bc7c_25 e
example : tests check_704c7a13bc7c_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第八条（节选）　县、乡镇国土空间总体规划和村庄规划应当统筹考虑农村生产生活需要，
统筹职责核对
-/
def check_bb6772669a0f_8 : Rule := ⟨"县、乡镇国土空间总体规划和村庄规划", .coordination, "统筹", "考虑农村生产生活需要"⟩
theorem rule_bb6772669a0f_8 (e : Evidence) :
    review check_bb6772669a0f_8 e = .met ↔ fulfilled check_bb6772669a0f_8 e :=
  met_iff check_bb6772669a0f_8 e
example : tests check_bb6772669a0f_8 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第十二条（节选）　水务主管部门应当加强对南明河河道有关水工程设施的日常巡查，
加强工作力度核对
-/
def check_2ff558437581_12 : Rule := ⟨"水务主管部门", .strengthen, "加强", "对南明河河道有关水工程设施的日常巡查"⟩
theorem rule_2ff558437581_12 (e : Evidence) :
    review check_2ff558437581_12 e = .met ↔ fulfilled check_2ff558437581_12 e :=
  met_iff check_2ff558437581_12 e
example : tests check_2ff558437581_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第二十六条（节选）　文化和旅游、生态环境、水务、市场监管、农业农村、自然资源和规划等主管部门以及相关乡镇人民政府、街道办事处，应当加强对临水乡村旅游的规划和监督管理，
加强工作力度核对
-/
def check_2ff558437581_26 : Rule := ⟨"文化和旅游、生态环境、水务、市场监管、农业农村、自然资源和规划等主管部门以及相关乡镇人民政府、街道办事处，", .strengthen, "加强", "对临水乡村旅游的规划和监督管理"⟩
theorem rule_2ff558437581_26 (e : Evidence) :
    review check_2ff558437581_26 e = .met ↔ fulfilled check_2ff558437581_26 e :=
  met_iff check_2ff558437581_26 e
example : tests check_2ff558437581_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第二十条（节选）　生态环境、自然资源和规划、水务等主管部门应当加强监督管理和指导。
加强工作力度核对
-/
def check_6af9e89ced0c_20 : Rule := ⟨"生态环境、自然资源和规划、水务等主管部门", .strengthen, "加强", "监督管理和指导"⟩
theorem rule_6af9e89ced0c_20 (e : Evidence) :
    review check_6af9e89ced0c_20 e = .met ↔ fulfilled check_6af9e89ced0c_20 e :=
  met_iff check_6af9e89ced0c_20 e
example : tests check_6af9e89ced0c_20 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第二十九条（节选）　有关专门委员会审议法规案，应当邀请法制委员会、其他有关专门委员会、法制工作机构参加。
邀请职责核对
-/
def check_01f462d4213f_29 : Rule := ⟨"有关专门委员会审议法规案，", .procedure, "邀请", "法制委员会、其他有关专门委员会、法制工作机构参加"⟩
theorem rule_01f462d4213f_29 (e : Evidence) :
    review check_01f462d4213f_29 e = .met ↔ fulfilled check_01f462d4213f_29 e :=
  met_iff check_01f462d4213f_29 e
example : tests check_01f462d4213f_29 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第四十四条（节选）　市人民代表大会及其常务委员会审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_01f462d4213f_44 : Rule := ⟨"市人民代表大会及其常务委员会审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_01f462d4213f_44 (e : Evidence) :
    review check_01f462d4213f_44 e = .met ↔ fulfilled check_01f462d4213f_44 e :=
  met_iff check_01f462d4213f_44 e
example : tests check_01f462d4213f_44 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第四条（节选）　县级以上人民政府相关部门、街道办事处、居（村）委会应当协同做好城乡规划管理工作。
协同职责核对
-/
def check_134f0ac6503e_4 : Rule := ⟨"县级以上人民政府相关部门、街道办事处、居（村）委会", .coordination, "协同", "做好城乡规划管理工作"⟩
theorem rule_134f0ac6503e_4 (e : Evidence) :
    review check_134f0ac6503e_4 e = .met ↔ fulfilled check_134f0ac6503e_4 e :=
  met_iff check_134f0ac6503e_4 e
example : tests check_134f0ac6503e_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市市政设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d109d07103
原文节选
第十条（节选）　市政设施主管部门应当参加市政设施建设竣工验收。
参加职责核对
-/
def check_4af20b95db40_10 : Rule := ⟨"市政设施主管部门", .procedure, "参加", "市政设施建设竣工验收"⟩
theorem rule_4af20b95db40_10 (e : Evidence) :
    review check_4af20b95db40_10 e = .met ↔ fulfilled check_4af20b95db40_10 e :=
  met_iff check_4af20b95db40_10 e
example : tests check_4af20b95db40_10 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c490df3363e
原文节选
第三十九条（节选）　县级以上人民政府及其有关部门应当推动城乡基层社会治理数字化，
推动职责核对
-/
def check_db32acbd181b_39 : Rule := ⟨"县级以上人民政府及其有关部门", .promotion, "推动", "城乡基层社会治理数字化"⟩
theorem rule_db32acbd181b_39 (e : Evidence) :
    review check_db32acbd181b_39 e = .met ↔ fulfilled check_db32acbd181b_39 e :=
  met_iff check_db32acbd181b_39 e
example : tests check_db32acbd181b_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市残疾人保障规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d390777690
原文节选
第十九条（节选）　残疾人教育、文化、康复等建设项目的无障碍设施规划设计方案，县级以上人民政府城乡规划主管部门应当征求同级残疾人联合会的意见。
征求职责核对
-/
def check_064d3b7bbd89_19 : Rule := ⟨"残疾人教育、文化、康复等建设项目的无障碍设施规划设计方案，县级以上人民政府城乡规划主管部门", .procedure, "征求", "同级残疾人联合会的意见"⟩
theorem rule_064d3b7bbd89_19 (e : Evidence) :
    review check_064d3b7bbd89_19 e = .met ↔ fulfilled check_064d3b7bbd89_19 e :=
  met_iff check_064d3b7bbd89_19 e
example : tests check_064d3b7bbd89_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第二十九条（节选）　燃气自管供气单位，应当加强燃气安全管理，
加强工作力度核对
-/
def check_2daf069caf0e_29 : Rule := ⟨"燃气自管供气单位，", .strengthen, "加强", "燃气安全管理"⟩
theorem rule_2daf069caf0e_29 (e : Evidence) :
    review check_2daf069caf0e_29 e = .met ↔ fulfilled check_2daf069caf0e_29 e :=
  met_iff check_2daf069caf0e_29 e
example : tests check_2daf069caf0e_29 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d3f429769e
原文节选
第十八条（节选）　民政、人力资源社会保障、卫生健康、教育、体育等主管部门应当组织人员进入戒毒康复场所和社会化戒毒康复站，
组织职责核对
-/
def check_454554ce01c4_18 : Rule := ⟨"民政、人力资源社会保障、卫生健康、教育、体育等主管部门", .coordination, "组织", "人员进入戒毒康复场所和社会化戒毒康复站"⟩
theorem rule_454554ce01c4_18 (e : Evidence) :
    review check_454554ce01c4_18 e = .met ↔ fulfilled check_454554ce01c4_18 e :=
  met_iff check_454554ce01c4_18 e
example : tests check_454554ce01c4_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第七条（节选）　各级人民政府及其林业、园林绿化等有关主管部门和新闻媒体单位，应当加大绿化宣传，
加强工作力度核对
-/
def check_43158a6b936e_7 : Rule := ⟨"各级人民政府及其林业、园林绿化等有关主管部门和新闻媒体单位，", .strengthen, "加大", "绿化宣传"⟩
theorem rule_43158a6b936e_7 (e : Evidence) :
    review check_43158a6b936e_7 e = .met ↔ fulfilled check_43158a6b936e_7 e :=
  met_iff check_43158a6b936e_7 e
example : tests check_43158a6b936e_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第五条（节选）　街道办事处应当促进精神文明建设，
促进职责核对
-/
def check_84d00649208b_5 : Rule := ⟨"街道办事处", .promotion, "促进", "精神文明建设"⟩
theorem rule_84d00649208b_5 (e : Evidence) :
    review check_84d00649208b_5 e = .met ↔ fulfilled check_84d00649208b_5 e :=
  met_iff check_84d00649208b_5 e
example : tests check_84d00649208b_5 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第十六条（节选）　街道办事处应当配合有关职能部门建立健全社区养老、婴幼儿照护、基础教育、卫生健康、劳动就业、社会保障、医疗保障等服务体系，
配合职责核对
-/
def check_84d00649208b_16 : Rule := ⟨"街道办事处", .assistance, "配合", "有关职能部门建立健全社区养老、婴幼儿照护、基础教育、卫生健康、劳动就业、社会保障、医疗保障等服务体系"⟩
theorem rule_84d00649208b_16 (e : Evidence) :
    review check_84d00649208b_16 e = .met ↔ fulfilled check_84d00649208b_16 e :=
  met_iff check_84d00649208b_16 e
example : tests check_84d00649208b_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第二十二条（节选）　县级人民政府和街道办事处应当推进城市管理的标准化、规范化建设，
推进职责核对
-/
def check_84d00649208b_22 : Rule := ⟨"县级人民政府和街道办事处", .promotion, "推进", "城市管理的标准化、规范化建设"⟩
theorem rule_84d00649208b_22 (e : Evidence) :
    review check_84d00649208b_22 e = .met ↔ fulfilled check_84d00649208b_22 e :=
  met_iff check_84d00649208b_22 e
example : tests check_84d00649208b_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第二十五条（节选）　承接行政处罚权的街道办事处应当加强执法能力建设，
加强工作力度核对
-/
def check_84d00649208b_25 : Rule := ⟨"承接行政处罚权的街道办事处", .strengthen, "加强", "执法能力建设"⟩
theorem rule_84d00649208b_25 (e : Evidence) :
    review check_84d00649208b_25 e = .met ↔ fulfilled check_84d00649208b_25 e :=
  met_iff check_84d00649208b_25 e
example : tests check_84d00649208b_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第二十七条（节选）　县级以上人民政府及其职能部门在编制与街道有关的公共服务设施建设规划，讨论决定有关街道建设、管理的政策措施和重要事项，应当征求街道办事处的意见，
征求职责核对
-/
def check_84d00649208b_27 : Rule := ⟨"县级以上人民政府及其职能部门在编制与街道有关的公共服务设施建设规划，讨论决定有关街道建设、管理的政策措施和重要事项，", .procedure, "征求", "街道办事处的意见"⟩
theorem rule_84d00649208b_27 (e : Evidence) :
    review check_84d00649208b_27 e = .met ↔ fulfilled check_84d00649208b_27 e :=
  met_iff check_84d00649208b_27 e
example : tests check_84d00649208b_27 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第十二条（节选）　古镇管理机构应当会同自然资源和规划、住房城乡建设、文化和旅游等主管部门和青岩镇人民政府普查青岩古镇历史文化遗产，
会同职责核对
-/
def check_d95d3177fdf7_12 : Rule := ⟨"古镇管理机构", .coordination, "会同", "自然资源和规划、住房城乡建设、文化和旅游等主管部门和青岩镇人民政府普查青岩古镇历史文化遗产"⟩
theorem rule_d95d3177fdf7_12 (e : Evidence) :
    review check_d95d3177fdf7_12 e = .met ↔ fulfilled check_d95d3177fdf7_12 e :=
  met_iff check_d95d3177fdf7_12 e
example : tests check_d95d3177fdf7_12 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《贵阳高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d2e1ba767d
原文节选
第十六条（节选）　高新区应当加强留学归国人员创业园、大学生创业园等特色园区建设。
加强工作力度核对
-/
def check_fbb5fd33cf3d_16 : Rule := ⟨"高新区", .strengthen, "加强", "留学归国人员创业园、大学生创业园等特色园区建设"⟩
theorem rule_fbb5fd33cf3d_16 (e : Evidence) :
    review check_fbb5fd33cf3d_16 e = .met ↔ fulfilled check_fbb5fd33cf3d_16 e :=
  met_iff check_fbb5fd33cf3d_16 e
example : tests check_fbb5fd33cf3d_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
