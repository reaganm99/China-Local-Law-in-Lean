import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第十六条（节选）　任何组织和个人不得侵占体育场所，
禁止行为与对象同案核对
-/
def check_c19d20ccd193_16 : Rule :=
  ⟨"任何组织和个人", .ban, none, "侵占", "体育场所"⟩
theorem rule_c19d20ccd193_16 (e : Evidence) :
    review check_c19d20ccd193_16 e = .fulfilled ∨ review check_c19d20ccd193_16 e = .exercised ∨
      review check_c19d20ccd193_16 e = .prohibited ↔ occurred check_c19d20ccd193_16 e :=
  event_iff check_c19d20ccd193_16 e
example : tests check_c19d20ccd193_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第十五条（节选）　台湾同胞投资者可以委托亲友作为其投资代理人，
可选行为及其限定核对
-/
def check_8c060a090c18_15 : Rule :=
  ⟨"台湾同胞投资者", .option, none, "委托", "亲友作为其投资代理人"⟩
theorem rule_8c060a090c18_15 (e : Evidence) :
    review check_8c060a090c18_15 e = .fulfilled ∨ review check_8c060a090c18_15 e = .exercised ∨
      review check_8c060a090c18_15 e = .prohibited ↔ occurred check_8c060a090c18_15 e :=
  event_iff check_8c060a090c18_15 e
example : tests check_8c060a090c18_15 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第三十四条（节选）　审计机关依照法定程序，可以通知财政部门以及主管部门，
可选行为及其限定核对
-/
def check_b8b5bce993c6_34 : Rule :=
  ⟨"审计机关依照法定程序，", .option, none, "通知", "财政部门以及主管部门"⟩
theorem rule_b8b5bce993c6_34 (e : Evidence) :
    review check_b8b5bce993c6_34 e = .fulfilled ∨ review check_b8b5bce993c6_34 e = .exercised ∨
      review check_b8b5bce993c6_34 e = .prohibited ↔ occurred check_b8b5bce993c6_34 e :=
  event_iff check_b8b5bce993c6_34 e
example : tests check_b8b5bce993c6_34 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第四十五条（节选）　被审计单位应当执行审计决定，
正向行为及其限定核对
-/
def check_b8b5bce993c6_45 : Rule :=
  ⟨"被审计单位", .duty, none, "执行", "审计决定"⟩
theorem rule_b8b5bce993c6_45 (e : Evidence) :
    review check_b8b5bce993c6_45 e = .fulfilled ∨ review check_b8b5bce993c6_45 e = .exercised ∨
      review check_b8b5bce993c6_45 e = .prohibited ↔ occurred check_b8b5bce993c6_45 e :=
  event_iff check_b8b5bce993c6_45 e
example : tests check_b8b5bce993c6_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第二十二条（节选）　绿色食品包装材料，应当符合绿色食品包装标准，
正向行为及其限定核对
-/
def check_b37d833d52df_22 : Rule :=
  ⟨"绿色食品包装材料，", .duty, none, "符合", "绿色食品包装标准"⟩
theorem rule_b37d833d52df_22 (e : Evidence) :
    review check_b37d833d52df_22 e = .fulfilled ∨ review check_b37d833d52df_22 e = .exercised ∨
      review check_b37d833d52df_22 e = .prohibited ↔ occurred check_b37d833d52df_22 e :=
  event_iff check_b37d833d52df_22 e
example : tests check_b37d833d52df_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第四十六条（节选）　村（居）民委员会（社区）应当建立日常联系、巡访制度，
正向行为及其限定核对
-/
def check_73a0691bbe17_46 : Rule :=
  ⟨"村（居）民委员会（社区）", .duty, none, "建立", "日常联系、巡访制度"⟩
theorem rule_73a0691bbe17_46 (e : Evidence) :
    review check_73a0691bbe17_46 e = .fulfilled ∨ review check_73a0691bbe17_46 e = .exercised ∨
      review check_73a0691bbe17_46 e = .prohibited ↔ occurred check_73a0691bbe17_46 e :=
  event_iff check_73a0691bbe17_46 e
example : tests check_73a0691bbe17_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黑龙江省遗体和眼角膜捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2a21a3280
原文节选
第二十四条（节选）　任何组织或者个人不得改变遗体和眼角膜的用途，
禁止行为与对象同案核对
-/
def check_2890d68474e8_24 : Rule :=
  ⟨"任何组织或者个人", .ban, none, "改变", "遗体和眼角膜的用途"⟩
theorem rule_2890d68474e8_24 (e : Evidence) :
    review check_2890d68474e8_24 e = .fulfilled ∨ review check_2890d68474e8_24 e = .exercised ∨
      review check_2890d68474e8_24 e = .prohibited ↔ occurred check_2890d68474e8_24 e :=
  event_iff check_2890d68474e8_24 e
example : tests check_2890d68474e8_24 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第二十四条（节选）　严格限制农用地转为建设用地，严格控制耕地转为非耕地，禁止违法占用耕地。
禁止行为明示修饰语核对
-/
def check_66727f392d76_24 : Rule :=
  ⟨"严格限制农用地转为建设用地，严格控制耕地转为非耕地，", .ban, (some "违法"), "占用", "耕地"⟩
theorem rule_66727f392d76_24 (e : Evidence) :
    review check_66727f392d76_24 e = .fulfilled ∨ review check_66727f392d76_24 e = .exercised ∨
      review check_66727f392d76_24 e = .prohibited ↔ occurred check_66727f392d76_24 e :=
  event_iff check_66727f392d76_24 e
example : tests check_66727f392d76_24 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
