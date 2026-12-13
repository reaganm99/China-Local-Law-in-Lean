import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《浏阳河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
原文节选
第四条（节选）　长沙市人民政府以及浏阳河沿岸各级人民政府应加强对浏阳河管理工作的领导，建立浏阳河管理工作协调联动机制，切实保证本条例的贯彻实施。
义务履行逐份记录核对
-/
def check_9723e4b8a9b8_4 : Rule :=
  ⟨"长沙市人民政府以及浏阳河沿岸各级人民政府", .duty, "加强对浏阳河管理工作的领导，建立浏阳河管理工作协调联动机制，切实保证本条例的贯彻实施"⟩
theorem rule_9723e4b8a9b8_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_9723e4b8a9b8_4 s allSeen xs = positive check_9723e4b8a9b8_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9723e4b8a9b8_4 x) ∧
    (review check_9723e4b8a9b8_4 s allSeen xs = negative check_9723e4b8a9b8_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9723e4b8a9b8_4 xs = .no) :=
  ⟨positive_iff check_9723e4b8a9b8_4 s allSeen xs, negative_iff check_9723e4b8a9b8_4 s allSeen xs⟩
example : tests check_9723e4b8a9b8_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《浏阳河管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a4509ac96d3d
原文节选
第十六条（节选）　浏阳河沿岸各级人民政府应根据防汛抗洪的需要，加强堤防建设，确保堤防安全。
义务履行逐份记录核对
-/
def check_9723e4b8a9b8_16 : Rule :=
  ⟨"浏阳河沿岸各级人民政府", .duty, "根据防汛抗洪的需要，加强堤防建设，确保堤防安全"⟩
theorem rule_9723e4b8a9b8_16 (s allSeen : Fact) (xs : List Entry) :
    (review check_9723e4b8a9b8_16 s allSeen xs = positive check_9723e4b8a9b8_16.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_9723e4b8a9b8_16 x) ∧
    (review check_9723e4b8a9b8_16 s allSeen xs = negative check_9723e4b8a9b8_16.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_9723e4b8a9b8_16 xs = .no) :=
  ⟨positive_iff check_9723e4b8a9b8_16 s allSeen xs, negative_iff check_9723e4b8a9b8_16 s allSeen xs⟩
example : tests check_9723e4b8a9b8_16 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长沙市关于集会游行示威的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fff3c39e3
原文节选
第七条（节选）　主管机关应当按照双方约定的时间和送达地址，将许可或者不许可的决定通知申请集会、游行、示威的负责人。
义务履行逐份记录核对
-/
def check_0871af04e981_7 : Rule :=
  ⟨"主管机关", .duty, "按照双方约定的时间和送达地址，将许可或者不许可的决定通知申请集会、游行、示威的负责人"⟩
theorem rule_0871af04e981_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_0871af04e981_7 s allSeen xs = positive check_0871af04e981_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_0871af04e981_7 x) ∧
    (review check_0871af04e981_7 s allSeen xs = negative check_0871af04e981_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_0871af04e981_7 xs = .no) :=
  ⟨positive_iff check_0871af04e981_7 s allSeen xs, negative_iff check_0871af04e981_7 s allSeen xs⟩
example : tests check_0871af04e981_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第十一条（节选）　建设单位注销或者撤销的,建设单位应当向上级主管部门或者城市建设档案馆移交建设工程档案。
义务履行逐份记录核对
-/
def check_f9d79e449f34_11 : Rule :=
  ⟨"建设单位注销或者撤销的,建设单位", .duty, "向上级主管部门或者城市建设档案馆移交建设工程档案"⟩
theorem rule_f9d79e449f34_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_f9d79e449f34_11 s allSeen xs = positive check_f9d79e449f34_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f9d79e449f34_11 x) ∧
    (review check_f9d79e449f34_11 s allSeen xs = negative check_f9d79e449f34_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f9d79e449f34_11 xs = .no) :=
  ⟨positive_iff check_f9d79e449f34_11 s allSeen xs, negative_iff check_f9d79e449f34_11 s allSeen xs⟩
example : tests check_f9d79e449f34_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第十四条（节选）　城乡房屋产权登记机构应当加强与城市建设档案馆的业务联系和信息沟通,实现档案信息共享。
义务履行逐份记录核对
-/
def check_f9d79e449f34_14 : Rule :=
  ⟨"城乡房屋产权登记机构", .duty, "加强与城市建设档案馆的业务联系和信息沟通,实现档案信息共享"⟩
theorem rule_f9d79e449f34_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_f9d79e449f34_14 s allSeen xs = positive check_f9d79e449f34_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f9d79e449f34_14 x) ∧
    (review check_f9d79e449f34_14 s allSeen xs = negative check_f9d79e449f34_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f9d79e449f34_14 xs = .no) :=
  ⟨positive_iff check_f9d79e449f34_14 s allSeen xs, negative_iff check_f9d79e449f34_14 s allSeen xs⟩
example : tests check_f9d79e449f34_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长沙市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185863a30881b02
原文节选
第四条（节选）　教育、自然资源和规划、住房和城乡建设等有关行政部门应按照各自职责，互相配合，共同做好中小学校、幼儿园规划建设的管理工作。
义务履行逐份记录核对
-/
def check_d68ae3c5c176_4 : Rule :=
  ⟨"教育、自然资源和规划、住房和城乡建设等有关行政部门", .duty, "按照各自职责，互相配合，共同做好中小学校、幼儿园规划建设的管理工作"⟩
theorem rule_d68ae3c5c176_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_d68ae3c5c176_4 s allSeen xs = positive check_d68ae3c5c176_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d68ae3c5c176_4 x) ∧
    (review check_d68ae3c5c176_4 s allSeen xs = negative check_d68ae3c5c176_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d68ae3c5c176_4 xs = .no) :=
  ⟨positive_iff check_d68ae3c5c176_4 s allSeen xs, negative_iff check_d68ae3c5c176_4 s allSeen xs⟩
example : tests check_d68ae3c5c176_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长沙市征地补偿安置若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f8c58031650
原文节选
第十一条（节选）　县（市、区）土地征收实施机构应当在足额支付征地补偿费用后，将征收土地的情况及时书面告知农业农村、林业等主管部门和乡（镇）人民政府。
义务履行逐份记录核对
-/
def check_c5d8a3f74220_11 : Rule :=
  ⟨"县（市、区）土地征收实施机构", .duty, "在足额支付征地补偿费用后，将征收土地的情况及时书面告知农业农村、林业等主管部门和乡（镇）人民政府"⟩
theorem rule_c5d8a3f74220_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_c5d8a3f74220_11 s allSeen xs = positive check_c5d8a3f74220_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c5d8a3f74220_11 x) ∧
    (review check_c5d8a3f74220_11 s allSeen xs = negative check_c5d8a3f74220_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c5d8a3f74220_11 xs = .no) :=
  ⟨positive_iff check_c5d8a3f74220_11 s allSeen xs, negative_iff check_c5d8a3f74220_11 s allSeen xs⟩
example : tests check_c5d8a3f74220_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长沙市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0f93ccfa3ad4
原文节选
第二十八条（节选）　乡镇人民政府、街道办事处、村民委员会、居民委员会及其他组织，应当支持和引导公民就近到殡仪馆、殡仪服务站或者乡镇集中治丧场所办理丧事活动。
义务履行逐份记录核对
-/
def check_7017398b2769_28 : Rule :=
  ⟨"乡镇人民政府、街道办事处、村民委员会、居民委员会及其他组织", .duty, "支持和引导公民就近到殡仪馆、殡仪服务站或者乡镇集中治丧场所办理丧事活动"⟩
theorem rule_7017398b2769_28 (s allSeen : Fact) (xs : List Entry) :
    (review check_7017398b2769_28 s allSeen xs = positive check_7017398b2769_28.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_7017398b2769_28 x) ∧
    (review check_7017398b2769_28 s allSeen xs = negative check_7017398b2769_28.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_7017398b2769_28 xs = .no) :=
  ⟨positive_iff check_7017398b2769_28 s allSeen xs, negative_iff check_7017398b2769_28 s allSeen xs⟩
example : tests check_7017398b2769_28 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第六条（节选）　沩山风景名胜区所涉乡（镇）人民政府和黄材水库灌区、青羊湖国有林场、炭河里遗址等管理机构应当在职责范围内依法做好沩山风景名胜区的保护工作。
义务履行逐份记录核对
-/
def check_169b04385274_6 : Rule :=
  ⟨"沩山风景名胜区所涉乡（镇）人民政府和黄材水库灌区、青羊湖国有林场、炭河里遗址等管理机构", .duty, "在职责范围内依法做好沩山风景名胜区的保护工作"⟩
theorem rule_169b04385274_6 (s allSeen : Fact) (xs : List Entry) :
    (review check_169b04385274_6 s allSeen xs = positive check_169b04385274_6.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_169b04385274_6 x) ∧
    (review check_169b04385274_6 s allSeen xs = negative check_169b04385274_6.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_169b04385274_6 xs = .no) :=
  ⟨positive_iff check_169b04385274_6 s allSeen xs, negative_iff check_169b04385274_6 s allSeen xs⟩
example : tests check_169b04385274_6 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
