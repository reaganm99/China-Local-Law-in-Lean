import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第八条（节选）　中小学校、幼儿园布局专项规划应当经本级人民政府批准，并向社会公布后实施。
并列公开核对
-/
def check_07ae270b0e0c_8 : Rule := ⟨"中小学校、幼儿园布局专项规划", "经本级人民政府批准", .audience "向社会", "公布后实施"⟩
theorem rule_07ae270b0e0c_8 (e : Evidence) :
    review check_07ae270b0e0c_8 e = .met ↔ fulfilled check_07ae270b0e0c_8 e :=
  met_iff check_07ae270b0e0c_8 e
example : tests check_07ae270b0e0c_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第十一条（节选）　市、县教育主管部门应当会同资源规划主管部门，每三年组织一次对中小学校、幼儿园布局专项规划实施情况的评估，并提出评估报告。
并列行为核对
-/
def check_07ae270b0e0c_11 : Rule := ⟨"市、县教育主管部门", "会同资源规划主管部门，每三年组织一次对中小学校、幼儿园布局专项规划实施情况的评估", .none, "提出评估报告"⟩
theorem rule_07ae270b0e0c_11 (e : Evidence) :
    review check_07ae270b0e0c_11 e = .met ↔ fulfilled check_07ae270b0e0c_11 e :=
  met_iff check_07ae270b0e0c_11 e
example : tests check_07ae270b0e0c_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第十条（节选）　市、县、区人民政府应当在财政扶持、费用减免、金融支持、公共服务等方面制定专项政策，并在本级预算中安排中小微企业发展专项资金，
并列行为核对
-/
def check_d65569935e14_10 : Rule := ⟨"市、县、区人民政府", "在财政扶持、费用减免、金融支持、公共服务等方面制定专项政策", .none, "在本级预算中安排中小微企业发展专项资金"⟩
theorem rule_d65569935e14_10 (e : Evidence) :
    review check_d65569935e14_10 e = .met ↔ fulfilled check_d65569935e14_10 e :=
  met_iff check_d65569935e14_10 e
example : tests check_d65569935e14_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第三十二条（节选）　城市供水单位应当依据城市供水应急预案，制定相应的突发事件供水应急方案，报城市供水行政主管部门备案，并定期组织演练。
并列时效核对
-/
def check_d585e90fe0a9_32 : Rule := ⟨"城市供水单位", "依据城市供水应急预案，制定相应的突发事件供水应急方案，报城市供水行政主管部门备案", .timing "定期", "组织演练"⟩
theorem rule_d585e90fe0a9_32 (e : Evidence) :
    review check_d585e90fe0a9_32 e = .met ↔ fulfilled check_d585e90fe0a9_32 e :=
  met_iff check_d585e90fe0a9_32 e
example : tests check_d585e90fe0a9_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第三十条（节选）　在城市公共绿地内开设商业、服务摊点的，应当持工商行政管理部门批准的营业执照，在公共绿地管理单位指定的地点从事经营活动，并遵守公共绿地和工商行政管理的有关规定。
并列行为核对
-/
def check_025ff1eca78b_30 : Rule := ⟨"在城市公共绿地内开设商业、服务摊点的，", "持工商行政管理部门批准的营业执照，在公共绿地管理单位指定的地点从事经营活动", .none, "遵守公共绿地和工商行政管理的有关规定"⟩
theorem rule_025ff1eca78b_30 (e : Evidence) :
    review check_025ff1eca78b_30 e = .met ↔ fulfilled check_025ff1eca78b_30 e :=
  met_iff check_025ff1eca78b_30 e
example : tests check_025ff1eca78b_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《开封市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b81018996c043b76780
原文节选
第十二条（节选）　城市新区、各类园区、成片开发区应当全面落实海绵城市建设要求，连片进行海绵城市建设和全过程管控，全面推广海绵型工程建设，并保持和改善开发建设前的雨水径流特征。
并列行为核对
-/
def check_572b128e372c_12 : Rule := ⟨"城市新区、各类园区、成片开发区", "全面落实海绵城市建设要求，连片进行海绵城市建设和全过程管控，全面推广海绵型工程建设", .none, "保持和改善开发建设前的雨水径流特征"⟩
theorem rule_572b128e372c_12 (e : Evidence) :
    review check_572b128e372c_12 e = .met ↔ fulfilled check_572b128e372c_12 e :=
  met_iff check_572b128e372c_12 e
example : tests check_572b128e372c_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
