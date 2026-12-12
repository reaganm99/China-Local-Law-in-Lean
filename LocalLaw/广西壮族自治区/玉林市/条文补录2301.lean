import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第十五条（节选）　市、县（市）人民政府应当根据自治区人民政府核定的重点水污染物排放总量控制指标，组织制定并实施北流河流域重点水污染物排放总量控制实施方案，
并列行为核对
-/
def check_2494185dbe1c_15 : Rule := ⟨"市、县（市）人民政府", "根据自治区人民政府核定的重点水污染物排放总量控制指标，组织制定", .none, "实施北流河流域重点水污染物排放总量控制实施方案"⟩
theorem rule_2494185dbe1c_15 (e : Evidence) :
    review check_2494185dbe1c_15 e = .met ↔ fulfilled check_2494185dbe1c_15 e :=
  met_iff check_2494185dbe1c_15 e
example : tests check_2494185dbe1c_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第二十四条（节选）　从事旅游经营活动的船舶，应当采用节能、节水、节材和有利于保护生态环境的技术、设备和设施，并且实行总量控制。
并列行为核对
-/
def check_2494185dbe1c_24 : Rule := ⟨"从事旅游经营活动的船舶，", "采用节能、节水、节材和有利于保护生态环境的技术、设备和设施", .none, "实行总量控制"⟩
theorem rule_2494185dbe1c_24 (e : Evidence) :
    review check_2494185dbe1c_24 e = .met ↔ fulfilled check_2494185dbe1c_24 e :=
  met_iff check_2494185dbe1c_24 e
example : tests check_2494185dbe1c_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当建设完善旅游景区的通信、供水、供电和医疗卫生等基础设施，配建卫生间、停车场、充电桩、母婴设施、无障碍设施等公共服务设施，并保障其正常运行。
并列行为核对
-/
def check_7fd1e2458ee1_29 : Rule := ⟨"市、县（市、区）人民政府", "建设完善旅游景区的通信、供水、供电和医疗卫生等基础设施，配建卫生间、停车场、充电桩、母婴设施、无障碍设施等公共服务设施", .none, "保障其正常运行"⟩
theorem rule_7fd1e2458ee1_29 (e : Evidence) :
    review check_7fd1e2458ee1_29 e = .met ↔ fulfilled check_7fd1e2458ee1_29 e :=
  met_iff check_7fd1e2458ee1_29 e
example : tests check_7fd1e2458ee1_29 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第二十二条（节选）　年度绩效考评结果应当分类分等次确定，分为一等、二等、三等、不合格四个等次，并在同等次中排列位次。
并列行为核对
-/
def check_9e157b928472_22 : Rule := ⟨"年度绩效考评结果", "分类分等次确定，分为一等、二等、三等、不合格四个等次", .none, "在同等次中排列位次"⟩
theorem rule_9e157b928472_22 (e : Evidence) :
    review check_9e157b928472_22 e = .met ↔ fulfilled check_9e157b928472_22 e :=
  met_iff check_9e157b928472_22 e
example : tests check_9e157b928472_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
