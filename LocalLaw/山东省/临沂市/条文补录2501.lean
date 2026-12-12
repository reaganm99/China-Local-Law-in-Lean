import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第四十七条（节选）　市、县（区）人民政府及其有关部门作出涉及市场主体生产经营活动的重大行政决策，应当依法履行公众参与、专家论证、风险评估、合法性审查、集体决策等有关程序。
行动合法性核对
-/
def check_4042fff46363_47 : Rule := ⟨"市、县（区）人民政府及其有关部门作出涉及市场主体生产经营活动的重大行政决策，", .lawful, "依法", "履行公众参与、专家论证、风险评估、合法性审查、集体决策等有关程序"⟩
theorem rule_4042fff46363_47 (e : Evidence) :
    review check_4042fff46363_47 e = .met ↔ fulfilled check_4042fff46363_47 e :=
  met_iff check_4042fff46363_47 e
example : tests check_4042fff46363_47 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964831b91c19fc
原文节选
第五十条（节选）　本市在现场检查中推行行政检查单制度，市、县（区）人民政府有关部门应当依法制定本行业、本领域行政检查单。
行动合法性核对
-/
def check_4042fff46363_50 : Rule := ⟨"本市在现场检查中推行行政检查单制度，市、县（区）人民政府有关部门", .lawful, "依法", "制定本行业、本领域行政检查单"⟩
theorem rule_4042fff46363_50 (e : Evidence) :
    review check_4042fff46363_50 e = .met ↔ fulfilled check_4042fff46363_50 e :=
  met_iff check_4042fff46363_50 e
example : tests check_4042fff46363_50 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187977a62601d59
原文节选
第十四条（节选）　供热用热双方应当依法签订供用热合同。
行动合法性核对
-/
def check_48a761f06ac4_14 : Rule := ⟨"供热用热双方", .lawful, "依法", "签订供用热合同"⟩
theorem rule_48a761f06ac4_14 (e : Evidence) :
    review check_48a761f06ac4_14 e = .met ↔ fulfilled check_48a761f06ac4_14 e :=
  met_iff check_48a761f06ac4_14 e
example : tests check_48a761f06ac4_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市健康乡村条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a13e2c67e0b50
原文节选
第十五条（节选）　市、县（区）人民政府市场监督管理部门应当依法完善食品安全监督管理体制，
行动合法性核对
-/
def check_a2182ab675fe_15 : Rule := ⟨"市、县（区）人民政府市场监督管理部门", .lawful, "依法", "完善食品安全监督管理体制"⟩
theorem rule_a2182ab675fe_15 (e : Evidence) :
    review check_a2182ab675fe_15 e = .met ↔ fulfilled check_a2182ab675fe_15 e :=
  met_iff check_a2182ab675fe_15 e
example : tests check_a2182ab675fe_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第五十六条（节选）　对招用就业困难人员并依法缴纳社会保险费的养老服务组织，市、县（区）人民政府人力资源社会保障部门应当按照规定给予岗位补贴、社会保险补贴等支持。
行动与明示依据核对
-/
def check_dfa819ccc36d_56 : Rule := ⟨"对招用就业困难人员并依法缴纳社会保险费的养老服务组织，市、县（区）人民政府人力资源社会保障部门", .reference, "按照规定", "给予岗位补贴、社会保险补贴等支持"⟩
theorem rule_dfa819ccc36d_56 (e : Evidence) :
    review check_dfa819ccc36d_56 e = .met ↔ fulfilled check_dfa819ccc36d_56 e :=
  met_iff check_dfa819ccc36d_56 e
example : tests check_dfa819ccc36d_56 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第五十条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_a839ff582847_50 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_a839ff582847_50 (e : Evidence) :
    review check_a839ff582847_50 e = .met ↔ fulfilled check_a839ff582847_50 e :=
  met_iff check_a839ff582847_50 e
example : tests check_a839ff582847_50 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5300a2435
原文节选
第五十一条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_a839ff582847_51 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_a839ff582847_51 (e : Evidence) :
    review check_a839ff582847_51 e = .met ↔ fulfilled check_a839ff582847_51 e :=
  met_iff check_a839ff582847_51 e
example : tests check_a839ff582847_51 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第三十五条（节选）　人防、消防、预售登记等部门和施工图审查等中介机构，应当依据经城乡规划主管部门审定的建设工程设计方案进行审查。
行动与明示依据核对
-/
def check_d85671a16a8c_35 : Rule := ⟨"人防、消防、预售登记等部门和施工图审查等中介机构，", .reference, "依据经城乡规划主管部门审定的建设工程设计方案", "进行审查"⟩
theorem rule_d85671a16a8c_35 (e : Evidence) :
    review check_d85671a16a8c_35 e = .met ↔ fulfilled check_d85671a16a8c_35 e :=
  met_iff check_d85671a16a8c_35 e
example : tests check_d85671a16a8c_35 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec8c488906f5
原文节选
第三十四条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，
行动合法性核对
-/
def check_0321c164980a_34 : Rule := ⟨"产生生活垃圾的单位、家庭和个人", .lawful, "依法", "履行生活垃圾源头减量和分类投放义务"⟩
theorem rule_0321c164980a_34 (e : Evidence) :
    review check_0321c164980a_34 e = .met ↔ fulfilled check_0321c164980a_34 e :=
  met_iff check_0321c164980a_34 e
example : tests check_0321c164980a_34 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0241bbf5d7f79
原文节选
第二十九条（节选）　市、县（区）人民政府应当优先发展以公共汽车、城市轨道交通为主的公共交通，
行动优先性核对
-/
def check_e9af02c37e22_29 : Rule := ⟨"市、县（区）人民政府", .priority, "优先", "发展以公共汽车、城市轨道交通为主的公共交通"⟩
theorem rule_e9af02c37e22_29 (e : Evidence) :
    review check_e9af02c37e22_29 e = .met ↔ fulfilled check_e9af02c37e22_29 e :=
  met_iff check_e9af02c37e22_29 e
example : tests check_e9af02c37e22_29 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市法治乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a4d5cea24e8
原文节选
第三十五条（节选）　村民委员会应当依法协助社区矫正机构做好矫正对象的监督管理和教育帮扶工作。
行动合法性核对
-/
def check_a625f311ba97_35 : Rule := ⟨"村民委员会", .lawful, "依法", "协助社区矫正机构做好矫正对象的监督管理和教育帮扶工作"⟩
theorem rule_a625f311ba97_35 (e : Evidence) :
    review check_a625f311ba97_35 e = .met ↔ fulfilled check_a625f311ba97_35 e :=
  met_iff check_a625f311ba97_35 e
example : tests check_a625f311ba97_35 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016979e5c96c6275
原文节选
第十一条（节选）　工会、共产主义青年团、妇女联合会、科学技术协会、红十字会、工商业联合会等群团组织，应当积极参与、推动献血宣传工作。
办理程度核对
-/
def check_ac1a5c626e46_11 : Rule := ⟨"工会、共产主义青年团、妇女联合会、科学技术协会、红十字会、工商业联合会等群团组织，", .quality, "积极", "参与、推动献血宣传工作"⟩
theorem rule_ac1a5c626e46_11 (e : Evidence) :
    review check_ac1a5c626e46_11 e = .met ↔ fulfilled check_ac1a5c626e46_11 e :=
  met_iff check_ac1a5c626e46_11 e
example : tests check_ac1a5c626e46_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第六条（节选）　村民应当积极参与美丽乡村建设，
办理程度核对
-/
def check_43f16a4da418_6 : Rule := ⟨"村民", .quality, "积极", "参与美丽乡村建设"⟩
theorem rule_43f16a4da418_6 (e : Evidence) :
    review check_43f16a4da418_6 e = .met ↔ fulfilled check_43f16a4da418_6 e :=
  met_iff check_43f16a4da418_6 e
example : tests check_43f16a4da418_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市美丽乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0241cf8826194
原文节选
第三十二条（节选）　有条件的村庄应当逐步推进各类管线落地敷设。
办理程度核对
-/
def check_43f16a4da418_32 : Rule := ⟨"有条件的村庄", .quality, "逐步", "推进各类管线落地敷设"⟩
theorem rule_43f16a4da418_32 (e : Evidence) :
    review check_43f16a4da418_32 e = .met ↔ fulfilled check_43f16a4da418_32 e :=
  met_iff check_43f16a4da418_32 e
example : tests check_43f16a4da418_32 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第二十六条（节选）　市、县（区）人民政府生态环境、水行政主管部门应当依法做好饮用水水源地水质监测工作，
行动合法性核对
-/
def check_24b216551924_26 : Rule := ⟨"市、县（区）人民政府生态环境、水行政主管部门", .lawful, "依法", "做好饮用水水源地水质监测工作"⟩
theorem rule_24b216551924_26 (e : Evidence) :
    review check_24b216551924_26 e = .met ↔ fulfilled check_24b216551924_26 e :=
  met_iff check_24b216551924_26 e
example : tests check_24b216551924_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
