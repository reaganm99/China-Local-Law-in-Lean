import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第二十八条（节选）　主任会议认为地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_a006f5967c82_28 : Rule := ⟨.may, some "主任会议认为地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_a006f5967c82_28 (x : Request) :
    basis check_a006f5967c82_28 x = .allowed ↔ established check_a006f5967c82_28 x :=
  basis_iff check_a006f5967c82_28 x
example : tests check_a006f5967c82_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第三十七条（节选）　有关专门委员会审议或者常务委员会工作机构审查地方性法规案时，可以邀请其他有关专门委员会成员或者常务委员会工作机构负责人列席会议并发表意见。
条件许可行为
-/
def check_a006f5967c82_37 : Rule := ⟨.may, some "有关专门委员会审议或者常务委员会工作机构审查地方性法规案时", none, "邀请其他有关专门委员会成员或者常务委员会工作机构负责人列席会议并发表意见"⟩
theorem rule_a006f5967c82_37 (x : Request) :
    basis check_a006f5967c82_37 x = .allowed ↔ established check_a006f5967c82_37 x :=
  basis_iff check_a006f5967c82_37 x
example : tests check_a006f5967c82_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第六十四条（节选）　专门委员会、常务委员会工作机构可以组织或者委托第三方对有关地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_a006f5967c82_64 : Rule := ⟨.may, none, some "专门委员会、常务委员会工作机构", "组织或者委托第三方对有关地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_a006f5967c82_64 (x : Request) :
    basis check_a006f5967c82_64 x = .allowed ↔ established check_a006f5967c82_64 x :=
  basis_iff check_a006f5967c82_64 x
example : tests check_a006f5967c82_64 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第六条（节选）　市人民政府可以与有关城市建立跨行政区域工业固体废物管理联防联治机制。
主体许可行为
-/
def check_422cbb0e73f5_6 : Rule := ⟨.may, none, some "市人民政府", "与有关城市建立跨行政区域工业固体废物管理联防联治机制"⟩
theorem rule_422cbb0e73f5_6 (x : Request) :
    basis check_422cbb0e73f5_6 x = .allowed ↔ established check_422cbb0e73f5_6 x :=
  basis_iff check_422cbb0e73f5_6 x
example : tests check_422cbb0e73f5_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《镇江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f3342a5b1046
原文节选
第二十四条（节选）　行政执法人员查处列入重点治理清单的不文明行为时，有权要求行为人提供姓名、住址、联系方式等基本信息。
条件权利行使
-/
def check_a13ccf2e9f5c_24 : Rule := ⟨.right, some "行政执法人员查处列入重点治理清单的不文明行为时", none, "要求行为人提供姓名、住址、联系方式等基本信息"⟩
theorem rule_a13ccf2e9f5c_24 (x : Request) :
    basis check_a13ccf2e9f5c_24 x = .entitled ↔ established check_a13ccf2e9f5c_24 x :=
  basis_iff check_a13ccf2e9f5c_24 x
example : tests check_a13ccf2e9f5c_24 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
