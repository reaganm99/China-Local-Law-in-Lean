import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第二十二条（节选）　有关的专门委员会或者常务委员会工作机构组织起草的，可以成立由专门委员会、常务委员会工作机构、市政府部门、专家学者等共同参加的起草小组。
条件许可行为
-/
def check_7ec78885903d_22 : Rule := ⟨.may, some "有关的专门委员会或者常务委员会工作机构组织起草的", none, "成立由专门委员会、常务委员会工作机构、市政府部门、专家学者等共同参加的起草小组"⟩
theorem rule_7ec78885903d_22 (x : Request) :
    basis check_7ec78885903d_22 x = .allowed ↔ established check_7ec78885903d_22 x :=
  basis_iff check_7ec78885903d_22 x
example : tests check_7ec78885903d_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第三十五条（节选）　如果主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_7ec78885903d_35 : Rule := ⟨.may, some "如果主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_7ec78885903d_35 (x : Request) :
    basis check_7ec78885903d_35 x = .allowed ↔ established check_7ec78885903d_35 x :=
  basis_iff check_7ec78885903d_35 x
example : tests check_7ec78885903d_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第四十三条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件许可行为
-/
def check_7ec78885903d_43 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_7ec78885903d_43 (x : Request) :
    basis check_7ec78885903d_43 x = .allowed ↔ established check_7ec78885903d_43 x :=
  basis_iff check_7ec78885903d_43 x
example : tests check_7ec78885903d_43 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铁岭市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192662b6b801f9a
原文节选
第六十四条（节选）　地方性法规实施一段时间后，市人民代表大会有关的专门委员会或者常务委员会有关的工作机构、办事机构可以组织对地方性法规或者地方性法规中有关规定进行立法后评估。
条件许可行为
-/
def check_7ec78885903d_64 : Rule := ⟨.may, some "地方性法规实施一段时间后", some "市人民代表大会有关的专门委员会或者常务委员会有关的工作机构、办事机构", "组织对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_7ec78885903d_64 (x : Request) :
    basis check_7ec78885903d_64 x = .allowed ↔ established check_7ec78885903d_64 x :=
  basis_iff check_7ec78885903d_64 x
example : tests check_7ec78885903d_64 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《铁岭市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a7598d390c35
原文节选
第二十四条（节选）　业主可以依法书面委托物业使用人行使业主权利、履行业主义务。
主体许可行为
-/
def check_834934156f6d_24 : Rule := ⟨.may, none, some "业主", "依法书面委托物业使用人行使业主权利、履行业主义务"⟩
theorem rule_834934156f6d_24 (x : Request) :
    basis check_834934156f6d_24 x = .allowed ↔ established check_834934156f6d_24 x :=
  basis_iff check_834934156f6d_24 x
example : tests check_834934156f6d_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
