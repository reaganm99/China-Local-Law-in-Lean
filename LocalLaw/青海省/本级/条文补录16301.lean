import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《青海省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018104c9a63767de
原文节选
第四十六条（节选）　开展下列与中医药有关的活动，应当成立中医药评审、评估、鉴定的专门组织，或者有中医药专家参加：（一）中医药科研课题立项评审、成果评价和奖励；（二）中医药专业技术职称资格评审；
按引导语核对前两项的归属
-/
def check_2856aecad94c_46 : Rule :=
  ⟨"开展下列与中医药有关的活动，应当成立中医药评审、评估、鉴定的专门组织，或者有中医药专家参加", .member, "中医药科研课题立项评审、成果评价和奖励", "中医药专业技术职称资格评审"⟩
theorem rule_2856aecad94c_46 (e : Evidence) (i : Position) :
    review check_2856aecad94c_46 e i = .listed ↔
    e.applies check_2856aecad94c_46 i (words check_2856aecad94c_46 i) = .yes ∧
    e.fact check_2856aecad94c_46 i (words check_2856aecad94c_46 i) = .yes :=
  positive_iff check_2856aecad94c_46 e i
example : tests check_2856aecad94c_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第五十八条（节选）　常务委员会认为报请批准的地方性法规同省人民政府的规章相抵触的，根据情况作如下处理：（一）报请批准的地方性法规不适当的，可以将报请批准的地方性法规退回报请机关修改后再报批；（二）省人民政府的规章不适当的，可以批准报请批准的地方性法规，并通知省人民政府对规章予以修改，或者撤销省人民政府的规章；
按引导语核对前两项的归属
-/
def check_e847b4816944_58 : Rule :=
  ⟨"常务委员会认为报请批准的地方性法规同省人民政府的规章相抵触的，根据情况作如下处理", .member, "报请批准的地方性法规不适当的，可以将报请批准的地方性法规退回报请机关修改后再报批", "省人民政府的规章不适当的，可以批准报请批准的地方性法规，并通知省人民政府对规章予以修改，或者撤销省人民政府的规章"⟩
theorem rule_e847b4816944_58 (e : Evidence) (i : Position) :
    review check_e847b4816944_58 e i = .listed ↔
    e.applies check_e847b4816944_58 i (words check_e847b4816944_58 i) = .yes ∧
    e.fact check_e847b4816944_58 i (words check_e847b4816944_58 i) = .yes :=
  positive_iff check_e847b4816944_58 e i
example : tests check_e847b4816944_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省人民代表大会常务委员会组成人员履职管理办法（试行）》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630a9fcc553ed2
原文节选
第五条（节选）　除下列情形外，不得请假：（一）公务出国、出境；（二）参加中央、省委召开的重要会议；
按引导语核对前两项的归属
-/
def check_9617f1cc44be_5 : Rule :=
  ⟨"除下列情形外，不得请假", .member, "公务出国、出境", "参加中央、省委召开的重要会议"⟩
theorem rule_9617f1cc44be_5 (e : Evidence) (i : Position) :
    review check_9617f1cc44be_5 e i = .listed ↔
    e.applies check_9617f1cc44be_5 i (words check_9617f1cc44be_5 i) = .yes ∧
    e.fact check_9617f1cc44be_5 i (words check_9617f1cc44be_5 i) = .yes :=
  positive_iff check_9617f1cc44be_5 e i
example : tests check_9617f1cc44be_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128930bd749a4
原文节选
第五条（节选）　下列重大事项应当向省人大常委会报告，省人大常委会可以提出意见、建议，必要时作出相应的决议、决定：（一）执行省人民代表大会及其常务委员会决议、决定的情况；（二）执行法律、法规和执法检查情况；
按引导语核对前两项的归属
-/
def check_cd7700c51e5c_5 : Rule :=
  ⟨"下列重大事项应当向省人大常委会报告，省人大常委会可以提出意见、建议，必要时作出相应的决议、决定", .member, "执行省人民代表大会及其常务委员会决议、决定的情况", "执行法律、法规和执法检查情况"⟩
theorem rule_cd7700c51e5c_5 (e : Evidence) (i : Position) :
    review check_cd7700c51e5c_5 e i = .listed ↔
    e.applies check_cd7700c51e5c_5 i (words check_cd7700c51e5c_5 i) = .yes ∧
    e.fact check_cd7700c51e5c_5 i (words check_cd7700c51e5c_5 i) = .yes :=
  positive_iff check_cd7700c51e5c_5 e i
example : tests check_cd7700c51e5c_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第九条（节选）　人民调解委员会的任务是：（一）调解民间纠纷，防止民间纠纷激化；（二）通过调解工作宣传法律、法规、规章和政策，教育公民遵纪守法，尊重社会公德，预防和减少民间纠纷发生，维护安定团结；
按引导语核对前两项的归属
-/
def check_b40bb51e2733_9 : Rule :=
  ⟨"人民调解委员会的任务是", .member, "调解民间纠纷，防止民间纠纷激化", "通过调解工作宣传法律、法规、规章和政策，教育公民遵纪守法，尊重社会公德，预防和减少民间纠纷发生，维护安定团结"⟩
theorem rule_b40bb51e2733_9 (e : Evidence) (i : Position) :
    review check_b40bb51e2733_9 e i = .listed ↔
    e.applies check_b40bb51e2733_9 i (words check_b40bb51e2733_9 i) = .yes ∧
    e.fact check_b40bb51e2733_9 i (words check_b40bb51e2733_9 i) = .yes :=
  positive_iff check_b40bb51e2733_9 e i
example : tests check_b40bb51e2733_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第三十二条（节选）　当事人不履行调解协议或者达成协议后又反悔的，人民调解委员会应当按下列情形分别处理：（一）当事人无正当理由不履行调解协议的，应当做好当事人的工作，督促其履行；（二）当事人提出调解协议内容不当，或者人民调解委员会发现调解协议内容不当的，应当在征得双方当事人同意后，经再次调解变更原协议内容，或者撤销原协议，达成新的调解协议；
按引导语核对前两项的归属
-/
def check_b40bb51e2733_32 : Rule :=
  ⟨"当事人不履行调解协议或者达成协议后又反悔的，人民调解委员会应当按下列情形分别处理", .member, "当事人无正当理由不履行调解协议的，应当做好当事人的工作，督促其履行", "当事人提出调解协议内容不当，或者人民调解委员会发现调解协议内容不当的，应当在征得双方当事人同意后，经再次调解变更原协议内容，或者撤销原协议，达成新的调解协议"⟩
theorem rule_b40bb51e2733_32 (e : Evidence) (i : Position) :
    review check_b40bb51e2733_32 e i = .listed ↔
    e.applies check_b40bb51e2733_32 i (words check_b40bb51e2733_32 i) = .yes ∧
    e.fact check_b40bb51e2733_32 i (words check_b40bb51e2733_32 i) = .yes :=
  positive_iff check_b40bb51e2733_32 e i
example : tests check_b40bb51e2733_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第二十五条（节选）　职工代表的义务：（一）学习并遵守法律、法规、政策和企业的规章制度，提高参与企业民主管理的能力；（二）密切联系职工，征求和反映职工的意见和要求；
按引导语核对前两项的归属
-/
def check_33061315807e_25 : Rule :=
  ⟨"职工代表的义务", .member, "学习并遵守法律、法规、政策和企业的规章制度，提高参与企业民主管理的能力", "密切联系职工，征求和反映职工的意见和要求"⟩
theorem rule_33061315807e_25 (e : Evidence) (i : Position) :
    review check_33061315807e_25 e i = .listed ↔
    e.applies check_33061315807e_25 i (words check_33061315807e_25 i) = .yes ∧
    e.fact check_33061315807e_25 i (words check_33061315807e_25 i) = .yes :=
  positive_iff check_33061315807e_25 e i
example : tests check_33061315807e_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第十三条（节选）　纳入公共信用信息目录的失信信息包括以下内容：（一）在法定期限内未提起行政复议、行政诉讼，或者经行政复议、行政诉讼最终维持原决定的行政处罚信息，但适用简易程序作出的除外；（二）不履行行政决定而被依法行政强制执行的信息；
按引导语核对前两项的归属
-/
def check_5798ff94b3e4_13 : Rule :=
  ⟨"纳入公共信用信息目录的失信信息包括以下内容", .member, "在法定期限内未提起行政复议、行政诉讼，或者经行政复议、行政诉讼最终维持原决定的行政处罚信息，但适用简易程序作出的除外", "不履行行政决定而被依法行政强制执行的信息"⟩
theorem rule_5798ff94b3e4_13 (e : Evidence) (i : Position) :
    review check_5798ff94b3e4_13 e i = .listed ↔
    e.applies check_5798ff94b3e4_13 i (words check_5798ff94b3e4_13 i) = .yes ∧
    e.fact check_5798ff94b3e4_13 i (words check_5798ff94b3e4_13 i) = .yes :=
  positive_iff check_5798ff94b3e4_13 e i
example : tests check_5798ff94b3e4_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第二十七条（节选）　信息主体有下列信息之一的，信息提供主体应当按照法律、行政法规以及国家和本省规定的认定依据、标准和程序将其列入严重失信主体名单：（一）严重危害人民群众身体健康和生命安全行为的信息；（二）严重破坏市场公平竞争秩序和社会正常秩序行为的信息；
按引导语核对前两项的归属
-/
def check_5798ff94b3e4_27 : Rule :=
  ⟨"信息主体有下列信息之一的，信息提供主体应当按照法律、行政法规以及国家和本省规定的认定依据、标准和程序将其列入严重失信主体名单", .member, "严重危害人民群众身体健康和生命安全行为的信息", "严重破坏市场公平竞争秩序和社会正常秩序行为的信息"⟩
theorem rule_5798ff94b3e4_27 (e : Evidence) (i : Position) :
    review check_5798ff94b3e4_27 e i = .listed ↔
    e.applies check_5798ff94b3e4_27 i (words check_5798ff94b3e4_27 i) = .yes ∧
    e.fact check_5798ff94b3e4_27 i (words check_5798ff94b3e4_27 i) = .yes :=
  positive_iff check_5798ff94b3e4_27 e i
example : tests check_5798ff94b3e4_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeca33070dd
原文节选
第十五条（节选）　任何单位和个人不得发行、征订、储存、运输、邮寄、投递、散发、附送下列出版物：（一）含有危害国家安全、破坏社会稳定、宣扬恐怖主义、极端主义等内容的违禁出版物；（二）含有煽动民族仇恨、民族歧视，破坏民族团结，侵害民族风俗习惯等内容的违禁出版物；
按引导语核对前两项禁止事项
-/
def check_4a241f85d914_15 : Rule :=
  ⟨"任何单位和个人不得发行、征订、储存、运输、邮寄、投递、散发、附送下列出版物", .ban, "含有危害国家安全、破坏社会稳定、宣扬恐怖主义、极端主义等内容的违禁出版物", "含有煽动民族仇恨、民族歧视，破坏民族团结，侵害民族风俗习惯等内容的违禁出版物"⟩
theorem rule_4a241f85d914_15 (e : Evidence) (i : Position) :
    review check_4a241f85d914_15 e i = .prohibited ↔
    e.applies check_4a241f85d914_15 i (words check_4a241f85d914_15 i) = .yes ∧
    e.fact check_4a241f85d914_15 i (words check_4a241f85d914_15 i) = .yes :=
  positive_iff check_4a241f85d914_15 e i
example : tests check_4a241f85d914_15 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《青海省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a9d79110ae5
原文节选
第二十九条（节选）　下列材料可以作为申请人身安全保护令的证明材料：（一）公安机关出具的出警记录、告诫书、行政处罚决定书；（二）证人证言、加害人保证书、悔过书；
按引导语核对前两项的归属
-/
def check_a22419e101fd_29 : Rule :=
  ⟨"下列材料可以作为申请人身安全保护令的证明材料", .member, "公安机关出具的出警记录、告诫书、行政处罚决定书", "证人证言、加害人保证书、悔过书"⟩
theorem rule_a22419e101fd_29 (e : Evidence) (i : Position) :
    review check_a22419e101fd_29 e i = .listed ↔
    e.applies check_a22419e101fd_29 i (words check_a22419e101fd_29 i) = .yes ∧
    e.fact check_a22419e101fd_29 i (words check_a22419e101fd_29 i) = .yes :=
  positive_iff check_a22419e101fd_29 e i
example : tests check_a22419e101fd_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第五十一条（节选）　司法鉴定机构有下列情形之一的，由省人民政府司法行政部门依法给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，由省人民政府司法行政部门撤销登记：（一）以欺骗、贿赂等不正当手段取得登记的；（二）停业整改期间继续从事司法鉴定业务的；
按引导语核对前两项的归属
-/
def check_10e746c3e530_51 : Rule :=
  ⟨"司法鉴定机构有下列情形之一的，由省人民政府司法行政部门依法给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，由省人民政府司法行政部门撤销登记", .member, "以欺骗、贿赂等不正当手段取得登记的", "停业整改期间继续从事司法鉴定业务的"⟩
theorem rule_10e746c3e530_51 (e : Evidence) (i : Position) :
    review check_10e746c3e530_51 e i = .listed ↔
    e.applies check_10e746c3e530_51 i (words check_10e746c3e530_51 i) = .yes ∧
    e.fact check_10e746c3e530_51 i (words check_10e746c3e530_51 i) = .yes :=
  positive_iff check_10e746c3e530_51 e i
example : tests check_10e746c3e530_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第五十三条（节选）　司法鉴定人有下列情形之一的，由省人民政府司法行政部门依法给予停止执业三个月以上一年以下的处罚；情节严重的，由省人民政府司法行政部门撤销登记：（一）以欺骗、贿赂等不正当手段取得登记的；（二）故意作虚假鉴定的；
按引导语核对前两项的归属
-/
def check_10e746c3e530_53 : Rule :=
  ⟨"司法鉴定人有下列情形之一的，由省人民政府司法行政部门依法给予停止执业三个月以上一年以下的处罚；情节严重的，由省人民政府司法行政部门撤销登记", .member, "以欺骗、贿赂等不正当手段取得登记的", "故意作虚假鉴定的"⟩
theorem rule_10e746c3e530_53 (e : Evidence) (i : Position) :
    review check_10e746c3e530_53 e i = .listed ↔
    e.applies check_10e746c3e530_53 i (words check_10e746c3e530_53 i) = .yes ∧
    e.fact check_10e746c3e530_53 i (words check_10e746c3e530_53 i) = .yes :=
  positive_iff check_10e746c3e530_53 e i
example : tests check_10e746c3e530_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第十九条（节选）　但下列房地产不得设定抵押：（一）房地产权属有争议的；（二）非私人所有的用于教育、医疗卫生的房地产和市政等公益事业的房地产；
按引导语核对前两项的归属
-/
def check_fbe7b8f32a14_19 : Rule :=
  ⟨"但下列房地产不得设定抵押", .member, "房地产权属有争议的", "非私人所有的用于教育、医疗卫生的房地产和市政等公益事业的房地产"⟩
theorem rule_fbe7b8f32a14_19 (e : Evidence) (i : Position) :
    review check_fbe7b8f32a14_19 e i = .listed ↔
    e.applies check_fbe7b8f32a14_19 i (words check_fbe7b8f32a14_19 i) = .yes ∧
    e.fact check_fbe7b8f32a14_19 i (words check_fbe7b8f32a14_19 i) = .yes :=
  positive_iff check_fbe7b8f32a14_19 e i
example : tests check_fbe7b8f32a14_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第四十条（节选）　下列产生含挥发性有机物废气的活动，应当使用低挥发性有机物含量的原料和工艺，按照规定在密闭空间或者设备中进行，并安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放：（一）石油化工、煤化工等含挥发性有机物原料的生产。（二）燃油、溶剂的储存、运输和销售。
按引导语核对前两项的归属
-/
def check_938f4dc14bcd_40 : Rule :=
  ⟨"下列产生含挥发性有机物废气的活动，应当使用低挥发性有机物含量的原料和工艺，按照规定在密闭空间或者设备中进行，并安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放", .member, "石油化工、煤化工等含挥发性有机物原料的生产", "燃油、溶剂的储存、运输和销售"⟩
theorem rule_938f4dc14bcd_40 (e : Evidence) (i : Position) :
    review check_938f4dc14bcd_40 e i = .listed ↔
    e.applies check_938f4dc14bcd_40 i (words check_938f4dc14bcd_40 i) = .yes ∧
    e.fact check_938f4dc14bcd_40 i (words check_938f4dc14bcd_40 i) = .yes :=
  positive_iff check_938f4dc14bcd_40 e i
example : tests check_938f4dc14bcd_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第二十一条（节选）　生产经营单位应当建立健全和实施下列安全生产规章制度：（一）全员安全生产责任制度；（二）安全生产投入制度；
按引导语核对前两项的归属
-/
def check_4a0c77326696_21 : Rule :=
  ⟨"生产经营单位应当建立健全和实施下列安全生产规章制度", .member, "全员安全生产责任制度", "安全生产投入制度"⟩
theorem rule_4a0c77326696_21 (e : Evidence) (i : Position) :
    review check_4a0c77326696_21 e i = .listed ↔
    e.applies check_4a0c77326696_21 i (words check_4a0c77326696_21 i) = .yes ∧
    e.fact check_4a0c77326696_21 i (words check_4a0c77326696_21 i) = .yes :=
  positive_iff check_4a0c77326696_21 e i
example : tests check_4a0c77326696_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第五十二条（节选）　涉及宗教内容的出版物，应当符合国家出版管理的规定，并不得含有下列内容：（一）破坏信教公民与不信教公民和睦相处的；（二）破坏不同宗教之间和睦以及宗教内部和睦的；
按引导语核对前两项的归属
-/
def check_f3c20823b84a_52 : Rule :=
  ⟨"涉及宗教内容的出版物，应当符合国家出版管理的规定，并不得含有下列内容", .member, "破坏信教公民与不信教公民和睦相处的", "破坏不同宗教之间和睦以及宗教内部和睦的"⟩
theorem rule_f3c20823b84a_52 (e : Evidence) (i : Position) :
    review check_f3c20823b84a_52 e i = .listed ↔
    e.applies check_f3c20823b84a_52 i (words check_f3c20823b84a_52 i) = .yes ∧
    e.fact check_f3c20823b84a_52 i (words check_f3c20823b84a_52 i) = .yes :=
  positive_iff check_f3c20823b84a_52 e i
example : tests check_f3c20823b84a_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第十九条（节选）　各少数民族代表的名额按照以下原则分配：（一）代表中聚居境内的每一少数民族都应当有适当数量的代表；（二）聚居境内同一少数民族的总人口数占境内总人口数百分之三十以上的，每一代表所代表的人口数应当相当于当地人民代表大会每一代表所代表的人口数；
按引导语核对前两项的归属
-/
def check_3f133be2ef77_19 : Rule :=
  ⟨"各少数民族代表的名额按照以下原则分配", .member, "代表中聚居境内的每一少数民族都应当有适当数量的代表", "聚居境内同一少数民族的总人口数占境内总人口数百分之三十以上的，每一代表所代表的人口数应当相当于当地人民代表大会每一代表所代表的人口数"⟩
theorem rule_3f133be2ef77_19 (e : Evidence) (i : Position) :
    review check_3f133be2ef77_19 e i = .listed ↔
    e.applies check_3f133be2ef77_19 i (words check_3f133be2ef77_19 i) = .yes ∧
    e.fact check_3f133be2ef77_19 i (words check_3f133be2ef77_19 i) = .yes :=
  positive_iff check_3f133be2ef77_19 e i
example : tests check_3f133be2ef77_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第二十七条（节选）　违反本办法规定，有下列行为之一的，由县级以上环境保护行政主管部门责令限期改正；拒不改正的，按下列规定处以罚款：（一）违反本办法第七条规定的，处以5000～1万元的罚款；（二）违反本办法第十六条第二款的规定，属于经营性活动的，处以5000元～1万元的罚款；属于非经营性活动的，处以500元—1000元的罚款；
按引导语核对前两项的归属
-/
def check_3bce4ed058a1_27 : Rule :=
  ⟨"违反本办法规定，有下列行为之一的，由县级以上环境保护行政主管部门责令限期改正；拒不改正的，按下列规定处以罚款", .member, "违反本办法第七条规定的，处以5000～1万元的罚款", "违反本办法第十六条第二款的规定，属于经营性活动的，处以5000元～1万元的罚款；属于非经营性活动的，处以500元—1000元的罚款"⟩
theorem rule_3bce4ed058a1_27 (e : Evidence) (i : Position) :
    review check_3bce4ed058a1_27 e i = .listed ↔
    e.applies check_3bce4ed058a1_27 i (words check_3bce4ed058a1_27 i) = .yes ∧
    e.fact check_3bce4ed058a1_27 i (words check_3bce4ed058a1_27 i) = .yes :=
  positive_iff check_3bce4ed058a1_27 e i
example : tests check_3bce4ed058a1_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f8f671ebd
原文节选
第三十八条（节选）　有下列侵害妇女合法权益情形之一的，由行为人所在单位、主管部门或者上级机关批评教育，责令改正，直接负责的主管人员和其他直接责任人员属于国家机关工作人员的，依法给予行政处分：（一）学校在录取学生时，以性别为由拒绝录取女性，提高女性的录取标准，限定女性录取比例的；（二）用人单位在录用、晋职、晋级、评聘专业技术职务、工资、福利待遇等方面违反男女平等原则的；
按引导语核对前两项的归属
-/
def check_dfad5a081c20_38 : Rule :=
  ⟨"有下列侵害妇女合法权益情形之一的，由行为人所在单位、主管部门或者上级机关批评教育，责令改正，直接负责的主管人员和其他直接责任人员属于国家机关工作人员的，依法给予行政处分", .member, "学校在录取学生时，以性别为由拒绝录取女性，提高女性的录取标准，限定女性录取比例的", "用人单位在录用、晋职、晋级、评聘专业技术职务、工资、福利待遇等方面违反男女平等原则的"⟩
theorem rule_dfad5a081c20_38 (e : Evidence) (i : Position) :
    review check_dfad5a081c20_38 e i = .listed ↔
    e.applies check_dfad5a081c20_38 i (words check_dfad5a081c20_38 i) = .yes ∧
    e.fact check_dfad5a081c20_38 i (words check_dfad5a081c20_38 i) = .yes :=
  positive_iff check_dfad5a081c20_38 e i
example : tests check_dfad5a081c20_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第三十七条（节选）　有下列情形之一的，有关行政部门应当宣布招标无效，责令改正，对违规单位可以向社会公告；对直接负责的主管人员和其他责任人员依法给予处分：（一）不具备自行招标条件或者自行招标未备案的；（二）擅自改变经核准的招标范围和方式的；
按引导语核对前两项的归属
-/
def check_d9776e78a871_37 : Rule :=
  ⟨"有下列情形之一的，有关行政部门应当宣布招标无效，责令改正，对违规单位可以向社会公告；对直接负责的主管人员和其他责任人员依法给予处分", .member, "不具备自行招标条件或者自行招标未备案的", "擅自改变经核准的招标范围和方式的"⟩
theorem rule_d9776e78a871_37 (e : Evidence) (i : Position) :
    review check_d9776e78a871_37 e i = .listed ↔
    e.applies check_d9776e78a871_37 i (words check_d9776e78a871_37 i) = .yes ∧
    e.fact check_d9776e78a871_37 i (words check_d9776e78a871_37 i) = .yes :=
  positive_iff check_d9776e78a871_37 e i
example : tests check_d9776e78a871_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第二十二条（节选）　自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）阻碍红十字会工作人员依法履行救援、救助、救护职责的；（二）制造、发布、传播虚假信息，损害红十字会名誉的；
按引导语核对前两项的归属
-/
def check_47495c5b81e5_22 : Rule :=
  ⟨"自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "阻碍红十字会工作人员依法履行救援、救助、救护职责的", "制造、发布、传播虚假信息，损害红十字会名誉的"⟩
theorem rule_47495c5b81e5_22 (e : Evidence) (i : Position) :
    review check_47495c5b81e5_22 e i = .listed ↔
    e.applies check_47495c5b81e5_22 i (words check_47495c5b81e5_22 i) = .yes ∧
    e.fact check_47495c5b81e5_22 i (words check_47495c5b81e5_22 i) = .yes :=
  positive_iff check_47495c5b81e5_22 e i
example : tests check_47495c5b81e5_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第六十九条（节选）　公路客运车辆载客超过额定乘员的，按下列规定予以处罚：（一）超过额定乘员不足百分之二十的，处以三百元罚款；（二）超过额定乘员百分之二十以上不足百分之四十的，处以五百元罚款；
按引导语核对前两项的归属
-/
def check_066e86fbdc3a_69 : Rule :=
  ⟨"公路客运车辆载客超过额定乘员的，按下列规定予以处罚", .member, "超过额定乘员不足百分之二十的，处以三百元罚款", "超过额定乘员百分之二十以上不足百分之四十的，处以五百元罚款"⟩
theorem rule_066e86fbdc3a_69 (e : Evidence) (i : Position) :
    review check_066e86fbdc3a_69 e i = .listed ↔
    e.applies check_066e86fbdc3a_69 i (words check_066e86fbdc3a_69 i) = .yes ∧
    e.fact check_066e86fbdc3a_69 i (words check_066e86fbdc3a_69 i) = .yes :=
  positive_iff check_066e86fbdc3a_69 e i
example : tests check_066e86fbdc3a_69 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第七十条（节选）　货运机动车超过核定载质量的，按下列规定予以处罚：（一）超过核定载质量不足百分之三十的，处以三百元罚款；（二）超过核定载质量百分之三十以上不足百分之五十的，处以五百元罚款；
按引导语核对前两项的归属
-/
def check_066e86fbdc3a_70 : Rule :=
  ⟨"货运机动车超过核定载质量的，按下列规定予以处罚", .member, "超过核定载质量不足百分之三十的，处以三百元罚款", "超过核定载质量百分之三十以上不足百分之五十的，处以五百元罚款"⟩
theorem rule_066e86fbdc3a_70 (e : Evidence) (i : Position) :
    review check_066e86fbdc3a_70 e i = .listed ↔
    e.applies check_066e86fbdc3a_70 i (words check_066e86fbdc3a_70 i) = .yes ∧
    e.fact check_066e86fbdc3a_70 i (words check_066e86fbdc3a_70 i) = .yes :=
  positive_iff check_066e86fbdc3a_70 e i
example : tests check_066e86fbdc3a_70 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e9a5fda465d21
原文节选
第七十二条（节选）　机动车行驶速度超过规定时速百分之五十以上的（含高速公路），按下列规定予以处罚：（一）超过规定时速百分之五十以上不足百分之六十的，处以五百元罚款；（二）超过规定时速百分之六十以上不足百分之七十的，处以一千元罚款；
按引导语核对前两项的归属
-/
def check_066e86fbdc3a_72 : Rule :=
  ⟨"机动车行驶速度超过规定时速百分之五十以上的（含高速公路），按下列规定予以处罚", .member, "超过规定时速百分之五十以上不足百分之六十的，处以五百元罚款", "超过规定时速百分之六十以上不足百分之七十的，处以一千元罚款"⟩
theorem rule_066e86fbdc3a_72 (e : Evidence) (i : Position) :
    review check_066e86fbdc3a_72 e i = .listed ↔
    e.applies check_066e86fbdc3a_72 i (words check_066e86fbdc3a_72 i) = .yes ∧
    e.fact check_066e86fbdc3a_72 i (words check_066e86fbdc3a_72 i) = .yes :=
  positive_iff check_066e86fbdc3a_72 e i
example : tests check_066e86fbdc3a_72 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963d657ce4360c
原文节选
第十三条（节选）　未成年人的父母或者其他监护人应当以下列内容为指引开展家庭教育：（一）教育未成年人爱党、爱国、爱人民、爱集体、爱社会主义，树立维护国家统一和民族团结的观念，铸牢中华民族共同体意识，培养家国情怀；（二）教育未成年人崇德向善、尊老爱幼、热爱家庭、勤俭节约、团结互助、诚信友爱、遵纪守法，培养其良好社会公德、家庭美德、个人品德意识和法治意识；
按引导语核对前两项的归属
-/
def check_640598eb8fb8_13 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当以下列内容为指引开展家庭教育", .member, "教育未成年人爱党、爱国、爱人民、爱集体、爱社会主义，树立维护国家统一和民族团结的观念，铸牢中华民族共同体意识，培养家国情怀", "教育未成年人崇德向善、尊老爱幼、热爱家庭、勤俭节约、团结互助、诚信友爱、遵纪守法，培养其良好社会公德、家庭美德、个人品德意识和法治意识"⟩
theorem rule_640598eb8fb8_13 (e : Evidence) (i : Position) :
    review check_640598eb8fb8_13 e i = .listed ↔
    e.applies check_640598eb8fb8_13 i (words check_640598eb8fb8_13 i) = .yes ∧
    e.fact check_640598eb8fb8_13 i (words check_640598eb8fb8_13 i) = .yes :=
  positive_iff check_640598eb8fb8_13 e i
example : tests check_640598eb8fb8_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197779f03c5533b
原文节选
第十三条（节选）　未成年人的父母或者其他监护人应当履行下列监护职责：（一）为未成年人提供生活、学习、健康、安全等方面的保障；（二）关注未成年人的生理和心理健康状况，必要时及时就医；
按引导语核对前两项的归属
-/
def check_d6fcc620bbf9_13 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当履行下列监护职责", .member, "为未成年人提供生活、学习、健康、安全等方面的保障", "关注未成年人的生理和心理健康状况，必要时及时就医"⟩
theorem rule_d6fcc620bbf9_13 (e : Evidence) (i : Position) :
    review check_d6fcc620bbf9_13 e i = .listed ↔
    e.applies check_d6fcc620bbf9_13 i (words check_d6fcc620bbf9_13 i) = .yes ∧
    e.fact check_d6fcc620bbf9_13 i (words check_d6fcc620bbf9_13 i) = .yes :=
  positive_iff check_d6fcc620bbf9_13 e i
example : tests check_d6fcc620bbf9_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第五十四条（节选）　本条例下列用语的含义：（一）民用机场，是指供民用航空器起飞、降落、滑行、停放以及进行其他活动使用的划定区域，包括附属的建筑物、装置和设施。（二）运输机场，是指为从事旅客、货物运输等公共航空运输活动的民用航空器提供起飞、降落等服务的机场。
按引导语核对前两项的归属
-/
def check_a87929740bc3_54 : Rule :=
  ⟨"本条例下列用语的含义", .member, "民用机场，是指供民用航空器起飞、降落、滑行、停放以及进行其他活动使用的划定区域，包括附属的建筑物、装置和设施", "运输机场，是指为从事旅客、货物运输等公共航空运输活动的民用航空器提供起飞、降落等服务的机场"⟩
theorem rule_a87929740bc3_54 (e : Evidence) (i : Position) :
    review check_a87929740bc3_54 e i = .listed ↔
    e.applies check_a87929740bc3_54 i (words check_a87929740bc3_54 i) = .yes ∧
    e.fact check_a87929740bc3_54 i (words check_a87929740bc3_54 i) = .yes :=
  positive_iff check_a87929740bc3_54 e i
example : tests check_a87929740bc3_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第五条（节选）　地方气象事业主要包括：（一）气象台站（哨）、气象探测监测、通信、预报预警、气象服务、气象灾害防御、气候变化评估和应对、气象科学技术研究等方面相关的基础设施；（二）为农牧业综合开发、生态建设与环境保护、城乡规划与建设、大气污染防治、气候区划、气候资源普查及开发利用等进行的监测、预测、信息发布活动以及应用气候项目；
按引导语核对前两项的归属
-/
def check_88d50fc3e043_5 : Rule :=
  ⟨"地方气象事业主要包括", .member, "气象台站（哨）、气象探测监测、通信、预报预警、气象服务、气象灾害防御、气候变化评估和应对、气象科学技术研究等方面相关的基础设施", "为农牧业综合开发、生态建设与环境保护、城乡规划与建设、大气污染防治、气候区划、气候资源普查及开发利用等进行的监测、预测、信息发布活动以及应用气候项目"⟩
theorem rule_88d50fc3e043_5 (e : Evidence) (i : Position) :
    review check_88d50fc3e043_5 e i = .listed ↔
    e.applies check_88d50fc3e043_5 i (words check_88d50fc3e043_5 i) = .yes ∧
    e.fact check_88d50fc3e043_5 i (words check_88d50fc3e043_5 i) = .yes :=
  positive_iff check_88d50fc3e043_5 e i
example : tests check_88d50fc3e043_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2abba814df4
原文节选
第十七条（节选）　除《中华人民共和国法律援助法》规定的情形外，下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）因使用伪劣农药、肥料、种子等农资产品导致合法权益受到侵害请求损害赔偿；（二）土地、林地、草原承包经营户在经营权流转中合法权益受到侵害请求民事权益保护；
按引导语核对前两项的归属
-/
def check_b5aace081283_17 : Rule :=
  ⟨"除《中华人民共和国法律援助法》规定的情形外，下列事项的当事人，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助", .member, "因使用伪劣农药、肥料、种子等农资产品导致合法权益受到侵害请求损害赔偿", "土地、林地、草原承包经营户在经营权流转中合法权益受到侵害请求民事权益保护"⟩
theorem rule_b5aace081283_17 (e : Evidence) (i : Position) :
    review check_b5aace081283_17 e i = .listed ↔
    e.applies check_b5aace081283_17 i (words check_b5aace081283_17 i) = .yes ∧
    e.fact check_b5aace081283_17 i (words check_b5aace081283_17 i) = .yes :=
  positive_iff check_b5aace081283_17 e i
example : tests check_b5aace081283_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2abba814df4
原文节选
第十九条（节选）　除《中华人民共和国法律援助法》规定的情形外，法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况：（一）留守未成年人、困境未成年人；（二）一户多残家庭人员；
按引导语核对前两项的归属
-/
def check_b5aace081283_19 : Rule :=
  ⟨"除《中华人民共和国法律援助法》规定的情形外，法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况", .member, "留守未成年人、困境未成年人", "一户多残家庭人员"⟩
theorem rule_b5aace081283_19 (e : Evidence) (i : Position) :
    review check_b5aace081283_19 e i = .listed ↔
    e.applies check_b5aace081283_19 i (words check_b5aace081283_19 i) = .yes ∧
    e.fact check_b5aace081283_19 i (words check_b5aace081283_19 i) = .yes :=
  positive_iff check_b5aace081283_19 e i
example : tests check_b5aace081283_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第四十一条（节选）　下列人员应当接受消防安全培训：（一）机关、团体、企业、事业等单位消防安全管理人员；（二）消防工程设计、施工、监理人员；
按引导语核对前两项的归属
-/
def check_355d2b53d59e_41 : Rule :=
  ⟨"下列人员应当接受消防安全培训", .member, "机关、团体、企业、事业等单位消防安全管理人员", "消防工程设计、施工、监理人员"⟩
theorem rule_355d2b53d59e_41 (e : Evidence) (i : Position) :
    review check_355d2b53d59e_41 e i = .listed ↔
    e.applies check_355d2b53d59e_41 i (words check_355d2b53d59e_41 i) = .yes ∧
    e.fact check_355d2b53d59e_41 i (words check_355d2b53d59e_41 i) = .yes :=
  positive_iff check_355d2b53d59e_41 e i
example : tests check_355d2b53d59e_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第十五条（节选）　有下列情形之一的地区，湟水流域市（州）级以上人民政府生态环境主管部门，应当暂停受理新增重点水污染物排放总量的新建、改建、扩建建设项目环境影响评价文件，已经受理的暂停审批，但污染治理项目除外：（一）跨行政区界断面水质未达到水环境功能区划规定标准的；（二）超过重点水污染物总量控制指标的。
按引导语核对前两项的归属
-/
def check_886bc59cec07_15 : Rule :=
  ⟨"有下列情形之一的地区，湟水流域市（州）级以上人民政府生态环境主管部门，应当暂停受理新增重点水污染物排放总量的新建、改建、扩建建设项目环境影响评价文件，已经受理的暂停审批，但污染治理项目除外", .member, "跨行政区界断面水质未达到水环境功能区划规定标准的", "超过重点水污染物总量控制指标的"⟩
theorem rule_886bc59cec07_15 (e : Evidence) (i : Position) :
    review check_886bc59cec07_15 e i = .listed ↔
    e.applies check_886bc59cec07_15 i (words check_886bc59cec07_15 i) = .yes ∧
    e.fact check_886bc59cec07_15 i (words check_886bc59cec07_15 i) = .yes :=
  positive_iff check_886bc59cec07_15 e i
example : tests check_886bc59cec07_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第三十七条（节选）　湟水流域县级以上人民政府生态环境、工业和信息化等部门应当对煤炭、火电、钢铁、焦化、化工、有色金属等行业以及有下列情形之一的企业依法实施强制性清洁生产审核的情况进行监督：（一）污染物排放超过国家或者地方规定的排放标准的；（二）污染物排放超过重点水污染物排放总量控制指标的；
按引导语核对前两项的归属
-/
def check_886bc59cec07_37 : Rule :=
  ⟨"湟水流域县级以上人民政府生态环境、工业和信息化等部门应当对煤炭、火电、钢铁、焦化、化工、有色金属等行业以及有下列情形之一的企业依法实施强制性清洁生产审核的情况进行监督", .member, "污染物排放超过国家或者地方规定的排放标准的", "污染物排放超过重点水污染物排放总量控制指标的"⟩
theorem rule_886bc59cec07_37 (e : Evidence) (i : Position) :
    review check_886bc59cec07_37 e i = .listed ↔
    e.applies check_886bc59cec07_37 i (words check_886bc59cec07_37 i) = .yes ∧
    e.fact check_886bc59cec07_37 i (words check_886bc59cec07_37 i) = .yes :=
  positive_iff check_886bc59cec07_37 e i
example : tests check_886bc59cec07_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第八十一条（节选）　本条例下列用语的含义：（一）最终用户，是指接受供水、供电、供气、供热等服务的最终分户业主或者实际使用人。（二）专有部分，是指物业管理区域内的房屋（含整栋建筑物）、车位、摊位，以及规划专属于特定房屋且建设单位销售时已经根据规划列入该特定房屋买卖合同中的露台等特定空间。其具有构造上的独立性，能够明确区分；具有利用上的独立性，可以排他使用；能够登记成为特定业主所有权的客体。
按引导语核对前两项的归属
-/
def check_e5747f0801cf_81 : Rule :=
  ⟨"本条例下列用语的含义", .member, "最终用户，是指接受供水、供电、供气、供热等服务的最终分户业主或者实际使用人", "专有部分，是指物业管理区域内的房屋（含整栋建筑物）、车位、摊位，以及规划专属于特定房屋且建设单位销售时已经根据规划列入该特定房屋买卖合同中的露台等特定空间。其具有构造上的独立性，能够明确区分；具有利用上的独立性，可以排他使用；能够登记成为特定业主所有权的客体"⟩
theorem rule_e5747f0801cf_81 (e : Evidence) (i : Position) :
    review check_e5747f0801cf_81 e i = .listed ↔
    e.applies check_e5747f0801cf_81 i (words check_e5747f0801cf_81 i) = .yes ∧
    e.fact check_e5747f0801cf_81 i (words check_e5747f0801cf_81 i) = .yes :=
  positive_iff check_e5747f0801cf_81 e i
example : tests check_e5747f0801cf_81 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第四十条（节选）　本条例中下列用语的含义：（一）通信设备，是指基站、中继站、微波站、直放站、室内分布系统、无线局域网（WLAN）系统、有线接入设备、数据存储设备、公用电话终端等。（二）通信线路，是指光（电）缆、电力电缆等，交接箱、分光器、分（配）线盒等，管道、槽道、人井（手孔），电杆、拉线、吊线、挂钩等支撑加固和保护装置，标石、标志标牌、井盖等附属配套设施。
按引导语核对前两项的归属
-/
def check_78c568db1442_40 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "通信设备，是指基站、中继站、微波站、直放站、室内分布系统、无线局域网（WLAN）系统、有线接入设备、数据存储设备、公用电话终端等", "通信线路，是指光（电）缆、电力电缆等，交接箱、分光器、分（配）线盒等，管道、槽道、人井（手孔），电杆、拉线、吊线、挂钩等支撑加固和保护装置，标石、标志标牌、井盖等附属配套设施"⟩
theorem rule_78c568db1442_40 (e : Evidence) (i : Position) :
    review check_78c568db1442_40 e i = .listed ↔
    e.applies check_78c568db1442_40 i (words check_78c568db1442_40 i) = .yes ∧
    e.fact check_78c568db1442_40 i (words check_78c568db1442_40 i) = .yes :=
  positive_iff check_78c568db1442_40 e i
example : tests check_78c568db1442_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第二十条（节选）　科协的经费来源是：（一）同级人民政府拨给的行政费、事业费、基本建设费和学术交流等专项经费；（二）会员缴纳的会费；
按引导语核对前两项的归属
-/
def check_9bed4676d564_20 : Rule :=
  ⟨"科协的经费来源是", .member, "同级人民政府拨给的行政费、事业费、基本建设费和学术交流等专项经费", "会员缴纳的会费"⟩
theorem rule_9bed4676d564_20 (e : Evidence) (i : Position) :
    review check_9bed4676d564_20 e i = .listed ↔
    e.applies check_9bed4676d564_20 i (words check_9bed4676d564_20 i) = .yes ∧
    e.fact check_9bed4676d564_20 i (words check_9bed4676d564_20 i) = .yes :=
  positive_iff check_9bed4676d564_20 e i
example : tests check_9bed4676d564_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第十一条（节选）　有关部门和组织应当在农村牧区开展下列科普活动：（一）农牧业生产知识宣传和技能培训，提供技术咨询和市场信息服务；（二）自然资源和生态环境保护知识的宣传；
按引导语核对前两项的归属
-/
def check_1c0ae4883950_11 : Rule :=
  ⟨"有关部门和组织应当在农村牧区开展下列科普活动", .member, "农牧业生产知识宣传和技能培训，提供技术咨询和市场信息服务", "自然资源和生态环境保护知识的宣传"⟩
theorem rule_1c0ae4883950_11 (e : Evidence) (i : Position) :
    review check_1c0ae4883950_11 e i = .listed ↔
    e.applies check_1c0ae4883950_11 i (words check_1c0ae4883950_11 i) = .yes ∧
    e.fact check_1c0ae4883950_11 i (words check_1c0ae4883950_11 i) = .yes :=
  positive_iff check_1c0ae4883950_11 e i
example : tests check_1c0ae4883950_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第十七条（节选）　执法机关对罚没财物应当按以下规定处理：（一）金银、外币以及国库券、债券、股票等有价证券，由专管或者专营金银、外汇、证券业务的金融、证券机构予以收购、兑换、兑现；（二）金、银、珠宝等制作的工艺品（包括饰品和器皿），古玩、文物，经专门管理部门鉴定估价后，应当由国家收藏的，交有关部门收藏；无收藏价值的，可以拍卖处理；
按引导语核对前两项的归属
-/
def check_0ae117306670_17 : Rule :=
  ⟨"执法机关对罚没财物应当按以下规定处理", .member, "金银、外币以及国库券、债券、股票等有价证券，由专管或者专营金银、外汇、证券业务的金融、证券机构予以收购、兑换、兑现", "金、银、珠宝等制作的工艺品（包括饰品和器皿），古玩、文物，经专门管理部门鉴定估价后，应当由国家收藏的，交有关部门收藏；无收藏价值的，可以拍卖处理"⟩
theorem rule_0ae117306670_17 (e : Evidence) (i : Position) :
    review check_0ae117306670_17 e i = .listed ↔
    e.applies check_0ae117306670_17 i (words check_0ae117306670_17 i) = .yes ∧
    e.fact check_0ae117306670_17 i (words check_0ae117306670_17 i) = .yes :=
  positive_iff check_0ae117306670_17 e i
example : tests check_0ae117306670_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第四十一条（节选）　邮政管理部门依法履行监督管理职责，可以采取下列监督检查措施：（一）进入邮政企业、快递企业、集邮票品集中交易市场、邮政用品用具生产企业或者涉嫌违反邮政法律、法规活动的其他场所实施现场检查；（二）向有关单位和个人了解情况；
按引导语核对前两项的归属
-/
def check_66dc5d6ff3a0_41 : Rule :=
  ⟨"邮政管理部门依法履行监督管理职责，可以采取下列监督检查措施", .member, "进入邮政企业、快递企业、集邮票品集中交易市场、邮政用品用具生产企业或者涉嫌违反邮政法律、法规活动的其他场所实施现场检查", "向有关单位和个人了解情况"⟩
theorem rule_66dc5d6ff3a0_41 (e : Evidence) (i : Position) :
    review check_66dc5d6ff3a0_41 e i = .listed ↔
    e.applies check_66dc5d6ff3a0_41 i (words check_66dc5d6ff3a0_41 i) = .yes ∧
    e.fact check_66dc5d6ff3a0_41 i (words check_66dc5d6ff3a0_41 i) = .yes :=
  positive_iff check_66dc5d6ff3a0_41 e i
example : tests check_66dc5d6ff3a0_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410ae72026385
原文节选
第四十一条（节选）　地震灾害发生后，县级以上人民政府抗震救灾指挥机构应当组织有关部门和单位迅速调查受灾情况，除采取国家规定的紧急措施外，还应当根据需要采取以下紧急措施：（一）撤离危险地区居民；（二）组织调配志愿者队伍和有专长的公民有序参加抗震救灾活动；
按引导语核对前两项义务
-/
def check_53400582515a_41 : Rule :=
  ⟨"地震灾害发生后，县级以上人民政府抗震救灾指挥机构应当组织有关部门和单位迅速调查受灾情况，除采取国家规定的紧急措施外，还应当根据需要采取以下紧急措施", .must, "撤离危险地区居民", "组织调配志愿者队伍和有专长的公民有序参加抗震救灾活动"⟩
theorem rule_53400582515a_41 (e : Evidence) (i : Position) :
    review check_53400582515a_41 e i = .fulfilled ↔
    e.applies check_53400582515a_41 i (words check_53400582515a_41 i) = .yes ∧
    e.fact check_53400582515a_41 i (words check_53400582515a_41 i) = .yes :=
  positive_iff check_53400582515a_41 e i
example : tests check_53400582515a_41 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第十八条（节选）　在饮用水水源准保护区内，禁止从事下列活动：（一）设置排污口；（二）新建、扩建严重污染水体的建设项目，改建增加排污量的建设项目；
按引导语核对前两项禁止事项
-/
def check_138ffd036f79_18 : Rule :=
  ⟨"在饮用水水源准保护区内，禁止从事下列活动", .ban, "设置排污口", "新建、扩建严重污染水体的建设项目，改建增加排污量的建设项目"⟩
theorem rule_138ffd036f79_18 (e : Evidence) (i : Position) :
    review check_138ffd036f79_18 e i = .prohibited ↔
    e.applies check_138ffd036f79_18 i (words check_138ffd036f79_18 i) = .yes ∧
    e.fact check_138ffd036f79_18 i (words check_138ffd036f79_18 i) = .yes :=
  positive_iff check_138ffd036f79_18 e i
example : tests check_138ffd036f79_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
