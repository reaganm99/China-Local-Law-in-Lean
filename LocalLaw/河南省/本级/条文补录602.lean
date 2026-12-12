import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第二十一条（节选）　志愿服务组织不得泄露志愿服务对象个人隐私，不得向志愿服务对象收取或者变相收取报酬。
两项禁止
-/
def check_e57ef731a3a7_21 : Branch := ⟨.bb, "", "志愿服务组织", "泄露志愿服务对象个人隐私", "向志愿服务对象收取或者变相收取报酬"⟩
theorem rule_e57ef731a3a7_21 (e) :
    evaluate check_e57ef731a3a7_21 e = .opposed ↔ Violated check_e57ef731a3a7_21 e :=
  conflict_iff _ _
example : tests check_e57ef731a3a7_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第三十二条（节选）　任何组织和个人不得强行指派志愿者、志愿服务组织提供服务，不得以志愿服务名义进行非法、营利、违背社会公德以及与志愿服务无关的活动。
两项禁止
-/
def check_e57ef731a3a7_32 : Branch := ⟨.bb, "", "任何组织和个人", "强行指派志愿者、志愿服务组织提供服务", "以志愿服务名义进行非法、营利、违背社会公德以及与志愿服务无关的活动"⟩
theorem rule_e57ef731a3a7_32 (e) :
    evaluate check_e57ef731a3a7_32 e = .opposed ↔ Violated check_e57ef731a3a7_32 e :=
  conflict_iff _ _
example : tests check_e57ef731a3a7_32 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第四十四条（节选）　因国家和省重大政策调整、不可抗力等因素确需变更的，应当报原审批部门批准。
分句条件义务
-/
def check_67d22869f36d_44 : Branch := ⟨.d, "因国家和省重大政策调整、不可抗力等因素确需变更的", "", "报原审批部门批准", ""⟩
theorem rule_67d22869f36d_44 (e) :
    evaluate check_67d22869f36d_44 e = .opposed ↔ Violated check_67d22869f36d_44 e :=
  conflict_iff _ _
example : tests check_67d22869f36d_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第四十六条（节选）　扶贫项目获准立项后，县、乡人民政府应当在十日内通过当地主要媒体公开项目相关信息，主要包括资金名称、规模、来源、用途、使用单位、分配原则、分配结果等。
分句条件义务
-/
def check_67d22869f36d_46 : Branch := ⟨.d, "扶贫项目获准立项后", "县、乡人民政府", "在十日内通过当地主要媒体公开项目相关信息，主要包括资金名称、规模、来源、用途、使用单位、分配原则、分配结果等", ""⟩
theorem rule_67d22869f36d_46 (e) :
    evaluate check_67d22869f36d_46 e = .opposed ↔ Violated check_67d22869f36d_46 e :=
  conflict_iff _ _
example : tests check_67d22869f36d_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第五十五条（节选）　财政专项扶贫资金实行先建后补的，应当建立贫困村、贫困户利益联接机制，并主要用于产业发展。
条件下的两项义务
-/
def check_67d22869f36d_55 : Branch := ⟨.dd, "财政专项扶贫资金实行先建后补的", "", "建立贫困村、贫困户利益联接机制", "主要用于产业发展"⟩
theorem rule_67d22869f36d_55 (e) :
    evaluate check_67d22869f36d_55 e = .opposed ↔ Violated check_67d22869f36d_55 e :=
  conflict_iff _ _
example : tests check_67d22869f36d_55 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e592d7dd4
原文节选
第十三条（节选）　广告经营者应当依法从事广告经营业务，不得刊发虚假广告和侵权广告。
义务与禁止
-/
def check_d08c58887238_13 : Branch := ⟨.db, "", "广告经营者", "依法从事广告经营业务", "刊发虚假广告和侵权广告"⟩
theorem rule_d08c58887238_13 (e) :
    evaluate check_d08c58887238_13 e = .opposed ↔ Violated check_d08c58887238_13 e :=
  conflict_iff _ _
example : tests check_d08c58887238_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省政府投资建设项目审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d36a51129b
原文节选
第三十二条（节选）　审计决定需要有关主管部门协助执行的，应当制发协助执行审计决定通知书。
分句条件义务
-/
def check_53c7c4463d2e_32 : Branch := ⟨.d, "审计决定需要有关主管部门协助执行的", "", "制发协助执行审计决定通知书", ""⟩
theorem rule_53c7c4463d2e_32 (e) :
    evaluate check_53c7c4463d2e_32 e = .opposed ↔ Violated check_53c7c4463d2e_32 e :=
  conflict_iff _ _
example : tests check_53c7c4463d2e_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第十条（节选）　征收单位依法委托其他单位征收的，应当与受委托单位签订委托协议书，并报同级财政部门备案。
条件下的两项义务
-/
def check_f9862573d194_10 : Branch := ⟨.dd, "征收单位依法委托其他单位征收的", "", "与受委托单位签订委托协议书", "报同级财政部门备案"⟩
theorem rule_f9862573d194_10 (e) :
    evaluate check_f9862573d194_10 e = .opposed ↔ Violated check_f9862573d194_10 e :=
  conflict_iff _ _
example : tests check_f9862573d194_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebf8e32baa
原文节选
第二十条（节选）　未经国务院或者省人民政府及其财政部门批准，任何部门和单位不得擅自对政府非税收入实行分成，也不得集中下级部门和单位的收入。
条件下的两项禁止
-/
def check_f9862573d194_20 : Branch := ⟨.bb, "未经国务院或者省人民政府及其财政部门批准", "任何部门和单位", "擅自对政府非税收入实行分成", "集中下级部门和单位的收入"⟩
theorem rule_f9862573d194_20 (e) :
    evaluate check_f9862573d194_20 e = .opposed ↔ Violated check_f9862573d194_20 e :=
  conflict_iff _ _
example : tests check_f9862573d194_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第二十八条（节选）　发现违法违规办学行为、侵犯师生合法权益或者危及师生生命安全隐患等重大问题的，应当及时督促学校和相关部门处理，并向教育督导机构报告。
条件下的两项义务
-/
def check_7fe741706a5f_28 : Branch := ⟨.dd, "发现违法违规办学行为、侵犯师生合法权益或者危及师生生命安全隐患等重大问题的", "", "及时督促学校和相关部门处理", "向教育督导机构报告"⟩
theorem rule_7fe741706a5f_28 (e) :
    evaluate check_7fe741706a5f_28 e = .opposed ↔ Violated check_7fe741706a5f_28 e :=
  conflict_iff _ _
example : tests check_7fe741706a5f_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017e0019e93f19fa
原文节选
第二十九条（节选）　专项督导或者综合督导结束后，教育督导机构应当向本级人民政府提交督导报告，并报上一级教育督导机构备案。
条件下的两项义务
-/
def check_7fe741706a5f_29 : Branch := ⟨.dd, "专项督导或者综合督导结束后", "教育督导机构", "向本级人民政府提交督导报告", "报上一级教育督导机构备案"⟩
theorem rule_7fe741706a5f_29 (e) :
    evaluate check_7fe741706a5f_29 e = .opposed ↔ Violated check_7fe741706a5f_29 e :=
  conflict_iff _ _
example : tests check_7fe741706a5f_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省新乡潞简王墓保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df6d3a1e4c
原文节选
第十五条（节选）　在潞简王墓保护区域内拍摄电影、电视剧（片）、专业录像或者专业摄影涉及文物的，应当依法取得批准文件，并在文物管理人员的监督下进行。
条件下的两项义务
-/
def check_380f58847a3a_15 : Branch := ⟨.dd, "在潞简王墓保护区域内拍摄电影、电视剧（片）、专业录像或者专业摄影涉及文物的", "", "依法取得批准文件", "在文物管理人员的监督下进行"⟩
theorem rule_380f58847a3a_15 (e) :
    evaluate check_380f58847a3a_15 e = .opposed ↔ Violated check_380f58847a3a_15 e :=
  conflict_iff _ _
example : tests check_380f58847a3a_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第十三条（节选）　县级以上人民政府发展改革、工业和信息化、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村等部门编制相关规划时，应当统筹兼顾旅游业发展需求，并征求文化和旅游主管部门意见。
条件下的两项义务
-/
def check_3a12a0ee0679_13 : Branch := ⟨.dd, "县级以上人民政府发展改革、工业和信息化、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村等部门编制相关规划时", "", "统筹兼顾旅游业发展需求", "征求文化和旅游主管部门意见"⟩
theorem rule_3a12a0ee0679_13 (e) :
    evaluate check_3a12a0ee0679_13 e = .opposed ↔ Violated check_3a12a0ee0679_13 e :=
  conflict_iff _ _
example : tests check_3a12a0ee0679_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第四十九条（节选）　县级以上人民政府应当加强对古村镇、古街区、古民居的保护和合理利用，不得毁坏具有特定历史价值的建筑物或者构筑物。
义务与禁止
-/
def check_3a12a0ee0679_49 : Branch := ⟨.db, "", "县级以上人民政府", "加强对古村镇、古街区、古民居的保护和合理利用", "毁坏具有特定历史价值的建筑物或者构筑物"⟩
theorem rule_3a12a0ee0679_49 (e) :
    evaluate check_3a12a0ee0679_49 e = .opposed ↔ Violated check_3a12a0ee0679_49 e :=
  conflict_iff _ _
example : tests check_3a12a0ee0679_49 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第五十六条（节选）　从事民宿旅游经营的，应当遵守国家和本省有关民宿旅游管理的相关规定；
分句条件义务
-/
def check_3a12a0ee0679_56 : Branch := ⟨.d, "从事民宿旅游经营的", "", "遵守国家和本省有关民宿旅游管理的相关规定", ""⟩
theorem rule_3a12a0ee0679_56 (e) :
    evaluate check_3a12a0ee0679_56 e = .opposed ↔ Violated check_3a12a0ee0679_56 e :=
  conflict_iff _ _
example : tests check_3a12a0ee0679_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc3d289d1e05
原文节选
第八十三条（节选）　利用互联网经营旅行社业务的，应当在网站主页的显著位置，标明旅游经营许可证和营业执照等信息。
分句条件义务
-/
def check_3a12a0ee0679_83 : Branch := ⟨.d, "利用互联网经营旅行社业务的", "", "在网站主页的显著位置，标明旅游经营许可证和营业执照等信息", ""⟩
theorem rule_3a12a0ee0679_83 (e) :
    evaluate check_3a12a0ee0679_83 e = .opposed ↔ Violated check_3a12a0ee0679_83 e :=
  conflict_iff _ _
example : tests check_3a12a0ee0679_83 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第四十九条（节选）　未成年被害人、证人是女性的，应当由女性工作人员进行。
分句条件义务
-/
def check_fdb00678f43a_49 : Branch := ⟨.d, "未成年被害人、证人是女性的", "", "由女性工作人员进行", ""⟩
theorem rule_fdb00678f43a_49 (e) :
    evaluate check_fdb00678f43a_49 e = .opposed ↔ Violated check_fdb00678f43a_49 e :=
  conflict_iff _ _
example : tests check_fdb00678f43a_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第六十四条（节选）　情节严重的，村（居）民委员会应当及时向公安机关报告。
分句条件义务
-/
def check_fdb00678f43a_64 : Branch := ⟨.d, "情节严重的", "村（居）民委员会", "及时向公安机关报告", ""⟩
theorem rule_fdb00678f43a_64 (e) :
    evaluate check_fdb00678f43a_64 e = .opposed ↔ Violated check_fdb00678f43a_64 e :=
  conflict_iff _ _
example : tests check_fdb00678f43a_64 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第十七条（节选）　因公共利益需要变更机关用地用途与权属的，应当征求管理该宗地的机关事务管理部门和财政部门的意见,依法办理资产管理等相关手续，并依法予以补偿。
条件下的两项义务
-/
def check_adac27b83a11_17 : Branch := ⟨.dd, "因公共利益需要变更机关用地用途与权属的", "", "征求管理该宗地的机关事务管理部门和财政部门的意见,依法办理资产管理等相关手续", "依法予以补偿"⟩
theorem rule_adac27b83a11_17 (e) :
    evaluate check_adac27b83a11_17 e = .opposed ↔ Violated check_adac27b83a11_17 e :=
  conflict_iff _ _
example : tests check_adac27b83a11_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859464a6bd2a66
原文节选
第三十条（节选）　纳入集中采购目录的，应当委托集中采购机构采购；
分句条件义务
-/
def check_adac27b83a11_30 : Branch := ⟨.d, "纳入集中采购目录的", "", "委托集中采购机构采购", ""⟩
theorem rule_adac27b83a11_30 (e) :
    evaluate check_adac27b83a11_30 e = .opposed ↔ Violated check_adac27b83a11_30 e :=
  conflict_iff _ _
example : tests check_adac27b83a11_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省林地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de085b468f
原文节选
第二十九条（节选）　确需占用、征收、征用的，必须征得原批准单位同意，并依法办理有关审核批准手续。
条件下的两项义务
-/
def check_d27e3fa95473_29 : Branch := ⟨.dd, "确需占用、征收、征用的", "", "征得原批准单位同意", "依法办理有关审核批准手续"⟩
theorem rule_d27e3fa95473_29 (e) :
    evaluate check_d27e3fa95473_29 e = .opposed ↔ Violated check_d27e3fa95473_29 e :=
  conflict_iff _ _
example : tests check_d27e3fa95473_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第二十三条（节选）　机关、团体、企业事业单位和其他组织向档案馆移交档案时，应当对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作。
分句条件义务
-/
def check_072672fd3846_23 : Branch := ⟨.d, "机关、团体、企业事业单位和其他组织向档案馆移交档案时", "", "对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作", ""⟩
theorem rule_072672fd3846_23 (e) :
    evaluate check_072672fd3846_23 e = .opposed ↔ Violated check_072672fd3846_23 e :=
  conflict_iff _ _
example : tests check_072672fd3846_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第二十六条（节选）　任何单位和个人不得侵占、挪用、损坏档案馆的馆舍和设施设备，不得擅自改变档案馆馆舍的功能和用途。
两项禁止
-/
def check_072672fd3846_26 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、挪用、损坏档案馆的馆舍和设施设备", "擅自改变档案馆馆舍的功能和用途"⟩
theorem rule_072672fd3846_26 (e) :
    evaluate check_072672fd3846_26 e = .opposed ↔ Violated check_072672fd3846_26 e :=
  conflict_iff _ _
example : tests check_072672fd3846_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第二十七条（节选）　遇到突发事件和紧急情况的，应当在保证人员安全基础上，优先抢救具有重要价值的档案。
分句条件义务
-/
def check_072672fd3846_27 : Branch := ⟨.d, "遇到突发事件和紧急情况的", "", "在保证人员安全基础上，优先抢救具有重要价值的档案", ""⟩
theorem rule_072672fd3846_27 (e) :
    evaluate check_072672fd3846_27 e = .opposed ↔ Violated check_072672fd3846_27 e :=
  conflict_iff _ _
example : tests check_072672fd3846_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第五十四条（节选）　发生重大档案信息安全事件的，应当立即采取保护措施，并向同级档案主管部门报告。
条件下的两项义务
-/
def check_072672fd3846_54 : Branch := ⟨.dd, "发生重大档案信息安全事件的", "", "立即采取保护措施", "向同级档案主管部门报告"⟩
theorem rule_072672fd3846_54 (e) :
    evaluate check_072672fd3846_54 e = .opposed ↔ Violated check_072672fd3846_54 e :=
  conflict_iff _ _
example : tests check_072672fd3846_54 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0da67c85
原文节选
第十三条（节选）　基干民兵和预备役士兵外出三十日以上的，应当向所在民兵组织、预备役部队报告和定期联系；
分句条件义务
-/
def check_94404d7f15c9_13 : Branch := ⟨.d, "基干民兵和预备役士兵外出三十日以上的", "", "向所在民兵组织、预备役部队报告和定期联系", ""⟩
theorem rule_94404d7f15c9_13 (e) :
    evaluate check_94404d7f15c9_13 e = .opposed ↔ Violated check_94404d7f15c9_13 e :=
  conflict_iff _ _
example : tests check_94404d7f15c9_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第十一条（节选）　拟变更建设地点或者拟对建设规模、建设内容等作较大变更的，应当按照规定程序报原审批部门审批。
分句条件义务
-/
def check_f39e607db339_11 : Branch := ⟨.d, "拟变更建设地点或者拟对建设规模、建设内容等作较大变更的", "", "按照规定程序报原审批部门审批", ""⟩
theorem rule_f39e607db339_11 (e) :
    evaluate check_f39e607db339_11 e = .opposed ↔ Violated check_f39e607db339_11 e :=
  conflict_iff _ _
example : tests check_f39e607db339_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第十五条（节选）　水利工程建成后，建设单位应当依法组织竣工验收，并在竣工验收合格后及时办理移交手续。
条件下的两项义务
-/
def check_f39e607db339_15 : Branch := ⟨.dd, "水利工程建成后", "建设单位", "依法组织竣工验收", "在竣工验收合格后及时办理移交手续"⟩
theorem rule_f39e607db339_15 (e) :
    evaluate check_f39e607db339_15 e = .opposed ↔ Violated check_f39e607db339_15 e :=
  conflict_iff _ _
example : tests check_f39e607db339_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第三十二条（节选）　因建设需要确需临时占用、拆除水利工程的，建设单位应当按照不低于原有的技术标准予以修复或者在不降低原有水利功能的基础上予以改建；
分句条件义务
-/
def check_f39e607db339_32 : Branch := ⟨.d, "因建设需要确需临时占用、拆除水利工程的", "建设单位", "按照不低于原有的技术标准予以修复或者在不降低原有水利功能的基础上予以改建", ""⟩
theorem rule_f39e607db339_32 (e) :
    evaluate check_f39e607db339_32 e = .opposed ↔ Violated check_f39e607db339_32 e :=
  conflict_iff _ _
example : tests check_f39e607db339_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b407ab303512c
原文节选
第三十三条（节选）　单位或者个人占用农业灌溉水源、灌排工程设施的，应当事先报请有管辖权的水行政主管部门批准，并兴建与效益损失相当的替代工程。
条件下的两项义务
-/
def check_f39e607db339_33 : Branch := ⟨.dd, "单位或者个人占用农业灌溉水源、灌排工程设施的", "", "事先报请有管辖权的水行政主管部门批准", "兴建与效益损失相当的替代工程"⟩
theorem rule_f39e607db339_33 (e) :
    evaluate check_f39e607db339_33 e = .opposed ↔ Violated check_f39e607db339_33 e :=
  conflict_iff _ _
example : tests check_f39e607db339_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第十八条（节选）　未能正常运行的，应当及时采取有效措施，并向所在地人民政府生态环境主管部门报告。
条件下的两项义务
-/
def check_59572cad7cb7_18 : Branch := ⟨.dd, "未能正常运行的", "", "及时采取有效措施", "向所在地人民政府生态环境主管部门报告"⟩
theorem rule_59572cad7cb7_18 (e) :
    evaluate check_59572cad7cb7_18 e = .opposed ↔ Violated check_59572cad7cb7_18 e :=
  conflict_iff _ _
example : tests check_59572cad7cb7_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第七十二条（节选）　上游地区发生污染事故或者污染物排放和水量、水质、水文等出现异常时，上游设区的市、县（市）人民政府和生态环境、水行政等相关部门应当立即通知下游设区的市、县（市）人民政府和生态环境、水行政等相关主管部门，并对重点污染源采取管制措施。
条件下的两项义务
-/
def check_59572cad7cb7_72 : Branch := ⟨.dd, "上游地区发生污染事故或者污染物排放和水量、水质、水文等出现异常时", "上游设区的市、县（市）人民政府和生态环境、水行政等相关部门", "立即通知下游设区的市、县（市）人民政府和生态环境、水行政等相关主管部门", "对重点污染源采取管制措施"⟩
theorem rule_59572cad7cb7_72 (e) :
    evaluate check_59572cad7cb7_72 e = .opposed ↔ Violated check_59572cad7cb7_72 e :=
  conflict_iff _ _
example : tests check_59572cad7cb7_72 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第二十一条（节选）　对查证属实的，应当给予举报人奖励。
分句条件义务
-/
def check_980af972a570_21 : Branch := ⟨.d, "对查证属实的", "", "给予举报人奖励", ""⟩
theorem rule_980af972a570_21 (e) :
    evaluate check_980af972a570_21 e = .opposed ↔ Violated check_980af972a570_21 e :=
  conflict_iff _ _
example : tests check_980af972a570_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第二十四条（节选）　安排旅游购物的，应当在合同中明确约定购物的地点、次数、时限，不得强制消费者购物。
条件下的义务与禁止
-/
def check_c45a9b0f604d_24 : Branch := ⟨.db, "安排旅游购物的", "", "在合同中明确约定购物的地点、次数、时限", "强制消费者购物"⟩
theorem rule_c45a9b0f604d_24 (e) :
    evaluate check_c45a9b0f604d_24 e = .opposed ↔ Violated check_c45a9b0f604d_24 e :=
  conflict_iff _ _
example : tests check_c45a9b0f604d_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第二十七条（节选）　经营者以邮购、电视直销、互联网销售、电话销售等方式提供商品的，应当按照约定提供，并将经营者名称、联系方式等情况如实告知消费者。
条件下的两项义务
-/
def check_c45a9b0f604d_27 : Branch := ⟨.dd, "经营者以邮购、电视直销、互联网销售、电话销售等方式提供商品的", "", "按照约定提供", "将经营者名称、联系方式等情况如实告知消费者"⟩
theorem rule_c45a9b0f604d_27 (e) :
    evaluate check_c45a9b0f604d_27 e = .opposed ↔ Violated check_c45a9b0f604d_27 e :=
  conflict_iff _ _
example : tests check_c45a9b0f604d_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第二十八条（节选）　经营者未按照约定提供服务的，应当退还服务费用；
分句条件义务
-/
def check_c45a9b0f604d_28 : Branch := ⟨.d, "经营者未按照约定提供服务的", "", "退还服务费用", ""⟩
theorem rule_c45a9b0f604d_28 (e) :
    evaluate check_c45a9b0f604d_28 e = .opposed ↔ Violated check_c45a9b0f604d_28 e :=
  conflict_iff _ _
example : tests check_c45a9b0f604d_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第四十四条（节选）　需要相关行政部门给予配合的，相关行政部门应当给予配合。
分句条件义务
-/
def check_c45a9b0f604d_44 : Branch := ⟨.d, "需要相关行政部门给予配合的", "相关行政部门", "给予配合", ""⟩
theorem rule_c45a9b0f604d_44 (e) :
    evaluate check_c45a9b0f604d_44 e = .opposed ↔ Violated check_c45a9b0f604d_44 e :=
  conflict_iff _ _
example : tests check_c45a9b0f604d_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第五十条（节选）　季节使用的商品在使用期间的，应当以商品价款的百分之五以上百分之十以下赔偿消费者的损失。
分句条件义务
-/
def check_c45a9b0f604d_50 : Branch := ⟨.d, "季节使用的商品在使用期间的", "", "以商品价款的百分之五以上百分之十以下赔偿消费者的损失", ""⟩
theorem rule_c45a9b0f604d_50 (e) :
    evaluate check_c45a9b0f604d_50 e = .opposed ↔ Violated check_c45a9b0f604d_50 e :=
  conflict_iff _ _
example : tests check_c45a9b0f604d_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第二十条（节选）　公共消防设施确需拆除的，应当事先通知公安机关消防机构，并按照国家标准重建。
条件下的两项义务
-/
def check_c61207ddad50_20 : Branch := ⟨.dd, "公共消防设施确需拆除的", "", "事先通知公安机关消防机构", "按照国家标准重建"⟩
theorem rule_c61207ddad50_20 (e) :
    evaluate check_c61207ddad50_20 e = .opposed ↔ Violated check_c61207ddad50_20 e :=
  conflict_iff _ _
example : tests check_c61207ddad50_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第二十五条（节选）　其他建设工程经依法抽查不合格的，应当停止使用。
分句条件义务
-/
def check_c61207ddad50_25 : Branch := ⟨.d, "其他建设工程经依法抽查不合格的", "", "停止使用", ""⟩
theorem rule_c61207ddad50_25 (e) :
    evaluate check_c61207ddad50_25 e = .opposed ↔ Violated check_c61207ddad50_25 e :=
  conflict_iff _ _
example : tests check_c61207ddad50_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第二十八条（节选）　没有国家标准的，必须符合行业标准。
分句条件义务
-/
def check_c61207ddad50_28 : Branch := ⟨.d, "没有国家标准的", "", "符合行业标准", ""⟩
theorem rule_c61207ddad50_28 (e) :
    evaluate check_c61207ddad50_28 e = .opposed ↔ Violated check_c61207ddad50_28 e :=
  conflict_iff _ _
example : tests check_c61207ddad50_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第四十三条（节选）　没有国家标准的，必须符合行业标准。
分句条件义务
-/
def check_c61207ddad50_43 : Branch := ⟨.d, "没有国家标准的", "", "符合行业标准", ""⟩
theorem rule_c61207ddad50_43 (e) :
    evaluate check_c61207ddad50_43 e = .opposed ↔ Violated check_c61207ddad50_43 e :=
  conflict_iff _ _
example : tests check_c61207ddad50_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e38867db6
原文节选
第六十四条（节选）　消防技术服务机构在接受委托进行消防安全评估、消防设施检测、消防设施维护保养等消防安全技术服务时，必须遵守法律、法规、消防技术标准和职业准则，并对服务质量负责。
条件下的两项义务
-/
def check_c61207ddad50_64 : Branch := ⟨.dd, "消防技术服务机构在接受委托进行消防安全评估、消防设施检测、消防设施维护保养等消防安全技术服务时", "", "遵守法律、法规、消防技术标准和职业准则", "对服务质量负责"⟩
theorem rule_c61207ddad50_64 (e) :
    evaluate check_c61207ddad50_64 e = .opposed ↔ Violated check_c61207ddad50_64 e :=
  conflict_iff _ _
example : tests check_c61207ddad50_64 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第二十四条（节选）　价格认定人员在办理价格认定过程中，不得与提出机关工作人员恶意串通，不得单独会见当事人、利害关系人。
条件下的两项禁止
-/
def check_7a7a9e3bc31f_24 : Branch := ⟨.bb, "价格认定人员在办理价格认定过程中", "", "与提出机关工作人员恶意串通", "单独会见当事人、利害关系人"⟩
theorem rule_7a7a9e3bc31f_24 (e) :
    evaluate check_7a7a9e3bc31f_24 e = .opposed ↔ Violated check_7a7a9e3bc31f_24 e :=
  conflict_iff _ _
example : tests check_7a7a9e3bc31f_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第十一条（节选）　县级以上人民政府及有关部门应当严格执行湿地保护规划，不得违反规划批准建设项目或者进行其他开发建设活动。
义务与禁止
-/
def check_759913f3cad4_11 : Branch := ⟨.db, "", "县级以上人民政府及有关部门", "严格执行湿地保护规划", "违反规划批准建设项目或者进行其他开发建设活动"⟩
theorem rule_759913f3cad4_11 (e) :
    evaluate check_759913f3cad4_11 e = .opposed ↔ Violated check_759913f3cad4_11 e :=
  conflict_iff _ _
example : tests check_759913f3cad4_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第二十二条（节选）　难以判明是否是未成年人的，应当要求其出示身份证件。
分句条件义务
-/
def check_c80d7d012819_22 : Branch := ⟨.d, "难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_c80d7d012819_22 (e) :
    evaluate check_c80d7d012819_22 e = .opposed ↔ Violated check_c80d7d012819_22 e :=
  conflict_iff _ _
example : tests check_c80d7d012819_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第十五条（节选）　煤矿企业应当按照批准的设计生产能力或者核定的生产能力组织生产，不得超能力生产。
义务与禁止
-/
def check_8ea8d7d183af_15 : Branch := ⟨.db, "", "煤矿企业", "按照批准的设计生产能力或者核定的生产能力组织生产", "超能力生产"⟩
theorem rule_8ea8d7d183af_15 (e) :
    evaluate check_8ea8d7d183af_15 e = .opposed ↔ Violated check_8ea8d7d183af_15 e :=
  conflict_iff _ _
example : tests check_8ea8d7d183af_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省煤炭条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847c7a406d9
原文节选
第十八条（节选）　造成他人损失的，应当依法给予补偿。
分句条件义务
-/
def check_8ea8d7d183af_18 : Branch := ⟨.d, "造成他人损失的", "", "依法给予补偿", ""⟩
theorem rule_8ea8d7d183af_18 (e) :
    evaluate check_8ea8d7d183af_18 e = .opposed ↔ Violated check_8ea8d7d183af_18 e :=
  conflict_iff _ _
example : tests check_8ea8d7d183af_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第二十七条（节选）　因燃气特许经营企业原因导致燃气特许经营协议提前终止的，燃气特许经营企业应当按照燃气特许经营协议约定履行有关资产移交、债务清偿、违约赔偿责任，并在清算移交期间配合政府维持燃气供应和服务的持续性和稳定性。
条件下的两项义务
-/
def check_1132a22bf4fd_27 : Branch := ⟨.dd, "因燃气特许经营企业原因导致燃气特许经营协议提前终止的", "燃气特许经营企业", "按照燃气特许经营协议约定履行有关资产移交、债务清偿、违约赔偿责任", "在清算移交期间配合政府维持燃气供应和服务的持续性和稳定性"⟩
theorem rule_1132a22bf4fd_27 (e) :
    evaluate check_1132a22bf4fd_27 e = .opposed ↔ Violated check_1132a22bf4fd_27 e :=
  conflict_iff _ _
example : tests check_1132a22bf4fd_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第三十六条（节选）　餐饮等行业的生产经营单位使用燃气的，应当安装可燃气体报警装置，并保障其正常使用。
条件下的两项义务
-/
def check_1132a22bf4fd_36 : Branch := ⟨.dd, "餐饮等行业的生产经营单位使用燃气的", "", "安装可燃气体报警装置", "保障其正常使用"⟩
theorem rule_1132a22bf4fd_36 (e) :
    evaluate check_1132a22bf4fd_36 e = .opposed ↔ Violated check_1132a22bf4fd_36 e :=
  conflict_iff _ _
example : tests check_1132a22bf4fd_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第十六条（节选）　在老旧小区改造过程中，县级以上人民政府及其规划、财政、住房城乡建设等有关行政主管部门应当对设施改造事项给予支持。
分句条件义务
-/
def check_f97e84ca3def_16 : Branch := ⟨.d, "在老旧小区改造过程中", "县级以上人民政府及其规划、财政、住房城乡建设等有关行政主管部门", "对设施改造事项给予支持", ""⟩
theorem rule_f97e84ca3def_16 (e) :
    evaluate check_f97e84ca3def_16 e = .opposed ↔ Violated check_f97e84ca3def_16 e :=
  conflict_iff _ _
example : tests check_f97e84ca3def_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第四十二条（节选）　物业服务企业不得泄露业主信息，不得对业主进行骚扰、恐吓、打击报复或者采取暴力行为。
两项禁止
-/
def check_f97e84ca3def_42 : Branch := ⟨.bb, "", "物业服务企业", "泄露业主信息", "对业主进行骚扰、恐吓、打击报复或者采取暴力行为"⟩
theorem rule_f97e84ca3def_42 (e) :
    evaluate check_f97e84ca3def_42 e = .opposed ↔ Violated check_f97e84ca3def_42 e :=
  conflict_iff _ _
example : tests check_f97e84ca3def_42 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第五十六条（节选）　业主大会决定解聘物业服务企业的，被解聘的物业服务企业应当按照规定办理移交手续，并在约定的时间撤出物业管理区域。
条件下的两项义务
-/
def check_f97e84ca3def_56 : Branch := ⟨.dd, "业主大会决定解聘物业服务企业的", "被解聘的物业服务企业", "按照规定办理移交手续", "在约定的时间撤出物业管理区域"⟩
theorem rule_f97e84ca3def_56 (e) :
    evaluate check_f97e84ca3def_56 e = .opposed ↔ Violated check_f97e84ca3def_56 e :=
  conflict_iff _ _
example : tests check_f97e84ca3def_56 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第六十八条（节选）　已经办理登记的，物业服务企业及其工作人员不得向业主或者物业使用人强行推销装饰装修材料，不得限制或者阻挠装饰装修材料进出物业管理区域。
条件下的两项禁止
-/
def check_f97e84ca3def_68 : Branch := ⟨.bb, "已经办理登记的", "物业服务企业及其工作人员", "向业主或者物业使用人强行推销装饰装修材料", "限制或者阻挠装饰装修材料进出物业管理区域"⟩
theorem rule_f97e84ca3def_68 (e) :
    evaluate check_f97e84ca3def_68 e = .opposed ↔ Violated check_f97e84ca3def_68 e :=
  conflict_iff _ _
example : tests check_f97e84ca3def_68 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b3356cd8c0612
原文节选
第七十一条（节选）　业主大会选择自行管理专项维修资金的，应当在银行设立专项维修资金账户，接受物业管理行政主管部门的监督。
分句条件义务
-/
def check_f97e84ca3def_71 : Branch := ⟨.d, "业主大会选择自行管理专项维修资金的", "", "在银行设立专项维修资金账户，接受物业管理行政主管部门的监督", ""⟩
theorem rule_f97e84ca3def_71 (e) :
    evaluate check_f97e84ca3def_71 e = .opposed ↔ Violated check_f97e84ca3def_71 e :=
  conflict_iff _ _
example : tests check_f97e84ca3def_71 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第六条（节选）　任何单位和个人不得破坏电信基础设施、危害电信基础设施安全，不得阻止或者妨碍依法进行的电信基础设施建设。
两项禁止
-/
def check_c2668f00ea28_6 : Branch := ⟨.bb, "", "任何单位和个人", "破坏电信基础设施、危害电信基础设施安全", "阻止或者妨碍依法进行的电信基础设施建设"⟩
theorem rule_c2668f00ea28_6 (e) :
    evaluate check_c2668f00ea28_6 e = .opposed ↔ Violated check_c2668f00ea28_6 e :=
  conflict_iff _ _
example : tests check_c2668f00ea28_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第二十九条（节选）　电信业务经营者不得限制、妨碍用户的电信服务选择权，不得限定用户使用其指定的电信服务。
两项禁止
-/
def check_c2668f00ea28_29 : Branch := ⟨.bb, "", "电信业务经营者", "限制、妨碍用户的电信服务选择权", "限定用户使用其指定的电信服务"⟩
theorem rule_c2668f00ea28_29 (e) :
    evaluate check_c2668f00ea28_29 e = .opposed ↔ Violated check_c2668f00ea28_29 e :=
  conflict_iff _ _
example : tests check_c2668f00ea28_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第三十七条（节选）　不能按期修复或者调通的，应当及时通知电信用户，并免收障碍期间的月租等相关费用；
条件下的两项义务
-/
def check_c2668f00ea28_37 : Branch := ⟨.dd, "不能按期修复或者调通的", "", "及时通知电信用户", "免收障碍期间的月租等相关费用"⟩
theorem rule_c2668f00ea28_37 (e) :
    evaluate check_c2668f00ea28_37 e = .opposed ↔ Violated check_c2668f00ea28_37 e :=
  conflict_iff _ _
example : tests check_c2668f00ea28_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省电信条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736bd8da6d000a
原文节选
第四十七条（节选）　建设项目施工可能影响电信基础设施安全、畅通运行的，施工单位应当事先告知电信基础设施产权人，并采取有效的安全防护措施；
条件下的两项义务
-/
def check_c2668f00ea28_47 : Branch := ⟨.dd, "建设项目施工可能影响电信基础设施安全、畅通运行的", "施工单位", "事先告知电信基础设施产权人", "采取有效的安全防护措施"⟩
theorem rule_c2668f00ea28_47 (e) :
    evaluate check_c2668f00ea28_47 e = .opposed ↔ Violated check_c2668f00ea28_47 e :=
  conflict_iff _ _
example : tests check_c2668f00ea28_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省盐业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5ad8c1ec5
原文节选
第二十七条（节选）　各级盐业批发机构应当及时结算盐款，不得挤占挪用。
义务与禁止
-/
def check_8dffd0848354_27 : Branch := ⟨.db, "", "各级盐业批发机构", "及时结算盐款", "挤占挪用"⟩
theorem rule_8dffd0848354_27 (e) :
    evaluate check_8dffd0848354_27 e = .opposed ↔ Violated check_8dffd0848354_27 e :=
  conflict_iff _ _
example : tests check_8dffd0848354_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第二十八条（节选）　不能达成协议的，应当及时作出裁决。
分句条件义务
-/
def check_2b4ffb3c0643_28 : Branch := ⟨.d, "不能达成协议的", "", "及时作出裁决", ""⟩
theorem rule_2b4ffb3c0643_28 (e) :
    evaluate check_2b4ffb3c0643_28 e = .opposed ↔ Violated check_2b4ffb3c0643_28 e :=
  conflict_iff _ _
example : tests check_2b4ffb3c0643_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第十一条（节选）　拟纳入公共信用信息目录管理的项目可能减损信用主体权利或者增加信用主体义务的，应当组织专家进行评估，并向社会公开征求意见。
条件下的两项义务
-/
def check_d26d6050f7b1_11 : Branch := ⟨.dd, "拟纳入公共信用信息目录管理的项目可能减损信用主体权利或者增加信用主体义务的", "", "组织专家进行评估", "向社会公开征求意见"⟩
theorem rule_d26d6050f7b1_11 (e) :
    evaluate check_d26d6050f7b1_11 e = .opposed ↔ Violated check_d26d6050f7b1_11 e :=
  conflict_iff _ _
example : tests check_d26d6050f7b1_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第四十条（节选）　向信用主体提供相关服务的，不得将该服务与社会信用信息采集相捆绑，强迫或者变相强迫信用主体接受。
分句条件禁止
-/
def check_d26d6050f7b1_40 : Branch := ⟨.b, "向信用主体提供相关服务的", "", "将该服务与社会信用信息采集相捆绑，强迫或者变相强迫信用主体接受", ""⟩
theorem rule_d26d6050f7b1_40 (e) :
    evaluate check_d26d6050f7b1_40 e = .opposed ↔ Violated check_d26d6050f7b1_40 e :=
  conflict_iff _ _
example : tests check_d26d6050f7b1_40 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文节选
第十条（节选）　新生儿在医疗保健机构死亡的，医疗保健机构应当及时出具死亡证明，并定期向所在地卫生健康行政部门通报。
条件下的两项义务
-/
def check_009fc2d4fca4_10 : Branch := ⟨.dd, "新生儿在医疗保健机构死亡的", "医疗保健机构", "及时出具死亡证明", "定期向所在地卫生健康行政部门通报"⟩
theorem rule_009fc2d4fca4_10 (e) :
    evaluate check_009fc2d4fca4_10 e = .opposed ↔ Violated check_009fc2d4fca4_10 e :=
  conflict_iff _ _
example : tests check_009fc2d4fca4_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文节选
第十三条（节选）　药品生产、批发企业销售终止妊娠药品时，应当核查购药者的资格证明，并有真实、完整的购销记录。
条件下的两项义务
-/
def check_009fc2d4fca4_13 : Branch := ⟨.dd, "药品生产、批发企业销售终止妊娠药品时", "", "核查购药者的资格证明", "有真实、完整的购销记录"⟩
theorem rule_009fc2d4fca4_13 (e) :
    evaluate check_009fc2d4fca4_13 e = .opposed ↔ Violated check_009fc2d4fca4_13 e :=
  conflict_iff _ _
example : tests check_009fc2d4fca4_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第四十一条（节选）　未完成整治任务的，不得参加文明创建、平安创建等评比表彰活动。
分句条件禁止
-/
def check_cfdbd5f9f651_41 : Branch := ⟨.b, "未完成整治任务的", "", "参加文明创建、平安创建等评比表彰活动", ""⟩
theorem rule_cfdbd5f9f651_41 (e) :
    evaluate check_cfdbd5f9f651_41 e = .opposed ↔ Violated check_cfdbd5f9f651_41 e :=
  conflict_iff _ _
example : tests check_cfdbd5f9f651_41 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第十条（节选）　设区的市、县级人民政府自然资源部门在土地出让或者划拨时，应当将建设用地规划条件确定的绿色建筑等级要求，纳入国有土地使用权出让合同或者国有土地划拨决定书。
分句条件义务
-/
def check_9e22f5844bb1_10 : Branch := ⟨.d, "设区的市、县级人民政府自然资源部门在土地出让或者划拨时", "", "将建设用地规划条件确定的绿色建筑等级要求，纳入国有土地使用权出让合同或者国有土地划拨决定书", ""⟩
theorem rule_9e22f5844bb1_10 (e) :
    evaluate check_9e22f5844bb1_10 e = .opposed ↔ Violated check_9e22f5844bb1_10 e :=
  conflict_iff _ _
example : tests check_9e22f5844bb1_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第十三条（节选）　在进行建设项目咨询、设计、施工、监理的招标或者委托时，应当向相关单位明示建筑工程的绿色建筑等级及标准要求，并组织实施；
条件下的两项义务
-/
def check_9e22f5844bb1_13 : Branch := ⟨.dd, "在进行建设项目咨询、设计、施工、监理的招标或者委托时", "", "向相关单位明示建筑工程的绿色建筑等级及标准要求", "组织实施"⟩
theorem rule_9e22f5844bb1_13 (e) :
    evaluate check_9e22f5844bb1_13 e = .opposed ↔ Violated check_9e22f5844bb1_13 e :=
  conflict_iff _ _
example : tests check_9e22f5844bb1_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第二十三条（节选）　社会保险经办机构应当按时足额支付参保老年人依法享有的养老金，不得拖欠、克扣或者挪用。
义务与禁止
-/
def check_74d5716a033c_23 : Branch := ⟨.db, "", "社会保险经办机构", "按时足额支付参保老年人依法享有的养老金", "拖欠、克扣或者挪用"⟩
theorem rule_74d5716a033c_23 (e) :
    evaluate check_74d5716a033c_23 e = .opposed ↔ Violated check_74d5716a033c_23 e :=
  conflict_iff _ _
example : tests check_74d5716a033c_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第十五条（节选）　生产、引进或使用新化学物品时，应当附毒性评价和中毒救治等有关资料，并向省卫生行政部门备案。
条件下的两项义务
-/
def check_4b98b7353f48_15 : Branch := ⟨.dd, "生产、引进或使用新化学物品时", "", "附毒性评价和中毒救治等有关资料", "向省卫生行政部门备案"⟩
theorem rule_4b98b7353f48_15 (e) :
    evaluate check_4b98b7353f48_15 e = .opposed ↔ Violated check_4b98b7353f48_15 e :=
  conflict_iff _ _
example : tests check_4b98b7353f48_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第二十九条（节选）　发生急性职业中毒或其他急性职业病的，发生单位应当立即组织抢救，并向所在地卫生行政部门和有关部门报告。
条件下的两项义务
-/
def check_4b98b7353f48_29 : Branch := ⟨.dd, "发生急性职业中毒或其他急性职业病的", "发生单位", "立即组织抢救", "向所在地卫生行政部门和有关部门报告"⟩
theorem rule_4b98b7353f48_29 (e) :
    evaluate check_4b98b7353f48_29 e = .opposed ↔ Violated check_4b98b7353f48_29 e :=
  conflict_iff _ _
example : tests check_4b98b7353f48_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第二十三条（节选）　使用地下水灌溉的，应当按井安装计量设施；
分句条件义务
-/
def check_4e4c26197269_23 : Branch := ⟨.d, "使用地下水灌溉的", "", "按井安装计量设施", ""⟩
theorem rule_4e4c26197269_23 (e) :
    evaluate check_4e4c26197269_23 e = .opposed ↔ Violated check_4e4c26197269_23 e :=
  conflict_iff _ _
example : tests check_4e4c26197269_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第三十二条（节选）　已经建成的公共建筑未使用节水型器具的，应当逐步更换。
分句条件义务
-/
def check_4e4c26197269_32 : Branch := ⟨.d, "已经建成的公共建筑未使用节水型器具的", "", "逐步更换", ""⟩
theorem rule_4e4c26197269_32 (e) :
    evaluate check_4e4c26197269_32 e = .opposed ↔ Violated check_4e4c26197269_32 e :=
  conflict_iff _ _
example : tests check_4e4c26197269_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第十一条（节选）　行政执法机关不得下达或者变相下达行政处罚指标，不得损毁、使用、截留、坐支、私分罚没财物。
两项禁止
-/
def check_65b80b004d44_11 : Branch := ⟨.bb, "", "行政执法机关", "下达或者变相下达行政处罚指标", "损毁、使用、截留、坐支、私分罚没财物"⟩
theorem rule_65b80b004d44_11 (e) :
    evaluate check_65b80b004d44_11 e = .opposed ↔ Violated check_65b80b004d44_11 e :=
  conflict_iff _ _
example : tests check_65b80b004d44_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第十九条（节选）　行政执法机关之间发生行政执法争议的，应当依法协商解决；
分句条件义务
-/
def check_65b80b004d44_19 : Branch := ⟨.d, "行政执法机关之间发生行政执法争议的", "", "依法协商解决", ""⟩
theorem rule_65b80b004d44_19 (e) :
    evaluate check_65b80b004d44_19 e = .opposed ↔ Violated check_65b80b004d44_19 e :=
  conflict_iff _ _
example : tests check_65b80b004d44_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67e490748
原文节选
第二十六条（节选）　行政执法机关在作出行政执法决定之前，应当依法告知当事人作出行政执法决定的事实、理由和依据，并告知当事人享有陈述和申辩的权利。
条件下的两项义务
-/
def check_65b80b004d44_26 : Branch := ⟨.dd, "行政执法机关在作出行政执法决定之前", "", "依法告知当事人作出行政执法决定的事实、理由和依据", "告知当事人享有陈述和申辩的权利"⟩
theorem rule_65b80b004d44_26 (e) :
    evaluate check_65b80b004d44_26 e = .opposed ↔ Violated check_65b80b004d44_26 e :=
  conflict_iff _ _
example : tests check_65b80b004d44_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省街道人大工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195c741f8da3282
原文节选
第十条（节选）　不属于本街道职权范围的，应当向县级人大常委会报告并按照有关规定办理。
分句条件义务
-/
def check_b24ce65ddeb5_10 : Branch := ⟨.d, "不属于本街道职权范围的", "", "向县级人大常委会报告并按照有关规定办理", ""⟩
theorem rule_b24ce65ddeb5_10 (e) :
    evaluate check_b24ce65ddeb5_10 e = .opposed ↔ Violated check_b24ce65ddeb5_10 e :=
  conflict_iff _ _
example : tests check_b24ce65ddeb5_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282afcfb6df2
原文节选
第二十七条（节选）　见义勇为人员就业困难或者牺牲、全部丧失劳动能力的见义勇为人员的配偶、子女就业困难的，人力资源和社会保障部门应当优先将其纳入就业援助范围；
分句条件义务
-/
def check_2ddc3bb664dd_27 : Branch := ⟨.d, "见义勇为人员就业困难或者牺牲、全部丧失劳动能力的见义勇为人员的配偶、子女就业困难的", "人力资源和社会保障部门", "优先将其纳入就业援助范围", ""⟩
theorem rule_2ddc3bb664dd_27 (e) :
    evaluate check_2ddc3bb664dd_27 e = .opposed ↔ Violated check_2ddc3bb664dd_27 e :=
  conflict_iff _ _
example : tests check_2ddc3bb664dd_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第十八条（节选）　对方有异议时，应当重新操作，并显示其示值。
条件下的两项义务
-/
def check_12406aee531a_18 : Branch := ⟨.dd, "对方有异议时", "", "重新操作", "显示其示值"⟩
theorem rule_12406aee531a_18 (e) :
    evaluate check_12406aee531a_18 e = .opposed ↔ Violated check_12406aee531a_18 e :=
  conflict_iff _ _
example : tests check_12406aee531a_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第二十五条（节选）　任何单位和个人不得伪造、盗用、倒卖计量检定合格印、证标记，不得擅自开启、损毁计量检定合格印证。
两项禁止
-/
def check_12406aee531a_25 : Branch := ⟨.bb, "", "任何单位和个人", "伪造、盗用、倒卖计量检定合格印、证标记", "擅自开启、损毁计量检定合格印证"⟩
theorem rule_12406aee531a_25 (e) :
    evaluate check_12406aee531a_25 e = .opposed ↔ Violated check_12406aee531a_25 e :=
  conflict_iff _ _
example : tests check_12406aee531a_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第三十六条（节选）　任何单位和个人不得拒绝、阻碍计量行政主管部门依法进行的监督检查，不得纵容、包庇计量违法行为；
两项禁止
-/
def check_12406aee531a_36 : Branch := ⟨.bb, "", "任何单位和个人", "拒绝、阻碍计量行政主管部门依法进行的监督检查", "纵容、包庇计量违法行为"⟩
theorem rule_12406aee531a_36 (e) :
    evaluate check_12406aee531a_36 e = .opposed ↔ Violated check_12406aee531a_36 e :=
  conflict_iff _ _
example : tests check_12406aee531a_36 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第四十三条（节选）　损坏送检计量器具的，应当予以修理或赔偿。
分句条件义务
-/
def check_12406aee531a_43 : Branch := ⟨.d, "损坏送检计量器具的", "", "予以修理或赔偿", ""⟩
theorem rule_12406aee531a_43 (e) :
    evaluate check_12406aee531a_43 e = .opposed ↔ Violated check_12406aee531a_43 e :=
  conflict_iff _ _
example : tests check_12406aee531a_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第十九条（节选）　用人单位按照《中华人民共和国劳动合同法》的规定与务工人员解除劳动合同的，应当以书面形式通知务工人员，并依照国家有关规定向务工人员支付经济补偿金。
条件下的两项义务
-/
def check_22cf6d0080c0_19 : Branch := ⟨.dd, "用人单位按照《中华人民共和国劳动合同法》的规定与务工人员解除劳动合同的", "", "以书面形式通知务工人员", "依照国家有关规定向务工人员支付经济补偿金"⟩
theorem rule_22cf6d0080c0_19 (e) :
    evaluate check_22cf6d0080c0_19 e = .opposed ↔ Violated check_22cf6d0080c0_19 e :=
  conflict_iff _ _
example : tests check_22cf6d0080c0_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第二十一条（节选）　任何部门和单位不得干预用人单位依法自主使用务工人员，不得违反规定向用人单位和务工人员收取费用。
两项禁止
-/
def check_22cf6d0080c0_21 : Branch := ⟨.bb, "", "任何部门和单位", "干预用人单位依法自主使用务工人员", "违反规定向用人单位和务工人员收取费用"⟩
theorem rule_22cf6d0080c0_21 (e) :
    evaluate check_22cf6d0080c0_21 e = .opposed ↔ Violated check_22cf6d0080c0_21 e :=
  conflict_iff _ _
example : tests check_22cf6d0080c0_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第二十三条（节选）　用人单位为务工人员提供饮食或者安排宿舍的，应当符合国家规定的卫生和安全条件，并尊重少数民族饮食习惯。
条件下的两项义务
-/
def check_22cf6d0080c0_23 : Branch := ⟨.dd, "用人单位为务工人员提供饮食或者安排宿舍的", "", "符合国家规定的卫生和安全条件", "尊重少数民族饮食习惯"⟩
theorem rule_22cf6d0080c0_23 (e) :
    evaluate check_22cf6d0080c0_23 e = .opposed ↔ Violated check_22cf6d0080c0_23 e :=
  conflict_iff _ _
example : tests check_22cf6d0080c0_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第十六条（节选）　施工作业确需中断高速公路、国道、省道通行的，应当在施工前五日通过省级新闻媒体向社会公告，并在上一通行路口设置指示标志。
条件下的两项义务
-/
def check_3964195a0ce9_16 : Branch := ⟨.dd, "施工作业确需中断高速公路、国道、省道通行的", "", "在施工前五日通过省级新闻媒体向社会公告", "在上一通行路口设置指示标志"⟩
theorem rule_3964195a0ce9_16 (e) :
    evaluate check_3964195a0ce9_16 e = .opposed ↔ Violated check_3964195a0ce9_16 e :=
  conflict_iff _ _
example : tests check_3964195a0ce9_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第二十一条（节选）　在道路两侧或者立交桥、过街天桥设置、悬挂、张贴广告和其他标语、图案的，不得遮挡交通信号，不得妨碍正常通行。
条件下的两项禁止
-/
def check_3964195a0ce9_21 : Branch := ⟨.bb, "在道路两侧或者立交桥、过街天桥设置、悬挂、张贴广告和其他标语、图案的", "", "遮挡交通信号", "妨碍正常通行"⟩
theorem rule_3964195a0ce9_21 (e) :
    evaluate check_3964195a0ce9_21 e = .opposed ↔ Violated check_3964195a0ce9_21 e :=
  conflict_iff _ _
example : tests check_3964195a0ce9_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第三十二条（节选）　机动车运载需要捆扎的物品的，应当捆扎牢固平稳，不得遮挡视线；
条件下的义务与禁止
-/
def check_3964195a0ce9_32 : Branch := ⟨.db, "机动车运载需要捆扎的物品的", "", "捆扎牢固平稳", "遮挡视线"⟩
theorem rule_3964195a0ce9_32 (e) :
    evaluate check_3964195a0ce9_32 e = .opposed ↔ Violated check_3964195a0ce9_32 e :=
  conflict_iff _ _
example : tests check_3964195a0ce9_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第三十四条（节选）　机动车需要上城市快速路和高速公路行驶的，驾驶人应当事先检查车辆的轮胎、燃料、润滑油、制动器、灯光、灭火器具、反光的故障车警告标志等，并保证安全有效。
条件下的两项义务
-/
def check_3964195a0ce9_34 : Branch := ⟨.dd, "机动车需要上城市快速路和高速公路行驶的", "驾驶人", "事先检查车辆的轮胎、燃料、润滑油、制动器、灯光、灭火器具、反光的故障车警告标志等", "保证安全有效"⟩
theorem rule_3964195a0ce9_34 (e) :
    evaluate check_3964195a0ce9_34 e = .opposed ↔ Violated check_3964195a0ce9_34 e :=
  conflict_iff _ _
example : tests check_3964195a0ce9_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第十七条（节选）　班车客运经营者不得在规定的站点外上客、揽客，不得在途中甩客、强迫旅客换乘车辆或者无故滞留旅客。
两项禁止
-/
def check_aaf8dcfed04b_17 : Branch := ⟨.bb, "", "班车客运经营者", "在规定的站点外上客、揽客", "在途中甩客、强迫旅客换乘车辆或者无故滞留旅客"⟩
theorem rule_aaf8dcfed04b_17 (e) :
    evaluate check_aaf8dcfed04b_17 e = .opposed ↔ Violated check_aaf8dcfed04b_17 e :=
  conflict_iff _ _
example : tests check_aaf8dcfed04b_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第二十六条（节选）　网络预约出租车聚合平台经营者及其合作的网络预约出租车经营者应当明码标价，不得以不正当价格行为扰乱市场秩序、侵害驾驶员和乘客合法权益。
义务与禁止
-/
def check_aaf8dcfed04b_26 : Branch := ⟨.db, "", "网络预约出租车聚合平台经营者及其合作的网络预约出租车经营者", "明码标价", "以不正当价格行为扰乱市场秩序、侵害驾驶员和乘客合法权益"⟩
theorem rule_aaf8dcfed04b_26 (e) :
    evaluate check_aaf8dcfed04b_26 e = .opposed ↔ Violated check_aaf8dcfed04b_26 e :=
  conflict_iff _ _
example : tests check_aaf8dcfed04b_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第二十九条（节选）　出租车客运经营者不得从事起点和终点均在许可经营区域外的载客业务，不得以预设目的地等方式从事定线运输。
两项禁止
-/
def check_aaf8dcfed04b_29 : Branch := ⟨.bb, "", "出租车客运经营者", "从事起点和终点均在许可经营区域外的载客业务", "以预设目的地等方式从事定线运输"⟩
theorem rule_aaf8dcfed04b_29 (e) :
    evaluate check_aaf8dcfed04b_29 e = .opposed ↔ Violated check_aaf8dcfed04b_29 e :=
  conflict_iff _ _
example : tests check_aaf8dcfed04b_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第五十六条（节选）　车辆依法解除扣押后，交通运输主管部门应当通知当事人限期领取车辆；
分句条件义务
-/
def check_aaf8dcfed04b_56 : Branch := ⟨.d, "车辆依法解除扣押后", "交通运输主管部门", "通知当事人限期领取车辆", ""⟩
theorem rule_aaf8dcfed04b_56 (e) :
    evaluate check_aaf8dcfed04b_56 e = .opposed ↔ Violated check_aaf8dcfed04b_56 e :=
  conflict_iff _ _
example : tests check_aaf8dcfed04b_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第十三条（节选）　新建、改建、扩建住宅小区、商业楼宇的，应当依据规划要求合理布局邮政快递末端服务设施设置场所；
分句条件义务
-/
def check_4bce119aadf3_13 : Branch := ⟨.d, "新建、改建、扩建住宅小区、商业楼宇的", "", "依据规划要求合理布局邮政快递末端服务设施设置场所", ""⟩
theorem rule_4bce119aadf3_13 (e) :
    evaluate check_4bce119aadf3_13 e = .opposed ↔ Violated check_4bce119aadf3_13 e :=
  conflict_iff _ _
example : tests check_4bce119aadf3_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第二十一条（节选）　经营快递业务的企业在本省设立、撤销分支机构或者合并、分立的，应当按照国家有关规定，向邮政管理部门备案。
分句条件义务
-/
def check_4bce119aadf3_21 : Branch := ⟨.d, "经营快递业务的企业在本省设立、撤销分支机构或者合并、分立的", "", "按照国家有关规定，向邮政管理部门备案", ""⟩
theorem rule_4bce119aadf3_21 (e) :
    evaluate check_4bce119aadf3_21 e = .opposed ↔ Violated check_4bce119aadf3_21 e :=
  conflict_iff _ _
example : tests check_4bce119aadf3_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第二十二条（节选）　服务承诺事项发生变更的，应当及时按照规定向社会发布服务提示公告。
分句条件义务
-/
def check_4bce119aadf3_22 : Branch := ⟨.d, "服务承诺事项发生变更的", "", "及时按照规定向社会发布服务提示公告", ""⟩
theorem rule_4bce119aadf3_22 (e) :
    evaluate check_4bce119aadf3_22 e = .opposed ↔ Violated check_4bce119aadf3_22 e :=
  conflict_iff _ _
example : tests check_4bce119aadf3_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040df17a47f02
原文节选
第十条（节选）　生态环境部门在审批生态环境影响报告书时，应当征求同级野生植物主管部门的意见。
分句条件义务
-/
def check_172c9066cf00_10 : Branch := ⟨.d, "生态环境部门在审批生态环境影响报告书时", "", "征求同级野生植物主管部门的意见", ""⟩
theorem rule_172c9066cf00_10 (e) :
    evaluate check_172c9066cf00_10 e = .opposed ↔ Violated check_172c9066cf00_10 e :=
  conflict_iff _ _
example : tests check_172c9066cf00_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第九条（节选）　因震情形势变化和经济社会发展的需要确需修改的，应当按照原审批程序报送审批。
分句条件义务
-/
def check_8ce0bf711ffe_9 : Branch := ⟨.d, "因震情形势变化和经济社会发展的需要确需修改的", "", "按照原审批程序报送审批", ""⟩
theorem rule_8ce0bf711ffe_9 (e) :
    evaluate check_8ce0bf711ffe_9 e = .opposed ↔ Violated check_8ce0bf711ffe_9 e :=
  conflict_iff _ _
example : tests check_8ce0bf711ffe_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87dfc1773
原文节选
第五十六条（节选）　县级以上人民政府及其有关部门在办理地震灾后恢复重建项目的规划、用地、建设施工等行政审批事项时，应当按照方便群众、简化手续、提高效率的原则，依法及时予以办理。
分句条件义务
-/
def check_8ce0bf711ffe_56 : Branch := ⟨.d, "县级以上人民政府及其有关部门在办理地震灾后恢复重建项目的规划、用地、建设施工等行政审批事项时", "", "按照方便群众、简化手续、提高效率的原则，依法及时予以办理", ""⟩
theorem rule_8ce0bf711ffe_56 (e) :
    evaluate check_8ce0bf711ffe_56 e = .opposed ↔ Violated check_8ce0bf711ffe_56 e :=
  conflict_iff _ _
example : tests check_8ce0bf711ffe_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第二十九条（节选）　推荐时，应当征得被推荐人的书面同意。
分句条件义务
-/
def check_29e69fa4323d_29 : Branch := ⟨.d, "推荐时", "", "征得被推荐人的书面同意", ""⟩
theorem rule_29e69fa4323d_29 (e) :
    evaluate check_29e69fa4323d_29 e = .opposed ↔ Violated check_29e69fa4323d_29 e :=
  conflict_iff _ _
example : tests check_29e69fa4323d_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第四十六条（节选）　县级以上人民代表大会常务委员会在审议审计查出问题整改情况报告时，人民政府审计机关和问题突出的被审计单位及其主管部门的负责人应当到会听取意见，并接受人民代表大会常务委员会组成人员的询问。
条件下的两项义务
-/
def check_cf2a0aa1c7dd_46 : Branch := ⟨.dd, "县级以上人民代表大会常务委员会在审议审计查出问题整改情况报告时", "人民政府审计机关和问题突出的被审计单位及其主管部门的负责人", "到会听取意见", "接受人民代表大会常务委员会组成人员的询问"⟩
theorem rule_cf2a0aa1c7dd_46 (e) :
    evaluate check_cf2a0aa1c7dd_46 e = .opposed ↔ Violated check_cf2a0aa1c7dd_46 e :=
  conflict_iff _ _
example : tests check_cf2a0aa1c7dd_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第四十一条（节选）　任何单位和个人不得隐瞒、谎报、缓报食品安全事故，不得隐匿、伪造、毁灭有关证据。
两项禁止
-/
def check_a3d89c95c867_41 : Branch := ⟨.bb, "", "任何单位和个人", "隐瞒、谎报、缓报食品安全事故", "隐匿、伪造、毁灭有关证据"⟩
theorem rule_a3d89c95c867_41 (e) :
    evaluate check_a3d89c95c867_41 e = .opposed ↔ Violated check_a3d89c95c867_41 e :=
  conflict_iff _ _
example : tests check_a3d89c95c867_41 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第十七条（节选）　涉及高速公路的项目施工前，应当依法报省交通运输主管部门批准；
分句条件义务
-/
def check_36a9e4726305_17 : Branch := ⟨.d, "涉及高速公路的项目施工前", "", "依法报省交通运输主管部门批准", ""⟩
theorem rule_36a9e4726305_17 (e) :
    evaluate check_36a9e4726305_17 e = .opposed ↔ Violated check_36a9e4726305_17 e :=
  conflict_iff _ _
example : tests check_36a9e4726305_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第二十条（节选）　损坏高速公路及其附属设施的，相关责任人应当立即报告交通运输综合行政执法机构和高速公路经营者；
分句条件义务
-/
def check_36a9e4726305_20 : Branch := ⟨.d, "损坏高速公路及其附属设施的", "相关责任人", "立即报告交通运输综合行政执法机构和高速公路经营者", ""⟩
theorem rule_36a9e4726305_20 (e) :
    evaluate check_36a9e4726305_20 e = .opposed ↔ Violated check_36a9e4726305_20 e :=
  conflict_iff _ _
example : tests check_36a9e4726305_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第二十一条（节选）　载运不可解体超限物品的超限超载货运车辆确需行驶高速公路的，应当经省交通运输主管部门批准；
分句条件义务
-/
def check_36a9e4726305_21 : Branch := ⟨.d, "载运不可解体超限物品的超限超载货运车辆确需行驶高速公路的", "", "经省交通运输主管部门批准", ""⟩
theorem rule_36a9e4726305_21 (e) :
    evaluate check_36a9e4726305_21 e = .opposed ↔ Violated check_36a9e4726305_21 e :=
  conflict_iff _ _
example : tests check_36a9e4726305_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第三十九条（节选）　未经省交通运输主管部门批准，不得擅自关闭服务区。
分句条件禁止
-/
def check_36a9e4726305_39 : Branch := ⟨.b, "未经省交通运输主管部门批准", "", "擅自关闭服务区", ""⟩
theorem rule_36a9e4726305_39 (e) :
    evaluate check_36a9e4726305_39 e = .opposed ↔ Violated check_36a9e4726305_39 e :=
  conflict_iff _ _
example : tests check_36a9e4726305_39 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第四十条（节选）　对于经营困难的，应当给予政策支持。
分句条件义务
-/
def check_36a9e4726305_40 : Branch := ⟨.d, "对于经营困难的", "", "给予政策支持", ""⟩
theorem rule_36a9e4726305_40 (e) :
    evaluate check_36a9e4726305_40 e = .opposed ↔ Violated check_36a9e4726305_40 e :=
  conflict_iff _ _
example : tests check_36a9e4726305_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第十六条（节选）　确需修改时，应当按照规划编制程序经原批准机关批准，并向社会公布。
条件下的两项义务
-/
def check_af5bc69ebd3e_16 : Branch := ⟨.dd, "确需修改时", "", "按照规划编制程序经原批准机关批准", "向社会公布"⟩
theorem rule_af5bc69ebd3e_16 (e) :
    evaluate check_af5bc69ebd3e_16 e = .opposed ↔ Violated check_af5bc69ebd3e_16 e :=
  conflict_iff _ _
example : tests check_af5bc69ebd3e_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第二十三条（节选）　确实无法避免降低行洪和调蓄能力、缩小水域面积的，应当同时建设等效替代工程或者采取其他功能补救措施。
分句条件义务
-/
def check_ae42efeacc0d_23 : Branch := ⟨.d, "确实无法避免降低行洪和调蓄能力、缩小水域面积的", "", "同时建设等效替代工程或者采取其他功能补救措施", ""⟩
theorem rule_ae42efeacc0d_23 (e) :
    evaluate check_ae42efeacc0d_23 e = .opposed ↔ Violated check_ae42efeacc0d_23 e :=
  conflict_iff _ _
example : tests check_ae42efeacc0d_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第三十四条（节选）　黄河工程发生险情时，当地人民政府和防汛指挥机构应当及时组织人力、物力进行抢护，并按照报险办法立即上报上级主管部门。
条件下的两项义务
-/
def check_ae42efeacc0d_34 : Branch := ⟨.dd, "黄河工程发生险情时", "当地人民政府和防汛指挥机构", "及时组织人力、物力进行抢护", "按照报险办法立即上报上级主管部门"⟩
theorem rule_ae42efeacc0d_34 (e) :
    evaluate check_ae42efeacc0d_34 e = .opposed ↔ Violated check_ae42efeacc0d_34 e :=
  conflict_iff _ _
example : tests check_ae42efeacc0d_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019405f7e3251c18
原文节选
第四十三条（节选）　造成损坏或者无法归还的，应当给予补偿。
分句条件义务
-/
def check_ae42efeacc0d_43 : Branch := ⟨.d, "造成损坏或者无法归还的", "", "给予补偿", ""⟩
theorem rule_ae42efeacc0d_43 (e) :
    evaluate check_ae42efeacc0d_43 e = .opposed ↔ Violated check_ae42efeacc0d_43 e :=
  conflict_iff _ _
example : tests check_ae42efeacc0d_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第十条（节选）　劝阻、制止无效的，应当及时向消防救援机构或者所在地的乡镇人民政府、街道办事处报告；
分句条件义务
-/
def check_0c1eaaead68c_10 : Branch := ⟨.d, "劝阻、制止无效的", "", "及时向消防救援机构或者所在地的乡镇人民政府、街道办事处报告", ""⟩
theorem rule_0c1eaaead68c_10 (e) :
    evaluate check_0c1eaaead68c_10 e = .opposed ↔ Violated check_0c1eaaead68c_10 e :=
  conflict_iff _ _
example : tests check_0c1eaaead68c_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第十四条（节选）　供水、供电、供气、供热、通信等企业在居民住宅区进行设备安装、线路敷设和维修养护时，应当规范施工，不得破坏居民住宅区的消防安全条件和设施。
条件下的义务与禁止
-/
def check_0c1eaaead68c_14 : Branch := ⟨.db, "供水、供电、供气、供热、通信等企业在居民住宅区进行设备安装、线路敷设和维修养护时", "", "规范施工", "破坏居民住宅区的消防安全条件和设施"⟩
theorem rule_0c1eaaead68c_14 (e) :
    evaluate check_0c1eaaead68c_14 e = .opposed ↔ Violated check_0c1eaaead68c_14 e :=
  conflict_iff _ _
example : tests check_0c1eaaead68c_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第十九条（节选）　短期内难以消除的，应当采取增设消防水源、配备消防器材、规范管线敷设、开辟消防疏散通道等消防安全措施，并制定应急疏散预案。
条件下的两项义务
-/
def check_0c1eaaead68c_19 : Branch := ⟨.dd, "短期内难以消除的", "", "采取增设消防水源、配备消防器材、规范管线敷设、开辟消防疏散通道等消防安全措施", "制定应急疏散预案"⟩
theorem rule_0c1eaaead68c_19 (e) :
    evaluate check_0c1eaaead68c_19 e = .opposed ↔ Violated check_0c1eaaead68c_19 e :=
  conflict_iff _ _
example : tests check_0c1eaaead68c_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第五十一条（节选）　受托股权代持机构在股权退出时，应当按照约定方式退出；
分句条件义务
-/
def check_031ee4911312_51 : Branch := ⟨.d, "受托股权代持机构在股权退出时", "", "按照约定方式退出", ""⟩
theorem rule_031ee4911312_51 (e) :
    evaluate check_031ee4911312_51 e = .opposed ↔ Violated check_031ee4911312_51 e :=
  conflict_iff _ _
example : tests check_031ee4911312_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
