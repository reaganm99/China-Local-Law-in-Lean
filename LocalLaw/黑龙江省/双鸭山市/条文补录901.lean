import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第九条（节选）　市容环境卫生责任人可以将责任区内的具体工作委托有关专业单位或者他人有偿承担。
主体许可行为
-/
def check_b51ae05c5074_9 : Rule := ⟨.may, none, some "市容环境卫生责任人", "将责任区内的具体工作委托有关专业单位或者他人有偿承担"⟩
theorem rule_b51ae05c5074_9 (x : Request) :
    basis check_b51ae05c5074_9 x = .allowed ↔ established check_b51ae05c5074_9 x :=
  basis_iff check_b51ae05c5074_9 x
example : tests check_b51ae05c5074_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第二十四条（节选）　市人民代表大会有关专门委员会、常务委员会法制工作机构可以提前参与地方性法规草案的起草工作。
主体许可行为
-/
def check_51f6c3c38542_24 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、常务委员会法制工作机构", "提前参与地方性法规草案的起草工作"⟩
theorem rule_51f6c3c38542_24 (x : Request) :
    basis check_51f6c3c38542_24 x = .allowed ↔ established check_51f6c3c38542_24 x :=
  basis_iff check_51f6c3c38542_24 x
example : tests check_51f6c3c38542_24 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第二十八条（节选）　物业服务合同备案后，业主有权向备案部门进行查询。
条件权利行使
-/
def check_a18a1f7e6601_28 : Rule := ⟨.right, some "物业服务合同备案后", some "业主", "向备案部门进行查询"⟩
theorem rule_a18a1f7e6601_28 (x : Request) :
    basis check_a18a1f7e6601_28 x = .entitled ↔ established check_a18a1f7e6601_28 x :=
  basis_iff check_a18a1f7e6601_28 x
example : tests check_a18a1f7e6601_28 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
