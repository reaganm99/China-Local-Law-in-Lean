import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《天水市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191db29f9411235
原文节选
第六十三条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构可以对有关地方性法规进行立法后评估。
主体许可行为
-/
def check_ff11cf0aafc1_63 : Rule := ⟨.may, none, some "市人民代表大会有关专门委员会、常务委员会有关工作机构", "对有关地方性法规进行立法后评估"⟩
theorem rule_ff11cf0aafc1_63 (x : Request) :
    basis check_ff11cf0aafc1_63 x = .allowed ↔ established check_ff11cf0aafc1_63 x :=
  basis_iff check_ff11cf0aafc1_63 x
example : tests check_ff11cf0aafc1_63 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第九条（节选）　任何组织和个人有权对损害伏羲文化的行为进行劝阻和举报。
主体权利行使
-/
def check_ca3df2e419b8_9 : Rule := ⟨.right, none, some "任何组织和个人", "对损害伏羲文化的行为进行劝阻和举报"⟩
theorem rule_ca3df2e419b8_9 (x : Request) :
    basis check_ca3df2e419b8_9 x = .entitled ↔ established check_ca3df2e419b8_9 x :=
  basis_iff check_ca3df2e419b8_9 x
example : tests check_ca3df2e419b8_9 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
