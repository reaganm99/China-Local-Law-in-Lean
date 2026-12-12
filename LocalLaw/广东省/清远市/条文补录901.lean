import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第二十条（节选）　申报成功的，市人民政府可以予以奖励支持。
条件许可行为
-/
def check_67f62a34b363_20 : Rule := ⟨.may, some "申报成功的", some "市人民政府", "予以奖励支持"⟩
theorem rule_67f62a34b363_20 (x : Request) :
    basis check_67f62a34b363_20 x = .allowed ↔ established check_67f62a34b363_20 x :=
  basis_iff check_67f62a34b363_20 x
example : tests check_67f62a34b363_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第五十四条（节选）　常务委员会审议地方性法规案时，可以要求有关机关、组织派人到会介绍情况。
条件许可行为
-/
def check_90a8829823c6_54 : Rule := ⟨.may, some "常务委员会审议地方性法规案时", none, "要求有关机关、组织派人到会介绍情况"⟩
theorem rule_90a8829823c6_54 (x : Request) :
    basis check_90a8829823c6_54 x = .allowed ↔ established check_90a8829823c6_54 x :=
  basis_iff check_90a8829823c6_54 x
example : tests check_90a8829823c6_54 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《清远市城乡基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f93c0c63050d
原文节选
第二十九条（节选）　单位和个人可以通过网格化服务管理信息平台、网格员等提出认为有需要纳入网格化服务管理的需求。
主体许可行为
-/
def check_8b3dcc4daedd_29 : Rule := ⟨.may, none, some "单位和个人", "通过网格化服务管理信息平台、网格员等提出认为有需要纳入网格化服务管理的需求"⟩
theorem rule_8b3dcc4daedd_29 (x : Request) :
    basis check_8b3dcc4daedd_29 x = .allowed ↔ established check_8b3dcc4daedd_29 x :=
  basis_iff check_8b3dcc4daedd_29 x
example : tests check_8b3dcc4daedd_29 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《清远市城乡建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019444e259f87668
原文节选
第七条（节选）　任何单位和个人有权对造成城乡建筑垃圾污染环境的单位和个人进行举报。
主体权利行使
-/
def check_2fe13f818a82_7 : Rule := ⟨.right, none, some "任何单位和个人", "对造成城乡建筑垃圾污染环境的单位和个人进行举报"⟩
theorem rule_2fe13f818a82_7 (x : Request) :
    basis check_2fe13f818a82_7 x = .entitled ↔ established check_2fe13f818a82_7 x :=
  basis_iff check_2fe13f818a82_7 x
example : tests check_2fe13f818a82_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第二十六条（节选）　市、县（市、区）人民政府可以对生活有困难的文明行为先进人物予以适当帮扶。
主体许可行为
-/
def check_d5f9d5512713_26 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", "对生活有困难的文明行为先进人物予以适当帮扶"⟩
theorem rule_d5f9d5512713_26 (x : Request) :
    basis check_d5f9d5512713_26 x = .allowed ↔ established check_d5f9d5512713_26 x :=
  basis_iff check_d5f9d5512713_26 x
example : tests check_d5f9d5512713_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《清远市耕地利用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6e2c98f386c
原文节选
第二十二条（节选）　任何单位和个人有权对破坏、损害耕地的违法行为向县级以上人民政府自然资源、农业农村、生态环境等主管部门进行举报或者控告。
主体权利行使
-/
def check_c8a1bde6f8be_22 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏、损害耕地的违法行为向县级以上人民政府自然资源、农业农村、生态环境等主管部门进行举报或者控告"⟩
theorem rule_c8a1bde6f8be_22 (x : Request) :
    basis check_c8a1bde6f8be_22 x = .entitled ↔ established check_c8a1bde6f8be_22 x :=
  basis_iff check_c8a1bde6f8be_22 x
example : tests check_c8a1bde6f8be_22 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
