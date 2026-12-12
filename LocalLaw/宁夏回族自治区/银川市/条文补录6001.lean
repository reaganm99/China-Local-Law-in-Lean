import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第七条（节选）　中小学校、幼儿园建设用地应当满足环境功能区的要求，并与工业区和有污染的建设项目之间保持相应的距离。
同案两步履行核对
-/
def check_913ff38b5243_7 : Rule :=
  ⟨"中小学校、幼儿园建设用地应当", "满足环境功能区的要求", "并", "与工业区和有污染的建设项目之间保持相应的距离", .must⟩
theorem rule_913ff38b5243_7 (e : Evidence) :
    review check_913ff38b5243_7 e = .met ↔ complete check_913ff38b5243_7 e :=
  met_iff check_913ff38b5243_7 e
example : tests check_913ff38b5243_7 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第三十一条（节选）　非公有制经济组织的专业技术人员申请参加专业技术职称资格考试或者评审的，人事行政管理部门应当按照有关规定及时办理报考或者评审手续，并对通过资格评审的专业技术人员及时颁发专业技术职称资格证书。
同案两步履行核对
-/
def check_00995239f6f3_31 : Rule :=
  ⟨"非公有制经济组织的专业技术人员申请参加专业技术职称资格考试或者评审的，人事行政管理部门应当", "按照有关规定及时办理报考或者评审手续", "并", "对通过资格评审的专业技术人员及时颁发专业技术职称资格证书", .must⟩
theorem rule_00995239f6f3_31 (e : Evidence) :
    review check_00995239f6f3_31 e = .met ↔ complete check_00995239f6f3_31 e :=
  met_iff check_00995239f6f3_31 e
example : tests check_00995239f6f3_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《银川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df017236bb6c40101d
原文节选
第八条（节选）　相关部门接到举报、投诉后应当及时处理，并将处理情况告知举报人、投诉人。
同案两步履行核对
-/
def check_16373920787c_8 : Rule :=
  ⟨"相关部门接到举报、投诉后应当", "及时处理", "并", "将处理情况告知举报人、投诉人", .must⟩
theorem rule_16373920787c_8 (e : Evidence) :
    review check_16373920787c_8 e = .met ↔ complete check_16373920787c_8 e :=
  met_iff check_16373920787c_8 e
example : tests check_16373920787c_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第十三条（节选）　在交通干线两侧、工业企业周边等地方建设噪声敏感建筑物，还应当按照规定间隔一定距离，并采取减少振动、降低噪声的措施。
同案两步履行核对
-/
def check_7ce56fcc2d7c_13 : Rule :=
  ⟨"在交通干线两侧、工业企业周边等地方建设噪声敏感建筑物，还应当", "按照规定间隔一定距离", "并", "采取减少振动、降低噪声的措施", .must⟩
theorem rule_7ce56fcc2d7c_13 (e : Evidence) :
    review check_7ce56fcc2d7c_13 e = .met ↔ complete check_7ce56fcc2d7c_13 e :=
  met_iff check_7ce56fcc2d7c_13 e
example : tests check_7ce56fcc2d7c_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第二十九条（节选）　在乡（镇）、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设以及农村村民住宅建设，应当使用原有存量建设用地、空闲及未利用地进行建设，不得占用农用地；
同案履行及禁止核对
-/
def check_1b8f1ea5abd0_29 : Rule :=
  ⟨"在乡（镇）、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设以及农村村民住宅建设，应当", "使用原有存量建设用地、空闲及未利用地进行建设", "不得", "占用农用地", .mustNot⟩
theorem rule_1b8f1ea5abd0_29 (e : Evidence) :
    review check_1b8f1ea5abd0_29 e = .met ↔ complete check_1b8f1ea5abd0_29 e :=
  met_iff check_1b8f1ea5abd0_29 e
example : tests check_1b8f1ea5abd0_29 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第二十七条（节选）　工程建设或者开挖道路，妨碍居民生活垃圾、粪便的清运时，施工单位应当与城市市容和环境卫生作业单位协商清运，不得积存。
同案履行及禁止核对
-/
def check_0375b653bad7_27 : Rule :=
  ⟨"工程建设或者开挖道路，妨碍居民生活垃圾、粪便的清运时，施工单位应当", "与城市市容和环境卫生作业单位协商清运", "不得", "积存", .mustNot⟩
theorem rule_0375b653bad7_27 (e : Evidence) :
    review check_0375b653bad7_27 e = .met ↔ complete check_0375b653bad7_27 e :=
  met_iff check_0375b653bad7_27 e
example : tests check_0375b653bad7_27 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第五条（节选）　房地产开发经营应当遵循诚实信用的原则，不得损害国家利益、社会公共利益和他人的合法权益。
同案履行及禁止核对
-/
def check_1b968d79ad37_5 : Rule :=
  ⟨"房地产开发经营应当", "遵循诚实信用的原则", "不得", "损害国家利益、社会公共利益和他人的合法权益", .mustNot⟩
theorem rule_1b968d79ad37_5 (e : Evidence) :
    review check_1b968d79ad37_5 e = .met ↔ complete check_1b968d79ad37_5 e :=
  met_iff check_1b968d79ad37_5 e
example : tests check_1b968d79ad37_5 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《银川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194071e20c9373e
原文节选
第六条（节选）　市、县（市）区人民政府及其相关部门、新闻媒体应当开展海绵城市知识科普宣传，鼓励和引导单位、个人参与海绵城市建设管理。
并列行动分别核对
-/
def check_3d73bede9706_6 : Rule :=
  ⟨"市、县（市）区人民政府及其相关部门、新闻媒体应当", "开展海绵城市知识科普宣传", "", "鼓励和引导单位、个人参与海绵城市建设管理", .must⟩
theorem rule_3d73bede9706_6 (e : Evidence) :
    review check_3d73bede9706_6 e = .met ↔ complete check_3d73bede9706_6 e :=
  met_iff check_3d73bede9706_6 e
example : tests check_3d73bede9706_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
