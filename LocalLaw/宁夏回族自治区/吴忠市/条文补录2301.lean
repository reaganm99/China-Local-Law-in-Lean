import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《吴忠市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3bf8e746c33
原文节选
第二十六条（节选）　常务委员会法制工作机构应当充分研究各方提出的意见，并将采纳情况予以反馈，
并列行为核对
-/
def check_de56739a2c3a_26 : Rule := ⟨"常务委员会法制工作机构", "充分研究各方提出的意见", .none, "将采纳情况予以反馈"⟩
theorem rule_de56739a2c3a_26 (e : Evidence) :
    review check_de56739a2c3a_26 e = .met ↔ fulfilled check_de56739a2c3a_26 e :=
  met_iff check_de56739a2c3a_26 e
example : tests check_de56739a2c3a_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第三十四条（节选）　工程施工现场应当设置硬质围挡，并采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等防尘降尘措施。
并列行为核对
-/
def check_0ed34c737008_34 : Rule := ⟨"工程施工现场", "设置硬质围挡", .none, "采取覆盖、分段作业、择时施工、洒水抑尘、冲洗地面和车辆等防尘降尘措施"⟩
theorem rule_0ed34c737008_34 (e : Evidence) :
    review check_0ed34c737008_34 e = .met ↔ fulfilled check_0ed34c737008_34 e :=
  met_iff check_0ed34c737008_34 e
example : tests check_0ed34c737008_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第二十二条（节选）　市、县级人民政府应当将文明行为促进工作经费列入财政预算并予以保障。
并列行为核对
-/
def check_04fb399c6b68_22 : Rule := ⟨"市、县级人民政府", "将文明行为促进工作经费列入财政预算", .none, "予以保障"⟩
theorem rule_04fb399c6b68_22 (e : Evidence) :
    review check_04fb399c6b68_22 e = .met ↔ fulfilled check_04fb399c6b68_22 e :=
  met_iff check_04fb399c6b68_22 e
example : tests check_04fb399c6b68_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第二十五条（节选）　评估村庄规划应当征求村民意见，并向乡镇人民代表大会和县级人民政府报告评估结果。
并列行为核对
-/
def check_d03d68c0bed9_25 : Rule := ⟨"评估村庄规划", "征求村民意见", .none, "向乡镇人民代表大会和县级人民政府报告评估结果"⟩
theorem rule_d03d68c0bed9_25 (e : Evidence) :
    review check_d03d68c0bed9_25 e = .met ↔ fulfilled check_d03d68c0bed9_25 e :=
  met_iff check_d03d68c0bed9_25 e
example : tests check_d03d68c0bed9_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
