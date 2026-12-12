import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文节选
第七条（节选）　村民会议可以将乡村公共基础设施维护、历史文化遗产保护与传承、人居环境治理、危险房屋解危治理、饮用水水源保护等内容纳入村规民约。
许可条件与完整事项
-/
def check_b5495c42a799_7 : Rule := ⟨.may, none, some "村民会议", .none, "将乡村公共基础设施维护、历史文化遗产保护与传承、人居环境治理、危险房屋解危治理、饮用水水源保护等内容纳入村规民约"⟩
theorem rule_b5495c42a799_7 (e : Evidence) :
    review check_b5495c42a799_7 e = .allowed ↔ established check_b5495c42a799_7 e :=
  established_iff check_b5495c42a799_7 e
example : tests check_b5495c42a799_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文节选
第二十四条（节选）　其他公园经市人民政府批准，可以实行收费游园。
许可条件与完整事项
-/
def check_f8c0ebd8656b_24 : Rule := ⟨.may, some "其他公园经市人民政府批准", none, .none, "实行收费游园"⟩
theorem rule_f8c0ebd8656b_24 (e : Evidence) :
    review check_f8c0ebd8656b_24 e = .allowed ↔ established check_f8c0ebd8656b_24 e :=
  established_iff check_f8c0ebd8656b_24 e
example : tests check_f8c0ebd8656b_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文节选
第二十七条（节选）　区、县（市）人民政府可以根据本行政区域农村公路实际情况，决定由区、县（市）公路管理机构组织实施乡道、村道的养护工作。
许可条件与依据
-/
def check_70255d153d62_27 : Rule := ⟨.may, none, some "区、县（市）人民政府", .basis "根据本行政区域农村公路实际情况", "决定由区、县（市）公路管理机构组织实施乡道、村道的养护工作"⟩
theorem rule_70255d153d62_27 (e : Evidence) :
    review check_70255d153d62_27 e = .allowed ↔ established check_70255d153d62_27 e :=
  established_iff check_70255d153d62_27 e
example : tests check_70255d153d62_27 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《杭州市大运河世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f7dc0a9b57ae
原文节选
第二十五条（节选）　大运河遗产综合保护部门根据大运河遗产保护需要，可以制定水工设施、航运设施、市政设施维护管理规范。
许可条件与完整事项
-/
def check_51c721a75d5f_25 : Rule := ⟨.may, some "大运河遗产综合保护部门根据大运河遗产保护需要", none, .none, "制定水工设施、航运设施、市政设施维护管理规范"⟩
theorem rule_51c721a75d5f_25 (e : Evidence) :
    review check_51c721a75d5f_25 e = .allowed ↔ established check_51c721a75d5f_25 e :=
  established_iff check_51c721a75d5f_25 e
example : tests check_51c721a75d5f_25 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第十八条（节选）　较大的居民小组可以增加一至二人参加。
许可条件与完整事项
-/
def check_ce621314ae84_18 : Rule := ⟨.may, none, some "较大的居民小组", .none, "增加一至二人参加"⟩
theorem rule_ce621314ae84_18 (e : Evidence) :
    review check_ce621314ae84_18 e = .allowed ↔ established check_ce621314ae84_18 e :=
  established_iff check_ce621314ae84_18 e
example : tests check_ce621314ae84_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第三十一条（节选）　经居民会议同意，可以从居民委员会的经济收入中给予居民委员会成员适当的生活补贴。
许可条件与完整事项
-/
def check_ce621314ae84_31 : Rule := ⟨.may, some "经居民会议同意", none, .none, "从居民委员会的经济收入中给予居民委员会成员适当的生活补贴"⟩
theorem rule_ce621314ae84_31 (e : Evidence) :
    review check_ce621314ae84_31 e = .allowed ↔ established check_ce621314ae84_31 e :=
  established_iff check_ce621314ae84_31 e
example : tests check_ce621314ae84_31 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《杭州市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7421b37bf
原文节选
第十七条（节选）　志愿服务组织可以根据志愿服务活动的需要，为参加志愿服务活动的志愿者办理相应的人身保险。
许可条件与依据
-/
def check_1798c800d825_17 : Rule := ⟨.may, none, some "志愿服务组织", .basis "根据志愿服务活动的需要", "为参加志愿服务活动的志愿者办理相应的人身保险"⟩
theorem rule_1798c800d825_17 (e : Evidence) :
    review check_1798c800d825_17 e = .allowed ↔ established check_1798c800d825_17 e :=
  established_iff check_1798c800d825_17 e
example : tests check_1798c800d825_17 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文节选
第六条（节选）　有关主管部门可以依托市智能网联车辆测试与应用管理服务平台，依法处理智能网联车辆道路测试、创新应用活动信息和有关基础设施信息，开展智能网联车辆道路测试、创新应用监督管理和应急处置。
许可条件与完整事项
-/
def check_c16ee67cd9bd_6 : Rule := ⟨.may, none, some "有关主管部门", .none, "依托市智能网联车辆测试与应用管理服务平台，依法处理智能网联车辆道路测试、创新应用活动信息和有关基础设施信息，开展智能网联车辆道路测试、创新应用监督管理和应急处置"⟩
theorem rule_c16ee67cd9bd_6 (e : Evidence) :
    review check_c16ee67cd9bd_6 e = .allowed ↔ established check_c16ee67cd9bd_6 e :=
  established_iff check_c16ee67cd9bd_6 e
example : tests check_c16ee67cd9bd_6 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《杭州市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944a93d2ab1637
原文节选
第三十条（节选）　节能服务机构可以根据国家、省和本市有关规定，享受财政扶持和融资服务等。
许可条件与依据
-/
def check_847d4b1e5572_30 : Rule := ⟨.may, none, some "节能服务机构", .basis "根据国家、省和本市有关规定", "享受财政扶持和融资服务等"⟩
theorem rule_847d4b1e5572_30 (e : Evidence) :
    review check_847d4b1e5572_30 e = .allowed ↔ established check_847d4b1e5572_30 e :=
  established_iff check_847d4b1e5572_30 e
example : tests check_847d4b1e5572_30 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文节选
第六条（节选）　司法行政部门根据工作需要，可以在适当地点设立法律援助站点，方便援助对象就近获得法律援助。
许可条件与完整事项
-/
def check_d8f27f9cc890_6 : Rule := ⟨.may, some "司法行政部门根据工作需要", none, .none, "在适当地点设立法律援助站点，方便援助对象就近获得法律援助"⟩
theorem rule_d8f27f9cc890_6 (e : Evidence) :
    review check_d8f27f9cc890_6 e = .allowed ↔ established check_d8f27f9cc890_6 e :=
  established_iff check_d8f27f9cc890_6 e
example : tests check_d8f27f9cc890_6 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第二十八条（节选）　业主委员会成员缺额的，可以从业主委员会候补成员中按照得票数依次递补，并向全体业主公示。
许可条件与完整事项
-/
def check_2b7f3803d975_28 : Rule := ⟨.may, some "业主委员会成员缺额的", none, .none, "从业主委员会候补成员中按照得票数依次递补，并向全体业主公示"⟩
theorem rule_2b7f3803d975_28 (e : Evidence) :
    review check_2b7f3803d975_28 e = .allowed ↔ established check_2b7f3803d975_28 e :=
  established_iff check_2b7f3803d975_28 e
example : tests check_2b7f3803d975_28 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第三十条（节选）　专门委员会审议地方性法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_5a09125f22fb_30 : Rule := ⟨.may, some "专门委员会审议地方性法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_5a09125f22fb_30 (e : Evidence) :
    review check_5a09125f22fb_30 e = .allowed ↔ established check_5a09125f22fb_30 e :=
  established_iff check_5a09125f22fb_30 e
example : tests check_5a09125f22fb_30 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第四十六条（节选）　市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前，可以将该法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见。
许可条件与完整事项
-/
def check_5a09125f22fb_46 : Rule := ⟨.may, some "市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案三十日前", none, .none, "将该法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见"⟩
theorem rule_5a09125f22fb_46 (e : Evidence) :
    review check_5a09125f22fb_46 e = .allowed ↔ established check_5a09125f22fb_46 e :=
  established_iff check_5a09125f22fb_46 e
example : tests check_5a09125f22fb_46 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第二十六条（节选）　市和区、县（市）人民政府根据旅游区、步行街区道路交通安全和观光游览等实际需要，可以在旅游区、步行街区内设置观光游览线路，供观光游览车辆行驶。
许可条件与完整事项
-/
def check_77762c64847f_26 : Rule := ⟨.may, some "市和区、县（市）人民政府根据旅游区、步行街区道路交通安全和观光游览等实际需要", none, .none, "在旅游区、步行街区内设置观光游览线路，供观光游览车辆行驶"⟩
theorem rule_77762c64847f_26 (e : Evidence) :
    review check_77762c64847f_26 e = .allowed ↔ established check_77762c64847f_26 e :=
  established_iff check_77762c64847f_26 e
example : tests check_77762c64847f_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第十五条（节选）　市人民政府可以根据保护景观环境、维持游览秩序等需要，对进入西湖文化景观遗产区内行驶的船舶、机动车辆进行限制。
许可条件与依据
-/
def check_e0a9b96423fb_15 : Rule := ⟨.may, none, some "市人民政府", .basis "根据保护景观环境、维持游览秩序等需要", "对进入西湖文化景观遗产区内行驶的船舶、机动车辆进行限制"⟩
theorem rule_e0a9b96423fb_15 (e : Evidence) :
    review check_e0a9b96423fb_15 e = .allowed ↔ established check_e0a9b96423fb_15 e :=
  established_iff check_e0a9b96423fb_15 e
example : tests check_e0a9b96423fb_15 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第四十三条（节选）　风景区管委会可以根据保护景物、景观以及安全、环境卫生方面的需要，对风景区内经营的商品、服务项目、食品加工方法以及使用的燃料、包装物等作出限制性规定。
许可条件与依据
-/
def check_c7039608f55f_43 : Rule := ⟨.may, none, some "风景区管委会", .basis "根据保护景物、景观以及安全、环境卫生方面的需要", "对风景区内经营的商品、服务项目、食品加工方法以及使用的燃料、包装物等作出限制性规定"⟩
theorem rule_c7039608f55f_43 (e : Evidence) :
    review check_c7039608f55f_43 e = .allowed ↔ established check_c7039608f55f_43 e :=
  established_iff check_c7039608f55f_43 e
example : tests check_c7039608f55f_43 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第十条（节选）　保护区管理机构因开展保护巡查、科研监测、科普宣教、防灾减灾等工作需要，可以依法修筑天目山保护区规划中明确的设施。
许可条件与完整事项
-/
def check_8ae7a8bb0dd5_10 : Rule := ⟨.may, some "保护区管理机构因开展保护巡查、科研监测、科普宣教、防灾减灾等工作需要", none, .none, "依法修筑天目山保护区规划中明确的设施"⟩
theorem rule_8ae7a8bb0dd5_10 (e : Evidence) :
    review check_8ae7a8bb0dd5_10 e = .allowed ↔ established check_8ae7a8bb0dd5_10 e :=
  established_iff check_8ae7a8bb0dd5_10 e
example : tests check_8ae7a8bb0dd5_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《浙江天目山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191ef8234e60136
原文节选
第三十四条（节选）　法律规定的机关和有关组织可以对破坏天目山保护区生态环境和资源保护等损害社会公共利益行为依法提起公益诉讼。
许可条件与完整事项
-/
def check_8ae7a8bb0dd5_34 : Rule := ⟨.may, none, some "法律规定的机关和有关组织", .none, "对破坏天目山保护区生态环境和资源保护等损害社会公共利益行为依法提起公益诉讼"⟩
theorem rule_8ae7a8bb0dd5_34 (e : Evidence) :
    review check_8ae7a8bb0dd5_34 e = .allowed ↔ established check_8ae7a8bb0dd5_34 e :=
  established_iff check_8ae7a8bb0dd5_34 e
example : tests check_8ae7a8bb0dd5_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
