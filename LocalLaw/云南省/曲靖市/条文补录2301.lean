import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《曲靖市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad35154e1505
原文节选
第三十条（节选）　城市综合管理部门和相关行政主管部门对接收的违法线索应当予以登记，及时调查处理，并将处理结果及时予以反馈。
并列行为核对
-/
def check_41f9608dc501_30 : Rule := ⟨"城市综合管理部门和相关行政主管部门对接收的违法线索", "予以登记，及时调查处理", .none, "将处理结果及时予以反馈"⟩
theorem rule_41f9608dc501_30 (e : Evidence) :
    review check_41f9608dc501_30 e = .met ↔ fulfilled check_41f9608dc501_30 e :=
  met_iff check_41f9608dc501_30 e
example : tests check_41f9608dc501_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第三十条（节选）　依法承担行政裁决职责的行政机关，应当明确具体负责办理行政裁决案件的机构，将行政裁决事项纳入权力清单，编制标准化工作流程和办事指南并向社会公布。
并列公开核对
-/
def check_4a84919ae7a7_30 : Rule := ⟨"依法承担行政裁决职责的行政机关，", "明确具体负责办理行政裁决案件的机构，将行政裁决事项纳入权力清单，编制标准化工作流程和办事指南", .audience "向社会", "公布"⟩
theorem rule_4a84919ae7a7_30 (e : Evidence) :
    review check_4a84919ae7a7_30 e = .met ↔ fulfilled check_4a84919ae7a7_30 e :=
  met_iff check_4a84919ae7a7_30 e
example : tests check_4a84919ae7a7_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第十二条（节选）　市红色资源保护利用联席会议应当对辖区内的红色资源按照认定办法和分级标准进行评审，拟定列入红色资源名录的建议名单并向社会公示，
并列公开核对
-/
def check_aa0101900a5b_12 : Rule := ⟨"市红色资源保护利用联席会议", "对辖区内的红色资源按照认定办法和分级标准进行评审，拟定列入红色资源名录的建议名单", .audience "向社会", "公示"⟩
theorem rule_aa0101900a5b_12 (e : Evidence) :
    review check_aa0101900a5b_12 e = .met ↔ fulfilled check_aa0101900a5b_12 e :=
  met_iff check_aa0101900a5b_12 e
example : tests check_aa0101900a5b_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第十八条（节选）　因特殊情况不能避开的，应当事先确定保护措施并实施原址保护；
并列行为核对
-/
def check_aa0101900a5b_18 : Rule := ⟨"因特殊情况不能避开的，", "事先确定保护措施", .none, "实施原址保护"⟩
theorem rule_aa0101900a5b_18 (e : Evidence) :
    review check_aa0101900a5b_18 e = .met ↔ fulfilled check_aa0101900a5b_18 e :=
  met_iff check_aa0101900a5b_18 e
example : tests check_aa0101900a5b_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《曲靖市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12df3eefc522f
原文节选
第十九条（节选）　红色资源的修复、修缮应当遵循不改变原状和最小干预原则，依法取得批准，并遵守相关技术规范。
并列行为核对
-/
def check_aa0101900a5b_19 : Rule := ⟨"红色资源的修复、修缮", "遵循不改变原状和最小干预原则，依法取得批准", .none, "遵守相关技术规范"⟩
theorem rule_aa0101900a5b_19 (e : Evidence) :
    review check_aa0101900a5b_19 e = .met ↔ fulfilled check_aa0101900a5b_19 e :=
  met_iff check_aa0101900a5b_19 e
example : tests check_aa0101900a5b_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
