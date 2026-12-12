import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第二十六条（节选）　如果主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_4aa6790e2e10_26 : Rule := ⟨.may, some "如果主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_4aa6790e2e10_26 (x : Request) :
    basis check_4aa6790e2e10_26 x = .allowed ↔ established check_4aa6790e2e10_26 x :=
  basis_iff check_4aa6790e2e10_26 x
example : tests check_4aa6790e2e10_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第三十三条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件许可行为
-/
def check_4aa6790e2e10_33 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_4aa6790e2e10_33 (x : Request) :
    basis check_4aa6790e2e10_33 x = .allowed ↔ established check_4aa6790e2e10_33 x :=
  basis_iff check_4aa6790e2e10_33 x
example : tests check_4aa6790e2e10_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第四十七条（节选）　市人民代表大会常务委员会在地方性法规通过前，可以就法规案有关问题与省人大法制委员会及相关专门委员会进行沟通。
条件许可行为
-/
def check_4aa6790e2e10_47 : Rule := ⟨.may, some "市人民代表大会常务委员会在地方性法规通过前", none, "就法规案有关问题与省人大法制委员会及相关专门委员会进行沟通"⟩
theorem rule_4aa6790e2e10_47 (x : Request) :
    basis check_4aa6790e2e10_47 x = .allowed ↔ established check_4aa6790e2e10_47 x :=
  basis_iff check_4aa6790e2e10_47 x
example : tests check_4aa6790e2e10_47 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第六十六条（节选）　专门委员会或者常务委员会工作机构组织起草的，可以成立由人大相关专门委员会、常委会工作机构、政府部门、专家学者等共同参加的起草小组。
条件许可行为
-/
def check_4aa6790e2e10_66 : Rule := ⟨.may, some "专门委员会或者常务委员会工作机构组织起草的", none, "成立由人大相关专门委员会、常委会工作机构、政府部门、专家学者等共同参加的起草小组"⟩
theorem rule_4aa6790e2e10_66 (x : Request) :
    basis check_4aa6790e2e10_66 x = .allowed ↔ established check_4aa6790e2e10_66 x :=
  basis_iff check_4aa6790e2e10_66 x
example : tests check_4aa6790e2e10_66 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第七十二条（节选）　地方性法规实施一段时间后，市人民代表大会有关的专门委员会或者常务委员会有关工作机构、办事机构可以组织对地方性法规或者地方性法规中有关规定进行立法后评估。
条件许可行为
-/
def check_4aa6790e2e10_72 : Rule := ⟨.may, some "地方性法规实施一段时间后", some "市人民代表大会有关的专门委员会或者常务委员会有关工作机构、办事机构", "组织对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_4aa6790e2e10_72 (x : Request) :
    basis check_4aa6790e2e10_72 x = .allowed ↔ established check_4aa6790e2e10_72 x :=
  basis_iff check_4aa6790e2e10_72 x
example : tests check_4aa6790e2e10_72 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2ee08b297b5e
原文节选
第二十七条（节选）　市、县（市）区人民政府可以通过减免租金、资金补助等政策引导社会资本和个人参与保护对象的保护和利用。
主体许可行为
-/
def check_645ab9e87136_27 : Rule := ⟨.may, none, some "市、县（市）区人民政府", "通过减免租金、资金补助等政策引导社会资本和个人参与保护对象的保护和利用"⟩
theorem rule_645ab9e87136_27 (x : Request) :
    basis check_645ab9e87136_27 x = .allowed ↔ established check_645ab9e87136_27 x :=
  basis_iff check_645ab9e87136_27 x
example : tests check_645ab9e87136_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《辽阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b48490083
原文节选
第二十条（节选）　意见或者建议被采纳的，可以给予表扬、奖励。
条件许可行为
-/
def check_94b247d91894_20 : Rule := ⟨.may, some "意见或者建议被采纳的", none, "给予表扬、奖励"⟩
theorem rule_94b247d91894_20 (x : Request) :
    basis check_94b247d91894_20 x = .allowed ↔ established check_94b247d91894_20 x :=
  basis_iff check_94b247d91894_20 x
example : tests check_94b247d91894_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
