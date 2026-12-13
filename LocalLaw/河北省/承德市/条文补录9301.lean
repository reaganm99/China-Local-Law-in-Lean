import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第五条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项制定地方性法规：（一）为执行法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规的规定，需要根据本行政区域的实际情况作出具体规定的；（二）属于地方性事务需要制定地方性法规的；（三）除只能由法律规定的事项外，国家尚未制定法律或者行政法规，根据本市实际，需要先行制定地方性法规的；（四）法律规定由地方性法规作出规定的。
按项核对地方立法事项
-/
def check_76f97ed2bf2d_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规和省人民代表大会及其常务委员会制定的地方性法规的规定，需要根据本行政区域的实际情况作出具体规定的", "属于地方性事务需要制定地方性法规的", "除只能由法律规定的事项外，国家尚未制定法律或者行政法规，根据本市实际，需要先行制定地方性法规的", "法律规定由地方性法规作出规定的"]⟩
theorem rule_76f97ed2bf2d_5 (i : Nat) (e : Evidence) :
    review check_76f97ed2bf2d_5 i e = positive check_76f97ed2bf2d_5.mode ↔
    e.scope check_76f97ed2bf2d_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_76f97ed2bf2d_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_76f97ed2bf2d_5 i e
example : tests check_76f97ed2bf2d_5 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第十五条（节选）　热用户不得有下列行为:(一)擅自改动室内供热设施,确实影响供热质量;(二)擅自安装放水阀、循环泵;(三)擅自开启、调节、移动、拆除供热阀门及铅封、计量器具等;(四)排放和取用供热设施内的热水或者蒸汽;(五)擅自扩大供热面积;(六)阻碍供热单位对供热设施进行维护、管理;(七)其他影响供热设施正常运行和供热质量的行为。
按项核对明列禁止
-/
def check_8bd86154a2e1_15 : Rule :=
  ⟨"热用户不得有下列行为:", .ban, ["擅自改动室内供热设施,确实影响供热质量", "擅自安装放水阀、循环泵", "擅自开启、调节、移动、拆除供热阀门及铅封、计量器具等", "排放和取用供热设施内的热水或者蒸汽", "擅自扩大供热面积", "阻碍供热单位对供热设施进行维护、管理", "其他影响供热设施正常运行和供热质量的行为"]⟩
theorem rule_8bd86154a2e1_15 (i : Nat) (e : Evidence) :
    review check_8bd86154a2e1_15 i e = positive check_8bd86154a2e1_15.mode ↔
    e.scope check_8bd86154a2e1_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8bd86154a2e1_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8bd86154a2e1_15 i e
example : tests check_8bd86154a2e1_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第十四条（节选）　业主委员会应当履行下列职责:(一)执行业主大会的决定和决议;(二)召集业主大会会议,报告物业管理的实施情况;(三)代表业主与业主大会选聘的物业服务人签订物业服务合同,监督和协助物业服务人履行物业服务合同;(四)及时了解业主、物业使用人的意见和建议,监督管理规约的实施;(五)督促业主及时足额支付物业费;(六)每年公布业主共有部分经营与收益、住宅专项维修资金使用、经费开支等信息;(七)对违反法律法规和管理规约损害他人合法权益的行为,有权依照法律、法规以及管理规约向有关部门举报;(八)业主大会赋予的其他职责。
按项核对明列职责
-/
def check_cde8c0d8a177_14 : Rule :=
  ⟨"业主委员会应当履行下列职责:", .role, ["执行业主大会的决定和决议", "召集业主大会会议,报告物业管理的实施情况", "代表业主与业主大会选聘的物业服务人签订物业服务合同,监督和协助物业服务人履行物业服务合同", "及时了解业主、物业使用人的意见和建议,监督管理规约的实施", "督促业主及时足额支付物业费", "每年公布业主共有部分经营与收益、住宅专项维修资金使用、经费开支等信息", "对违反法律法规和管理规约损害他人合法权益的行为,有权依照法律、法规以及管理规约向有关部门举报", "业主大会赋予的其他职责"]⟩
theorem rule_cde8c0d8a177_14 (i : Nat) (e : Evidence) :
    review check_cde8c0d8a177_14 i e = positive check_cde8c0d8a177_14.mode ↔
    e.scope check_cde8c0d8a177_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cde8c0d8a177_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_cde8c0d8a177_14 i e
example : tests check_cde8c0d8a177_14 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
