import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第八条（节选）　机关、企事业单位、社会团体等应当加强对市容和环境卫生法律法规和相关知识的宣传，
加强工作力度核对
-/
def check_c5a06f06bd49_8 : Rule := ⟨"机关、企事业单位、社会团体等", .strengthen, "加强", "对市容和环境卫生法律法规和相关知识的宣传"⟩
theorem rule_c5a06f06bd49_8 (e : Evidence) :
    review check_c5a06f06bd49_8 e = .met ↔ fulfilled check_c5a06f06bd49_8 e :=
  met_iff check_c5a06f06bd49_8 e
example : tests check_c5a06f06bd49_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第二十二条（节选）　市人民代表大会常务委员会法制工作机构编制立法计划草案，应当听取有关专门委员会、常务委员会工作机构、市人民政府法制工作机构、有关部门、各县（区）人民代表大会常务委员会、基层立法联系点、市人民代表大会代表和有关专家等方面的意见。
听取职责核对
-/
def check_463c8cd5aa99_22 : Rule := ⟨"市人民代表大会常务委员会法制工作机构编制立法计划草案，", .procedure, "听取", "有关专门委员会、常务委员会工作机构、市人民政府法制工作机构、有关部门、各县（区）人民代表大会常务委员会、基层立法联系点、市人民代表大会代表和有关专家等方面的意见"⟩
theorem rule_463c8cd5aa99_22 (e : Evidence) :
    review check_463c8cd5aa99_22 e = .met ↔ fulfilled check_463c8cd5aa99_22 e :=
  met_iff check_463c8cd5aa99_22 e
example : tests check_463c8cd5aa99_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第三十九条（节选）　各代表团审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_463c8cd5aa99_39 : Rule := ⟨"各代表团审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_463c8cd5aa99_39 (e : Evidence) :
    review check_463c8cd5aa99_39 e = .met ↔ fulfilled check_463c8cd5aa99_39 e :=
  met_iff check_463c8cd5aa99_39 e
example : tests check_463c8cd5aa99_39 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第五十四条（节选）　常务委员会分组会议、联组会议审议地方性法规案时，提案人应当派人听取意见，
派员职责核对
-/
def check_463c8cd5aa99_54 : Rule := ⟨"常务委员会分组会议、联组会议审议地方性法规案时，提案人", .delegation, "派人", "听取意见"⟩
theorem rule_463c8cd5aa99_54 (e : Evidence) :
    review check_463c8cd5aa99_54 e = .met ↔ fulfilled check_463c8cd5aa99_54 e :=
  met_iff check_463c8cd5aa99_54 e
example : tests check_463c8cd5aa99_54 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《资阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2691c57c3174
原文节选
第四十八条（节选）　市、县（区）人民政府及其有关部门、金融机构应当支持破产管理人、清算组依法履职，
支持职责核对
-/
def check_e2b28ad575cd_48 : Rule := ⟨"市、县（区）人民政府及其有关部门、金融机构", .assistance, "支持", "破产管理人、清算组依法履职"⟩
theorem rule_e2b28ad575cd_48 (e : Evidence) :
    review check_e2b28ad575cd_48 e = .met ↔ fulfilled check_e2b28ad575cd_48 e :=
  met_iff check_e2b28ad575cd_48 e
example : tests check_e2b28ad575cd_48 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第十条（节选）　市、县（区）人民政府及其相关部门应当加大对企业和其他生产经营者在大气环境保护方面的帮扶指导，
加强工作力度核对
-/
def check_575e05332953_10 : Rule := ⟨"市、县（区）人民政府及其相关部门", .strengthen, "加大", "对企业和其他生产经营者在大气环境保护方面的帮扶指导"⟩
theorem rule_575e05332953_10 (e : Evidence) :
    review check_575e05332953_10 e = .met ↔ fulfilled check_575e05332953_10 e :=
  met_iff check_575e05332953_10 e
example : tests check_575e05332953_10 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第四十八条（节选）　本市应当加强成德眉资区域协同，
加强工作力度核对
-/
def check_575e05332953_48 : Rule := ⟨"本市", .strengthen, "加强", "成德眉资区域协同"⟩
theorem rule_575e05332953_48 (e : Evidence) :
    review check_575e05332953_48 e = .met ↔ fulfilled check_575e05332953_48 e :=
  met_iff check_575e05332953_48 e
example : tests check_575e05332953_48 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第四十九条（节选）　本市在制定大气污染防治相关政策与制度时，应当加强成德眉资区域城市间的协同交流，
加强工作力度核对
-/
def check_575e05332953_49 : Rule := ⟨"本市在制定大气污染防治相关政策与制度时，", .strengthen, "加强", "成德眉资区域城市间的协同交流"⟩
theorem rule_575e05332953_49 (e : Evidence) :
    review check_575e05332953_49 e = .met ↔ fulfilled check_575e05332953_49 e :=
  met_iff check_575e05332953_49 e
example : tests check_575e05332953_49 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第五十条（节选）　本市应当推动建立成德眉资区域大气环境监测网络，
推动职责核对
-/
def check_575e05332953_50 : Rule := ⟨"本市", .promotion, "推动", "建立成德眉资区域大气环境监测网络"⟩
theorem rule_575e05332953_50 (e : Evidence) :
    review check_575e05332953_50 e = .met ↔ fulfilled check_575e05332953_50 e :=
  met_iff check_575e05332953_50 e
example : tests check_575e05332953_50 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第五十一条（节选）　本市应当推动建立成德眉资区域联合执法工作机制，
推动职责核对
-/
def check_575e05332953_51 : Rule := ⟨"本市", .promotion, "推动", "建立成德眉资区域联合执法工作机制"⟩
theorem rule_575e05332953_51 (e : Evidence) :
    review check_575e05332953_51 e = .met ↔ fulfilled check_575e05332953_51 e :=
  met_iff check_575e05332953_51 e
example : tests check_575e05332953_51 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第五十二条（节选）　本市应当推动建立成德眉资区域重污染天气联合应对机制。
推动职责核对
-/
def check_575e05332953_52 : Rule := ⟨"本市", .promotion, "推动", "建立成德眉资区域重污染天气联合应对机制"⟩
theorem rule_575e05332953_52 (e : Evidence) :
    review check_575e05332953_52 e = .met ↔ fulfilled check_575e05332953_52 e :=
  met_iff check_575e05332953_52 e
example : tests check_575e05332953_52 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《资阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cf3c5794a
原文节选
第五十三条（节选）　本市应当推动建立成德眉资区域重大项目规划环评、区域空气质量监测、污染源监管、重污染天气预报预警、重（特）大污染事故应急处置及大气污染防治经验做法等专项信息平台，
推动职责核对
-/
def check_575e05332953_53 : Rule := ⟨"本市", .promotion, "推动", "建立成德眉资区域重大项目规划环评、区域空气质量监测、污染源监管、重污染天气预报预警、重（特）大污染事故应急处置及大气污染防治经验做法等专项信息平台"⟩
theorem rule_575e05332953_53 (e : Evidence) :
    review check_575e05332953_53 e = .met ↔ fulfilled check_575e05332953_53 e :=
  met_iff check_575e05332953_53 e
example : tests check_575e05332953_53 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《资阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478d6ce77976
原文节选
第七条（节选）　报刊、广播、电视、网络等公共媒体应当加强文明建设宣传和舆论监督，
加强工作力度核对
-/
def check_8467c397cbfe_7 : Rule := ⟨"报刊、广播、电视、网络等公共媒体", .strengthen, "加强", "文明建设宣传和舆论监督"⟩
theorem rule_8467c397cbfe_7 (e : Evidence) :
    review check_8467c397cbfe_7 e = .met ↔ fulfilled check_8467c397cbfe_7 e :=
  met_iff check_8467c397cbfe_7 e
example : tests check_8467c397cbfe_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
