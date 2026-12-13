import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《新疆维吾尔自治区公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181889561590188aede6dad57ed
原文节选
第三十一条（节选）　鼓励公共图书馆依托丝绸之路国际图书馆联盟等平台，与丝绸之路沿线国家开展图书馆领域的交流与合作。
单项政策用词核对
-/
def check_31c23086a215_31 : Rule :=
  ⟨"", "公共图书馆依托丝绸之路国际图书馆联盟等平台，与丝绸之路沿线国家开展图书馆领域的交流与合作", .encourage, none⟩
theorem rule_31c23086a215_31 (e : Evidence) (t : Term) :
    review check_31c23086a215_31 e t = .stated ↔
    e.applies check_31c23086a215_31 = .yes ∧ e.matchesTopic check_31c23086a215_31 = .yes ∧
    (t = check_31c23086a215_31.main ∨ check_31c23086a215_31.paired = some t) :=
  stated_iff check_31c23086a215_31 e t
example : tests check_31c23086a215_31 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d11816d2
原文节选
第八条（节选）　支持引进、推广及应用先进适用、节能环保的农业机械化新技术、新产品、新工艺。
单项政策用词核对
-/
def check_1feeab2ab626_8 : Rule :=
  ⟨"", "引进、推广及应用先进适用、节能环保的农业机械化新技术、新产品、新工艺", .support, none⟩
theorem rule_1feeab2ab626_8 (e : Evidence) (t : Term) :
    review check_1feeab2ab626_8 e t = .stated ↔
    e.applies check_1feeab2ab626_8 = .yes ∧ e.matchesTopic check_1feeab2ab626_8 = .yes ∧
    (t = check_1feeab2ab626_8.main ∨ check_1feeab2ab626_8.paired = some t) :=
  stated_iff check_1feeab2ab626_8 e t
example : tests check_1feeab2ab626_8 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b663051931bc6
原文节选
第三十七条（节选）　鼓励生产经营单位委托安全生产社会化服务机构提供安全生产服务。
单项政策用词核对
-/
def check_f852ae56985f_37 : Rule :=
  ⟨"", "生产经营单位委托安全生产社会化服务机构提供安全生产服务", .encourage, none⟩
theorem rule_f852ae56985f_37 (e : Evidence) (t : Term) :
    review check_f852ae56985f_37 e t = .stated ↔
    e.applies check_f852ae56985f_37 = .yes ∧ e.matchesTopic check_f852ae56985f_37 = .yes ∧
    (t = check_f852ae56985f_37.main ∨ check_f852ae56985f_37.paired = some t) :=
  stated_iff check_f852ae56985f_37 e t
example : tests check_f852ae56985f_37 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
原文节选
第十九条（节选）　支持金融机构为中小企业提供以应收账款、存款单、仓单、生产设备、原材料、知识产权等为主要担保品的担保融资；
单项政策用词核对
-/
def check_161f631e2ab9_19 : Rule :=
  ⟨"", "金融机构为中小企业提供以应收账款、存款单、仓单、生产设备、原材料、知识产权等为主要担保品的担保融资", .support, none⟩
theorem rule_161f631e2ab9_19 (e : Evidence) (t : Term) :
    review check_161f631e2ab9_19 e t = .stated ↔
    e.applies check_161f631e2ab9_19 = .yes ∧ e.matchesTopic check_161f631e2ab9_19 = .yes ∧
    (t = check_161f631e2ab9_19.main ∨ check_161f631e2ab9_19.paired = some t) :=
  stated_iff check_161f631e2ab9_19 e t
example : tests check_161f631e2ab9_19 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第十九条（节选）　鼓励节能服务机构与用能单位签订节能服务合同，为用能单位提供节能改造等服务，并按照合同约定与用能单位分享节能收益。
单项政策用词核对
-/
def check_9c5d8ecfc70d_19 : Rule :=
  ⟨"", "节能服务机构与用能单位签订节能服务合同，为用能单位提供节能改造等服务，并按照合同约定与用能单位分享节能收益", .encourage, none⟩
theorem rule_9c5d8ecfc70d_19 (e : Evidence) (t : Term) :
    review check_9c5d8ecfc70d_19 e t = .stated ↔
    e.applies check_9c5d8ecfc70d_19 = .yes ∧ e.matchesTopic check_9c5d8ecfc70d_19 = .yes ∧
    (t = check_9c5d8ecfc70d_19.main ∨ check_9c5d8ecfc70d_19.paired = some t) :=
  stated_iff check_9c5d8ecfc70d_19 e t
example : tests check_9c5d8ecfc70d_19 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第四十七条（节选）　鼓励和支持社会力量兴办适合未成年人的活动场所、设施；
两项政策用词核对
-/
def check_5206f77c34a1_47 : Rule :=
  ⟨"", "社会力量兴办适合未成年人的活动场所、设施", .encourage, (some .support)⟩
theorem rule_5206f77c34a1_47 (e : Evidence) (t : Term) :
    review check_5206f77c34a1_47 e t = .stated ↔
    e.applies check_5206f77c34a1_47 = .yes ∧ e.matchesTopic check_5206f77c34a1_47 = .yes ∧
    (t = check_5206f77c34a1_47.main ∨ check_5206f77c34a1_47.paired = some t) :=
  stated_iff check_5206f77c34a1_47 e t
example : tests check_5206f77c34a1_47 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《阿拉尔经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d804fc6062ec4
原文节选
第二十四条（节选）　鼓励各类科技人员、高级管理人员到开发区工作、创业，享受国家、自治区、兵团及阿拉尔市对引进人才的优惠待遇。
单项政策用词核对
-/
def check_5e04ada246c0_24 : Rule :=
  ⟨"", "各类科技人员、高级管理人员到开发区工作、创业，享受国家、自治区、兵团及阿拉尔市对引进人才的优惠待遇", .encourage, none⟩
theorem rule_5e04ada246c0_24 (e : Evidence) (t : Term) :
    review check_5e04ada246c0_24 e t = .stated ↔
    e.applies check_5e04ada246c0_24 = .yes ∧ e.matchesTopic check_5e04ada246c0_24 = .yes ∧
    (t = check_5e04ada246c0_24.main ∨ check_5e04ada246c0_24.paired = some t) :=
  stated_iff check_5e04ada246c0_24 e t
example : tests check_5e04ada246c0_24 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
