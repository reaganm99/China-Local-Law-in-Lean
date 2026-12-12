import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《辽源市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e30fd7a233f
原文节选
第二十二条（节选）　新建、改建、扩建的农村污水集中处理设施，应当符合国家和省有关规定，
规定要求核对
-/
def check_b3804afb5945_22 : Rule := ⟨.provisions, "新建、改建、扩建的农村污水集中处理设施，", "符合", "国家和省有关规定", []⟩
theorem rule_b3804afb5945_22 (e : Evidence) :
    review check_b3804afb5945_22 e = .unmet ↔ gap check_b3804afb5945_22 e :=
  gap_iff check_b3804afb5945_22 e
example : tests check_b3804afb5945_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽源市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843c93eb2829dd
原文节选
第三条（节选）　城市供热应当遵循统一规划、保障安全、规范服务、节能环保的原则，
并列原则核对
-/
def check_8899824e13c3_3 : Rule := ⟨.principles, "城市供热", "遵循", "统一规划", ["保障安全", "规范服务", "节能环保"]⟩
theorem rule_8899824e13c3_3 (e : Evidence) :
    review check_8899824e13c3_3 e = .unmet ↔ gap check_8899824e13c3_3 e :=
  gap_iff check_8899824e13c3_3 e
example : tests check_8899824e13c3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《辽源市城市建筑外立面管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf6907ce1d7f
原文节选
第四条（节选）　建筑外立面管理应当符合国家规定的城市容貌标准，
标准规范核对
-/
def check_6e7b49deac7d_4 : Rule := ⟨.technical, "建筑外立面管理", "符合", "国家规定的城市容貌标准", []⟩
theorem rule_6e7b49deac7d_4 (e : Evidence) :
    review check_6e7b49deac7d_4 e = .unmet ↔ gap check_6e7b49deac7d_4 e :=
  gap_iff check_6e7b49deac7d_4 e
example : tests check_6e7b49deac7d_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽源市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
原文节选
第九条（节选）　配建和更新的室外公共体育场地设施，应当符合国家无障碍环境建设要求，
规定要求核对
-/
def check_bb748823ec89_9 : Rule := ⟨.provisions, "配建和更新的室外公共体育场地设施，", "符合", "国家无障碍环境建设要求", []⟩
theorem rule_bb748823ec89_9 (e : Evidence) :
    review check_bb748823ec89_9 e = .unmet ↔ gap check_bb748823ec89_9 e :=
  gap_iff check_bb748823ec89_9 e
example : tests check_bb748823ec89_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽源市杨木水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175fdac5b5518
原文节选
第十七条（节选）　在保护区内家庭养殖畜禽，必须符合市人民政府规定的养殖种类和数量限定标准，
标准规范核对
-/
def check_84ac870ae1df_17 : Rule := ⟨.technical, "在保护区内家庭养殖畜禽，", "符合", "市人民政府规定的养殖种类和数量限定标准", []⟩
theorem rule_84ac870ae1df_17 (e : Evidence) :
    review check_84ac870ae1df_17 e = .unmet ↔ gap check_84ac870ae1df_17 e :=
  gap_iff check_84ac870ae1df_17 e
example : tests check_84ac870ae1df_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《辽源市梅花鹿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c8dbcdd91140
原文节选
第四条（节选）　梅花鹿产业发展应当坚持三产融合、协同发展、科技支撑、规范管理的原则，
并列原则核对
-/
def check_4376fc22870e_4 : Rule := ⟨.principles, "梅花鹿产业发展", "坚持", "三产融合", ["协同发展", "科技支撑", "规范管理"]⟩
theorem rule_4376fc22870e_4 (e : Evidence) :
    review check_4376fc22870e_4 e = .unmet ↔ gap check_4376fc22870e_4 e :=
  gap_iff check_4376fc22870e_4 e
example : tests check_4376fc22870e_4 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
