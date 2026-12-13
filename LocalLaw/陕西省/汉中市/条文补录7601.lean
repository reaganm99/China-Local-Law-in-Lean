import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第二十二条（节选）　农村集中式供水工程水费收入主要用于电费、维修费、管护人员工资等，同时计提维修基金用于工程日常维护和设备更新改造，任何单位和个人不得截留挪用。
禁止行为与对象同案核对
-/
def check_30ee02ec2b22_22 : Rule :=
  ⟨"农村集中式供水工程水费收入主要用于电费、维修费、管护人员工资等，同时计提维修基金用于工程日常维护和设备更新改造，任何单位和个人", .ban, none, "截留", "挪用"⟩
theorem rule_30ee02ec2b22_22 (e : Evidence) :
    review check_30ee02ec2b22_22 e = .fulfilled ∨ review check_30ee02ec2b22_22 e = .exercised ∨
      review check_30ee02ec2b22_22 e = .prohibited ↔ occurred check_30ee02ec2b22_22 e :=
  event_iff check_30ee02ec2b22_22 e
example : tests check_30ee02ec2b22_22 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第五十六条（节选）　市地方性法规草案与本市其他的地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_38e1a8e9af7a_56 : Rule :=
  ⟨"市地方性法规草案与本市其他的地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_38e1a8e9af7a_56 (e : Evidence) :
    review check_38e1a8e9af7a_56 e = .fulfilled ∨ review check_38e1a8e9af7a_56 e = .exercised ∨
      review check_38e1a8e9af7a_56 e = .prohibited ↔ occurred check_38e1a8e9af7a_56 e :=
  event_iff check_38e1a8e9af7a_56 e
example : tests check_38e1a8e9af7a_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第十条（节选）　编制可能对大气环境造成污染的开发利用规划或者建设对大气环境有影响的项目时，应当依法进行环境影响评价，
正向行为及其限定核对
-/
def check_dec71b6852e1_10 : Rule :=
  ⟨"编制可能对大气环境造成污染的开发利用规划或者建设对大气环境有影响的项目时，", .duty, (some "依法"), "进行", "环境影响评价"⟩
theorem rule_dec71b6852e1_10 (e : Evidence) :
    review check_dec71b6852e1_10 e = .fulfilled ∨ review check_dec71b6852e1_10 e = .exercised ∨
      review check_dec71b6852e1_10 e = .prohibited ↔ occurred check_dec71b6852e1_10 e :=
  event_iff check_dec71b6852e1_10 e
example : tests check_dec71b6852e1_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文节选
第十三条（节选）　在张骞墓保护范围和建设控制地带，不得建设污染张骞墓及其生态环境的设施，
禁止行为与对象同案核对
-/
def check_cdf153830a86_13 : Rule :=
  ⟨"在张骞墓保护范围和建设控制地带，", .ban, none, "建设", "污染张骞墓及其生态环境的设施"⟩
theorem rule_cdf153830a86_13 (e : Evidence) :
    review check_cdf153830a86_13 e = .fulfilled ∨ review check_cdf153830a86_13 e = .exercised ∨
      review check_cdf153830a86_13 e = .prohibited ↔ occurred check_cdf153830a86_13 e :=
  event_iff check_cdf153830a86_13 e
example : tests check_cdf153830a86_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第二十一条（节选）　在汉江流域建设河岸生态景观，应当保证水质不受污染，
正向行为及其限定核对
-/
def check_119ab8d99c60_21 : Rule :=
  ⟨"在汉江流域建设河岸生态景观，", .duty, none, "保证", "水质不受污染"⟩
theorem rule_119ab8d99c60_21 (e : Evidence) :
    review check_119ab8d99c60_21 e = .fulfilled ∨ review check_119ab8d99c60_21 e = .exercised ∨
      review check_119ab8d99c60_21 e = .prohibited ↔ occurred check_119ab8d99c60_21 e :=
  event_iff check_119ab8d99c60_21 e
example : tests check_119ab8d99c60_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
