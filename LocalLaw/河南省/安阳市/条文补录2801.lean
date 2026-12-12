import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《安阳市南海泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018996c5ec08310a
原文节选
第八条（节选）　国家机关、社会团体、企业事业单位以及新闻媒体应当加强南海泉域水资源保护的宣传教育工作，
加强工作力度核对
-/
def check_fb2c2dd231f7_8 : Rule := ⟨"国家机关、社会团体、企业事业单位以及新闻媒体", .strengthen, "加强", "南海泉域水资源保护的宣传教育工作"⟩
theorem rule_fb2c2dd231f7_8 (e : Evidence) :
    review check_fb2c2dd231f7_8 e = .met ↔ fulfilled check_fb2c2dd231f7_8 e :=
  met_iff check_fb2c2dd231f7_8 e
example : tests check_fb2c2dd231f7_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第四条（节选）　市人民政府和卫河流经地滑县、汤阴县、内黄县人民政府（以下简称县人民政府）应当加强对卫河保护工作的领导，
加强工作力度核对
-/
def check_47cf90c40795_4 : Rule := ⟨"市人民政府和卫河流经地滑县、汤阴县、内黄县人民政府（以下简称县人民政府）", .strengthen, "加强", "对卫河保护工作的领导"⟩
theorem rule_47cf90c40795_4 (e : Evidence) :
    review check_47cf90c40795_4 e = .met ↔ fulfilled check_47cf90c40795_4 e :=
  met_iff check_47cf90c40795_4 e
example : tests check_47cf90c40795_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e036e984977
原文节选
第六条（节选）　卫河各级各段河长应当组织领导本行政区域内卫河水资源保护、水域岸线管理、水污染防治、水环境治理等工作。
组织职责核对
-/
def check_47cf90c40795_6 : Rule := ⟨"卫河各级各段河长", .coordination, "组织", "领导本行政区域内卫河水资源保护、水域岸线管理、水污染防治、水环境治理等工作"⟩
theorem rule_47cf90c40795_6 (e : Evidence) :
    review check_47cf90c40795_6 e = .met ↔ fulfilled check_47cf90c40795_6 e :=
  met_iff check_47cf90c40795_6 e
example : tests check_47cf90c40795_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第二十六条（节选）　实施公共空间更新的，应当统筹绿色空间、滨水空间、慢行系统，
统筹职责核对
-/
def check_5c2b80da91fe_26 : Rule := ⟨"实施公共空间更新的，", .coordination, "统筹", "绿色空间、滨水空间、慢行系统"⟩
theorem rule_5c2b80da91fe_26 (e : Evidence) :
    review check_5c2b80da91fe_26 e = .met ↔ fulfilled check_5c2b80da91fe_26 e :=
  met_iff check_5c2b80da91fe_26 e
example : tests check_5c2b80da91fe_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第六条（节选）　机关、企事业单位、社区居（村）民委员会和其他组织应当加强对城市园林绿化的宣传教育，
加强工作力度核对
-/
def check_8fc54c951ed8_6 : Rule := ⟨"机关、企事业单位、社区居（村）民委员会和其他组织", .strengthen, "加强", "对城市园林绿化的宣传教育"⟩
theorem rule_8fc54c951ed8_6 (e : Evidence) :
    review check_8fc54c951ed8_6 e = .met ↔ fulfilled check_8fc54c951ed8_6 e :=
  met_iff check_8fc54c951ed8_6 e
example : tests check_8fc54c951ed8_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第十八条（节选）　城市绿地内进行地下空间复合利用，有关部门在审批项目建设方案时，应当征求园林绿化行政主管部门的意见，
征求职责核对
-/
def check_8fc54c951ed8_18 : Rule := ⟨"城市绿地内进行地下空间复合利用，有关部门在审批项目建设方案时，", .procedure, "征求", "园林绿化行政主管部门的意见"⟩
theorem rule_8fc54c951ed8_18 (e : Evidence) :
    review check_8fc54c951ed8_18 e = .met ↔ fulfilled check_8fc54c951ed8_18 e :=
  met_iff check_8fc54c951ed8_18 e
example : tests check_8fc54c951ed8_18 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第十八条（节选）　市、县（市）人民政府应当统筹规划城市建设，
统筹职责核对
-/
def check_69e1f0ff1adc_18 : Rule := ⟨"市、县（市）人民政府", .coordination, "统筹", "规划城市建设"⟩
theorem rule_69e1f0ff1adc_18 (e : Evidence) :
    review check_69e1f0ff1adc_18 e = .met ↔ fulfilled check_69e1f0ff1adc_18 e :=
  met_iff check_69e1f0ff1adc_18 e
example : tests check_69e1f0ff1adc_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
原文节选
第三十五条（节选）　本市各级人民政府应当加强对餐饮服务业布局和设置的引导，
加强工作力度核对
-/
def check_69e1f0ff1adc_35 : Rule := ⟨"本市各级人民政府", .strengthen, "加强", "对餐饮服务业布局和设置的引导"⟩
theorem rule_69e1f0ff1adc_35 (e : Evidence) :
    review check_69e1f0ff1adc_35 e = .met ↔ fulfilled check_69e1f0ff1adc_35 e :=
  met_iff check_69e1f0ff1adc_35 e
example : tests check_69e1f0ff1adc_35 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第十六条（节选）　市社会治理工作领导小组应当加强市域社会治理现代化研究会、智囊团建设，
加强工作力度核对
-/
def check_04113739a785_16 : Rule := ⟨"市社会治理工作领导小组", .strengthen, "加强", "市域社会治理现代化研究会、智囊团建设"⟩
theorem rule_04113739a785_16 (e : Evidence) :
    review check_04113739a785_16 e = .met ↔ fulfilled check_04113739a785_16 e :=
  met_iff check_04113739a785_16 e
example : tests check_04113739a785_16 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《安阳市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838308c8214d8a
原文节选
第三十一条（节选）　市、县（市）、区社会治理工作领导小组应当加强对社会治理工作的监督，
加强工作力度核对
-/
def check_04113739a785_31 : Rule := ⟨"市、县（市）、区社会治理工作领导小组", .strengthen, "加强", "对社会治理工作的监督"⟩
theorem rule_04113739a785_31 (e : Evidence) :
    review check_04113739a785_31 e = .met ↔ fulfilled check_04113739a785_31 e :=
  met_iff check_04113739a785_31 e
example : tests check_04113739a785_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
