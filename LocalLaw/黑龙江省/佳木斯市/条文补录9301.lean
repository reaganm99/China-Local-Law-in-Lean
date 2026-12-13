import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第十五条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面涉及的下列事项制定地方性法规：（一）为执行法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规，根据本市实际，需要作出具体规定的；（二）属于本市地方性事务，需要用地方性法规加以规范和调整的；（三）除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律或者行政法规，且省人民代表大会及其常务委员会尚未制定地方性法规，根据本市实际，需要先行作出规定的。
按项核对地方立法事项
-/
def check_90be3d8a3bbb_15 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面涉及的下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规，根据本市实际，需要作出具体规定的", "属于本市地方性事务，需要用地方性法规加以规范和调整的", "除《中华人民共和国立法法》第十一条规定的事项外，国家尚未制定法律或者行政法规，且省人民代表大会及其常务委员会尚未制定地方性法规，根据本市实际，需要先行作出规定的"]⟩
theorem rule_90be3d8a3bbb_15 (i : Nat) (e : Evidence) :
    review check_90be3d8a3bbb_15 i e = positive check_90be3d8a3bbb_15.mode ↔
    e.scope check_90be3d8a3bbb_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_90be3d8a3bbb_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_90be3d8a3bbb_15 i e
example : tests check_90be3d8a3bbb_15 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《佳木斯市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4010a032a33
原文节选
第十五条（节选）　城市绿地建设按照下列规定分工负责：（一）公共绿地、道路绿地由城市绿化行政主管部门负责；（二）单位附属绿地由本单位负责；（三）居住区附属绿地由开发建设单位负责。
按项核对办理规定
-/
def check_ef3f9f89286a_15 : Rule :=
  ⟨"城市绿地建设按照下列规定分工负责：", .standard, ["公共绿地、道路绿地由城市绿化行政主管部门负责", "单位附属绿地由本单位负责", "居住区附属绿地由开发建设单位负责"]⟩
theorem rule_ef3f9f89286a_15 (i : Nat) (e : Evidence) :
    review check_ef3f9f89286a_15 i e = positive check_ef3f9f89286a_15.mode ↔
    e.scope check_ef3f9f89286a_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ef3f9f89286a_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ef3f9f89286a_15 i e
example : tests check_ef3f9f89286a_15 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第十四条（节选）　在网络文明行为方面，遵守下列行为规范：（一）保护个人隐私权，不通过发帖、评论等方式损害他人合法权益；（二）不编造、散布虚假信息，不浏览不良信息；（三）不得发表有损英雄人物形象的言论；（四）网吧等互联网经营场所不得接纳未成年人；（五）其他网络文明行为规范。
按项核对办理规定
-/
def check_13543cb89a2a_14 : Rule :=
  ⟨"在网络文明行为方面，遵守下列行为规范：", .standard, ["保护个人隐私权，不通过发帖、评论等方式损害他人合法权益", "不编造、散布虚假信息，不浏览不良信息", "不得发表有损英雄人物形象的言论", "网吧等互联网经营场所不得接纳未成年人", "其他网络文明行为规范"]⟩
theorem rule_13543cb89a2a_14 (i : Nat) (e : Evidence) :
    review check_13543cb89a2a_14 i e = positive check_13543cb89a2a_14.mode ↔
    e.scope check_13543cb89a2a_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_13543cb89a2a_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_13543cb89a2a_14 i e
example : tests check_13543cb89a2a_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《佳木斯市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be30bd3123a01
原文节选
第十五条（节选）　倡导以下文明行为：（一）厉行节约、反对浪费，珍惜粮食、理性消费；（二）移风易俗，节俭办喜事、丧事，不大操大办、不互相攀比；（三）注重家庭、注重家教、注重家风；（四）助人为乐、拾金不昧；（五）关爱空巢老人、失智老人、留守儿童、失独家庭、残疾人等社会群体；（六）低碳生活、绿色出行，节约油、水、电、气等公共资源，优先选择步行、骑车或者乘坐公共交通工具出行。
按项核对政策支持
-/
def check_13543cb89a2a_15 : Rule :=
  ⟨"倡导以下文明行为：", .support, ["厉行节约、反对浪费，珍惜粮食、理性消费", "移风易俗，节俭办喜事、丧事，不大操大办、不互相攀比", "注重家庭、注重家教、注重家风", "助人为乐、拾金不昧", "关爱空巢老人、失智老人、留守儿童、失独家庭、残疾人等社会群体", "低碳生活、绿色出行，节约油、水、电、气等公共资源，优先选择步行、骑车或者乘坐公共交通工具出行"]⟩
theorem rule_13543cb89a2a_15 (i : Nat) (e : Evidence) :
    review check_13543cb89a2a_15 i e = positive check_13543cb89a2a_15.mode ↔
    e.scope check_13543cb89a2a_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_13543cb89a2a_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_13543cb89a2a_15 i e
example : tests check_13543cb89a2a_15 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
