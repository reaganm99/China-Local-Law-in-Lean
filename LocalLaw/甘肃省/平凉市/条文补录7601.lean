import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第六条（节选）　立法所需经费，应当列入本级财政预算。
正向行为及其限定核对
-/
def check_3b295c1678ae_6 : Rule :=
  ⟨"立法所需经费，", .duty, none, "列入", "本级财政预算"⟩
theorem rule_3b295c1678ae_6 (e : Evidence) :
    review check_3b295c1678ae_6 e = .fulfilled ∨ review check_3b295c1678ae_6 e = .exercised ∨
      review check_3b295c1678ae_6 e = .prohibited ↔ occurred check_3b295c1678ae_6 e :=
  event_iff check_3b295c1678ae_6 e
example : tests check_3b295c1678ae_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第七条（节选）　全社会应当共同促进文明行为的养成和践行。
正向行为及其限定核对
-/
def check_b9227ab85a19_7 : Rule :=
  ⟨"全社会", .duty, (some "共同"), "促进", "文明行为的养成和践行"⟩
theorem rule_b9227ab85a19_7 (e : Evidence) :
    review check_b9227ab85a19_7 e = .fulfilled ∨ review check_b9227ab85a19_7 e = .exercised ∨
      review check_b9227ab85a19_7 e = .prohibited ↔ occurred check_b9227ab85a19_7 e :=
  event_iff check_b9227ab85a19_7 e
example : tests check_b9227ab85a19_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《平凉市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199273598d560c2
原文节选
第二十九条（节选）　住宅小区停车服务付费可以采取包月、包季或者包年的方式。
可选行为及其限定核对
-/
def check_32af51031136_29 : Rule :=
  ⟨"住宅小区停车服务付费", .option, none, "采取", "包月、包季或者包年的方式"⟩
theorem rule_32af51031136_29 (e : Evidence) :
    review check_32af51031136_29 e = .fulfilled ∨ review check_32af51031136_29 e = .exercised ∨
      review check_32af51031136_29 e = .prohibited ↔ occurred check_32af51031136_29 e :=
  event_iff check_32af51031136_29 e
example : tests check_32af51031136_29 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《平凉市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bd61fa0e41666
原文节选
第十七条（节选）　建设单位应当全面落实海绵城市建设要求，
正向行为及其限定核对
-/
def check_472b7fc01d59_17 : Rule :=
  ⟨"建设单位", .duty, (some "全面"), "落实", "海绵城市建设要求"⟩
theorem rule_472b7fc01d59_17 (e : Evidence) :
    review check_472b7fc01d59_17 e = .fulfilled ∨ review check_472b7fc01d59_17 e = .exercised ∨
      review check_472b7fc01d59_17 e = .prohibited ↔ occurred check_472b7fc01d59_17 e :=
  event_iff check_472b7fc01d59_17 e
example : tests check_472b7fc01d59_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
