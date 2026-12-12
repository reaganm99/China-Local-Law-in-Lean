import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第二十七条（节选）　如果常务委员会主任会议认为法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_c3732a083d8c_27 : Rule := ⟨.may, some "如果常务委员会主任会议认为法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_c3732a083d8c_27 (x : Request) :
    basis check_c3732a083d8c_27 x = .allowed ↔ established check_c3732a083d8c_27 x :=
  basis_iff check_c3732a083d8c_27 x
example : tests check_c3732a083d8c_27 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第四十八条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构可以组织对地方性法规进行立法后评估。
主体许可行为
-/
def check_c3732a083d8c_48 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、常务委员会有关工作机构", "组织对地方性法规进行立法后评估"⟩
theorem rule_c3732a083d8c_48 (x : Request) :
    basis check_c3732a083d8c_48 x = .allowed ↔ established check_c3732a083d8c_48 x :=
  basis_iff check_c3732a083d8c_48 x
example : tests check_c3732a083d8c_48 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《酒泉市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bac9ec8252a1e
原文节选
第三十四条（节选）　紧急情况下需要维修建筑物及其附属设施的，业主大会或者业主委员会可以依法申请使用建筑物及其附属设施的维修资金。
条件许可行为
-/
def check_a0ee6a018fa7_34 : Rule := ⟨.may, some "紧急情况下需要维修建筑物及其附属设施的", some "业主大会或者业主委员会", "依法申请使用建筑物及其附属设施的维修资金"⟩
theorem rule_a0ee6a018fa7_34 (x : Request) :
    basis check_a0ee6a018fa7_34 x = .allowed ↔ established check_a0ee6a018fa7_34 x :=
  basis_iff check_a0ee6a018fa7_34 x
example : tests check_a0ee6a018fa7_34 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第八条（节选）　捐资、认建、认养的单位和个人可以享有绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_bd3a2edd12a5_8 : Rule := ⟨.may, none, some "捐资、认建、认养的单位和个人", "享有绿地、树木一定期限的冠名权"⟩
theorem rule_bd3a2edd12a5_8 (x : Request) :
    basis check_bd3a2edd12a5_8 x = .allowed ↔ established check_bd3a2edd12a5_8 x :=
  basis_iff check_bd3a2edd12a5_8 x
example : tests check_bd3a2edd12a5_8 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第四十五条（节选）　对能够确定驾驶人的，可以依法予以处罚。
条件许可行为
-/
def check_dd769864939c_45 : Rule := ⟨.may, some "对能够确定驾驶人的", none, "依法予以处罚"⟩
theorem rule_dd769864939c_45 (x : Request) :
    basis check_dd769864939c_45 x = .allowed ↔ established check_dd769864939c_45 x :=
  basis_iff check_dd769864939c_45 x
example : tests check_dd769864939c_45 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
