import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第三十二条（节选）　市人大有关专门委员会、常委会有关工作机构可以通过开展专题调研、组织集中视察、召开专题会议、纳入监督工作等方式，加强对重点督办的代表建议、批评和意见的督促办理。
许可条件与方式
-/
def check_f8b6c7fc22d6_32 : Rule := ⟨.may, none, some "市人大有关专门委员会、常委会有关工作机构", .method "通过开展专题调研、组织集中视察、召开专题会议、纳入监督工作等方式", "加强对重点督办的代表建议、批评和意见的督促办理"⟩
theorem rule_f8b6c7fc22d6_32 (e : Evidence) :
    review check_f8b6c7fc22d6_32 e = .allowed ↔ established check_f8b6c7fc22d6_32 e :=
  established_iff check_f8b6c7fc22d6_32 e
example : tests check_f8b6c7fc22d6_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第三十九条（节选）　根据需要，可以要求有关机关、组织派有关负责人说明情况。
许可条件与完整事项
-/
def check_1da5582e4105_39 : Rule := ⟨.may, some "根据需要", none, .none, "要求有关机关、组织派有关负责人说明情况"⟩
theorem rule_1da5582e4105_39 (e : Evidence) :
    review check_1da5582e4105_39 e = .allowed ↔ established check_1da5582e4105_39 e :=
  established_iff check_1da5582e4105_39 e
example : tests check_1da5582e4105_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第六十五条（节选）　常务委员会可以根据需要，组织对相关法规开展执法检查。
许可条件与完整事项
-/
def check_1da5582e4105_65 : Rule := ⟨.may, none, some "常务委员会", .none, "根据需要，组织对相关法规开展执法检查"⟩
theorem rule_1da5582e4105_65 (e : Evidence) :
    review check_1da5582e4105_65 e = .allowed ↔ established check_1da5582e4105_65 e :=
  established_iff check_1da5582e4105_65 e
example : tests check_1da5582e4105_65 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第六十八条（节选）　常务委员会可以设立立法基地、聘请立法咨询专家，为地方立法提供智力支持和咨询服务。
许可条件与完整事项
-/
def check_1da5582e4105_68 : Rule := ⟨.may, none, some "常务委员会", .none, "设立立法基地、聘请立法咨询专家，为地方立法提供智力支持和咨询服务"⟩
theorem rule_1da5582e4105_68 (e : Evidence) :
    review check_1da5582e4105_68 e = .allowed ↔ established check_1da5582e4105_68 e :=
  established_iff check_1da5582e4105_68 e
example : tests check_1da5582e4105_68 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
原文节选
第九条（节选）　市、区人民政府根据教育督导工作的需要，可以聘任兼职督学、特约督学。
许可条件与完整事项
-/
def check_1a50c49f72fd_9 : Rule := ⟨.may, some "市、区人民政府根据教育督导工作的需要", none, .none, "聘任兼职督学、特约督学"⟩
theorem rule_1a50c49f72fd_9 (e : Evidence) :
    review check_1a50c49f72fd_9 e = .allowed ↔ established check_1a50c49f72fd_9 e :=
  established_iff check_1a50c49f72fd_9 e
example : tests check_1a50c49f72fd_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第十五条（节选）　海事机构有权根据交通组织的实际情况对航行计划予以调整、变更，并及时通知港口行政管理部门。
行使条件与完整事项
-/
def check_476dde04e2fc_15 : Rule := ⟨.right, none, some "海事机构", .none, "根据交通组织的实际情况对航行计划予以调整、变更，并及时通知港口行政管理部门"⟩
theorem rule_476dde04e2fc_15 (e : Evidence) :
    review check_476dde04e2fc_15 e = .entitled ↔ established check_476dde04e2fc_15 e :=
  established_iff check_476dde04e2fc_15 e
example : tests check_476dde04e2fc_15 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第五十七条（节选）　公民有权对生态环境公益诉讼工作提出意见，对人民检察院、有关行政机关提起生态环境公益诉讼情况进行监督。
行使条件与完整事项
-/
def check_993539fdd7ec_57 : Rule := ⟨.right, none, some "公民", .none, "对生态环境公益诉讼工作提出意见，对人民检察院、有关行政机关提起生态环境公益诉讼情况进行监督"⟩
theorem rule_993539fdd7ec_57 (e : Evidence) :
    review check_993539fdd7ec_57 e = .entitled ↔ established check_993539fdd7ec_57 e :=
  established_iff check_993539fdd7ec_57 e
example : tests check_993539fdd7ec_57 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第十条（节选）　建设行政主管部门可以委托建设工程质量监督机构，对建设施工过程中建筑节能标准执行情况进行监督检查。
许可条件与完整事项
-/
def check_ea9fad361c4a_10 : Rule := ⟨.may, none, some "建设行政主管部门", .none, "委托建设工程质量监督机构，对建设施工过程中建筑节能标准执行情况进行监督检查"⟩
theorem rule_ea9fad361c4a_10 (e : Evidence) :
    review check_ea9fad361c4a_10 e = .allowed ↔ established check_ea9fad361c4a_10 e :=
  established_iff check_ea9fad361c4a_10 e
example : tests check_ea9fad361c4a_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
