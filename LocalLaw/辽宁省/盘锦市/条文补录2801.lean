import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第三十九条（节选）　城乡容貌和环境卫生行政主管部门应当会同物价部门依法制定垃圾收费管理办法，
会同职责核对
-/
def check_7431e7d7edf4_39 : Rule := ⟨"城乡容貌和环境卫生行政主管部门", .coordination, "会同", "物价部门依法制定垃圾收费管理办法"⟩
theorem rule_7431e7d7edf4_39 (e : Evidence) :
    review check_7431e7d7edf4_39 e = .met ↔ fulfilled check_7431e7d7edf4_39 e :=
  met_iff check_7431e7d7edf4_39 e
example : tests check_7431e7d7edf4_39 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第六条（节选）　市、县（区）人民政府应当加大对大气污染防治的财政投入，
加强工作力度核对
-/
def check_cd7a6bbd4b11_6 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加大", "对大气污染防治的财政投入"⟩
theorem rule_cd7a6bbd4b11_6 (e : Evidence) :
    review check_cd7a6bbd4b11_6 e = .met ↔ fulfilled check_cd7a6bbd4b11_6 e :=
  met_iff check_cd7a6bbd4b11_6 e
example : tests check_cd7a6bbd4b11_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第八条（节选）　机关、社会团体、学校、新闻媒体、基层群众性自治组织等，应当加强大气环境保护的宣传和教育，
加强工作力度核对
-/
def check_cd7a6bbd4b11_8 : Rule := ⟨"机关、社会团体、学校、新闻媒体、基层群众性自治组织等，", .strengthen, "加强", "大气环境保护的宣传和教育"⟩
theorem rule_cd7a6bbd4b11_8 (e : Evidence) :
    review check_cd7a6bbd4b11_8 e = .met ↔ fulfilled check_cd7a6bbd4b11_8 e :=
  met_iff check_cd7a6bbd4b11_8 e
example : tests check_cd7a6bbd4b11_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第十九条（节选）　市、县（区）气象主管机构及其所属气象台站应当加强气象科技创新，
加强工作力度核对
-/
def check_5f91d40d7d95_19 : Rule := ⟨"市、县（区）气象主管机构及其所属气象台站", .strengthen, "加强", "气象科技创新"⟩
theorem rule_5f91d40d7d95_19 (e : Evidence) :
    review check_5f91d40d7d95_19 e = .met ↔ fulfilled check_5f91d40d7d95_19 e :=
  met_iff check_5f91d40d7d95_19 e
example : tests check_5f91d40d7d95_19 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盘锦市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba08a3eb94fdd
原文节选
第二十三条（节选）　气象灾害应急预案启动后，市、县（区）气象主管机构应当组织所属气象台站对灾害性天气进行跟踪监测和评估，
组织职责核对
-/
def check_5f91d40d7d95_23 : Rule := ⟨"气象灾害应急预案启动后，市、县（区）气象主管机构", .coordination, "组织", "所属气象台站对灾害性天气进行跟踪监测和评估"⟩
theorem rule_5f91d40d7d95_23 (e : Evidence) :
    review check_5f91d40d7d95_23 e = .met ↔ fulfilled check_5f91d40d7d95_23 e :=
  met_iff check_5f91d40d7d95_23 e
example : tests check_5f91d40d7d95_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第三条（节选）　镇人民政府、街道办事处、村（居）民委员会应当配合有关部门做好节约用水工作。
配合职责核对
-/
def check_53638b5fc022_3 : Rule := ⟨"镇人民政府、街道办事处、村（居）民委员会", .assistance, "配合", "有关部门做好节约用水工作"⟩
theorem rule_53638b5fc022_3 (e : Evidence) :
    review check_53638b5fc022_3 e = .met ↔ fulfilled check_53638b5fc022_3 e :=
  met_iff check_53638b5fc022_3 e
example : tests check_53638b5fc022_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
