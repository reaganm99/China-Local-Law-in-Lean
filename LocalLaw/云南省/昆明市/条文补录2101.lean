import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第十七条（节选）　有关委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_ad2f08168a05_17 : Rule := ⟨.may, some "有关委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_ad2f08168a05_17 (e : Evidence) :
    review check_ad2f08168a05_17 e = .allowed ↔ established check_ad2f08168a05_17 e :=
  established_iff check_ad2f08168a05_17 e
example : tests check_ad2f08168a05_17 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第二十七条（节选）　有关委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_ad2f08168a05_27 : Rule := ⟨.may, some "有关委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_ad2f08168a05_27 (e : Evidence) :
    review check_ad2f08168a05_27 e = .allowed ↔ established check_ad2f08168a05_27 e :=
  established_iff check_ad2f08168a05_27 e
example : tests check_ad2f08168a05_27 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第十二条（节选）　代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_2a43a59234a9_12 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组"⟩
theorem rule_2a43a59234a9_12 (e : Evidence) :
    review check_2a43a59234a9_12 e = .allowed ↔ established check_2a43a59234a9_12 e :=
  established_iff check_2a43a59234a9_12 e
example : tests check_2a43a59234a9_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第二十一条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_2a43a59234a9_21 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_2a43a59234a9_21 (e : Evidence) :
    review check_2a43a59234a9_21 e = .allowed ↔ established check_2a43a59234a9_21 e :=
  established_iff check_2a43a59234a9_21 e
example : tests check_2a43a59234a9_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第二十六条（节选）　市人民代表大会全体会议可以设旁听席。
许可条件与完整事项
-/
def check_2a43a59234a9_26 : Rule := ⟨.may, none, some "市人民代表大会全体会议", .none, "设旁听席"⟩
theorem rule_2a43a59234a9_26 (e : Evidence) :
    review check_2a43a59234a9_26 e = .allowed ↔ established check_2a43a59234a9_26 e :=
  established_iff check_2a43a59234a9_26 e
example : tests check_2a43a59234a9_26 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《昆明市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171e802c78c0f6d
原文节选
第八条（节选）　市、县（市、区）人民政府可以通过购买服务等多种渠道和方式，对历史文化名镇、历史文化名村、历史村镇、历史文化街区、历史地段、历史建筑、传统风貌建筑等实施日常保护和管理。
许可条件与方式
-/
def check_1fb030bb8a9d_8 : Rule := ⟨.may, none, some "市、县（市、区）人民政府", .method "通过购买服务等多种渠道和方式", "对历史文化名镇、历史文化名村、历史村镇、历史文化街区、历史地段、历史建筑、传统风貌建筑等实施日常保护和管理"⟩
theorem rule_1fb030bb8a9d_8 (e : Evidence) :
    review check_1fb030bb8a9d_8 e = .allowed ↔ established check_1fb030bb8a9d_8 e :=
  established_iff check_1fb030bb8a9d_8 e
example : tests check_1fb030bb8a9d_8 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第三十三条（节选）　因生产、交通事故、自然灾害致使树木折断、倾斜、倒伏可能危及管线、交通、建（构）筑物及人身安全时，有关单位可以先行采取处理措施，并及时报告县（市、区）绿化行政管理部门和绿地管理单位。
许可条件与完整事项
-/
def check_9068056a7dfd_33 : Rule := ⟨.may, some "因生产、交通事故、自然灾害致使树木折断、倾斜、倒伏可能危及管线、交通、建（构）筑物及人身安全时", some "有关单位", .none, "先行采取处理措施，并及时报告县（市、区）绿化行政管理部门和绿地管理单位"⟩
theorem rule_9068056a7dfd_33 (e : Evidence) :
    review check_9068056a7dfd_33 e = .allowed ↔ established check_9068056a7dfd_33 e :=
  established_iff check_9068056a7dfd_33 e
example : tests check_9068056a7dfd_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《昆明市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857a7ba0602864
原文节选
第六条（节选）　负有安全生产监督管理职责的部门可以通过购买服务方式，聘请具备相应资质的单位、专业技术人员，参与安全生产监督检查、事故隐患排查治理等工作。
许可条件与方式
-/
def check_805215e0c397_6 : Rule := ⟨.may, none, some "负有安全生产监督管理职责的部门", .method "通过购买服务方式", "聘请具备相应资质的单位、专业技术人员，参与安全生产监督检查、事故隐患排查治理等工作"⟩
theorem rule_805215e0c397_6 (e : Evidence) :
    review check_805215e0c397_6 e = .allowed ↔ established check_805215e0c397_6 e :=
  established_iff check_805215e0c397_6 e
example : tests check_805215e0c397_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《昆明市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7e17916d8
原文节选
第十二条（节选）　工会可以选派工会劳动法律监督员协助劳动保障行政部门做好劳动监察工作。
许可条件与完整事项
-/
def check_34dc228e38ec_12 : Rule := ⟨.may, none, some "工会", .none, "选派工会劳动法律监督员协助劳动保障行政部门做好劳动监察工作"⟩
theorem rule_34dc228e38ec_12 (e : Evidence) :
    review check_34dc228e38ec_12 e = .allowed ↔ established check_34dc228e38ec_12 e :=
  established_iff check_34dc228e38ec_12 e
example : tests check_34dc228e38ec_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《昆明市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f13e473103
原文节选
第三十条（节选）　文物收藏单位以外的公民、法人和其他组织可以依法收藏文物。
许可条件与完整事项
-/
def check_1205c19a06f3_30 : Rule := ⟨.may, none, some "文物收藏单位以外的公民、法人和其他组织", .none, "依法收藏文物"⟩
theorem rule_1205c19a06f3_30 (e : Evidence) :
    review check_1205c19a06f3_30 e = .allowed ↔ established check_1205c19a06f3_30 e :=
  established_iff check_1205c19a06f3_30 e
example : tests check_1205c19a06f3_30 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第二十条（节选）　石寨山大遗址保护管理机构可以联合高等院校、科研机构和专家学者等开展石寨山大遗址相关的科学研究、学术交流、跨区域交流合作，加强石寨山大遗址价值阐释，积极开展面向南亚和东南亚地区的双边、多边文物保护合作交流活动。
许可条件与完整事项
-/
def check_f78206499c73_20 : Rule := ⟨.may, none, some "石寨山大遗址保护管理机构", .none, "联合高等院校、科研机构和专家学者等开展石寨山大遗址相关的科学研究、学术交流、跨区域交流合作，加强石寨山大遗址价值阐释，积极开展面向南亚和东南亚地区的双边、多边文物保护合作交流活动"⟩
theorem rule_f78206499c73_20 (e : Evidence) :
    review check_f78206499c73_20 e = .allowed ↔ established check_f78206499c73_20 e :=
  established_iff check_f78206499c73_20 e
example : tests check_f78206499c73_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
