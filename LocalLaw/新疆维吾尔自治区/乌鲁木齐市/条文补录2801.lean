import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《乌鲁木齐市人大常委会讨论、决定重大事项》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b93c2a52c3f
原文节选
第十二条（节选）　市人大常委会对重大事项的决议、决定的贯彻执行情况，应当加强监督检查。
加强工作力度核对
-/
def check_f41fe4b5c920_12 : Rule := ⟨"市人大常委会对重大事项的决议、决定的贯彻执行情况，", .strengthen, "加强", "监督检查"⟩
theorem rule_f41fe4b5c920_12 (e : Evidence) :
    review check_f41fe4b5c920_12 e = .met ↔ fulfilled check_f41fe4b5c920_12 e :=
  met_iff check_f41fe4b5c920_12 e
example : tests check_f41fe4b5c920_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第十八条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_4fb05441b184_18 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_4fb05441b184_18 (e : Evidence) :
    review check_4fb05441b184_18 e = .met ↔ fulfilled check_4fb05441b184_18 e :=
  met_iff check_4fb05441b184_18 e
example : tests check_4fb05441b184_18 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第五十三条（节选）　市人民政府有关部门提出的立法建议项目，市司法行政部门应当组织全面审查，
组织职责核对
-/
def check_4fb05441b184_53 : Rule := ⟨"市人民政府有关部门提出的立法建议项目，市司法行政部门", .coordination, "组织", "全面审查"⟩
theorem rule_4fb05441b184_53 (e : Evidence) :
    review check_4fb05441b184_53 e = .met ↔ fulfilled check_4fb05441b184_53 e :=
  met_iff check_4fb05441b184_53 e
example : tests check_4fb05441b184_53 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第三十二条（节选）　供热期内，城市热力行政主管部门应当加强对供热企业经营服务活动的监督检查，
加强工作力度核对
-/
def check_b5316fb27c78_32 : Rule := ⟨"供热期内，城市热力行政主管部门", .strengthen, "加强", "对供热企业经营服务活动的监督检查"⟩
theorem rule_b5316fb27c78_32 (e : Evidence) :
    review check_b5316fb27c78_32 e = .met ↔ fulfilled check_b5316fb27c78_32 e :=
  met_iff check_b5316fb27c78_32 e
example : tests check_b5316fb27c78_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第三十六条（节选）　用热户应当配合供热企业对城市热力设施的检查、维修和室温检测工作，
配合职责核对
-/
def check_b5316fb27c78_36 : Rule := ⟨"用热户", .assistance, "配合", "供热企业对城市热力设施的检查、维修和室温检测工作"⟩
theorem rule_b5316fb27c78_36 (e : Evidence) :
    review check_b5316fb27c78_36 e = .met ↔ fulfilled check_b5316fb27c78_36 e :=
  met_iff check_b5316fb27c78_36 e
example : tests check_b5316fb27c78_36 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cda35a9a56297
原文节选
第三十七条（节选）　公共场所和经营场所应当强化防控工作责任制和管理制度，
加强工作力度核对
-/
def check_69ddfbab9c65_37 : Rule := ⟨"公共场所和经营场所", .strengthen, "强化", "防控工作责任制和管理制度"⟩
theorem rule_69ddfbab9c65_37 (e : Evidence) :
    review check_69ddfbab9c65_37 e = .met ↔ fulfilled check_69ddfbab9c65_37 e :=
  met_iff check_69ddfbab9c65_37 e
example : tests check_69ddfbab9c65_37 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5bb9d41fef
原文节选
第十四条（节选）　将邮件、快件放置在商店、店铺的，应当征求收件人同意，
征求职责核对
-/
def check_eb4dafc7cff9_14 : Rule := ⟨"将邮件、快件放置在商店、店铺的，", .procedure, "征求", "收件人同意"⟩
theorem rule_eb4dafc7cff9_14 (e : Evidence) :
    review check_eb4dafc7cff9_14 e = .met ↔ fulfilled check_eb4dafc7cff9_14 e :=
  met_iff check_eb4dafc7cff9_14 e
example : tests check_eb4dafc7cff9_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665
原文节选
第四条（节选）　经开区应当推进开放创新、科技创新、制度创新，
推进职责核对
-/
def check_ffcc97c95ed1_4 : Rule := ⟨"经开区", .promotion, "推进", "开放创新、科技创新、制度创新"⟩
theorem rule_ffcc97c95ed1_4 (e : Evidence) :
    review check_ffcc97c95ed1_4 e = .met ↔ fulfilled check_ffcc97c95ed1_4 e :=
  met_iff check_ffcc97c95ed1_4 e
example : tests check_ffcc97c95ed1_4 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017627435d0b5665
原文节选
第五条（节选）　经开区应当加强乌鲁木齐国际陆港区、综合保税区等对外开放区域的建设发展，
加强工作力度核对
-/
def check_ffcc97c95ed1_5 : Rule := ⟨"经开区", .strengthen, "加强", "乌鲁木齐国际陆港区、综合保税区等对外开放区域的建设发展"⟩
theorem rule_ffcc97c95ed1_5 (e : Evidence) :
    review check_ffcc97c95ed1_5 e = .met ↔ fulfilled check_ffcc97c95ed1_5 e :=
  met_iff check_ffcc97c95ed1_5 e
example : tests check_ffcc97c95ed1_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《乌鲁木齐高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017627495d074a3d
原文节选
第十七条（节选）　高新区管委会应当促进科技与金融结合，
促进职责核对
-/
def check_b3838dfe8653_17 : Rule := ⟨"高新区管委会", .promotion, "促进", "科技与金融结合"⟩
theorem rule_b3838dfe8653_17 (e : Evidence) :
    review check_b3838dfe8653_17 e = .met ↔ fulfilled check_b3838dfe8653_17 e :=
  met_iff check_b3838dfe8653_17 e
example : tests check_b3838dfe8653_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
