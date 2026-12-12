import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第五十四条（节选）　常务委员会可以根据需要，组织对相关法规开展执法检查，了解法规的执行情况，提出落实和完善法规的意见。
许可条件与完整事项
-/
def check_be098a8d2e5b_54 : Rule := ⟨.may, none, some "常务委员会", .none, "根据需要，组织对相关法规开展执法检查，了解法规的执行情况，提出落实和完善法规的意见"⟩
theorem rule_be098a8d2e5b_54 (e : Evidence) :
    review check_be098a8d2e5b_54 e = .allowed ↔ established check_be098a8d2e5b_54 e :=
  established_iff check_be098a8d2e5b_54 e
example : tests check_be098a8d2e5b_54 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第二十二条（节选）　本市各级人民政府及有关部门可以通过政府购买服务方式，将符合条件的矛盾纠纷化解工作委托社会力量承担。
许可条件与方式
-/
def check_cc412dd96e5b_22 : Rule := ⟨.may, none, some "本市各级人民政府及有关部门", .method "通过政府购买服务方式", "将符合条件的矛盾纠纷化解工作委托社会力量承担"⟩
theorem rule_cc412dd96e5b_22 (e : Evidence) :
    review check_cc412dd96e5b_22 e = .allowed ↔ established check_cc412dd96e5b_22 e :=
  established_iff check_cc412dd96e5b_22 e
example : tests check_cc412dd96e5b_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第二十六条（节选）　人民法院、人民检察院、司法行政部门可以运用司法建议书、检察建议书、行政复议意见书等形式，对在司法审判、检察监督、行政复议等工作中发现的矛盾纠纷问题提出意见、建议，预防和减少矛盾的产生。
许可条件与完整事项
-/
def check_cc412dd96e5b_26 : Rule := ⟨.may, none, some "人民法院、人民检察院、司法行政部门", .none, "运用司法建议书、检察建议书、行政复议意见书等形式，对在司法审判、检察监督、行政复议等工作中发现的矛盾纠纷问题提出意见、建议，预防和减少矛盾的产生"⟩
theorem rule_cc412dd96e5b_26 (e : Evidence) :
    review check_cc412dd96e5b_26 e = .allowed ↔ established check_cc412dd96e5b_26 e :=
  established_iff check_cc412dd96e5b_26 e
example : tests check_cc412dd96e5b_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
