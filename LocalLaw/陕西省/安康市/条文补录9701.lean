import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第十三条（节选）　服务对象可以自主选择语音、文字、图片、视频等方式提出诉求。
可选事项正反记录核对
-/
def check_59eb8441898c_13 : Rule :=
  ⟨"服务对象", .choice, "自主选择语音、文字、图片、视频等方式提出诉求"⟩
theorem rule_59eb8441898c_13 (e : Evidence) :
    (review check_59eb8441898c_13 e = present check_59eb8441898c_13.mode ↔ eligible check_59eb8441898c_13 e ∧
      e.confirms check_59eb8441898c_13.conduct = .yes ∧ e.refutes check_59eb8441898c_13.conduct = .no) ∧
    (review check_59eb8441898c_13 e = absent check_59eb8441898c_13.mode ↔ eligible check_59eb8441898c_13 e ∧
      e.confirms check_59eb8441898c_13.conduct = .no ∧ e.refutes check_59eb8441898c_13.conduct = .yes) ∧
    (review check_59eb8441898c_13 e = .conflict ↔ eligible check_59eb8441898c_13 e ∧
      e.confirms check_59eb8441898c_13.conduct = .yes ∧ e.refutes check_59eb8441898c_13.conduct = .yes) :=
  outcomes check_59eb8441898c_13 e
example : tests check_59eb8441898c_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第五条（节选）　中小学劳动教育应当把握育人导向、遵循教育规律、体现时代特征、强化综合实施、坚持因地制宜。
应为事项正反记录核对
-/
def check_5861900f2674_5 : Rule :=
  ⟨"中小学劳动教育", .duty, "把握育人导向、遵循教育规律、体现时代特征、强化综合实施、坚持因地制宜"⟩
theorem rule_5861900f2674_5 (e : Evidence) :
    (review check_5861900f2674_5 e = present check_5861900f2674_5.mode ↔ eligible check_5861900f2674_5 e ∧
      e.confirms check_5861900f2674_5.conduct = .yes ∧ e.refutes check_5861900f2674_5.conduct = .no) ∧
    (review check_5861900f2674_5 e = absent check_5861900f2674_5.mode ↔ eligible check_5861900f2674_5 e ∧
      e.confirms check_5861900f2674_5.conduct = .no ∧ e.refutes check_5861900f2674_5.conduct = .yes) ∧
    (review check_5861900f2674_5 e = .conflict ↔ eligible check_5861900f2674_5 e ∧
      e.confirms check_5861900f2674_5.conduct = .yes ∧ e.refutes check_5861900f2674_5.conduct = .yes) :=
  outcomes check_5861900f2674_5 e
example : tests check_5861900f2674_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第九条（节选）　共同生活的具有完全民事行为能力的其他家庭成员应当协助和配合中小学生的父母或者其他监护人开展中小学劳动教育。
应为事项正反记录核对
-/
def check_5861900f2674_9 : Rule :=
  ⟨"共同生活的具有完全民事行为能力的其他家庭成员", .duty, "协助和配合中小学生的父母或者其他监护人开展中小学劳动教育"⟩
theorem rule_5861900f2674_9 (e : Evidence) :
    (review check_5861900f2674_9 e = present check_5861900f2674_9.mode ↔ eligible check_5861900f2674_9 e ∧
      e.confirms check_5861900f2674_9.conduct = .yes ∧ e.refutes check_5861900f2674_9.conduct = .no) ∧
    (review check_5861900f2674_9 e = absent check_5861900f2674_9.mode ↔ eligible check_5861900f2674_9 e ∧
      e.confirms check_5861900f2674_9.conduct = .no ∧ e.refutes check_5861900f2674_9.conduct = .yes) ∧
    (review check_5861900f2674_9 e = .conflict ↔ eligible check_5861900f2674_9 e ∧
      e.confirms check_5861900f2674_9.conduct = .yes ∧ e.refutes check_5861900f2674_9.conduct = .yes) :=
  outcomes check_5861900f2674_9 e
example : tests check_5861900f2674_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安康市中小学劳动教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
原文节选
第十一条（节选）　父母或者其他监护人应当积极配合、支持参与中小学校组织的劳动教育指导服务和实践活动，督促中小学生完成学校安排的劳动任务，共同提高中小学生劳动素养。
应为事项正反记录核对
-/
def check_5861900f2674_11 : Rule :=
  ⟨"父母或者其他监护人", .duty, "积极配合、支持参与中小学校组织的劳动教育指导服务和实践活动，督促中小学生完成学校安排的劳动任务，共同提高中小学生劳动素养"⟩
theorem rule_5861900f2674_11 (e : Evidence) :
    (review check_5861900f2674_11 e = present check_5861900f2674_11.mode ↔ eligible check_5861900f2674_11 e ∧
      e.confirms check_5861900f2674_11.conduct = .yes ∧ e.refutes check_5861900f2674_11.conduct = .no) ∧
    (review check_5861900f2674_11 e = absent check_5861900f2674_11.mode ↔ eligible check_5861900f2674_11 e ∧
      e.confirms check_5861900f2674_11.conduct = .no ∧ e.refutes check_5861900f2674_11.conduct = .yes) ∧
    (review check_5861900f2674_11 e = .conflict ↔ eligible check_5861900f2674_11 e ∧
      e.confirms check_5861900f2674_11.conduct = .yes ∧ e.refutes check_5861900f2674_11.conduct = .yes) :=
  outcomes check_5861900f2674_11 e
example : tests check_5861900f2674_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第三十五条（节选）　提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_3ecba978946f_35 : Rule :=
  ⟨"提请常务委员会会议审议的法规案，有关的专门委员会或者工作委员会", .choice, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_3ecba978946f_35 (e : Evidence) :
    (review check_3ecba978946f_35 e = present check_3ecba978946f_35.mode ↔ eligible check_3ecba978946f_35 e ∧
      e.confirms check_3ecba978946f_35.conduct = .yes ∧ e.refutes check_3ecba978946f_35.conduct = .no) ∧
    (review check_3ecba978946f_35 e = absent check_3ecba978946f_35.mode ↔ eligible check_3ecba978946f_35 e ∧
      e.confirms check_3ecba978946f_35.conduct = .no ∧ e.refutes check_3ecba978946f_35.conduct = .yes) ∧
    (review check_3ecba978946f_35 e = .conflict ↔ eligible check_3ecba978946f_35 e ∧
      e.confirms check_3ecba978946f_35.conduct = .yes ∧ e.refutes check_3ecba978946f_35.conduct = .yes) :=
  outcomes check_3ecba978946f_35 e
example : tests check_3ecba978946f_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第五十条（节选）　市地方性法规修改后，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_3ecba978946f_50 : Rule :=
  ⟨"市地方性法规修改后，", .duty, "公布新的法规文本"⟩
theorem rule_3ecba978946f_50 (e : Evidence) :
    (review check_3ecba978946f_50 e = present check_3ecba978946f_50.mode ↔ eligible check_3ecba978946f_50 e ∧
      e.confirms check_3ecba978946f_50.conduct = .yes ∧ e.refutes check_3ecba978946f_50.conduct = .no) ∧
    (review check_3ecba978946f_50 e = absent check_3ecba978946f_50.mode ↔ eligible check_3ecba978946f_50 e ∧
      e.confirms check_3ecba978946f_50.conduct = .no ∧ e.refutes check_3ecba978946f_50.conduct = .yes) ∧
    (review check_3ecba978946f_50 e = .conflict ↔ eligible check_3ecba978946f_50 e ∧
      e.confirms check_3ecba978946f_50.conduct = .yes ∧ e.refutes check_3ecba978946f_50.conduct = .yes) :=
  outcomes check_3ecba978946f_50 e
example : tests check_3ecba978946f_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安康市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f26dae1fe7841
原文节选
第四条（节选）　居家养老服务应当以居家老年人的养老服务需求为导向，坚持党委领导、政府主导、家庭尽责、社会参与、保障基本、普惠多样、就近就便、自愿选择的原则。
应为事项正反记录核对
-/
def check_7b9186209e1a_4 : Rule :=
  ⟨"居家养老服务", .duty, "以居家老年人的养老服务需求为导向，坚持党委领导、政府主导、家庭尽责、社会参与、保障基本、普惠多样、就近就便、自愿选择的原则"⟩
theorem rule_7b9186209e1a_4 (e : Evidence) :
    (review check_7b9186209e1a_4 e = present check_7b9186209e1a_4.mode ↔ eligible check_7b9186209e1a_4 e ∧
      e.confirms check_7b9186209e1a_4.conduct = .yes ∧ e.refutes check_7b9186209e1a_4.conduct = .no) ∧
    (review check_7b9186209e1a_4 e = absent check_7b9186209e1a_4.mode ↔ eligible check_7b9186209e1a_4 e ∧
      e.confirms check_7b9186209e1a_4.conduct = .no ∧ e.refutes check_7b9186209e1a_4.conduct = .yes) ∧
    (review check_7b9186209e1a_4 e = .conflict ↔ eligible check_7b9186209e1a_4 e ∧
      e.confirms check_7b9186209e1a_4.conduct = .yes ∧ e.refutes check_7b9186209e1a_4.conduct = .yes) :=
  outcomes check_7b9186209e1a_4 e
example : tests check_7b9186209e1a_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安康市暴雨灾害预警与响应规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
原文节选
第十三条（节选）　市、县、镇级防汛指挥机构成员单位应当关注暴雨发展变化情况，做好防御准备。
应为事项正反记录核对
-/
def check_4936727d4114_13 : Rule :=
  ⟨"市、县、镇级防汛指挥机构成员单位", .duty, "关注暴雨发展变化情况，做好防御准备"⟩
theorem rule_4936727d4114_13 (e : Evidence) :
    (review check_4936727d4114_13 e = present check_4936727d4114_13.mode ↔ eligible check_4936727d4114_13 e ∧
      e.confirms check_4936727d4114_13.conduct = .yes ∧ e.refutes check_4936727d4114_13.conduct = .no) ∧
    (review check_4936727d4114_13 e = absent check_4936727d4114_13.mode ↔ eligible check_4936727d4114_13 e ∧
      e.confirms check_4936727d4114_13.conduct = .no ∧ e.refutes check_4936727d4114_13.conduct = .yes) ∧
    (review check_4936727d4114_13 e = .conflict ↔ eligible check_4936727d4114_13 e ∧
      e.confirms check_4936727d4114_13.conduct = .yes ∧ e.refutes check_4936727d4114_13.conduct = .yes) :=
  outcomes check_4936727d4114_13 e
example : tests check_4936727d4114_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第三条（节选）　机动车停车管理应当坚持政府主导、社会共治、建管并重、智慧高效、方便群众的原则，建立以建筑配套建设停车为主，道路路外公共停车为辅，道路路内停车为补充的停车保障体系。
应为事项正反记录核对
-/
def check_70263bde4585_3 : Rule :=
  ⟨"机动车停车管理", .duty, "坚持政府主导、社会共治、建管并重、智慧高效、方便群众的原则，建立以建筑配套建设停车为主，道路路外公共停车为辅，道路路内停车为补充的停车保障体系"⟩
theorem rule_70263bde4585_3 (e : Evidence) :
    (review check_70263bde4585_3 e = present check_70263bde4585_3.mode ↔ eligible check_70263bde4585_3 e ∧
      e.confirms check_70263bde4585_3.conduct = .yes ∧ e.refutes check_70263bde4585_3.conduct = .no) ∧
    (review check_70263bde4585_3 e = absent check_70263bde4585_3.mode ↔ eligible check_70263bde4585_3 e ∧
      e.confirms check_70263bde4585_3.conduct = .no ∧ e.refutes check_70263bde4585_3.conduct = .yes) ∧
    (review check_70263bde4585_3 e = .conflict ↔ eligible check_70263bde4585_3 e ∧
      e.confirms check_70263bde4585_3.conduct = .yes ∧ e.refutes check_70263bde4585_3.conduct = .yes) :=
  outcomes check_70263bde4585_3 e
example : tests check_70263bde4585_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安康市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd68c4a034daa
原文节选
第二十四条（节选）　停车场经营者应当对数据的真实性和准确性负责，并采取有效措施保障个人隐私和数据安全。
应为事项正反记录核对
-/
def check_70263bde4585_24 : Rule :=
  ⟨"停车场经营者", .duty, "对数据的真实性和准确性负责，并采取有效措施保障个人隐私和数据安全"⟩
theorem rule_70263bde4585_24 (e : Evidence) :
    (review check_70263bde4585_24 e = present check_70263bde4585_24.mode ↔ eligible check_70263bde4585_24 e ∧
      e.confirms check_70263bde4585_24.conduct = .yes ∧ e.refutes check_70263bde4585_24.conduct = .no) ∧
    (review check_70263bde4585_24 e = absent check_70263bde4585_24.mode ↔ eligible check_70263bde4585_24 e ∧
      e.confirms check_70263bde4585_24.conduct = .no ∧ e.refutes check_70263bde4585_24.conduct = .yes) ∧
    (review check_70263bde4585_24 e = .conflict ↔ eligible check_70263bde4585_24 e ∧
      e.confirms check_70263bde4585_24.conduct = .yes ∧ e.refutes check_70263bde4585_24.conduct = .yes) :=
  outcomes check_70263bde4585_24 e
example : tests check_70263bde4585_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安康市汉阴凤堰梯田保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2157be50648e
原文节选
第二十三条（节选）　汉阴县人民政府、凤堰梯田所在地的镇人民政府应当在凤堰梯田保护区域严格执行产业准入清单制度，落实生态环境保护责任，严格建设项目审批，加强事中事后监管。
应为事项正反记录核对
-/
def check_f31e7a2909a0_23 : Rule :=
  ⟨"汉阴县人民政府、凤堰梯田所在地的镇人民政府", .duty, "在凤堰梯田保护区域严格执行产业准入清单制度，落实生态环境保护责任，严格建设项目审批，加强事中事后监管"⟩
theorem rule_f31e7a2909a0_23 (e : Evidence) :
    (review check_f31e7a2909a0_23 e = present check_f31e7a2909a0_23.mode ↔ eligible check_f31e7a2909a0_23 e ∧
      e.confirms check_f31e7a2909a0_23.conduct = .yes ∧ e.refutes check_f31e7a2909a0_23.conduct = .no) ∧
    (review check_f31e7a2909a0_23 e = absent check_f31e7a2909a0_23.mode ↔ eligible check_f31e7a2909a0_23 e ∧
      e.confirms check_f31e7a2909a0_23.conduct = .no ∧ e.refutes check_f31e7a2909a0_23.conduct = .yes) ∧
    (review check_f31e7a2909a0_23 e = .conflict ↔ eligible check_f31e7a2909a0_23 e ∧
      e.confirms check_f31e7a2909a0_23.conduct = .yes ∧ e.refutes check_f31e7a2909a0_23.conduct = .yes) :=
  outcomes check_f31e7a2909a0_23 e
example : tests check_f31e7a2909a0_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第十六条（节选）　新建物业服务区域实行前期物业服务管理，建设单位应当与选聘的物业服务人签订前期物业服务合同。
应为事项正反记录核对
-/
def check_653562bb8a03_16 : Rule :=
  ⟨"新建物业服务区域实行前期物业服务管理，建设单位", .duty, "与选聘的物业服务人签订前期物业服务合同"⟩
theorem rule_653562bb8a03_16 (e : Evidence) :
    (review check_653562bb8a03_16 e = present check_653562bb8a03_16.mode ↔ eligible check_653562bb8a03_16 e ∧
      e.confirms check_653562bb8a03_16.conduct = .yes ∧ e.refutes check_653562bb8a03_16.conduct = .no) ∧
    (review check_653562bb8a03_16 e = absent check_653562bb8a03_16.mode ↔ eligible check_653562bb8a03_16 e ∧
      e.confirms check_653562bb8a03_16.conduct = .no ∧ e.refutes check_653562bb8a03_16.conduct = .yes) ∧
    (review check_653562bb8a03_16 e = .conflict ↔ eligible check_653562bb8a03_16 e ∧
      e.confirms check_653562bb8a03_16.conduct = .yes ∧ e.refutes check_653562bb8a03_16.conduct = .yes) :=
  outcomes check_653562bb8a03_16 e
example : tests check_653562bb8a03_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第三十二条（节选）　业主大会定期会议应当按照业主大会议事规则的规定召开。
应为事项正反记录核对
-/
def check_653562bb8a03_32 : Rule :=
  ⟨"业主大会定期会议", .duty, "按照业主大会议事规则的规定召开"⟩
theorem rule_653562bb8a03_32 (e : Evidence) :
    (review check_653562bb8a03_32 e = present check_653562bb8a03_32.mode ↔ eligible check_653562bb8a03_32 e ∧
      e.confirms check_653562bb8a03_32.conduct = .yes ∧ e.refutes check_653562bb8a03_32.conduct = .no) ∧
    (review check_653562bb8a03_32 e = absent check_653562bb8a03_32.mode ↔ eligible check_653562bb8a03_32 e ∧
      e.confirms check_653562bb8a03_32.conduct = .no ∧ e.refutes check_653562bb8a03_32.conduct = .yes) ∧
    (review check_653562bb8a03_32 e = .conflict ↔ eligible check_653562bb8a03_32 e ∧
      e.confirms check_653562bb8a03_32.conduct = .yes ∧ e.refutes check_653562bb8a03_32.conduct = .yes) :=
  outcomes check_653562bb8a03_32 e
example : tests check_653562bb8a03_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文节选
第四条（节选）　街道居民议事工作应当坚持中国共产党的领导，依法开展议事活动，密切联系群众，真实反映居民意愿。
应为事项正反记录核对
-/
def check_f027bfb22b4c_4 : Rule :=
  ⟨"街道居民议事工作", .duty, "坚持中国共产党的领导，依法开展议事活动，密切联系群众，真实反映居民意愿"⟩
theorem rule_f027bfb22b4c_4 (e : Evidence) :
    (review check_f027bfb22b4c_4 e = present check_f027bfb22b4c_4.mode ↔ eligible check_f027bfb22b4c_4 e ∧
      e.confirms check_f027bfb22b4c_4.conduct = .yes ∧ e.refutes check_f027bfb22b4c_4.conduct = .no) ∧
    (review check_f027bfb22b4c_4 e = absent check_f027bfb22b4c_4.mode ↔ eligible check_f027bfb22b4c_4 e ∧
      e.confirms check_f027bfb22b4c_4.conduct = .no ∧ e.refutes check_f027bfb22b4c_4.conduct = .yes) ∧
    (review check_f027bfb22b4c_4 e = .conflict ↔ eligible check_f027bfb22b4c_4 e ∧
      e.confirms check_f027bfb22b4c_4.conduct = .yes ∧ e.refutes check_f027bfb22b4c_4.conduct = .yes) :=
  outcomes check_f027bfb22b4c_4 e
example : tests check_f027bfb22b4c_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
