import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第十四条（节选）　应当有适当数量的妇女代表，并逐步提高妇女代表的比例。
明示并列义务同案核对
-/
def check_0c99e12c1a6d_14 : Rule :=
  ⟨"应当", "有适当数量的妇女代表", "逐步提高妇女代表的比例"⟩
theorem rule_0c99e12c1a6d_14 (e : Evidence) :
    review check_0c99e12c1a6d_14 e = .both ↔ e.scope = .yes ∧ e.record check_0c99e12c1a6d_14.first = .yes ∧
    e.record check_0c99e12c1a6d_14.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_0c99e12c1a6d_14 e
example : tests check_0c99e12c1a6d_14 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《海南省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f8d37081454d
原文节选
第二十二条（节选）　价格主管部门制定或者调整供水价格，应当依法开展成本监审、组织听证并向社会公布水价构成。
明示并列义务同案核对
-/
def check_f50b929bac03_22 : Rule :=
  ⟨"价格主管部门制定或者调整供水价格，应当", "依法开展成本监审、组织听证", "向社会公布水价构成"⟩
theorem rule_f50b929bac03_22 (e : Evidence) :
    review check_f50b929bac03_22 e = .both ↔ e.scope = .yes ∧ e.record check_f50b929bac03_22.first = .yes ∧
    e.record check_f50b929bac03_22.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_f50b929bac03_22 e
example : tests check_f50b929bac03_22 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第三十条（节选）　道路保洁应当采用低尘作业道路机械化清扫、洒水、喷雾等措施，并根据道路扬尘控制实际情况，
明示并列义务同案核对
-/
def check_2d7c3fc23df0_30 : Rule :=
  ⟨"道路保洁应当", "采用低尘作业道路机械化清扫、洒水、喷雾等措施", "根据道路扬尘控制实际情况"⟩
theorem rule_2d7c3fc23df0_30 (e : Evidence) :
    review check_2d7c3fc23df0_30 e = .both ↔ e.scope = .yes ∧ e.record check_2d7c3fc23df0_30.first = .yes ∧
    e.record check_2d7c3fc23df0_30.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_2d7c3fc23df0_30 e
example : tests check_2d7c3fc23df0_30 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第十五条（节选）　未成年人的父母或者其他监护人为未成年人选择校外托管机构提供照护服务的，应当选择依法登记、管理规范的校外托管机构，并实地查看校外托管机构的管理状况，
明示并列义务同案核对
-/
def check_99cf8c9b3150_15 : Rule :=
  ⟨"未成年人的父母或者其他监护人为未成年人选择校外托管机构提供照护服务的，应当", "选择依法登记、管理规范的校外托管机构", "实地查看校外托管机构的管理状况"⟩
theorem rule_99cf8c9b3150_15 (e : Evidence) :
    review check_99cf8c9b3150_15 e = .both ↔ e.scope = .yes ∧ e.record check_99cf8c9b3150_15.first = .yes ∧
    e.record check_99cf8c9b3150_15.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_99cf8c9b3150_15 e
example : tests check_99cf8c9b3150_15 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第十八条（节选）　定量包装商品，包装者必须在包装物的显著位置正确、清晰地标明商品的净含量，并注明生产厂家及厂址，
明示并列义务同案核对
-/
def check_80853f44d315_18 : Rule :=
  ⟨"定量包装商品，包装者必须", "在包装物的显著位置正确、清晰地标明商品的净含量", "注明生产厂家及厂址"⟩
theorem rule_80853f44d315_18 (e : Evidence) :
    review check_80853f44d315_18 e = .both ↔ e.scope = .yes ∧ e.record check_80853f44d315_18.first = .yes ∧
    e.record check_80853f44d315_18.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_80853f44d315_18 e
example : tests check_80853f44d315_18 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
