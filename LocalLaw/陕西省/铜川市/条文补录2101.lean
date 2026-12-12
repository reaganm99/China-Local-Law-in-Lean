import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第六条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理。
许可条件与完整事项
-/
def check_75f8636c416e_6 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "建立区域协同立法工作机制，开展市际间协同立法，加强区域协调发展和区域合作治理"⟩
theorem rule_75f8636c416e_6 (e : Evidence) :
    review check_75f8636c416e_6 e = .allowed ↔ established check_75f8636c416e_6 e :=
  established_iff check_75f8636c416e_6 e
example : tests check_75f8636c416e_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第十一条（节选）　专门委员会审议法规案时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_75f8636c416e_11 : Rule := ⟨.may, some "专门委员会审议法规案时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_75f8636c416e_11 (e : Evidence) :
    review check_75f8636c416e_11 e = .allowed ↔ established check_75f8636c416e_11 e :=
  established_iff check_75f8636c416e_11 e
example : tests check_75f8636c416e_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第二十七条（节选）　有关的专门委员会审议和工作委员会审查法规案时，可以邀请其他专门委员会的成员、工作委员会的负责人列席会议，发表意见。
许可条件与完整事项
-/
def check_75f8636c416e_27 : Rule := ⟨.may, some "有关的专门委员会审议和工作委员会审查法规案时", none, .none, "邀请其他专门委员会的成员、工作委员会的负责人列席会议，发表意见"⟩
theorem rule_75f8636c416e_27 (e : Evidence) :
    review check_75f8636c416e_27 e = .allowed ↔ established check_75f8636c416e_27 e :=
  established_iff check_75f8636c416e_27 e
example : tests check_75f8636c416e_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第五十九条（节选）　市地方性法规根据内容需要，可以分编、章、节、条、款、项、目。
许可条件与完整事项
-/
def check_75f8636c416e_59 : Rule := ⟨.may, some "市地方性法规根据内容需要", none, .none, "分编、章、节、条、款、项、目"⟩
theorem rule_75f8636c416e_59 (e : Evidence) :
    review check_75f8636c416e_59 e = .allowed ↔ established check_75f8636c416e_59 e :=
  established_iff check_75f8636c416e_59 e
example : tests check_75f8636c416e_59 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第二十九条（节选）　国家机关、企业事业单位和其他组织可以利用本单位场所、设施设立爱心服务点，为环卫工人、户外劳动者和其他需要帮助的人员提供饮用水、餐食加热、休憩、如厕等便利服务。
许可条件与完整事项
-/
def check_f20c5e627f87_29 : Rule := ⟨.may, none, some "国家机关、企业事业单位和其他组织", .none, "利用本单位场所、设施设立爱心服务点，为环卫工人、户外劳动者和其他需要帮助的人员提供饮用水、餐食加热、休憩、如厕等便利服务"⟩
theorem rule_f20c5e627f87_29 (e : Evidence) :
    review check_f20c5e627f87_29 e = .allowed ↔ established check_f20c5e627f87_29 e :=
  established_iff check_f20c5e627f87_29 e
example : tests check_f20c5e627f87_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《铜川市陕甘边根据地照金革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a12035d5ec9
原文节选
第十四条（节选）　市、区（县）人民政府可以根据需要，对其核定公布为文物保护单位的照金革命旧址编制保护规划，予以公布并报省文物行政主管部门备案。
许可条件与完整事项
-/
def check_0b59817a509b_14 : Rule := ⟨.may, none, some "市、区（县）人民政府", .none, "根据需要，对其核定公布为文物保护单位的照金革命旧址编制保护规划，予以公布并报省文物行政主管部门备案"⟩
theorem rule_0b59817a509b_14 (e : Evidence) :
    review check_0b59817a509b_14 e = .allowed ↔ established check_0b59817a509b_14 e :=
  established_iff check_0b59817a509b_14 e
example : tests check_0b59817a509b_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
