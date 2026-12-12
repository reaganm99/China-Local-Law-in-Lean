import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第七条（节选）　市、旗（市、区）、苏木乡镇人民政府，嘎查村（居）民委员会以及有关组织、企业事业单位应当加强乡村人居环境建设管理的宣传力度，
加强工作力度核对
-/
def check_23f7c63f326b_7 : Rule := ⟨"市、旗（市、区）、苏木乡镇人民政府，嘎查村（居）民委员会以及有关组织、企业事业单位", .strengthen, "加强", "乡村人居环境建设管理的宣传力度"⟩
theorem rule_23f7c63f326b_7 (e : Evidence) :
    review check_23f7c63f326b_7 e = .met ↔ fulfilled check_23f7c63f326b_7 e :=
  met_iff check_23f7c63f326b_7 e
example : tests check_23f7c63f326b_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第四十五条（节选）　旗（市、区）人民政府及其有关部门、苏木乡镇人民政府和街道办事处，应当推进厕所粪污收集处理和资源化利用。
推进职责核对
-/
def check_23f7c63f326b_45 : Rule := ⟨"旗（市、区）人民政府及其有关部门、苏木乡镇人民政府和街道办事处，", .promotion, "推进", "厕所粪污收集处理和资源化利用"⟩
theorem rule_23f7c63f326b_45 (e : Evidence) :
    review check_23f7c63f326b_45 e = .met ↔ fulfilled check_23f7c63f326b_45 e :=
  met_iff check_23f7c63f326b_45 e
example : tests check_23f7c63f326b_45 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第四十七条（节选）　市、旗（市、区）人民政府应当鼓励农作物秸秆回收利用，
鼓励职责核对
-/
def check_23f7c63f326b_47 : Rule := ⟨"市、旗（市、区）人民政府", .promotion, "鼓励", "农作物秸秆回收利用"⟩
theorem rule_23f7c63f326b_47 (e : Evidence) :
    review check_23f7c63f326b_47 e = .met ↔ fulfilled check_23f7c63f326b_47 e :=
  met_iff check_23f7c63f326b_47 e
example : tests check_23f7c63f326b_47 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第四十八条（节选）　市、旗（市、区）人民政府应当鼓励集中建设堆肥场，
鼓励职责核对
-/
def check_23f7c63f326b_48 : Rule := ⟨"市、旗（市、区）人民政府", .promotion, "鼓励", "集中建设堆肥场"⟩
theorem rule_23f7c63f326b_48 (e : Evidence) :
    review check_23f7c63f326b_48 e = .met ↔ fulfilled check_23f7c63f326b_48 e :=
  met_iff check_23f7c63f326b_48 e
example : tests check_23f7c63f326b_48 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市乡村人居环境建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018600b9e4f0319e
原文节选
第五十一条（节选）　旗（市、区）人民政府应当组织制定和实施苏木乡镇、嘎查村饮用水安全保障措施，
组织职责核对
-/
def check_23f7c63f326b_51 : Rule := ⟨"旗（市、区）人民政府", .coordination, "组织", "制定和实施苏木乡镇、嘎查村饮用水安全保障措施"⟩
theorem rule_23f7c63f326b_51 (e : Evidence) :
    review check_23f7c63f326b_51 e = .met ↔ fulfilled check_23f7c63f326b_51 e :=
  met_iff check_23f7c63f326b_51 e
example : tests check_23f7c63f326b_51 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第二十条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_84393de6381b_20 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_84393de6381b_20 (e : Evidence) :
    review check_84393de6381b_20 e = .met ↔ fulfilled check_84393de6381b_20 e :=
  met_iff check_84393de6381b_20 e
example : tests check_84393de6381b_20 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909515db0e0844
原文节选
第三十三条（节选）　常务委员会分组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_84393de6381b_33 : Rule := ⟨"常务委员会分组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_84393de6381b_33 (e : Evidence) :
    review check_84393de6381b_33 e = .met ↔ fulfilled check_84393de6381b_33 e :=
  met_iff check_84393de6381b_33 e
example : tests check_84393de6381b_33 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第六条（节选）　各旗（市区）街道办事处、社区等基层组织，应当协助相关部门做好辖区内养犬管理工作。
协助职责核对
-/
def check_3802efd37c2e_6 : Rule := ⟨"各旗（市区）街道办事处、社区等基层组织，", .assistance, "协助", "相关部门做好辖区内养犬管理工作"⟩
theorem rule_3802efd37c2e_6 (e : Evidence) :
    review check_3802efd37c2e_6 e = .met ↔ fulfilled check_3802efd37c2e_6 e :=
  met_iff check_3802efd37c2e_6 e
example : tests check_3802efd37c2e_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019192cdbead403d
原文节选
第七条（节选）　市、旗（市、区）人民政府以及苏木乡镇人民政府、街道办事处和企业事业单位、人民团体等应当加强文明祭祀宣传教育，
加强工作力度核对
-/
def check_d0747b4b4e1d_7 : Rule := ⟨"市、旗（市、区）人民政府以及苏木乡镇人民政府、街道办事处和企业事业单位、人民团体等", .strengthen, "加强", "文明祭祀宣传教育"⟩
theorem rule_d0747b4b4e1d_7 (e : Evidence) :
    review check_d0747b4b4e1d_7 e = .met ↔ fulfilled check_d0747b4b4e1d_7 e :=
  met_iff check_d0747b4b4e1d_7 e
example : tests check_d0747b4b4e1d_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6088c0df50f1
原文节选
第十五条（节选）　采矿权人应当加强水资源清洁循环利用，
加强工作力度核对
-/
def check_9440267c77ff_15 : Rule := ⟨"采矿权人", .strengthen, "加强", "水资源清洁循环利用"⟩
theorem rule_9440267c77ff_15 (e : Evidence) :
    review check_9440267c77ff_15 e = .met ↔ fulfilled check_9440267c77ff_15 e :=
  met_iff check_9440267c77ff_15 e
example : tests check_9440267c77ff_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第十九条（节选）　市、旗（市、区）人民政府应当鼓励和支持各类院校、社会团体培养非物质文化遗产传承专门人才。
鼓励支持职责核对
-/
def check_091e3df74af0_19 : Rule := ⟨"市、旗（市、区）人民政府", .combined, "鼓励和支持", "各类院校、社会团体培养非物质文化遗产传承专门人才"⟩
theorem rule_091e3df74af0_19 (e : Evidence) :
    review check_091e3df74af0_19 e = .met ↔ fulfilled check_091e3df74af0_19 e :=
  met_iff check_091e3df74af0_19 e
example : tests check_091e3df74af0_19 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《呼伦贝尔市非物质文化遗产代表性传承人保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017d9e77c5570ae8
原文节选
第二十一条（节选）　市、旗（市、区）人民政府文化主管部门应当支持非物质文化遗产代表性传承人通过节庆活动、展览、培训、媒体传播等方式宣传、普及非物质文化遗产及其保护知识。
支持职责核对
-/
def check_091e3df74af0_21 : Rule := ⟨"市、旗（市、区）人民政府文化主管部门", .assistance, "支持", "非物质文化遗产代表性传承人通过节庆活动、展览、培训、媒体传播等方式宣传、普及非物质文化遗产及其保护知识"⟩
theorem rule_091e3df74af0_21 (e : Evidence) :
    review check_091e3df74af0_21 e = .met ↔ fulfilled check_091e3df74af0_21 e :=
  met_iff check_091e3df74af0_21 e
example : tests check_091e3df74af0_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
