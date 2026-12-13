import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第五十三条（节选）　由市人民政府提请市人民代表大会及其常务委员会审议的地方性法规草案，按照本节有关规定执行。
按明文援引核对办理
-/
def check_578ea3df8164_53 : Rule :=
  ⟨"由市人民政府提请市人民代表大会及其常务委员会审议的地方性法规草案，", "按照", "本节有关规定", "执行", .direct⟩
theorem rule_578ea3df8164_53 (e : Evidence) :
    review check_578ea3df8164_53 e = success check_578ea3df8164_53.mode ↔
    e.scope check_578ea3df8164_53.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_578ea3df8164_53.authority = .yes ∧ e.version check_578ea3df8164_53.authority = .yes ∧
    route check_578ea3df8164_53 e = .yes ∧ e.performed check_578ea3df8164_53.act = .yes ∧
    e.conformity check_578ea3df8164_53.authority check_578ea3df8164_53.act = .yes :=
  success_iff check_578ea3df8164_53 e
example : tests check_578ea3df8164_53 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第二十四条（节选）　基层群众性自治组织、公益活动举办单位和公共服务机构自行招募志愿者，或者城乡社区、单位组织内部人员成立的志愿服务活动队伍开展志愿服务活动的，参照本条例关于志愿服务组织开展志愿服务活动的规定执行。
按参照援引核对办理
-/
def check_b4b6f1ff7d0c_24 : Rule :=
  ⟨"基层群众性自治组织、公益活动举办单位和公共服务机构自行招募志愿者，或者城乡社区、单位组织内部人员成立的志愿服务活动队伍开展志愿服务活动的，", "参照", "本条例关于志愿服务组织开展志愿服务活动的规定", "执行", .analogous⟩
theorem rule_b4b6f1ff7d0c_24 (e : Evidence) :
    review check_b4b6f1ff7d0c_24 e = success check_b4b6f1ff7d0c_24.mode ↔
    e.scope check_b4b6f1ff7d0c_24.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_b4b6f1ff7d0c_24.authority = .yes ∧ e.version check_b4b6f1ff7d0c_24.authority = .yes ∧
    route check_b4b6f1ff7d0c_24 e = .yes ∧ e.performed check_b4b6f1ff7d0c_24.act = .yes ∧
    e.conformity check_b4b6f1ff7d0c_24.authority check_b4b6f1ff7d0c_24.act = .yes :=
  success_iff check_b4b6f1ff7d0c_24 e
example : tests check_b4b6f1ff7d0c_24 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文节选
第六条（节选）　乡级河长主要负责落实上级河长交办的工作，落实责任渠段治理和保护的具体任务，对责任渠段进行常规性巡查，对巡查发现的问题组织整改，并按照规定向上级河长报告。
按明文援引核对办理
-/
def check_caa4d2abf55d_6 : Rule :=
  ⟨"乡级河长主要负责落实上级河长交办的工作，落实责任渠段治理和保护的具体任务，对责任渠段进行常规性巡查，对巡查发现的问题组织整改，并", "按照", "规定", "向上级河长报告", .direct⟩
theorem rule_caa4d2abf55d_6 (e : Evidence) :
    review check_caa4d2abf55d_6 e = success check_caa4d2abf55d_6.mode ↔
    e.scope check_caa4d2abf55d_6.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_caa4d2abf55d_6.authority = .yes ∧ e.version check_caa4d2abf55d_6.authority = .yes ∧
    route check_caa4d2abf55d_6 e = .yes ∧ e.performed check_caa4d2abf55d_6.act = .yes ∧
    e.conformity check_caa4d2abf55d_6.authority check_caa4d2abf55d_6.act = .yes :=
  success_iff check_caa4d2abf55d_6 e
example : tests check_caa4d2abf55d_6 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement
