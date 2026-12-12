import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第二十二条（节选）　全部或者部分使用国有资金投资或者国家融资的建设项目的绿化工程，应当按照规定实行招投标和施工监理制。
明示办理依据核对
-/
def check_9068056a7dfd_22 : Rule :=
  ⟨"全部或者部分使用国有资金投资或者国家融资的建设项目的绿化工程，应当", false, "按照规定", "实行招投标和施工监理制", .rules, false⟩
theorem rule_9068056a7dfd_22 (e : Evidence) :
    review check_9068056a7dfd_22 e = .met ↔ observed check_9068056a7dfd_22 e :=
  met_iff check_9068056a7dfd_22 e
example : tests check_9068056a7dfd_22 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第二十六条（节选）　新建住宅建设项目整体竣工验收之日起三个月内，建设单位应当按照有关规定将物业管理区域内的供水、供电、供气、通讯等设施设备向相关专业经营单位移交。
明示办理依据核对
-/
def check_d9b6de488bcc_26 : Rule :=
  ⟨"新建住宅建设项目整体竣工验收之日起三个月内，建设单位应当", false, "按照有关规定", "将物业管理区域内的供水、供电、供气、通讯等设施设备向相关专业经营单位移交", .rules, false⟩
theorem rule_d9b6de488bcc_26 (e : Evidence) :
    review check_d9b6de488bcc_26 e = .met ↔ observed check_d9b6de488bcc_26 e :=
  met_iff check_d9b6de488bcc_26 e
example : tests check_d9b6de488bcc_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
