import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《黄南藏族自治州不可降解一次性塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189438497ca3005
原文节选
第十七条（节选）　州、县（市）人民政府及其工作部门应当推进本地区、本系统使用塑料制品源头减量，
推进职责核对
-/
def check_1eb94c265baf_17 : Rule := ⟨"州、县（市）人民政府及其工作部门", .promotion, "推进", "本地区、本系统使用塑料制品源头减量"⟩
theorem rule_1eb94c265baf_17 (e : Evidence) :
    review check_1eb94c265baf_17 e = .met ↔ fulfilled check_1eb94c265baf_17 e :=
  met_iff check_1eb94c265baf_17 e
example : tests check_1eb94c265baf_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第三十四条（节选）　列入常务委员会会议议程的地方性法规案，在常务委员会会议初次审议三十日前，应当征求省人大有关专门委员会的意见。
征求职责核对
-/
def check_79f67560119f_34 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，在常务委员会会议初次审议三十日前，", .procedure, "征求", "省人大有关专门委员会的意见"⟩
theorem rule_79f67560119f_34 (e : Evidence) :
    review check_79f67560119f_34 e = .met ↔ fulfilled check_79f67560119f_34 e :=
  met_iff check_79f67560119f_34 e
example : tests check_79f67560119f_34 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第三十九条（节选）　法制委员会审议地方性法规案时，应当邀请有关专门委员会的成员列席会议，
邀请职责核对
-/
def check_79f67560119f_39 : Rule := ⟨"法制委员会审议地方性法规案时，", .procedure, "邀请", "有关专门委员会的成员列席会议"⟩
theorem rule_79f67560119f_39 (e : Evidence) :
    review check_79f67560119f_39 e = .met ↔ fulfilled check_79f67560119f_39 e :=
  met_iff check_79f67560119f_39 e
example : tests check_79f67560119f_39 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第九条（节选）　报刊、广播、电视、网络等媒体应当加强城乡社区治理宣传工作，
加强工作力度核对
-/
def check_d296dc6e4d52_9 : Rule := ⟨"报刊、广播、电视、网络等媒体", .strengthen, "加强", "城乡社区治理宣传工作"⟩
theorem rule_d296dc6e4d52_9 (e : Evidence) :
    review check_d296dc6e4d52_9 e = .met ↔ fulfilled check_d296dc6e4d52_9 e :=
  met_iff check_d296dc6e4d52_9 e
example : tests check_d296dc6e4d52_9 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第十七条（节选）　县（市）、乡(镇)人民政府、街道办事处应当指导城乡社区建立村(居)民议事协商机制，
指导职责核对
-/
def check_d296dc6e4d52_17 : Rule := ⟨"县（市）、乡(镇)人民政府、街道办事处", .assistance, "指导", "城乡社区建立村(居)民议事协商机制"⟩
theorem rule_d296dc6e4d52_17 (e : Evidence) :
    review check_d296dc6e4d52_17 e = .met ↔ fulfilled check_d296dc6e4d52_17 e :=
  met_iff check_d296dc6e4d52_17 e
example : tests check_d296dc6e4d52_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第十八条（节选）　县（市）、乡(镇)人民政府、街道办事处应当引导村（居）民理性表达诉求、依法开展活动和维护权益。
引导职责核对
-/
def check_d296dc6e4d52_18 : Rule := ⟨"县（市）、乡(镇)人民政府、街道办事处", .promotion, "引导", "村（居）民理性表达诉求、依法开展活动和维护权益"⟩
theorem rule_d296dc6e4d52_18 (e : Evidence) :
    review check_d296dc6e4d52_18 e = .met ↔ fulfilled check_d296dc6e4d52_18 e :=
  met_iff check_d296dc6e4d52_18 e
example : tests check_d296dc6e4d52_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第二十五条（节选）　县（市）、乡（镇）人民政府应当指导城乡社区依法处理与所在地宗教活动场所的关系，
指导职责核对
-/
def check_d296dc6e4d52_25 : Rule := ⟨"县（市）、乡（镇）人民政府", .assistance, "指导", "城乡社区依法处理与所在地宗教活动场所的关系"⟩
theorem rule_d296dc6e4d52_25 (e : Evidence) :
    review check_d296dc6e4d52_25 e = .met ↔ fulfilled check_d296dc6e4d52_25 e :=
  met_iff check_d296dc6e4d52_25 e
example : tests check_d296dc6e4d52_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第二十六条（节选）　城乡社区应当协助乡（镇）人民政府、街道办事处依法管理宗教事务，
协助职责核对
-/
def check_d296dc6e4d52_26 : Rule := ⟨"城乡社区", .assistance, "协助", "乡（镇）人民政府、街道办事处依法管理宗教事务"⟩
theorem rule_d296dc6e4d52_26 (e : Evidence) :
    review check_d296dc6e4d52_26 e = .met ↔ fulfilled check_d296dc6e4d52_26 e :=
  met_iff check_d296dc6e4d52_26 e
example : tests check_d296dc6e4d52_26 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第三十一条（节选）　县（市）、乡（镇）人民政府、街道办事处应当指导村（居）民委员会开展以生产互助、养老互助、救济互助等为主要形式的互助活动，
指导职责核对
-/
def check_d296dc6e4d52_31 : Rule := ⟨"县（市）、乡（镇）人民政府、街道办事处", .assistance, "指导", "村（居）民委员会开展以生产互助、养老互助、救济互助等为主要形式的互助活动"⟩
theorem rule_d296dc6e4d52_31 (e : Evidence) :
    review check_d296dc6e4d52_31 e = .met ↔ fulfilled check_d296dc6e4d52_31 e :=
  met_iff check_d296dc6e4d52_31 e
example : tests check_d296dc6e4d52_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第三十二条（节选）　城乡社区应当加强社会救助对象、贫困家庭、重度残疾人和留守儿童、妇女、老年人等群体的精神慰藉和心理疏导，
加强工作力度核对
-/
def check_d296dc6e4d52_32 : Rule := ⟨"城乡社区", .strengthen, "加强", "社会救助对象、贫困家庭、重度残疾人和留守儿童、妇女、老年人等群体的精神慰藉和心理疏导"⟩
theorem rule_d296dc6e4d52_32 (e : Evidence) :
    review check_d296dc6e4d52_32 e = .met ↔ fulfilled check_d296dc6e4d52_32 e :=
  met_iff check_d296dc6e4d52_32 e
example : tests check_d296dc6e4d52_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《黄南藏族自治州城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada0183595a37ca2f84
原文节选
第四十八条（节选）　县（市）、乡（镇）人民政府、街道办事处应当加强相邻城乡社区间睦邻友好创建工作，
加强工作力度核对
-/
def check_d296dc6e4d52_48 : Rule := ⟨"县（市）、乡（镇）人民政府、街道办事处", .strengthen, "加强", "相邻城乡社区间睦邻友好创建工作"⟩
theorem rule_d296dc6e4d52_48 (e : Evidence) :
    review check_d296dc6e4d52_48 e = .met ↔ fulfilled check_d296dc6e4d52_48 e :=
  met_iff check_d296dc6e4d52_48 e
example : tests check_d296dc6e4d52_48 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
