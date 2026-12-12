import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第十九条（节选）　楼层、朝向等修正系数由市主管部门制定，报市房屋和物业管理委员会批准后公布执行。
报批后两项程序核对
-/
def check_7257f4aa1490_19 : Rule := ⟨"楼层、朝向等修正系数由市主管部门制定，", "报", "市房屋和物业管理委员会", .approval, .publish, some .execute⟩
theorem rule_7257f4aa1490_19 (e : Evidence) : review check_7257f4aa1490_19 e = .met ↔ inOrder check_7257f4aa1490_19 e :=
  ordered_iff check_7257f4aa1490_19 e
example : tests check_7257f4aa1490_19 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第二十五条（节选）　本章规定的收入线标准、财产限额、住房保障面积标准和货币补贴标准，由市主管部门会同民政、财政、人力资源保障、生态环境、统计等相关部门，每年根据本市居民收入水平、家庭财产状况、住房状况以及政府财政承受能力、住房市场发展状况等因素划定，报市人民政府批准后公布执行。
报批后两项程序核对
-/
def check_7257f4aa1490_25 : Rule := ⟨"本章规定的收入线标准、财产限额、住房保障面积标准和货币补贴标准，由市主管部门会同民政、财政、人力资源保障、生态环境、统计等相关部门，每年根据本市居民收入水平、家庭财产状况、住房状况以及政府财政承受能力、住房市场发展状况等因素划定，", "报", "市人民政府", .approval, .publish, some .execute⟩
theorem rule_7257f4aa1490_25 (e : Evidence) : review check_7257f4aa1490_25 e = .met ↔ inOrder check_7257f4aa1490_25 e :=
  ordered_iff check_7257f4aa1490_25 e
example : tests check_7257f4aa1490_25 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第三十九条（节选）　市政府价格主管部门会同监管部门负责制定公用事业价格方案，报市政府批准后执行。
报批后单项程序核对
-/
def check_0549520b35d8_39 : Rule := ⟨"市政府价格主管部门会同监管部门负责制定公用事业价格方案，", "报", "市政府", .approval, .execute, none⟩
theorem rule_0549520b35d8_39 (e : Evidence) : review check_0549520b35d8_39 e = .met ↔ inOrder check_0549520b35d8_39 e :=
  ordered_iff check_0549520b35d8_39 e
example : tests check_0549520b35d8_39 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第十条（节选）　居民生活用水定额由市水务主管部门根据节约用水规划和全市水资源以及用水状况编制，报市人民政府批准后公布执行。
报批后两项程序核对
-/
def check_cbe905faf8ac_10 : Rule := ⟨"居民生活用水定额由市水务主管部门根据节约用水规划和全市水资源以及用水状况编制，", "报", "市人民政府", .approval, .publish, some .execute⟩
theorem rule_cbe905faf8ac_10 (e : Evidence) : review check_cbe905faf8ac_10 e = .met ↔ inOrder check_cbe905faf8ac_10 e :=
  ordered_iff check_cbe905faf8ac_10 e
example : tests check_cbe905faf8ac_10 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第十一条（节选）　尚未制定标准的，市水务主管部门应当会同市市场监管部门以及有关行业主管部门编制行业用水定额，报市人民政府批准后公布执行。
报批后两项程序核对
-/
def check_cbe905faf8ac_11 : Rule := ⟨"尚未制定标准的，市水务主管部门应当会同市市场监管部门以及有关行业主管部门编制行业用水定额，", "报", "市人民政府", .approval, .publish, some .execute⟩
theorem rule_cbe905faf8ac_11 (e : Evidence) : review check_cbe905faf8ac_11 e = .met ↔ inOrder check_cbe905faf8ac_11 e :=
  ordered_iff check_cbe905faf8ac_11 e
example : tests check_cbe905faf8ac_11 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
