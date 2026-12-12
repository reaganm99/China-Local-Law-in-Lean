import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第十条（节选）　代表团可以分设若干代表小组，代表小组会议推选小组召集人。
许可条件与完整事项
-/
def check_e0cec71978f7_10 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组，代表小组会议推选小组召集人"⟩
theorem rule_e0cec71978f7_10 (e : Evidence) :
    review check_e0cec71978f7_10 e = .allowed ↔ established check_e0cec71978f7_10 e :=
  established_iff check_e0cec71978f7_10 e
example : tests check_e0cec71978f7_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第二十一条（节选）　代表团可以组织本代表团代表接受新闻媒体采访。
许可条件与完整事项
-/
def check_e0cec71978f7_21 : Rule := ⟨.may, none, some "代表团", .none, "组织本代表团代表接受新闻媒体采访"⟩
theorem rule_e0cec71978f7_21 (e : Evidence) :
    review check_e0cec71978f7_21 e = .allowed ↔ established check_e0cec71978f7_21 e :=
  established_iff check_e0cec71978f7_21 e
example : tests check_e0cec71978f7_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第六十一条（节选）　各民族代表有权使用本民族语言文字提出议案和建议、批评意见，使用本民族语言发言。
行使条件与完整事项
-/
def check_e0cec71978f7_61 : Rule := ⟨.right, none, some "各民族代表", .none, "使用本民族语言文字提出议案和建议、批评意见，使用本民族语言发言"⟩
theorem rule_e0cec71978f7_61 (e : Evidence) :
    review check_e0cec71978f7_61 e = .entitled ↔ established check_e0cec71978f7_61 e :=
  established_iff check_e0cec71978f7_61 e
example : tests check_e0cec71978f7_61 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第十五条（节选）　市人民代表大会及其常务委员会有权依照宪法和《中华人民共和国立法法》的规定，制定地方性法规，报自治区人民代表大会常务委员会批准后生效。
行使条件与依据
-/
def check_6a70113aa015_15 : Rule := ⟨.right, none, some "市人民代表大会及其常务委员会", .basis "依照宪法和《中华人民共和国立法法》的规定", "制定地方性法规，报自治区人民代表大会常务委员会批准后生效"⟩
theorem rule_6a70113aa015_15 (e : Evidence) :
    review check_6a70113aa015_15 e = .entitled ↔ established check_6a70113aa015_15 e :=
  established_iff check_6a70113aa015_15 e
example : tests check_6a70113aa015_15 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第十七条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，就区域性、流域性、共同性事项开展协同立法。
许可条件与完整事项
-/
def check_6a70113aa015_17 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "与有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，就区域性、流域性、共同性事项开展协同立法"⟩
theorem rule_6a70113aa015_17 (e : Evidence) :
    review check_6a70113aa015_17 e = .allowed ↔ established check_6a70113aa015_17 e :=
  established_iff check_6a70113aa015_17 e
example : tests check_6a70113aa015_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第十九条（节选）　专门委员会审议地方性法规案时，可以邀请提出地方性法规案的代表列席会议，发表意见。
许可条件与完整事项
-/
def check_6a70113aa015_19 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请提出地方性法规案的代表列席会议，发表意见"⟩
theorem rule_6a70113aa015_19 (e : Evidence) :
    review check_6a70113aa015_19 e = .allowed ↔ established check_6a70113aa015_19 e :=
  established_iff check_6a70113aa015_19 e
example : tests check_6a70113aa015_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第六十条（节选）　根据需要，可以要求有关机关、组织派有关负责人说明情况。
许可条件与完整事项
-/
def check_6a70113aa015_60 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派有关负责人说明情况"⟩
theorem rule_6a70113aa015_60 (e : Evidence) :
    review check_6a70113aa015_60 e = .allowed ↔ established check_6a70113aa015_60 e :=
  established_iff check_6a70113aa015_60 e
example : tests check_6a70113aa015_60 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第八条（节选）　任何单位和个人有权对违法开采，污染、破坏和浪费地下水的行为进行检举和控告。
行使条件与完整事项
-/
def check_ae5f29ab3957_8 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对违法开采，污染、破坏和浪费地下水的行为进行检举和控告"⟩
theorem rule_ae5f29ab3957_8 (e : Evidence) :
    review check_ae5f29ab3957_8 e = .entitled ↔ established check_ae5f29ab3957_8 e :=
  established_iff check_ae5f29ab3957_8 e
example : tests check_ae5f29ab3957_8 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《吐鲁番市百里风区公路极端天气防范应对规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8e813ca4c64
原文节选
第十三条（节选）　当一方应急物资短缺时，可以根据协议相互调配物资，事后及时补充归还，确保应急救援物资充足供应。
许可条件与完整事项
-/
def check_7881e297d18d_13 : Rule := ⟨.may, some "当一方应急物资短缺时", none, .none, "根据协议相互调配物资，事后及时补充归还，确保应急救援物资充足供应"⟩
theorem rule_7881e297d18d_13 (e : Evidence) :
    review check_7881e297d18d_13 e = .allowed ↔ established check_7881e297d18d_13 e :=
  established_iff check_7881e297d18d_13 e
example : tests check_7881e297d18d_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
