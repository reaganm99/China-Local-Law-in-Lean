import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《云南省丽江古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c38e6a046f
原文节选
第十一条（节选）　丽江古城的民居根据其保护价值由丽江古城保护管理机构划分为重点保护民居、保护民居和一般民居，并采取相应保护措施，对其保护、修复应当按照有关规定给予所有权人补助。
明示办理依据核对
-/
def check_94c6a4fb732b_11 : Rule :=
  ⟨"丽江古城的民居根据其保护价值由丽江古城保护管理机构划分为重点保护民居、保护民居和一般民居，并采取相应保护措施，对其保护、修复应当", false, "按照有关规定", "给予所有权人补助", .rules, false⟩
theorem rule_94c6a4fb732b_11 (e : Evidence) :
    review check_94c6a4fb732b_11 e = .met ↔ observed check_94c6a4fb732b_11 e :=
  met_iff check_94c6a4fb732b_11 e
example : tests check_94c6a4fb732b_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第二十一条（节选）　钢铁、有色金属、建材、石油、炼焦、化工、铁合金、火电等工业企业以及燃煤锅炉使用单位应当按照规定配套建设、使用和维护除尘、脱硫、脱硝等装置。
明示办理依据核对
-/
def check_7174976d2d29_21 : Rule :=
  ⟨"钢铁、有色金属、建材、石油、炼焦、化工、铁合金、火电等工业企业以及燃煤锅炉使用单位应当", false, "按照规定", "配套建设、使用和维护除尘、脱硫、脱硝等装置", .rules, false⟩
theorem rule_7174976d2d29_21 (e : Evidence) :
    review check_7174976d2d29_21 e = .met ↔ observed check_7174976d2d29_21 e :=
  met_iff check_7174976d2d29_21 e
example : tests check_7174976d2d29_21 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第七条（节选）　从事建筑工程勘察、设计、施工、监理、造价咨询的单位应当按规定取得相应的资质证书。
明示办理依据核对
-/
def check_5ef6de54a6c4_7 : Rule :=
  ⟨"从事建筑工程勘察、设计、施工、监理、造价咨询的单位应当", false, "按规定", "取得相应的资质证书", .rules, false⟩
theorem rule_5ef6de54a6c4_7 (e : Evidence) :
    review check_5ef6de54a6c4_7 e = .met ↔ observed check_5ef6de54a6c4_7 e :=
  met_iff check_5ef6de54a6c4_7 e
example : tests check_5ef6de54a6c4_7 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第二十二条（节选）　勘察、设计单位应当按有关规定向所设计的建设工程的施工现场派驻设计代表。
明示办理依据核对
-/
def check_4b13c7f8c6f2_22 : Rule :=
  ⟨"勘察、设计单位应当", false, "按有关规定", "向所设计的建设工程的施工现场派驻设计代表", .rules, false⟩
theorem rule_4b13c7f8c6f2_22 (e : Evidence) :
    review check_4b13c7f8c6f2_22 e = .met ↔ observed check_4b13c7f8c6f2_22 e :=
  met_iff check_4b13c7f8c6f2_22 e
example : tests check_4b13c7f8c6f2_22 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第二十五条（节选）　各技术经营机构及技术合同登记机构，应当按有关规定向技术市场主管部门及时、准确地提供统计资料。
明示办理依据核对
-/
def check_082ac1a05497_25 : Rule :=
  ⟨"各技术经营机构及技术合同登记机构，应当", false, "按有关规定", "向技术市场主管部门及时、准确地提供统计资料", .rules, false⟩
theorem rule_082ac1a05497_25 (e : Evidence) :
    review check_082ac1a05497_25 e = .met ↔ observed check_082ac1a05497_25 e :=
  met_iff check_082ac1a05497_25 e
example : tests check_082ac1a05497_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《云南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f3c509ca
原文节选
第四十条（节选）　具有固定经营场所的集邮票品经营单位或者个人，应当按照规定到邮政管理机构备案。
明示办理依据核对
-/
def check_5332dcce0624_40 : Rule :=
  ⟨"具有固定经营场所的集邮票品经营单位或者个人，应当", false, "按照规定", "到邮政管理机构备案", .rules, false⟩
theorem rule_5332dcce0624_40 (e : Evidence) :
    review check_5332dcce0624_40 e = .met ↔ observed check_5332dcce0624_40 e :=
  met_iff check_5332dcce0624_40 e
example : tests check_5332dcce0624_40 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
