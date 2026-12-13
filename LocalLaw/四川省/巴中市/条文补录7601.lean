import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第五条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_a86a5b2b49ea_5 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_a86a5b2b49ea_5 (e : Evidence) :
    review check_a86a5b2b49ea_5 e = .fulfilled ∨ review check_a86a5b2b49ea_5 e = .exercised ∨
      review check_a86a5b2b49ea_5 e = .prohibited ↔ occurred check_a86a5b2b49ea_5 e :=
  event_iff check_a86a5b2b49ea_5 e
example : tests check_a86a5b2b49ea_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第七条（节选）　地方立法应当适应全面深化改革的要求，
正向行为及其限定核对
-/
def check_a86a5b2b49ea_7 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "全面深化改革的要求"⟩
theorem rule_a86a5b2b49ea_7 (e : Evidence) :
    review check_a86a5b2b49ea_7 e = .fulfilled ∨ review check_a86a5b2b49ea_7 e = .exercised ∨
      review check_a86a5b2b49ea_7 e = .prohibited ↔ occurred check_a86a5b2b49ea_7 e :=
  event_iff check_a86a5b2b49ea_7 e
example : tests check_a86a5b2b49ea_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《巴中市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965cc4e9402124
原文节选
第五十七条（节选）　法规草案与其他法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_a86a5b2b49ea_57 : Rule :=
  ⟨"法规草案与其他法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_a86a5b2b49ea_57 (e : Evidence) :
    review check_a86a5b2b49ea_57 e = .fulfilled ∨ review check_a86a5b2b49ea_57 e = .exercised ∨
      review check_a86a5b2b49ea_57 e = .prohibited ↔ occurred check_a86a5b2b49ea_57 e :=
  event_iff check_a86a5b2b49ea_57 e
example : tests check_a86a5b2b49ea_57 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《巴中市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf662e624f07
原文节选
第二十六条（节选）　车辆、行人应当自觉遵守交通规则，
正向行为及其限定核对
-/
def check_489506208185_26 : Rule :=
  ⟨"车辆、行人", .duty, (some "自觉"), "遵守", "交通规则"⟩
theorem rule_489506208185_26 (e : Evidence) :
    review check_489506208185_26 e = .fulfilled ∨ review check_489506208185_26 e = .exercised ∨
      review check_489506208185_26 e = .prohibited ↔ occurred check_489506208185_26 e :=
  event_iff check_489506208185_26 e
example : tests check_489506208185_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《巴中市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478162833729
原文节选
第二十三条（节选）　城镇规划区内的建（构）物外部装饰装修工程施工，应当符合本条例第十九条第一款第一项、第四项、第六项规定，
正向行为及其限定核对
-/
def check_8e7a61b3b04c_23 : Rule :=
  ⟨"城镇规划区内的建（构）物外部装饰装修工程施工，", .duty, none, "符合", "本条例第十九条第一款第一项、第四项、第六项规定"⟩
theorem rule_8e7a61b3b04c_23 (e : Evidence) :
    review check_8e7a61b3b04c_23 e = .fulfilled ∨ review check_8e7a61b3b04c_23 e = .exercised ∨
      review check_8e7a61b3b04c_23 e = .prohibited ↔ occurred check_8e7a61b3b04c_23 e :=
  event_iff check_8e7a61b3b04c_23 e
example : tests check_8e7a61b3b04c_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《巴中市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173506a50a01db8
原文节选
第十七条（节选）　旅游观光应当服从景区景点管理人的引导和管理，
正向行为及其限定核对
-/
def check_fcefaa2f431f_17 : Rule :=
  ⟨"旅游观光", .duty, none, "服从", "景区景点管理人的引导和管理"⟩
theorem rule_fcefaa2f431f_17 (e : Evidence) :
    review check_fcefaa2f431f_17 e = .fulfilled ∨ review check_fcefaa2f431f_17 e = .exercised ∨
      review check_fcefaa2f431f_17 e = .prohibited ↔ occurred check_fcefaa2f431f_17 e :=
  event_iff check_fcefaa2f431f_17 e
example : tests check_fcefaa2f431f_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
