import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第四条（节选）　用人单位，应当按照国家有关规定、行业工资信息、自身经营水平与劳动者协商，合理确定和调整工资支付标准，按时足额支付工资。
义务履行逐份记录核对
-/
def check_14d503fd401a_4 : Rule :=
  ⟨"用人单位", .duty, "按照国家有关规定、行业工资信息、自身经营水平与劳动者协商，合理确定和调整工资支付标准，按时足额支付工资"⟩
theorem rule_14d503fd401a_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_14d503fd401a_4 s allSeen xs = positive check_14d503fd401a_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_14d503fd401a_4 x) ∧
    (review check_14d503fd401a_4 s allSeen xs = negative check_14d503fd401a_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_14d503fd401a_4 xs = .no) :=
  ⟨positive_iff check_14d503fd401a_4 s allSeen xs, negative_iff check_14d503fd401a_4 s allSeen xs⟩
example : tests check_14d503fd401a_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第五条（节选）　市、旗县区人民政府应当重视和加强未成年人保护工作。
义务履行逐份记录核对
-/
def check_99d6c6655cee_5 : Rule :=
  ⟨"市、旗县区人民政府", .duty, "重视和加强未成年人保护工作"⟩
theorem rule_99d6c6655cee_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_99d6c6655cee_5 s allSeen xs = positive check_99d6c6655cee_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_99d6c6655cee_5 x) ∧
    (review check_99d6c6655cee_5 s allSeen xs = negative check_99d6c6655cee_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_99d6c6655cee_5 xs = .no) :=
  ⟨positive_iff check_99d6c6655cee_5 s allSeen xs, negative_iff check_99d6c6655cee_5 s allSeen xs⟩
example : tests check_99d6c6655cee_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第十一条（节选）　河道主管部门应当对工程建设方案实施情况、施工质量等进行监督检查。
义务履行逐份记录核对
-/
def check_882f73f9d970_11 : Rule :=
  ⟨"河道主管部门", .duty, "对工程建设方案实施情况、施工质量等进行监督检查"⟩
theorem rule_882f73f9d970_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_882f73f9d970_11 s allSeen xs = positive check_882f73f9d970_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_882f73f9d970_11 x) ∧
    (review check_882f73f9d970_11 s allSeen xs = negative check_882f73f9d970_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_882f73f9d970_11 xs = .no) :=
  ⟨positive_iff check_882f73f9d970_11 s allSeen xs, negative_iff check_882f73f9d970_11 s allSeen xs⟩
example : tests check_882f73f9d970_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第十八条（节选）　市和旗县区人民政府应当有计划地搬迁现有企业、居民和与湿地保护无关的建设项目。
义务履行逐份记录核对
-/
def check_3a11f916d54c_18 : Rule :=
  ⟨"市和旗县区人民政府", .duty, "有计划地搬迁现有企业、居民和与湿地保护无关的建设项目"⟩
theorem rule_3a11f916d54c_18 (s allSeen : Fact) (xs : List Entry) :
    (review check_3a11f916d54c_18 s allSeen xs = positive check_3a11f916d54c_18.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3a11f916d54c_18 x) ∧
    (review check_3a11f916d54c_18 s allSeen xs = negative check_3a11f916d54c_18.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3a11f916d54c_18 xs = .no) :=
  ⟨positive_iff check_3a11f916d54c_18 s allSeen xs, negative_iff check_3a11f916d54c_18 s allSeen xs⟩
example : tests check_3a11f916d54c_18 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《包头市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600ac182a0e61
原文节选
第十六条（节选）　公园、商场、机场、车站、广场等各类公共场所的经营管理单位，应当在所辖范围内加强科普宣传。
义务履行逐份记录核对
-/
def check_db1eac3e8e24_16 : Rule :=
  ⟨"公园、商场、机场、车站、广场等各类公共场所的经营管理单位", .duty, "在所辖范围内加强科普宣传"⟩
theorem rule_db1eac3e8e24_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_db1eac3e8e24_16 s allSeen xs = positive check_db1eac3e8e24_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_db1eac3e8e24_16 x) ∧
    (review check_db1eac3e8e24_16 s allSeen xs = negative check_db1eac3e8e24_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_db1eac3e8e24_16 xs = .no) :=
  ⟨positive_iff check_db1eac3e8e24_16 s allSeen xs, negative_iff check_db1eac3e8e24_16 s allSeen xs⟩
example : tests check_db1eac3e8e24_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第十六条（节选）　市、旗县区人民政府水行政主管部门应当科学调配水资源，保持饮用水水源的合理水量。
义务履行逐份记录核对
-/
def check_bf934df222ff_16 : Rule :=
  ⟨"市、旗县区人民政府水行政主管部门", .duty, "科学调配水资源，保持饮用水水源的合理水量"⟩
theorem rule_bf934df222ff_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_bf934df222ff_16 s allSeen xs = positive check_bf934df222ff_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bf934df222ff_16 x) ∧
    (review check_bf934df222ff_16 s allSeen xs = negative check_bf934df222ff_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bf934df222ff_16 xs = .no) :=
  ⟨positive_iff check_bf934df222ff_16 s allSeen xs, negative_iff check_bf934df222ff_16 s allSeen xs⟩
example : tests check_bf934df222ff_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
