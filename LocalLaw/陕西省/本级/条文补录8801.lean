import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《陕西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784a7c29756ba4
原文节选
第三十五条（节选）　候选人的提名人应当向会议介绍候选人的基本情况，并对代表提出的问题作必要的说明。
明示并列义务同案核对
-/
def check_39dd36ea59f5_35 : Rule :=
  ⟨"候选人的提名人应当", "向会议介绍候选人的基本情况", "对代表提出的问题作必要的说明"⟩
theorem rule_39dd36ea59f5_35 (e : Evidence) :
    review check_39dd36ea59f5_35 e = .both ↔ e.scope = .yes ∧ e.record check_39dd36ea59f5_35.first = .yes ∧
    e.record check_39dd36ea59f5_35.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_39dd36ea59f5_35 e
example : tests check_39dd36ea59f5_35 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《陕西省各级人民代表大会常务委员会国有资产管理情况监督条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860b67ad0d3b7a
原文节选
第三十条（节选）　初步审议或者审查意见应当提前反馈本级人民政府国有资产管理有关部门进行研究，并据此对国有资产管理情况报告进行修改完善，
明示并列义务同案核对
-/
def check_b507347d699a_30 : Rule :=
  ⟨"初步审议或者审查意见应当", "提前反馈本级人民政府国有资产管理有关部门进行研究", "据此对国有资产管理情况报告进行修改完善"⟩
theorem rule_b507347d699a_30 (e : Evidence) :
    review check_b507347d699a_30 e = .both ↔ e.scope = .yes ∧ e.record check_b507347d699a_30.first = .yes ∧
    e.record check_b507347d699a_30.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_b507347d699a_30 e
example : tests check_b507347d699a_30 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《陕西省地下水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15dd2041f778a
原文节选
第四十二条（节选）　开采矿藏、建设地下工程以及需要取水的地热能开发利用项目建设，应当同步建设安装地下水监测设施设备，并接入地下水监测站网系统，
明示并列义务同案核对
-/
def check_5cbe3c1717c0_42 : Rule :=
  ⟨"开采矿藏、建设地下工程以及需要取水的地热能开发利用项目建设，应当", "同步建设安装地下水监测设施设备", "接入地下水监测站网系统"⟩
theorem rule_5cbe3c1717c0_42 (e : Evidence) :
    review check_5cbe3c1717c0_42 e = .both ↔ e.scope = .yes ∧ e.record check_5cbe3c1717c0_42.first = .yes ∧
    e.record check_5cbe3c1717c0_42.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_5cbe3c1717c0_42 e
example : tests check_5cbe3c1717c0_42 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《陕西省志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd07071bce
原文节选
第二十九条（节选）　志愿服务组织接受的捐赠、资助，应当按照志愿服务组织章程规定的宗旨和服务范围，并根据与捐赠人、资助人约定的合法方式使用。
明示并列义务同案核对
-/
def check_9a8640773da2_29 : Rule :=
  ⟨"志愿服务组织接受的捐赠、资助，应当", "按照志愿服务组织章程规定的宗旨和服务范围", "根据与捐赠人、资助人约定的合法方式使用"⟩
theorem rule_9a8640773da2_29 (e : Evidence) :
    review check_9a8640773da2_29 e = .both ↔ e.scope = .yes ∧ e.record check_9a8640773da2_29.first = .yes ∧
    e.record check_9a8640773da2_29.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_9a8640773da2_29 e
example : tests check_9a8640773da2_29 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
