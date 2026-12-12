import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第八条（节选）　各代表团审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_443cceb2e3e1_8 : Rule := ⟨"各代表团审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_443cceb2e3e1_8 (e : Evidence) :
    review check_443cceb2e3e1_8 e = .met ↔ fulfilled check_443cceb2e3e1_8 e :=
  met_iff check_443cceb2e3e1_8 e
example : tests check_443cceb2e3e1_8 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当统筹推进农村生活污水治理工作，
统筹推进职责核对
-/
def check_1b4b68a579c9_32 : Rule := ⟨"市、县（市、区）人民政府", .combined, "统筹推进", "农村生活污水治理工作"⟩
theorem rule_1b4b68a579c9_32 (e : Evidence) :
    review check_1b4b68a579c9_32 e = .met ↔ fulfilled check_1b4b68a579c9_32 e :=
  met_iff check_1b4b68a579c9_32 e
example : tests check_1b4b68a579c9_32 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第五条（节选）　市、区人民政府应当组织有关部门制定城市供水应急预案，
组织职责核对
-/
def check_7c72b167ed04_5 : Rule := ⟨"市、区人民政府", .coordination, "组织", "有关部门制定城市供水应急预案"⟩
theorem rule_7c72b167ed04_5 (e : Evidence) :
    review check_7c72b167ed04_5 e = .met ↔ fulfilled check_7c72b167ed04_5 e :=
  met_iff check_7c72b167ed04_5 e
example : tests check_7c72b167ed04_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白山市城市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c40168f30bf5
原文节选
第二十一条（节选）　镇人民政府、街道办事处、社区等机构和组织，应当协助城市管理等行政主管部门做好本行政区域内户外广告和招牌设置监督工作。
协助职责核对
-/
def check_966d6c2c0b57_21 : Rule := ⟨"镇人民政府、街道办事处、社区等机构和组织，", .assistance, "协助", "城市管理等行政主管部门做好本行政区域内户外广告和招牌设置监督工作"⟩
theorem rule_966d6c2c0b57_21 (e : Evidence) :
    review check_966d6c2c0b57_21 e = .met ↔ fulfilled check_966d6c2c0b57_21 e :=
  met_iff check_966d6c2c0b57_21 e
example : tests check_966d6c2c0b57_21 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第二十二条（节选）　广播电视等媒体应当加强对责任区和责任人的舆论监督，
加强工作力度核对
-/
def check_042c20f82110_22 : Rule := ⟨"广播电视等媒体", .strengthen, "加强", "对责任区和责任人的舆论监督"⟩
theorem rule_042c20f82110_22 (e : Evidence) :
    review check_042c20f82110_22 e = .met ↔ fulfilled check_042c20f82110_22 e :=
  met_iff check_042c20f82110_22 e
example : tests check_042c20f82110_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第二十四条（节选）　市、县（市、区）精神文明建设指导委员会应当组织开展文明城市、文明村镇、文明单位、文明校园、文明家庭等文明创建活动，
组织开展职责核对
-/
def check_bc323a212755_24 : Rule := ⟨"市、县（市、区）精神文明建设指导委员会", .combined, "组织开展", "文明城市、文明村镇、文明单位、文明校园、文明家庭等文明创建活动"⟩
theorem rule_bc323a212755_24 (e : Evidence) :
    review check_bc323a212755_24 e = .met ↔ fulfilled check_bc323a212755_24 e :=
  met_iff check_bc323a212755_24 e
example : tests check_bc323a212755_24 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白山市杨靖宇将军殉国地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688b1ff6b15b6
原文节选
第十九条（节选）　市、靖宇县人民政府及其有关部门，应当加强对杨靖宇将军遗物及史料的挖掘、整理、征集、研究、保护、利用等工作，
加强工作力度核对
-/
def check_a37af1cb31b6_19 : Rule := ⟨"市、靖宇县人民政府及其有关部门，", .strengthen, "加强", "对杨靖宇将军遗物及史料的挖掘、整理、征集、研究、保护、利用等工作"⟩
theorem rule_a37af1cb31b6_19 (e : Evidence) :
    review check_a37af1cb31b6_19 e = .met ↔ fulfilled check_a37af1cb31b6_19 e :=
  met_iff check_a37af1cb31b6_19 e
example : tests check_a37af1cb31b6_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第六条（节选）　市、区人民政府应当加大浑江流域水环境保护经费的投入，
加强工作力度核对
-/
def check_d69535dbb2d1_6 : Rule := ⟨"市、区人民政府", .strengthen, "加大", "浑江流域水环境保护经费的投入"⟩
theorem rule_d69535dbb2d1_6 (e : Evidence) :
    review check_d69535dbb2d1_6 e = .met ↔ fulfilled check_d69535dbb2d1_6 e :=
  met_iff check_d69535dbb2d1_6 e
example : tests check_d69535dbb2d1_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第二十六条（节选）　承担生态文明建设监督管理职责的部门以及新闻媒体、网络平台和文化艺术单位，应当加强生态文明公益宣传，
加强工作力度核对
-/
def check_5aec7c0eed10_26 : Rule := ⟨"承担生态文明建设监督管理职责的部门以及新闻媒体、网络平台和文化艺术单位，", .strengthen, "加强", "生态文明公益宣传"⟩
theorem rule_5aec7c0eed10_26 (e : Evidence) :
    review check_5aec7c0eed10_26 e = .met ↔ fulfilled check_5aec7c0eed10_26 e :=
  met_iff check_5aec7c0eed10_26 e
example : tests check_5aec7c0eed10_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《白山市石人血泪山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef46272986d20
原文节选
第五条（节选）　大石人镇人民政府应当协助做好石人血泪山保护相关工作。
协助职责核对
-/
def check_97fb5d52596e_5 : Rule := ⟨"大石人镇人民政府", .assistance, "协助", "做好石人血泪山保护相关工作"⟩
theorem rule_97fb5d52596e_5 (e : Evidence) :
    review check_97fb5d52596e_5 e = .met ↔ fulfilled check_97fb5d52596e_5 e :=
  met_iff check_97fb5d52596e_5 e
example : tests check_97fb5d52596e_5 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
