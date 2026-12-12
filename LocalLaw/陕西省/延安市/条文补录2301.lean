import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第四十一条（节选）　列入常务委员会会议议程的法规案在交付表决前，提案人要求撤回的，应当说明理由，经常务委员会主任会议同意，并向常务委员会报告，
并列行为核对
-/
def check_eda75d09a9c1_41 : Rule := ⟨"列入常务委员会会议议程的法规案在交付表决前，提案人要求撤回的，", "说明理由，经常务委员会主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_eda75d09a9c1_41 (e : Evidence) :
    review check_eda75d09a9c1_41 e = .met ↔ fulfilled check_eda75d09a9c1_41 e :=
  met_iff check_eda75d09a9c1_41 e
example : tests check_eda75d09a9c1_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第三十一条（节选）　临街橱窗、牌匾、单位名称和其他组织的字号，应当按照规定的标准设置装饰灯光，并定期维护，
并列时效核对
-/
def check_acb4bdf41d93_31 : Rule := ⟨"临街橱窗、牌匾、单位名称和其他组织的字号，", "按照规定的标准设置装饰灯光", .timing "定期", "维护"⟩
theorem rule_acb4bdf41d93_31 (e : Evidence) :
    review check_acb4bdf41d93_31 e = .met ↔ fulfilled check_acb4bdf41d93_31 e :=
  met_iff check_acb4bdf41d93_31 e
example : tests check_acb4bdf41d93_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第十一条（节选）　考核结果应当作为对有关部门和下一级人民政府及其负责人考核评价的内容，并向社会公开。
并列公开核对
-/
def check_9baf11b4df71_11 : Rule := ⟨"考核结果", "作为对有关部门和下一级人民政府及其负责人考核评价的内容", .audience "向社会", "公开"⟩
theorem rule_9baf11b4df71_11 (e : Evidence) :
    review check_9baf11b4df71_11 e = .met ↔ fulfilled check_9baf11b4df71_11 e :=
  met_iff check_9baf11b4df71_11 e
example : tests check_9baf11b4df71_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第十九条（节选）　市、县（市、区）人民政府编制、修改保护规划，应当组织专家论证，并征求利害关系人和社会公众的意见。
并列行为核对
-/
def check_424ec1f04578_19 : Rule := ⟨"市、县（市、区）人民政府编制、修改保护规划，", "组织专家论证", .none, "征求利害关系人和社会公众的意见"⟩
theorem rule_424ec1f04578_19 (e : Evidence) :
    review check_424ec1f04578_19 e = .met ↔ fulfilled check_424ec1f04578_19 e :=
  met_iff check_424ec1f04578_19 e
example : tests check_424ec1f04578_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当实行不文明行为重点问题治理清单制度，制定不文明行为重点问题综合治理方案并组织实施，
并列行为核对
-/
def check_ba56def81081_22 : Rule := ⟨"市、县（市、区）人民政府", "实行不文明行为重点问题治理清单制度，制定不文明行为重点问题综合治理方案", .none, "组织实施"⟩
theorem rule_ba56def81081_22 (e : Evidence) :
    review check_ba56def81081_22 e = .met ↔ fulfilled check_ba56def81081_22 e :=
  met_iff check_ba56def81081_22 e
example : tests check_ba56def81081_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《延安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348c7d2f15998
原文节选
第十七条（节选）　不能恢复的，应当择址新建并承担全部建设费用，
并列行为核对
-/
def check_4c81fa3ef5d0_17 : Rule := ⟨"不能恢复的，", "择址新建", .none, "承担全部建设费用"⟩
theorem rule_4c81fa3ef5d0_17 (e : Evidence) :
    review check_4c81fa3ef5d0_17 e = .met ↔ fulfilled check_4c81fa3ef5d0_17 e :=
  met_iff check_4c81fa3ef5d0_17 e
example : tests check_4c81fa3ef5d0_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
