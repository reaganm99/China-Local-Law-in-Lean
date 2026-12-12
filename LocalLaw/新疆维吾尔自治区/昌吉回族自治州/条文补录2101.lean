import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第九条（节选）　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以与设区的市、自治州人民代表大会及其常务委员会协同制定地方性法规。
许可条件与完整事项
-/
def check_5618bb46c001_9 : Rule := ⟨.may, some "自治州人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "与设区的市、自治州人民代表大会及其常务委员会协同制定地方性法规"⟩
theorem rule_5618bb46c001_9 (e : Evidence) :
    review check_5618bb46c001_9 e = .allowed ↔ established check_5618bb46c001_9 e :=
  established_iff check_5618bb46c001_9 e
example : tests check_5618bb46c001_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第十四条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_5618bb46c001_14 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_5618bb46c001_14 (e : Evidence) :
    review check_5618bb46c001_14 e = .allowed ↔ established check_5618bb46c001_14 e :=
  established_iff check_5618bb46c001_14 e
example : tests check_5618bb46c001_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第十二条（节选）　各代表团可以分设若干代表小组，代表小组会议推选小组召集人。
许可条件与完整事项
-/
def check_6c7a4130b23d_12 : Rule := ⟨.may, none, some "各代表团", .none, "分设若干代表小组，代表小组会议推选小组召集人"⟩
theorem rule_6c7a4130b23d_12 (e : Evidence) :
    review check_6c7a4130b23d_12 e = .allowed ↔ established check_6c7a4130b23d_12 e :=
  established_iff check_6c7a4130b23d_12 e
example : tests check_6c7a4130b23d_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第二十六条（节选）　自治州人民代表大会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_6c7a4130b23d_26 : Rule := ⟨.may, none, some "自治州人民代表大会全体会议", .none, "设旁听席"⟩
theorem rule_6c7a4130b23d_26 (e : Evidence) :
    review check_6c7a4130b23d_26 e = .allowed ↔ established check_6c7a4130b23d_26 e :=
  established_iff check_6c7a4130b23d_26 e
example : tests check_6c7a4130b23d_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第二十七条（节选）　代表团可以组织本团代表接受新闻媒体采访。
许可条件与完整事项
-/
def check_6c7a4130b23d_27 : Rule := ⟨.may, none, some "代表团", .none, "组织本团代表接受新闻媒体采访"⟩
theorem rule_6c7a4130b23d_27 (e : Evidence) :
    review check_6c7a4130b23d_27 e = .allowed ↔ established check_6c7a4130b23d_27 e :=
  established_iff check_6c7a4130b23d_27 e
example : tests check_6c7a4130b23d_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第三十二条（节选）　专门委员会在审查代表提出的议案时，可以邀请有关方面的代表和专家列席会议，发表意见。
许可条件与完整事项
-/
def check_6c7a4130b23d_32 : Rule := ⟨.may, some "专门委员会在审查代表提出的议案时", none, .none, "邀请有关方面的代表和专家列席会议，发表意见"⟩
theorem rule_6c7a4130b23d_32 (e : Evidence) :
    review check_6c7a4130b23d_32 e = .allowed ↔ established check_6c7a4130b23d_32 e :=
  established_iff check_6c7a4130b23d_32 e
example : tests check_6c7a4130b23d_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第五十一条（节选）　不同的选举单位选出的代表可以酝酿，联合提出候选人。
许可条件与完整事项
-/
def check_6c7a4130b23d_51 : Rule := ⟨.may, none, some "不同的选举单位选出的代表", .none, "酝酿，联合提出候选人"⟩
theorem rule_6c7a4130b23d_51 (e : Evidence) :
    review check_6c7a4130b23d_51 e = .allowed ↔ established check_6c7a4130b23d_51 e :=
  established_iff check_6c7a4130b23d_51 e
example : tests check_6c7a4130b23d_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第六十六条（节选）　提出质询案的代表半数以上对受质询机关的答复不满意的，可以提出要求，经主席团决定由受质询的机关再作答复。
许可条件与完整事项
-/
def check_6c7a4130b23d_66 : Rule := ⟨.may, some "提出质询案的代表半数以上对受质询机关的答复不满意的", none, .none, "提出要求，经主席团决定由受质询的机关再作答复"⟩
theorem rule_6c7a4130b23d_66 (e : Evidence) :
    review check_6c7a4130b23d_66 e = .allowed ↔ established check_6c7a4130b23d_66 e :=
  established_iff check_6c7a4130b23d_66 e
example : tests check_6c7a4130b23d_66 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
