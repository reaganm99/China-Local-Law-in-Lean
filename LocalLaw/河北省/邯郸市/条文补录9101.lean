import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《邯郸市传统地方戏剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8ff7a760fcd
原文节选
第二十一条（节选）　市、县级人民政府及其文化行政主管部门应当利用传统节日、重要节会、重大文化交流活动等，开展传统地方戏剧展示展演和学习交流，弘扬传统地方戏剧文化。
义务履行逐份记录核对
-/
def check_16727c12d46f_21 : Rule :=
  ⟨"市、县级人民政府及其文化行政主管部门", .duty, "利用传统节日、重要节会、重大文化交流活动等，开展传统地方戏剧展示展演和学习交流，弘扬传统地方戏剧文化"⟩
theorem rule_16727c12d46f_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_16727c12d46f_21 s allSeen xs = positive check_16727c12d46f_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_16727c12d46f_21 x) ∧
    (review check_16727c12d46f_21 s allSeen xs = negative check_16727c12d46f_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_16727c12d46f_21 xs = .no) :=
  ⟨positive_iff check_16727c12d46f_21 s allSeen xs, negative_iff check_16727c12d46f_21 s allSeen xs⟩
example : tests check_16727c12d46f_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第六十二条（节选）　常务委员会法制工作委员会可以对地方性法规中有关具体问题的询问，进行研究予以答复，并报常务委员会备案。
可选行为逐份记录核对
-/
def check_578ea3df8164_62 : Rule :=
  ⟨"常务委员会法制工作委员会", .permission, "对地方性法规中有关具体问题的询问，进行研究予以答复，并报常务委员会备案"⟩
theorem rule_578ea3df8164_62 (s allSeen : Fact) (xs : List Entry) :
    (review check_578ea3df8164_62 s allSeen xs = positive check_578ea3df8164_62.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_578ea3df8164_62 x) ∧
    (review check_578ea3df8164_62 s allSeen xs = negative check_578ea3df8164_62.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_578ea3df8164_62 xs = .no) :=
  ⟨positive_iff check_578ea3df8164_62 s allSeen xs, negative_iff check_578ea3df8164_62 s allSeen xs⟩
example : tests check_578ea3df8164_62 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第五十一条（节选）　测绘、设计单位应当依据城乡规划主管部门确定的规划条件和相关规范进行测绘和设计。
义务履行逐份记录核对
-/
def check_9bed9089730c_51 : Rule :=
  ⟨"测绘、设计单位", .duty, "依据城乡规划主管部门确定的规划条件和相关规范进行测绘和设计"⟩
theorem rule_9bed9089730c_51 (s allSeen : Fact) (xs : List Entry) :
    (review check_9bed9089730c_51 s allSeen xs = positive check_9bed9089730c_51.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9bed9089730c_51 x) ∧
    (review check_9bed9089730c_51 s allSeen xs = negative check_9bed9089730c_51.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9bed9089730c_51 xs = .no) :=
  ⟨positive_iff check_9bed9089730c_51 s allSeen xs, negative_iff check_9bed9089730c_51 s allSeen xs⟩
example : tests check_9bed9089730c_51 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第八十四条（节选）　市人民政府可以根据本条例制定实施办法。
可选行为逐份记录核对
-/
def check_2b7615f24642_84 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定实施办法"⟩
theorem rule_2b7615f24642_84 (s allSeen : Fact) (xs : List Entry) :
    (review check_2b7615f24642_84 s allSeen xs = positive check_2b7615f24642_84.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_2b7615f24642_84 x) ∧
    (review check_2b7615f24642_84 s allSeen xs = negative check_2b7615f24642_84.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_2b7615f24642_84 xs = .no) :=
  ⟨positive_iff check_2b7615f24642_84 s allSeen xs, negative_iff check_2b7615f24642_84 s allSeen xs⟩
example : tests check_2b7615f24642_84 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第十三条（节选）　市、县（市）、区人民政府土地管理部门应会同农业行政主管部门对基本农田的数量、地力水平、环境质量、占用与增补、有关税费的使用情况等进行经常性监督检查，并按有关规定报上级人民政府土地管理部门和农业行政主管部门。
义务履行逐份记录核对
-/
def check_057d1334abd3_13 : Rule :=
  ⟨"市、县（市）、区人民政府土地管理部门", .duty, "会同农业行政主管部门对基本农田的数量、地力水平、环境质量、占用与增补、有关税费的使用情况等进行经常性监督检查，并按有关规定报上级人民政府土地管理部门和农业行政主管部门"⟩
theorem rule_057d1334abd3_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_057d1334abd3_13 s allSeen xs = positive check_057d1334abd3_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_057d1334abd3_13 x) ∧
    (review check_057d1334abd3_13 s allSeen xs = negative check_057d1334abd3_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_057d1334abd3_13 xs = .no) :=
  ⟨positive_iff check_057d1334abd3_13 s allSeen xs, negative_iff check_057d1334abd3_13 s allSeen xs⟩
example : tests check_057d1334abd3_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《邯郸市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e60fb26de7
原文节选
第五条（节选）　工会、共青团、妇联、科协、文联、残联、红十字会等有关人民团体和群众团体应当在各自的工作范围内做好相应的志愿服务工作。
义务履行逐份记录核对
-/
def check_b4b6f1ff7d0c_5 : Rule :=
  ⟨"工会、共青团、妇联、科协、文联、残联、红十字会等有关人民团体和群众团体", .duty, "在各自的工作范围内做好相应的志愿服务工作"⟩
theorem rule_b4b6f1ff7d0c_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_b4b6f1ff7d0c_5 s allSeen xs = positive check_b4b6f1ff7d0c_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b4b6f1ff7d0c_5 x) ∧
    (review check_b4b6f1ff7d0c_5 s allSeen xs = negative check_b4b6f1ff7d0c_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b4b6f1ff7d0c_5 xs = .no) :=
  ⟨positive_iff check_b4b6f1ff7d0c_5 s allSeen xs, negative_iff check_b4b6f1ff7d0c_5 s allSeen xs⟩
example : tests check_b4b6f1ff7d0c_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第三条（节选）　县（市）、区水行政主管部门，应当根据水土保持规划，在市水行政主管部门指导下，制定本辖区内水土流失重点预防区、重点治理区的年度实施计划。
义务履行逐份记录核对
-/
def check_77b68d9072af_3 : Rule :=
  ⟨"县（市）、区水行政主管部门", .duty, "根据水土保持规划，在市水行政主管部门指导下，制定本辖区内水土流失重点预防区、重点治理区的年度实施计划"⟩
theorem rule_77b68d9072af_3 (s allSeen : Fact) (xs : List Entry) :
    (review check_77b68d9072af_3 s allSeen xs = positive check_77b68d9072af_3.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_77b68d9072af_3 x) ∧
    (review check_77b68d9072af_3 s allSeen xs = negative check_77b68d9072af_3.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_77b68d9072af_3 xs = .no) :=
  ⟨positive_iff check_77b68d9072af_3 s allSeen xs, negative_iff check_77b68d9072af_3 s allSeen xs⟩
example : tests check_77b68d9072af_3 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《邯郸市水土保持管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765a10309d665c
原文节选
第十九条（节选）　乡（镇）人民政府应配备专职或者兼职水土保持监督人员，分别负责本辖区的水土保持监督检查工作。
义务履行逐份记录核对
-/
def check_77b68d9072af_19 : Rule :=
  ⟨"乡（镇）人民政府", .duty, "配备专职或者兼职水土保持监督人员，分别负责本辖区的水土保持监督检查工作"⟩
theorem rule_77b68d9072af_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_77b68d9072af_19 s allSeen xs = positive check_77b68d9072af_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_77b68d9072af_19 x) ∧
    (review check_77b68d9072af_19 s allSeen xs = negative check_77b68d9072af_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_77b68d9072af_19 xs = .no) :=
  ⟨positive_iff check_77b68d9072af_19 s allSeen xs, negative_iff check_77b68d9072af_19 s allSeen xs⟩
example : tests check_77b68d9072af_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第三十七条（节选）　燃气经营者应当向燃气用户发放安全用气资料，宣传燃气安全知识，指导燃气用户安全使用燃气；
义务履行逐份记录核对
-/
def check_d2e797ab5d2c_37 : Rule :=
  ⟨"燃气经营者", .duty, "向燃气用户发放安全用气资料，宣传燃气安全知识，指导燃气用户安全使用燃气"⟩
theorem rule_d2e797ab5d2c_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_d2e797ab5d2c_37 s allSeen xs = positive check_d2e797ab5d2c_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d2e797ab5d2c_37 x) ∧
    (review check_d2e797ab5d2c_37 s allSeen xs = negative check_d2e797ab5d2c_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d2e797ab5d2c_37 xs = .no) :=
  ⟨positive_iff check_d2e797ab5d2c_37 s allSeen xs, negative_iff check_d2e797ab5d2c_37 s allSeen xs⟩
example : tests check_d2e797ab5d2c_37 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《邯郸市跃峰渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff520c8257f
原文节选
第二十七条（节选）　市人民政府可以根据本条例制定具体实施办法。
可选行为逐份记录核对
-/
def check_caa4d2abf55d_27 : Rule :=
  ⟨"市人民政府", .permission, "根据本条例制定具体实施办法"⟩
theorem rule_caa4d2abf55d_27 (s allSeen : Fact) (xs : List Entry) :
    (review check_caa4d2abf55d_27 s allSeen xs = positive check_caa4d2abf55d_27.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_caa4d2abf55d_27 x) ∧
    (review check_caa4d2abf55d_27 s allSeen xs = negative check_caa4d2abf55d_27.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_caa4d2abf55d_27 xs = .no) :=
  ⟨positive_iff check_caa4d2abf55d_27 s allSeen xs, negative_iff check_caa4d2abf55d_27 s allSeen xs⟩
example : tests check_caa4d2abf55d_27 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement
