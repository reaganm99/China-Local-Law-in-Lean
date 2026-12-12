import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第二十六条（节选）　代表可以对法规草案的有关问题进行调查研究。
主体许可行为
-/
def check_5da7cfe53458_26 : Rule := ⟨.may, none, some "代表", "对法规草案的有关问题进行调查研究"⟩
theorem rule_5da7cfe53458_26 (x : Request) :
    basis check_5da7cfe53458_26 x = .allowed ↔ established check_5da7cfe53458_26 x :=
  basis_iff check_5da7cfe53458_26 x
example : tests check_5da7cfe53458_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第三十五条（节选）　主任会议认为该法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_5da7cfe53458_35 : Rule := ⟨.may, some "主任会议认为该法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_5da7cfe53458_35 (x : Request) :
    basis check_5da7cfe53458_35 x = .allowed ↔ established check_5da7cfe53458_35 x :=
  basis_iff check_5da7cfe53458_35 x
example : tests check_5da7cfe53458_35 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第六十条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构可以适时组织对法规进行立法后评估。
主体许可行为
-/
def check_5da7cfe53458_60 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、常务委员会有关工作机构", "适时组织对法规进行立法后评估"⟩
theorem rule_5da7cfe53458_60 (x : Request) :
    basis check_5da7cfe53458_60 x = .allowed ↔ established check_5da7cfe53458_60 x :=
  basis_iff check_5da7cfe53458_60 x
example : tests check_5da7cfe53458_60 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第十三条（节选）　任何单位和个人有权对建筑垃圾污染环境的行为进行制止和举报。
主体权利行使
-/
def check_0896c1ab7523_13 : Rule := ⟨.right, none, some "任何单位和个人", "对建筑垃圾污染环境的行为进行制止和举报"⟩
theorem rule_0896c1ab7523_13 (x : Request) :
    basis check_0896c1ab7523_13 x = .entitled ↔ established check_0896c1ab7523_13 x :=
  basis_iff check_0896c1ab7523_13 x
example : tests check_0896c1ab7523_13 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第二十五条（节选）　任何单位和个人有权劝阻、制止和举报不文明行为。
主体权利行使
-/
def check_731e89f3927c_25 : Rule := ⟨.right, none, some "任何单位和个人", "劝阻、制止和举报不文明行为"⟩
theorem rule_731e89f3927c_25 (x : Request) :
    basis check_731e89f3927c_25 x = .entitled ↔ established check_731e89f3927c_25 x :=
  basis_iff check_731e89f3927c_25 x
example : tests check_731e89f3927c_25 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第二十四条（节选）　住宅小区的电梯需要更新、改造、修理的，可以按照规定申请住宅专项维修资金；
条件许可行为
-/
def check_06d3b005f081_24 : Rule := ⟨.may, some "住宅小区的电梯需要更新、改造、修理的", none, "按照规定申请住宅专项维修资金"⟩
theorem rule_06d3b005f081_24 (x : Request) :
    basis check_06d3b005f081_24 x = .allowed ↔ established check_06d3b005f081_24 x :=
  basis_iff check_06d3b005f081_24 x
example : tests check_06d3b005f081_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第四十四条（节选）　任何单位和个人有权对影响电梯安全的行为进行制止和举报。
主体权利行使
-/
def check_06d3b005f081_44 : Rule := ⟨.right, none, some "任何单位和个人", "对影响电梯安全的行为进行制止和举报"⟩
theorem rule_06d3b005f081_44 (x : Request) :
    basis check_06d3b005f081_44 x = .entitled ↔ established check_06d3b005f081_44 x :=
  basis_iff check_06d3b005f081_44 x
example : tests check_06d3b005f081_44 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
