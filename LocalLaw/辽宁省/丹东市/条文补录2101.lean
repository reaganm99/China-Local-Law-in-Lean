import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第十五条（节选）　法制工作委员会可以建立立法项目库，通过多种方式做好立法项目储备。
许可条件与完整事项
-/
def check_ceb1fe453721_15 : Rule := ⟨.may, none, some "法制工作委员会", .none, "建立立法项目库，通过多种方式做好立法项目储备"⟩
theorem rule_ceb1fe453721_15 (e : Evidence) :
    review check_ceb1fe453721_15 e = .allowed ↔ established check_ceb1fe453721_15 e :=
  established_iff check_ceb1fe453721_15 e
example : tests check_ceb1fe453721_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第十六条（节选）　法制工作委员会可以组织专家对地方立法规划草案和年度地方立法计划草案进行论证，广泛征求意见。
许可条件与完整事项
-/
def check_ceb1fe453721_16 : Rule := ⟨.may, none, some "法制工作委员会", .none, "组织专家对地方立法规划草案和年度地方立法计划草案进行论证，广泛征求意见"⟩
theorem rule_ceb1fe453721_16 (e : Evidence) :
    review check_ceb1fe453721_16 e = .allowed ↔ established check_ceb1fe453721_16 e :=
  established_iff check_ceb1fe453721_16 e
example : tests check_ceb1fe453721_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第二十五条（节选）　有关的专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_ceb1fe453721_25 : Rule := ⟨.may, some "有关的专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_ceb1fe453721_25 (e : Evidence) :
    review check_ceb1fe453721_25 e = .allowed ↔ established check_ceb1fe453721_25 e :=
  established_iff check_ceb1fe453721_25 e
example : tests check_ceb1fe453721_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第四十四条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员和常务委员会工作机构、办事机构的负责人员列席会议，发表意见。
许可条件与完整事项
-/
def check_ceb1fe453721_44 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员和常务委员会工作机构、办事机构的负责人员列席会议，发表意见"⟩
theorem rule_ceb1fe453721_44 (e : Evidence) :
    review check_ceb1fe453721_44 e = .allowed ↔ established check_ceb1fe453721_44 e :=
  established_iff check_ceb1fe453721_44 e
example : tests check_ceb1fe453721_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第六十条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、各县（市）区人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释的要求。
许可条件与完整事项
-/
def check_ceb1fe453721_60 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会、各县（市）区人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释的要求"⟩
theorem rule_ceb1fe453721_60 (e : Evidence) :
    review check_ceb1fe453721_60 e = .allowed ↔ established check_ceb1fe453721_60 e :=
  established_iff check_ceb1fe453721_60 e
example : tests check_ceb1fe453721_60 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第七十七条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关市级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规。
许可条件与完整事项
-/
def check_ceb1fe453721_77 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "会同有关市级人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规"⟩
theorem rule_ceb1fe453721_77 (e : Evidence) :
    review check_ceb1fe453721_77 e = .allowed ↔ established check_ceb1fe453721_77 e :=
  established_iff check_ceb1fe453721_77 e
example : tests check_ceb1fe453721_77 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第十一条（节选）　代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_62d3c5eccecc_11 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组"⟩
theorem rule_62d3c5eccecc_11 (e : Evidence) :
    review check_62d3c5eccecc_11 e = .allowed ↔ established check_62d3c5eccecc_11 e :=
  established_iff check_62d3c5eccecc_11 e
example : tests check_62d3c5eccecc_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第十八条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_62d3c5eccecc_18 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_62d3c5eccecc_18 (e : Evidence) :
    review check_62d3c5eccecc_18 e = .allowed ↔ established check_62d3c5eccecc_18 e :=
  established_iff check_62d3c5eccecc_18 e
example : tests check_62d3c5eccecc_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第二十二条（节选）　大会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_62d3c5eccecc_22 : Rule := ⟨.may, none, some "大会全体会议", .none, "设旁听席"⟩
theorem rule_62d3c5eccecc_22 (e : Evidence) :
    review check_62d3c5eccecc_22 e = .allowed ↔ established check_62d3c5eccecc_22 e :=
  established_iff check_62d3c5eccecc_22 e
example : tests check_62d3c5eccecc_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第二十三条（节选）　市人民代表大会会议可以举行新闻发布会、记者会。
许可条件与完整事项
-/
def check_62d3c5eccecc_23 : Rule := ⟨.may, none, some "市人民代表大会会议", .none, "举行新闻发布会、记者会"⟩
theorem rule_62d3c5eccecc_23 (e : Evidence) :
    review check_62d3c5eccecc_23 e = .allowed ↔ established check_62d3c5eccecc_23 e :=
  established_iff check_62d3c5eccecc_23 e
example : tests check_62d3c5eccecc_23 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第九条（节选）　村（居）民委员会可以根据谁产生谁负责、谁受益谁付费的原则，向村（居）民、辖区内单位及个体工商户收取垃圾处置费；
许可条件与依据
-/
def check_78f27b9850b9_9 : Rule := ⟨.may, none, some "村（居）民委员会", .basis "根据谁产生谁负责、谁受益谁付费的原则", "向村（居）民、辖区内单位及个体工商户收取垃圾处置费"⟩
theorem rule_78f27b9850b9_9 (e : Evidence) :
    review check_78f27b9850b9_9 e = .allowed ↔ established check_78f27b9850b9_9 e :=
  established_iff check_78f27b9850b9_9 e
example : tests check_78f27b9850b9_9 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第三十七条（节选）　市、县（市、区）人民政府及其有关部门可以通过购买服务、招募志愿者等方式，组建社会文明引导队伍，协助做好文明行为宣传、监督、劝导等工作，并保障其合法权益。
许可条件与方式
-/
def check_2de90f02b8fc_37 : Rule := ⟨.may, none, some "市、县（市、区）人民政府及其有关部门", .method "通过购买服务、招募志愿者等方式", "组建社会文明引导队伍，协助做好文明行为宣传、监督、劝导等工作，并保障其合法权益"⟩
theorem rule_2de90f02b8fc_37 (e : Evidence) :
    review check_2de90f02b8fc_37 e = .allowed ↔ established check_2de90f02b8fc_37 e :=
  established_iff check_2de90f02b8fc_37 e
example : tests check_2de90f02b8fc_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第四十一条（节选）　市、县人民政府可以运用卫星、无人机、移动互联网、视频监控等现代信息技术，加强河道采砂监管。
许可条件与完整事项
-/
def check_094012389146_41 : Rule := ⟨.may, none, some "市、县人民政府", .none, "运用卫星、无人机、移动互联网、视频监控等现代信息技术，加强河道采砂监管"⟩
theorem rule_094012389146_41 (e : Evidence) :
    review check_094012389146_41 e = .allowed ↔ established check_094012389146_41 e :=
  established_iff check_094012389146_41 e
example : tests check_094012389146_41 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
