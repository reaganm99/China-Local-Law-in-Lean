import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第十四条（节选）　申请列入年度立法计划的立法项目，提出项目的单位应当提交立项申请报告和地方性法规建议稿，并明确拟提请市人民代表大会常务委员会审议的时间。
并列行为核对
-/
def check_72594047bd5b_14 : Rule := ⟨"申请列入年度立法计划的立法项目，提出项目的单位", "提交立项申请报告和地方性法规建议稿", .none, "明确拟提请市人民代表大会常务委员会审议的时间"⟩
theorem rule_72594047bd5b_14 (e : Evidence) :
    review check_72594047bd5b_14 e = .met ↔ fulfilled check_72594047bd5b_14 e :=
  met_iff check_72594047bd5b_14 e
example : tests check_72594047bd5b_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第二十条（节选）　起草地方性法规草案应当加强调查研究，广泛听取有关机关、组织、市人民代表大会代表等各方面意见，并按照有关规定，
并列行为核对
-/
def check_72594047bd5b_20 : Rule := ⟨"起草地方性法规草案", "加强调查研究，广泛听取有关机关、组织、市人民代表大会代表等各方面意见", .none, "按照有关规定"⟩
theorem rule_72594047bd5b_20 (e : Evidence) :
    review check_72594047bd5b_20 e = .met ↔ fulfilled check_72594047bd5b_20 e :=
  met_iff check_72594047bd5b_20 e
example : tests check_72594047bd5b_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第二十九条（节选）　列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，
并列行为核对
-/
def check_72594047bd5b_29 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，在交付表决前提案人要求撤回的，", "说明理由，经主席团同意", .none, "向大会报告"⟩
theorem rule_72594047bd5b_29 (e : Evidence) :
    review check_72594047bd5b_29 e = .met ↔ fulfilled check_72594047bd5b_29 e :=
  met_iff check_72594047bd5b_29 e
example : tests check_72594047bd5b_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《绵阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d25801835a0e4e2b3c80
原文节选
第三十一条（节选）　从事动物诊疗活动的机构应当依法办理注册登记，并取得动物诊疗许可证。
并列行为核对
-/
def check_f16a70cecd1a_31 : Rule := ⟨"从事动物诊疗活动的机构", "依法办理注册登记", .none, "取得动物诊疗许可证"⟩
theorem rule_f16a70cecd1a_31 (e : Evidence) :
    review check_f16a70cecd1a_31 e = .met ↔ fulfilled check_f16a70cecd1a_31 e :=
  met_iff check_f16a70cecd1a_31 e
example : tests check_f16a70cecd1a_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《绵阳市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0426823a1534b
原文节选
第四十四条（节选）　市、县（市、区）人民政府及其有关部门、可能发生水污染事故的企业事业单位应当制定和完善水污染事故的应急预案，按照规定配备水污染应急设施，做好应急准备，并定期进行演练。
并列时效核对
-/
def check_958467b713fd_44 : Rule := ⟨"市、县（市、区）人民政府及其有关部门、可能发生水污染事故的企业事业单位", "制定和完善水污染事故的应急预案，按照规定配备水污染应急设施，做好应急准备", .timing "定期", "进行演练"⟩
theorem rule_958467b713fd_44 (e : Evidence) :
    review check_958467b713fd_44 e = .met ↔ fulfilled check_958467b713fd_44 e :=
  met_iff check_958467b713fd_44 e
example : tests check_958467b713fd_44 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《绵阳市社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db938146c7df1
原文节选
第二十六条（节选）　县（市、区）、乡镇人民政府和街道办事处应当加强对社区资产、资金使用情况的指导和监督，并建立相应的制度。
并列行为核对
-/
def check_e431ec3760cc_26 : Rule := ⟨"县（市、区）、乡镇人民政府和街道办事处", "加强对社区资产、资金使用情况的指导和监督", .none, "建立相应的制度"⟩
theorem rule_e431ec3760cc_26 (e : Evidence) :
    review check_e431ec3760cc_26 e = .met ↔ fulfilled check_e431ec3760cc_26 e :=
  met_iff check_e431ec3760cc_26 e
example : tests check_e431ec3760cc_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
