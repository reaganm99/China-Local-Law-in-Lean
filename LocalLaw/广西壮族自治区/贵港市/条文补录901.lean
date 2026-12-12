import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第十二条（节选）　畜禽养殖专业户、散养户已经委托从事畜禽养殖废弃物综合利用和无害化处理的第三方代为处理的，可以只建设符合污染防治要求的收集暂存设施。
条件许可行为
-/
def check_f912e94e4d4f_12 : Rule := ⟨.may, some "畜禽养殖专业户、散养户已经委托从事畜禽养殖废弃物综合利用和无害化处理的第三方代为处理的", none, "只建设符合污染防治要求的收集暂存设施"⟩
theorem rule_f912e94e4d4f_12 (x : Request) :
    basis check_f912e94e4d4f_12 x = .allowed ↔ established check_f912e94e4d4f_12 x :=
  basis_iff check_f912e94e4d4f_12 x
example : tests check_f912e94e4d4f_12 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第六十八条（节选）　市人民代表大会有关的专门委员会、常务委员会法制工作机构在审查中认为市人民政府规章同上位法相抵触的，可以与市人民政府沟通或者向其提出书面审查意见；
条件许可行为
-/
def check_220289818c48_68 : Rule := ⟨.may, some "市人民代表大会有关的专门委员会、常务委员会法制工作机构在审查中认为市人民政府规章同上位法相抵触的", none, "与市人民政府沟通或者向其提出书面审查意见"⟩
theorem rule_220289818c48_68 (x : Request) :
    basis check_220289818c48_68 x = .allowed ↔ established check_220289818c48_68 x :=
  basis_iff check_220289818c48_68 x
example : tests check_220289818c48_68 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第七条（节选）　任何单位和个人有权举报、投诉破坏鹏山生态环境、自然资源、人文资源和其他公共设施等违法行为。
主体权利行使
-/
def check_9010004980d3_7 : Rule := ⟨.right, none, some "任何单位和个人", "举报、投诉破坏鹏山生态环境、自然资源、人文资源和其他公共设施等违法行为"⟩
theorem rule_9010004980d3_7 (x : Request) :
    basis check_9010004980d3_7 x = .entitled ↔ established check_9010004980d3_7 x :=
  basis_iff check_9010004980d3_7 x
example : tests check_9010004980d3_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
