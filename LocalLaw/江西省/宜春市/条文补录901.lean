import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第三十六条（节选）　市、县（市、区）城市管理主管部门可以公开聘请社会监督员或者具备相关资质的第三方调查机构参与对生活垃圾分类管理的监督检查。
主体许可行为
-/
def check_7f6cc3eec192_36 : Rule := ⟨.may, none, some "市、县（市、区）城市管理主管部门", "公开聘请社会监督员或者具备相关资质的第三方调查机构参与对生活垃圾分类管理的监督检查"⟩
theorem rule_7f6cc3eec192_36 (x : Request) :
    basis check_7f6cc3eec192_36 x = .allowed ↔ established check_7f6cc3eec192_36 x :=
  basis_iff check_7f6cc3eec192_36 x
example : tests check_7f6cc3eec192_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第五十三条（节选）　市人民代表大会专门委员会、常务委员会工作机构可以组织对有关法规或者法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_c51bdda93d44_53 : Rule := ⟨.may, none, some "市人民代表大会专门委员会、常务委员会工作机构", "组织对有关法规或者法规中的有关规定进行立法后评估"⟩
theorem rule_c51bdda93d44_53 (x : Request) :
    basis check_c51bdda93d44_53 x = .allowed ↔ established check_c51bdda93d44_53 x :=
  basis_iff check_c51bdda93d44_53 x
example : tests check_c51bdda93d44_53 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第十九条（节选）　任何单位和个人有权投诉、举报破坏宜春明月山景区景观、资源、环境和公共设施的行为。
主体权利行使
-/
def check_18a097ee3813_19 : Rule := ⟨.right, none, some "任何单位和个人", "投诉、举报破坏宜春明月山景区景观、资源、环境和公共设施的行为"⟩
theorem rule_18a097ee3813_19 (x : Request) :
    basis check_18a097ee3813_19 x = .entitled ↔ established check_18a097ee3813_19 x :=
  basis_iff check_18a097ee3813_19 x
example : tests check_18a097ee3813_19 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《江西武功山风景名胜区——宜春明月山景区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44fc017d4fd3c9a7076c
原文节选
第三十三条（节选）　市人民政府有关部门可以在其法定权限内授权或者书面委托宜春明月山管委会实施行政处罚。
主体许可行为
-/
def check_18a097ee3813_33 : Rule := ⟨.may, none, some "市人民政府有关部门", "在其法定权限内授权或者书面委托宜春明月山管委会实施行政处罚"⟩
theorem rule_18a097ee3813_33 (x : Request) :
    basis check_18a097ee3813_33 x = .allowed ↔ established check_18a097ee3813_33 x :=
  basis_iff check_18a097ee3813_33 x
example : tests check_18a097ee3813_33 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
