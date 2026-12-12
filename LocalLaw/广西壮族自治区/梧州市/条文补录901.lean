import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文节选
第二十六条（节选）　居（村）民委员会、业主大会或者业主委员会可以根据文明公约划定犬只活动的区域和时段。
主体许可行为
-/
def check_de6a1a24cc7b_26 : Rule := ⟨.may, none, some "居（村）民委员会、业主大会或者业主委员会", "根据文明公约划定犬只活动的区域和时段"⟩
theorem rule_de6a1a24cc7b_26 (x : Request) :
    basis check_de6a1a24cc7b_26 x = .allowed ↔ established check_de6a1a24cc7b_26 x :=
  basis_iff check_de6a1a24cc7b_26 x
example : tests check_de6a1a24cc7b_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第十条（节选）　任何单位和个人有权对损害、破坏市容和环境卫生的行为进行劝阻、投诉和举报。
主体权利行使
-/
def check_51a243f639ad_10 : Rule := ⟨.right, none, some "任何单位和个人", "对损害、破坏市容和环境卫生的行为进行劝阻、投诉和举报"⟩
theorem rule_51a243f639ad_10 (x : Request) :
    basis check_51a243f639ad_10 x = .entitled ↔ established check_51a243f639ad_10 x :=
  basis_iff check_51a243f639ad_10 x
example : tests check_51a243f639ad_10 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第六十一条（节选）　有关的专门委员会、常务委员会法制工作机构在审查中认为市人民政府规章同上位法相抵触的，可以与制定机关沟通或者向制定机关提出书面审查意见；
条件许可行为
-/
def check_611093d40eb6_61 : Rule := ⟨.may, some "有关的专门委员会、常务委员会法制工作机构在审查中认为市人民政府规章同上位法相抵触的", none, "与制定机关沟通或者向制定机关提出书面审查意见"⟩
theorem rule_611093d40eb6_61 (x : Request) :
    basis check_611093d40eb6_61 x = .allowed ↔ established check_611093d40eb6_61 x :=
  basis_iff check_611093d40eb6_61 x
example : tests check_611093d40eb6_61 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第六十八条（节选）　有关的专门委员会、常务委员会法制工作机构可以组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估。
主体许可行为
-/
def check_611093d40eb6_68 : Rule := ⟨.may, none, some "有关的专门委员会、常务委员会法制工作机构", "组织对有关地方性法规或者地方性法规中的有关规定进行立法后评估"⟩
theorem rule_611093d40eb6_68 (x : Request) :
    basis check_611093d40eb6_68 x = .allowed ↔ established check_611093d40eb6_68 x :=
  basis_iff check_611093d40eb6_68 x
example : tests check_611093d40eb6_68 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《梧州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018949a0c61574d5
原文节选
第十五条（节选）　非国有红色文化遗存保护责任人不具备修缮和修复能力的，可以向市、县（市、区）人民政府申请资助。
条件许可行为
-/
def check_63389f3fca5b_15 : Rule := ⟨.may, some "非国有红色文化遗存保护责任人不具备修缮和修复能力的", none, "向市、县（市、区）人民政府申请资助"⟩
theorem rule_63389f3fca5b_15 (x : Request) :
    basis check_63389f3fca5b_15 x = .allowed ↔ established check_63389f3fca5b_15 x :=
  basis_iff check_63389f3fca5b_15 x
example : tests check_63389f3fca5b_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
