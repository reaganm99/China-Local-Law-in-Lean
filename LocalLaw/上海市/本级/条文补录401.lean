import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第六条（节选）　不动产登记机构应当指定专人负责不动产登记簿的保管，并建立健全相应的安全责任制度。
并列义务
-/
def check_bf55877ae53a_6 : Clause := .both "不动产登记机构" "指定专人负责不动产登记簿的保管" "建立健全相应的安全责任制度"
theorem rule_bf55877ae53a_6 (f : Key → Fact) :
    evaluate check_bf55877ae53a_6 f = .opposed ↔ Opposed check_bf55877ae53a_6 f :=
  opposed_iff _ _
example : probes check_bf55877ae53a_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第八条（节选）　申请不动产首次登记或者涉及不动产界址、空间界限、面积等变化的不动产变更登记的，应当进行权籍调查。
条件义务
-/
def check_bf55877ae53a_8 : Clause := .duty "申请不动产首次登记或者涉及不动产界址、空间界限、面积等变化的不动产变更登记的" "" "进行权籍调查"
theorem rule_bf55877ae53a_8 (f : Key → Fact) :
    evaluate check_bf55877ae53a_8 f = .opposed ↔ Opposed check_bf55877ae53a_8 f :=
  opposed_iff _ _
example : probes check_bf55877ae53a_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第十条（节选）　不动产登记机构应当向社会公布能够通过实时互通共享获取的信息目录，并及时更新。
并列义务
-/
def check_bf55877ae53a_10 : Clause := .both "不动产登记机构" "向社会公布能够通过实时互通共享获取的信息目录" "及时更新"
theorem rule_bf55877ae53a_10 (f : Key → Fact) :
    evaluate check_bf55877ae53a_10 f = .opposed ↔ Opposed check_bf55877ae53a_10 f :=
  opposed_iff _ _
example : probes check_bf55877ae53a_10 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第十二条（节选）　申请材料不齐全或者不符合法定形式的，应当当场书面告知申请人不予受理并一次性告知需要补正的全部内容。
条件义务
-/
def check_bf55877ae53a_12 : Clause := .duty "申请材料不齐全或者不符合法定形式的" "" "当场书面告知申请人不予受理并一次性告知需要补正的全部内容"
theorem rule_bf55877ae53a_12 (f : Key → Fact) :
    evaluate check_bf55877ae53a_12 f = .opposed ↔ Opposed check_bf55877ae53a_12 f :=
  opposed_iff _ _
example : probes check_bf55877ae53a_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第十五条（节选）　符合不动产登记规定的，不动产登记机构应当将登记事项记载于不动产登记簿。
条件义务
-/
def check_bf55877ae53a_15 : Clause := .duty "符合不动产登记规定的" "不动产登记机构" "将登记事项记载于不动产登记簿"
theorem rule_bf55877ae53a_15 (f : Key → Fact) :
    evaluate check_bf55877ae53a_15 f = .opposed ↔ Opposed check_bf55877ae53a_15 f :=
  opposed_iff _ _
example : probes check_bf55877ae53a_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第二十三条（节选）　同一土地使用权人的用地方式由划拨转为出让等有偿使用方式的，应当申请建设用地使用权首次登记。
条件义务
-/
def check_bf55877ae53a_23 : Clause := .duty "同一土地使用权人的用地方式由划拨转为出让等有偿使用方式的" "" "申请建设用地使用权首次登记"
theorem rule_bf55877ae53a_23 (f : Key → Fact) :
    evaluate check_bf55877ae53a_23 f = .opposed ↔ Opposed check_bf55877ae53a_23 f :=
  opposed_iff _ _
example : probes check_bf55877ae53a_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第二十七条（节选）　当事人采用书面形式订立居住权合同或者以遗嘱方式设立居住权的，应当持居住权合同或者遗嘱等材料申请居住权首次登记。
条件义务
-/
def check_bf55877ae53a_27 : Clause := .duty "当事人采用书面形式订立居住权合同或者以遗嘱方式设立居住权的" "" "持居住权合同或者遗嘱等材料申请居住权首次登记"
theorem rule_bf55877ae53a_27 (f : Key → Fact) :
    evaluate check_bf55877ae53a_27 f = .opposed ↔ Opposed check_bf55877ae53a_27 f :=
  opposed_iff _ _
example : probes check_bf55877ae53a_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第三十三条（节选）　不动产登记机构认为查封事项存在异议的，应当依法向有关机关提出审查建议。
条件义务
-/
def check_bf55877ae53a_33 : Clause := .duty "不动产登记机构认为查封事项存在异议的" "" "依法向有关机关提出审查建议"
theorem rule_bf55877ae53a_33 (f : Key → Fact) :
    evaluate check_bf55877ae53a_33 f = .opposed ↔ Opposed check_bf55877ae53a_33 f :=
  opposed_iff _ _
example : probes check_bf55877ae53a_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市专利保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec3d072bf2
原文节选
第十八条（节选）　请求市知识产权局处理专利侵权纠纷的，应当提交专利侵权纠纷处理请求书和有关证据。
条件义务
-/
def check_2bfa62861a85_18 : Clause := .duty "请求市知识产权局处理专利侵权纠纷的" "" "提交专利侵权纠纷处理请求书和有关证据"
theorem rule_2bfa62861a85_18 (f : Key → Fact) :
    evaluate check_2bfa62861a85_18 f = .opposed ↔ Opposed check_2bfa62861a85_18 f :=
  opposed_iff _ _
example : probes check_2bfa62861a85_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第二十四条（节选）　市、区人民政府应当发展中医药预防、保健服务，并按照有关规定将其纳入基本公共卫生服务项目统筹实施。
并列义务
-/
def check_081afdb5775d_24 : Clause := .both "市、区人民政府" "发展中医药预防、保健服务" "按照有关规定将其纳入基本公共卫生服务项目统筹实施"
theorem rule_081afdb5775d_24 (f : Key → Fact) :
    evaluate check_081afdb5775d_24 f = .opposed ↔ Opposed check_081afdb5775d_24 f :=
  opposed_iff _ _
example : probes check_081afdb5775d_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第三十条（节选）　中药材、中药饮片的经营者应当建立进货查验和购销记录制度，并标明中药材产地。
并列义务
-/
def check_081afdb5775d_30 : Clause := .both "中药材、中药饮片的经营者" "建立进货查验和购销记录制度" "标明中药材产地"
theorem rule_081afdb5775d_30 (f : Key → Fact) :
    evaluate check_081afdb5775d_30 f = .opposed ↔ Opposed check_081afdb5775d_30 f :=
  opposed_iff _ _
example : probes check_081afdb5775d_30 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第三十二条（节选）　医疗机构委托有关单位提供中药饮片代煎服务的，应当委托中药饮片生产、经营等具有相应卫生条件、仪器设备、专业技术人员的单位。
条件义务
-/
def check_081afdb5775d_32 : Clause := .duty "医疗机构委托有关单位提供中药饮片代煎服务的" "" "委托中药饮片生产、经营等具有相应卫生条件、仪器设备、专业技术人员的单位"
theorem rule_081afdb5775d_32 (f : Key → Fact) :
    evaluate check_081afdb5775d_32 f = .opposed ↔ Opposed check_081afdb5775d_32 f :=
  opposed_iff _ _
example : probes check_081afdb5775d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第四十条（节选）　市中医药管理部门应当组织遴选中医药学术传承项目和传承人，并为传承活动提供必要条件。
并列义务
-/
def check_081afdb5775d_40 : Clause := .both "市中医药管理部门" "组织遴选中医药学术传承项目和传承人" "为传承活动提供必要条件"
theorem rule_081afdb5775d_40 (f : Key → Fact) :
    evaluate check_081afdb5775d_40 f = .opposed ↔ Opposed check_081afdb5775d_40 f :=
  opposed_iff _ _
example : probes check_081afdb5775d_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第五十四条（节选）　市药品监管部门应当依据职责加强对中药材、中药饮片、医疗机构中药制剂质量的监督抽查，并定期公告质量抽查检验结果。
并列义务
-/
def check_081afdb5775d_54 : Clause := .both "市药品监管部门" "依据职责加强对中药材、中药饮片、医疗机构中药制剂质量的监督抽查" "定期公告质量抽查检验结果"
theorem rule_081afdb5775d_54 (f : Key → Fact) :
    evaluate check_081afdb5775d_54 f = .opposed ↔ Opposed check_081afdb5775d_54 f :=
  opposed_iff _ _
example : probes check_081afdb5775d_54 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第十三条（节选）　因科学研究、人工繁育、展示等特殊情况需要出售、收购、运输、利用中华鲟或者其制品的，应当按照国家有关规定获得批准。
条件义务
-/
def check_33c7f98e845e_13 : Clause := .duty "因科学研究、人工繁育、展示等特殊情况需要出售、收购、运输、利用中华鲟或者其制品的" "" "按照国家有关规定获得批准"
theorem rule_33c7f98e845e_13 (f : Key → Fact) :
    evaluate check_33c7f98e845e_13 f = .opposed ↔ Opposed check_33c7f98e845e_13 f :=
  opposed_iff _ _
example : probes check_33c7f98e845e_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第十四条（节选）　取得特许捕捉证的，应当按照特许捕捉证规定的数量、地点、期限、工具和方法进行捕捉。
条件义务
-/
def check_33c7f98e845e_14 : Clause := .duty "取得特许捕捉证的" "" "按照特许捕捉证规定的数量、地点、期限、工具和方法进行捕捉"
theorem rule_33c7f98e845e_14 (f : Key → Fact) :
    evaluate check_33c7f98e845e_14 f = .opposed ↔ Opposed check_33c7f98e845e_14 f :=
  opposed_iff _ _
example : probes check_33c7f98e845e_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第十五条（节选）　任何单位和个人误捕中华鲟的，应当立即无条件放生。
条件义务
-/
def check_33c7f98e845e_15 : Clause := .duty "任何单位和个人误捕中华鲟的" "" "立即无条件放生"
theorem rule_33c7f98e845e_15 (f : Key → Fact) :
    evaluate check_33c7f98e845e_15 f = .opposed ↔ Opposed check_33c7f98e845e_15 f :=
  opposed_iff _ _
example : probes check_33c7f98e845e_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第十四条（节选）　当事人要求调解的，区教育行政部门应当自受理之日起三个月内调解结束。
条件义务
-/
def check_911c981b2ee7_14 : Clause := .duty "当事人要求调解的" "区教育行政部门" "自受理之日起三个月内调解结束"
theorem rule_911c981b2ee7_14 (f : Key → Fact) :
    evaluate check_911c981b2ee7_14 f = .opposed ↔ Opposed check_911c981b2ee7_14 f :=
  opposed_iff _ _
example : probes check_911c981b2ee7_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第三十九条（节选）　司法机关、仲裁机构、行政管理部门、处理产品质量纠纷的有关社会团体以及产品质量争议双方当事人需要进行产品质量鉴定的，应当委托产品质量鉴定组织单位进行。
条件义务
-/
def check_2515c7d45b79_39 : Clause := .duty "司法机关、仲裁机构、行政管理部门、处理产品质量纠纷的有关社会团体以及产品质量争议双方当事人需要进行产品质量鉴定的" "" "委托产品质量鉴定组织单位进行"
theorem rule_2515c7d45b79_39 (f : Key → Fact) :
    evaluate check_2515c7d45b79_39 f = .opposed ↔ Opposed check_2515c7d45b79_39 f :=
  opposed_iff _ _
example : probes check_2515c7d45b79_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第九条（节选）　代表建议、批评和意见及其办理情况涉及国家秘密的，有关机关、组织和代表应当依法做好保密工作。
条件义务
-/
def check_51bcb0cf8e0a_9 : Clause := .duty "代表建议、批评和意见及其办理情况涉及国家秘密的" "有关机关、组织和代表" "依法做好保密工作"
theorem rule_51bcb0cf8e0a_9 (f : Key → Fact) :
    evaluate check_51bcb0cf8e0a_9 f = .opposed ↔ Opposed check_51bcb0cf8e0a_9 f :=
  opposed_iff _ _
example : probes check_51bcb0cf8e0a_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第十九条（节选）　因法律、法规、政策的规定或者受条件限制确实不能解决的，应当如实向代表说明。
条件义务
-/
def check_51bcb0cf8e0a_19 : Clause := .duty "因法律、法规、政策的规定或者受条件限制确实不能解决的" "" "如实向代表说明"
theorem rule_51bcb0cf8e0a_19 (f : Key → Fact) :
    evaluate check_51bcb0cf8e0a_19 f = .opposed ↔ Opposed check_51bcb0cf8e0a_19 f :=
  opposed_iff _ _
example : probes check_51bcb0cf8e0a_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人民代表大会关于代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c3259f1c87
原文节选
第二十二条（节选）　代表对办理态度或者办理结果不满意的，应当填写具体意见。
条件义务
-/
def check_51bcb0cf8e0a_22 : Clause := .duty "代表对办理态度或者办理结果不满意的" "" "填写具体意见"
theorem rule_51bcb0cf8e0a_22 (f : Key → Fact) :
    evaluate check_51bcb0cf8e0a_22 f = .opposed ↔ Opposed check_51bcb0cf8e0a_22 f :=
  opposed_iff _ _
example : probes check_51bcb0cf8e0a_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人民代表大会关于代表议案的规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9c29eb31c82
原文节选
第二十三条（节选）　市人民代表大会或者其常务委员会会议审议的地方性法规草案、重大事项决定草案等吸纳了代表议案有关内容的，应当在有关起草说明中予以阐述。
条件义务
-/
def check_8b14ba6289a5_23 : Clause := .duty "市人民代表大会或者其常务委员会会议审议的地方性法规草案、重大事项决定草案等吸纳了代表议案有关内容的" "" "在有关起草说明中予以阐述"
theorem rule_8b14ba6289a5_23 (f : Key → Fact) :
    evaluate check_8b14ba6289a5_23 f = .opposed ↔ Opposed check_8b14ba6289a5_23 f :=
  opposed_iff _ _
example : probes check_8b14ba6289a5_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第五条（节选）　市人民政府应当及时将市人民政府组成部门变化情况报市人大常委会备案，并提供国务院有关批复文件。
并列义务
-/
def check_01c31fa0278a_5 : Clause := .both "市人民政府" "及时将市人民政府组成部门变化情况报市人大常委会备案" "提供国务院有关批复文件"
theorem rule_01c31fa0278a_5 (f : Key → Fact) :
    evaluate check_01c31fa0278a_5 f = .opposed ↔ Opposed check_01c31fa0278a_5 f :=
  opposed_iff _ _
example : probes check_01c31fa0278a_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184e04719544894
原文节选
第二十五条（节选）　由市人大常委会任命的国家机关工作人员受到政务处分的，作出处分决定的机关应当将处分决定及时报送市人大常委会。
条件义务
-/
def check_01c31fa0278a_25 : Clause := .duty "由市人大常委会任命的国家机关工作人员受到政务处分的" "作出处分决定的机关" "将处分决定及时报送市人大常委会"
theorem rule_01c31fa0278a_25 (f : Key → Fact) :
    evaluate check_01c31fa0278a_25 f = .opposed ↔ Opposed check_01c31fa0278a_25 f :=
  opposed_iff _ _
example : probes check_01c31fa0278a_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第十条（节选）　因病或者其他特殊原因不能出席的，应当通过常务委员会办事机构向主任书面请假。
条件义务
-/
def check_38835c5162f5_10 : Clause := .duty "因病或者其他特殊原因不能出席的" "" "通过常务委员会办事机构向主任书面请假"
theorem rule_38835c5162f5_10 (f : Key → Fact) :
    evaluate check_38835c5162f5_10 f = .opposed ↔ Opposed check_38835c5162f5_10 f :=
  opposed_iff _ _
example : probes check_38835c5162f5_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181868d68080186979786606ba8
原文节选
第四十条（节选）　质询案以书面答复的，应当由受质询机关的负责人签署。
条件义务
-/
def check_38835c5162f5_40 : Clause := .duty "质询案以书面答复的" "" "由受质询机关的负责人签署"
theorem rule_38835c5162f5_40 (f : Key → Fact) :
    evaluate check_38835c5162f5_40 f = .opposed ↔ Opposed check_38835c5162f5_40 f :=
  opposed_iff _ _
example : probes check_38835c5162f5_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第六十三条（节选）　在专门委员会会议上答复的，有关的专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_7de648ef3620_63 : Clause := .duty "在专门委员会会议上答复的" "有关的专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_7de648ef3620_63 (f : Key → Fact) :
    evaluate check_7de648ef3620_63 f = .opposed ↔ Opposed check_7de648ef3620_63 f :=
  opposed_iff _ _
example : probes check_7de648ef3620_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d53125c1236e
原文节选
第六十八条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_7de648ef3620_68 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_7de648ef3620_68 (f : Key → Fact) :
    evaluate check_7de648ef3620_68 f = .opposed ↔ Opposed check_7de648ef3620_68 f :=
  opposed_iff _ _
example : probes check_7de648ef3620_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第三十五条（节选）　当场收缴罚款的，应当开具市财政部门统一制发的罚款收据。
条件义务
-/
def check_af5ba4684db7_35 : Clause := .duty "当场收缴罚款的" "" "开具市财政部门统一制发的罚款收据"
theorem rule_af5ba4684db7_35 (f : Key → Fact) :
    evaluate check_af5ba4684db7_35 f = .opposed ↔ Opposed check_af5ba4684db7_35 f :=
  opposed_iff _ _
example : probes check_af5ba4684db7_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第十八条（节选）　市财政、发展改革等部门应当编制目录清单，并向社会公开。
并列义务
-/
def check_9f983cac7d49_18 : Clause := .both "市财政、发展改革等部门" "编制目录清单" "向社会公开"
theorem rule_9f983cac7d49_18 (f : Key → Fact) :
    evaluate check_9f983cac7d49_18 f = .opposed ↔ Opposed check_9f983cac7d49_18 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第二十条（节选）　政府依照法律规定的条件和程序变更或者撤回已经生效的行政许可、采取征用等措施的，应当依法予以补偿。
条件义务
-/
def check_9f983cac7d49_20 : Clause := .duty "政府依照法律规定的条件和程序变更或者撤回已经生效的行政许可、采取征用等措施的" "" "依法予以补偿"
theorem rule_9f983cac7d49_20 (f : Key → Fact) :
    evaluate check_9f983cac7d49_20 f = .opposed ↔ Opposed check_9f983cac7d49_20 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第二十五条（节选）　已在线收取规范化电子材料的，不得要求申请人再提供纸质材料。
条件禁止
-/
def check_9f983cac7d49_25 : Clause := .ban "已在线收取规范化电子材料的" "" "要求申请人再提供纸质材料"
theorem rule_9f983cac7d49_25 (f : Key → Fact) :
    evaluate check_9f983cac7d49_25 f = .opposed ↔ Opposed check_9f983cac7d49_25 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第二十九条（节选）　实行行政审批告知承诺的，有关部门应当一次性告知申请人审批条件和需要提交的材料。
条件义务
-/
def check_9f983cac7d49_29 : Clause := .duty "实行行政审批告知承诺的" "有关部门" "一次性告知申请人审批条件和需要提交的材料"
theorem rule_9f983cac7d49_29 (f : Key → Fact) :
    evaluate check_9f983cac7d49_29 f = .opposed ↔ Opposed check_9f983cac7d49_29 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第三十五条（节选）　各部门已经建立电子印章系统的，应当实现互认互通。
条件义务
-/
def check_9f983cac7d49_35 : Clause := .duty "各部门已经建立电子印章系统的" "" "实现互认互通"
theorem rule_9f983cac7d49_35 (f : Key → Fact) :
    evaluate check_9f983cac7d49_35 f = .opposed ↔ Opposed check_9f983cac7d49_35 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第三十九条（节选）　市住房城乡建设、交通等部门应当制定并公布各类工程建设项目的风险划分标准和风险等级，并会同市发展改革、规划资源等部门实行差异化审批、监督和管理。
并列义务
-/
def check_9f983cac7d49_39 : Clause := .both "市住房城乡建设、交通等部门" "制定并公布各类工程建设项目的风险划分标准和风险等级" "会同市发展改革、规划资源等部门实行差异化审批、监督和管理"
theorem rule_9f983cac7d49_39 (f : Key → Fact) :
    evaluate check_9f983cac7d49_39 f = .opposed ↔ Opposed check_9f983cac7d49_39 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第四十三条（节选）　税务部门在事后监管过程中发现纳税人申报价格明显偏低且无正当理由的，应当按照规定核实调整并补征税款。
条件义务
-/
def check_9f983cac7d49_43 : Clause := .duty "税务部门在事后监管过程中发现纳税人申报价格明显偏低且无正当理由的" "" "按照规定核实调整并补征税款"
theorem rule_9f983cac7d49_43 (f : Key → Fact) :
    evaluate check_9f983cac7d49_43 f = .opposed ↔ Opposed check_9f983cac7d49_43 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第五十二条（节选）　各区、各部门应当严格执行国家和本市关于支持中小企业发展的财政资金类政策，并提供便利化服务。
并列义务
-/
def check_9f983cac7d49_52 : Clause := .both "各区、各部门" "严格执行国家和本市关于支持中小企业发展的财政资金类政策" "提供便利化服务"
theorem rule_9f983cac7d49_52 (f : Key → Fact) :
    evaluate check_9f983cac7d49_52 f = .opposed ↔ Opposed check_9f983cac7d49_52 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_52 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第五十四条（节选）　公用企事业单位应当对收费项目明码标价，并按照规定履行成本信息报送和公开义务。
并列义务
-/
def check_9f983cac7d49_54 : Clause := .both "公用企事业单位" "对收费项目明码标价" "按照规定履行成本信息报送和公开义务"
theorem rule_9f983cac7d49_54 (f : Key → Fact) :
    evaluate check_9f983cac7d49_54 f = .opposed ↔ Opposed check_9f983cac7d49_54 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_54 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第五十八条（节选）　园区管理运营单位通过推荐函等方式为园区企业办事提供证明、保证等服务的，有关政府部门应当予以支持。
条件义务
-/
def check_9f983cac7d49_58 : Clause := .duty "园区管理运营单位通过推荐函等方式为园区企业办事提供证明、保证等服务的" "有关政府部门" "予以支持"
theorem rule_9f983cac7d49_58 (f : Key → Fact) :
    evaluate check_9f983cac7d49_58 f = .opposed ↔ Opposed check_9f983cac7d49_58 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第六十二条（节选）　市有关行政管理部门应当制定本系统轻微违法行为依法不予行政处罚清单，并依法实施。
并列义务
-/
def check_9f983cac7d49_62 : Clause := .both "市有关行政管理部门" "制定本系统轻微违法行为依法不予行政处罚清单" "依法实施"
theorem rule_9f983cac7d49_62 (f : Key → Fact) :
    evaluate check_9f983cac7d49_62 f = .opposed ↔ Opposed check_9f983cac7d49_62 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_62 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第六十四条（节选）　有关政府部门应当制定本部门年度执法检查计划，并于每年三月底前向社会公布。
并列义务
-/
def check_9f983cac7d49_64 : Clause := .both "有关政府部门" "制定本部门年度执法检查计划" "于每年三月底前向社会公布"
theorem rule_9f983cac7d49_64 (f : Key → Fact) :
    evaluate check_9f983cac7d49_64 f = .opposed ↔ Opposed check_9f983cac7d49_64 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_64 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第七十四条（节选）　兜底条款需要由本市有关行政部门作出规定的，有关市级行政主管部门应当明确兜底条款的具体适用情形和规则。
条件义务
-/
def check_9f983cac7d49_74 : Clause := .duty "兜底条款需要由本市有关行政部门作出规定的" "有关市级行政主管部门" "明确兜底条款的具体适用情形和规则"
theorem rule_9f983cac7d49_74 (f : Key → Fact) :
    evaluate check_9f983cac7d49_74 f = .opposed ↔ Opposed check_9f983cac7d49_74 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第八十一条（节选）　用人单位应当建立工作场所暴力、歧视、骚扰和霸凌行为内部申诉机制，并完善相应的调查处置程序。
并列义务
-/
def check_9f983cac7d49_81 : Clause := .both "用人单位" "建立工作场所暴力、歧视、骚扰和霸凌行为内部申诉机制" "完善相应的调查处置程序"
theorem rule_9f983cac7d49_81 (f : Key → Fact) :
    evaluate check_9f983cac7d49_81 f = .opposed ↔ Opposed check_9f983cac7d49_81 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_81 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第九十一条（节选）　破产管理人处分破产企业重大财产的，应当经债权人会议逐项表决通过。
条件义务
-/
def check_9f983cac7d49_91 : Clause := .duty "破产管理人处分破产企业重大财产的" "" "经债权人会议逐项表决通过"
theorem rule_9f983cac7d49_91 (f : Key → Fact) :
    evaluate check_9f983cac7d49_91 f = .opposed ↔ Opposed check_9f983cac7d49_91 f :=
  opposed_iff _ _
example : probes check_9f983cac7d49_91 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第二十五条（节选）　区商务部门认为有必要的，应当向区人民政府提请启动区级保障机制。
条件义务
-/
def check_56181f5cf451_25 : Clause := .duty "区商务部门认为有必要的" "" "向区人民政府提请启动区级保障机制"
theorem rule_56181f5cf451_25 (f : Key → Fact) :
    evaluate check_56181f5cf451_25 f = .opposed ↔ Opposed check_56181f5cf451_25 f :=
  opposed_iff _ _
example : probes check_56181f5cf451_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市会展业条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172987dd90c1556
原文节选
第五十一条（节选）　会展活动各方主体在会展活动中侵犯他人合法权益的，应当依法承担相应的民事责任。
条件义务
-/
def check_56181f5cf451_51 : Clause := .duty "会展活动各方主体在会展活动中侵犯他人合法权益的" "" "依法承担相应的民事责任"
theorem rule_56181f5cf451_51 (f : Key → Fact) :
    evaluate check_56181f5cf451_51 f = .opposed ↔ Opposed check_56181f5cf451_51 f :=
  opposed_iff _ _
example : probes check_56181f5cf451_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第三十三条（节选）　业主委员会的名称、所辖区域范围、委员、业主大会议事规则和管理规约发生变更的，业主委员会应当在三十日内向乡、镇人民政府或者街道办事处办理变更备案手续。
条件义务
-/
def check_8951bc663b8b_33 : Clause := .duty "业主委员会的名称、所辖区域范围、委员、业主大会议事规则和管理规约发生变更的" "业主委员会" "在三十日内向乡、镇人民政府或者街道办事处办理变更备案手续"
theorem rule_8951bc663b8b_33 (f : Key → Fact) :
    evaluate check_8951bc663b8b_33 f = .opposed ↔ Opposed check_8951bc663b8b_33 f :=
  opposed_iff _ _
example : probes check_8951bc663b8b_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市住宅物业管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786cda671707
原文节选
第七十六条（节选）　物业共用部分需要维修、养护、更新、改造的，相关专有部分的业主、使用人应当予以配合。
条件义务
-/
def check_8951bc663b8b_76 : Clause := .duty "物业共用部分需要维修、养护、更新、改造的" "相关专有部分的业主、使用人" "予以配合"
theorem rule_8951bc663b8b_76 (f : Key → Fact) :
    evaluate check_8951bc663b8b_76 f = .opposed ↔ Opposed check_8951bc663b8b_76 f :=
  opposed_iff _ _
example : probes check_8951bc663b8b_76 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第十七条（节选）　短租住房的出租人应当在承租人以及共同居住人员入住前当面核对其身份信息，并即时通过规定的信息系统进行登记。
并列义务
-/
def check_c9246deba8e8_17 : Clause := .both "短租住房的出租人" "在承租人以及共同居住人员入住前当面核对其身份信息" "即时通过规定的信息系统进行登记"
theorem rule_c9246deba8e8_17 (f : Key → Fact) :
    evaluate check_c9246deba8e8_17 f = .opposed ↔ Opposed check_c9246deba8e8_17 f :=
  opposed_iff _ _
example : probes check_c9246deba8e8_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第十八条（节选）　合同备案内容发生变化的，出租人应当在三十日内办理变更手续。
条件义务
-/
def check_c9246deba8e8_18 : Clause := .duty "合同备案内容发生变化的" "出租人" "在三十日内办理变更手续"
theorem rule_c9246deba8e8_18 (f : Key → Fact) :
    evaluate check_c9246deba8e8_18 f = .opposed ↔ Opposed check_c9246deba8e8_18 f :=
  opposed_iff _ _
example : probes check_c9246deba8e8_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第二十五条（节选）　住房租赁企业、房地产经纪机构通过网络信息平台发布房源信息的，应当同时注明企业备案信息和从业人员信息。
条件义务
-/
def check_c9246deba8e8_25 : Clause := .duty "住房租赁企业、房地产经纪机构通过网络信息平台发布房源信息的" "" "同时注明企业备案信息和从业人员信息"
theorem rule_c9246deba8e8_25 (f : Key → Fact) :
    evaluate check_c9246deba8e8_25 f = .opposed ↔ Opposed check_c9246deba8e8_25 f :=
  opposed_iff _ _
example : probes check_c9246deba8e8_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第二十九条（节选）　供水企业应当对用户的用水装表计量，并按照规定期限抄表。
并列义务
-/
def check_40a5d7374c2c_29 : Clause := .both "供水企业" "对用户的用水装表计量" "按照规定期限抄表"
theorem rule_40a5d7374c2c_29 (f : Key → Fact) :
    evaluate check_40a5d7374c2c_29 f = .opposed ↔ Opposed check_40a5d7374c2c_29 f :=
  opposed_iff _ _
example : probes check_40a5d7374c2c_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第八条（节选）　供电企业与居民电力用户签订供用电合同采用格式条款的，不得违反法律、法规的强制性规定。
条件禁止
-/
def check_bcdf40d25b74_8 : Clause := .ban "供电企业与居民电力用户签订供用电合同采用格式条款的" "" "违反法律、法规的强制性规定"
theorem rule_bcdf40d25b74_8 (f : Key → Fact) :
    evaluate check_bcdf40d25b74_8 f = .opposed ↔ Opposed check_bcdf40d25b74_8 f :=
  opposed_iff _ _
example : probes check_bcdf40d25b74_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第十九条（节选）　其他电力用户对电能质量、供电连续性的要求高于国家电能质量标准的，应当在供用电合同中予以约定。
条件义务
-/
def check_bcdf40d25b74_19 : Clause := .duty "其他电力用户对电能质量、供电连续性的要求高于国家电能质量标准的" "" "在供用电合同中予以约定"
theorem rule_bcdf40d25b74_19 (f : Key → Fact) :
    evaluate check_bcdf40d25b74_19 f = .opposed ↔ Opposed check_bcdf40d25b74_19 f :=
  opposed_iff _ _
example : probes check_bcdf40d25b74_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第二十条（节选）　安全检查涉及重要电力用户商业秘密的，供电企业及其工作人员应当保密。
条件义务
-/
def check_bcdf40d25b74_20 : Clause := .duty "安全检查涉及重要电力用户商业秘密的" "供电企业及其工作人员" "保密"
theorem rule_bcdf40d25b74_20 (f : Key → Fact) :
    evaluate check_bcdf40d25b74_20 f = .opposed ↔ Opposed check_bcdf40d25b74_20 f :=
  opposed_iff _ _
example : probes check_bcdf40d25b74_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第三十三条（节选）　供电企业维护或者抢修供用电设施需要临时使用相邻不动产的，不动产权利人应当提供必要的便利。
条件义务
-/
def check_bcdf40d25b74_33 : Clause := .duty "供电企业维护或者抢修供用电设施需要临时使用相邻不动产的" "不动产权利人" "提供必要的便利"
theorem rule_bcdf40d25b74_33 (f : Key → Fact) :
    evaluate check_bcdf40d25b74_33 f = .opposed ↔ Opposed check_bcdf40d25b74_33 f :=
  opposed_iff _ _
example : probes check_bcdf40d25b74_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第十六条（节选）　人民调解组织在调解过程中发现社区治理问题或者矛盾纠纷隐患的，应当及时向乡镇人民政府、街道办事处或者居（村）民委员会提出意见和建议。
条件义务
-/
def check_6fc2556db1f8_16 : Clause := .duty "人民调解组织在调解过程中发现社区治理问题或者矛盾纠纷隐患的" "" "及时向乡镇人民政府、街道办事处或者居（村）民委员会提出意见和建议"
theorem rule_6fc2556db1f8_16 (f : Key → Fact) :
    evaluate check_6fc2556db1f8_16 f = .opposed ↔ Opposed check_6fc2556db1f8_16 f :=
  opposed_iff _ _
example : probes check_6fc2556db1f8_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第三十一条（节选）　依法受理的，应当及时开展调解。
条件义务
-/
def check_6fc2556db1f8_31 : Clause := .duty "依法受理的" "" "及时开展调解"
theorem rule_6fc2556db1f8_31 (f : Key → Fact) :
    evaluate check_6fc2556db1f8_31 f = .opposed ↔ Opposed check_6fc2556db1f8_31 f :=
  opposed_iff _ _
example : probes check_6fc2556db1f8_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第三十七条（节选）　当事人申请行政裁决的，应当在规定期限内向具有行政裁决职能的行政机关提出行政裁决申请。
条件义务
-/
def check_6fc2556db1f8_37 : Clause := .duty "当事人申请行政裁决的" "" "在规定期限内向具有行政裁决职能的行政机关提出行政裁决申请"
theorem rule_6fc2556db1f8_37 (f : Key → Fact) :
    evaluate check_6fc2556db1f8_37 f = .opposed ↔ Opposed check_6fc2556db1f8_37 f :=
  opposed_iff _ _
example : probes check_6fc2556db1f8_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第四十二条（节选）　被申请人不履行或者无正当理由拖延履行行政复议决定的，行政复议机关或者有关上级行政机关应当责令其限期履行。
条件义务
-/
def check_6fc2556db1f8_42 : Clause := .duty "被申请人不履行或者无正当理由拖延履行行政复议决定的" "行政复议机关或者有关上级行政机关" "责令其限期履行"
theorem rule_6fc2556db1f8_42 (f : Key → Fact) :
    evaluate check_6fc2556db1f8_42 f = .opposed ↔ Opposed check_6fc2556db1f8_42 f :=
  opposed_iff _ _
example : probes check_6fc2556db1f8_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第六十七条（节选）　各级人民政府及其有关部门应当制定和执行多元化解矛盾纠纷工作责任制度和奖惩机制，并纳入年度工作考核范围。
并列义务
-/
def check_6fc2556db1f8_67 : Clause := .both "各级人民政府及其有关部门" "制定和执行多元化解矛盾纠纷工作责任制度和奖惩机制" "纳入年度工作考核范围"
theorem rule_6fc2556db1f8_67 (f : Key → Fact) :
    evaluate check_6fc2556db1f8_67 f = .opposed ↔ Opposed check_6fc2556db1f8_67 f :=
  opposed_iff _ _
example : probes check_6fc2556db1f8_67 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第十七条（节选）　市科技行政管理部门应当将评估结果作为共享服务奖励的主要依据之一，并将评估和奖励结果向社会公布。
并列义务
-/
def check_3530722c2e52_17 : Clause := .both "市科技行政管理部门" "将评估结果作为共享服务奖励的主要依据之一" "将评估和奖励结果向社会公布"
theorem rule_3530722c2e52_17 (f : Key → Fact) :
    evaluate check_3530722c2e52_17 f = .opposed ↔ Opposed check_3530722c2e52_17 f :=
  opposed_iff _ _
example : probes check_3530722c2e52_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第四条（节选）　市、区农业农村部门应当将家庭农场纳入名录库的相关要求、扶持措施及入库的家庭农场名录向社会公开，并实行动态更新。
并列义务
-/
def check_b4a32d80851a_4 : Clause := .both "市、区农业农村部门" "将家庭农场纳入名录库的相关要求、扶持措施及入库的家庭农场名录向社会公开" "实行动态更新"
theorem rule_b4a32d80851a_4 (f : Key → Fact) :
    evaluate check_b4a32d80851a_4 f = .opposed ↔ Opposed check_b4a32d80851a_4 f :=
  opposed_iff _ _
example : probes check_b4a32d80851a_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市促进家庭农场发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d78670c271a17
原文节选
第十四条（节选）　符合条件的，市场监督管理部门应当依法受理并准予登记。
条件义务
-/
def check_b4a32d80851a_14 : Clause := .duty "符合条件的" "市场监督管理部门" "依法受理并准予登记"
theorem rule_b4a32d80851a_14 (f : Key → Fact) :
    evaluate check_b4a32d80851a_14 f = .opposed ↔ Opposed check_b4a32d80851a_14 f :=
  opposed_iff _ _
example : probes check_b4a32d80851a_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文节选
第九条（节选）　因树木、竹子等植物生长危及电力设施安全的，其所有人或者管理人应当采取必要的安全措施。
条件义务
-/
def check_6db54d7417f6_9 : Clause := .duty "因树木、竹子等植物生长危及电力设施安全的" "其所有人或者管理人" "采取必要的安全措施"
theorem rule_6db54d7417f6_9 (f : Key → Fact) :
    evaluate check_6db54d7417f6_9 f = .opposed ↔ Opposed check_6db54d7417f6_9 f :=
  opposed_iff _ _
example : probes check_6db54d7417f6_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市保护电力设施和维护用电秩序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe65a83f8a
原文节选
第十六条（节选）　经查实的，应当给予奖励。
条件义务
-/
def check_6db54d7417f6_16 : Clause := .duty "经查实的" "" "给予奖励"
theorem rule_6db54d7417f6_16 (f : Key → Fact) :
    evaluate check_6db54d7417f6_16 f = .opposed ↔ Opposed check_6db54d7417f6_16 f :=
  opposed_iff _ _
example : probes check_6db54d7417f6_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第十七条（节选）　信访人提出投诉请求的，应当提供明确的请求、事实、理由和真实姓名（名称）、住址、联系方式。
条件义务
-/
def check_aed97cad5d74_17 : Clause := .duty "信访人提出投诉请求的" "" "提供明确的请求、事实、理由和真实姓名（名称）、住址、联系方式"
theorem rule_aed97cad5d74_17 (f : Key → Fact) :
    evaluate check_aed97cad5d74_17 f = .opposed ↔ Opposed check_aed97cad5d74_17 f :=
  opposed_iff _ _
example : probes check_aed97cad5d74_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市信访条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0a8d7932d4
原文节选
第二十四条（节选）　信访工作人员与信访人或者信访事项有直接利害关系的，应当提出回避。
条件义务
-/
def check_aed97cad5d74_24 : Clause := .duty "信访工作人员与信访人或者信访事项有直接利害关系的" "" "提出回避"
theorem rule_aed97cad5d74_24 (f : Key → Fact) :
    evaluate check_aed97cad5d74_24 f = .opposed ↔ Opposed check_aed97cad5d74_24 f :=
  opposed_iff _ _
example : probes check_aed97cad5d74_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第七十七条（节选）　市、区人民政府应当督促所属部门、下级人民政府落实公共卫生应急管理责任，并完善相应的奖惩机制。
并列义务
-/
def check_ebc060a6c84f_77 : Clause := .both "市、区人民政府" "督促所属部门、下级人民政府落实公共卫生应急管理责任" "完善相应的奖惩机制"
theorem rule_ebc060a6c84f_77 (f : Key → Fact) :
    evaluate check_ebc060a6c84f_77 f = .opposed ↔ Opposed check_ebc060a6c84f_77 f :=
  opposed_iff _ _
example : probes check_ebc060a6c84f_77 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f2d0494b4028
原文节选
第二十八条（节选）　公共图书馆在馆内以阅读障碍者能够感知的无障碍方式向其提供已发表作品的，应当符合《中华人民共和国著作权法》和国家有关规定。
条件义务
-/
def check_c502f98652d6_28 : Clause := .duty "公共图书馆在馆内以阅读障碍者能够感知的无障碍方式向其提供已发表作品的" "" "符合《中华人民共和国著作权法》和国家有关规定"
theorem rule_c502f98652d6_28 (f : Key → Fact) :
    evaluate check_c502f98652d6_28 f = .opposed ↔ Opposed check_c502f98652d6_28 f :=
  opposed_iff _ _
example : probes check_c502f98652d6_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第二十条（节选）　公共文化设施开放或者服务项目收取费用的，应当对未成年人、老年人、残疾人、现役军人和消防救援人员等实行免费或者其他优惠。
条件义务
-/
def check_59b5edb871ff_20 : Clause := .duty "公共文化设施开放或者服务项目收取费用的" "" "对未成年人、老年人、残疾人、现役军人和消防救援人员等实行免费或者其他优惠"
theorem rule_59b5edb871ff_20 (f : Key → Fact) :
    evaluate check_59b5edb871ff_20 f = .opposed ↔ Opposed check_59b5edb871ff_20 f :=
  opposed_iff _ _
example : probes check_59b5edb871ff_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第二十条（节选）　因公园建设需要搬迁或者撤销公园内商业服务设施的，有关单位和个人应当服从。
条件义务
-/
def check_90f9289fdf52_20 : Clause := .duty "因公园建设需要搬迁或者撤销公园内商业服务设施的" "有关单位和个人" "服从"
theorem rule_90f9289fdf52_20 (f : Key → Fact) :
    evaluate check_90f9289fdf52_20 f = .opposed ↔ Opposed check_90f9289fdf52_20 f :=
  opposed_iff _ _
example : probes check_90f9289fdf52_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第二十二条（节选）　现有公路服务区未达到规定标准的，应当逐步改造。
条件义务
-/
def check_a738fb39af4d_22 : Clause := .duty "现有公路服务区未达到规定标准的" "" "逐步改造"
theorem rule_a738fb39af4d_22 (f : Key → Fact) :
    evaluate check_a738fb39af4d_22 f = .opposed ↔ Opposed check_a738fb39af4d_22 f :=
  opposed_iff _ _
example : probes check_a738fb39af4d_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第二十七条（节选）　市、区交通行政管理部门以及乡（镇）人民政府应当将废弃公路及时向社会公告，并设立明显标志。
并列义务
-/
def check_a738fb39af4d_27 : Clause := .both "市、区交通行政管理部门以及乡（镇）人民政府" "将废弃公路及时向社会公告" "设立明显标志"
theorem rule_a738fb39af4d_27 (f : Key → Fact) :
    evaluate check_a738fb39af4d_27 f = .opposed ↔ Opposed check_a738fb39af4d_27 f :=
  opposed_iff _ _
example : probes check_a738fb39af4d_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第二十九条（节选）　公路养护作业需要进行招标投标的，应当按照法律、法规的规定进行招标投标。
条件义务
-/
def check_a738fb39af4d_29 : Clause := .duty "公路养护作业需要进行招标投标的" "" "按照法律、法规的规定进行招标投标"
theorem rule_a738fb39af4d_29 (f : Key → Fact) :
    evaluate check_a738fb39af4d_29 f = .opposed ↔ Opposed check_a738fb39af4d_29 f :=
  opposed_iff _ _
example : probes check_a738fb39af4d_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第三十三条（节选）　市、区交通行政管理部门应当及时处理，并反馈处理情况。
并列义务
-/
def check_a738fb39af4d_33 : Clause := .both "市、区交通行政管理部门" "及时处理" "反馈处理情况"
theorem rule_a738fb39af4d_33 (f : Key → Fact) :
    evaluate check_a738fb39af4d_33 f = .opposed ↔ Opposed check_a738fb39af4d_33 f :=
  opposed_iff _ _
example : probes check_a738fb39af4d_33 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第三十四条（节选）　需要进行检测的，市和区交通行政管理部门、乡（镇）人民政府应当委托符合资质条件的机构进行检测。
条件义务
-/
def check_a738fb39af4d_34 : Clause := .duty "需要进行检测的" "市和区交通行政管理部门、乡（镇）人民政府" "委托符合资质条件的机构进行检测"
theorem rule_a738fb39af4d_34 (f : Key → Fact) :
    evaluate check_a738fb39af4d_34 f = .opposed ↔ Opposed check_a738fb39af4d_34 f :=
  opposed_iff _ _
example : probes check_a738fb39af4d_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第四十一条（节选）　在公路上增设、改造平面交叉道口的，应当经市交通行政管理部门或者区交通行政管理部门以及公安交通管理部门批准。
条件义务
-/
def check_a738fb39af4d_41 : Clause := .duty "在公路上增设、改造平面交叉道口的" "" "经市交通行政管理部门或者区交通行政管理部门以及公安交通管理部门批准"
theorem rule_a738fb39af4d_41 (f : Key → Fact) :
    evaluate check_a738fb39af4d_41 f = .opposed ↔ Opposed check_a738fb39af4d_41 f :=
  opposed_iff _ _
example : probes check_a738fb39af4d_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第四十二条（节选）　经批准在公路及公路用地范围内架设、埋设管线或者设置道口的，应当符合公路工程技术标准的要求。
条件义务
-/
def check_a738fb39af4d_42 : Clause := .duty "经批准在公路及公路用地范围内架设、埋设管线或者设置道口的" "" "符合公路工程技术标准的要求"
theorem rule_a738fb39af4d_42 (f : Key → Fact) :
    evaluate check_a738fb39af4d_42 f = .opposed ↔ Opposed check_a738fb39af4d_42 f :=
  opposed_iff _ _
example : probes check_a738fb39af4d_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fa519ff262a
原文节选
第七十三条（节选）　因公路养护不当造成通行车辆或者行人损害的，公路养护单位应当承担相应的赔偿责任。
条件义务
-/
def check_a738fb39af4d_73 : Clause := .duty "因公路养护不当造成通行车辆或者行人损害的" "公路养护单位" "承担相应的赔偿责任"
theorem rule_a738fb39af4d_73 (f : Key → Fact) :
    evaluate check_a738fb39af4d_73 f = .opposed ↔ Opposed check_a738fb39af4d_73 f :=
  opposed_iff _ _
example : probes check_a738fb39af4d_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ce97d1c24
原文节选
第十条（节选）　犬只在兽医主管部门指定地点接受狂犬病免疫接种的，兽医主管部门应当向养犬人发放狂犬病免疫证明。
条件义务
-/
def check_bd4abe27c286_10 : Clause := .duty "犬只在兽医主管部门指定地点接受狂犬病免疫接种的" "兽医主管部门" "向养犬人发放狂犬病免疫证明"
theorem rule_bd4abe27c286_10 (f : Key → Fact) :
    evaluate check_bd4abe27c286_10 f = .opposed ↔ Opposed check_bd4abe27c286_10 f :=
  opposed_iff _ _
example : probes check_bd4abe27c286_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第三十六条（节选）　老年人疑似患有精神障碍的，养老机构应当按照精神卫生等有关法律、法规的规定处理。
条件义务
-/
def check_47edc0560861_36 : Clause := .duty "老年人疑似患有精神障碍的" "养老机构" "按照精神卫生等有关法律、法规的规定处理"
theorem rule_47edc0560861_36 (f : Key → Fact) :
    evaluate check_47edc0560861_36 f = .opposed ↔ Opposed check_47edc0560861_36 f :=
  opposed_iff _ _
example : probes check_47edc0560861_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第三十八条（节选）　民政部门应当督促养老机构落实安置方案，并为其妥善安置老年人提供帮助。
并列义务
-/
def check_47edc0560861_38 : Clause := .both "民政部门" "督促养老机构落实安置方案" "为其妥善安置老年人提供帮助"
theorem rule_47edc0560861_38 (f : Key → Fact) :
    evaluate check_47edc0560861_38 f = .opposed ↔ Opposed check_47edc0560861_38 f :=
  opposed_iff _ _
example : probes check_47edc0560861_38 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第九十五条（节选）　民政、市场监管、住房城乡建设管理、房屋管理等部门应当制定养老服务设施、服务、管理、技术、安全等地方标准，并依照标准实施监管。
并列义务
-/
def check_47edc0560861_95 : Clause := .both "民政、市场监管、住房城乡建设管理、房屋管理等部门" "制定养老服务设施、服务、管理、技术、安全等地方标准" "依照标准实施监管"
theorem rule_47edc0560861_95 (f : Key → Fact) :
    evaluate check_47edc0560861_95 f = .opposed ↔ Opposed check_47edc0560861_95 f :=
  opposed_iff _ _
example : probes check_47edc0560861_95 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市农村集体资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a388a63a308e1
原文节选
第二十一条（节选）　转让农村集体资产的，应当符合国家和本市关于产权公开交易的规定。
条件义务
-/
def check_9bb66f7a66d1_21 : Clause := .duty "转让农村集体资产的" "" "符合国家和本市关于产权公开交易的规定"
theorem rule_9bb66f7a66d1_21 (f : Key → Fact) :
    evaluate check_9bb66f7a66d1_21 f = .opposed ↔ Opposed check_9bb66f7a66d1_21 f :=
  opposed_iff _ _
example : probes check_9bb66f7a66d1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第六条（节选）　从事出版物批发、零售业务的，应当取得《出版物经营许可证》（以下简称许可证）。
条件义务
-/
def check_d51453dc2516_6 : Clause := .duty "从事出版物批发、零售业务的" "" "取得《出版物经营许可证》（以下简称许可证）"
theorem rule_d51453dc2516_6 (f : Key → Fact) :
    evaluate check_d51453dc2516_6 f = .opposed ↔ Opposed check_d51453dc2516_6 f :=
  opposed_iff _ _
example : probes check_d51453dc2516_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第九条（节选）　单位申请从事出版物批发业务的，应当向市出版主管部门提出申请。
条件义务
-/
def check_d51453dc2516_9 : Clause := .duty "单位申请从事出版物批发业务的" "" "向市出版主管部门提出申请"
theorem rule_d51453dc2516_9 (f : Key → Fact) :
    evaluate check_d51453dc2516_9 f = .opposed ↔ Opposed check_d51453dc2516_9 f :=
  opposed_iff _ _
example : probes check_d51453dc2516_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第十一条（节选）　出版物发行单位和个人有前两款规定情形的，应当到市场监管部门办理相应手续。
条件义务
-/
def check_d51453dc2516_11 : Clause := .duty "出版物发行单位和个人有前两款规定情形的" "" "到市场监管部门办理相应手续"
theorem rule_d51453dc2516_11 (f : Key → Fact) :
    evaluate check_d51453dc2516_11 f = .opposed ↔ Opposed check_d51453dc2516_11 f :=
  opposed_iff _ _
example : probes check_d51453dc2516_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第十六条（节选）　发行进口出版物的，必须从依法设立的出版物进口经营单位进货。
条件义务
-/
def check_d51453dc2516_16 : Clause := .duty "发行进口出版物的" "" "从依法设立的出版物进口经营单位进货"
theorem rule_d51453dc2516_16 (f : Key → Fact) :
    evaluate check_d51453dc2516_16 f = .opposed ↔ Opposed check_d51453dc2516_16 f :=
  opposed_iff _ _
example : probes check_d51453dc2516_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78741f571793
原文节选
第十三条（节选）　从事客运服务的，应当向市或者区交通行政管理部门申请办理许可。
条件义务
-/
def check_b73823c17155_13 : Clause := .duty "从事客运服务的" "" "向市或者区交通行政管理部门申请办理许可"
theorem rule_b73823c17155_13 (f : Key → Fact) :
    evaluate check_b73823c17155_13 f = .opposed ↔ Opposed check_b73823c17155_13 f :=
  opposed_iff _ _
example : probes check_b73823c17155_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第二十四条（节选）　不提请常务委员会会议审议的，应当向常务委员会会议报告并向提案人说明。
条件义务
-/
def check_46784262d050_24 : Clause := .duty "不提请常务委员会会议审议的" "" "向常务委员会会议报告并向提案人说明"
theorem rule_46784262d050_24 (f : Key → Fact) :
    evaluate check_46784262d050_24 f = .opposed ↔ Opposed check_46784262d050_24 f :=
  opposed_iff _ _
example : probes check_46784262d050_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第四十四条（节选）　不提请常务委员会会议审议的，应当向常务委员会会议报告并向提出修正案的常务委员会组成人员说明。
条件义务
-/
def check_46784262d050_44 : Clause := .duty "不提请常务委员会会议审议的" "" "向常务委员会会议报告并向提出修正案的常务委员会组成人员说明"
theorem rule_46784262d050_44 (f : Key → Fact) :
    evaluate check_46784262d050_44 f = .opposed ↔ Opposed check_46784262d050_44 f :=
  opposed_iff _ _
example : probes check_46784262d050_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955f2223e93f6e
原文节选
第八十条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向常务委员会说明情况。
条件义务
-/
def check_46784262d050_80 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向常务委员会说明情况"
theorem rule_46784262d050_80 (f : Key → Fact) :
    evaluate check_46784262d050_80 f = .opposed ↔ Opposed check_46784262d050_80 f :=
  opposed_iff _ _
example : probes check_46784262d050_80 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869264036f7d25
原文节选
第十九条（节选）　其他单位和个人发现动物染疫或者疑似染疫的，应当及时报告。
条件义务
-/
def check_64662c6e796e_19 : Clause := .duty "其他单位和个人发现动物染疫或者疑似染疫的" "" "及时报告"
theorem rule_64662c6e796e_19 (f : Key → Fact) :
    evaluate check_64662c6e796e_19 f = .opposed ↔ Opposed check_64662c6e796e_19 f :=
  opposed_iff _ _
example : probes check_64662c6e796e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第二十五条（节选）　实际使用劳动者的单位未按照约定承担对劳动者的义务的，用人单位应当承担对劳动者的义务。
条件义务
-/
def check_0c5515efa38c_25 : Clause := .duty "实际使用劳动者的单位未按照约定承担对劳动者的义务的" "用人单位" "承担对劳动者的义务"
theorem rule_0c5515efa38c_25 (f : Key → Fact) :
    evaluate check_0c5515efa38c_25 f = .opposed ↔ Opposed check_0c5515efa38c_25 f :=
  opposed_iff _ _
example : probes check_0c5515efa38c_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第四十七条（节选）　劳动合同当事人一方提出采用书面形式的，应当采用书面形式。
条件义务
-/
def check_0c5515efa38c_47 : Clause := .duty "劳动合同当事人一方提出采用书面形式的" "" "采用书面形式"
theorem rule_0c5515efa38c_47 (f : Key → Fact) :
    evaluate check_0c5515efa38c_47 f = .opposed ↔ Opposed check_0c5515efa38c_47 f :=
  opposed_iff _ _
example : probes check_0c5515efa38c_47 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第五十五条（节选）　劳动合同当事人违反劳动合同的，应当承担相应的责任。
条件义务
-/
def check_0c5515efa38c_55 : Clause := .duty "劳动合同当事人违反劳动合同的" "" "承担相应的责任"
theorem rule_0c5515efa38c_55 (f : Key → Fact) :
    evaluate check_0c5515efa38c_55 f = .opposed ↔ Opposed check_0c5515efa38c_55 f :=
  opposed_iff _ _
example : probes check_0c5515efa38c_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
原文节选
第八条（节选）　人大街道工委主任不是区人大常委会组成人员的，应当列席区人大常委会会议。
条件义务
-/
def check_6922a75821e5_8 : Clause := .duty "人大街道工委主任不是区人大常委会组成人员的" "" "列席区人大常委会会议"
theorem rule_6922a75821e5_8 (f : Key → Fact) :
    evaluate check_6922a75821e5_8 f = .opposed ↔ Opposed check_6922a75821e5_8 f :=
  opposed_iff _ _
example : probes check_6922a75821e5_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第八条（节选）　选举委员会的组成人员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_c4eb1675a11e_8 : Clause := .duty "选举委员会的组成人员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_c4eb1675a11e_8 (f : Key → Fact) :
    evaluate check_c4eb1675a11e_8 f = .opposed ↔ Opposed check_c4eb1675a11e_8 f :=
  opposed_iff _ _
example : probes check_c4eb1675a11e_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第二十九条（节选）　提供的基本情况不实的或者不接受推荐的，选举委员会应当向选民通报。
条件义务
-/
def check_c4eb1675a11e_29 : Clause := .duty "提供的基本情况不实的或者不接受推荐的" "选举委员会" "向选民通报"
theorem rule_c4eb1675a11e_29 (f : Key → Fact) :
    evaluate check_c4eb1675a11e_29 f = .opposed ↔ Opposed check_c4eb1675a11e_29 f :=
  opposed_iff _ _
example : probes check_c4eb1675a11e_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第三十四条（节选）　医药机构发现集中带量采购中选产品疑似存在相关质量问题和不良反应的，应当及时向药品监管部门报告。
条件义务
-/
def check_ce5b2d44e722_34 : Clause := .duty "医药机构发现集中带量采购中选产品疑似存在相关质量问题和不良反应的" "" "及时向药品监管部门报告"
theorem rule_ce5b2d44e722_34 (f : Key → Fact) :
    evaluate check_ce5b2d44e722_34 f = .opposed ↔ Opposed check_ce5b2d44e722_34 f :=
  opposed_iff _ _
example : probes check_ce5b2d44e722_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第四十五条（节选）　社会保险经办机构应当为用人单位提供医疗保险参保登记等服务，并与医疗保障经办机构实现信息互通、数据共享。
并列义务
-/
def check_ce5b2d44e722_45 : Clause := .both "社会保险经办机构" "为用人单位提供医疗保险参保登记等服务" "与医疗保障经办机构实现信息互通、数据共享"
theorem rule_ce5b2d44e722_45 (f : Key → Fact) :
    evaluate check_ce5b2d44e722_45 f = .opposed ↔ Opposed check_ce5b2d44e722_45 f :=
  opposed_iff _ _
example : probes check_ce5b2d44e722_45 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第四十六条（节选）　参保人员在定点医药机构就医购药进行医保费用结算的，应当主动出示本人社会保障卡或者医保电子凭证等医疗保障凭证并接受查验。
条件义务
-/
def check_ce5b2d44e722_46 : Clause := .duty "参保人员在定点医药机构就医购药进行医保费用结算的" "" "主动出示本人社会保障卡或者医保电子凭证等医疗保障凭证并接受查验"
theorem rule_ce5b2d44e722_46 (f : Key → Fact) :
    evaluate check_ce5b2d44e722_46 f = .opposed ↔ Opposed check_ce5b2d44e722_46 f :=
  opposed_iff _ _
example : probes check_ce5b2d44e722_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc077452322c
原文节选
第十六条（节选）　华侨在本市的私有房屋、华侨投资设立的企业和华侨投资开发用地因公共利益需要被征收的，应当依法给予补偿。
条件义务
-/
def check_16b1c498444e_16 : Clause := .duty "华侨在本市的私有房屋、华侨投资设立的企业和华侨投资开发用地因公共利益需要被征收的" "" "依法给予补偿"
theorem rule_16b1c498444e_16 (f : Key → Fact) :
    evaluate check_16b1c498444e_16 f = .opposed ↔ Opposed check_16b1c498444e_16 f :=
  opposed_iff _ _
example : probes check_16b1c498444e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第十一条（节选）　经营者发行单用途卡达到规定数量、金额规模的，应当将经营者名称、法定代表人（主要负责人）、预收资金管理情况等向行业主管部门备案。
条件义务
-/
def check_99fe222c87bb_11 : Clause := .duty "经营者发行单用途卡达到规定数量、金额规模的" "" "将经营者名称、法定代表人（主要负责人）、预收资金管理情况等向行业主管部门备案"
theorem rule_99fe222c87bb_11 (f : Key → Fact) :
    evaluate check_99fe222c87bb_11 f = .opposed ↔ Opposed check_99fe222c87bb_11 f :=
  opposed_iff _ _
example : probes check_99fe222c87bb_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第十五条（节选）　经营者发行单用途卡的，应当符合单用途卡的金额、折扣率、服务期限、服务次数等要求。
条件义务
-/
def check_99fe222c87bb_15 : Clause := .duty "经营者发行单用途卡的" "" "符合单用途卡的金额、折扣率、服务期限、服务次数等要求"
theorem rule_99fe222c87bb_15 (f : Key → Fact) :
    evaluate check_99fe222c87bb_15 f = .opposed ↔ Opposed check_99fe222c87bb_15 f :=
  opposed_iff _ _
example : probes check_99fe222c87bb_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市历史文化名镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb17302bf5917
原文节选
第二十条（节选）　在历史文化名镇保护中涉及文物保护的，应当执行文物保护法律、法规的规定。
条件义务
-/
def check_7bb476508a3b_20 : Clause := .duty "在历史文化名镇保护中涉及文物保护的" "" "执行文物保护法律、法规的规定"
theorem rule_7bb476508a3b_20 (f : Key → Fact) :
    evaluate check_7bb476508a3b_20 f = .opposed ↔ Opposed check_7bb476508a3b_20 f :=
  opposed_iff _ _
example : probes check_7bb476508a3b_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第十七条（节选）　确需建造基础设施、公共服务设施、建筑附属设施或者进行历史风貌区保护规划确定的其他建设活动的，应当经专家委员会专家论证。
条件义务
-/
def check_2fb566997ab1_17 : Clause := .duty "确需建造基础设施、公共服务设施、建筑附属设施或者进行历史风貌区保护规划确定的其他建设活动的" "" "经专家委员会专家论证"
theorem rule_2fb566997ab1_17 (f : Key → Fact) :
    evaluate check_2fb566997ab1_17 f = .opposed ↔ Opposed check_2fb566997ab1_17 f :=
  opposed_iff _ _
example : probes check_2fb566997ab1_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第二十条（节选）　建筑的使用性质不符合历史风貌区保护规划要求的，应当予以恢复或者调整。
条件义务
-/
def check_2fb566997ab1_20 : Clause := .duty "建筑的使用性质不符合历史风貌区保护规划要求的" "" "予以恢复或者调整"
theorem rule_2fb566997ab1_20 (f : Key → Fact) :
    evaluate check_2fb566997ab1_20 f = .opposed ↔ Opposed check_2fb566997ab1_20 f :=
  opposed_iff _ _
example : probes check_2fb566997ab1_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第二十一条（节选）　现有的户外广告、招牌等设施不符合历史风貌区保护规划要求的，应当限期拆除。
条件义务
-/
def check_2fb566997ab1_21 : Clause := .duty "现有的户外广告、招牌等设施不符合历史风貌区保护规划要求的" "" "限期拆除"
theorem rule_2fb566997ab1_21 (f : Key → Fact) :
    evaluate check_2fb566997ab1_21 f = .opposed ↔ Opposed check_2fb566997ab1_21 f :=
  opposed_iff _ _
example : probes check_2fb566997ab1_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第二十七条（节选）　在优秀历史建筑的周边建设控制范围内新建、扩建、改建建筑的，应当报市规划资源管理部门审批。
条件义务
-/
def check_2fb566997ab1_27 : Clause := .duty "在优秀历史建筑的周边建设控制范围内新建、扩建、改建建筑的" "" "报市规划资源管理部门审批"
theorem rule_2fb566997ab1_27 (f : Key → Fact) :
    evaluate check_2fb566997ab1_27 f = .opposed ↔ Opposed check_2fb566997ab1_27 f :=
  opposed_iff _ _
example : probes check_2fb566997ab1_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第四十条（节选）　优秀历史建筑的保护责任人未按照建筑的具体保护要求及时修缮致使建筑发生损毁危险或者未定期整修建筑立面的，区房屋管理部门应当责令其限期抢救修缮或者整修。
条件义务
-/
def check_2fb566997ab1_40 : Clause := .duty "优秀历史建筑的保护责任人未按照建筑的具体保护要求及时修缮致使建筑发生损毁危险或者未定期整修建筑立面的" "区房屋管理部门" "责令其限期抢救修缮或者整修"
theorem rule_2fb566997ab1_40 (f : Key → Fact) :
    evaluate check_2fb566997ab1_40 f = .opposed ↔ Opposed check_2fb566997ab1_40 f :=
  opposed_iff _ _
example : probes check_2fb566997ab1_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市历史风貌区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d7874e89717b0
原文节选
第四十二条（节选）　建筑的修缮无法按照建筑技术规范进行的，应当由市房屋管理部门组织有关专家和相关管理部门协调确定相应的修缮方案。
条件义务
-/
def check_2fb566997ab1_42 : Clause := .duty "建筑的修缮无法按照建筑技术规范进行的" "" "由市房屋管理部门组织有关专家和相关管理部门协调确定相应的修缮方案"
theorem rule_2fb566997ab1_42 (f : Key → Fact) :
    evaluate check_2fb566997ab1_42 f = .opposed ↔ Opposed check_2fb566997ab1_42 f :=
  opposed_iff _ _
example : probes check_2fb566997ab1_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第十三条（节选）　经营者给对方折扣、给中间人佣金的，必须如实入帐。
条件义务
-/
def check_e8af45c92c0a_13 : Clause := .duty "经营者给对方折扣、给中间人佣金的" "" "如实入帐"
theorem rule_e8af45c92c0a_13 (f : Key → Fact) :
    evaluate check_e8af45c92c0a_13 f = .opposed ↔ Opposed check_e8af45c92c0a_13 f :=
  opposed_iff _ _
example : probes check_e8af45c92c0a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f99f6d00a19
原文节选
第二十八条（节选）　其他机关、单位收到相关举报、线索的，应当及时移送国家安全机关。
条件义务
-/
def check_13ae36e893e8_28 : Clause := .duty "其他机关、单位收到相关举报、线索的" "" "及时移送国家安全机关"
theorem rule_13ae36e893e8_28 (f : Key → Fact) :
    evaluate check_13ae36e893e8_28 f = .opposed ↔ Opposed check_13ae36e893e8_28 f :=
  opposed_iff _ _
example : probes check_13ae36e893e8_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第十四条（节选）　古树、名木或者古树后续资源在居民庭院内的，建设单位应当给予原养护责任人适当的补偿。
条件义务
-/
def check_494cf19965a3_14 : Clause := .duty "古树、名木或者古树后续资源在居民庭院内的" "建设单位" "给予原养护责任人适当的补偿"
theorem rule_494cf19965a3_14 (f : Key → Fact) :
    evaluate check_494cf19965a3_14 f = .opposed ↔ Opposed check_494cf19965a3_14 f :=
  opposed_iff _ _
example : probes check_494cf19965a3_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第十九条（节选）　在检查中发现树木生长有异常或者环境状况影响树木生长的，应当及时采取保护措施。
条件义务
-/
def check_494cf19965a3_19 : Clause := .duty "在检查中发现树木生长有异常或者环境状况影响树木生长的" "" "及时采取保护措施"
theorem rule_494cf19965a3_19 (f : Key → Fact) :
    evaluate check_494cf19965a3_19 f = .opposed ↔ Opposed check_494cf19965a3_19 f :=
  opposed_iff _ _
example : probes check_494cf19965a3_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第二十三条（节选）　古树、名木和古树后续资源养护责任人发现树木衰萎、濒危的，应当及时向市绿化行政管理部门或者区管理古树名木的部门报告。
条件义务
-/
def check_494cf19965a3_23 : Clause := .duty "古树、名木和古树后续资源养护责任人发现树木衰萎、濒危的" "" "及时向市绿化行政管理部门或者区管理古树名木的部门报告"
theorem rule_494cf19965a3_23 (f : Key → Fact) :
    evaluate check_494cf19965a3_23 f = .opposed ↔ Opposed check_494cf19965a3_23 f :=
  opposed_iff _ _
example : probes check_494cf19965a3_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第二十四条（节选）　古树、名木和古树后续资源死亡未经市绿化行政管理部门或者区管理古树名木的部门核实注销的，养护责任人不得擅自处理。
条件禁止
-/
def check_494cf19965a3_24 : Clause := .ban "古树、名木和古树后续资源死亡未经市绿化行政管理部门或者区管理古树名木的部门核实注销的" "养护责任人" "擅自处理"
theorem rule_494cf19965a3_24 (f : Key → Fact) :
    evaluate check_494cf19965a3_24 f = .opposed ↔ Opposed check_494cf19965a3_24 f :=
  opposed_iff _ _
example : probes check_494cf19965a3_24 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第十八条（节选）　市和区人民政府及其有关部门为应对突发事件依法征用台湾同胞投资者的动产或者不动产的，应当依法予以补偿。
条件义务
-/
def check_be7c0a20b66a_18 : Clause := .duty "市和区人民政府及其有关部门为应对突发事件依法征用台湾同胞投资者的动产或者不动产的" "" "依法予以补偿"
theorem rule_be7c0a20b66a_18 (f : Key → Fact) :
    evaluate check_be7c0a20b66a_18 f = .opposed ↔ Opposed check_be7c0a20b66a_18 f :=
  opposed_iff _ _
example : probes check_be7c0a20b66a_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市台湾同胞投资权益保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbefddc73026
原文节选
第二十条（节选）　医疗机构应当按照规定书写和保存医疗文书，并为就诊的台湾同胞申请台湾地区健保机构核退费用提供便利。
并列义务
-/
def check_be7c0a20b66a_20 : Clause := .both "医疗机构" "按照规定书写和保存医疗文书" "为就诊的台湾同胞申请台湾地区健保机构核退费用提供便利"
theorem rule_be7c0a20b66a_20 (f : Key → Fact) :
    evaluate check_be7c0a20b66a_20 f = .opposed ↔ Opposed check_be7c0a20b66a_20 f :=
  opposed_iff _ _
example : probes check_be7c0a20b66a_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第十九条（节选）　法律、法规对其他鉴定机构、其他鉴定人从事司法鉴定业务有资格资质许可规定的，行业主管部门应当加强审核管理。
条件义务
-/
def check_48d2c42b3aa9_19 : Clause := .duty "法律、法规对其他鉴定机构、其他鉴定人从事司法鉴定业务有资格资质许可规定的" "行业主管部门" "加强审核管理"
theorem rule_48d2c42b3aa9_19 (f : Key → Fact) :
    evaluate check_48d2c42b3aa9_19 f = .opposed ↔ Opposed check_48d2c42b3aa9_19 f :=
  opposed_iff _ _
example : probes check_48d2c42b3aa9_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第二十一条（节选）　办案机关委托司法鉴定的，应当向司法鉴定机构出具司法鉴定委托文书。
条件义务
-/
def check_48d2c42b3aa9_21 : Clause := .duty "办案机关委托司法鉴定的" "" "向司法鉴定机构出具司法鉴定委托文书"
theorem rule_48d2c42b3aa9_21 (f : Key → Fact) :
    evaluate check_48d2c42b3aa9_21 f = .opposed ↔ Opposed check_48d2c42b3aa9_21 f :=
  opposed_iff _ _
example : probes check_48d2c42b3aa9_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第二十二条（节选）　鉴定事项涉及个人人身的，司法鉴定机构应当对被鉴定人及其陪同人员的身份信息进行识别和记录。
条件义务
-/
def check_48d2c42b3aa9_22 : Clause := .duty "鉴定事项涉及个人人身的" "司法鉴定机构" "对被鉴定人及其陪同人员的身份信息进行识别和记录"
theorem rule_48d2c42b3aa9_22 (f : Key → Fact) :
    evaluate check_48d2c42b3aa9_22 f = .opposed ↔ Opposed check_48d2c42b3aa9_22 f :=
  opposed_iff _ _
example : probes check_48d2c42b3aa9_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第二十八条（节选）　没有约定鉴定时限的，鉴定机构应当按照有关法律、法规、部门规章规定的时限完成鉴定。
条件义务
-/
def check_48d2c42b3aa9_28 : Clause := .duty "没有约定鉴定时限的" "鉴定机构" "按照有关法律、法规、部门规章规定的时限完成鉴定"
theorem rule_48d2c42b3aa9_28 (f : Key → Fact) :
    evaluate check_48d2c42b3aa9_28 f = .opposed ↔ Opposed check_48d2c42b3aa9_28 f :=
  opposed_iff _ _
example : probes check_48d2c42b3aa9_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第三十六条（节选）　法律援助受援人缴纳司法鉴定费有困难的，司法鉴定机构应当缓收、减收或者免收司法鉴定费用。
条件义务
-/
def check_48d2c42b3aa9_36 : Clause := .duty "法律援助受援人缴纳司法鉴定费有困难的" "司法鉴定机构" "缓收、减收或者免收司法鉴定费用"
theorem rule_48d2c42b3aa9_36 (f : Key → Fact) :
    evaluate check_48d2c42b3aa9_36 f = .opposed ↔ Opposed check_48d2c42b3aa9_36 f :=
  opposed_iff _ _
example : probes check_48d2c42b3aa9_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第十一条（节选）　市场监督管理部门应当加强对格式条款公示的指导，并制定相应的工作指引。
并列义务
-/
def check_c6cf1b4271b6_11 : Clause := .both "市场监督管理部门" "加强对格式条款公示的指导" "制定相应的工作指引"
theorem rule_c6cf1b4271b6_11 (f : Key → Fact) :
    evaluate check_c6cf1b4271b6_11 f = .opposed ↔ Opposed check_c6cf1b4271b6_11 f :=
  opposed_iff _ _
example : probes check_c6cf1b4271b6_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第十二条（节选）　需要办理其他经营许可的，应当依法向有关行政管理部门办理。
条件义务
-/
def check_4f1af66b8aff_12 : Clause := .duty "需要办理其他经营许可的" "" "依法向有关行政管理部门办理"
theorem rule_4f1af66b8aff_12 (f : Key → Fact) :
    evaluate check_4f1af66b8aff_12 f = .opposed ↔ Opposed check_4f1af66b8aff_12 f :=
  opposed_iff _ _
example : probes check_4f1af66b8aff_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第十三条（节选）　市场经营管理者在其注册地以外的其他场所另行设立商品交易市场的，应当向所在地市场监督管理部门办理分支机构登记注册手续。
条件义务
-/
def check_4f1af66b8aff_13 : Clause := .duty "市场经营管理者在其注册地以外的其他场所另行设立商品交易市场的" "" "向所在地市场监督管理部门办理分支机构登记注册手续"
theorem rule_4f1af66b8aff_13 (f : Key → Fact) :
    evaluate check_4f1af66b8aff_13 f = .opposed ↔ Opposed check_4f1af66b8aff_13 f :=
  opposed_iff _ _
example : probes check_4f1af66b8aff_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e70fc5af36d8
原文节选
第二十六条（节选）　特约经销品牌商品的，场内经营者应当取得授权证明。
条件义务
-/
def check_4f1af66b8aff_26 : Clause := .duty "特约经销品牌商品的" "场内经营者" "取得授权证明"
theorem rule_4f1af66b8aff_26 (f : Key → Fact) :
    evaluate check_4f1af66b8aff_26 f = .opposed ↔ Opposed check_4f1af66b8aff_26 f :=
  opposed_iff _ _
example : probes check_4f1af66b8aff_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市商品包装物减量若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d786bd28914b5
原文节选
第四条（节选）　商务行政管理部门应当督促商业企业按照本规定要求加强进货检查验收，并会同相关部门推进商品包装物的回收再利用工作。
并列义务
-/
def check_53a8a738416f_4 : Clause := .both "商务行政管理部门" "督促商业企业按照本规定要求加强进货检查验收" "会同相关部门推进商品包装物的回收再利用工作"
theorem rule_53a8a738416f_4 (f : Key → Fact) :
    evaluate check_53a8a738416f_4 f = .opposed ↔ Opposed check_53a8a738416f_4 f :=
  opposed_iff _ _
example : probes check_53a8a738416f_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285983c418e4
原文节选
第十九条（节选）　市和区、县人民政府应当加强对国防教育基地的规划、建设和管理，并为其发挥作用提供必要的保障。
并列义务
-/
def check_0da91c4e8402_19 : Clause := .both "市和区、县人民政府" "加强对国防教育基地的规划、建设和管理" "为其发挥作用提供必要的保障"
theorem rule_0da91c4e8402_19 (f : Key → Fact) :
    evaluate check_0da91c4e8402_19 f = .opposed ↔ Opposed check_0da91c4e8402_19 f :=
  opposed_iff _ _
example : probes check_0da91c4e8402_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第三十条（节选）　土壤污染影响或者可能影响地下水的，应当包括地下水污染防治的内容。
条件义务
-/
def check_8b94bdea824c_30 : Clause := .duty "土壤污染影响或者可能影响地下水的" "" "包括地下水污染防治的内容"
theorem rule_8b94bdea824c_30 (f : Key → Fact) :
    evaluate check_8b94bdea824c_30 f = .opposed ↔ Opposed check_8b94bdea824c_30 f :=
  opposed_iff _ _
example : probes check_8b94bdea824c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第三十六条（节选）　实施风险管控的，应当定期向区生态环境部门报告。
条件义务
-/
def check_8b94bdea824c_36 : Clause := .duty "实施风险管控的" "" "定期向区生态环境部门报告"
theorem rule_8b94bdea824c_36 (f : Key → Fact) :
    evaluate check_8b94bdea824c_36 f = .opposed ↔ Opposed check_8b94bdea824c_36 f :=
  opposed_iff _ _
example : probes check_8b94bdea824c_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第四十四条（节选）　发现存在土壤污染隐患或者污染迹象的，应当及时向相关部门报告。
条件义务
-/
def check_8b94bdea824c_44 : Clause := .duty "发现存在土壤污染隐患或者污染迹象的" "" "及时向相关部门报告"
theorem rule_8b94bdea824c_44 (f : Key → Fact) :
    evaluate check_8b94bdea824c_44 f = .opposed ↔ Opposed check_8b94bdea824c_44 f :=
  opposed_iff _ _
example : probes check_8b94bdea824c_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第四十六条（节选）　举报人举报所在单位的，该单位不得以解除、变更劳动合同或者其他方式对举报人进行打击报复。
条件禁止
-/
def check_8b94bdea824c_46 : Clause := .ban "举报人举报所在单位的" "该单位" "以解除、变更劳动合同或者其他方式对举报人进行打击报复"
theorem rule_8b94bdea824c_46 (f : Key → Fact) :
    evaluate check_8b94bdea824c_46 f = .opposed ↔ Opposed check_8b94bdea824c_46 f :=
  opposed_iff _ _
example : probes check_8b94bdea824c_46 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b5a833ccc28e7
原文节选
第四十八条（节选）　土壤污染防治违法行为涉嫌犯罪的，生态环境部门和其他负有土壤污染防治监督管理职责的部门应当及时将案件移送司法机关。
条件义务
-/
def check_8b94bdea824c_48 : Clause := .duty "土壤污染防治违法行为涉嫌犯罪的" "生态环境部门和其他负有土壤污染防治监督管理职责的部门" "及时将案件移送司法机关"
theorem rule_8b94bdea824c_48 (f : Key → Fact) :
    evaluate check_8b94bdea824c_48 f = .opposed ↔ Opposed check_8b94bdea824c_48 f :=
  opposed_iff _ _
example : probes check_8b94bdea824c_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第二十五条（节选）　变更的内容不符合规划要求的，规划资源行政管理部门不得批准。
条件禁止
-/
def check_4e0a855a74b7_25 : Clause := .ban "变更的内容不符合规划要求的" "规划资源行政管理部门" "批准"
theorem rule_4e0a855a74b7_25 (f : Key → Fact) :
    evaluate check_4e0a855a74b7_25 f = .opposed ↔ Opposed check_4e0a855a74b7_25 f :=
  opposed_iff _ _
example : probes check_4e0a855a74b7_25 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《上海市地下空间规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38820c0108ba
原文节选
第二十六条（节选）　建设地下管线工程的，建设单位应当委托具有相应资质的测绘单位开展地下管线跟踪测量。
条件义务
-/
def check_4e0a855a74b7_26 : Clause := .duty "建设地下管线工程的" "建设单位" "委托具有相应资质的测绘单位开展地下管线跟踪测量"
theorem rule_4e0a855a74b7_26 (f : Key → Fact) :
    evaluate check_4e0a855a74b7_26 f = .opposed ↔ Opposed check_4e0a855a74b7_26 f :=
  opposed_iff _ _
example : probes check_4e0a855a74b7_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
