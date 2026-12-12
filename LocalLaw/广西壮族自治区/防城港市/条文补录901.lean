import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第十九条（节选）　不符合招投标条件的，可以采取竞争性谈判方式进行；
条件许可行为
-/
def check_3ef4a50c3a1c_19 : Rule := ⟨.may, some "不符合招投标条件的", none, "采取竞争性谈判方式进行"⟩
theorem rule_3ef4a50c3a1c_19 (x : Request) :
    basis check_3ef4a50c3a1c_19 x = .allowed ↔ established check_3ef4a50c3a1c_19 x :=
  basis_iff check_3ef4a50c3a1c_19 x
example : tests check_3ef4a50c3a1c_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《防城港市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01680c4803790064
原文节选
第三十六条（节选）　交通运输主管部门可以按照规定聘请公共汽车客运协管人员。
主体许可行为
-/
def check_3ef4a50c3a1c_36 : Rule := ⟨.may, none, some "交通运输主管部门", "按照规定聘请公共汽车客运协管人员"⟩
theorem rule_3ef4a50c3a1c_36 (x : Request) :
    basis check_3ef4a50c3a1c_36 x = .allowed ↔ established check_3ef4a50c3a1c_36 x :=
  basis_iff check_3ef4a50c3a1c_36 x
example : tests check_3ef4a50c3a1c_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《防城港市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195b7ccd0e76286
原文节选
第二十一条（节选）　犬只收容场所管理单位可以根据规定对收容犬只进行处置。
主体许可行为
-/
def check_e51e5c80cafb_21 : Rule := ⟨.may, none, some "犬只收容场所管理单位", "根据规定对收容犬只进行处置"⟩
theorem rule_e51e5c80cafb_21 (x : Request) :
    basis check_e51e5c80cafb_21 x = .allowed ↔ established check_e51e5c80cafb_21 x :=
  basis_iff check_e51e5c80cafb_21 x
example : tests check_e51e5c80cafb_21 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《防城港市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32c241c51803
原文节选
第十七条（节选）　节假日期间，公安机关交通管理部门可以在旅游景区周边区域设置限时停车区域。
条件许可行为
-/
def check_834900aadf97_17 : Rule := ⟨.may, some "节假日期间", some "公安机关交通管理部门", "在旅游景区周边区域设置限时停车区域"⟩
theorem rule_834900aadf97_17 (x : Request) :
    basis check_834900aadf97_17 x = .allowed ↔ established check_834900aadf97_17 x :=
  basis_iff check_834900aadf97_17 x
example : tests check_834900aadf97_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《防城港市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f3d03e40107
原文节选
第三十一条（节选）　当事人不履行或者不能履行修复治理义务的，行政主管部门可以依照《中华人民共和国行政强制法》的规定实施代履行。
条件许可行为
-/
def check_dde4cba85065_31 : Rule := ⟨.may, some "当事人不履行或者不能履行修复治理义务的", some "行政主管部门", "依照《中华人民共和国行政强制法》的规定实施代履行"⟩
theorem rule_dde4cba85065_31 (x : Request) :
    basis check_dde4cba85065_31 x = .allowed ↔ established check_dde4cba85065_31 x :=
  basis_iff check_dde4cba85065_31 x
example : tests check_dde4cba85065_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《防城港市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe27cd525aa7
原文节选
第六十六条（节选）　市人民代表大会有关的专门委员会、常务委员会有关工作机构可以组织对有关法规或者法规中有关规定进行立法后评估。
主体许可行为
-/
def check_738e59bdae18_66 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会有关工作机构", "组织对有关法规或者法规中有关规定进行立法后评估"⟩
theorem rule_738e59bdae18_66 (x : Request) :
    basis check_738e59bdae18_66 x = .allowed ↔ established check_738e59bdae18_66 x :=
  basis_iff check_738e59bdae18_66 x
example : tests check_738e59bdae18_66 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
