import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第十七条（节选）　常务委员会办公厅应当将法规草案文本、立法依据、法规草案的说明以及有关专门委员会或者工作机构审查意见的报告，于常务委员会会议召开七日前送交常务委员会组成人员。
义务履行逐份记录核对
-/
def check_85032ca7f8cb_17 : Rule :=
  ⟨"常务委员会办公厅", .duty, "将法规草案文本、立法依据、法规草案的说明以及有关专门委员会或者工作机构审查意见的报告，于常务委员会会议召开七日前送交常务委员会组成人员"⟩
theorem rule_85032ca7f8cb_17 (s allSeen : Fact) (xs : List Entry) :
    (review check_85032ca7f8cb_17 s allSeen xs = positive check_85032ca7f8cb_17.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_85032ca7f8cb_17 x) ∧
    (review check_85032ca7f8cb_17 s allSeen xs = negative check_85032ca7f8cb_17.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_85032ca7f8cb_17 xs = .no) :=
  ⟨positive_iff check_85032ca7f8cb_17 s allSeen xs, negative_iff check_85032ca7f8cb_17 s allSeen xs⟩
example : tests check_85032ca7f8cb_17 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《合肥市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128440aec0381
原文节选
第二十条（节选）　市、县（市）区人民政府有关行政主管部门，应当引导和规范各类中介机构依法开展活动，为投资者和企业提供服务。
义务履行逐份记录核对
-/
def check_ff2f8f34ec24_20 : Rule :=
  ⟨"市、县（市）区人民政府有关行政主管部门", .duty, "引导和规范各类中介机构依法开展活动，为投资者和企业提供服务"⟩
theorem rule_ff2f8f34ec24_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_ff2f8f34ec24_20 s allSeen xs = positive check_ff2f8f34ec24_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_ff2f8f34ec24_20 x) ∧
    (review check_ff2f8f34ec24_20 s allSeen xs = negative check_ff2f8f34ec24_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_ff2f8f34ec24_20 xs = .no) :=
  ⟨positive_iff check_ff2f8f34ec24_20 s allSeen xs, negative_iff check_ff2f8f34ec24_20 s allSeen xs⟩
example : tests check_ff2f8f34ec24_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《合肥市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f9de4436bd
原文节选
第十五条（节选）　餐饮经营者应当在显著位置张贴或者摆放节约食物、杜绝浪费的宣传画或者提示牌。
义务履行逐份记录核对
-/
def check_19c55b744c7d_15 : Rule :=
  ⟨"餐饮经营者", .duty, "在显著位置张贴或者摆放节约食物、杜绝浪费的宣传画或者提示牌"⟩
theorem rule_19c55b744c7d_15 (s allSeen : Fact) (xs : List Entry) :
    (review check_19c55b744c7d_15 s allSeen xs = positive check_19c55b744c7d_15.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_19c55b744c7d_15 x) ∧
    (review check_19c55b744c7d_15 s allSeen xs = negative check_19c55b744c7d_15.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_19c55b744c7d_15 xs = .no) :=
  ⟨positive_iff check_19c55b744c7d_15 s allSeen xs, negative_iff check_19c55b744c7d_15 s allSeen xs⟩
example : tests check_19c55b744c7d_15 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第五十一条（节选）　有关单位和人员应当予以配合，如实提供相关资料。
义务履行逐份记录核对
-/
def check_17f0adbb0342_51 : Rule :=
  ⟨"有关单位和人员", .duty, "予以配合，如实提供相关资料"⟩
theorem rule_17f0adbb0342_51 (s allSeen : Fact) (xs : List Entry) :
    (review check_17f0adbb0342_51 s allSeen xs = positive check_17f0adbb0342_51.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_17f0adbb0342_51 x) ∧
    (review check_17f0adbb0342_51 s allSeen xs = negative check_17f0adbb0342_51.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_17f0adbb0342_51 xs = .no) :=
  ⟨positive_iff check_17f0adbb0342_51 s allSeen xs, negative_iff check_17f0adbb0342_51 s allSeen xs⟩
example : tests check_17f0adbb0342_51 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《合肥市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84788b41526c
原文节选
第十四条（节选）　有关部门、人民团体应当在各自职责范围内做好居家养老服务工作。
义务履行逐份记录核对
-/
def check_de787ca0874e_14 : Rule :=
  ⟨"有关部门、人民团体", .duty, "在各自职责范围内做好居家养老服务工作"⟩
theorem rule_de787ca0874e_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_de787ca0874e_14 s allSeen xs = positive check_de787ca0874e_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_de787ca0874e_14 x) ∧
    (review check_de787ca0874e_14 s allSeen xs = negative check_de787ca0874e_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_de787ca0874e_14 xs = .no) :=
  ⟨positive_iff check_de787ca0874e_14 s allSeen xs, negative_iff check_de787ca0874e_14 s allSeen xs⟩
example : tests check_de787ca0874e_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文节选
第十一条（节选）　教育、劳动、人事、科技等部门应当大力开展智力拥军，帮助驻军搞好军地两用人才的培训。
义务履行逐份记录核对
-/
def check_2947e2d52673_11 : Rule :=
  ⟨"教育、劳动、人事、科技等部门", .duty, "大力开展智力拥军，帮助驻军搞好军地两用人才的培训"⟩
theorem rule_2947e2d52673_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_2947e2d52673_11 s allSeen xs = positive check_2947e2d52673_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2947e2d52673_11 x) ∧
    (review check_2947e2d52673_11 s allSeen xs = negative check_2947e2d52673_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2947e2d52673_11 xs = .no) :=
  ⟨positive_iff check_2947e2d52673_11 s allSeen xs, negative_iff check_2947e2d52673_11 s allSeen xs⟩
example : tests check_2947e2d52673_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文节选
第十二条（节选）　各级人民政府应建立征兵工作责任制，保证兵员质量，完成征兵任务。
义务履行逐份记录核对
-/
def check_2947e2d52673_12 : Rule :=
  ⟨"各级人民政府", .duty, "建立征兵工作责任制，保证兵员质量，完成征兵任务"⟩
theorem rule_2947e2d52673_12 (s allSeen : Fact) (xs : List Entry) :
    (review check_2947e2d52673_12 s allSeen xs = positive check_2947e2d52673_12.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2947e2d52673_12 x) ∧
    (review check_2947e2d52673_12 s allSeen xs = negative check_2947e2d52673_12.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2947e2d52673_12 xs = .no) :=
  ⟨positive_iff check_2947e2d52673_12 s allSeen xs, negative_iff check_2947e2d52673_12 s allSeen xs⟩
example : tests check_2947e2d52673_12 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第三十一条（节选）　市、县（市）区人民政府及其有关部门、精神文明建设工作机构，应当创新基层精神文明建设的工作载体，开展中华优秀传统文化、社会公德、职业道德、家庭美德、个人品德以及法律、法规的宣传教育，培育、引导公民养成文明行为习惯。
义务履行逐份记录核对
-/
def check_78a127bf9176_31 : Rule :=
  ⟨"市、县（市）区人民政府及其有关部门、精神文明建设工作机构", .duty, "创新基层精神文明建设的工作载体，开展中华优秀传统文化、社会公德、职业道德、家庭美德、个人品德以及法律、法规的宣传教育，培育、引导公民养成文明行为习惯"⟩
theorem rule_78a127bf9176_31 (s allSeen : Fact) (xs : List Entry) :
    (review check_78a127bf9176_31 s allSeen xs = positive check_78a127bf9176_31.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_78a127bf9176_31 x) ∧
    (review check_78a127bf9176_31 s allSeen xs = negative check_78a127bf9176_31.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_78a127bf9176_31 xs = .no) :=
  ⟨positive_iff check_78a127bf9176_31 s allSeen xs, negative_iff check_78a127bf9176_31 s allSeen xs⟩
example : tests check_78a127bf9176_31 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第二十五条（节选）　外国公民和境外居民可以凭有效身份证件在本市参加献血，并依法享受有关待遇。
可选行为逐份记录核对
-/
def check_4563cd8632d4_25 : Rule :=
  ⟨"外国公民和境外居民", .permission, "凭有效身份证件在本市参加献血，并依法享受有关待遇"⟩
theorem rule_4563cd8632d4_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_4563cd8632d4_25 s allSeen xs = positive check_4563cd8632d4_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_4563cd8632d4_25 x) ∧
    (review check_4563cd8632d4_25 s allSeen xs = negative check_4563cd8632d4_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_4563cd8632d4_25 xs = .no) :=
  ⟨positive_iff check_4563cd8632d4_25 s allSeen xs, negative_iff check_4563cd8632d4_25 s allSeen xs⟩
example : tests check_4563cd8632d4_25 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《合肥市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfebca2316ea
原文节选
第二十五条（节选）　有关单位或者个人应当按照规定的期限作出书面答复；
义务履行逐份记录核对
-/
def check_5a98621ecafb_25 : Rule :=
  ⟨"有关单位或者个人", .duty, "按照规定的期限作出书面答复"⟩
theorem rule_5a98621ecafb_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_5a98621ecafb_25 s allSeen xs = positive check_5a98621ecafb_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_5a98621ecafb_25 x) ∧
    (review check_5a98621ecafb_25 s allSeen xs = negative check_5a98621ecafb_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_5a98621ecafb_25 xs = .no) :=
  ⟨positive_iff check_5a98621ecafb_25 s allSeen xs, negative_iff check_5a98621ecafb_25 s allSeen xs⟩
example : tests check_5a98621ecafb_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
