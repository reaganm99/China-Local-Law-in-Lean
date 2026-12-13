import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第三十四条（节选）　工会应当就涉及产业工人切身利益的劳动报酬、工作时间、休息休假、保险福利、女职工特殊权益维护等重大问题，依法组织、代表产业工人与企业开展集体协商，签订集体劳动合同或者形成协商意见。
义务履行逐份记录核对
-/
def check_9dd47e6b6c41_34 : Rule :=
  ⟨"工会", .duty, "就涉及产业工人切身利益的劳动报酬、工作时间、休息休假、保险福利、女职工特殊权益维护等重大问题，依法组织、代表产业工人与企业开展集体协商，签订集体劳动合同或者形成协商意见"⟩
theorem rule_9dd47e6b6c41_34 (s allSeen : Fact) (xs : List Entry) :
    (review check_9dd47e6b6c41_34 s allSeen xs = positive check_9dd47e6b6c41_34.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9dd47e6b6c41_34 x) ∧
    (review check_9dd47e6b6c41_34 s allSeen xs = negative check_9dd47e6b6c41_34.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9dd47e6b6c41_34 xs = .no) :=
  ⟨positive_iff check_9dd47e6b6c41_34 s allSeen xs, negative_iff check_9dd47e6b6c41_34 s allSeen xs⟩
example : tests check_9dd47e6b6c41_34 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第七条（节选）　业主应当依照法律、法规和管理规约（临时管理规约）行使权利，履行义务。
义务履行逐份记录核对
-/
def check_9df7081475d8_7 : Rule :=
  ⟨"业主", .duty, "依照法律、法规和管理规约（临时管理规约）行使权利，履行义务"⟩
theorem rule_9df7081475d8_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_9df7081475d8_7 s allSeen xs = positive check_9df7081475d8_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9df7081475d8_7 x) ∧
    (review check_9df7081475d8_7 s allSeen xs = negative check_9df7081475d8_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9df7081475d8_7 xs = .no) :=
  ⟨positive_iff check_9df7081475d8_7 s allSeen xs, negative_iff check_9df7081475d8_7 s allSeen xs⟩
example : tests check_9df7081475d8_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第六十三条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会、常务委员会工作机构以及县（区）人民代表大会常务委员会，可以向市人民代表大会常务委员会提出地方性法规解释要求。
可选行为逐份记录核对
-/
def check_293e5007a7be_63 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、专门委员会、常务委员会工作机构以及县（区）人民代表大会常务委员会", .permission, "向市人民代表大会常务委员会提出地方性法规解释要求"⟩
theorem rule_293e5007a7be_63 (s allSeen : Fact) (xs : List Entry) :
    (review check_293e5007a7be_63 s allSeen xs = positive check_293e5007a7be_63.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_293e5007a7be_63 x) ∧
    (review check_293e5007a7be_63 s allSeen xs = negative check_293e5007a7be_63.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_293e5007a7be_63 xs = .no) :=
  ⟨positive_iff check_293e5007a7be_63 s allSeen xs, negative_iff check_293e5007a7be_63 s allSeen xs⟩
example : tests check_293e5007a7be_63 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第二十二条（节选）　城市绿地养护实施单位或者养护人员应当按照绿地养护技术规范和标准进行养护。
义务履行逐份记录核对
-/
def check_bd5ad874cf01_22 : Rule :=
  ⟨"城市绿地养护实施单位或者养护人员", .duty, "按照绿地养护技术规范和标准进行养护"⟩
theorem rule_bd5ad874cf01_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_bd5ad874cf01_22 s allSeen xs = positive check_bd5ad874cf01_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_bd5ad874cf01_22 x) ∧
    (review check_bd5ad874cf01_22 s allSeen xs = negative check_bd5ad874cf01_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_bd5ad874cf01_22 xs = .no) :=
  ⟨positive_iff check_bd5ad874cf01_22 s allSeen xs, negative_iff check_bd5ad874cf01_22 s allSeen xs⟩
example : tests check_bd5ad874cf01_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第五十七条（节选）　市人民政府可以根据本条例有关规定制定相关具体实施办法。
可选行为逐份记录核对
-/
def check_5079ded6f420_57 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例有关规定制定相关具体实施办法"⟩
theorem rule_5079ded6f420_57 (s allSeen : Fact) (xs : List Entry) :
    (review check_5079ded6f420_57 s allSeen xs = positive check_5079ded6f420_57.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5079ded6f420_57 x) ∧
    (review check_5079ded6f420_57 s allSeen xs = negative check_5079ded6f420_57.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5079ded6f420_57 xs = .no) :=
  ⟨positive_iff check_5079ded6f420_57 s allSeen xs, negative_iff check_5079ded6f420_57 s allSeen xs⟩
example : tests check_5079ded6f420_57 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
