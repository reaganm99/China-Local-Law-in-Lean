import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第十一条（节选）　市、县级人民政府可以根据保护需要划定建设控制地带，报自治区人民政府批准后公布执行。
许可条件与完整事项
-/
def check_39860db91a69_11 : Rule := ⟨.may, none, some "市、县级人民政府", .none, "根据保护需要划定建设控制地带，报自治区人民政府批准后公布执行"⟩
theorem rule_39860db91a69_11 (e : Evidence) :
    review check_39860db91a69_11 e = .allowed ↔ established check_39860db91a69_11 e :=
  established_iff check_39860db91a69_11 e
example : tests check_39860db91a69_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第二十七条（节选）　园林行政主管部门可以根据游览生态园安全需要，采取车辆行驶限制措施，并向社会公布。
许可条件与依据
-/
def check_75bb43cd6416_27 : Rule := ⟨.may, none, some "园林行政主管部门", .basis "根据游览生态园安全需要", "采取车辆行驶限制措施，并向社会公布"⟩
theorem rule_75bb43cd6416_27 (e : Evidence) :
    review check_75bb43cd6416_27 e = .allowed ↔ established check_75bb43cd6416_27 e :=
  established_iff check_75bb43cd6416_27 e
example : tests check_75bb43cd6416_27 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵港市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cdbf9e044e7
原文节选
第八条（节选）　市人民政府可以根据文明行为促进工作需要，将社会反响强烈、群众反映集中的其他不文明行为列入重点治理清单，并根据实际情况及时调整。
许可条件与依据
-/
def check_5defb0597a9a_8 : Rule := ⟨.may, none, some "市人民政府", .basis "根据文明行为促进工作需要", "将社会反响强烈、群众反映集中的其他不文明行为列入重点治理清单，并根据实际情况及时调整"⟩
theorem rule_5defb0597a9a_8 (e : Evidence) :
    review check_5defb0597a9a_8 e = .allowed ↔ established check_5defb0597a9a_8 e :=
  established_iff check_5defb0597a9a_8 e
example : tests check_5defb0597a9a_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵港市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ccd48f6a6799f
原文节选
第六条（节选）　村（居）民委员会可以将畜禽养殖污染防治的内容纳入村（居）民公约，开展畜禽养殖污染防治宣传教育；
许可条件与完整事项
-/
def check_f912e94e4d4f_6 : Rule := ⟨.may, none, some "村（居）民委员会", .none, "将畜禽养殖污染防治的内容纳入村（居）民公约，开展畜禽养殖污染防治宣传教育"⟩
theorem rule_f912e94e4d4f_6 (e : Evidence) :
    review check_f912e94e4d4f_6 e = .allowed ↔ established check_f912e94e4d4f_6 e :=
  established_iff check_f912e94e4d4f_6 e
example : tests check_f912e94e4d4f_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第二十四条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_220289818c48_24 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_220289818c48_24 (e : Evidence) :
    review check_220289818c48_24 e = .allowed ↔ established check_220289818c48_24 e :=
  established_iff check_220289818c48_24 e
example : tests check_220289818c48_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第四十二条（节选）　有关的专门委员会审议法规案时，可以邀请其他专门委员会的成员、常务委员会法制工作机构负责人列席会议，发表意见。
许可条件与完整事项
-/
def check_220289818c48_42 : Rule := ⟨.may, some "有关的专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员、常务委员会法制工作机构负责人列席会议，发表意见"⟩
theorem rule_220289818c48_42 (e : Evidence) :
    review check_220289818c48_42 e = .allowed ↔ established check_220289818c48_42 e :=
  established_iff check_220289818c48_42 e
example : tests check_220289818c48_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第七十六条（节选）　市人民代表大会常务委员会根据立法工作需要，可以与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务；
许可条件与完整事项
-/
def check_220289818c48_76 : Rule := ⟨.may, some "市人民代表大会常务委员会根据立法工作需要", none, .none, "与教学科研单位、社会组织等合作建立立法服务基地，开展地方立法研究评估、咨询服务"⟩
theorem rule_220289818c48_76 (e : Evidence) :
    review check_220289818c48_76 e = .allowed ↔ established check_220289818c48_76 e :=
  established_iff check_220289818c48_76 e
example : tests check_220289818c48_76 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
