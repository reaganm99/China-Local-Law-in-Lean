import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文节选
第十六条（节选）　违反本条例的部门、单位，由人事行政主管部门责令其限期改正，
明示承办与办理环节
-/
def check_5b2e5c24f544_16 : Rule :=
  ⟨"违反本条例的部门、单位，", false, .department, "人事行政主管部门", .order, "责令其限期改正"⟩
theorem rule_5b2e5c24f544_16 (e : Evidence) :
    review check_5b2e5c24f544_16 e = .matched ↔ confirmed check_5b2e5c24f544_16 e :=
  matched_iff check_5b2e5c24f544_16 e
example : tests check_5b2e5c24f544_16 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文节选
第二十条（节选）　本条例在执行中的具体问题由市人事行政部门负责解释。
明示承办与办理环节
-/
def check_5b2e5c24f544_20 : Rule :=
  ⟨"本条例在执行中的具体问题", false, .department, "市人事行政部门", .response, "负责解释"⟩
theorem rule_5b2e5c24f544_20 (e : Evidence) :
    review check_5b2e5c24f544_20 e = .matched ↔ confirmed check_5b2e5c24f544_20 e :=
  matched_iff check_5b2e5c24f544_20 e
example : tests check_5b2e5c24f544_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《包头市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cbbd46215c12
原文节选
第十二条（节选）　各机关、团体、企业事业单位，负责组织本单位人员参加义务植树劳动，其他城镇适龄公民由所在街道办事处组织参加义务植树劳动。
明示承办与办理环节
-/
def check_f22c9cd98c73_12 : Rule :=
  ⟨"各机关、团体、企业事业单位，负责组织本单位人员参加义务植树劳动，其他城镇适龄公民", false, .office, "所在街道办事处", .operation, "组织参加义务植树劳动"⟩
theorem rule_f22c9cd98c73_12 (e : Evidence) :
    review check_f22c9cd98c73_12 e = .matched ↔ confirmed check_f22c9cd98c73_12 e :=
  matched_iff check_f22c9cd98c73_12 e
example : tests check_f22c9cd98c73_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第四条（节选）　规定本市行政区域特别重大事项的地方性法规，应当由市人民代表大会通过。
明示承办与办理环节
-/
def check_3cb1c0258161_4 : Rule :=
  ⟨"规定本市行政区域特别重大事项的地方性法规，应当", false, .assembly, "市人民代表大会", .approval, "通过"⟩
theorem rule_3cb1c0258161_4 (e : Evidence) :
    review check_3cb1c0258161_4 e = .matched ↔ confirmed check_3cb1c0258161_4 e :=
  matched_iff check_3cb1c0258161_4 e
example : tests check_3cb1c0258161_4 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会表决通过的地方性法规，由常务委员会报请自治区人民代表大会常务委员会批准。
明示承办与办理环节
-/
def check_3cb1c0258161_49 : Rule :=
  ⟨"市人民代表大会及其常务委员会表决通过的地方性法规，", false, .standing, "常务委员会", .submission, "报请自治区人民代表大会常务委员会批准"⟩
theorem rule_3cb1c0258161_49 (e : Evidence) :
    review check_3cb1c0258161_49 e = .matched ↔ confirmed check_3cb1c0258161_49 e :=
  matched_iff check_3cb1c0258161_49 e
example : tests check_3cb1c0258161_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第五十条（节选）　地方性法规经自治区人民代表大会常务委员会批准后，由常务委员会发布公告，
明示承办与办理环节
-/
def check_3cb1c0258161_50 : Rule :=
  ⟨"地方性法规经自治区人民代表大会常务委员会批准后，", false, .standing, "常务委员会", .publication, "发布公告"⟩
theorem rule_3cb1c0258161_50 (e : Evidence) :
    review check_3cb1c0258161_50 e = .matched ↔ confirmed check_3cb1c0258161_50 e :=
  matched_iff check_3cb1c0258161_50 e
example : tests check_3cb1c0258161_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第五十二条（节选）　地方性法规的规定需要进一步明确具体含义的或者制定后出现新的情况需要明确适用依据的，由常务委员会解释。
明示承办与办理环节
-/
def check_3cb1c0258161_52 : Rule :=
  ⟨"地方性法规的规定需要进一步明确具体含义的或者制定后出现新的情况需要明确适用依据的，", false, .standing, "常务委员会", .response, "解释"⟩
theorem rule_3cb1c0258161_52 (e : Evidence) :
    review check_3cb1c0258161_52 e = .matched ↔ confirmed check_3cb1c0258161_52 e :=
  matched_iff check_3cb1c0258161_52 e
example : tests check_3cb1c0258161_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第八条（节选）　市人民代表大会预备会议，由市人民代表大会常务委员会主持。
明示承办与办理环节
-/
def check_d46332588422_8 : Rule :=
  ⟨"市人民代表大会预备会议，", false, .standing, "市人民代表大会常务委员会", .operation, "主持"⟩
theorem rule_d46332588422_8 (e : Evidence) :
    review check_d46332588422_8 e = .matched ↔ confirmed check_d46332588422_8 e :=
  matched_iff check_d46332588422_8 e
example : tests check_d46332588422_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第十二条（节选）　市人民代表大会会议由市人民代表大会常务委员会召集。
明示承办与办理环节
-/
def check_d46332588422_12 : Rule :=
  ⟨"市人民代表大会会议", false, .standing, "市人民代表大会常务委员会", .operation, "召集"⟩
theorem rule_d46332588422_12 (e : Evidence) :
    review check_d46332588422_12 e = .matched ↔ confirmed check_d46332588422_12 e :=
  matched_iff check_d46332588422_12 e
example : tests check_d46332588422_12 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第三十七条（节选）　列入会议议程的地方性法规案以外的议案，在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，
明示承办与办理环节
-/
def check_d46332588422_37 : Rule :=
  ⟨"列入会议议程的地方性法规案以外的议案，在审议中有重大问题需要进一步研究的，经主席团提出，", false, .meeting, "大会全体会议", .decision, "决定"⟩
theorem rule_d46332588422_37 (e : Evidence) :
    review check_d46332588422_37 e = .matched ↔ confirmed check_d46332588422_37 e :=
  matched_iff check_d46332588422_37 e
example : tests check_d46332588422_37 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第四十九条（节选）　如果提名的候选人符合选举办法规定的差额数或者实行等额选举，候选人名单由主席团提交代表酝酿讨论后进行选举。
明示承办与办理环节
-/
def check_d46332588422_49 : Rule :=
  ⟨"如果提名的候选人符合选举办法规定的差额数或者实行等额选举，候选人名单", false, .presidium, "主席团", .submission, "提交代表酝酿讨论后进行选举"⟩
theorem rule_d46332588422_49 (e : Evidence) :
    review check_d46332588422_49 e = .matched ↔ confirmed check_d46332588422_49 e :=
  matched_iff check_d46332588422_49 e
example : tests check_d46332588422_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第五十三条（节选）　市人民代表大会选举办法草案，经主席团讨论，交各代表团审议后，由主席团提请大会全体会议通过。
明示承办与办理环节
-/
def check_d46332588422_53 : Rule :=
  ⟨"市人民代表大会选举办法草案，经主席团讨论，交各代表团审议后，", false, .presidium, "主席团", .submission, "提请大会全体会议通过"⟩
theorem rule_d46332588422_53 (e : Evidence) :
    review check_d46332588422_53 e = .matched ↔ confirmed check_d46332588422_53 e :=
  matched_iff check_d46332588422_53 e
example : tests check_d46332588422_53 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第五十五条（节选）　市人民代表大会常务委员会组成人员、市人民代表大会专门委员会成员，辞去市人民代表大会代表职务的请求被接受的，其市人民代表大会常务委员会组成人员、市人民代表大会专门委员会成员的职务相应终止，由市人民代表大会常务委员会予以公告。
明示承办与办理环节
-/
def check_d46332588422_55 : Rule :=
  ⟨"市人民代表大会常务委员会组成人员、市人民代表大会专门委员会成员，辞去市人民代表大会代表职务的请求被接受的，其市人民代表大会常务委员会组成人员、市人民代表大会专门委员会成员的职务相应终止，", false, .standing, "市人民代表大会常务委员会", .publication, "予以公告"⟩
theorem rule_d46332588422_55 (e : Evidence) :
    review check_d46332588422_55 e = .matched ↔ confirmed check_d46332588422_55 e :=
  matched_iff check_d46332588422_55 e
example : tests check_d46332588422_55 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .matched,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第五十七条（节选）　罢免案提交大会全体会议表决前，被提出罢免的人员有权在主席团会议和大会全体会议上提出申辩意见，或者书面提出申辩意见，由主席团印发会议。
明示承办与办理环节
-/
def check_d46332588422_57 : Rule :=
  ⟨"罢免案提交大会全体会议表决前，被提出罢免的人员有权在主席团会议和大会全体会议上提出申辩意见，或者书面提出申辩意见，", false, .presidium, "主席团", .publication, "印发会议"⟩
theorem rule_d46332588422_57 (e : Evidence) :
    review check_d46332588422_57 e = .matched ↔ confirmed check_d46332588422_57 e :=
  matched_iff check_d46332588422_57 e
example : tests check_d46332588422_57 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第六十二条（节选）　质询案以书面答复的，经受质询机关的负责人签署，由主席团印发会议或者印发提质询案的代表。
明示承办与办理环节
-/
def check_d46332588422_62 : Rule :=
  ⟨"质询案以书面答复的，经受质询机关的负责人签署，", false, .presidium, "主席团", .publication, "印发会议或者印发提质询案的代表"⟩
theorem rule_d46332588422_62 (e : Evidence) :
    review check_d46332588422_62 e = .matched ↔ confirmed check_d46332588422_62 e :=
  matched_iff check_d46332588422_62 e
example : tests check_d46332588422_62 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《包头市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019bf97f06a111c7
原文节选
第二十六条（节选）　未售出的或者虽已售出但未交付的新建住宅，产生的热费由建设单位承担；
明示承办与办理环节
-/
def check_62d4cfe243e5_26 : Rule :=
  ⟨"未售出的或者虽已售出但未交付的新建住宅，产生的热费", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_62d4cfe243e5_26 (e : Evidence) :
    review check_62d4cfe243e5_26 e = .matched ↔ confirmed check_62d4cfe243e5_26 e :=
  matched_iff check_62d4cfe243e5_26 e
example : tests check_62d4cfe243e5_26 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第十条（节选）　市城市总体规划由市人民政府组织编制，
明示承办与办理环节
-/
def check_4bcc27febdad_10 : Rule :=
  ⟨"市城市总体规划", false, .government, "市人民政府", .operation, "组织编制"⟩
theorem rule_4bcc27febdad_10 (e : Evidence) :
    review check_4bcc27febdad_10 e = .matched ↔ confirmed check_4bcc27febdad_10 e :=
  matched_iff check_4bcc27febdad_10 e
example : tests check_4bcc27febdad_10 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第七十九条（节选）　在苏木乡、嘎查村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，由苏木乡镇人民政府责令停止建设、限期改正；
明示承办与办理环节
-/
def check_4bcc27febdad_79 : Rule :=
  ⟨"在苏木乡、嘎查村庄规划区内未依法取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的，", false, .government, "苏木乡镇人民政府", .order, "责令停止建设、限期改正"⟩
theorem rule_4bcc27febdad_79 (e : Evidence) :
    review check_4bcc27febdad_79 e = .matched ↔ confirmed check_4bcc27febdad_79 e :=
  matched_iff check_4bcc27febdad_79 e
example : tests check_4bcc27febdad_79 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《包头市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740efe257d5513
原文节选
第四十条（节选）　违反本条例第二十三条规定，未取得《商品房预售许可证》，擅自预售商品房的，由市房产行政主管部门责令其停止预售，
明示承办与办理环节
-/
def check_8b7e46a3ca14_40 : Rule :=
  ⟨"违反本条例第二十三条规定，未取得《商品房预售许可证》，擅自预售商品房的，", false, .department, "市房产行政主管部门", .order, "责令其停止预售"⟩
theorem rule_8b7e46a3ca14_40 (e : Evidence) :
    review check_8b7e46a3ca14_40 e = .matched ↔ confirmed check_8b7e46a3ca14_40 e :=
  matched_iff check_8b7e46a3ca14_40 e
example : tests check_8b7e46a3ca14_40 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《包头市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056d9f6d034df
原文节选
第三十一条（节选）　房屋或者其他建（构）筑物拆除后的储备土地，扬尘污染防治工作由土地储备单位负责。
明示承办与办理环节
-/
def check_c5a1cc5473a8_31 : Rule :=
  ⟨"房屋或者其他建（构）筑物拆除后的储备土地，扬尘污染防治工作", false, .unit, "土地储备单位", .operation, "负责"⟩
theorem rule_c5a1cc5473a8_31 (e : Evidence) :
    review check_c5a1cc5473a8_31 e = .matched ↔ confirmed check_c5a1cc5473a8_31 e :=
  matched_iff check_c5a1cc5473a8_31 e
example : tests check_c5a1cc5473a8_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《包头市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917f1f880626
原文节选
第五十一条（节选）　违反本条例第二十六条、第二十九条第三款规定，侵害妇女劳动和社会保障权益的，由人力资源和社会保障部门责令改正；
明示承办与办理环节
-/
def check_a0e9d924ed5c_51 : Rule :=
  ⟨"违反本条例第二十六条、第二十九条第三款规定，侵害妇女劳动和社会保障权益的，", false, .department, "人力资源和社会保障部门", .order, "责令改正"⟩
theorem rule_a0e9d924ed5c_51 (e : Evidence) :
    review check_a0e9d924ed5c_51 e = .matched ↔ confirmed check_a0e9d924ed5c_51 e :=
  matched_iff check_a0e9d924ed5c_51 e
example : tests check_a0e9d924ed5c_51 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《包头市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
原文节选
第十一条（节选）　禁止在十五度以上坡地开垦种植农作物，禁止开垦的范围由旗县区人民政府划定并公告。
明示承办与办理环节
-/
def check_c36a0377ffda_11 : Rule :=
  ⟨"禁止在十五度以上坡地开垦种植农作物，禁止开垦的范围", false, .government, "旗县区人民政府", .decision, "划定并公告"⟩
theorem rule_c36a0377ffda_11 (e : Evidence) :
    review check_c36a0377ffda_11 e = .matched ↔ confirmed check_c36a0377ffda_11 e :=
  matched_iff check_c36a0377ffda_11 e
example : tests check_c36a0377ffda_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第二十八条（节选）　因自然灾害影响河势稳定和防洪安全时，应当暂停河道管理范围内相关活动，并由河道管理部门发布通告和监督检查。
明示承办与办理环节
-/
def check_882f73f9d970_28 : Rule :=
  ⟨"因自然灾害影响河势稳定和防洪安全时，应当暂停河道管理范围内相关活动，并", false, .department, "河道管理部门", .publication, "发布通告和监督检查"⟩
theorem rule_882f73f9d970_28 (e : Evidence) :
    review check_882f73f9d970_28 e = .matched ↔ confirmed check_882f73f9d970_28 e :=
  matched_iff check_882f73f9d970_28 e
example : tests check_882f73f9d970_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .matched, .wrongStep] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第十一条（节选）　燃气工程的勘察、设计、施工和监理，严格执行国家和自治区有关技术规范和标准，由具有相应资质等级的单位承担。
明示承办与办理环节
-/
def check_7ab5320e6888_11 : Rule :=
  ⟨"燃气工程的勘察、设计、施工和监理，严格执行国家和自治区有关技术规范和标准，", false, .unit, "具有相应资质等级的单位", .operation, "承担"⟩
theorem rule_7ab5320e6888_11 (e : Evidence) :
    review check_7ab5320e6888_11 e = .matched ↔ confirmed check_7ab5320e6888_11 e :=
  matched_iff check_7ab5320e6888_11 e
example : tests check_7ab5320e6888_11 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第三十八条（节选）　改装、迁移或者拆除燃气设施的费用及采取安全措施的费用，由建设单位承担。
明示承办与办理环节
-/
def check_7ab5320e6888_38 : Rule :=
  ⟨"改装、迁移或者拆除燃气设施的费用及采取安全措施的费用，", false, .unit, "建设单位", .operation, "承担"⟩
theorem rule_7ab5320e6888_38 (e : Evidence) :
    review check_7ab5320e6888_38 e = .matched ↔ confirmed check_7ab5320e6888_38 e :=
  matched_iff check_7ab5320e6888_38 e
example : tests check_7ab5320e6888_38 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

end LocalLaw.Supplement
