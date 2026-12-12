import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《内江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d0be4ef001c
原文节选
第十三条（节选）　市人民代表大会常务委员会法制工作机构研究编制立法规划草案和年度立法计划草案，应当听取有关的专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门、县（市、区）人民代表大会常务委员会、基层立法联系点、市人民代表大会代表和专家等方面的意见。
听取职责核对
-/
def check_0ce8f41ab7e1_13 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究编制立法规划草案和年度立法计划草案，", .procedure, "听取", "有关的专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门、县（市、区）人民代表大会常务委员会、基层立法联系点、市人民代表大会代表和专家等方面的意见"⟩
theorem rule_0ce8f41ab7e1_13 (e : Evidence) :
    review check_0ce8f41ab7e1_13 e = .met ↔ fulfilled check_0ce8f41ab7e1_13 e :=
  met_iff check_0ce8f41ab7e1_13 e
example : tests check_0ce8f41ab7e1_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第八条（节选）　市、县（市、区）人民政府应当推动优化营商环境工作数字化、智慧化转型，
推动职责核对
-/
def check_8dd29563165c_8 : Rule := ⟨"市、县（市、区）人民政府", .promotion, "推动", "优化营商环境工作数字化、智慧化转型"⟩
theorem rule_8dd29563165c_8 (e : Evidence) :
    review check_8dd29563165c_8 e = .met ↔ fulfilled check_8dd29563165c_8 e :=
  met_iff check_8dd29563165c_8 e
example : tests check_8dd29563165c_8 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第十九条（节选）　应当加强资金保障，
加强工作力度核对
-/
def check_8dd29563165c_19 : Rule := ⟨"", .strengthen, "加强", "资金保障"⟩
theorem rule_8dd29563165c_19 (e : Evidence) :
    review check_8dd29563165c_19 e = .met ↔ fulfilled check_8dd29563165c_19 e :=
  met_iff check_8dd29563165c_19 e
example : tests check_8dd29563165c_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内江市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940626334620d9
原文节选
第五条（节选）　市、县（市、区）人民政府编制国土空间规划应当统筹考虑农贸市场规模和布局，
统筹职责核对
-/
def check_28c996611771_5 : Rule := ⟨"市、县（市、区）人民政府编制国土空间规划", .coordination, "统筹", "考虑农贸市场规模和布局"⟩
theorem rule_28c996611771_5 (e : Evidence) :
    review check_28c996611771_5 e = .met ↔ fulfilled check_28c996611771_5 e :=
  met_iff check_28c996611771_5 e
example : tests check_28c996611771_5 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第八条（节选）　市、县（市、区）、镇人民政府及其相关行政主管部门、街道办事处、村（居）民委员会、物业服务企业、新闻媒体应当加强城乡规划法律、法规的宣传，
加强工作力度核对
-/
def check_ba3efecb2ba9_8 : Rule := ⟨"市、县（市、区）、镇人民政府及其相关行政主管部门、街道办事处、村（居）民委员会、物业服务企业、新闻媒体", .strengthen, "加强", "城乡规划法律、法规的宣传"⟩
theorem rule_ba3efecb2ba9_8 (e : Evidence) :
    review check_ba3efecb2ba9_8 e = .met ↔ fulfilled check_ba3efecb2ba9_8 e :=
  met_iff check_ba3efecb2ba9_8 e
example : tests check_ba3efecb2ba9_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
