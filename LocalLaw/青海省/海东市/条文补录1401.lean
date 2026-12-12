import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第十一条（节选）　管廊工程设计应当符合安全运行相关标准和技术规范，
标准规范核对
-/
def check_b49acdd4bc7e_11 : Rule := ⟨.technical, "管廊工程设计", "符合", "安全运行相关标准和技术规范", []⟩
theorem rule_b49acdd4bc7e_11 (e : Evidence) :
    review check_b49acdd4bc7e_11 e = .unmet ↔ gap check_b49acdd4bc7e_11 e :=
  gap_iff check_b49acdd4bc7e_11 e
example : tests check_b49acdd4bc7e_11 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海东市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864d83b4040738
原文节选
第十七条（节选）　管廊工程勘察、设计、施工、验收等相关档案资料的使用管理，应当遵守国家有关保密和档案法律规定。
规定要求核对
-/
def check_b49acdd4bc7e_17 : Rule := ⟨.provisions, "管廊工程勘察、设计、施工、验收等相关档案资料的使用管理，", "遵守", "国家有关保密和档案法律规定", []⟩
theorem rule_b49acdd4bc7e_17 (e : Evidence) :
    review check_b49acdd4bc7e_17 e = .unmet ↔ gap check_b49acdd4bc7e_17 e :=
  gap_iff check_b49acdd4bc7e_17 e
example : tests check_b49acdd4bc7e_17 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第十九条（节选）　设置门店招牌应当符合城市容貌标准和有关安全技术规范。
标准规范核对
-/
def check_acc75c4018f7_19 : Rule := ⟨.technical, "设置门店招牌", "符合", "城市容貌标准和有关安全技术规范", []⟩
theorem rule_acc75c4018f7_19 (e : Evidence) :
    review check_acc75c4018f7_19 e = .unmet ↔ gap check_acc75c4018f7_19 e :=
  gap_iff check_acc75c4018f7_19 e
example : tests check_acc75c4018f7_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第十九条（节选）　城区内办理丧事，搭建灵棚、祭奠、送葬等活动，应当遵守市容和环境卫生管理的相关规定。
规定要求核对
-/
def check_80f7b6d93112_19 : Rule := ⟨.provisions, "城区内办理丧事，搭建灵棚、祭奠、送葬等活动，", "遵守", "市容和环境卫生管理的相关规定", []⟩
theorem rule_80f7b6d93112_19 (e : Evidence) :
    review check_80f7b6d93112_19 e = .unmet ↔ gap check_80f7b6d93112_19 e :=
  gap_iff check_80f7b6d93112_19 e
example : tests check_80f7b6d93112_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第二十条（节选）　坟地的建造及立碑、立柱等行为，应当符合县（区）政府主管部门的规定。
规定要求核对
-/
def check_80f7b6d93112_20 : Rule := ⟨.provisions, "坟地的建造及立碑、立柱等行为，", "符合", "县（区）政府主管部门的规定", []⟩
theorem rule_80f7b6d93112_20 (e : Evidence) :
    review check_80f7b6d93112_20 e = .unmet ↔ gap check_80f7b6d93112_20 e :=
  gap_iff check_80f7b6d93112_20 e
example : tests check_80f7b6d93112_20 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第十条（节选）　绿色宜居城市建设规划应当符合国民经济和社会发展规划，
规划方案核对
-/
def check_bb8826a2bb84_10 : Rule := ⟨.planning, "绿色宜居城市建设规划", "符合", "国民经济和社会发展规划", []⟩
theorem rule_bb8826a2bb84_10 (e : Evidence) :
    review check_bb8826a2bb84_10 e = .unmet ↔ gap check_bb8826a2bb84_10 e :=
  gap_iff check_bb8826a2bb84_10 e
example : tests check_bb8826a2bb84_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第九条（节选）　村庄建设规划应当符合所在地国土空间总体规划，
规划方案核对
-/
def check_8935f8495fab_9 : Rule := ⟨.planning, "村庄建设规划", "符合", "所在地国土空间总体规划", []⟩
theorem rule_8935f8495fab_9 (e : Evidence) :
    review check_8935f8495fab_9 e = .unmet ↔ gap check_8935f8495fab_9 e :=
  gap_iff check_8935f8495fab_9 e
example : tests check_8935f8495fab_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第十条（节选）　村庄设计和建设应当符合美丽乡村建设规划，
规划方案核对
-/
def check_8935f8495fab_10 : Rule := ⟨.planning, "村庄设计和建设", "符合", "美丽乡村建设规划", []⟩
theorem rule_8935f8495fab_10 (e : Evidence) :
    review check_8935f8495fab_10 e = .unmet ↔ gap check_8935f8495fab_10 e :=
  gap_iff check_8935f8495fab_10 e
example : tests check_8935f8495fab_10 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第十三条（节选）　村庄电网建设、电压等级应当符合国家相关标准，
标准规范核对
-/
def check_8935f8495fab_13 : Rule := ⟨.technical, "村庄电网建设、电压等级", "符合", "国家相关标准", []⟩
theorem rule_8935f8495fab_13 (e : Evidence) :
    review check_8935f8495fab_13 e = .unmet ↔ gap check_8935f8495fab_13 e :=
  gap_iff check_8935f8495fab_13 e
example : tests check_8935f8495fab_13 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第十六条（节选）　乡村幼儿园和学校建设应当符合国家卫生、安全标准。
标准规范核对
-/
def check_8935f8495fab_16 : Rule := ⟨.technical, "乡村幼儿园和学校建设", "符合", "国家卫生、安全标准", []⟩
theorem rule_8935f8495fab_16 (e : Evidence) :
    review check_8935f8495fab_16 e = .unmet ↔ gap check_8935f8495fab_16 e :=
  gap_iff check_8935f8495fab_16 e
example : tests check_8935f8495fab_16 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第十九条（节选）　村庄建设应当符合消防安全要求，
规定要求核对
-/
def check_8935f8495fab_19 : Rule := ⟨.provisions, "村庄建设", "符合", "消防安全要求", []⟩
theorem rule_8935f8495fab_19 (e : Evidence) :
    review check_8935f8495fab_19 e = .unmet ↔ gap check_8935f8495fab_19 e :=
  gap_iff check_8935f8495fab_19 e
example : tests check_8935f8495fab_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《海东市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176881f017905f9
原文节选
第二十二条（节选）　村民新建、改建、扩建住房应当符合法律法规规定和美丽乡村建设规划。
规划方案核对
-/
def check_8935f8495fab_22 : Rule := ⟨.planning, "村民新建、改建、扩建住房", "符合", "法律法规规定和美丽乡村建设规划", []⟩
theorem rule_8935f8495fab_22 (e : Evidence) :
    review check_8935f8495fab_22 e = .unmet ↔ gap check_8935f8495fab_22 e :=
  gap_iff check_8935f8495fab_22 e
example : tests check_8935f8495fab_22 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
