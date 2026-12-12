import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第十四条（节选）　本市国家机关、组织和个人可以提出立法项目的建议。
主体许可行为
-/
def check_d7aad9c26b2b_14 : Rule := ⟨.may, none, some "本市国家机关、组织和个人", "提出立法项目的建议"⟩
theorem rule_d7aad9c26b2b_14 (x : Request) :
    basis check_d7aad9c26b2b_14 x = .allowed ↔ established check_d7aad9c26b2b_14 x :=
  basis_iff check_d7aad9c26b2b_14 x
example : tests check_d7aad9c26b2b_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第二十二条（节选）　有关的专门委员会或者常务委员会工作机构组织起草的，可以成立由专门委员会、常务委员会工作机构、市人民政府有关部门、专家学者等共同参加的起草小组。
条件许可行为
-/
def check_d7aad9c26b2b_22 : Rule := ⟨.may, some "有关的专门委员会或者常务委员会工作机构组织起草的", none, "成立由专门委员会、常务委员会工作机构、市人民政府有关部门、专家学者等共同参加的起草小组"⟩
theorem rule_d7aad9c26b2b_22 (x : Request) :
    basis check_d7aad9c26b2b_22 x = .allowed ↔ established check_d7aad9c26b2b_22 x :=
  basis_iff check_d7aad9c26b2b_22 x
example : tests check_d7aad9c26b2b_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第三十六条（节选）　如果主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_d7aad9c26b2b_36 : Rule := ⟨.may, some "如果主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_d7aad9c26b2b_36 (x : Request) :
    basis check_d7aad9c26b2b_36 x = .allowed ↔ established check_d7aad9c26b2b_36 x :=
  basis_iff check_d7aad9c26b2b_36 x
example : tests check_d7aad9c26b2b_36 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第四十五条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决。
条件许可行为
-/
def check_d7aad9c26b2b_45 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_d7aad9c26b2b_45 (x : Request) :
    basis check_d7aad9c26b2b_45 x = .allowed ↔ established check_d7aad9c26b2b_45 x :=
  basis_iff check_d7aad9c26b2b_45 x
example : tests check_d7aad9c26b2b_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第六十九条（节选）　地方性法规实施后，市人民代表大会有关专门委员会或者常务委员会有关工作机构、办事机构可以适时组织对地方性法规或者地方性法规中有关规定进行立法后评估。
条件许可行为
-/
def check_d7aad9c26b2b_69 : Rule := ⟨.may, some "地方性法规实施后", some "市人民代表大会有关专门委员会或者常务委员会有关工作机构、办事机构", "适时组织对地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_d7aad9c26b2b_69 (x : Request) :
    basis check_d7aad9c26b2b_69 x = .allowed ↔ established check_d7aad9c26b2b_69 x :=
  basis_iff check_d7aad9c26b2b_69 x
example : tests check_d7aad9c26b2b_69 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阜新市草原保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984c1457141f
原文节选
第十二条（节选）　草原植被覆盖度在80%以上、平均植被高度在50厘米以上的，可以适度割草。
条件许可行为
-/
def check_bdeef2c0502c_12 : Rule := ⟨.may, some "草原植被覆盖度在80%以上、平均植被高度在50厘米以上的", none, "适度割草"⟩
theorem rule_bdeef2c0502c_12 (x : Request) :
    basis check_bdeef2c0502c_12 x = .allowed ↔ established check_bdeef2c0502c_12 x :=
  basis_iff check_bdeef2c0502c_12 x
example : tests check_bdeef2c0502c_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《阜新市防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172984819d913c0
原文节选
第二十六条（节选）　县林业和草原行政主管部门可以依法委托相关的事业组织实施防沙治沙行政处罚。
主体许可行为
-/
def check_b8d03d69c54a_26 : Rule := ⟨.may, none, some "县林业和草原行政主管部门", "依法委托相关的事业组织实施防沙治沙行政处罚"⟩
theorem rule_b8d03d69c54a_26 (x : Request) :
    basis check_b8d03d69c54a_26 x = .allowed ↔ established check_b8d03d69c54a_26 x :=
  basis_iff check_b8d03d69c54a_26 x
example : tests check_b8d03d69c54a_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
