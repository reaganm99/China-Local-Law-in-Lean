import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《渭南市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd65de08b350b
原文节选
第十条（节选）　传统村落批准公布后，所在地县（市、区）人民政府可以结合实际，按照国家有关规定编制保护规划。
许可条件与完整事项
-/
def check_6bd8705c5241_10 : Rule := ⟨.may, some "传统村落批准公布后", some "所在地县（市、区）人民政府", .none, "结合实际，按照国家有关规定编制保护规划"⟩
theorem rule_6bd8705c5241_10 (e : Evidence) :
    review check_6bd8705c5241_10 e = .allowed ↔ established check_6bd8705c5241_10 e :=
  established_iff check_6bd8705c5241_10 e
example : tests check_6bd8705c5241_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第六条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_c2820e8b8453_6 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_c2820e8b8453_6 (e : Evidence) :
    review check_c2820e8b8453_6 e = .allowed ↔ established check_c2820e8b8453_6 e :=
  established_iff check_c2820e8b8453_6 e
example : tests check_c2820e8b8453_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第十一条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_c2820e8b8453_11 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_c2820e8b8453_11 (e : Evidence) :
    review check_c2820e8b8453_11 e = .allowed ↔ established check_c2820e8b8453_11 e :=
  established_iff check_c2820e8b8453_11 e
example : tests check_c2820e8b8453_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第二十七条（节选）　有关的专门委员会审议和工作委员会审查法规案时，可以邀请其他专门委员会的成员、工作委员会的负责人列席会议，发表意见。
许可条件与完整事项
-/
def check_c2820e8b8453_27 : Rule := ⟨.may, some "有关的专门委员会审议和工作委员会审查法规案时", none, .none, "邀请其他专门委员会的成员、工作委员会的负责人列席会议，发表意见"⟩
theorem rule_c2820e8b8453_27 (e : Evidence) :
    review check_c2820e8b8453_27 e = .allowed ↔ established check_c2820e8b8453_27 e :=
  established_iff check_c2820e8b8453_27 e
example : tests check_c2820e8b8453_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《渭南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80c011c648a3
原文节选
第五十八条（节选）　市地方性法规根据内容需要，可以分编、章、节、条、款、项、目。
许可条件与完整事项
-/
def check_c2820e8b8453_58 : Rule := ⟨.may, some "市地方性法规根据内容需要", none, .none, "分编、章、节、条、款、项、目"⟩
theorem rule_c2820e8b8453_58 (e : Evidence) :
    review check_c2820e8b8453_58 e = .allowed ↔ established check_c2820e8b8453_58 e :=
  established_iff check_c2820e8b8453_58 e
example : tests check_c2820e8b8453_58 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《渭南市城镇居民二次供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
原文节选
第二十九条（节选）　在二次供水过程中存在违法行为致使社会公共利益受到侵害的，人民检察院、法律规定的机关和有关组织可以依法提起公益诉讼。
许可条件与完整事项
-/
def check_ce0b0a05f96d_29 : Rule := ⟨.may, some "在二次供水过程中存在违法行为致使社会公共利益受到侵害的", some "人民检察院、法律规定的机关和有关组织", .none, "依法提起公益诉讼"⟩
theorem rule_ce0b0a05f96d_29 (e : Evidence) :
    review check_ce0b0a05f96d_29 e = .allowed ↔ established check_ce0b0a05f96d_29 e :=
  established_iff check_ce0b0a05f96d_29 e
example : tests check_ce0b0a05f96d_29 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《渭南市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6697bd23548
原文节选
第二十三条（节选）　未达到国家大气环境质量标准时，市人民政府可以根据大气污染防治需要和机动车排放污染状况，合理划定机动车限行区域、时段，并向社会公告。
许可条件与依据
-/
def check_baec4ad0fda2_23 : Rule := ⟨.may, some "未达到国家大气环境质量标准时", some "市人民政府", .basis "根据大气污染防治需要和机动车排放污染状况", "合理划定机动车限行区域、时段，并向社会公告"⟩
theorem rule_baec4ad0fda2_23 (e : Evidence) :
    review check_baec4ad0fda2_23 e = .allowed ↔ established check_baec4ad0fda2_23 e :=
  established_iff check_baec4ad0fda2_23 e
example : tests check_baec4ad0fda2_23 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《渭南市大荔沙苑保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01943acbeaaf3cd0
原文节选
第八条（节选）　大荔县人民政府可以依法建立国家沙漠公园等自然保护地，对沙苑进行保护。
许可条件与完整事项
-/
def check_00025105e10a_8 : Rule := ⟨.may, none, some "大荔县人民政府", .none, "依法建立国家沙漠公园等自然保护地，对沙苑进行保护"⟩
theorem rule_00025105e10a_8 (e : Evidence) :
    review check_00025105e10a_8 e = .allowed ↔ established check_00025105e10a_8 e :=
  established_iff check_00025105e10a_8 e
example : tests check_00025105e10a_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第四条（节选）　根据古城保护需要，韩城市人民政府可以在履行相关程序后，依法将其他区域纳入古城保护范围。
许可条件与完整事项
-/
def check_8710586137b1_4 : Rule := ⟨.may, some "根据古城保护需要", some "韩城市人民政府", .none, "在履行相关程序后，依法将其他区域纳入古城保护范围"⟩
theorem rule_8710586137b1_4 (e : Evidence) :
    review check_8710586137b1_4 e = .allowed ↔ established check_8710586137b1_4 e :=
  established_iff check_8710586137b1_4 e
example : tests check_8710586137b1_4 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《渭南市韩城古城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76d185fd1d24
原文节选
第四十九条（节选）　在韩城古城保护过程中存在违法行为致使社会公共利益受到侵害的，人民检察院、法律规定的机关和有关组织可以依法提起公益诉讼。
许可条件与完整事项
-/
def check_8710586137b1_49 : Rule := ⟨.may, some "在韩城古城保护过程中存在违法行为致使社会公共利益受到侵害的", some "人民检察院、法律规定的机关和有关组织", .none, "依法提起公益诉讼"⟩
theorem rule_8710586137b1_49 (e : Evidence) :
    review check_8710586137b1_49 e = .allowed ↔ established check_8710586137b1_49 e :=
  established_iff check_8710586137b1_49 e
example : tests check_8710586137b1_49 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
