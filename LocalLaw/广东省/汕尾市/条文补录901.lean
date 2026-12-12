import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《汕尾市企业信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1b6454427a6
原文节选
第二十三条（节选）　发展改革主管部门可以会同有关部门制定、更新守信激励措施清单。
主体许可行为
-/
def check_80f3ed62bca2_23 : Rule := ⟨.may, none, some "发展改革主管部门", "会同有关部门制定、更新守信激励措施清单"⟩
theorem rule_80f3ed62bca2_23 (x : Request) :
    basis check_80f3ed62bca2_23 x = .allowed ↔ established check_80f3ed62bca2_23 x :=
  basis_iff check_80f3ed62bca2_23 x
example : tests check_80f3ed62bca2_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕尾市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019429c7bd7c1953
原文节选
第三十三条（节选）　市、县级人民政府及其有关部门可以采取发布一般性的指导意见或者提出具体指导建议、制定相关合同示范文本、对有违法行为的市场主体进行规劝、约谈等方式指导、提示市场主体依法合规经营。
主体许可行为
-/
def check_485ca466dd1f_33 : Rule := ⟨.may, none, some "市、县级人民政府及其有关部门", "采取发布一般性的指导意见或者提出具体指导建议、制定相关合同示范文本、对有违法行为的市场主体进行规劝、约谈等方式指导、提示市场主体依法合规经营"⟩
theorem rule_485ca466dd1f_33 (x : Request) :
    basis check_485ca466dd1f_33 x = .allowed ↔ established check_485ca466dd1f_33 x :=
  basis_iff check_485ca466dd1f_33 x
example : tests check_485ca466dd1f_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第三十七条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件许可行为
-/
def check_689b32c685c6_37 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_689b32c685c6_37 (x : Request) :
    basis check_689b32c685c6_37 x = .allowed ↔ established check_689b32c685c6_37 x :=
  basis_iff check_689b32c685c6_37 x
example : tests check_689b32c685c6_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕尾市城乡电力线通信线广播电视线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd22526855b75
原文节选
第三十四条（节选）　任何单位和个人有权对损毁、破坏三线等违法行为进行制止和投诉举报。
主体权利行使
-/
def check_7ff37d4643af_34 : Rule := ⟨.right, none, some "任何单位和个人", "对损毁、破坏三线等违法行为进行制止和投诉举报"⟩
theorem rule_7ff37d4643af_34 (x : Request) :
    basis check_7ff37d4643af_34 x = .entitled ↔ established check_7ff37d4643af_34 x :=
  basis_iff check_7ff37d4643af_34 x
example : tests check_7ff37d4643af_34 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕尾市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed372498f72c7
原文节选
第十九条（节选）　当事人可以依法自主选择和解、调解、行政裁决、行政复议、仲裁、诉讼等途径化解矛盾纠纷。
主体许可行为
-/
def check_9cb46f0e8a75_19 : Rule := ⟨.may, none, some "当事人", "依法自主选择和解、调解、行政裁决、行政复议、仲裁、诉讼等途径化解矛盾纠纷"⟩
theorem rule_9cb46f0e8a75_19 (x : Request) :
    basis check_9cb46f0e8a75_19 x = .allowed ↔ established check_9cb46f0e8a75_19 x :=
  basis_iff check_9cb46f0e8a75_19 x
example : tests check_9cb46f0e8a75_19 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第二十三条（节选）　保护责任人不具备修缮能力的，可以向市、县级人民政府申请修缮帮助。
条件许可行为
-/
def check_af3e5da15d36_23 : Rule := ⟨.may, some "保护责任人不具备修缮能力的", none, "向市、县级人民政府申请修缮帮助"⟩
theorem rule_af3e5da15d36_23 (x : Request) :
    basis check_af3e5da15d36_23 x = .allowed ↔ established check_af3e5da15d36_23 x :=
  basis_iff check_af3e5da15d36_23 x
example : tests check_af3e5da15d36_23 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
