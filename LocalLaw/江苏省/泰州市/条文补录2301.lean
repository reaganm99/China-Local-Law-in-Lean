import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《泰州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c4b5ea7e42c9
原文节选
第三十八条（节选）　发展和改革部门应当每三年对等级收费标准进行评估，根据评估结果适时调整，并向社会公布。
并列公开核对
-/
def check_c919c7221288_38 : Rule := ⟨"发展和改革部门", "每三年对等级收费标准进行评估，根据评估结果适时调整", .audience "向社会", "公布"⟩
theorem rule_c919c7221288_38 (e : Evidence) :
    review check_c919c7221288_38 e = .met ↔ fulfilled check_c919c7221288_38 e :=
  met_iff check_c919c7221288_38 e
example : tests check_c919c7221288_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第六十五条（节选）　市人民政府主管部门对地方性法规如何具体应用问题的解释，应当在《泰州日报》上刊载，并在作出解释后三十日内报常务委员会备案。
并列行为核对
-/
def check_d069e9d7b926_65 : Rule := ⟨"市人民政府主管部门对地方性法规如何具体应用问题的解释，", "在《泰州日报》上刊载", .none, "在作出解释后三十日内报常务委员会备案"⟩
theorem rule_d069e9d7b926_65 (e : Evidence) :
    review check_d069e9d7b926_65 e = .met ↔ fulfilled check_d069e9d7b926_65 e :=
  met_iff check_d069e9d7b926_65 e
example : tests check_d069e9d7b926_65 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泰州市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019076221d8c0566
原文节选
第七条（节选）　有关主管部门应当公开举报、投诉的受理方式，依法及时处理相关举报、投诉，并将处理结果告知举报人、投诉人。
并列行为核对
-/
def check_d81e3b84bb66_7 : Rule := ⟨"有关主管部门", "公开举报、投诉的受理方式，依法及时处理相关举报、投诉", .none, "将处理结果告知举报人、投诉人"⟩
theorem rule_d81e3b84bb66_7 (e : Evidence) :
    review check_d81e3b84bb66_7 e = .met ↔ fulfilled check_d81e3b84bb66_7 e :=
  met_iff check_d81e3b84bb66_7 e
example : tests check_d81e3b84bb66_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泰州市标准化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703ccd492855b8
原文节选
第十条（节选）　起草市地方标准应当按照便捷有效的原则，广泛征求社会公众和利益相关方的意见，组织对标准相关事项进行调查分析、实验、论证，并做到有关标准之间的协调配套。
并列行为核对
-/
def check_8b345bf64c37_10 : Rule := ⟨"起草市地方标准", "按照便捷有效的原则，广泛征求社会公众和利益相关方的意见，组织对标准相关事项进行调查分析、实验、论证", .none, "做到有关标准之间的协调配套"⟩
theorem rule_8b345bf64c37_10 (e : Evidence) :
    review check_8b345bf64c37_10 e = .met ↔ fulfilled check_8b345bf64c37_10 e :=
  met_iff check_8b345bf64c37_10 e
example : tests check_8b345bf64c37_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《泰州市水环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf52ff0f39
原文节选
第二十四条（节选）　垃圾填埋场和含有贮存液体化学原料、油类的地下工程设施的单位和个人，应当按照规范采取防止渗漏、配套建设地下水监测井等水污染防治措施，防止污染地下水，并定期向其行政主管部门提交地下水水质监测报告。
并列时效核对
-/
def check_91529792f64c_24 : Rule := ⟨"垃圾填埋场和含有贮存液体化学原料、油类的地下工程设施的单位和个人，", "按照规范采取防止渗漏、配套建设地下水监测井等水污染防治措施，防止污染地下水", .timing "定期", "向其行政主管部门提交地下水水质监测报告"⟩
theorem rule_91529792f64c_24 (e : Evidence) :
    review check_91529792f64c_24 e = .met ↔ fulfilled check_91529792f64c_24 e :=
  met_iff check_91529792f64c_24 e
example : tests check_91529792f64c_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第十条（节选）　确需变更的，应当经市、县级市人民政府批准后，报市、县级市人民代表大会常务委员会备案，并向社会公布。
并列公开核对
-/
def check_737f61e9ffd7_10 : Rule := ⟨"确需变更的，", "经市、县级市人民政府批准后，报市、县级市人民代表大会常务委员会备案", .audience "向社会", "公布"⟩
theorem rule_737f61e9ffd7_10 (e : Evidence) :
    review check_737f61e9ffd7_10 e = .met ↔ fulfilled check_737f61e9ffd7_10 e :=
  met_iff check_737f61e9ffd7_10 e
example : tests check_737f61e9ffd7_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第十四条（节选）　对五公顷以上公园绿地、一公顷以上广场绿地、城市主干道等涉及公共利益的绿化工程设计方案，市、县级市（区）园林绿化行政主管部门应当组织专家论证，并听取社会公众意见。
并列行为核对
-/
def check_737f61e9ffd7_14 : Rule := ⟨"对五公顷以上公园绿地、一公顷以上广场绿地、城市主干道等涉及公共利益的绿化工程设计方案，市、县级市（区）园林绿化行政主管部门", "组织专家论证", .none, "听取社会公众意见"⟩
theorem rule_737f61e9ffd7_14 (e : Evidence) :
    review check_737f61e9ffd7_14 e = .met ↔ fulfilled check_737f61e9ffd7_14 e :=
  met_iff check_737f61e9ffd7_14 e
example : tests check_737f61e9ffd7_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
