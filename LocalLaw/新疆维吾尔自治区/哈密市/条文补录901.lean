import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《哈密市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc63f6041117f
原文节选
第六条（节选）　居（村）民委员会、业主委员会可以就本居住区养犬管理的有关事项制定公约并监督执行。
主体许可行为
-/
def check_057c25c95265_6 : Rule := ⟨.may, none, some "居（村）民委员会、业主委员会", "就本居住区养犬管理的有关事项制定公约并监督执行"⟩
theorem rule_057c25c95265_6 (x : Request) :
    basis check_057c25c95265_6 x = .allowed ↔ established check_057c25c95265_6 x :=
  basis_iff check_057c25c95265_6 x
example : tests check_057c25c95265_6 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第二十六条（节选）　热用户逾期不交纳热费的，供热单位可以按照合同约定收取违约金。
条件许可行为
-/
def check_6b3f4aedbbce_26 : Rule := ⟨.may, some "热用户逾期不交纳热费的", some "供热单位", "按照合同约定收取违约金"⟩
theorem rule_6b3f4aedbbce_26 (x : Request) :
    basis check_6b3f4aedbbce_26 x = .allowed ↔ established check_6b3f4aedbbce_26 x :=
  basis_iff check_6b3f4aedbbce_26 x
example : tests check_6b3f4aedbbce_26 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈密市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401881ed3dac149a9
原文节选
第二十八条（节选）　赡养人、扶养人或者其雇佣人员长期照顾失能失智老年人的，可以申请享受政府资助的免费护理培训。
条件许可行为
-/
def check_794d13e6434f_28 : Rule := ⟨.may, some "赡养人、扶养人或者其雇佣人员长期照顾失能失智老年人的", none, "申请享受政府资助的免费护理培训"⟩
theorem rule_794d13e6434f_28 (x : Request) :
    basis check_794d13e6434f_28 x = .allowed ↔ established check_794d13e6434f_28 x :=
  basis_iff check_794d13e6434f_28 x
example : tests check_794d13e6434f_28 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《哈密市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175966b484b6027
原文节选
第十一条（节选）　市、区（县）精神文明建设工作机构可以会同有关部门依法采取适当形式对社会反响强烈、群众反映集中的不文明行为予以曝光。
主体许可行为
-/
def check_6dfdd79723ff_11 : Rule := ⟨.may, none, some "市、区（县）精神文明建设工作机构", "会同有关部门依法采取适当形式对社会反响强烈、群众反映集中的不文明行为予以曝光"⟩
theorem rule_6dfdd79723ff_11 (x : Request) :
    basis check_6dfdd79723ff_11 x = .allowed ↔ established check_6dfdd79723ff_11 x :=
  basis_iff check_6dfdd79723ff_11 x
example : tests check_6dfdd79723ff_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
