import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《绥化市保护松花江新发饮用水水源规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2
原文节选
第八条（节选）　松花江新发饮用水水源一级保护区、二级保护区内的水质，应当符合国家、省规定水质标准的相应要求。
规定要求核对
-/
def check_bd0653492104_8 : Rule := ⟨.provisions, "松花江新发饮用水水源一级保护区、二级保护区内的水质，", "符合", "国家、省规定水质标准的相应要求", []⟩
theorem rule_bd0653492104_8 (e : Evidence) :
    review check_bd0653492104_8 e = .unmet ↔ gap check_bd0653492104_8 e :=
  gap_iff check_bd0653492104_8 e
example : tests check_bd0653492104_8 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当遵循覆盖成本、合理收益、节约用水、公平负担的原则，
并列原则核对
-/
def check_d8e0969f6ada_26 : Rule := ⟨.principles, "市、县（市、区）人民政府", "遵循", "覆盖成本", ["合理收益", "节约用水", "公平负担"]⟩
theorem rule_d8e0969f6ada_26 (e : Evidence) :
    review check_d8e0969f6ada_26 e = .unmet ↔ gap check_d8e0969f6ada_26 e :=
  gap_iff check_d8e0969f6ada_26 e
example : tests check_d8e0969f6ada_26 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第二十八条（节选）　二次供水设施的设计和施工，应当符合有关建设标准和工程技术规范，
标准规范核对
-/
def check_d8e0969f6ada_28 : Rule := ⟨.technical, "二次供水设施的设计和施工，", "符合", "有关建设标准和工程技术规范", []⟩
theorem rule_d8e0969f6ada_28 (e : Evidence) :
    review check_d8e0969f6ada_28 e = .unmet ↔ gap check_d8e0969f6ada_28 e :=
  gap_iff check_d8e0969f6ada_28 e
example : tests check_d8e0969f6ada_28 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第九条（节选）　城市公园设置水、电、热、燃气、通信等管线和其他市政设施，应当符合城市公园景观和相关安全规范要求，
规定要求核对
-/
def check_e1337683b5ad_9 : Rule := ⟨.provisions, "城市公园设置水、电、热、燃气、通信等管线和其他市政设施，", "符合", "城市公园景观和相关安全规范要求", []⟩
theorem rule_e1337683b5ad_9 (e : Evidence) :
    review check_e1337683b5ad_9 e = .unmet ↔ gap check_e1337683b5ad_9 e :=
  gap_iff check_e1337683b5ad_9 e
example : tests check_e1337683b5ad_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第二十九条（节选）　公共厕所设施及卫生条件应当符合国家标准，
标准规范核对
-/
def check_210b5451dcb0_29 : Rule := ⟨.technical, "公共厕所设施及卫生条件", "符合", "国家标准", []⟩
theorem rule_210b5451dcb0_29 (e : Evidence) :
    review check_210b5451dcb0_29 e = .unmet ↔ gap check_210b5451dcb0_29 e :=
  gap_iff check_210b5451dcb0_29 e
example : tests check_210b5451dcb0_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
