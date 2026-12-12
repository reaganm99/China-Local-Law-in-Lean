import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第三十四条（节选）　自贸试验区应当按照依法合规、风险可控、服务实体经济的原则，扩大金融领域对外开放，
依明示要求办理
-/
def check_91637a509686_34 : Rule := ⟨"自贸试验区", .instruction, "按照依法合规、风险可控、服务实体经济的原则", "扩大金融领域对外开放"⟩
theorem rule_91637a509686_34 (e : Evidence) :
    review check_91637a509686_34 e = .missing ↔ gap check_91637a509686_34 e :=
  gap_iff check_91637a509686_34 e
example : tests check_91637a509686_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第二十九条（节选）　昆明市人民政府承担云龙水库保护管理职责的机构应当根据城市供水和防汛安全的需要，采取措施，
根据实际情况办理
-/
def check_59a511bca632_29 : Rule := ⟨"昆明市人民政府承担云龙水库保护管理职责的机构", .circumstance, "根据城市供水和防汛安全的需要", "采取措施"⟩
theorem rule_59a511bca632_29 (e : Evidence) :
    review check_59a511bca632_29 e = .missing ↔ gap check_59a511bca632_29 e :=
  gap_iff check_59a511bca632_29 e
example : tests check_59a511bca632_29 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第七条（节选）　教育、科技、劳动保障等行政部门，应当按照各自的职责，做好人才资源开发工作。
依明示要求办理
-/
def check_f96a3e24ac96_7 : Rule := ⟨"教育、科技、劳动保障等行政部门，", .instruction, "按照各自的职责", "做好人才资源开发工作"⟩
theorem rule_f96a3e24ac96_7 (e : Evidence) :
    review check_f96a3e24ac96_7 e = .missing ↔ gap check_f96a3e24ac96_7 e :=
  gap_iff check_f96a3e24ac96_7 e
example : tests check_f96a3e24ac96_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第三十二条（节选）　信息系统的运营、使用单位应当按照信息安全等级保护的管理规范和技术标准，确定本单位信息系统的安全保护等级，
依明示要求办理
-/
def check_e153af2ce67c_32 : Rule := ⟨"信息系统的运营、使用单位", .instruction, "按照信息安全等级保护的管理规范和技术标准", "确定本单位信息系统的安全保护等级"⟩
theorem rule_e153af2ce67c_32 (e : Evidence) :
    review check_e153af2ce67c_32 e = .missing ↔ gap check_e153af2ce67c_32 e :=
  gap_iff check_e153af2ce67c_32 e
example : tests check_e153af2ce67c_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第二十条（节选）　对公众开放的全民健身体育设施的管理单位应当按照项目要求，配备社会体育指导员。
依明示要求办理
-/
def check_f94b97ff836f_20 : Rule := ⟨"对公众开放的全民健身体育设施的管理单位", .instruction, "按照项目要求", "配备社会体育指导员"⟩
theorem rule_f94b97ff836f_20 (e : Evidence) :
    review check_f94b97ff836f_20 e = .missing ↔ gap check_f94b97ff836f_20 e :=
  gap_iff check_f94b97ff836f_20 e
example : tests check_f94b97ff836f_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第二十五条（节选）　公共图书馆应当按照知识产权保护的法律、行政法规规定，保护和使用文献信息。
依明示要求办理
-/
def check_3da02191aee0_25 : Rule := ⟨"公共图书馆", .instruction, "按照知识产权保护的法律、行政法规规定", "保护和使用文献信息"⟩
theorem rule_3da02191aee0_25 (e : Evidence) :
    review check_3da02191aee0_25 e = .missing ↔ gap check_3da02191aee0_25 e :=
  gap_iff check_3da02191aee0_25 e
example : tests check_3da02191aee0_25 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第二十七条（节选）　政府设立的公共图书馆应当按照国家有关规定，履行馆内古籍保护、研究、宣传和利用职能。
依明示要求办理
-/
def check_3da02191aee0_27 : Rule := ⟨"政府设立的公共图书馆", .instruction, "按照国家有关规定", "履行馆内古籍保护、研究、宣传和利用职能"⟩
theorem rule_3da02191aee0_27 (e : Evidence) :
    review check_3da02191aee0_27 e = .missing ↔ gap check_3da02191aee0_27 e :=
  gap_iff check_3da02191aee0_27 e
example : tests check_3da02191aee0_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第十三条（节选）　农业机械科研、推广单位应当根据农业和农村经济发展的需求，开展农业机械新机具的研究开发和示范推广。
根据实际情况办理
-/
def check_98bcad48424e_13 : Rule := ⟨"农业机械科研、推广单位", .circumstance, "根据农业和农村经济发展的需求", "开展农业机械新机具的研究开发和示范推广"⟩
theorem rule_98bcad48424e_13 (e : Evidence) :
    review check_98bcad48424e_13 e = .missing ↔ gap check_98bcad48424e_13 e :=
  gap_iff check_98bcad48424e_13 e
example : tests check_98bcad48424e_13 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第十九条（节选）　农村公路设计、建设、施工和监理单位应当按照职责，建立质量安全责任人档案，
依明示要求办理
-/
def check_d68e3d3cfcfe_19 : Rule := ⟨"农村公路设计、建设、施工和监理单位", .instruction, "按照职责", "建立质量安全责任人档案"⟩
theorem rule_d68e3d3cfcfe_19 (e : Evidence) :
    review check_d68e3d3cfcfe_19 e = .missing ↔ gap check_d68e3d3cfcfe_19 e :=
  gap_iff check_d68e3d3cfcfe_19 e
example : tests check_d68e3d3cfcfe_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第十五条（节选）　学校、幼儿园应当根据不同年龄阶段学生的特点，开展家庭美德和反家庭暴力宣传教育，
根据实际情况办理
-/
def check_169c35ea7c19_15 : Rule := ⟨"学校、幼儿园", .circumstance, "根据不同年龄阶段学生的特点", "开展家庭美德和反家庭暴力宣传教育"⟩
theorem rule_169c35ea7c19_15 (e : Evidence) :
    review check_169c35ea7c19_15 e = .missing ↔ gap check_169c35ea7c19_15 e :=
  gap_iff check_169c35ea7c19_15 e
example : tests check_169c35ea7c19_15 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省发展规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e78ef626bf
原文节选
第二十三条（节选）　县级以上人民政府及其有关部门应当根据发展规划，及时制定实施方案，
依明示要求办理
-/
def check_d41f376829e3_23 : Rule := ⟨"县级以上人民政府及其有关部门", .instruction, "根据发展规划", "及时制定实施方案"⟩
theorem rule_d41f376829e3_23 (e : Evidence) :
    review check_d41f376829e3_23 e = .missing ↔ gap check_d41f376829e3_23 e :=
  gap_iff check_d41f376829e3_23 e
example : tests check_d41f376829e3_23 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第三十四条（节选）　县级以上人民政府应当按照产生者付费原则，建立生活垃圾处理收费制度；
依明示要求办理
-/
def check_88f520676101_34 : Rule := ⟨"县级以上人民政府", .instruction, "按照产生者付费原则", "建立生活垃圾处理收费制度"⟩
theorem rule_88f520676101_34 (e : Evidence) :
    review check_88f520676101_34 e = .missing ↔ gap check_88f520676101_34 e :=
  gap_iff check_88f520676101_34 e
example : tests check_88f520676101_34 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第二条（节选）　在本省行政区域内应当依据国家通用语言文字的规范和标准，推广普通话，
依明示要求办理
-/
def check_9425964b76fa_2 : Rule := ⟨"在本省行政区域内", .instruction, "依据国家通用语言文字的规范和标准", "推广普通话"⟩
theorem rule_9425964b76fa_2 (e : Evidence) :
    review check_9425964b76fa_2 e = .missing ↔ gap check_9425964b76fa_2 e :=
  gap_iff check_9425964b76fa_2 e
example : tests check_9425964b76fa_2 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第六十一条（节选）　县（市、区）人民政府自然资源、农业农村主管部门和乡（镇）人民政府、街道办事处应当按照各自职责，建立土地日常巡查制度，
依明示要求办理
-/
def check_05f6355fd45e_61 : Rule := ⟨"县（市、区）人民政府自然资源、农业农村主管部门和乡（镇）人民政府、街道办事处", .instruction, "按照各自职责", "建立土地日常巡查制度"⟩
theorem rule_05f6355fd45e_61 (e : Evidence) :
    review check_05f6355fd45e_61 e = .missing ↔ gap check_05f6355fd45e_61 e :=
  gap_iff check_05f6355fd45e_61 e
example : tests check_05f6355fd45e_61 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第二十一条（节选）　危库、险库、病库以及其他需要重点监管的尾矿库的运营、管理单位应当按照规定，进行土壤污染状况监测和定期评估。
依明示要求办理
-/
def check_ab2f3d2a2ddd_21 : Rule := ⟨"危库、险库、病库以及其他需要重点监管的尾矿库的运营、管理单位", .instruction, "按照规定", "进行土壤污染状况监测和定期评估"⟩
theorem rule_ab2f3d2a2ddd_21 (e : Evidence) :
    review check_ab2f3d2a2ddd_21 e = .missing ↔ gap check_ab2f3d2a2ddd_21 e :=
  gap_iff check_ab2f3d2a2ddd_21 e
example : tests check_ab2f3d2a2ddd_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第二十六条（节选）　畜禽养殖场应当根据养殖规模和污染防治需要，建设相应的畜禽粪便、污水与雨水分流设施，
根据实际情况办理
-/
def check_ab2f3d2a2ddd_26 : Rule := ⟨"畜禽养殖场", .circumstance, "根据养殖规模和污染防治需要", "建设相应的畜禽粪便、污水与雨水分流设施"⟩
theorem rule_ab2f3d2a2ddd_26 (e : Evidence) :
    review check_ab2f3d2a2ddd_26 e = .missing ↔ gap check_ab2f3d2a2ddd_26 e :=
  gap_iff check_ab2f3d2a2ddd_26 e
example : tests check_ab2f3d2a2ddd_26 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第十六条（节选）　公安、交通运输、住房城乡建设等部门和乡（镇）人民政府、街道办事处应当按照各自职责，加强学校及其周边交通营运和安全管理，
依明示要求办理
-/
def check_97b28c9ae061_16 : Rule := ⟨"公安、交通运输、住房城乡建设等部门和乡（镇）人民政府、街道办事处", .instruction, "按照各自职责", "加强学校及其周边交通营运和安全管理"⟩
theorem rule_97b28c9ae061_16 (e : Evidence) :
    review check_97b28c9ae061_16 e = .missing ↔ gap check_97b28c9ae061_16 e :=
  gap_iff check_97b28c9ae061_16 e
example : tests check_97b28c9ae061_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第四条（节选）　平台经济、低空经济等新兴行业、领域的生产经营单位应当根据本行业、领域的特点，建立健全并落实全员安全生产责任制，
根据实际情况办理
-/
def check_2f23ad7f1a9c_4 : Rule := ⟨"平台经济、低空经济等新兴行业、领域的生产经营单位", .circumstance, "根据本行业、领域的特点", "建立健全并落实全员安全生产责任制"⟩
theorem rule_2f23ad7f1a9c_4 (e : Evidence) :
    review check_2f23ad7f1a9c_4 e = .missing ↔ gap check_2f23ad7f1a9c_4 e :=
  gap_iff check_2f23ad7f1a9c_4 e
example : tests check_2f23ad7f1a9c_4 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第四十五条（节选）　县级以上人民政府应急管理、住房城乡建设、消防等部门和单位应当按照各自职能职责，依法做好高层建筑的消防安全工作。
依明示要求办理
-/
def check_2f23ad7f1a9c_45 : Rule := ⟨"县级以上人民政府应急管理、住房城乡建设、消防等部门和单位", .instruction, "按照各自职能职责", "依法做好高层建筑的消防安全工作"⟩
theorem rule_2f23ad7f1a9c_45 (e : Evidence) :
    review check_2f23ad7f1a9c_45 e = .missing ↔ gap check_2f23ad7f1a9c_45 e :=
  gap_iff check_2f23ad7f1a9c_45 e
example : tests check_2f23ad7f1a9c_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284243d201c7
原文节选
第七条（节选）　各级人民政府的有关部门、人民法院、人民检察院以及工会、共产主义青年团应当按照各自职责，保障和维护妇女权益。
依明示要求办理
-/
def check_8db231baf677_7 : Rule := ⟨"各级人民政府的有关部门、人民法院、人民检察院以及工会、共产主义青年团", .instruction, "按照各自职责", "保障和维护妇女权益"⟩
theorem rule_8db231baf677_7 (e : Evidence) :
    review check_8db231baf677_7 e = .missing ↔ gap check_8db231baf677_7 e :=
  gap_iff check_8db231baf677_7 e
example : tests check_8db231baf677_7 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第九条（节选）　凡到本省工作的华侨科技、管理等专业人员和海外学成人员，有关部门应当按照来去自由的原则，及时受理、审批和安置，
依明示要求办理
-/
def check_e50a3e8d0d6a_9 : Rule := ⟨"凡到本省工作的华侨科技、管理等专业人员和海外学成人员，有关部门", .instruction, "按照来去自由的原则", "及时受理、审批和安置"⟩
theorem rule_e50a3e8d0d6a_9 (e : Evidence) :
    review check_e50a3e8d0d6a_9 e = .missing ↔ gap check_e50a3e8d0d6a_9 e :=
  gap_iff check_e50a3e8d0d6a_9 e
example : tests check_e50a3e8d0d6a_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第二十七条（节选）　学校、幼儿园应当根据家长的需求，组织开展家庭教育指导服务和实践活动，
根据实际情况办理
-/
def check_d0a85bb772f3_27 : Rule := ⟨"学校、幼儿园", .circumstance, "根据家长的需求", "组织开展家庭教育指导服务和实践活动"⟩
theorem rule_d0a85bb772f3_27 (e : Evidence) :
    review check_d0a85bb772f3_27 e = .missing ↔ gap check_d0a85bb772f3_27 e :=
  gap_iff check_d0a85bb772f3_27 e
example : tests check_d0a85bb772f3_27 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第八条（节选）　市场监督管理、财政、税务、统计等行政管理部门应当按照职能分工，协同做好技术市场的监督管理工作。
依明示要求办理
-/
def check_082ac1a05497_8 : Rule := ⟨"市场监督管理、财政、税务、统计等行政管理部门", .instruction, "按照职能分工", "协同做好技术市场的监督管理工作"⟩
theorem rule_082ac1a05497_8 (e : Evidence) :
    review check_082ac1a05497_8 e = .missing ↔ gap check_082ac1a05497_8 e :=
  gap_iff check_082ac1a05497_8 e
example : tests check_082ac1a05497_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第四十条（节选）　各级人民政府及其有关部门和企业事业单位，应当按照突发事件应对有关法律法规的规定，做好抚仙湖流域突发生态环境事件的风险控制、应急准备、应急处置和事后恢复等工作。
依明示要求办理
-/
def check_825220ef7a38_40 : Rule := ⟨"各级人民政府及其有关部门和企业事业单位，", .instruction, "按照突发事件应对有关法律法规的规定", "做好抚仙湖流域突发生态环境事件的风险控制、应急准备、应急处置和事后恢复等工作"⟩
theorem rule_825220ef7a38_40 (e : Evidence) :
    review check_825220ef7a38_40 e = .missing ↔ gap check_825220ef7a38_40 e :=
  gap_iff check_825220ef7a38_40 e
example : tests check_825220ef7a38_40 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第三十三条（节选）　旅游经营者应当按照国家和省有关规定，建立安全、卫生管理制度和责任制度、应急处置制度；
依明示要求办理
-/
def check_2b4b74dd4243_33 : Rule := ⟨"旅游经营者", .instruction, "按照国家和省有关规定", "建立安全、卫生管理制度和责任制度、应急处置制度"⟩
theorem rule_2b4b74dd4243_33 (e : Evidence) :
    review check_2b4b74dd4243_33 e = .missing ↔ gap check_2b4b74dd4243_33 e :=
  gap_iff check_2b4b74dd4243_33 e
example : tests check_2b4b74dd4243_33 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第五十一条（节选）　玉溪市人民政府、江川区人民政府应当按照星云湖保护治理有关规划的要求，调整产业结构，
依明示要求办理
-/
def check_ca9129c41251_51 : Rule := ⟨"玉溪市人民政府、江川区人民政府", .instruction, "按照星云湖保护治理有关规划的要求", "调整产业结构"⟩
theorem rule_ca9129c41251_51 (e : Evidence) :
    review check_ca9129c41251_51 e = .missing ↔ gap check_ca9129c41251_51 e :=
  gap_iff check_ca9129c41251_51 e
example : tests check_ca9129c41251_51 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第八条（节选）　市、区人民政府应当按照城市建设专项规划的要求，建设和完善各类市政公用设施，
依明示要求办理
-/
def check_9374027db797_8 : Rule := ⟨"市、区人民政府", .instruction, "按照城市建设专项规划的要求", "建设和完善各类市政公用设施"⟩
theorem rule_9374027db797_8 (e : Evidence) :
    review check_9374027db797_8 e = .missing ↔ gap check_9374027db797_8 e :=
  gap_iff check_9374027db797_8 e
example : tests check_9374027db797_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第五十一条（节选）　玉溪市、通海县人民政府应当按照杞麓湖保护治理有关规划的要求，调整产业结构，
依明示要求办理
-/
def check_3987c82b6028_51 : Rule := ⟨"玉溪市、通海县人民政府", .instruction, "按照杞麓湖保护治理有关规划的要求", "调整产业结构"⟩
theorem rule_3987c82b6028_51 (e : Evidence) :
    review check_3987c82b6028_51 e = .missing ↔ gap check_3987c82b6028_51 e :=
  gap_iff check_3987c82b6028_51 e
example : tests check_3987c82b6028_51 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第五十条（节选）　档案馆应当按照国家和省有关规定，建立完善档案数字资源的检测、备份、迁移、恢复等工作机制，
依明示要求办理
-/
def check_771023c484ae_50 : Rule := ⟨"档案馆", .instruction, "按照国家和省有关规定", "建立完善档案数字资源的检测、备份、迁移、恢复等工作机制"⟩
theorem rule_771023c484ae_50 (e : Evidence) :
    review check_771023c484ae_50 e = .missing ↔ gap check_771023c484ae_50 e :=
  gap_iff check_771023c484ae_50 e
example : tests check_771023c484ae_50 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第四条（节选）　教育、公安、民政等有关行政部门和社会团体应当按照各自的职责，配合卫生健康行政主管部门做好母婴保健工作。
依明示要求办理
-/
def check_edad8907ec2f_4 : Rule := ⟨"教育、公安、民政等有关行政部门和社会团体", .instruction, "按照各自的职责", "配合卫生健康行政主管部门做好母婴保健工作"⟩
theorem rule_edad8907ec2f_4 (e : Evidence) :
    review check_edad8907ec2f_4 e = .missing ↔ gap check_edad8907ec2f_4 e :=
  gap_iff check_edad8907ec2f_4 e
example : tests check_edad8907ec2f_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192940528ed30e5
原文节选
第二十六条（节选）　各级卫生健康行政主管部门应当按照分级管理的原则，加强对母婴保健人员的培训，
依明示要求办理
-/
def check_edad8907ec2f_26 : Rule := ⟨"各级卫生健康行政主管部门", .instruction, "按照分级管理的原则", "加强对母婴保健人员的培训"⟩
theorem rule_edad8907ec2f_26 (e : Evidence) :
    review check_edad8907ec2f_26 e = .missing ↔ gap check_edad8907ec2f_26 e :=
  gap_iff check_edad8907ec2f_26 e
example : tests check_edad8907ec2f_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省民族乡工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5610c246c
原文节选
第十二条（节选）　民族乡应当根据资源优势和市场需求，制定经济和社会发展中长期规划，
根据实际情况办理
-/
def check_31b103bfedbe_12 : Rule := ⟨"民族乡", .circumstance, "根据资源优势和市场需求", "制定经济和社会发展中长期规划"⟩
theorem rule_31b103bfedbe_12 (e : Evidence) :
    review check_31b103bfedbe_12 e = .missing ↔ gap check_31b103bfedbe_12 e :=
  gap_iff check_31b103bfedbe_12 e
example : tests check_31b103bfedbe_12 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文节选
第三十条（节选）　县级以上气象主管机构应当根据当地经济、社会、生态建设和气候状况，组织农业农村等部门做好精细化农业气候区划、农业气象灾害防御、农产品气候品质认证等工作。
根据实际情况办理
-/
def check_4ee527aa9bcb_30 : Rule := ⟨"县级以上气象主管机构", .circumstance, "根据当地经济、社会、生态建设和气候状况", "组织农业农村等部门做好精细化农业气候区划、农业气象灾害防御、农产品气候品质认证等工作"⟩
theorem rule_4ee527aa9bcb_30 (e : Evidence) :
    review check_4ee527aa9bcb_30 e = .missing ↔ gap check_4ee527aa9bcb_30 e :=
  gap_iff check_4ee527aa9bcb_30 e
example : tests check_4ee527aa9bcb_30 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第三十二条（节选）　建设单位应当按照设计标准，设置交通限制标志。
依明示要求办理
-/
def check_9b95c1a0a03f_32 : Rule := ⟨"建设单位", .instruction, "按照设计标准", "设置交通限制标志"⟩
theorem rule_9b95c1a0a03f_32 (e : Evidence) :
    review check_9b95c1a0a03f_32 e = .missing ↔ gap check_9b95c1a0a03f_32 e :=
  gap_iff check_9b95c1a0a03f_32 e
example : tests check_9b95c1a0a03f_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第十四条（节选）　省、市、县人民政府发展改革、工业和信息化、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草等有关部门应当按照各自职责，做好泸沽湖保护管理工作。
依明示要求办理
-/
def check_73344a18beca_14 : Rule := ⟨"省、市、县人民政府发展改革、工业和信息化、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草等有关部门", .instruction, "按照各自职责", "做好泸沽湖保护管理工作"⟩
theorem rule_73344a18beca_14 (e : Evidence) :
    review check_73344a18beca_14 e = .missing ↔ gap check_73344a18beca_14 e :=
  gap_iff check_73344a18beca_14 e
example : tests check_73344a18beca_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第四十五条（节选）　市、县人民政府应当按照泸沽湖流域国土空间保护和科学利用专项规划以及其他专项规划的要求，调整产业结构，
依明示要求办理
-/
def check_73344a18beca_45 : Rule := ⟨"市、县人民政府", .instruction, "按照泸沽湖流域国土空间保护和科学利用专项规划以及其他专项规划的要求", "调整产业结构"⟩
theorem rule_73344a18beca_45 (e : Evidence) :
    review check_73344a18beca_45 e = .missing ↔ gap check_73344a18beca_45 e :=
  gap_iff check_73344a18beca_45 e
example : tests check_73344a18beca_45 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第二十九条（节选）　公路（铁路）隧道应当按照有关规定和标准，设置消防设施、设备。
依明示要求办理
-/
def check_0495550ab552_29 : Rule := ⟨"公路（铁路）隧道", .instruction, "按照有关规定和标准", "设置消防设施、设备"⟩
theorem rule_0495550ab552_29 (e : Evidence) :
    review check_0495550ab552_29 e = .missing ↔ gap check_0495550ab552_29 e :=
  gap_iff check_0495550ab552_29 e
example : tests check_0495550ab552_29 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第六十一条（节选）　昆明市人民政府、有关县级人民政府应当按照滇池保护治理有关规划的要求，调整产业结构，
依明示要求办理
-/
def check_d6c95ee6fdca_61 : Rule := ⟨"昆明市人民政府、有关县级人民政府", .instruction, "按照滇池保护治理有关规划的要求", "调整产业结构"⟩
theorem rule_d6c95ee6fdca_61 (e : Evidence) :
    review check_d6c95ee6fdca_61 e = .missing ↔ gap check_d6c95ee6fdca_61 e :=
  gap_iff check_d6c95ee6fdca_61 e
example : tests check_d6c95ee6fdca_61 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省澄江化石地世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282be3a76eec
原文节选
第二十条（节选）　澄江县人民政府、有关镇人民政府和澄江化石地管理机构应当按照保护规划，采取措施帮助二级保护区内居民改善生产生活条件。
依明示要求办理
-/
def check_f3783eef4937_20 : Rule := ⟨"澄江县人民政府、有关镇人民政府和澄江化石地管理机构", .instruction, "按照保护规划", "采取措施帮助二级保护区内居民改善生产生活条件"⟩
theorem rule_f3783eef4937_20 (e : Evidence) :
    review check_f3783eef4937_20 e = .missing ↔ gap check_f3783eef4937_20 e :=
  gap_iff check_f3783eef4937_20 e
example : tests check_f3783eef4937_20 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第十四条（节选）　燃气设施建设工程竣工验收后，燃气设施建设单位应当按照国家有关档案管理的规定，收集、整理燃气设施建设工程项目的文件资料，
依明示要求办理
-/
def check_945afbc0a546_14 : Rule := ⟨"燃气设施建设工程竣工验收后，燃气设施建设单位", .instruction, "按照国家有关档案管理的规定", "收集、整理燃气设施建设工程项目的文件资料"⟩
theorem rule_945afbc0a546_14 (e : Evidence) :
    review check_945afbc0a546_14 e = .missing ↔ gap check_945afbc0a546_14 e :=
  gap_iff check_945afbc0a546_14 e
example : tests check_945afbc0a546_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省玉溪城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8ecf3283d
原文节选
第九条（节选）　市、区人民政府应当按照城市建设专项规划的要求，建设城市道路、绿地、停车场、公交站点、出租汽车停靠点、公厕等市政公用设施，
依明示要求办理
-/
def check_b9e686adc1df_9 : Rule := ⟨"市、区人民政府", .instruction, "按照城市建设专项规划的要求", "建设城市道路、绿地、停车场、公交站点、出租汽车停靠点、公厕等市政公用设施"⟩
theorem rule_b9e686adc1df_9 (e : Evidence) :
    review check_b9e686adc1df_9 e = .missing ↔ gap check_b9e686adc1df_9 e :=
  gap_iff check_b9e686adc1df_9 e
example : tests check_b9e686adc1df_9 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第三十九条（节选）　依照法律规定实行排污许可管理的企业事业单位和其他生产经营者应当按照排污许可证规定和有关标准规范，依法开展自行监测，
依明示要求办理
-/
def check_7c44ac69deaa_39 : Rule := ⟨"依照法律规定实行排污许可管理的企业事业单位和其他生产经营者", .instruction, "按照排污许可证规定和有关标准规范", "依法开展自行监测"⟩
theorem rule_7c44ac69deaa_39 (e : Evidence) :
    review check_7c44ac69deaa_39 e = .missing ↔ gap check_7c44ac69deaa_39 e :=
  gap_iff check_7c44ac69deaa_39 e
example : tests check_7c44ac69deaa_39 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第二十三条（节选）　各级工会、妇女联合会、共产主义青年团等社会团体，应当结合各自的特点，协助人民政府做好社会治安综合治理工作。
结合特定情况办理
-/
def check_7782c8f83ee5_23 : Rule := ⟨"各级工会、妇女联合会、共产主义青年团等社会团体，", .consider, "结合各自的特点", "协助人民政府做好社会治安综合治理工作"⟩
theorem rule_7782c8f83ee5_23 (e : Evidence) :
    review check_7782c8f83ee5_23 e = .missing ↔ gap check_7782c8f83ee5_23 e :=
  gap_iff check_7782c8f83ee5_23 e
example : tests check_7782c8f83ee5_23 =
    [.met, .missing, .met, .met, .missing, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aa9ca0b3318
原文节选
第十五条（节选）　司法行政、教育、科技等有关部门和单位应当按照职责分工，履行社会科学普及职责，
依明示要求办理
-/
def check_60ebaf5d7016_15 : Rule := ⟨"司法行政、教育、科技等有关部门和单位", .instruction, "按照职责分工", "履行社会科学普及职责"⟩
theorem rule_60ebaf5d7016_15 (e : Evidence) :
    review check_60ebaf5d7016_15 e = .missing ↔ gap check_60ebaf5d7016_15 e :=
  gap_iff check_60ebaf5d7016_15 e
example : tests check_60ebaf5d7016_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第五十四条（节选）　各级人民政府应当根据禁毒工作需要，保障禁毒经费并专款专用，
根据实际情况办理
-/
def check_0b7bf317dc4a_54 : Rule := ⟨"各级人民政府", .circumstance, "根据禁毒工作需要", "保障禁毒经费并专款专用"⟩
theorem rule_0b7bf317dc4a_54 (e : Evidence) :
    review check_0b7bf317dc4a_54 e = .missing ↔ gap check_0b7bf317dc4a_54 e :=
  gap_iff check_0b7bf317dc4a_54 e
example : tests check_0b7bf317dc4a_54 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第十四条（节选）　县级以上人民政府发展改革、工业和信息化、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草等有关部门应当按照各自职责，做好程海保护管理工作。
依明示要求办理
-/
def check_aa0082819e1f_14 : Rule := ⟨"县级以上人民政府发展改革、工业和信息化、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、文化和旅游、应急管理、市场监管、林草等有关部门", .instruction, "按照各自职责", "做好程海保护管理工作"⟩
theorem rule_aa0082819e1f_14 (e : Evidence) :
    review check_aa0082819e1f_14 e = .missing ↔ gap check_aa0082819e1f_14 e :=
  gap_iff check_aa0082819e1f_14 e
example : tests check_aa0082819e1f_14 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第五十条（节选）　丽江市、永胜县人民政府应当按照程海保护治理有关规划的要求，调整产业结构，
依明示要求办理
-/
def check_aa0082819e1f_50 : Rule := ⟨"丽江市、永胜县人民政府", .instruction, "按照程海保护治理有关规划的要求", "调整产业结构"⟩
theorem rule_aa0082819e1f_50 (e : Evidence) :
    review check_aa0082819e1f_50 e = .missing ↔ gap check_aa0082819e1f_50 e :=
  gap_iff check_aa0082819e1f_50 e
example : tests check_aa0082819e1f_50 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第十六条（节选）　省、有关州市县花卉产业管理机构应当根据花卉产业发展规划和市场需求，引导花卉产业结构调整，
根据实际情况办理
-/
def check_a9c82b6ba4c4_16 : Rule := ⟨"省、有关州市县花卉产业管理机构", .circumstance, "根据花卉产业发展规划和市场需求", "引导花卉产业结构调整"⟩
theorem rule_a9c82b6ba4c4_16 (e : Evidence) :
    review check_a9c82b6ba4c4_16 e = .missing ↔ gap check_a9c82b6ba4c4_16 e :=
  gap_iff check_a9c82b6ba4c4_16 e
example : tests check_a9c82b6ba4c4_16 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第二十八条（节选）　交通信号、交通安全设施和交通安全监控设施的主管部门，应当根据道路通行需要和公安机关交通管理部门的意见，规范设置，
根据实际情况办理
-/
def check_3448b42a8954_28 : Rule := ⟨"交通信号、交通安全设施和交通安全监控设施的主管部门，", .circumstance, "根据道路通行需要和公安机关交通管理部门的意见", "规范设置"⟩
theorem rule_3448b42a8954_28 (e : Evidence) :
    review check_3448b42a8954_28 e = .missing ↔ gap check_3448b42a8954_28 e :=
  gap_iff check_3448b42a8954_28 e
example : tests check_3448b42a8954_28 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第四条（节选）　公安、应急管理、发展改革、住房城乡建设、市场监督管理、文化和旅游等有关行政主管部门，应当按照各自的职责，做好道路运输管理相关工作。
依明示要求办理
-/
def check_6110da471c08_4 : Rule := ⟨"公安、应急管理、发展改革、住房城乡建设、市场监督管理、文化和旅游等有关行政主管部门，", .instruction, "按照各自的职责", "做好道路运输管理相关工作"⟩
theorem rule_6110da471c08_4 (e : Evidence) :
    review check_6110da471c08_4 e = .missing ↔ gap check_6110da471c08_4 e :=
  gap_iff check_6110da471c08_4 e
example : tests check_6110da471c08_4 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第三十五条（节选）　铁路监管部门、铁路运输企业应当按照国家有关规定，制定铁路突发事件应急预案，
依明示要求办理
-/
def check_89d26a5e34bd_35 : Rule := ⟨"铁路监管部门、铁路运输企业", .instruction, "按照国家有关规定", "制定铁路突发事件应急预案"⟩
theorem rule_89d26a5e34bd_35 (e : Evidence) :
    review check_89d26a5e34bd_35 e = .missing ↔ gap check_89d26a5e34bd_35 e :=
  gap_iff check_89d26a5e34bd_35 e
example : tests check_89d26a5e34bd_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第三十九条（节选）　省人民政府应当根据抗震救灾的需要，加强区域性应急救援物资储备库的建设。
根据实际情况办理
-/
def check_d4cbab675a47_39 : Rule := ⟨"省人民政府", .circumstance, "根据抗震救灾的需要", "加强区域性应急救援物资储备库的建设"⟩
theorem rule_d4cbab675a47_39 (e : Evidence) :
    review check_d4cbab675a47_39 e = .missing ↔ gap check_d4cbab675a47_39 e :=
  gap_iff check_d4cbab675a47_39 e
example : tests check_d4cbab675a47_39 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
