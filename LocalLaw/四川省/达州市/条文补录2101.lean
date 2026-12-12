import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第四十五条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员和市人民代表大会代表列席会议，发表意见。
许可条件与完整事项
-/
def check_3ff67212623f_45 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员和市人民代表大会代表列席会议，发表意见"⟩
theorem rule_3ff67212623f_45 (e : Evidence) :
    review check_3ff67212623f_45 e = .allowed ↔ established check_3ff67212623f_45 e :=
  established_iff check_3ff67212623f_45 e
example : tests check_3ff67212623f_45 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第十条（节选）　市、县级人民政府可以运用市场机制盘活存量用地和低效用地，积极探索推广增加混合产业用地供给、工业用地快速办理、节约集约用地等改革经验。
许可条件与完整事项
-/
def check_3940ffaaecd4_10 : Rule := ⟨.may, none, some "市、县级人民政府", .none, "运用市场机制盘活存量用地和低效用地，积极探索推广增加混合产业用地供给、工业用地快速办理、节约集约用地等改革经验"⟩
theorem rule_3940ffaaecd4_10 (e : Evidence) :
    review check_3940ffaaecd4_10 e = .allowed ↔ established check_3940ffaaecd4_10 e :=
  established_iff check_3940ffaaecd4_10 e
example : tests check_3940ffaaecd4_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第七条（节选）　经市、县级人民政府批准，市容环境卫生主管部门可以根据工作需要，配置市容和环境卫生管理协管员，从事宣传教育、巡查、信息收集、违法行为劝阻等辅助性工作。
许可条件与依据
-/
def check_efa1d446a626_7 : Rule := ⟨.may, some "经市、县级人民政府批准", some "市容环境卫生主管部门", .basis "根据工作需要", "配置市容和环境卫生管理协管员，从事宣传教育、巡查、信息收集、违法行为劝阻等辅助性工作"⟩
theorem rule_efa1d446a626_7 (e : Evidence) :
    review check_efa1d446a626_7 e = .allowed ↔ established check_efa1d446a626_7 e :=
  established_iff check_efa1d446a626_7 e
example : tests check_efa1d446a626_7 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第二十一条（节选）　街道办事处、镇（乡）人民政府可以根据群众需要，在不影响安全、交通、市容环保等情况下，设置临时摊区。
许可条件与依据
-/
def check_efa1d446a626_21 : Rule := ⟨.may, none, some "街道办事处、镇（乡）人民政府", .basis "根据群众需要", "在不影响安全、交通、市容环保等情况下，设置临时摊区"⟩
theorem rule_efa1d446a626_21 (e : Evidence) :
    review check_efa1d446a626_21 e = .allowed ↔ established check_efa1d446a626_21 e :=
  established_iff check_efa1d446a626_21 e
example : tests check_efa1d446a626_21 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
