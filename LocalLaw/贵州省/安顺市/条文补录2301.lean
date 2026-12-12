import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《安顺市亚鲁王非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060e3548040bc
原文节选
第八条（节选）　亚鲁王非物质文化遗产代表性项目的代表性传承人，应当经县级以上人民政府非物质文化遗产主管部门认定后向社会公布，并颁发代表性传承人证书。
并列行为核对
-/
def check_4ffdf117a502_8 : Rule := ⟨"亚鲁王非物质文化遗产代表性项目的代表性传承人，", "经县级以上人民政府非物质文化遗产主管部门认定后向社会公布", .none, "颁发代表性传承人证书"⟩
theorem rule_4ffdf117a502_8 (e : Evidence) :
    review check_4ffdf117a502_8 e = .met ↔ fulfilled check_4ffdf117a502_8 e :=
  met_iff check_4ffdf117a502_8 e
example : tests check_4ffdf117a502_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安顺市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
原文节选
第三十七条（节选）　交通运输主管部门应当加强农村公路资金监管，对项目实施全过程预算绩效管理，并向社会公开。
并列公开核对
-/
def check_561d2a8daa56_37 : Rule := ⟨"交通运输主管部门", "加强农村公路资金监管，对项目实施全过程预算绩效管理", .audience "向社会", "公开"⟩
theorem rule_561d2a8daa56_37 (e : Evidence) :
    review check_561d2a8daa56_37 e = .met ↔ fulfilled check_561d2a8daa56_37 e :=
  met_iff check_561d2a8daa56_37 e
example : tests check_561d2a8daa56_37 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的法规案在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_f014f29b09b3_26 : Rule := ⟨"列入市人民代表大会会议议程的法规案在交付表决前，提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_f014f29b09b3_26 (e : Evidence) :
    review check_f014f29b09b3_26 e = .met ↔ fulfilled check_f014f29b09b3_26 e :=
  met_iff check_f014f29b09b3_26 e
example : tests check_f014f29b09b3_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安顺市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4d38bf26036
原文节选
第二十九条（节选）　主任会议、市人民政府、有关专门委员会提出的法规案，应当分别先经主任会议、市人民政府常务会议、有关专门委员会会议讨论通过，并提交提请审议的议案。
并列行为核对
-/
def check_f014f29b09b3_29 : Rule := ⟨"主任会议、市人民政府、有关专门委员会提出的法规案，", "分别先经主任会议、市人民政府常务会议、有关专门委员会会议讨论通过", .none, "提交提请审议的议案"⟩
theorem rule_f014f29b09b3_29 (e : Evidence) :
    review check_f014f29b09b3_29 e = .met ↔ fulfilled check_f014f29b09b3_29 e :=
  met_iff check_f014f29b09b3_29 e
example : tests check_f014f29b09b3_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第十四条（节选）　项目建设应当按照国家节水标准规范进行，并接受水行政主管部门、住房城乡建设主管部门对节约用水设备、设施建设的监督管理。
并列行为核对
-/
def check_6a007f76af87_14 : Rule := ⟨"项目建设", "按照国家节水标准规范进行", .none, "接受水行政主管部门、住房城乡建设主管部门对节约用水设备、设施建设的监督管理"⟩
theorem rule_6a007f76af87_14 (e : Evidence) :
    review check_6a007f76af87_14 e = .met ↔ fulfilled check_6a007f76af87_14 e :=
  met_iff check_6a007f76af87_14 e
example : tests check_6a007f76af87_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
