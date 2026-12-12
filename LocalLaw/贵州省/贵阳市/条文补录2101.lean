import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《贵阳市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288abb2f4173
原文节选
第十六条（节选）　常务委员会根据情况，可以组织重大事项决定、决议执行情况的检查，向常务委员会会议提出报告。
许可条件与完整事项
-/
def check_632d27a5ca05_16 : Rule := ⟨.may, some "常务委员会根据情况", none, .none, "组织重大事项决定、决议执行情况的检查，向常务委员会会议提出报告"⟩
theorem rule_632d27a5ca05_16 (e : Evidence) :
    review check_632d27a5ca05_16 e = .allowed ↔ established check_632d27a5ca05_16 e :=
  established_iff check_632d27a5ca05_16 e
example : tests check_632d27a5ca05_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵阳市人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2603f713f
原文节选
第十六条（节选）　经各方当事人同意，人民法院、行政机关可以将其受理的民间纠纷委托人民调解委员会进行调解。
许可条件与完整事项
-/
def check_619a5241e8c3_16 : Rule := ⟨.may, some "经各方当事人同意", some "人民法院、行政机关", .none, "将其受理的民间纠纷委托人民调解委员会进行调解"⟩
theorem rule_619a5241e8c3_16 (e : Evidence) :
    review check_619a5241e8c3_16 e = .allowed ↔ established check_619a5241e8c3_16 e :=
  established_iff check_619a5241e8c3_16 e
example : tests check_619a5241e8c3_16 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵阳市健康医疗大数据应用发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d4510f76a0
原文节选
第八条（节选）　卫生健康主管部门根据需要，可以通过依法委托、购买服务、协议合作等方式建设、管理、运行和维护市级平台。
许可条件与完整事项
-/
def check_704c7a13bc7c_8 : Rule := ⟨.may, some "卫生健康主管部门根据需要", none, .none, "通过依法委托、购买服务、协议合作等方式建设、管理、运行和维护市级平台"⟩
theorem rule_704c7a13bc7c_8 (e : Evidence) :
    review check_704c7a13bc7c_8 e = .allowed ↔ established check_704c7a13bc7c_8 e :=
  established_iff check_704c7a13bc7c_8 e
example : tests check_704c7a13bc7c_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第十四条（节选）　专门委员会审议时，可以邀请提案人列席会议，发表意见。
许可条件与完整事项
-/
def check_01f462d4213f_14 : Rule := ⟨.may, some "专门委员会审议时", none, .none, "邀请提案人列席会议，发表意见"⟩
theorem rule_01f462d4213f_14 (e : Evidence) :
    review check_01f462d4213f_14 e = .allowed ↔ established check_01f462d4213f_14 e :=
  established_iff check_01f462d4213f_14 e
example : tests check_01f462d4213f_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第四十二条（节选）　毗邻城市轨道交通站点的商业项目需要与城市轨道交通出入口连接的，城市轨道交通运营单位可以根据接口工程实施条件、运营管理要求收取接口费，并纳入综合开发收益。
许可条件与完整事项
-/
def check_eb030e4753ed_42 : Rule := ⟨.may, some "毗邻城市轨道交通站点的商业项目需要与城市轨道交通出入口连接的", some "城市轨道交通运营单位", .none, "根据接口工程实施条件、运营管理要求收取接口费，并纳入综合开发收益"⟩
theorem rule_eb030e4753ed_42 (e : Evidence) :
    review check_eb030e4753ed_42 e = .allowed ↔ established check_eb030e4753ed_42 e :=
  established_iff check_eb030e4753ed_42 e
example : tests check_eb030e4753ed_42 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第十九条（节选）　再生资源回收经营者可以通过电话、互联网等形式与居民、企业建立信息互动，采取上门回收、流动回收、固定地点回收等方式，实现便民、快捷的回收服务。
许可条件与完整事项
-/
def check_2e9920133357_19 : Rule := ⟨.may, none, some "再生资源回收经营者", .none, "通过电话、互联网等形式与居民、企业建立信息互动，采取上门回收、流动回收、固定地点回收等方式，实现便民、快捷的回收服务"⟩
theorem rule_2e9920133357_19 (e : Evidence) :
    review check_2e9920133357_19 e = .allowed ↔ established check_2e9920133357_19 e :=
  established_iff check_2e9920133357_19 e
example : tests check_2e9920133357_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第三十六条（节选）　法律规定的机关和有关组织可以对污染环境、破坏资源等损害社会公共利益的行为提起诉讼，要求有关责任主体承担停止侵害、排除妨碍、消除危险、恢复原状和赔偿损失等责任。
许可条件与完整事项
-/
def check_870b444ca203_36 : Rule := ⟨.may, none, some "法律规定的机关和有关组织", .none, "对污染环境、破坏资源等损害社会公共利益的行为提起诉讼，要求有关责任主体承担停止侵害、排除妨碍、消除危险、恢复原状和赔偿损失等责任"⟩
theorem rule_870b444ca203_36 (e : Evidence) :
    review check_870b444ca203_36 e = .allowed ↔ established check_870b444ca203_36 e :=
  established_iff check_870b444ca203_36 e
example : tests check_870b444ca203_36 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵阳市志愿服务保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf2835796cbe
原文节选
第九条（节选）　各级人民政府及其有关部门可以依法通过购买服务等方式，支持志愿服务组织承接济困解难、扶弱助残、扶老爱幼、救灾救援、卫生健康、支教助学、文化惠民、生态保护、社区治理及其他领域的公共服务项目，支持志愿服务运营管理。
许可条件与完整事项
-/
def check_ef55b5288561_9 : Rule := ⟨.may, none, some "各级人民政府及其有关部门", .none, "依法通过购买服务等方式，支持志愿服务组织承接济困解难、扶弱助残、扶老爱幼、救灾救援、卫生健康、支教助学、文化惠民、生态保护、社区治理及其他领域的公共服务项目，支持志愿服务运营管理"⟩
theorem rule_ef55b5288561_9 (e : Evidence) :
    review check_ef55b5288561_9 e = .allowed ↔ established check_ef55b5288561_9 e :=
  established_iff check_ef55b5288561_9 e
example : tests check_ef55b5288561_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵阳市志愿服务保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf2835796cbe
原文节选
第十条（节选）　有条件的机关、事业单位、人民团体、群众团体、国有企业可以为志愿者、志愿服务组织和提供志愿服务的其他组织开展志愿服务活动提供场所和其他便利条件。
许可条件与完整事项
-/
def check_ef55b5288561_10 : Rule := ⟨.may, none, some "有条件的机关、事业单位、人民团体、群众团体、国有企业", .none, "为志愿者、志愿服务组织和提供志愿服务的其他组织开展志愿服务活动提供场所和其他便利条件"⟩
theorem rule_ef55b5288561_10 (e : Evidence) :
    review check_ef55b5288561_10 e = .allowed ↔ established check_ef55b5288561_10 e :=
  established_iff check_ef55b5288561_10 e
example : tests check_ef55b5288561_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵阳市推进全民健身规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d86540f2777
原文节选
第十三条（节选）　基层自治组织、体育社会组织可以通过自办、与其他组织合作等方式，组织开展全民健身活动。
许可条件与方式
-/
def check_1ff56ce39906_13 : Rule := ⟨.may, none, some "基层自治组织、体育社会组织", .method "通过自办、与其他组织合作等方式", "组织开展全民健身活动"⟩
theorem rule_1ff56ce39906_13 (e : Evidence) :
    review check_1ff56ce39906_13 e = .allowed ↔ established check_1ff56ce39906_13 e :=
  established_iff check_1ff56ce39906_13 e
example : tests check_1ff56ce39906_13 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第九条（节选）　云岩区、南明区、观山湖区以外的企业事业单位、乡（镇）人民政府、街道办事处和村（居）民委员会在征得周边居民同意后，可以利用空闲场地设立公益性、自助式的非营利性治丧活动场所，为单位职工、辖区居民提供集中治丧服务。
许可条件与完整事项
-/
def check_db227fe0cec8_9 : Rule := ⟨.may, some "云岩区、南明区、观山湖区以外的企业事业单位、乡（镇）人民政府、街道办事处和村（居）民委员会在征得周边居民同意后", none, .none, "利用空闲场地设立公益性、自助式的非营利性治丧活动场所，为单位职工、辖区居民提供集中治丧服务"⟩
theorem rule_db227fe0cec8_9 (e : Evidence) :
    review check_db227fe0cec8_9 e = .allowed ↔ established check_db227fe0cec8_9 e :=
  established_iff check_db227fe0cec8_9 e
example : tests check_db227fe0cec8_9 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵阳市物业管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128892bcc4020
原文节选
第十条（节选）　业主可以给予业主委员会主任、副主任必要的报酬，具体数额由业主大会确定。
许可条件与完整事项
-/
def check_749d199b07f2_10 : Rule := ⟨.may, none, some "业主", .none, "给予业主委员会主任、副主任必要的报酬，具体数额由业主大会确定"⟩
theorem rule_749d199b07f2_10 (e : Evidence) :
    review check_749d199b07f2_10 e = .allowed ↔ established check_749d199b07f2_10 e :=
  established_iff check_749d199b07f2_10 e
example : tests check_749d199b07f2_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第八条（节选）　县级以上人民政府根据实际需要，可以组织编制生态林业发展规划、绿地系统规划、山体保护利用规划等绿化专项规划。
许可条件与完整事项
-/
def check_43158a6b936e_8 : Rule := ⟨.may, some "县级以上人民政府根据实际需要", none, .none, "组织编制生态林业发展规划、绿地系统规划、山体保护利用规划等绿化专项规划"⟩
theorem rule_43158a6b936e_8 (e : Evidence) :
    review check_43158a6b936e_8 e = .allowed ↔ established check_43158a6b936e_8 e :=
  established_iff check_43158a6b936e_8 e
example : tests check_43158a6b936e_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第十四条（节选）　街道办事处可以通过购买服务、公益创投、补贴奖励、资源支持、专项扶持、项目承接、人员培训、活动场地费用减免等方式，鼓励、引导社会力量参与辖区的服务管理和社会治理。
许可条件与方式
-/
def check_84d00649208b_14 : Rule := ⟨.may, none, some "街道办事处", .method "通过购买服务、公益创投、补贴奖励、资源支持、专项扶持、项目承接、人员培训、活动场地费用减免等方式", "鼓励、引导社会力量参与辖区的服务管理和社会治理"⟩
theorem rule_84d00649208b_14 (e : Evidence) :
    review check_84d00649208b_14 e = .allowed ↔ established check_84d00649208b_14 e :=
  established_iff check_84d00649208b_14 e
example : tests check_84d00649208b_14 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《贵阳市违法建设查处规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f01454d04fed
原文节选
第十条（节选）　综合行政执法部门、乡镇人民政府可以利用遥感监测、航拍、电子监控等技术措施，调查、收集、固定违法建设的有关证据。
许可条件与完整事项
-/
def check_00a22f5ba829_10 : Rule := ⟨.may, none, some "综合行政执法部门、乡镇人民政府", .none, "利用遥感监测、航拍、电子监控等技术措施，调查、收集、固定违法建设的有关证据"⟩
theorem rule_00a22f5ba829_10 (e : Evidence) :
    review check_00a22f5ba829_10 e = .allowed ↔ established check_00a22f5ba829_10 e :=
  established_iff check_00a22f5ba829_10 e
example : tests check_00a22f5ba829_10 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
