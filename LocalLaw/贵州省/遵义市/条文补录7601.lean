import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第二十条（节选）　历史文化名城保护总体规划和专项规划，应当纳入国土空间规划。
正向行为及其限定核对
-/
def check_44cd8f29d895_20 : Rule :=
  ⟨"历史文化名城保护总体规划和专项规划，", .duty, none, "纳入", "国土空间规划"⟩
theorem rule_44cd8f29d895_20 (e : Evidence) :
    review check_44cd8f29d895_20 e = .fulfilled ∨ review check_44cd8f29d895_20 e = .exercised ∨
      review check_44cd8f29d895_20 e = .prohibited ↔ occurred check_44cd8f29d895_20 e :=
  event_iff check_44cd8f29d895_20 e
example : tests check_44cd8f29d895_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第四十六条（节选）　传承红色基因和弘扬长征精神，应当尊重历史史实，
正向行为及其限定核对
-/
def check_44cd8f29d895_46 : Rule :=
  ⟨"传承红色基因和弘扬长征精神，", .duty, none, "尊重", "历史史实"⟩
theorem rule_44cd8f29d895_46 (e : Evidence) :
    review check_44cd8f29d895_46 e = .fulfilled ∨ review check_44cd8f29d895_46 e = .exercised ∨
      review check_44cd8f29d895_46 e = .prohibited ↔ occurred check_44cd8f29d895_46 e :=
  event_iff check_44cd8f29d895_46 e
example : tests check_44cd8f29d895_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第六条（节选）　农村公路管理养护资金使用单位应当自觉接受财政、审计部门的监督、检查。
正向行为及其限定核对
-/
def check_be816bd445be_6 : Rule :=
  ⟨"农村公路管理养护资金使用单位", .duty, (some "自觉"), "接受", "财政、审计部门的监督、检查"⟩
theorem rule_be816bd445be_6 (e : Evidence) :
    review check_be816bd445be_6 e = .fulfilled ∨ review check_be816bd445be_6 e = .exercised ∨
      review check_be816bd445be_6 e = .prohibited ↔ occurred check_be816bd445be_6 e :=
  event_iff check_be816bd445be_6 e
example : tests check_be816bd445be_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《遵义市城市文明建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ea152a0177
原文节选
第十二条（节选）　窗口单位和服务行业应当加强文明制度建设，
正向行为及其限定核对
-/
def check_8df35d46570e_12 : Rule :=
  ⟨"窗口单位和服务行业", .duty, none, "加强", "文明制度建设"⟩
theorem rule_8df35d46570e_12 (e : Evidence) :
    review check_8df35d46570e_12 e = .fulfilled ∨ review check_8df35d46570e_12 e = .exercised ∨
      review check_8df35d46570e_12 e = .prohibited ↔ occurred check_8df35d46570e_12 e :=
  event_iff check_8df35d46570e_12 e
example : tests check_8df35d46570e_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《遵义市城镇燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2a9b8046deb
原文节选
第十八条（节选）　申请经营燃气，应当依法取得经营许可。
正向行为及其限定核对
-/
def check_4d130ce14541_18 : Rule :=
  ⟨"申请经营燃气，", .duty, (some "依法"), "取得", "经营许可"⟩
theorem rule_4d130ce14541_18 (e : Evidence) :
    review check_4d130ce14541_18 e = .fulfilled ∨ review check_4d130ce14541_18 e = .exercised ∨
      review check_4d130ce14541_18 e = .prohibited ↔ occurred check_4d130ce14541_18 e :=
  event_iff check_4d130ce14541_18 e
example : tests check_4d130ce14541_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第十五条（节选）　海龙屯建设控制地带内不得建设污染遗址及其环境的建筑、设施，
禁止行为与对象同案核对
-/
def check_8fba0bbacc4f_15 : Rule :=
  ⟨"海龙屯建设控制地带内", .ban, none, "建设", "污染遗址及其环境的建筑、设施"⟩
theorem rule_8fba0bbacc4f_15 (e : Evidence) :
    review check_8fba0bbacc4f_15 e = .fulfilled ∨ review check_8fba0bbacc4f_15 e = .exercised ∨
      review check_8fba0bbacc4f_15 e = .prohibited ↔ occurred check_8fba0bbacc4f_15 e :=
  event_iff check_8fba0bbacc4f_15 e
example : tests check_8fba0bbacc4f_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第五条（节选）　湘江保护实行统一管理与属地分段管理相结合的管理体制，属地分段管理应当服从统一管理。
正向行为及其限定核对
-/
def check_1c72648fcff6_5 : Rule :=
  ⟨"湘江保护实行统一管理与属地分段管理相结合的管理体制，属地分段管理", .duty, none, "服从", "统一管理"⟩
theorem rule_1c72648fcff6_5 (e : Evidence) :
    review check_1c72648fcff6_5 e = .fulfilled ∨ review check_1c72648fcff6_5 e = .exercised ∨
      review check_1c72648fcff6_5 e = .prohibited ↔ occurred check_1c72648fcff6_5 e :=
  event_iff check_1c72648fcff6_5 e
example : tests check_1c72648fcff6_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第十九条（节选）　湘江水量调度应当进行科学论证，
正向行为及其限定核对
-/
def check_1c72648fcff6_19 : Rule :=
  ⟨"湘江水量调度", .duty, none, "进行", "科学论证"⟩
theorem rule_1c72648fcff6_19 (e : Evidence) :
    review check_1c72648fcff6_19 e = .fulfilled ∨ review check_1c72648fcff6_19 e = .exercised ∨
      review check_1c72648fcff6_19 e = .prohibited ↔ occurred check_1c72648fcff6_19 e :=
  event_iff check_1c72648fcff6_19 e
example : tests check_1c72648fcff6_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第三十五条（节选）　湘江水质应当符合水功能区划的要求，
正向行为及其限定核对
-/
def check_1c72648fcff6_35 : Rule :=
  ⟨"湘江水质", .duty, none, "符合", "水功能区划的要求"⟩
theorem rule_1c72648fcff6_35 (e : Evidence) :
    review check_1c72648fcff6_35 e = .fulfilled ∨ review check_1c72648fcff6_35 e = .exercised ∨
      review check_1c72648fcff6_35 e = .prohibited ↔ occurred check_1c72648fcff6_35 e :=
  event_iff check_1c72648fcff6_35 e
example : tests check_1c72648fcff6_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第四十条（节选）　向公共污水收集管网排放水污染物，应当达到截污纳管要求。
正向行为及其限定核对
-/
def check_1c72648fcff6_40 : Rule :=
  ⟨"向公共污水收集管网排放水污染物，", .duty, none, "达到", "截污纳管要求"⟩
theorem rule_1c72648fcff6_40 (e : Evidence) :
    review check_1c72648fcff6_40 e = .fulfilled ∨ review check_1c72648fcff6_40 e = .exercised ∨
      review check_1c72648fcff6_40 e = .prohibited ↔ occurred check_1c72648fcff6_40 e :=
  event_iff check_1c72648fcff6_40 e
example : tests check_1c72648fcff6_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第七条（节选）　新闻媒体应当做好宣传报道，
正向行为及其限定核对
-/
def check_a47651b214d0_7 : Rule :=
  ⟨"新闻媒体", .duty, none, "做好", "宣传报道"⟩
theorem rule_a47651b214d0_7 (e : Evidence) :
    review check_a47651b214d0_7 e = .fulfilled ∨ review check_a47651b214d0_7 e = .exercised ∨
      review check_a47651b214d0_7 e = .prohibited ↔ occurred check_a47651b214d0_7 e :=
  event_iff check_a47651b214d0_7 e
example : tests check_a47651b214d0_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第三十四条（节选）　拆除违法建设，不得给予任何形式的补偿。
禁止行为与对象同案核对
-/
def check_a47651b214d0_34 : Rule :=
  ⟨"拆除违法建设，", .ban, none, "给予", "任何形式的补偿"⟩
theorem rule_a47651b214d0_34 (e : Evidence) :
    review check_a47651b214d0_34 e = .fulfilled ∨ review check_a47651b214d0_34 e = .exercised ∨
      review check_a47651b214d0_34 e = .prohibited ↔ occurred check_a47651b214d0_34 e :=
  event_iff check_a47651b214d0_34 e
example : tests check_a47651b214d0_34 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
