import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《资阳市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478d896e075c
原文节选
第十三条（节选）　生态区位重要、生态功能完整、景观原生独特、构筑城区生态屏障的山体应当列入一级山体保护名录。
正向行为及其限定核对
-/
def check_a770aac2e55d_13 : Rule :=
  ⟨"生态区位重要、生态功能完整、景观原生独特、构筑城区生态屏障的山体", .duty, none, "列入", "一级山体保护名录"⟩
theorem rule_a770aac2e55d_13 (e : Evidence) :
    review check_a770aac2e55d_13 e = .fulfilled ∨ review check_a770aac2e55d_13 e = .exercised ∨
      review check_a770aac2e55d_13 e = .prohibited ↔ occurred check_a770aac2e55d_13 e :=
  event_iff check_a770aac2e55d_13 e
example : tests check_a770aac2e55d_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第二十九条（节选）　城市照明设施的设置，应当符合城市容貌标准、环境保护和节能要求，
正向行为及其限定核对
-/
def check_c5a06f06bd49_29 : Rule :=
  ⟨"城市照明设施的设置，", .duty, none, "符合", "城市容貌标准、环境保护和节能要求"⟩
theorem rule_c5a06f06bd49_29 (e : Evidence) :
    review check_c5a06f06bd49_29 e = .fulfilled ∨ review check_c5a06f06bd49_29 e = .exercised ∨
      review check_c5a06f06bd49_29 e = .prohibited ↔ occurred check_c5a06f06bd49_29 e :=
  event_iff check_c5a06f06bd49_29 e
example : tests check_c5a06f06bd49_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《资阳市中心城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d4b1a3875
原文节选
第三十四条（节选）　在公共场地开展娱乐、健身等活动时，应当保持环境卫生整洁，
正向行为及其限定核对
-/
def check_c5a06f06bd49_34 : Rule :=
  ⟨"在公共场地开展娱乐、健身等活动时，", .duty, none, "保持", "环境卫生整洁"⟩
theorem rule_c5a06f06bd49_34 (e : Evidence) :
    review check_c5a06f06bd49_34 e = .fulfilled ∨ review check_c5a06f06bd49_34 e = .exercised ∨
      review check_c5a06f06bd49_34 e = .prohibited ↔ occurred check_c5a06f06bd49_34 e :=
  event_iff check_c5a06f06bd49_34 e
example : tests check_c5a06f06bd49_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第六条（节选）　地方立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_463c8cd5aa99_6 : Rule :=
  ⟨"地方立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_463c8cd5aa99_6 (e : Evidence) :
    review check_463c8cd5aa99_6 e = .fulfilled ∨ review check_463c8cd5aa99_6 e = .exercised ∨
      review check_463c8cd5aa99_6 e = .prohibited ↔ occurred check_463c8cd5aa99_6 e :=
  event_iff check_463c8cd5aa99_6 e
example : tests check_463c8cd5aa99_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第七条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_463c8cd5aa99_7 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_463c8cd5aa99_7 (e : Evidence) :
    review check_463c8cd5aa99_7 e = .fulfilled ∨ review check_463c8cd5aa99_7 e = .exercised ∨
      review check_463c8cd5aa99_7 e = .prohibited ↔ occurred check_463c8cd5aa99_7 e :=
  event_iff check_463c8cd5aa99_7 e
example : tests check_463c8cd5aa99_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第八条（节选）　地方立法应当适应经济社会发展和全面深化改革的要求，
正向行为及其限定核对
-/
def check_463c8cd5aa99_8 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "经济社会发展和全面深化改革的要求"⟩
theorem rule_463c8cd5aa99_8 (e : Evidence) :
    review check_463c8cd5aa99_8 e = .fulfilled ∨ review check_463c8cd5aa99_8 e = .exercised ∨
      review check_463c8cd5aa99_8 e = .prohibited ↔ occurred check_463c8cd5aa99_8 e :=
  event_iff check_463c8cd5aa99_8 e
example : tests check_463c8cd5aa99_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第十条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_463c8cd5aa99_10 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_463c8cd5aa99_10 (e : Evidence) :
    review check_463c8cd5aa99_10 e = .fulfilled ∨ review check_463c8cd5aa99_10 e = .exercised ∨
      review check_463c8cd5aa99_10 e = .prohibited ↔ occurred check_463c8cd5aa99_10 e :=
  event_iff check_463c8cd5aa99_10 e
example : tests check_463c8cd5aa99_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《资阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196616e57b444f6
原文节选
第七十二条（节选）　地方性法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_463c8cd5aa99_72 : Rule :=
  ⟨"地方性法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_463c8cd5aa99_72 (e : Evidence) :
    review check_463c8cd5aa99_72 e = .fulfilled ∨ review check_463c8cd5aa99_72 e = .exercised ∨
      review check_463c8cd5aa99_72 e = .prohibited ↔ occurred check_463c8cd5aa99_72 e :=
  event_iff check_463c8cd5aa99_72 e
example : tests check_463c8cd5aa99_72 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《资阳市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df012c261d0f
原文节选
第十四条（节选）　农贸市场开办者或者土地权利人不得擅自改变农贸市场土地使用权用途；
禁止行为明示修饰语核对
-/
def check_7783ed141a44_14 : Rule :=
  ⟨"农贸市场开办者或者土地权利人", .ban, (some "擅自"), "改变", "农贸市场土地使用权用途"⟩
theorem rule_7783ed141a44_14 (e : Evidence) :
    review check_7783ed141a44_14 e = .fulfilled ∨ review check_7783ed141a44_14 e = .exercised ∨
      review check_7783ed141a44_14 e = .prohibited ↔ occurred check_7783ed141a44_14 e :=
  event_iff check_7783ed141a44_14 e
example : tests check_7783ed141a44_14 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第十四条（节选）　机动车停车设施的建设，应当符合机动车停车设施项目建设规范，
正向行为及其限定核对
-/
def check_be2d2b58c510_14 : Rule :=
  ⟨"机动车停车设施的建设，", .duty, none, "符合", "机动车停车设施项目建设规范"⟩
theorem rule_be2d2b58c510_14 (e : Evidence) :
    review check_be2d2b58c510_14 e = .fulfilled ∨ review check_be2d2b58c510_14 e = .exercised ∨
      review check_be2d2b58c510_14 e = .prohibited ↔ occurred check_be2d2b58c510_14 e :=
  event_iff check_be2d2b58c510_14 e
example : tests check_be2d2b58c510_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《资阳市城区机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175643fae9a33d2
原文节选
第十九条（节选）　任何单位或者个人不得破坏机动车停车设施，
禁止行为与对象同案核对
-/
def check_be2d2b58c510_19 : Rule :=
  ⟨"任何单位或者个人", .ban, none, "破坏", "机动车停车设施"⟩
theorem rule_be2d2b58c510_19 (e : Evidence) :
    review check_be2d2b58c510_19 e = .fulfilled ∨ review check_be2d2b58c510_19 e = .exercised ∨
      review check_be2d2b58c510_19 e = .prohibited ↔ occurred check_be2d2b58c510_19 e :=
  event_iff check_be2d2b58c510_19 e
example : tests check_be2d2b58c510_19 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
