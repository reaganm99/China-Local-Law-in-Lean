import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《德州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3670e4f64044
原文节选
第四十条（节选）　市、县（市、区）人民代表大会常务委员会可以通过听取和审议工作报告、规范性文件备案审查、专题询问、质询、特定问题调查等方式，对优化营商环境工作开展监督。
许可条件与方式
-/
def check_8c5dca763ec2_40 : Rule := ⟨.may, none, some "市、县（市、区）人民代表大会常务委员会", .method "通过听取和审议工作报告、规范性文件备案审查、专题询问、质询、特定问题调查等方式", "对优化营商环境工作开展监督"⟩
theorem rule_8c5dca763ec2_40 (e : Evidence) :
    review check_8c5dca763ec2_40 e = .allowed ↔ established check_8c5dca763ec2_40 e :=
  established_iff check_8c5dca763ec2_40 e
example : tests check_8c5dca763ec2_40 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第四十三条（节选）　热用户对室内温度检测结果有异议的，可以委托法定的检测机构进行检测，检测费用由责任方承担。
许可条件与完整事项
-/
def check_43aa2e61ea56_43 : Rule := ⟨.may, some "热用户对室内温度检测结果有异议的", none, .none, "委托法定的检测机构进行检测，检测费用由责任方承担"⟩
theorem rule_43aa2e61ea56_43 (e : Evidence) :
    review check_43aa2e61ea56_43 e = .allowed ↔ established check_43aa2e61ea56_43 e :=
  established_iff check_43aa2e61ea56_43 e
example : tests check_43aa2e61ea56_43 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第二十条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_36473c9b213a_20 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_36473c9b213a_20 (e : Evidence) :
    review check_36473c9b213a_20 e = .allowed ↔ established check_36473c9b213a_20 e :=
  established_iff check_36473c9b213a_20 e
example : tests check_36473c9b213a_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第三十七条（节选）　有关的专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_36473c9b213a_37 : Rule := ⟨.may, some "有关的专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_36473c9b213a_37 (e : Evidence) :
    review check_36473c9b213a_37 e = .allowed ↔ established check_36473c9b213a_37 e :=
  established_iff check_36473c9b213a_37 e
example : tests check_36473c9b213a_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《德州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a166cc3dc12691
原文节选
第六十八条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会可以向市人民代表大会常务委员会提出地方性法规解释要求。
许可条件与完整事项
-/
def check_36473c9b213a_68 : Rule := ⟨.may, none, some "市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县（市、区）人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_36473c9b213a_68 (e : Evidence) :
    review check_36473c9b213a_68 e = .allowed ↔ established check_36473c9b213a_68 e :=
  established_iff check_36473c9b213a_68 e
example : tests check_36473c9b213a_68 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《德州市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf4821d62c6d
原文节选
第二十四条（节选）　城乡供水主管部门可以按照国家有关规定，通过招标等公平竞争的方式确定供水单位，签订供水经营协议。
许可条件与依据
-/
def check_85f4f6db0340_24 : Rule := ⟨.may, none, some "城乡供水主管部门", .basis "按照国家有关规定", "通过招标等公平竞争的方式确定供水单位，签订供水经营协议"⟩
theorem rule_85f4f6db0340_24 (e : Evidence) :
    review check_85f4f6db0340_24 e = .allowed ↔ established check_85f4f6db0340_24 e :=
  established_iff check_85f4f6db0340_24 e
example : tests check_85f4f6db0340_24 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第十一条（节选）　建设单位在实施绿化工程项目建设过程中，可以根据土壤质地、盐碱程度、地下水位等情况，依据德州市《园林绿化种植土壤》标准，科学改良绿化用地，使绿化土壤符合种植要求。
许可条件与依据
-/
def check_fc2b1d646032_11 : Rule := ⟨.may, some "建设单位在实施绿化工程项目建设过程中", none, .basis "根据土壤质地、盐碱程度、地下水位等情况", "依据德州市《园林绿化种植土壤》标准，科学改良绿化用地，使绿化土壤符合种植要求"⟩
theorem rule_fc2b1d646032_11 (e : Evidence) :
    review check_fc2b1d646032_11 e = .allowed ↔ established check_fc2b1d646032_11 e :=
  established_iff check_fc2b1d646032_11 e
example : tests check_fc2b1d646032_11 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第三十条（节选）　生态环境主管部门可以按照同级人民政府的要求，组织其他负有扬尘污染防治监督管理职责的部门，实施联合执法检查。
许可条件与依据
-/
def check_0470e0d492b7_30 : Rule := ⟨.may, none, some "生态环境主管部门", .basis "按照同级人民政府的要求", "组织其他负有扬尘污染防治监督管理职责的部门，实施联合执法检查"⟩
theorem rule_0470e0d492b7_30 (e : Evidence) :
    review check_0470e0d492b7_30 e = .allowed ↔ established check_0470e0d492b7_30 e :=
  established_iff check_0470e0d492b7_30 e
example : tests check_0470e0d492b7_30 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第三十七条（节选）　任何单位和个人有权对文明行为促进工作提出意见和建议，对不文明行为进行劝阻、投诉和举报。
行使条件与完整事项
-/
def check_ca88c5c4a100_37 : Rule := ⟨.right, none, some "任何单位和个人", .none, "对文明行为促进工作提出意见和建议，对不文明行为进行劝阻、投诉和举报"⟩
theorem rule_ca88c5c4a100_37 (e : Evidence) :
    review check_ca88c5c4a100_37 e = .entitled ↔ established check_ca88c5c4a100_37 e :=
  established_iff check_ca88c5c4a100_37 e
example : tests check_ca88c5c4a100_37 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第三十七条（节选）　市、县（市、区）人民政府可以通过招商引资、规划建设产业园区等措施，积极推动粮食产业全产业链发展，鼓励通过多种形式组建农业产业化联合体，促进粮食生产。
许可条件与方式
-/
def check_26e356267ebd_37 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .method "通过招商引资、规划建设产业园区等措施", "积极推动粮食产业全产业链发展，鼓励通过多种形式组建农业产业化联合体，促进粮食生产"⟩
theorem rule_26e356267ebd_37 (e : Evidence) :
    review check_26e356267ebd_37 e = .allowed ↔ established check_26e356267ebd_37 e :=
  established_iff check_26e356267ebd_37 e
example : tests check_26e356267ebd_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
