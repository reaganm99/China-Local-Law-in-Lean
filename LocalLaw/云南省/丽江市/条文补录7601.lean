import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《丽江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f3601749f096cd505d5
原文节选
第三十一条（节选）　报刊、广播、电视、网络等媒体应当宣传文明行为促进工作，
正向行为及其限定核对
-/
def check_7e89b130f6b0_31 : Rule :=
  ⟨"报刊、广播、电视、网络等媒体", .duty, none, "宣传", "文明行为促进工作"⟩
theorem rule_7e89b130f6b0_31 (e : Evidence) :
    review check_7e89b130f6b0_31 e = .fulfilled ∨ review check_7e89b130f6b0_31 e = .exercised ∨
      review check_7e89b130f6b0_31 e = .prohibited ↔ occurred check_7e89b130f6b0_31 e :=
  event_iff check_7e89b130f6b0_31 e
example : tests check_7e89b130f6b0_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第二十六条（节选）　景区（点）应当严格落实明码标价规定，
正向行为及其限定核对
-/
def check_d62a4ddcdbe3_26 : Rule :=
  ⟨"景区（点）", .duty, (some "严格"), "落实", "明码标价规定"⟩
theorem rule_d62a4ddcdbe3_26 (e : Evidence) :
    review check_d62a4ddcdbe3_26 e = .fulfilled ∨ review check_d62a4ddcdbe3_26 e = .exercised ∨
      review check_d62a4ddcdbe3_26 e = .prohibited ↔ occurred check_d62a4ddcdbe3_26 e :=
  event_iff check_d62a4ddcdbe3_26 e
example : tests check_d62a4ddcdbe3_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《丽江市漾弓江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198981dfd7b0bdc
原文节选
第十条（节选）　市人民政府生态环境主管部门和市、县（区）人民政府其他负有环境保护监督管理职责的部门，应当依法公开漾弓江流域水生态环境信息、完善公众参与程序，
正向行为及其限定核对
-/
def check_05e1837b6982_10 : Rule :=
  ⟨"市人民政府生态环境主管部门和市、县（区）人民政府其他负有环境保护监督管理职责的部门，", .duty, (some "依法"), "公开", "漾弓江流域水生态环境信息、完善公众参与程序"⟩
theorem rule_05e1837b6982_10 (e : Evidence) :
    review check_05e1837b6982_10 e = .fulfilled ∨ review check_05e1837b6982_10 e = .exercised ∨
      review check_05e1837b6982_10 e = .prohibited ↔ occurred check_05e1837b6982_10 e :=
  event_iff check_05e1837b6982_10 e
example : tests check_05e1837b6982_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
