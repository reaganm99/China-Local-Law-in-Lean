import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第四十三条（节选）　提出建议、批评和意见的代表可以通过市人民代表大会常务委员会工作机构，向承办单位了解有关建议、批评和意见的办理情况。
许可条件与完整事项
-/
def check_fc288d91b5cd_43 : Rule := ⟨.may, none, some "提出建议、批评和意见的代表", .none, "通过市人民代表大会常务委员会工作机构，向承办单位了解有关建议、批评和意见的办理情况"⟩
theorem rule_fc288d91b5cd_43 (e : Evidence) :
    review check_fc288d91b5cd_43 e = .allowed ↔ established check_fc288d91b5cd_43 e :=
  established_iff check_fc288d91b5cd_43 e
example : tests check_fc288d91b5cd_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第十二条（节选）　常务委员会主任会议根据工作需要，可以委托有关专门委员会、常务委员会办事机构拟订有关议案草案，并向常务委员会会议作说明。
许可条件与完整事项
-/
def check_53f650789672_12 : Rule := ⟨.may, some "常务委员会主任会议根据工作需要", none, .none, "委托有关专门委员会、常务委员会办事机构拟订有关议案草案，并向常务委员会会议作说明"⟩
theorem rule_53f650789672_12 (e : Evidence) :
    review check_53f650789672_12 e = .allowed ↔ established check_53f650789672_12 e :=
  established_iff check_53f650789672_12 e
example : tests check_53f650789672_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第二十四条（节选）　常务委员会可以对市人民政府及其工作部门、市监察委员会、市中级人民法院、市人民检察院的专项工作，进行满意度测评。
许可条件与完整事项
-/
def check_53f650789672_24 : Rule := ⟨.may, none, some "常务委员会", .none, "对市人民政府及其工作部门、市监察委员会、市中级人民法院、市人民检察院的专项工作，进行满意度测评"⟩
theorem rule_53f650789672_24 (e : Evidence) :
    review check_53f650789672_24 e = .allowed ↔ established check_53f650789672_24 e :=
  established_iff check_53f650789672_24 e
example : tests check_53f650789672_24 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第三十六条（节选）　常务委员会组成人员可以围绕审议议题，向会议提供书面发言材料。
许可条件与完整事项
-/
def check_53f650789672_36 : Rule := ⟨.may, none, some "常务委员会组成人员", .none, "围绕审议议题，向会议提供书面发言材料"⟩
theorem rule_53f650789672_36 (e : Evidence) :
    review check_53f650789672_36 e = .allowed ↔ established check_53f650789672_36 e :=
  established_iff check_53f650789672_36 e
example : tests check_53f650789672_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第二十二条（节选）　市人民代表大会专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_44fe35306cd6_22 : Rule := ⟨.may, some "市人民代表大会专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_44fe35306cd6_22 (e : Evidence) :
    review check_44fe35306cd6_22 e = .allowed ↔ established check_44fe35306cd6_22 e :=
  established_iff check_44fe35306cd6_22 e
example : tests check_44fe35306cd6_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第四十三条（节选）　地方性法规案有关问题存在较大争议的，可以委托有关专家、教学科研单位和社会组织开展评估，充分听取各方意见。
许可条件与完整事项
-/
def check_44fe35306cd6_43 : Rule := ⟨.may, some "地方性法规案有关问题存在较大争议的", none, .none, "委托有关专家、教学科研单位和社会组织开展评估，充分听取各方意见"⟩
theorem rule_44fe35306cd6_43 (e : Evidence) :
    review check_44fe35306cd6_43 e = .allowed ↔ established check_44fe35306cd6_43 e :=
  established_iff check_44fe35306cd6_43 e
example : tests check_44fe35306cd6_43 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第六十八条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规。
许可条件与完整事项
-/
def check_44fe35306cd6_68 : Rule := ⟨.may, some "市人民代表大会及其常务委员会根据区域协调发展的需要", none, .none, "与有关市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规"⟩
theorem rule_44fe35306cd6_68 (e : Evidence) :
    review check_44fe35306cd6_68 e = .allowed ↔ established check_44fe35306cd6_68 e :=
  established_iff check_44fe35306cd6_68 e
example : tests check_44fe35306cd6_68 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文节选
第八条（节选）　经国务院批准，市人民政府可以在自然保护区的外围划定一定面积的外围保护地带。
许可条件与完整事项
-/
def check_debea8418514_8 : Rule := ⟨.may, some "经国务院批准", some "市人民政府", .none, "在自然保护区的外围划定一定面积的外围保护地带"⟩
theorem rule_debea8418514_8 (e : Evidence) :
    review check_debea8418514_8 e = .allowed ↔ established check_debea8418514_8 e :=
  established_iff check_debea8418514_8 e
example : tests check_debea8418514_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第二十九条（节选）　市住房和城乡建设主管部门可以会同自然资源、财政、水行政等部门建立海绵城市建设专家库，为海绵城市建设管理咨询论证、成效评估等提供技术服务。
许可条件与完整事项
-/
def check_f4b7430b8971_29 : Rule := ⟨.may, none, some "市住房和城乡建设主管部门", .none, "会同自然资源、财政、水行政等部门建立海绵城市建设专家库，为海绵城市建设管理咨询论证、成效评估等提供技术服务"⟩
theorem rule_f4b7430b8971_29 (e : Evidence) :
    review check_f4b7430b8971_29 e = .allowed ↔ established check_f4b7430b8971_29 e :=
  established_iff check_f4b7430b8971_29 e
example : tests check_f4b7430b8971_29 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
