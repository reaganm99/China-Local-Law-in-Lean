import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第十三条（节选）　各专门委员会可以根据工作需要，聘请专家若干人为顾问。
许可条件与依据
-/
def check_64dc60b689b6_13 : Rule := ⟨.may, none, some "各专门委员会", .basis "根据工作需要", "聘请专家若干人为顾问"⟩
theorem rule_64dc60b689b6_13 (e : Evidence) :
    review check_64dc60b689b6_13 e = .allowed ↔ established check_64dc60b689b6_13 e :=
  established_iff check_64dc60b689b6_13 e
example : tests check_64dc60b689b6_13 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第十一条（节选）　代表团可以分设若干代表小组，代表小组会议推选小组召集人。
许可条件与完整事项
-/
def check_f5f90def05f0_11 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组，代表小组会议推选小组召集人"⟩
theorem rule_f5f90def05f0_11 (e : Evidence) :
    review check_f5f90def05f0_11 e = .allowed ↔ established check_f5f90def05f0_11 e :=
  established_iff check_f5f90def05f0_11 e
example : tests check_f5f90def05f0_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第二十六条（节选）　财政经济委员会可以吸收其他有关的专门委员会参与审查，形成初步审查意见，经市人民代表大会常务委员会主任会议同意，交市人民政府。
许可条件与完整事项
-/
def check_f5f90def05f0_26 : Rule := ⟨.may, none, some "财政经济委员会", .none, "吸收其他有关的专门委员会参与审查，形成初步审查意见，经市人民代表大会常务委员会主任会议同意，交市人民政府"⟩
theorem rule_f5f90def05f0_26 (e : Evidence) :
    review check_f5f90def05f0_26 e = .allowed ↔ established check_f5f90def05f0_26 e :=
  established_iff check_f5f90def05f0_26 e
example : tests check_f5f90def05f0_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第四十二条（节选）　不适宜产权调换的，可以实行货币补偿，货币补偿金额的百分之五十补偿给使用权人，百分之五十补偿给国有拨用房产管理人。
许可条件与完整事项
-/
def check_8504fb5c92d5_42 : Rule := ⟨.may, some "不适宜产权调换的", none, .none, "实行货币补偿，货币补偿金额的百分之五十补偿给使用权人，百分之五十补偿给国有拨用房产管理人"⟩
theorem rule_8504fb5c92d5_42 (e : Evidence) :
    review check_8504fb5c92d5_42 e = .allowed ↔ established check_8504fb5c92d5_42 e :=
  established_iff check_8504fb5c92d5_42 e
example : tests check_8504fb5c92d5_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e6aea71ce
原文节选
第十五条（节选）　在市人民代表大会常务委员会会议期间，常务委员会组成人员可以就国民经济和社会发展计划执行中的有关问题提出询问，受询问的市人民政府及有关部门须在会议期间给予说明；
许可条件与完整事项
-/
def check_23b58d4111ba_15 : Rule := ⟨.may, some "在市人民代表大会常务委员会会议期间", some "常务委员会组成人员", .none, "就国民经济和社会发展计划执行中的有关问题提出询问，受询问的市人民政府及有关部门须在会议期间给予说明"⟩
theorem rule_23b58d4111ba_15 (e : Evidence) :
    review check_23b58d4111ba_15 e = .allowed ↔ established check_23b58d4111ba_15 e :=
  established_iff check_23b58d4111ba_15 e
example : tests check_23b58d4111ba_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第八条（节选）　地方立法规划在执行过程中，市人民代表大会常务委员会主任会议可以根据工作实际，对立法规划设定的项目作出适当调整。
许可条件与依据
-/
def check_e18200e5f990_8 : Rule := ⟨.may, some "地方立法规划在执行过程中", some "市人民代表大会常务委员会主任会议", .basis "根据工作实际", "对立法规划设定的项目作出适当调整"⟩
theorem rule_e18200e5f990_8 (e : Evidence) :
    review check_e18200e5f990_8 e = .allowed ↔ established check_e18200e5f990_8 e :=
  established_iff check_e18200e5f990_8 e
example : tests check_e18200e5f990_8 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第十一条（节选）　市人民代表大会常务委员会主任会议根据实际情况，可以对年度立法计划作出调整。
许可条件与完整事项
-/
def check_e18200e5f990_11 : Rule := ⟨.may, some "市人民代表大会常务委员会主任会议根据实际情况", none, .none, "对年度立法计划作出调整"⟩
theorem rule_e18200e5f990_11 (e : Evidence) :
    review check_e18200e5f990_11 e = .allowed ↔ established check_e18200e5f990_11 e :=
  established_iff check_e18200e5f990_11 e
example : tests check_e18200e5f990_11 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第五十条（节选）　市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县级的人民代表大会常务委员会可以向市人民代表大会常务委员会提出对地方性法规解释的要求。
许可条件与完整事项
-/
def check_e18200e5f990_50 : Rule := ⟨.may, none, some "市人民政府、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及各县级的人民代表大会常务委员会", .none, "向市人民代表大会常务委员会提出对地方性法规解释的要求"⟩
theorem rule_e18200e5f990_50 (e : Evidence) :
    review check_e18200e5f990_50 e = .allowed ↔ established check_e18200e5f990_50 e :=
  established_iff check_e18200e5f990_50 e
example : tests check_e18200e5f990_50 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第六十四条（节选）　市人民政府可以根据《中华人民共和国立法法》及有关的法律、行政法规和省地方性法规、本市的地方性法规，制定规章。
许可条件与完整事项
-/
def check_e18200e5f990_64 : Rule := ⟨.may, none, some "市人民政府", .none, "根据《中华人民共和国立法法》及有关的法律、行政法规和省地方性法规、本市的地方性法规，制定规章"⟩
theorem rule_e18200e5f990_64 (e : Evidence) :
    review check_e18200e5f990_64 e = .allowed ↔ established check_e18200e5f990_64 e :=
  established_iff check_e18200e5f990_64 e
example : tests check_e18200e5f990_64 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e6608f4fa5
原文节选
第六十六条（节选）　地方性法规根据内容需要，可以分编、章、节、条、款、项、目。
许可条件与完整事项
-/
def check_e18200e5f990_66 : Rule := ⟨.may, some "地方性法规根据内容需要", none, .none, "分编、章、节、条、款、项、目"⟩
theorem rule_e18200e5f990_66 (e : Evidence) :
    review check_e18200e5f990_66 e = .allowed ↔ established check_e18200e5f990_66 e :=
  established_iff check_e18200e5f990_66 e
example : tests check_e18200e5f990_66 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第二十条（节选）　对房屋权属登记有异议的，利害关系人可以在征询异议公告规定的期限内，向登记机关提出书面异议书和有关证据。
许可条件与完整事项
-/
def check_eb81c31c59b4_20 : Rule := ⟨.may, some "对房屋权属登记有异议的", some "利害关系人", .none, "在征询异议公告规定的期限内，向登记机关提出书面异议书和有关证据"⟩
theorem rule_eb81c31c59b4_20 (e : Evidence) :
    review check_eb81c31c59b4_20 e = .allowed ↔ established check_eb81c31c59b4_20 e :=
  established_iff check_eb81c31c59b4_20 e
example : tests check_eb81c31c59b4_20 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824be93670a
原文节选
第三十一条（节选）　市、县（市）区人民政府可以设立民办教育专项资金，用于资助民办学校的发展、奖励有突出贡献的集体和个人。
许可条件与完整事项
-/
def check_a3f4c0a03ef0_31 : Rule := ⟨.may, none, some "市、县（市）区人民政府", .none, "设立民办教育专项资金，用于资助民办学校的发展、奖励有突出贡献的集体和个人"⟩
theorem rule_a3f4c0a03ef0_31 (e : Evidence) :
    review check_a3f4c0a03ef0_31 e = .allowed ↔ established check_a3f4c0a03ef0_31 e :=
  established_iff check_a3f4c0a03ef0_31 e
example : tests check_a3f4c0a03ef0_31 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第十四条（节选）　农业科学技术组织可以通过技术转让、技术服务、技术入股等形式，提供有偿服务，取得合法收益。
许可条件与方式
-/
def check_86bf61c1e355_14 : Rule := ⟨.may, none, some "农业科学技术组织", .method "通过技术转让、技术服务、技术入股等形式", "提供有偿服务，取得合法收益"⟩
theorem rule_86bf61c1e355_14 (e : Evidence) :
    review check_86bf61c1e355_14 e = .allowed ↔ established check_86bf61c1e355_14 e :=
  established_iff check_86bf61c1e355_14 e
example : tests check_86bf61c1e355_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
