import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《遂宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191deedd1421bd8
原文节选
第十三条（节选）　市人民代表大会常务委员会法制工作机构研究编制立法规划草案和年度立法计划草案，应当听取有关的专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门、县（市、区）人民代表大会常务委员会、基层立法联系点、市人民代表大会代表和专家等方面的意见。
听取职责核对
-/
def check_2b25cd94db11_13 : Rule := ⟨"市人民代表大会常务委员会法制工作机构研究编制立法规划草案和年度立法计划草案，", .procedure, "听取", "有关的专门委员会、常务委员会工作机构、市人民政府法制机构、有关部门、县（市、区）人民代表大会常务委员会、基层立法联系点、市人民代表大会代表和专家等方面的意见"⟩
theorem rule_2b25cd94db11_13 (e : Evidence) :
    review check_2b25cd94db11_13 e = .met ↔ fulfilled check_2b25cd94db11_13 e :=
  met_iff check_2b25cd94db11_13 e
example : tests check_2b25cd94db11_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《遂宁市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427dc0735481
原文节选
第五十九条（节选）　法律法规规定的应急责任主体应当加强应急教育培训，
加强工作力度核对
-/
def check_7a4e2b8569ae_59 : Rule := ⟨"法律法规规定的应急责任主体", .strengthen, "加强", "应急教育培训"⟩
theorem rule_7a4e2b8569ae_59 (e : Evidence) :
    review check_7a4e2b8569ae_59 e = .met ↔ fulfilled check_7a4e2b8569ae_59 e :=
  met_iff check_7a4e2b8569ae_59 e
example : tests check_7a4e2b8569ae_59 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《遂宁市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427d4f61547a
原文节选
第十八条（节选）　市、县（市、区）人民政府应当组织有关部门对集中式饮用水水源的水生态系统进行综合治理，
组织职责核对
-/
def check_8b097fe53623_18 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "有关部门对集中式饮用水水源的水生态系统进行综合治理"⟩
theorem rule_8b097fe53623_18 (e : Evidence) :
    review check_8b097fe53623_18 e = .met ↔ fulfilled check_8b097fe53623_18 e :=
  met_iff check_8b097fe53623_18 e
example : tests check_8b097fe53623_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
