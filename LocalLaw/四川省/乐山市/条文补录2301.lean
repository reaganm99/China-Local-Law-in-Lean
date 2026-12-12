import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第十三条（节选）　不可移动文物使用人、所有人应当在乐山大佛保护管理机构和文物、宗教事务等有关部门的监督指导下，负责凌云寺、乌尤寺、麻浩崖墓和其他文物的日常保养、安全管理和维护修缮，并采取针对性保护措施，
并列行为核对
-/
def check_97f6520b1cbd_13 : Rule := ⟨"不可移动文物使用人、所有人", "在乐山大佛保护管理机构和文物、宗教事务等有关部门的监督指导下，负责凌云寺、乌尤寺、麻浩崖墓和其他文物的日常保养、安全管理和维护修缮", .none, "采取针对性保护措施"⟩
theorem rule_97f6520b1cbd_13 (e : Evidence) :
    review check_97f6520b1cbd_13 e = .met ↔ fulfilled check_97f6520b1cbd_13 e :=
  met_iff check_97f6520b1cbd_13 e
example : tests check_97f6520b1cbd_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第十一条（节选）　绿心范围内的建设活动应当按照绿心保护规划进行，并报经市人民政府城乡规划建设、环境保护等有关行政主管部门依法审批。
并列行为核对
-/
def check_d878293bde03_11 : Rule := ⟨"绿心范围内的建设活动", "按照绿心保护规划进行", .none, "报经市人民政府城乡规划建设、环境保护等有关行政主管部门依法审批"⟩
theorem rule_d878293bde03_11 (e : Evidence) :
    review check_d878293bde03_11 e = .met ↔ fulfilled check_d878293bde03_11 e :=
  met_iff check_d878293bde03_11 e
example : tests check_d878293bde03_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第二十四条（节选）　近期建设规划到期后，市人民政府应当向市人民代表大会常务委员会报告实施情况，对重大项目清单中未实施完成的建设项目予以重点说明，并向社会公布。
并列公开核对
-/
def check_df4e2491fc71_24 : Rule := ⟨"近期建设规划到期后，市人民政府", "向市人民代表大会常务委员会报告实施情况，对重大项目清单中未实施完成的建设项目予以重点说明", .audience "向社会", "公布"⟩
theorem rule_df4e2491fc71_24 (e : Evidence) :
    review check_df4e2491fc71_24 e = .met ↔ fulfilled check_df4e2491fc71_24 e :=
  met_iff check_df4e2491fc71_24 e
example : tests check_df4e2491fc71_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第十一条（节选）　市人民代表大会常务委员会制定年度立法计划应当加强与省人民代表大会常务委员会法制工作机构的沟通，并在每年年底前将下一年度立法计划书面报送省人民代表大会常务委员会。
并列行为核对
-/
def check_30daabc5cd8f_11 : Rule := ⟨"市人民代表大会常务委员会制定年度立法计划", "加强与省人民代表大会常务委员会法制工作机构的沟通", .none, "在每年年底前将下一年度立法计划书面报送省人民代表大会常务委员会"⟩
theorem rule_30daabc5cd8f_11 (e : Evidence) :
    review check_30daabc5cd8f_11 e = .met ↔ fulfilled check_30daabc5cd8f_11 e :=
  met_iff check_30daabc5cd8f_11 e
example : tests check_30daabc5cd8f_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第十八条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供作为立法依据的法律法规文本和论证、听证情况等必要的参阅资料。
并列行为核对
-/
def check_30daabc5cd8f_18 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供作为立法依据的法律法规文本和论证、听证情况等必要的参阅资料"⟩
theorem rule_30daabc5cd8f_18 (e : Evidence) :
    review check_30daabc5cd8f_18 e = .met ↔ fulfilled check_30daabc5cd8f_18 e :=
  met_iff check_30daabc5cd8f_18 e
example : tests check_30daabc5cd8f_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_30daabc5cd8f_26 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_30daabc5cd8f_26 (e : Evidence) :
    review check_30daabc5cd8f_26 e = .met ↔ fulfilled check_30daabc5cd8f_26 e :=
  met_iff check_30daabc5cd8f_26 e
example : tests check_30daabc5cd8f_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第四十六条（节选）　列入常务委员会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，
并列行为核对
-/
def check_30daabc5cd8f_46 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_30daabc5cd8f_46 (e : Evidence) :
    review check_30daabc5cd8f_46 e = .met ↔ fulfilled check_30daabc5cd8f_46 e :=
  met_iff check_30daabc5cd8f_46 e
example : tests check_30daabc5cd8f_46 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
