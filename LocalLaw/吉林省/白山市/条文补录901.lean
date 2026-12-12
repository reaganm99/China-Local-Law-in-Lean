import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第四十一条（节选）　有关的专门委员会、常务委员会工作机构可以组织对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_443cceb2e3e1_41 : Rule := ⟨.may, none, some "有关的专门委员会、常务委员会工作机构", "组织对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_443cceb2e3e1_41 (x : Request) :
    basis check_443cceb2e3e1_41 x = .allowed ↔ established check_443cceb2e3e1_41 x :=
  basis_iff check_443cceb2e3e1_41 x
example : tests check_443cceb2e3e1_41 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第九条（节选）　公民、法人和其他组织发现任何单位和个人有污染环境和破坏生态行为的，有权向生态环境主管部门或者其他负有环境保护监督管理职责的部门举报。
条件权利行使
-/
def check_d69535dbb2d1_9 : Rule := ⟨.right, some "公民、法人和其他组织发现任何单位和个人有污染环境和破坏生态行为的", none, "向生态环境主管部门或者其他负有环境保护监督管理职责的部门举报"⟩
theorem rule_d69535dbb2d1_9 (x : Request) :
    basis check_d69535dbb2d1_9 x = .entitled ↔ established check_d69535dbb2d1_9 x :=
  basis_iff check_d69535dbb2d1_9 x
example : tests check_d69535dbb2d1_9 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第三十八条（节选）　公民、法人和其他组织有权对危害和破坏生态文明建设的行为依法投诉举报。
主体权利行使
-/
def check_5aec7c0eed10_38 : Rule := ⟨.right, none, some "公民、法人和其他组织", "对危害和破坏生态文明建设的行为依法投诉举报"⟩
theorem rule_5aec7c0eed10_38 (x : Request) :
    basis check_5aec7c0eed10_38 x = .entitled ↔ established check_5aec7c0eed10_38 x :=
  basis_iff check_5aec7c0eed10_38 x
example : tests check_5aec7c0eed10_38 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《白山市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e7ac344017e7b7478740816
原文节选
第十条（节选）　环境卫生主管部门可以向餐厨垃圾处理单位派驻监督员。
主体许可行为
-/
def check_807655db570e_10 : Rule := ⟨.may, none, some "环境卫生主管部门", "向餐厨垃圾处理单位派驻监督员"⟩
theorem rule_807655db570e_10 (x : Request) :
    basis check_807655db570e_10 x = .allowed ↔ established check_807655db570e_10 x :=
  basis_iff check_807655db570e_10 x
example : tests check_807655db570e_10 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
