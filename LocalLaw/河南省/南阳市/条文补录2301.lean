import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第十四条（节选）　市、县（市）教育主管部门应当会同自然资源和规划、住房和城乡建设等部门，每三年组织一次对中小学校、幼儿园布局规划实施情况的评估，并提出评估报告。
并列行为核对
-/
def check_190ef75e96d2_14 : Rule := ⟨"市、县（市）教育主管部门", "会同自然资源和规划、住房和城乡建设等部门，每三年组织一次对中小学校、幼儿园布局规划实施情况的评估", .none, "提出评估报告"⟩
theorem rule_190ef75e96d2_14 (e : Evidence) :
    review check_190ef75e96d2_14 e = .met ↔ fulfilled check_190ef75e96d2_14 e :=
  met_iff check_190ef75e96d2_14 e
example : tests check_190ef75e96d2_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670e094c004fa
原文节选
第十五条（节选）　自然资源和规划主管部门在编制控制性详细规划、审批修建性详细规划时，涉及中小学校、幼儿园规划建设的，应当征求教育主管部门意见，并按照中小学校、幼儿园布局规划预留中小学校、幼儿园建设用地。
并列行为核对
-/
def check_190ef75e96d2_15 : Rule := ⟨"自然资源和规划主管部门在编制控制性详细规划、审批修建性详细规划时，涉及中小学校、幼儿园规划建设的，", "征求教育主管部门意见", .none, "按照中小学校、幼儿园布局规划预留中小学校、幼儿园建设用地"⟩
theorem rule_190ef75e96d2_15 (e : Evidence) :
    review check_190ef75e96d2_15 e = .met ↔ fulfilled check_190ef75e96d2_15 e :=
  met_iff check_190ef75e96d2_15 e
example : tests check_190ef75e96d2_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e991f3d6638
原文节选
第三十三条（节选）　市、县（市、区）人民政府应当对城市管理综合执法工作实施监督，定期组织社会评议，并向社会公开评议结果。
并列公开核对
-/
def check_510eb21a9bfa_33 : Rule := ⟨"市、县（市、区）人民政府", "对城市管理综合执法工作实施监督，定期组织社会评议", .audience "向社会", "公开评议结果"⟩
theorem rule_510eb21a9bfa_33 (e : Evidence) :
    review check_510eb21a9bfa_33 e = .met ↔ fulfilled check_510eb21a9bfa_33 e :=
  met_iff check_510eb21a9bfa_33 e
example : tests check_510eb21a9bfa_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《南阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0808fb2f311a0
原文节选
第二十七条（节选）　经批准砍伐城市树木的，申请人应当对树木所有人进行补偿，并按照伐一补三的原则补植树木，
并列行为核对
-/
def check_2aa627e0ad32_27 : Rule := ⟨"经批准砍伐城市树木的，申请人", "对树木所有人进行补偿", .none, "按照伐一补三的原则补植树木"⟩
theorem rule_2aa627e0ad32_27 (e : Evidence) :
    review check_2aa627e0ad32_27 e = .met ↔ fulfilled check_2aa627e0ad32_27 e :=
  met_iff check_2aa627e0ad32_27 e
example : tests check_2aa627e0ad32_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0808ede5a1e52
原文节选
第九条（节选）　市、县（市、区）人民政府应当根据上一级人民政府下达的主要大气污染物排放总量控制指标和削减指标，结合本行政区域的实际情况，制定减少主要大气污染物排放的年度计划和控制措施，并将主要大气污染物排放总量控制指标和削减指标分解落实到排污单位。
并列行为核对
-/
def check_3c1549533e0f_9 : Rule := ⟨"市、县（市、区）人民政府", "根据上一级人民政府下达的主要大气污染物排放总量控制指标和削减指标，结合本行政区域的实际情况，制定减少主要大气污染物排放的年度计划和控制措施", .none, "将主要大气污染物排放总量控制指标和削减指标分解落实到排污单位"⟩
theorem rule_3c1549533e0f_9 (e : Evidence) :
    review check_3c1549533e0f_9 e = .met ↔ fulfilled check_3c1549533e0f_9 e :=
  met_iff check_3c1549533e0f_9 e
example : tests check_3c1549533e0f_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《南阳市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08090255f1e53
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当根据上一级人民政府下达的主要大气污染物排放总量控制指标和削减指标，结合本行政区域的实际情况，制定减少主要大气污染物排放的年度计划和控制措施，并将主要大气污染物排放总量控制指标和削减指标分解落实到排污单位。
并列行为核对
-/
def check_1626f539fee1_21 : Rule := ⟨"市、县（市、区）人民政府", "根据上一级人民政府下达的主要大气污染物排放总量控制指标和削减指标，结合本行政区域的实际情况，制定减少主要大气污染物排放的年度计划和控制措施", .none, "将主要大气污染物排放总量控制指标和削减指标分解落实到排污单位"⟩
theorem rule_1626f539fee1_21 (e : Evidence) :
    review check_1626f539fee1_21 e = .met ↔ fulfilled check_1626f539fee1_21 e :=
  met_iff check_1626f539fee1_21 e
example : tests check_1626f539fee1_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
