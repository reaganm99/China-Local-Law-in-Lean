import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第二十五条（节选）　市、县（区）人民政府有关部门应当推进实施农村道路硬化工程，
推进职责核对
-/
def check_b3804afb5945_25 : Rule := ⟨"市、县（区）人民政府有关部门", .promotion, "推进", "实施农村道路硬化工程"⟩
theorem rule_b3804afb5945_25 (e : Evidence) :
    review check_b3804afb5945_25 e = .met ↔ fulfilled check_b3804afb5945_25 e :=
  met_iff check_b3804afb5945_25 e
example : tests check_b3804afb5945_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第八条（节选）　报刊、广播、电视、网络等媒体应当加强对城乡社区治理工作的宣传，
加强工作力度核对
-/
def check_81363e7a7b78_8 : Rule := ⟨"报刊、广播、电视、网络等媒体", .strengthen, "加强", "对城乡社区治理工作的宣传"⟩
theorem rule_81363e7a7b78_8 (e : Evidence) :
    review check_81363e7a7b78_8 e = .met ↔ fulfilled check_81363e7a7b78_8 e :=
  met_iff check_81363e7a7b78_8 e
example : tests check_81363e7a7b78_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽源市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef406b22528d4
原文节选
第三十一条（节选）　市、县（区）人民政府应当支持居（村）民委员会、物业服务人、社区社会组织等开展社区养老、托育、助残、餐饮、护理、家政、休闲、健身、文化、培训、再生资源回收等社区服务。
支持职责核对
-/
def check_81363e7a7b78_31 : Rule := ⟨"市、县（区）人民政府", .assistance, "支持", "居（村）民委员会、物业服务人、社区社会组织等开展社区养老、托育、助残、餐饮、护理、家政、休闲、健身、文化、培训、再生资源回收等社区服务"⟩
theorem rule_81363e7a7b78_31 (e : Evidence) :
    review check_81363e7a7b78_31 e = .met ↔ fulfilled check_81363e7a7b78_31 e :=
  met_iff check_81363e7a7b78_31 e
example : tests check_81363e7a7b78_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第八条（节选）　建设工程项目配套建设的室外公共体育设施的规划设计和竣工验收，应当征求市、县（区）体育行政主管部门意见。
征求职责核对
-/
def check_bb748823ec89_8 : Rule := ⟨"建设工程项目配套建设的室外公共体育设施的规划设计和竣工验收，", .procedure, "征求", "市、县（区）体育行政主管部门意见"⟩
theorem rule_bb748823ec89_8 (e : Evidence) :
    review check_bb748823ec89_8 e = .met ↔ fulfilled check_bb748823ec89_8 e :=
  met_iff check_bb748823ec89_8 e
example : tests check_bb748823ec89_8 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第二十三条（节选）　市、县(区)人民政府应当推进诚信体系建设，
推进职责核对
-/
def check_4bd7faafca9d_23 : Rule := ⟨"市、县(区)人民政府", .promotion, "推进", "诚信体系建设"⟩
theorem rule_4bd7faafca9d_23 (e : Evidence) :
    review check_4bd7faafca9d_23 e = .met ↔ fulfilled check_4bd7faafca9d_23 e :=
  met_iff check_4bd7faafca9d_23 e
example : tests check_4bd7faafca9d_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739713f224436
原文节选
第二十六条（节选）　市、县（区）教育行政主管部门应当推进文明校园建设，
推进职责核对
-/
def check_4bd7faafca9d_26 : Rule := ⟨"市、县（区）教育行政主管部门", .promotion, "推进", "文明校园建设"⟩
theorem rule_4bd7faafca9d_26 (e : Evidence) :
    review check_4bd7faafca9d_26 e = .met ↔ fulfilled check_4bd7faafca9d_26 e :=
  met_iff check_4bd7faafca9d_26 e
example : tests check_4bd7faafca9d_26 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第九条（节选）　市、梅花鹿产业发展重点县（区）人民政府应当统筹兼顾资源和环境承载能力，
统筹职责核对
-/
def check_4376fc22870e_9 : Rule := ⟨"市、梅花鹿产业发展重点县（区）人民政府", .coordination, "统筹", "兼顾资源和环境承载能力"⟩
theorem rule_4376fc22870e_9 (e : Evidence) :
    review check_4376fc22870e_9 e = .met ↔ fulfilled check_4376fc22870e_9 e :=
  met_iff check_4376fc22870e_9 e
example : tests check_4376fc22870e_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第三十条（节选）　梅花鹿产业发展重点县（区）人民政府相关部门，应当组织开展梅花鹿养殖、加工等技术人员职业技能培训，
组织开展职责核对
-/
def check_4376fc22870e_30 : Rule := ⟨"梅花鹿产业发展重点县（区）人民政府相关部门，", .combined, "组织开展", "梅花鹿养殖、加工等技术人员职业技能培训"⟩
theorem rule_4376fc22870e_30 (e : Evidence) :
    review check_4376fc22870e_30 e = .met ↔ fulfilled check_4376fc22870e_30 e :=
  met_iff check_4376fc22870e_30 e
example : tests check_4376fc22870e_30 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
