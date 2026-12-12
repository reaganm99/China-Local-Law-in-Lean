import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第二十五条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_79d7e9ae22cb_25 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_79d7e9ae22cb_25 (e : Evidence) :
    review check_79d7e9ae22cb_25 e = .met ↔ fulfilled check_79d7e9ae22cb_25 e :=
  met_iff check_79d7e9ae22cb_25 e
example : tests check_79d7e9ae22cb_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
原文节选
第四十条（节选）　分组会议审议时，提案人应当派人听取意见，
派员职责核对
-/
def check_79d7e9ae22cb_40 : Rule := ⟨"分组会议审议时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_79d7e9ae22cb_40 (e : Evidence) :
    review check_79d7e9ae22cb_40 e = .met ↔ fulfilled check_79d7e9ae22cb_40 e :=
  met_iff check_79d7e9ae22cb_40 e
example : tests check_79d7e9ae22cb_40 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《曲靖市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0595782a1587
原文节选
第二十八条（节选）　市、县（市、区）人民政府及其卫生健康、民政、医保等部门应当推进建立医疗卫生和养老服务结合机制。
推进职责核对
-/
def check_05e5cb713eb2_28 : Rule := ⟨"市、县（市、区）人民政府及其卫生健康、民政、医保等部门", .promotion, "推进", "建立医疗卫生和养老服务结合机制"⟩
theorem rule_05e5cb713eb2_28 (e : Evidence) :
    review check_05e5cb713eb2_28 e = .met ↔ fulfilled check_05e5cb713eb2_28 e :=
  met_iff check_05e5cb713eb2_28 e
example : tests check_05e5cb713eb2_28 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第二十二条（节选）　乡（镇、街道）司法所应当加强对村（居）民委员会人民调解工作的指导。
加强工作力度核对
-/
def check_4a84919ae7a7_22 : Rule := ⟨"乡（镇、街道）司法所", .strengthen, "加强", "对村（居）民委员会人民调解工作的指导"⟩
theorem rule_4a84919ae7a7_22 (e : Evidence) :
    review check_4a84919ae7a7_22 e = .met ↔ fulfilled check_4a84919ae7a7_22 e :=
  met_iff check_4a84919ae7a7_22 e
example : tests check_4a84919ae7a7_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当组织文化和旅游（文物）、退役军人事务、档案、数据等部门建立红色资源数据库，
组织职责核对
-/
def check_aa0101900a5b_21 : Rule := ⟨"市、县（市、区）人民政府", .coordination, "组织", "文化和旅游（文物）、退役军人事务、档案、数据等部门建立红色资源数据库"⟩
theorem rule_aa0101900a5b_21 (e : Evidence) :
    review check_aa0101900a5b_21 e = .met ↔ fulfilled check_aa0101900a5b_21 e :=
  met_iff check_aa0101900a5b_21 e
example : tests check_aa0101900a5b_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《曲靖市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c222eeb900a1
原文节选
第六条（节选）　跨县（市、区）的集中式饮用水水源地按照行政区划所属行政管辖范围开展水源地保护和管理，受益区地方人民政府应当配合属地地方人民政府进行保护和管理。
配合职责核对
-/
def check_d30f74bd1776_6 : Rule := ⟨"跨县（市、区）的集中式饮用水水源地按照行政区划所属行政管辖范围开展水源地保护和管理，受益区地方人民政府", .assistance, "配合", "属地地方人民政府进行保护和管理"⟩
theorem rule_d30f74bd1776_6 (e : Evidence) :
    review check_d30f74bd1776_6 e = .met ↔ fulfilled check_d30f74bd1776_6 e :=
  met_iff check_d30f74bd1776_6 e
example : tests check_d30f74bd1776_6 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
