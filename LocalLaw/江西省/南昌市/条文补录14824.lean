import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第八条（节选）　市人民代表大会会议举行前，代表按照选举单位组成代表团。
指定事件之前的办理记录
-/
def check_04048ecbfdd0_8 : Rule :=
  ⟨"市人民代表大会会议举行", "代表按照选举单位组成代表团", .before⟩
theorem rule_04048ecbfdd0_8 (e : Evidence) :
    recordedInPhase check_04048ecbfdd0_8 e = true ↔ e.sameCase = true ∧
    e.context check_04048ecbfdd0_8.anchor = .yes ∧ e.occurrence check_04048ecbfdd0_8.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_04048ecbfdd0_8.mode e = true :=
  timing_iff check_04048ecbfdd0_8 e
example : tests check_04048ecbfdd0_8 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第九条（节选）　市人民代表大会预备会议举行前，代表团全体会议审议市人民代表大会常务委员会提出的主席团和秘书长名单草案、会议议程草案以及有关会议的其他准备事项，提出意见。
指定事件之前的办理记录
-/
def check_04048ecbfdd0_9 : Rule :=
  ⟨"市人民代表大会预备会议举行", "代表团全体会议审议市人民代表大会常务委员会提出的主席团和秘书长名单草案、会议议程草案以及有关会议的其他准备事项，提出意见", .before⟩
theorem rule_04048ecbfdd0_9 (e : Evidence) :
    recordedInPhase check_04048ecbfdd0_9 e = true ↔ e.sameCase = true ∧
    e.context check_04048ecbfdd0_9.anchor = .yes ∧ e.occurrence check_04048ecbfdd0_9.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_04048ecbfdd0_9.mode e = true :=
  timing_iff check_04048ecbfdd0_9 e
example : tests check_04048ecbfdd0_9 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第十条（节选）　市人民代表大会会议举行前，召开预备会议，选举主席团和秘书长，通过会议议程以及会议其他准备事项的决定。
指定事件之前的办理记录
-/
def check_04048ecbfdd0_10 : Rule :=
  ⟨"市人民代表大会会议举行", "召开预备会议，选举主席团和秘书长，通过会议议程以及会议其他准备事项的决定", .before⟩
theorem rule_04048ecbfdd0_10 (e : Evidence) :
    recordedInPhase check_04048ecbfdd0_10 e = true ↔ e.sameCase = true ∧
    e.context check_04048ecbfdd0_10.anchor = .yes ∧ e.occurrence check_04048ecbfdd0_10.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_04048ecbfdd0_10.mode e = true :=
  timing_iff check_04048ecbfdd0_10 e
example : tests check_04048ecbfdd0_10 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第三十二条（节选）　市人民代表大会每年举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出的工作报告，经各代表团审议后，有关机关应当根据代表的意见进行补充、修改。
指定事件之后的办理记录
-/
def check_04048ecbfdd0_32 : Rule :=
  ⟨"市人民代表大会每年举行会议的时候，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出的工作报告，经各代表团审议", "有关机关应当根据代表的意见进行补充、修改", .after⟩
theorem rule_04048ecbfdd0_32 (e : Evidence) :
    recordedInPhase check_04048ecbfdd0_32 e = true ↔ e.sameCase = true ∧
    e.context check_04048ecbfdd0_32.anchor = .yes ∧ e.occurrence check_04048ecbfdd0_32.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_04048ecbfdd0_32.mode e = true :=
  timing_iff check_04048ecbfdd0_32 e
example : tests check_04048ecbfdd0_32 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第五十五条（节选）　市人民代表大会闭会期间，市人民政府市长、市中级人民法院院长、市人民检察院检察长缺位的时候，由市人民代表大会常务委员会从市人民政府副市长、市中级人民法院副院长、市人民检察院副检察长中决定代理人选，决定代理检察长必须报省人民检察院和省人民代表大会常务委员会备案。
活动期间的办理记录
-/
def check_04048ecbfdd0_55 : Rule :=
  ⟨"市人民代表大会闭会", "市人民政府市长、市中级人民法院院长、市人民检察院检察长缺位的时候，由市人民代表大会常务委员会从市人民政府副市长、市中级人民法院副院长、市人民检察院副检察长中决定代理人选，决定代理检察长必须报省人民检察院和省人民代表大会常务委员会备案", .within⟩
theorem rule_04048ecbfdd0_55 (e : Evidence) :
    recordedInPhase check_04048ecbfdd0_55 e = true ↔ e.sameCase = true ∧
    e.context check_04048ecbfdd0_55.anchor = .yes ∧ e.occurrence check_04048ecbfdd0_55.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_04048ecbfdd0_55.mode e = true :=
  timing_iff check_04048ecbfdd0_55 e
example : tests check_04048ecbfdd0_55 =
    [true, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第六十九条（节选）　市人民代表大会通过的地方性法规，由市人民代表大会常务委员会报经省人民代表大会常务委员会批准后，发布公告予以公布。
指定事件之后的办理记录
-/
def check_04048ecbfdd0_69 : Rule :=
  ⟨"市人民代表大会通过的地方性法规，由市人民代表大会常务委员会报经省人民代表大会常务委员会批准", "发布公告予以公布", .after⟩
theorem rule_04048ecbfdd0_69 (e : Evidence) :
    recordedInPhase check_04048ecbfdd0_69 e = true ↔ e.sameCase = true ∧
    e.context check_04048ecbfdd0_69.anchor = .yes ∧ e.occurrence check_04048ecbfdd0_69.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_04048ecbfdd0_69.mode e = true :=
  timing_iff check_04048ecbfdd0_69 e
example : tests check_04048ecbfdd0_69 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第三十五条（节选）　行政检查结束后，行政管理部门应当将检查结果和处理意见书面告知被检查企业。
指定事件之后的办理记录
-/
def check_f9422a839238_35 : Rule :=
  ⟨"行政检查结束", "行政管理部门应当将检查结果和处理意见书面告知被检查企业", .after⟩
theorem rule_f9422a839238_35 (e : Evidence) :
    recordedInPhase check_f9422a839238_35 e = true ↔ e.sameCase = true ∧
    e.context check_f9422a839238_35.anchor = .yes ∧ e.occurrence check_f9422a839238_35.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_f9422a839238_35.mode e = true :=
  timing_iff check_f9422a839238_35 e
example : tests check_f9422a839238_35 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第八条（节选）　编制制定地方性法规规划和年度计划，应当根据各方面提出的立法建议，由市人民代表大会常务委员会法制工作机构在征求市人民代表大会有关专门委员会意见后拟定，经法制委员会审议后，报常务委员会主任会议决定，并且向市人民代表大会常务委员会和省人民代表大会常务委员会报告。
指定事件之后的办理记录
-/
def check_3147a4f1ca12_8 : Rule :=
  ⟨"编制制定地方性法规规划和年度计划，应当根据各方面提出的立法建议，由市人民代表大会常务委员会法制工作机构在征求市人民代表大会有关专门委员会意见后拟定，经法制委员会审议", "报常务委员会主任会议决定，并且向市人民代表大会常务委员会和省人民代表大会常务委员会报告", .after⟩
theorem rule_3147a4f1ca12_8 (e : Evidence) :
    recordedInPhase check_3147a4f1ca12_8 e = true ↔ e.sameCase = true ∧
    e.context check_3147a4f1ca12_8.anchor = .yes ∧ e.occurrence check_3147a4f1ca12_8.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3147a4f1ca12_8.mode e = true :=
  timing_iff check_3147a4f1ca12_8 e
example : tests check_3147a4f1ca12_8 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第四十六条（节选）　法规草案修改稿或者法规草案修改二稿经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会会议表决。
指定事件之后的办理记录
-/
def check_3147a4f1ca12_46 : Rule :=
  ⟨"法规草案修改稿或者法规草案修改二稿经常务委员会会议审议", "由法制委员会根据常务委员会组成人员的审议意见进行修改，提出法规草案表决稿，由主任会议提请常务委员会会议表决", .after⟩
theorem rule_3147a4f1ca12_46 (e : Evidence) :
    recordedInPhase check_3147a4f1ca12_46 e = true ↔ e.sameCase = true ∧
    e.context check_3147a4f1ca12_46.anchor = .yes ∧ e.occurrence check_3147a4f1ca12_46.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3147a4f1ca12_46.mode e = true :=
  timing_iff check_3147a4f1ca12_46 e
example : tests check_3147a4f1ca12_46 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第五十条（节选）　市人民代表大会及其常务委员会制定的地方性法规，报请省人民代表大会常务委员会批准后，由市人民代表大会常务委员会发布公告予以公布。
指定事件之后的办理记录
-/
def check_3147a4f1ca12_50 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规，报请省人民代表大会常务委员会批准", "由市人民代表大会常务委员会发布公告予以公布", .after⟩
theorem rule_3147a4f1ca12_50 (e : Evidence) :
    recordedInPhase check_3147a4f1ca12_50 e = true ↔ e.sameCase = true ∧
    e.context check_3147a4f1ca12_50.anchor = .yes ∧ e.occurrence check_3147a4f1ca12_50.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3147a4f1ca12_50.mode e = true :=
  timing_iff check_3147a4f1ca12_50 e
example : tests check_3147a4f1ca12_50 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第五十一条（节选）　省人民代表大会常务委员会采取附修改意见方式批准的地方性法规，由市人民代表大会常务委员会法制工作机构按照省人民代表大会常务委员会所附修改意见进行修改后，由市人民代表大会常务委员会按照本条例第五十条的规定予以公布。
指定事件之后的办理记录
-/
def check_3147a4f1ca12_51 : Rule :=
  ⟨"省人民代表大会常务委员会采取附修改意见方式批准的地方性法规，由市人民代表大会常务委员会法制工作机构按照省人民代表大会常务委员会所附修改意见进行修改", "由市人民代表大会常务委员会按照本条例第五十条的规定予以公布", .after⟩
theorem rule_3147a4f1ca12_51 (e : Evidence) :
    recordedInPhase check_3147a4f1ca12_51 e = true ↔ e.sameCase = true ∧
    e.context check_3147a4f1ca12_51.anchor = .yes ∧ e.occurrence check_3147a4f1ca12_51.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3147a4f1ca12_51.mode e = true :=
  timing_iff check_3147a4f1ca12_51 e
example : tests check_3147a4f1ca12_51 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第五十二条（节选）　市人民代表大会及其常务委员会制定的地方性法规公布后，应当在市人民代表大会常务委员会会刊和《南昌日报》上全文刊登。
指定事件之后的办理记录
-/
def check_3147a4f1ca12_52 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规公布", "应当在市人民代表大会常务委员会会刊和《南昌日报》上全文刊登", .after⟩
theorem rule_3147a4f1ca12_52 (e : Evidence) :
    recordedInPhase check_3147a4f1ca12_52 e = true ↔ e.sameCase = true ∧
    e.context check_3147a4f1ca12_52.anchor = .yes ∧ e.occurrence check_3147a4f1ca12_52.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3147a4f1ca12_52.mode e = true :=
  timing_iff check_3147a4f1ca12_52 e
example : tests check_3147a4f1ca12_52 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第五十五条（节选）　地方性法规解释草案经常务委员会会议审议后，由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿。
指定事件之后的办理记录
-/
def check_3147a4f1ca12_55 : Rule :=
  ⟨"地方性法规解释草案经常务委员会会议审议", "由法制委员会根据常务委员会组成人员的审议意见进行审议、修改，提出法规解释草案表决稿", .after⟩
theorem rule_3147a4f1ca12_55 (e : Evidence) :
    recordedInPhase check_3147a4f1ca12_55 e = true ↔ e.sameCase = true ∧
    e.context check_3147a4f1ca12_55.anchor = .yes ∧ e.occurrence check_3147a4f1ca12_55.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_3147a4f1ca12_55.mode e = true :=
  timing_iff check_3147a4f1ca12_55 e
example : tests check_3147a4f1ca12_55 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第十九条（节选）　大型户外广告的设置必须征得市人民政府市容环境卫生主管部门同意后，按照有关规定办理审批手续。
指定事件之后的办理记录
-/
def check_839286ba6fc9_19 : Rule :=
  ⟨"大型户外广告的设置必须征得市人民政府市容环境卫生主管部门同意", "按照有关规定办理审批手续", .after⟩
theorem rule_839286ba6fc9_19 (e : Evidence) :
    recordedInPhase check_839286ba6fc9_19 e = true ↔ e.sameCase = true ∧
    e.context check_839286ba6fc9_19.anchor = .yes ∧ e.occurrence check_839286ba6fc9_19.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_839286ba6fc9_19.mode e = true :=
  timing_iff check_839286ba6fc9_19 e
example : tests check_839286ba6fc9_19 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第十一条（节选）　市政工程设施建设项目竣工后，建设单位应当依法组织竣工验收。
指定事件之后的办理记录
-/
def check_626236e74fa5_11 : Rule :=
  ⟨"市政工程设施建设项目竣工", "建设单位应当依法组织竣工验收", .after⟩
theorem rule_626236e74fa5_11 (e : Evidence) :
    recordedInPhase check_626236e74fa5_11 e = true ↔ e.sameCase = true ∧
    e.context check_626236e74fa5_11.anchor = .yes ∧ e.occurrence check_626236e74fa5_11.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_626236e74fa5_11.mode e = true :=
  timing_iff check_626236e74fa5_11 e
example : tests check_626236e74fa5_11 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第十五条（节选）　高新技术企业的认定，由企业向高新区管理机构提出申请，高新区管理机构审核后，报省科技行政管理部门认定并发给高新技术企业证书。
指定事件之后的办理记录
-/
def check_047e107cf487_15 : Rule :=
  ⟨"高新技术企业的认定，由企业向高新区管理机构提出申请，高新区管理机构审核", "报省科技行政管理部门认定并发给高新技术企业证书", .after⟩
theorem rule_047e107cf487_15 (e : Evidence) :
    recordedInPhase check_047e107cf487_15 e = true ↔ e.sameCase = true ∧
    e.context check_047e107cf487_15.anchor = .yes ∧ e.occurrence check_047e107cf487_15.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_047e107cf487_15.mode e = true :=
  timing_iff check_047e107cf487_15 e
example : tests check_047e107cf487_15 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement
