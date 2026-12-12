import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第二十条（节选）　市人民代表大会专门委员会审议地方性法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_3cb1c0258161_20 : Rule := ⟨.may, some "市人民代表大会专门委员会审议地方性法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_3cb1c0258161_20 (e : Evidence) :
    review check_3cb1c0258161_20 e = .allowed ↔ established check_3cb1c0258161_20 e :=
  established_iff check_3cb1c0258161_20 e
example : tests check_3cb1c0258161_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第三十九条（节选）　根据需要，可以要求有关机关、组织派有关负责人说明情况。
许可条件与完整事项
-/
def check_3cb1c0258161_39 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派有关负责人说明情况"⟩
theorem rule_3cb1c0258161_39 (e : Evidence) :
    review check_3cb1c0258161_39 e = .allowed ↔ established check_3cb1c0258161_39 e :=
  established_iff check_3cb1c0258161_39 e
example : tests check_3cb1c0258161_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第四十条（节选）　地方性法规案有关问题部门间争议较大的，可以引入第三方开展评估，充分听取各方面的意见。
许可条件与完整事项
-/
def check_3cb1c0258161_40 : Rule := ⟨.may, some "地方性法规案有关问题部门间争议较大的", none, .none, "引入第三方开展评估，充分听取各方面的意见"⟩
theorem rule_3cb1c0258161_40 (e : Evidence) :
    review check_3cb1c0258161_40 e = .allowed ↔ established check_3cb1c0258161_40 e :=
  established_iff check_3cb1c0258161_40 e
example : tests check_3cb1c0258161_40 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第五十三条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会、旗县区人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_3cb1c0258161_53 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会专门委员会、旗县区人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_3cb1c0258161_53 (e : Evidence) :
    review check_3cb1c0258161_53 e = .allowed ↔ established check_3cb1c0258161_53 e :=
  established_iff check_3cb1c0258161_53 e
example : tests check_3cb1c0258161_53 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第二十二条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_d46332588422_22 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_d46332588422_22 (e : Evidence) :
    review check_d46332588422_22 e = .allowed ↔ established check_d46332588422_22 e :=
  established_iff check_d46332588422_22 e
example : tests check_d46332588422_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第二十七条（节选）　代表团可以组织本代表团代表接受新闻媒体采访。
许可条件与完整事项
-/
def check_d46332588422_27 : Rule := ⟨.may, none, some "代表团", .none, "组织本代表团代表接受新闻媒体采访"⟩
theorem rule_d46332588422_27 (e : Evidence) :
    review check_d46332588422_27 e = .allowed ↔ established check_d46332588422_27 e :=
  established_iff check_d46332588422_27 e
example : tests check_d46332588422_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第二十八条（节选）　市人民代表大会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_d46332588422_28 : Rule := ⟨.may, none, some "市人民代表大会全体会议", .none, "设旁听席"⟩
theorem rule_d46332588422_28 (e : Evidence) :
    review check_d46332588422_28 e = .allowed ↔ established check_d46332588422_28 e :=
  established_iff check_d46332588422_28 e
example : tests check_d46332588422_28 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第三十条（节选）　根据需要，可以同时使用蒙古语言文字。
许可条件与完整事项
-/
def check_d46332588422_30 : Rule := ⟨.may, some "根据需要", none, .none, "同时使用蒙古语言文字"⟩
theorem rule_d46332588422_30 (e : Evidence) :
    review check_d46332588422_30 e = .allowed ↔ established check_d46332588422_30 e :=
  established_iff check_d46332588422_30 e
example : tests check_d46332588422_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第三十七条（节选）　城市更新以拆除重建和改建、扩建方式实施的，可以按照相应土地用途和利用情况，依法重新设定土地使用性质和期限。
许可条件与依据
-/
def check_ece0151f5db6_37 : Rule := ⟨.may, some "城市更新以拆除重建和改建、扩建方式实施的", none, .basis "按照相应土地用途和利用情况", "依法重新设定土地使用性质和期限"⟩
theorem rule_ece0151f5db6_37 (e : Evidence) :
    review check_ece0151f5db6_37 e = .allowed ↔ established check_ece0151f5db6_37 e :=
  established_iff check_ece0151f5db6_37 e
example : tests check_ece0151f5db6_37 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《包头市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814467454e6
原文节选
第十七条（节选）　限制民事行为能力人经监护人同意，可以参加与其年龄、身体和智力状况相适应的志愿服务活动。
许可条件与完整事项
-/
def check_194f17f0e88d_17 : Rule := ⟨.may, some "限制民事行为能力人经监护人同意", none, .none, "参加与其年龄、身体和智力状况相适应的志愿服务活动"⟩
theorem rule_194f17f0e88d_17 (e : Evidence) :
    review check_194f17f0e88d_17 e = .allowed ↔ established check_194f17f0e88d_17 e :=
  established_iff check_194f17f0e88d_17 e
example : tests check_194f17f0e88d_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《包头市禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dc8be076e1
原文节选
第十二条（节选）　旗县区人民政府经市人民政府批准，可以结合本地区实际，实施国家和自治区的合理利用草原试验示范、标准化养殖示范、草牧业试点示范等项目。
许可条件与依据
-/
def check_c10702ffd8f8_12 : Rule := ⟨.may, some "旗县区人民政府经市人民政府批准", none, .basis "结合本地区实际", "实施国家和自治区的合理利用草原试验示范、标准化养殖示范、草牧业试点示范等项目"⟩
theorem rule_c10702ffd8f8_12 (e : Evidence) :
    review check_c10702ffd8f8_12 e = .allowed ↔ established check_c10702ffd8f8_12 e :=
  established_iff check_c10702ffd8f8_12 e
example : tests check_c10702ffd8f8_12 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第十四条（节选）　开发区可以设立中介和服务机构，从事法律、审计、会议、信息咨询等服务活动。
许可条件与完整事项
-/
def check_5fef78e1f209_14 : Rule := ⟨.may, none, some "开发区", .none, "设立中介和服务机构，从事法律、审计、会议、信息咨询等服务活动"⟩
theorem rule_5fef78e1f209_14 (e : Evidence) :
    review check_5fef78e1f209_14 e = .allowed ↔ established check_5fef78e1f209_14 e :=
  established_iff check_5fef78e1f209_14 e
example : tests check_5fef78e1f209_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第二十二条（节选）　开发区管委会可以建立人才市场、劳动力市场。
许可条件与完整事项
-/
def check_5fef78e1f209_22 : Rule := ⟨.may, none, some "开发区管委会", .none, "建立人才市场、劳动力市场"⟩
theorem rule_5fef78e1f209_22 (e : Evidence) :
    review check_5fef78e1f209_22 e = .allowed ↔ established check_5fef78e1f209_22 e :=
  established_iff check_5fef78e1f209_22 e
example : tests check_5fef78e1f209_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第二十八条（节选）　经海关批准，开发区可以设立保税仓库、保税工厂。
许可条件与完整事项
-/
def check_5fef78e1f209_28 : Rule := ⟨.may, some "经海关批准", some "开发区", .none, "设立保税仓库、保税工厂"⟩
theorem rule_5fef78e1f209_28 (e : Evidence) :
    review check_5fef78e1f209_28 e = .allowed ↔ established check_5fef78e1f209_28 e :=
  established_iff check_5fef78e1f209_28 e
example : tests check_5fef78e1f209_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
