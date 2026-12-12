import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《长治市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345ec43cb17fe
原文节选
第十八条（节选）　养犬应当遵守有关法律法规，
规定要求核对
-/
def check_9dc1ad2a1490_18 : Rule := ⟨.provisions, "养犬", "遵守", "有关法律法规", []⟩
theorem rule_9dc1ad2a1490_18 (e : Evidence) :
    review check_9dc1ad2a1490_18 e = .unmet ↔ gap check_9dc1ad2a1490_18 e :=
  gap_iff check_9dc1ad2a1490_18 e
example : tests check_9dc1ad2a1490_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第四条（节选）　农村宅基地审批和自建房规划审批应当符合村庄规划，
规划方案核对
-/
def check_c6a002628e8d_4 : Rule := ⟨.planning, "农村宅基地审批和自建房规划审批", "符合", "村庄规划", []⟩
theorem rule_c6a002628e8d_4 (e : Evidence) :
    review check_c6a002628e8d_4 e = .unmet ↔ gap check_c6a002628e8d_4 e :=
  gap_iff check_c6a002628e8d_4 e
example : tests check_c6a002628e8d_4 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长治市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc770cb650751
原文节选
第十一条（节选）　农村自建房屋宅基地的申请审批应当符合国家、省制定的农村宅基地审批管理规定。
规定要求核对
-/
def check_c6a002628e8d_11 : Rule := ⟨.provisions, "农村自建房屋宅基地的申请审批", "符合", "国家、省制定的农村宅基地审批管理规定", []⟩
theorem rule_c6a002628e8d_11 (e : Evidence) :
    review check_c6a002628e8d_11 e = .unmet ↔ gap check_c6a002628e8d_11 e :=
  gap_iff check_c6a002628e8d_11 e
example : tests check_c6a002628e8d_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文节选
第三条（节选）　国家湿地公园的保护应当遵循保护优先、严格管理、系统治理、科学修复、合理利用的原则。
并列原则核对
-/
def check_812771473c87_3 : Rule := ⟨.principles, "国家湿地公园的保护", "遵循", "保护优先", ["严格管理", "系统治理", "科学修复", "合理利用"]⟩
theorem rule_812771473c87_3 (e : Evidence) :
    review check_812771473c87_3 e = .unmet ↔ gap check_812771473c87_3 e :=
  gap_iff check_812771473c87_3 e
example : tests check_812771473c87_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长治市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea018147a21f142c5f
原文节选
第十八条（节选）　利用湿地资源应当符合国家湿地公园总体规划，
规划方案核对
-/
def check_812771473c87_18 : Rule := ⟨.planning, "利用湿地资源", "符合", "国家湿地公园总体规划", []⟩
theorem rule_812771473c87_18 (e : Evidence) :
    review check_812771473c87_18 e = .unmet ↔ gap check_812771473c87_18 e :=
  gap_iff check_812771473c87_18 e
example : tests check_812771473c87_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第三条（节选）　城市照明应当遵循服务民生、统筹规划、经济适用、节能环保的原则，
并列原则核对
-/
def check_d4a65dce4aa6_3 : Rule := ⟨.principles, "城市照明", "遵循", "服务民生", ["统筹规划", "经济适用", "节能环保"]⟩
theorem rule_d4a65dce4aa6_3 (e : Evidence) :
    review check_d4a65dce4aa6_3 e = .unmet ↔ gap check_d4a65dce4aa6_3 e :=
  gap_iff check_d4a65dce4aa6_3 e
example : tests check_d4a65dce4aa6_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第十条（节选）　公民、法人和其他组织应当遵守宪法和法律、法规以及公序良俗和文明行为规范，
规定要求核对
-/
def check_44829883b391_10 : Rule := ⟨.provisions, "公民、法人和其他组织", "遵守", "宪法和法律、法规以及公序良俗和文明行为规范", []⟩
theorem rule_44829883b391_10 (e : Evidence) :
    review check_44829883b391_10 e = .unmet ↔ gap check_44829883b391_10 e :=
  gap_iff check_44829883b391_10 e
example : tests check_44829883b391_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第十一条（节选）　在本市生产和销售的电动车应当符合有关国家标准。
标准规范核对
-/
def check_f3ddab4cf500_11 : Rule := ⟨.technical, "在本市生产和销售的电动车", "符合", "有关国家标准", []⟩
theorem rule_f3ddab4cf500_11 (e : Evidence) :
    review check_f3ddab4cf500_11 e = .unmet ↔ gap check_f3ddab4cf500_11 e :=
  gap_iff check_f3ddab4cf500_11 e
example : tests check_f3ddab4cf500_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第十三条（节选）　新建、改建、扩建的居民建筑、公共建筑、公共场所、交通运输设施等安装电梯的，应当符合无障碍设施工程建设标准，
标准规范核对
-/
def check_c8d1b7493e21_13 : Rule := ⟨.technical, "新建、改建、扩建的居民建筑、公共建筑、公共场所、交通运输设施等安装电梯的，", "符合", "无障碍设施工程建设标准", []⟩
theorem rule_c8d1b7493e21_13 (e : Evidence) :
    review check_c8d1b7493e21_13 e = .unmet ↔ gap check_c8d1b7493e21_13 e :=
  gap_iff check_c8d1b7493e21_13 e
example : tests check_c8d1b7493e21_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第十四条（节选）　老旧电梯更新改造和既有住宅加装电梯应当符合建筑结构安全和消防安全等规定和技术要求。
标准规范核对
-/
def check_c8d1b7493e21_14 : Rule := ⟨.technical, "老旧电梯更新改造和既有住宅加装电梯", "符合", "建筑结构安全和消防安全等规定和技术要求", []⟩
theorem rule_c8d1b7493e21_14 (e : Evidence) :
    review check_c8d1b7493e21_14 e = .unmet ↔ gap check_c8d1b7493e21_14 e :=
  gap_iff check_c8d1b7493e21_14 e
example : tests check_c8d1b7493e21_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
