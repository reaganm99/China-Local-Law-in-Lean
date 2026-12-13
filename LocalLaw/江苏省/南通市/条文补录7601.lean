import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第二十八条（节选）　市、县（市、区）人民政府以及有关部门应当优化工程建设项目审批制度，
正向行为及其限定核对
-/
def check_2def7840c361_28 : Rule :=
  ⟨"市、县（市、区）人民政府以及有关部门", .duty, none, "优化", "工程建设项目审批制度"⟩
theorem rule_2def7840c361_28 (e : Evidence) :
    review check_2def7840c361_28 e = .fulfilled ∨ review check_2def7840c361_28 e = .exercised ∨
      review check_2def7840c361_28 e = .prohibited ↔ occurred check_2def7840c361_28 e :=
  event_iff check_2def7840c361_28 e
example : tests check_2def7840c361_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南通市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca42a4cab6d88
原文节选
第二十九条（节选）　市、县（市、区）人民政府以及有关部门应当优化建设项目审图流程，
正向行为及其限定核对
-/
def check_2def7840c361_29 : Rule :=
  ⟨"市、县（市、区）人民政府以及有关部门", .duty, none, "优化", "建设项目审图流程"⟩
theorem rule_2def7840c361_29 (e : Evidence) :
    review check_2def7840c361_29 e = .fulfilled ∨ review check_2def7840c361_29 e = .exercised ∨
      review check_2def7840c361_29 e = .prohibited ↔ occurred check_2def7840c361_29 e :=
  event_iff check_2def7840c361_29 e
example : tests check_2def7840c361_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第十六条（节选）　对法规起草过程中的重大分歧意见，提出地方性法规案的机关应当做好协调工作。
正向行为及其限定核对
-/
def check_87603b381bc0_16 : Rule :=
  ⟨"对法规起草过程中的重大分歧意见，提出地方性法规案的机关", .duty, none, "做好", "协调工作"⟩
theorem rule_87603b381bc0_16 (e : Evidence) :
    review check_87603b381bc0_16 e = .fulfilled ∨ review check_87603b381bc0_16 e = .exercised ∨
      review check_87603b381bc0_16 e = .prohibited ↔ occurred check_87603b381bc0_16 e :=
  event_iff check_87603b381bc0_16 e
example : tests check_87603b381bc0_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第五十九条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_87603b381bc0_59 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_87603b381bc0_59 (e : Evidence) :
    review check_87603b381bc0_59 e = .fulfilled ∨ review check_87603b381bc0_59 e = .exercised ∨
      review check_87603b381bc0_59 e = .prohibited ↔ occurred check_87603b381bc0_59 e :=
  event_iff check_87603b381bc0_59 e
example : tests check_87603b381bc0_59 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第六十一条（节选）　基层立法联系点所在单位应当提高基层立法联系点履职能力，
正向行为及其限定核对
-/
def check_87603b381bc0_61 : Rule :=
  ⟨"基层立法联系点所在单位", .duty, none, "提高", "基层立法联系点履职能力"⟩
theorem rule_87603b381bc0_61 (e : Evidence) :
    review check_87603b381bc0_61 e = .fulfilled ∨ review check_87603b381bc0_61 e = .exercised ∨
      review check_87603b381bc0_61 e = .prohibited ↔ occurred check_87603b381bc0_61 e :=
  event_iff check_87603b381bc0_61 e
example : tests check_87603b381bc0_61 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南通市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843621d10e1acd
原文节选
第五十三条（节选）　机关、企业、事业单位、个体工商户等应当做好市容环卫责任区内停车秩序的维护工作，
正向行为及其限定核对
-/
def check_ce0b4a0c23b1_53 : Rule :=
  ⟨"机关、企业、事业单位、个体工商户等", .duty, none, "做好", "市容环卫责任区内停车秩序的维护工作"⟩
theorem rule_ce0b4a0c23b1_53 (e : Evidence) :
    review check_ce0b4a0c23b1_53 e = .fulfilled ∨ review check_ce0b4a0c23b1_53 e = .exercised ∨
      review check_ce0b4a0c23b1_53 e = .prohibited ↔ occurred check_ce0b4a0c23b1_53 e :=
  event_iff check_ce0b4a0c23b1_53 e
example : tests check_ce0b4a0c23b1_53 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南通市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a99320c272a
原文节选
第七条（节选）　供电、供水、排水、供热、供气、通信等相关单位应当保障轨道交通建设和运营的需要。
正向行为及其限定核对
-/
def check_512384e65fdf_7 : Rule :=
  ⟨"供电、供水、排水、供热、供气、通信等相关单位", .duty, none, "保障", "轨道交通建设和运营的需要"⟩
theorem rule_512384e65fdf_7 (e : Evidence) :
    review check_512384e65fdf_7 e = .fulfilled ∨ review check_512384e65fdf_7 e = .exercised ∨
      review check_512384e65fdf_7 e = .prohibited ↔ occurred check_512384e65fdf_7 e :=
  event_iff check_512384e65fdf_7 e
example : tests check_512384e65fdf_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
