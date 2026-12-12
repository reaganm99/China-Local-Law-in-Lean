import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第三十三条（节选）　各方面意见比较一致的，可以经两次常务委员会会议审议后交付表决；
条件许可行为
-/
def check_7ec086671e9d_33 : Rule := ⟨.may, some "各方面意见比较一致的", none, "经两次常务委员会会议审议后交付表决"⟩
theorem rule_7ec086671e9d_33 (x : Request) :
    basis check_7ec086671e9d_33 x = .allowed ↔ established check_7ec086671e9d_33 x :=
  basis_iff check_7ec086671e9d_33 x
example : tests check_7ec086671e9d_33 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《惠州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b11a8885ee5
原文节选
第五条（节选）　城乡管理和综合执法部门等负有市容和环境卫生监督管理职责的部门可以组织开展联合执法检查。
主体许可行为
-/
def check_7ad360d7d3af_5 : Rule := ⟨.may, none, some "城乡管理和综合执法部门等负有市容和环境卫生监督管理职责的部门", "组织开展联合执法检查"⟩
theorem rule_7ad360d7d3af_5 (x : Request) :
    basis check_7ad360d7d3af_5 x = .allowed ↔ established check_7ad360d7d3af_5 x :=
  basis_iff check_7ad360d7d3af_5 x
example : tests check_7ad360d7d3af_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文节选
第十七条（节选）　市人民政府可以发起设立西枝江流域生态保护社会基金。
主体许可行为
-/
def check_0faa1de155e8_17 : Rule := ⟨.may, none, some "市人民政府", "发起设立西枝江流域生态保护社会基金"⟩
theorem rule_0faa1de155e8_17 (x : Request) :
    basis check_0faa1de155e8_17 x = .allowed ↔ established check_0faa1de155e8_17 x :=
  basis_iff check_0faa1de155e8_17 x
example : tests check_0faa1de155e8_17 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
