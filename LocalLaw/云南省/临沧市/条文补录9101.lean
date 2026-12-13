import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第二十九条（节选）　市、县（区）人民政府应当根据本条例制定实施办法。
义务履行逐份记录核对
-/
def check_b9e8f28ef4ae_29 : Rule :=
  ⟨"市、县（区）人民政府", .duty, "根据本条例制定实施办法"⟩
theorem rule_b9e8f28ef4ae_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_b9e8f28ef4ae_29 s allSeen xs = positive check_b9e8f28ef4ae_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b9e8f28ef4ae_29 x) ∧
    (review check_b9e8f28ef4ae_29 s allSeen xs = negative check_b9e8f28ef4ae_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b9e8f28ef4ae_29 xs = .no) :=
  ⟨positive_iff check_b9e8f28ef4ae_29 s allSeen xs, negative_iff check_b9e8f28ef4ae_29 s allSeen xs⟩
example : tests check_b9e8f28ef4ae_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第十四条（节选）　乡（镇）人民政府、街道办事处、农场管理委员会应当按照规划建设或者配备生活垃圾收集、清运和处理的设施、设备。
义务履行逐份记录核对
-/
def check_8ddda9670c42_14 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处、农场管理委员会", .duty, "按照规划建设或者配备生活垃圾收集、清运和处理的设施、设备"⟩
theorem rule_8ddda9670c42_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_8ddda9670c42_14 s allSeen xs = positive check_8ddda9670c42_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8ddda9670c42_14 x) ∧
    (review check_8ddda9670c42_14 s allSeen xs = negative check_8ddda9670c42_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8ddda9670c42_14 xs = .no) :=
  ⟨positive_iff check_8ddda9670c42_14 s allSeen xs, negative_iff check_8ddda9670c42_14 s allSeen xs⟩
example : tests check_8ddda9670c42_14 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《临沧市城乡清洁条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df4acec0410b
原文节选
第四十六条（节选）　市、县（区）人民政府可以根据本条例制定实施办法。
可选行为逐份记录核对
-/
def check_8ddda9670c42_46 : Rule :=
  ⟨"市、县（区）人民政府", .permission, "根据本条例制定实施办法"⟩
theorem rule_8ddda9670c42_46 (s allSeen : Fact) (xs : List Entry) :
    (review check_8ddda9670c42_46 s allSeen xs = positive check_8ddda9670c42_46.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8ddda9670c42_46 x) ∧
    (review check_8ddda9670c42_46 s allSeen xs = negative check_8ddda9670c42_46.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8ddda9670c42_46 xs = .no) :=
  ⟨positive_iff check_8ddda9670c42_46 s allSeen xs, negative_iff check_8ddda9670c42_46 s allSeen xs⟩
example : tests check_8ddda9670c42_46 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第三十七条（节选）　市、县（区）人民政府可以依据本条例，结合实际制定实施办法。
可选行为逐份记录核对
-/
def check_977cd93c1be2_37 : Rule :=
  ⟨"市、县（区）人民政府", .permission, "依据本条例，结合实际制定实施办法"⟩
theorem rule_977cd93c1be2_37 (s allSeen : Fact) (xs : List Entry) :
    (review check_977cd93c1be2_37 s allSeen xs = positive check_977cd93c1be2_37.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_977cd93c1be2_37 x) ∧
    (review check_977cd93c1be2_37 s allSeen xs = negative check_977cd93c1be2_37.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_977cd93c1be2_37 xs = .no) :=
  ⟨positive_iff check_977cd93c1be2_37 s allSeen xs, negative_iff check_977cd93c1be2_37 s allSeen xs⟩
example : tests check_977cd93c1be2_37 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第八条（节选）　公民应当牢固树立国家观念，铸牢中华民族共同体意识，建设好美丽家园、维护好民族团结、守护好神圣国土；
义务履行逐份记录核对
-/
def check_3a5fdf284e94_8 : Rule :=
  ⟨"公民", .duty, "牢固树立国家观念，铸牢中华民族共同体意识，建设好美丽家园、维护好民族团结、守护好神圣国土"⟩
theorem rule_3a5fdf284e94_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_3a5fdf284e94_8 s allSeen xs = positive check_3a5fdf284e94_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3a5fdf284e94_8 x) ∧
    (review check_3a5fdf284e94_8 s allSeen xs = negative check_3a5fdf284e94_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3a5fdf284e94_8 xs = .no) :=
  ⟨positive_iff check_3a5fdf284e94_8 s allSeen xs, negative_iff check_3a5fdf284e94_8 s allSeen xs⟩
example : tests check_3a5fdf284e94_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement
