import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《徐州市农村公路保护条例》
https://flk.npc.gov.cn/detail?id=ff808181865494e9018657fe68483d72
原文节选
第六条（节选）　农村公路路产损失赔（补）偿费应当上交财政，全额用于农村公路保护工作。
主语或事项与履行记录
-/
def check_80198ae73d36_6 : Rule :=
  ⟨"农村公路路产损失赔（补）偿费", .subject, "应当上交财政，全额用于农村公路保护工作"⟩
theorem rule_80198ae73d36_6 (e : Evidence) :
    review check_80198ae73d36_6 e = .supports ↔ e.scope check_80198ae73d36_6.lead = .yes ∧
      e.subject check_80198ae73d36_6.lead = .yes ∧ frameMatches check_80198ae73d36_6 e = .yes ∧ e.excepted = .no ∧
      found check_80198ae73d36_6 e true = true ∧ found check_80198ae73d36_6 e false = false :=
  support_iff check_80198ae73d36_6 e
example : tests check_80198ae73d36_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第十九条（节选）　提出制定地方性法规案的机关，在提出地方性法规案之前，对法规草案中重大问题的不同意见，应当负责做好协调工作。
主语或事项与履行记录
-/
def check_c2deb917b3d7_19 : Rule :=
  ⟨"提出制定地方性法规案的机关，在提出地方性法规案之前，对法规草案中重大问题的不同意见，", .subject, "应当负责做好协调工作"⟩
theorem rule_c2deb917b3d7_19 (e : Evidence) :
    review check_c2deb917b3d7_19 e = .supports ↔ e.scope check_c2deb917b3d7_19.lead = .yes ∧
      e.subject check_c2deb917b3d7_19.lead = .yes ∧ frameMatches check_c2deb917b3d7_19 e = .yes ∧ e.excepted = .no ∧
      found check_c2deb917b3d7_19 e true = true ∧ found check_c2deb917b3d7_19 e false = false :=
  support_iff check_c2deb917b3d7_19 e
example : tests check_c2deb917b3d7_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《徐州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bb8a3801b6a
原文节选
第三十五条（节选）　保护、修复历史文化街区、名镇、名村、传统村落和历史建筑，应当注重延续城市历史文脉，彰显历史文化底蕴、地域文化特色、生产生活智慧和文化艺术成果。
主语或事项与履行记录
-/
def check_ce53811ab09c_35 : Rule :=
  ⟨"保护、修复历史文化街区、名镇、名村、传统村落和历史建筑，", .subject, "应当注重延续城市历史文脉，彰显历史文化底蕴、地域文化特色、生产生活智慧和文化艺术成果"⟩
theorem rule_ce53811ab09c_35 (e : Evidence) :
    review check_ce53811ab09c_35 e = .supports ↔ e.scope check_ce53811ab09c_35.lead = .yes ∧
      e.subject check_ce53811ab09c_35.lead = .yes ∧ frameMatches check_ce53811ab09c_35 e = .yes ∧ e.excepted = .no ∧
      found check_ce53811ab09c_35 e true = true ∧ found check_ce53811ab09c_35 e false = false :=
  support_iff check_ce53811ab09c_35 e
example : tests check_ce53811ab09c_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《徐州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
原文节选
第十一条（节选）　在市区主、次道路和重要区域设置商亭（棚）、摆设摊点，应当由城市市容环境卫生行政主管部门与有关部门会商确定设置地点。
主语或事项与履行记录
-/
def check_17f102269b67_11 : Rule :=
  ⟨"在市区主、次道路和重要区域设置商亭（棚）、摆设摊点，", .subject, "应当由城市市容环境卫生行政主管部门与有关部门会商确定设置地点"⟩
theorem rule_17f102269b67_11 (e : Evidence) :
    review check_17f102269b67_11 e = .supports ↔ e.scope check_17f102269b67_11.lead = .yes ∧
      e.subject check_17f102269b67_11.lead = .yes ∧ frameMatches check_17f102269b67_11 e = .yes ∧ e.excepted = .no ∧
      found check_17f102269b67_11 e true = true ∧ found check_17f102269b67_11 e false = false :=
  support_iff check_17f102269b67_11 e
example : tests check_17f102269b67_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第三条（节选）　促进基础教育，应当坚持中国共产党的领导，坚持社会主义办学方向，坚持立德树人，培养德智体美劳全面发展的社会主义建设者和接班人。
主语或事项与履行记录
-/
def check_66676db82969_3 : Rule :=
  ⟨"促进基础教育，", .subject, "应当坚持中国共产党的领导，坚持社会主义办学方向，坚持立德树人，培养德智体美劳全面发展的社会主义建设者和接班人"⟩
theorem rule_66676db82969_3 (e : Evidence) :
    review check_66676db82969_3 e = .supports ↔ e.scope check_66676db82969_3.lead = .yes ∧
      e.subject check_66676db82969_3.lead = .yes ∧ frameMatches check_66676db82969_3 e = .yes ∧ e.excepted = .no ∧
      found check_66676db82969_3 e true = true ∧ found check_66676db82969_3 e false = false :=
  support_iff check_66676db82969_3 e
example : tests check_66676db82969_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《徐州市河湖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7630d2db23d1
原文节选
第二十九条（节选）　河湖管理范围内的土地应当界定权属。
主语或事项与履行记录
-/
def check_1e49854159e3_29 : Rule :=
  ⟨"河湖管理范围内的土地", .subject, "应当界定权属"⟩
theorem rule_1e49854159e3_29 (e : Evidence) :
    review check_1e49854159e3_29 e = .supports ↔ e.scope check_1e49854159e3_29.lead = .yes ∧
      e.subject check_1e49854159e3_29.lead = .yes ∧ frameMatches check_1e49854159e3_29 e = .yes ∧ e.excepted = .no ∧
      found check_1e49854159e3_29 e true = true ∧ found check_1e49854159e3_29 e false = false :=
  support_iff check_1e49854159e3_29 e
example : tests check_1e49854159e3_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第二十六条（节选）　宣传、党史、档案等部门和社科研究机构、党校（行政学院）、高等学校等，以及淮海战役红色资源相关管理单位应当联合建立淮海战役红色资源理论研究专家库，共同构建淮海战役红色资源理论研究和学术交流体系，为挖掘淮海战役红色资源的历史价值和时代内涵提供理论支撑。
主语或事项与履行记录
-/
def check_735915ceab09_26 : Rule :=
  ⟨"宣传、党史、档案等部门和社科研究机构、党校（行政学院）、高等学校等，以及淮海战役红色资源相关管理单位", .subject, "应当联合建立淮海战役红色资源理论研究专家库，共同构建淮海战役红色资源理论研究和学术交流体系，为挖掘淮海战役红色资源的历史价值和时代内涵提供理论支撑"⟩
theorem rule_735915ceab09_26 (e : Evidence) :
    review check_735915ceab09_26 e = .supports ↔ e.scope check_735915ceab09_26.lead = .yes ∧
      e.subject check_735915ceab09_26.lead = .yes ∧ frameMatches check_735915ceab09_26 e = .yes ∧ e.excepted = .no ∧
      found check_735915ceab09_26 e true = true ∧ found check_735915ceab09_26 e false = false :=
  support_iff check_735915ceab09_26 e
example : tests check_735915ceab09_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第二十六条（节选）　生活垃圾应当分类收集、运输和处理。
主语或事项与履行记录
-/
def check_ccf36245318f_26 : Rule :=
  ⟨"生活垃圾", .subject, "应当分类收集、运输和处理"⟩
theorem rule_ccf36245318f_26 (e : Evidence) :
    review check_ccf36245318f_26 e = .supports ↔ e.scope check_ccf36245318f_26.lead = .yes ∧
      e.subject check_ccf36245318f_26.lead = .yes ∧ frameMatches check_ccf36245318f_26 e = .yes ∧ e.excepted = .no ∧
      found check_ccf36245318f_26 e true = true ∧ found check_ccf36245318f_26 e false = false :=
  support_iff check_ccf36245318f_26 e
example : tests check_ccf36245318f_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《徐州市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef12cb50a37
原文节选
第十三条（节选）　市、县（市）、区人民政府及其部门、镇人民政府（街道办事处）对拟作出的重大行政决策和行政规范性文件、重大行政执法决定、行政协议等，应当进行合法性审查。
主语或事项与履行记录
-/
def check_a94ebaa7eec6_13 : Rule :=
  ⟨"市、县（市）、区人民政府及其部门、镇人民政府（街道办事处）对拟作出的重大行政决策和行政规范性文件、重大行政执法决定、行政协议等，", .subject, "应当进行合法性审查"⟩
theorem rule_a94ebaa7eec6_13 (e : Evidence) :
    review check_a94ebaa7eec6_13 e = .supports ↔ e.scope check_a94ebaa7eec6_13.lead = .yes ∧
      e.subject check_a94ebaa7eec6_13.lead = .yes ∧ frameMatches check_a94ebaa7eec6_13 e = .yes ∧ e.excepted = .no ∧
      found check_a94ebaa7eec6_13 e true = true ∧ found check_a94ebaa7eec6_13 e false = false :=
  support_iff check_a94ebaa7eec6_13 e
example : tests check_a94ebaa7eec6_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第四条（节选）　市、县（市）、铜山区、贾汪区人民政府应当保护和合理开发、利用水资源，把节约用水工作纳入国民经济和社会发展规划以及年度计划，加强节约用水工程建设，健全节约用水社会化服务体系，鼓励、扶持对再生水、雨水、矿坑水等非常规水源的开发、利用。
主语或事项与履行记录
-/
def check_0ff0dd7d5023_4 : Rule :=
  ⟨"市、县（市）、铜山区、贾汪区人民政府", .subject, "应当保护和合理开发、利用水资源，把节约用水工作纳入国民经济和社会发展规划以及年度计划，加强节约用水工程建设，健全节约用水社会化服务体系，鼓励、扶持对再生水、雨水、矿坑水等非常规水源的开发、利用"⟩
theorem rule_0ff0dd7d5023_4 (e : Evidence) :
    review check_0ff0dd7d5023_4 e = .supports ↔ e.scope check_0ff0dd7d5023_4.lead = .yes ∧
      e.subject check_0ff0dd7d5023_4.lead = .yes ∧ frameMatches check_0ff0dd7d5023_4 e = .yes ∧ e.excepted = .no ∧
      found check_0ff0dd7d5023_4 e true = true ∧ found check_0ff0dd7d5023_4 e false = false :=
  support_iff check_0ff0dd7d5023_4 e
example : tests check_0ff0dd7d5023_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《徐州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6529fce00b6
原文节选
第二十条（节选）　居民生活用水户应当节约用水，采用节水型器具。
主语或事项与履行记录
-/
def check_0ff0dd7d5023_20 : Rule :=
  ⟨"居民生活用水户", .subject, "应当节约用水，采用节水型器具"⟩
theorem rule_0ff0dd7d5023_20 (e : Evidence) :
    review check_0ff0dd7d5023_20 e = .supports ↔ e.scope check_0ff0dd7d5023_20.lead = .yes ∧
      e.subject check_0ff0dd7d5023_20.lead = .yes ∧ frameMatches check_0ff0dd7d5023_20 e = .yes ∧ e.excepted = .no ∧
      found check_0ff0dd7d5023_20 e true = true ∧ found check_0ff0dd7d5023_20 e false = false :=
  support_iff check_0ff0dd7d5023_20 e
example : tests check_0ff0dd7d5023_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《徐州市行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4153c1332
原文节选
第二十五条（节选）　市、县（市、区）人民政府和市人民政府所属工作部门应当对行政执法监督工作中成绩突出的单位和人员给予表彰或者奖励。
主语或事项与履行记录
-/
def check_e3947e19bafc_25 : Rule :=
  ⟨"市、县（市、区）人民政府和市人民政府所属工作部门", .subject, "应当对行政执法监督工作中成绩突出的单位和人员给予表彰或者奖励"⟩
theorem rule_e3947e19bafc_25 (e : Evidence) :
    review check_e3947e19bafc_25 e = .supports ↔ e.scope check_e3947e19bafc_25.lead = .yes ∧
      e.subject check_e3947e19bafc_25.lead = .yes ∧ frameMatches check_e3947e19bafc_25 e = .yes ∧ e.excepted = .no ∧
      found check_e3947e19bafc_25 e true = true ∧ found check_e3947e19bafc_25 e false = false :=
  support_iff check_e3947e19bafc_25 e
example : tests check_e3947e19bafc_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
