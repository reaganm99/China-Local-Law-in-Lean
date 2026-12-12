import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《咸阳市东庄水库库区周边管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e92026b8198e
原文节选
第三十条（节选）　任何单位和个人有权对破坏库区周边生态环境的行为进行检举和控告。
主体权利行使
-/
def check_02bd70752234_30 : Rule := ⟨.right, none, some "任何单位和个人", "对破坏库区周边生态环境的行为进行检举和控告"⟩
theorem rule_02bd70752234_30 (x : Request) :
    basis check_02bd70752234_30 x = .entitled ↔ established check_02bd70752234_30 x :=
  basis_iff check_02bd70752234_30 x
example : tests check_02bd70752234_30 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第十二条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院认为属于市人大常委会备案范围的规范性文件有本规定第十九条、第二十条、第二十一条规定情形的，可以向市人大常委会提出书面审查要求。
条件许可行为
-/
def check_3d27038124b3_12 : Rule := ⟨.may, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院认为属于市人大常委会备案范围的规范性文件有本规定第十九条、第二十条、第二十一条规定情形的", none, "向市人大常委会提出书面审查要求"⟩
theorem rule_3d27038124b3_12 (x : Request) :
    basis check_3d27038124b3_12 x = .allowed ↔ established check_3d27038124b3_12 x :=
  basis_iff check_3d27038124b3_12 x
example : tests check_3d27038124b3_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《咸阳市人民代表大会常务委员会规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913b42dc003a8
原文节选
第十六条（节选）　移送时，可以提出研究处理的意见和建议。
条件许可行为
-/
def check_3d27038124b3_16 : Rule := ⟨.may, some "移送时", none, "提出研究处理的意见和建议"⟩
theorem rule_3d27038124b3_16 (x : Request) :
    basis check_3d27038124b3_16 x = .allowed ↔ established check_3d27038124b3_16 x :=
  basis_iff check_3d27038124b3_16 x
example : tests check_3d27038124b3_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《咸阳市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017fa9e765120361
原文节选
第三十九条（节选）　任何单位和个人发现走失犬、无主犬、弃养犬的，可以向公安机关报告或者将其送交犬只收容所。
条件许可行为
-/
def check_8c3326efec32_39 : Rule := ⟨.may, some "任何单位和个人发现走失犬、无主犬、弃养犬的", none, "向公安机关报告或者将其送交犬只收容所"⟩
theorem rule_8c3326efec32_39 (x : Request) :
    basis check_8c3326efec32_39 x = .allowed ↔ established check_8c3326efec32_39 x :=
  basis_iff check_8c3326efec32_39 x
example : tests check_8c3326efec32_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
