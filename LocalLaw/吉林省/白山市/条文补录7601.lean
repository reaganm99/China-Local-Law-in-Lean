import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第三十四条（节选）　农村生活污水治理应当纳入河（湖）长制管理体系，
正向行为及其限定核对
-/
def check_1b4b68a579c9_34 : Rule :=
  ⟨"农村生活污水治理", .duty, none, "纳入", "河（湖）长制管理体系"⟩
theorem rule_1b4b68a579c9_34 (e : Evidence) :
    review check_1b4b68a579c9_34 e = .fulfilled ∨ review check_1b4b68a579c9_34 e = .exercised ∨
      review check_1b4b68a579c9_34 e = .prohibited ↔ occurred check_1b4b68a579c9_34 e :=
  event_iff check_1b4b68a579c9_34 e
example : tests check_1b4b68a579c9_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第十二条（节选）　责任人应当保证责任区的环境卫生符合市人民政府城市环境卫生质量标准。
正向行为及其限定核对
-/
def check_042c20f82110_12 : Rule :=
  ⟨"责任人", .duty, none, "保证", "责任区的环境卫生符合市人民政府城市环境卫生质量标准"⟩
theorem rule_042c20f82110_12 (e : Evidence) :
    review check_042c20f82110_12 e = .fulfilled ∨ review check_042c20f82110_12 e = .exercised ∨
      review check_042c20f82110_12 e = .prohibited ↔ occurred check_042c20f82110_12 e :=
  event_iff check_042c20f82110_12 e
example : tests check_042c20f82110_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《白山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f067e32c5f2b
原文节选
第二十三条（节选）　含有融雪剂等化学产品的积雪不得堆放在绿化带内，
禁止行为与对象同案核对
-/
def check_a3f9aa505df8_23 : Rule :=
  ⟨"含有融雪剂等化学产品的积雪", .ban, none, "堆放", "在绿化带内"⟩
theorem rule_a3f9aa505df8_23 (e : Evidence) :
    review check_a3f9aa505df8_23 e = .fulfilled ∨ review check_a3f9aa505df8_23 e = .exercised ∨
      review check_a3f9aa505df8_23 e = .prohibited ↔ occurred check_a3f9aa505df8_23 e :=
  event_iff check_a3f9aa505df8_23 e
example : tests check_a3f9aa505df8_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第十二条（节选）　市政设施维护管理责任人应当严格执行有关技术规范和技术标准，
正向行为及其限定核对
-/
def check_d42ab9f75bbe_12 : Rule :=
  ⟨"市政设施维护管理责任人", .duty, (some "严格"), "执行", "有关技术规范和技术标准"⟩
theorem rule_d42ab9f75bbe_12 (e : Evidence) :
    review check_d42ab9f75bbe_12 e = .fulfilled ∨ review check_d42ab9f75bbe_12 e = .exercised ∨
      review check_d42ab9f75bbe_12 e = .prohibited ↔ occurred check_d42ab9f75bbe_12 e :=
  event_iff check_d42ab9f75bbe_12 e
example : tests check_d42ab9f75bbe_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
