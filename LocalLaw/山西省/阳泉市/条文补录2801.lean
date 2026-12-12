import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《阳泉市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017697d0023d296f
原文节选
第三十六条（节选）　市、县（区）人民政府住房和城乡建设行政主管部门、自行管理住宅专项维修资金的业主委员会和专户管理银行，应当加强对业主个人信息的安全管理，
加强工作力度核对
-/
def check_28d1f0f418bf_36 : Rule := ⟨"市、县（区）人民政府住房和城乡建设行政主管部门、自行管理住宅专项维修资金的业主委员会和专户管理银行，", .strengthen, "加强", "对业主个人信息的安全管理"⟩
theorem rule_28d1f0f418bf_36 (e : Evidence) :
    review check_28d1f0f418bf_36 e = .met ↔ fulfilled check_28d1f0f418bf_36 e :=
  met_iff check_28d1f0f418bf_36 e
example : tests check_28d1f0f418bf_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第三十八条（节选）　常务委员会分组会议审议法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_88a1a68cbcbc_38 : Rule := ⟨"常务委员会分组会议审议法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_88a1a68cbcbc_38 (e : Evidence) :
    review check_88a1a68cbcbc_38 e = .met ↔ fulfilled check_88a1a68cbcbc_38 e :=
  met_iff check_88a1a68cbcbc_38 e
example : tests check_88a1a68cbcbc_38 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第十条（节选）　报刊、广播、电视等媒体应当加强对物业管理法律法规、政策和先进典型的宣传，
加强工作力度核对
-/
def check_464a96bedbd1_10 : Rule := ⟨"报刊、广播、电视等媒体", .strengthen, "加强", "对物业管理法律法规、政策和先进典型的宣传"⟩
theorem rule_464a96bedbd1_10 (e : Evidence) :
    review check_464a96bedbd1_10 e = .met ↔ fulfilled check_464a96bedbd1_10 e :=
  met_iff check_464a96bedbd1_10 e
example : tests check_464a96bedbd1_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文节选
第五条（节选）　市、县（区）人民政府应当加强对既有住宅加装电梯工作的组织领导和统筹协调，
加强工作力度核对
-/
def check_5b0652b90ba5_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "加强", "对既有住宅加装电梯工作的组织领导和统筹协调"⟩
theorem rule_5b0652b90ba5_5 (e : Evidence) :
    review check_5b0652b90ba5_5 e = .met ↔ fulfilled check_5b0652b90ba5_5 e :=
  met_iff check_5b0652b90ba5_5 e
example : tests check_5b0652b90ba5_5 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阳泉市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a9cde97860
原文节选
第七条（节选）　负有电梯安全监督管理职责的相关部门以及学校、新闻媒体和电梯使用单位，应当加强电梯安全宣传教育，
加强工作力度核对
-/
def check_5b0652b90ba5_7 : Rule := ⟨"负有电梯安全监督管理职责的相关部门以及学校、新闻媒体和电梯使用单位，", .strengthen, "加强", "电梯安全宣传教育"⟩
theorem rule_5b0652b90ba5_7 (e : Evidence) :
    review check_5b0652b90ba5_7 e = .met ↔ fulfilled check_5b0652b90ba5_7 e :=
  met_iff check_5b0652b90ba5_7 e
example : tests check_5b0652b90ba5_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《阳泉市黑热病防治规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc4a3e88160a
原文节选
第四条（节选）　每年4月到9月白蛉活动季期间，市、县（区）人民政府应当组织机关、团体、企业事业单位、村（居）民委员会，
组织职责核对
-/
def check_1ee0c16b754a_4 : Rule := ⟨"每年4月到9月白蛉活动季期间，市、县（区）人民政府", .coordination, "组织", "机关、团体、企业事业单位、村（居）民委员会"⟩
theorem rule_1ee0c16b754a_4 (e : Evidence) :
    review check_1ee0c16b754a_4 e = .met ↔ fulfilled check_1ee0c16b754a_4 e :=
  met_iff check_1ee0c16b754a_4 e
example : tests check_1ee0c16b754a_4 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
