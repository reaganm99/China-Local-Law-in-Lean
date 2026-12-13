import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《昌吉回族自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801815c3441e603bc
原文节选
第四十五条（节选）　县（市）人民政府应当完善自驾游体系建设，
正向行为及其限定核对
-/
def check_a4761baa7bf7_45 : Rule :=
  ⟨"县（市）人民政府", .duty, none, "完善", "自驾游体系建设"⟩
theorem rule_a4761baa7bf7_45 (e : Evidence) :
    review check_a4761baa7bf7_45 e = .fulfilled ∨ review check_a4761baa7bf7_45 e = .exercised ∨
      review check_a4761baa7bf7_45 e = .prohibited ↔ occurred check_a4761baa7bf7_45 e :=
  event_iff check_a4761baa7bf7_45 e
example : tests check_a4761baa7bf7_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昌吉回族自治州城乡人居环境绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc68a75920ff
原文节选
第十条（节选）　州、县（市）人民政府应当组织自然资源、林业和草原、城市绿化、农业农村、发展改革、工业信息化等部门，
正向行为及其限定核对
-/
def check_858cca8d8c7f_10 : Rule :=
  ⟨"州、县（市）人民政府", .duty, none, "组织", "自然资源、林业和草原、城市绿化、农业农村、发展改革、工业信息化等部门"⟩
theorem rule_858cca8d8c7f_10 (e : Evidence) :
    review check_858cca8d8c7f_10 e = .fulfilled ∨ review check_858cca8d8c7f_10 e = .exercised ∨
      review check_858cca8d8c7f_10 e = .prohibited ↔ occurred check_858cca8d8c7f_10 e :=
  event_iff check_858cca8d8c7f_10 e
example : tests check_858cca8d8c7f_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《昌吉回族自治州煤矿安全智能化建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155ae984d0ab6
原文节选
第十一条（节选）　州、县（市）人民政府，准东经济技术开发区管委会可以设立专项资金，
可选行为及其限定核对
-/
def check_72517a167d62_11 : Rule :=
  ⟨"州、县（市）人民政府，准东经济技术开发区管委会", .option, none, "设立", "专项资金"⟩
theorem rule_72517a167d62_11 (e : Evidence) :
    review check_72517a167d62_11 e = .fulfilled ∨ review check_72517a167d62_11 e = .exercised ∨
      review check_72517a167d62_11 e = .prohibited ↔ occurred check_72517a167d62_11 e :=
  event_iff check_72517a167d62_11 e
example : tests check_72517a167d62_11 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
