import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第四十一条（节选）　征收范围内，以产权户为单位，被征收房屋建筑面积总和与土地使用权面积比值小于一的，对土地使用权面积大于建筑面积总和部分，应当根据土地供应方式、土地性质、土地用途、地理位置、规划容积率等因素进行评估并依法给予补偿。
明示并列义务同案核对
-/
def check_5ece454ddfa6_41 : Rule :=
  ⟨"征收范围内，以产权户为单位，被征收房屋建筑面积总和与土地使用权面积比值小于一的，对土地使用权面积大于建筑面积总和部分，应当", "根据土地供应方式、土地性质、土地用途、地理位置、规划容积率等因素进行评估", "依法给予补偿"⟩
theorem rule_5ece454ddfa6_41 (e : Evidence) :
    review check_5ece454ddfa6_41 e = .both ↔ e.scope = .yes ∧ e.record check_5ece454ddfa6_41.first = .yes ∧
    e.record check_5ece454ddfa6_41.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_5ece454ddfa6_41 e
example : tests check_5ece454ddfa6_41 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《重庆市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c45e6c22f5a22
原文节选
第四十七条（节选）　代表出席本级人民代表大会会议和在闭会期间参加统一组织和安排的视察、专题调研、执法检查，应邀列席会议，联系选民或者联系人民群众等代表履职活动，代表所在单位必须给予时间保障，并按照正常出勤对待，
明示并列义务同案核对
-/
def check_a75e051f3c19_47 : Rule :=
  ⟨"代表出席本级人民代表大会会议和在闭会期间参加统一组织和安排的视察、专题调研、执法检查，应邀列席会议，联系选民或者联系人民群众等代表履职活动，代表所在单位必须", "给予时间保障", "按照正常出勤对待"⟩
theorem rule_a75e051f3c19_47 (e : Evidence) :
    review check_a75e051f3c19_47 e = .both ↔ e.scope = .yes ∧ e.record check_a75e051f3c19_47.first = .yes ∧
    e.record check_a75e051f3c19_47.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_a75e051f3c19_47 e
example : tests check_a75e051f3c19_47 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《重庆市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199cd24006a5047
原文节选
第三十一条（节选）　志愿服务经费应当专款专用，并依法接受有关部门、志愿者、捐赠人和社会的监督，
明示并列义务同案核对
-/
def check_b0e86174e2ee_31 : Rule :=
  ⟨"志愿服务经费应当", "专款专用", "依法接受有关部门、志愿者、捐赠人和社会的监督"⟩
theorem rule_b0e86174e2ee_31 (e : Evidence) :
    review check_b0e86174e2ee_31 e = .both ↔ e.scope = .yes ∧ e.record check_b0e86174e2ee_31.first = .yes ∧
    e.record check_b0e86174e2ee_31.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_b0e86174e2ee_31 e
example : tests check_b0e86174e2ee_31 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
