import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第三十八条（节选）　市、东海县人民政府可以根据国家有关规定设立东海水晶产业投资基金，带动社会投资、培育市场需求、促进企业创业成长。
许可条件与完整事项
-/
def check_8bf48785989b_38 : Rule := ⟨.may, none, some "市、东海县人民政府", .none, "根据国家有关规定设立东海水晶产业投资基金，带动社会投资、培育市场需求、促进企业创业成长"⟩
theorem rule_8bf48785989b_38 (e : Evidence) :
    review check_8bf48785989b_38 e = .allowed ↔ established check_8bf48785989b_38 e :=
  established_iff check_8bf48785989b_38 e
example : tests check_8bf48785989b_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《连云港市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0f07b62064c
原文节选
第十四条（节选）　乡（镇）人民政府、村民委员会可以根据实际情况和相关规定，确定保洁方式和保洁人员的聘用。
许可条件与依据
-/
def check_93087593f13e_14 : Rule := ⟨.may, none, some "乡（镇）人民政府、村民委员会", .basis "根据实际情况和相关规定", "确定保洁方式和保洁人员的聘用"⟩
theorem rule_93087593f13e_14 (e : Evidence) :
    review check_93087593f13e_14 e = .allowed ↔ established check_93087593f13e_14 e :=
  established_iff check_93087593f13e_14 e
example : tests check_93087593f13e_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第二十八条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见；
许可条件与完整事项
-/
def check_f3d48d5c2350_28 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_f3d48d5c2350_28 (e : Evidence) :
    review check_f3d48d5c2350_28 e = .allowed ↔ established check_f3d48d5c2350_28 e :=
  established_iff check_f3d48d5c2350_28 e
example : tests check_f3d48d5c2350_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第五十九条（节选）　经主任会议同意，可以列入市人民代表大会常务委员会立法计划。
许可条件与完整事项
-/
def check_f3d48d5c2350_59 : Rule := ⟨.may, some "经主任会议同意", none, .none, "列入市人民代表大会常务委员会立法计划"⟩
theorem rule_f3d48d5c2350_59 (e : Evidence) :
    review check_f3d48d5c2350_59 e = .allowed ↔ established check_f3d48d5c2350_59 e :=
  established_iff check_f3d48d5c2350_59 e
example : tests check_f3d48d5c2350_59 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第四十一条（节选）　残疾人联合会、老龄协会等组织根据需要，可以建立由人大代表、政协委员、残疾人、老年人、媒体代表等参与的无障碍督导员队伍，对无障碍设施建设、管理以及使用情况进行监督。
许可条件与完整事项
-/
def check_7040f54ed273_41 : Rule := ⟨.may, some "残疾人联合会、老龄协会等组织根据需要", none, .none, "建立由人大代表、政协委员、残疾人、老年人、媒体代表等参与的无障碍督导员队伍，对无障碍设施建设、管理以及使用情况进行监督"⟩
theorem rule_7040f54ed273_41 (e : Evidence) :
    review check_7040f54ed273_41 e = .allowed ↔ established check_7040f54ed273_41 e :=
  established_iff check_7040f54ed273_41 e
example : tests check_7040f54ed273_41 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第三十一条（节选）　市、县（区）人民政府可以根据工作需要设立湿地保护管理机构，明确管理职责，并配备管理人员和专业技术人员，保障滨海湿地保护职责的履行。
许可条件与完整事项
-/
def check_d34e704fd617_31 : Rule := ⟨.may, none, some "市、县（区）人民政府", .none, "根据工作需要设立湿地保护管理机构，明确管理职责，并配备管理人员和专业技术人员，保障滨海湿地保护职责的履行"⟩
theorem rule_d34e704fd617_31 (e : Evidence) :
    review check_d34e704fd617_31 e = .allowed ↔ established check_d34e704fd617_31 e :=
  established_iff check_d34e704fd617_31 e
example : tests check_d34e704fd617_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第三十九条（节选）　外国公民、华侨、香港特别行政区居民、澳门特别行政区居民和台湾地区居民可以凭有效身份证件在本市参加献血，享受同等待遇。
许可条件与完整事项
-/
def check_2a7c3c549887_39 : Rule := ⟨.may, none, some "外国公民、华侨、香港特别行政区居民、澳门特别行政区居民和台湾地区居民", .none, "凭有效身份证件在本市参加献血，享受同等待遇"⟩
theorem rule_2a7c3c549887_39 (e : Evidence) :
    review check_2a7c3c549887_39 e = .allowed ↔ established check_2a7c3c549887_39 e :=
  established_iff check_2a7c3c549887_39 e
example : tests check_2a7c3c549887_39 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第三十六条（节选）　徐圩新区管理机构可以依托中国（江苏）自由贸易试验区联动创新发展区，加强与中国（江苏）自由贸易试验区联动改革、联动开放、联动创新，共同研究提出推进投资开放、贸易便利和金融服务等方面的改革创新举措，争取石化产业发展相关改革试点任务先行先试。
许可条件与完整事项
-/
def check_b1fcfe8310a3_36 : Rule := ⟨.may, none, some "徐圩新区管理机构", .none, "依托中国（江苏）自由贸易试验区联动创新发展区，加强与中国（江苏）自由贸易试验区联动改革、联动开放、联动创新，共同研究提出推进投资开放、贸易便利和金融服务等方面的改革创新举措，争取石化产业发展相关改革试点任务先行先试"⟩
theorem rule_b1fcfe8310a3_36 (e : Evidence) :
    review check_b1fcfe8310a3_36 e = .allowed ↔ established check_b1fcfe8310a3_36 e :=
  established_iff check_b1fcfe8310a3_36 e
example : tests check_b1fcfe8310a3_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
