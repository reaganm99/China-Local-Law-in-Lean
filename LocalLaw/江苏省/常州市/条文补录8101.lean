import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第九条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_35f278c2ae71_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "有关设区的市人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_35f278c2ae71_9 (e : Evidence) :
    review check_35f278c2ae71_9 e = .matched ↔ confirmed check_35f278c2ae71_9 e :=
  matched_iff check_35f278c2ae71_9 e
example : tests check_35f278c2ae71_9 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第二十五条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
向字限定与同案行为核对
-/
def check_35f278c2ae71_25 : Rule :=
  ⟨"市人民代表大会主席团", true, .toward, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_35f278c2ae71_25 (e : Evidence) :
    review check_35f278c2ae71_25 e = .matched ↔ confirmed check_35f278c2ae71_25 e :=
  matched_iff check_35f278c2ae71_25 e
example : tests check_35f278c2ae71_25 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第三十五条（节选）　主任会议可以向常务委员会提出地方性法规案，
向字限定与同案行为核对
-/
def check_35f278c2ae71_35 : Rule :=
  ⟨"主任会议", true, .toward, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_35f278c2ae71_35 (e : Evidence) :
    review check_35f278c2ae71_35 e = .matched ↔ confirmed check_35f278c2ae71_35 e :=
  matched_iff check_35f278c2ae71_35 e
example : tests check_35f278c2ae71_35 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第三十六条（节选）　市人民政府可以向常务委员会提出地方性法规案，
向字限定与同案行为核对
-/
def check_35f278c2ae71_36 : Rule :=
  ⟨"市人民政府", true, .toward, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_35f278c2ae71_36 (e : Evidence) :
    review check_35f278c2ae71_36 e = .matched ↔ confirmed check_35f278c2ae71_36 e :=
  matched_iff check_35f278c2ae71_36 e
example : tests check_35f278c2ae71_36 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第三十七条（节选）　专门委员会可以向常务委员会提出地方性法规案，
向字限定与同案行为核对
-/
def check_35f278c2ae71_37 : Rule :=
  ⟨"专门委员会", true, .toward, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_35f278c2ae71_37 (e : Evidence) :
    review check_35f278c2ae71_37 e = .matched ↔ confirmed check_35f278c2ae71_37 e :=
  matched_iff check_35f278c2ae71_37 e
example : tests check_35f278c2ae71_37 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《常州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a695a90267e
原文节选
第二十八条（节选）　市、辖市（区）人民政府应当与长江三角洲地区其他城市建立区域旅游合作机制，
与字限定与同案行为核对
-/
def check_e3a47bcb1548_28 : Rule :=
  ⟨"市、辖市（区）人民政府", false, .withParty, "长江三角洲地区其他城市", "建立", "区域旅游合作机制"⟩
theorem rule_e3a47bcb1548_28 (e : Evidence) :
    review check_e3a47bcb1548_28 e = .matched ↔ confirmed check_e3a47bcb1548_28 e :=
  matched_iff check_e3a47bcb1548_28 e
example : tests check_e3a47bcb1548_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第五十一条（节选）　文明单位、文明村镇、文明校园、文明家庭等精神文明创建活动，应当将生活垃圾源头减量和分类的实施情况纳入评选标准。
将字限定与同案行为核对
-/
def check_677d81819e91_51 : Rule :=
  ⟨"文明单位、文明村镇、文明校园、文明家庭等精神文明创建活动，", false, .object, "生活垃圾源头减量和分类的实施情况", "纳入", "评选标准"⟩
theorem rule_677d81819e91_51 (e : Evidence) :
    review check_677d81819e91_51 e = .matched ↔ confirmed check_677d81819e91_51 e :=
  matched_iff check_677d81819e91_51 e
example : tests check_677d81819e91_51 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第五十二条（节选）　市、县级市（区）人民政府应当将生活垃圾分类管理情况纳入环境状况和环境保护目标完成情况年度报告，
将字限定与同案行为核对
-/
def check_677d81819e91_52 : Rule :=
  ⟨"市、县级市（区）人民政府", false, .object, "生活垃圾分类管理情况", "纳入", "环境状况和环境保护目标完成情况年度报告"⟩
theorem rule_677d81819e91_52 (e : Evidence) :
    review check_677d81819e91_52 e = .matched ↔ confirmed check_677d81819e91_52 e :=
  matched_iff check_677d81819e91_52 e
example : tests check_677d81819e91_52 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第十三条（节选）　电梯施工单位应当在交付使用前采取措施防止电梯被他人使用。
在字限定与同案行为核对
-/
def check_31a59af7b458_13 : Rule :=
  ⟨"电梯施工单位", false, .setting, "交付使用前", "采取", "措施防止电梯被他人使用"⟩
theorem rule_31a59af7b458_13 (e : Evidence) :
    review check_31a59af7b458_13 e = .matched ↔ confirmed check_31a59af7b458_13 e :=
  matched_iff check_31a59af7b458_13 e
example : tests check_31a59af7b458_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement
