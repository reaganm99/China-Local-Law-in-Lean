import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《北海市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172cc3a5d180c24
原文节选
第十九条（节选）　采矿权人应当对矿山地质环境进行监测，并定期向矿山所在地的县（区）人民政府矿产资源行政主管部门报告矿山地质环境情况，
并列时效核对
-/
def check_acc68d3d4573_19 : Rule := ⟨"采矿权人", "对矿山地质环境进行监测", .timing "定期", "向矿山所在地的县（区）人民政府矿产资源行政主管部门报告矿山地质环境情况"⟩
theorem rule_acc68d3d4573_19 (e : Evidence) :
    review check_acc68d3d4573_19 e = .met ↔ fulfilled check_acc68d3d4573_19 e :=
  met_iff check_acc68d3d4573_19 e
example : tests check_acc68d3d4573_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第十二条（节选）　常务委员会法制工作机构负责编制立法规划和年度立法计划，应当会同市人民代表大会专门委员会、市人民代表大会常务委员会有关工作机构、市人民政府司法行政部门等进行研究，并按照常务委员会的要求，
并列行为核对
-/
def check_321b9ca12ad7_12 : Rule := ⟨"常务委员会法制工作机构负责编制立法规划和年度立法计划，", "会同市人民代表大会专门委员会、市人民代表大会常务委员会有关工作机构、市人民政府司法行政部门等进行研究", .none, "按照常务委员会的要求"⟩
theorem rule_321b9ca12ad7_12 (e : Evidence) :
    review check_321b9ca12ad7_12 e = .met ↔ fulfilled check_321b9ca12ad7_12 e :=
  met_iff check_321b9ca12ad7_12 e
example : tests check_321b9ca12ad7_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北海市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2516bcde73ce
原文节选
第五十条（节选）　列入常务委员会会议议程的法规案在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，
并列行为核对
-/
def check_321b9ca12ad7_50 : Rule := ⟨"列入常务委员会会议议程的法规案在交付表决前，提案人要求撤回的，", "说明理由，经主任会议同意", .none, "向常务委员会报告"⟩
theorem rule_321b9ca12ad7_50 (e : Evidence) :
    review check_321b9ca12ad7_50 e = .met ↔ fulfilled check_321b9ca12ad7_50 e :=
  met_iff check_321b9ca12ad7_50 e
example : tests check_321b9ca12ad7_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《北海市重点历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb081801680c30adf3004c
原文节选
第十条（节选）　市、县（区）人民政府应当设立举报方式并向社会公布。
并列公开核对
-/
def check_8ac48433caf4_10 : Rule := ⟨"市、县（区）人民政府", "设立举报方式", .audience "向社会", "公布"⟩
theorem rule_8ac48433caf4_10 (e : Evidence) :
    review check_8ac48433caf4_10 e = .met ↔ fulfilled check_8ac48433caf4_10 e :=
  met_iff check_8ac48433caf4_10 e
example : tests check_8ac48433caf4_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
