import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第二十七条（节选）　法规案在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_637dda4ef60e_27 : Rule := ⟨"法规案在交付表决前，提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_637dda4ef60e_27 (e : Evidence) :
    review check_637dda4ef60e_27 e = .met ↔ fulfilled check_637dda4ef60e_27 e :=
  met_iff check_637dda4ef60e_27 e
example : tests check_637dda4ef60e_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第三十一条（节选）　主任会议、市人民政府、市人民代表大会专门委员会提出的法规案，应当分别先经主任会议、市人民政府常务会议、市人民代表大会有关专门委员会会议讨论通过，并提交提请审议的议案。
并列行为核对
-/
def check_637dda4ef60e_31 : Rule := ⟨"主任会议、市人民政府、市人民代表大会专门委员会提出的法规案，", "分别先经主任会议、市人民政府常务会议、市人民代表大会有关专门委员会会议讨论通过", .none, "提交提请审议的议案"⟩
theorem rule_637dda4ef60e_31 (e : Evidence) :
    review check_637dda4ef60e_31 e = .met ↔ fulfilled check_637dda4ef60e_31 e :=
  met_iff check_637dda4ef60e_31 e
example : tests check_637dda4ef60e_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第四十六条（节选）　法规案在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，
并列行为核对
-/
def check_637dda4ef60e_46 : Rule := ⟨"法规案在交付表决前，提案人要求撤回的，", "说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_637dda4ef60e_46 (e : Evidence) :
    review check_637dda4ef60e_46 e = .met ↔ fulfilled check_637dda4ef60e_46 e :=
  met_iff check_637dda4ef60e_46 e
example : tests check_637dda4ef60e_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第五十二条（节选）　提出法规案，应当同时提出法规草案文本和说明，并提供必要的资料。
并列行为核对
-/
def check_637dda4ef60e_52 : Rule := ⟨"提出法规案，", "同时提出法规草案文本和说明", .none, "提供必要的资料"⟩
theorem rule_637dda4ef60e_52 (e : Evidence) :
    review check_637dda4ef60e_52 e = .met ↔ fulfilled check_637dda4ef60e_52 e :=
  met_iff check_637dda4ef60e_52 e
example : tests check_637dda4ef60e_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文节选
第十三条（节选）　建设单位应当按照国家有关档案管理规定，及时整理和归档建设项目各环节的文件资料，并在项目竣工后移交至城建档案管理机构。
并列行为核对
-/
def check_04dc8b47d38f_13 : Rule := ⟨"建设单位", "按照国家有关档案管理规定，及时整理和归档建设项目各环节的文件资料", .none, "在项目竣工后移交至城建档案管理机构"⟩
theorem rule_04dc8b47d38f_13 (e : Evidence) :
    review check_04dc8b47d38f_13 e = .met ↔ fulfilled check_04dc8b47d38f_13 e :=
  met_iff check_04dc8b47d38f_13 e
example : tests check_04dc8b47d38f_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文节选
第十八条（节选）　利用城市公园和广场设施进行公益宣传的，应当征得城市公园和广场主管部门同意，并定期维护，
并列时效核对
-/
def check_04dc8b47d38f_18 : Rule := ⟨"利用城市公园和广场设施进行公益宣传的，", "征得城市公园和广场主管部门同意", .timing "定期", "维护"⟩
theorem rule_04dc8b47d38f_18 (e : Evidence) :
    review check_04dc8b47d38f_18 e = .met ↔ fulfilled check_04dc8b47d38f_18 e :=
  met_iff check_04dc8b47d38f_18 e
example : tests check_04dc8b47d38f_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文节选
第二十一条（节选）　新建、改建、扩建建设项目，建设单位应当编制附属城市园林绿化工程设计方案并依法报批。
并列依据核对
-/
def check_5ffff0f50957_21 : Rule := ⟨"新建、改建、扩建建设项目，建设单位", "编制附属城市园林绿化工程设计方案", .legalBasis "依法", "报批"⟩
theorem rule_5ffff0f50957_21 (e : Evidence) :
    review check_5ffff0f50957_21 e = .met ↔ fulfilled check_5ffff0f50957_21 e :=
  met_iff check_5ffff0f50957_21 e
example : tests check_5ffff0f50957_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文节选
第二十四条（节选）　教育、民政、住房和城乡建设、自然资源和规划、生态环境、卫生健康、市场监管、人力资源和社会保障、农业农村等行政主管部门，应当按照各自职责依法开展行政调解、行政裁决等社会纠纷化解工作，推动建立相关领域的调解组织，并保障其正常运行。
并列行为核对
-/
def check_8818c79ee13a_24 : Rule := ⟨"教育、民政、住房和城乡建设、自然资源和规划、生态环境、卫生健康、市场监管、人力资源和社会保障、农业农村等行政主管部门，", "按照各自职责依法开展行政调解、行政裁决等社会纠纷化解工作，推动建立相关领域的调解组织", .none, "保障其正常运行"⟩
theorem rule_8818c79ee13a_24 (e : Evidence) :
    review check_8818c79ee13a_24 e = .met ↔ fulfilled check_8818c79ee13a_24 e :=
  met_iff check_8818c79ee13a_24 e
example : tests check_8818c79ee13a_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文节选
第十二条（节选）　经营产生的收入应当单独列账管理，并向业主公示。
并列行为核对
-/
def check_b1a783e046e3_12 : Rule := ⟨"经营产生的收入", "单独列账管理", .none, "向业主公示"⟩
theorem rule_b1a783e046e3_12 (e : Evidence) :
    review check_b1a783e046e3_12 e = .met ↔ fulfilled check_b1a783e046e3_12 e :=
  met_iff check_b1a783e046e3_12 e
example : tests check_b1a783e046e3_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第二十七条（节选）　因风景名胜资源保护和利用需要，少量移植、采伐林木的，应当经管委会批准，并报市人民政府林业行政主管部门备案。
并列行为核对
-/
def check_8682d7e20e7c_27 : Rule := ⟨"因风景名胜资源保护和利用需要，少量移植、采伐林木的，", "经管委会批准", .none, "报市人民政府林业行政主管部门备案"⟩
theorem rule_8682d7e20e7c_27 (e : Evidence) :
    review check_8682d7e20e7c_27 e = .met ↔ fulfilled check_8682d7e20e7c_27 e :=
  met_iff check_8682d7e20e7c_27 e
example : tests check_8682d7e20e7c_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文节选
第二十八条（节选）　风景名胜区内已存在的矿山应当限期关闭，并依法予以补偿。
并列依据核对
-/
def check_8682d7e20e7c_28 : Rule := ⟨"风景名胜区内已存在的矿山", "限期关闭", .legalBasis "依法", "予以补偿"⟩
theorem rule_8682d7e20e7c_28 (e : Evidence) :
    review check_8682d7e20e7c_28 e = .met ↔ fulfilled check_8682d7e20e7c_28 e :=
  met_iff check_8682d7e20e7c_28 e
example : tests check_8682d7e20e7c_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文节选
第十五条（节选）　有关单位和个人应当支持配合监督检查并提供工作方便，
并列行为核对
-/
def check_b7b60aeb3e06_15 : Rule := ⟨"有关单位和个人", "支持配合监督检查", .none, "提供工作方便"⟩
theorem rule_b7b60aeb3e06_15 (e : Evidence) :
    review check_b7b60aeb3e06_15 e = .met ↔ fulfilled check_b7b60aeb3e06_15 e :=
  met_iff check_b7b60aeb3e06_15 e
example : tests check_b7b60aeb3e06_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文节选
第三十六条（节选）　饮用水水源保护区内已存在的矿山应当限期关闭，并依法予以补偿。
并列依据核对
-/
def check_c65d18a93cf7_36 : Rule := ⟨"饮用水水源保护区内已存在的矿山", "限期关闭", .legalBasis "依法", "予以补偿"⟩
theorem rule_c65d18a93cf7_36 (e : Evidence) :
    review check_c65d18a93cf7_36 e = .met ↔ fulfilled check_c65d18a93cf7_36 e :=
  met_iff check_c65d18a93cf7_36 e
example : tests check_c65d18a93cf7_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
