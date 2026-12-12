import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第四条（节选）　停车场的规划、建设、管理和使用，应当遵循政府主导、统筹规划、配套建设、有效管理、方便群众和谁投资谁受益的原则，
并列原则核对
-/
def check_e272a4ac54cd_4 : Rule := ⟨.principles, "停车场的规划、建设、管理和使用，", "遵循", "政府主导", ["统筹规划", "配套建设", "有效管理", "方便群众和谁投资谁受益"]⟩
theorem rule_e272a4ac54cd_4 (e : Evidence) :
    review check_e272a4ac54cd_4 e = .unmet ↔ gap check_e272a4ac54cd_4 e :=
  gap_iff check_e272a4ac54cd_4 e
example : tests check_e272a4ac54cd_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第十条（节选）　专职消防队和微型消防站的建设应当符合国家、行业和地方标准，
标准规范核对
-/
def check_db3a414dc42e_10 : Rule := ⟨.technical, "专职消防队和微型消防站的建设", "符合", "国家、行业和地方标准", []⟩
theorem rule_db3a414dc42e_10 (e : Evidence) :
    review check_db3a414dc42e_10 e = .unmet ↔ gap check_db3a414dc42e_10 e :=
  gap_iff check_db3a414dc42e_10 e
example : tests check_db3a414dc42e_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《来宾市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3c04f85c55
原文节选
第十四条（节选）　消防车通道的规划设计应当符合国家工程建设消防技术标准要求。
规定要求核对
-/
def check_db3a414dc42e_14 : Rule := ⟨.provisions, "消防车通道的规划设计", "符合", "国家工程建设消防技术标准要求", []⟩
theorem rule_db3a414dc42e_14 (e : Evidence) :
    review check_db3a414dc42e_14 e = .unmet ↔ gap check_db3a414dc42e_14 e :=
  gap_iff check_db3a414dc42e_14 e
example : tests check_db3a414dc42e_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文节选
第二十五条（节选）　临时销售少量自产农产品、农副产品的农民应当遵守农贸市场管理制度，
规定要求核对
-/
def check_114f15131365_25 : Rule := ⟨.provisions, "临时销售少量自产农产品、农副产品的农民", "遵守", "农贸市场管理制度", []⟩
theorem rule_114f15131365_25 (e : Evidence) :
    review check_114f15131365_25 e = .unmet ↔ gap check_114f15131365_25 e :=
  gap_iff check_114f15131365_25 e
example : tests check_114f15131365_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第二十九条（节选）　在北之江流域进行的工业生产，应当符合国家产业政策、流域相关规划和流域水功能区划的要求。
规定要求核对
-/
def check_657404751534_29 : Rule := ⟨.provisions, "在北之江流域进行的工业生产，", "符合", "国家产业政策、流域相关规划和流域水功能区划的要求", []⟩
theorem rule_657404751534_29 (e : Evidence) :
    review check_657404751534_29 e = .unmet ↔ gap check_657404751534_29 e :=
  gap_iff check_657404751534_29 e
example : tests check_657404751534_29 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文节选
第四条（节选）　城市二次供水应当遵循统筹规划、科学管理、安全卫生、节能环保的原则。
并列原则核对
-/
def check_e378c312b932_4 : Rule := ⟨.principles, "城市二次供水", "遵循", "统筹规划", ["科学管理", "安全卫生", "节能环保"]⟩
theorem rule_e378c312b932_4 (e : Evidence) :
    review check_e378c312b932_4 e = .unmet ↔ gap check_e378c312b932_4 e :=
  gap_iff check_e378c312b932_4 e
example : tests check_e378c312b932_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
