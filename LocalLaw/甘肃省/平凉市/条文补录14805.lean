import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《平凉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01852d7b4c993111
原文节选
第三十六条（节选）　犬只留检所对依法登记的走失犬只，应当通知养犬人在七个工作日内认领，
正向行为及其限定核对
-/
def check_30107d6f4044_36 : Rule :=
  ⟨"犬只留检所对依法登记的走失犬只，", .duty, none, "通知", "养犬人在七个工作日内认领"⟩
theorem rule_30107d6f4044_36 (e : Evidence) :
    review check_30107d6f4044_36 e = .fulfilled ∨ review check_30107d6f4044_36 e = .exercised ∨
      review check_30107d6f4044_36 e = .prohibited ↔ occurred check_30107d6f4044_36 e :=
  event_iff check_30107d6f4044_36 e
example : tests check_30107d6f4044_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第九条（节选）　在市人民代表大会闭会期间，市人民代表大会常务委员会对市人民代表大会制定的地方性法规可以进行部分补充和修改，
可选行为及其限定核对
-/
def check_3b295c1678ae_9 : Rule :=
  ⟨"在市人民代表大会闭会期间，市人民代表大会常务委员会对市人民代表大会制定的地方性法规", .option, none, "进行", "部分补充和修改"⟩
theorem rule_3b295c1678ae_9 (e : Evidence) :
    review check_3b295c1678ae_9 e = .fulfilled ∨ review check_3b295c1678ae_9 e = .exercised ∨
      review check_3b295c1678ae_9 e = .prohibited ↔ occurred check_3b295c1678ae_9 e :=
  event_iff check_3b295c1678ae_9 e
example : tests check_3b295c1678ae_9 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
