import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第九条（节选）　市人民代表大会会议举行前，市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院应当通过多种形式征求代表对工作报告的意见。
事前履责分支核对
-/
def check_e0cec71978f7_9 : Rule := ⟨"市人民代表大会会议举行前", .before, "市人民代表大会常务委员会、市人民政府、市中级人民法院、市人民检察院", .duty, "通过多种形式征求代表对工作报告的意见"⟩
theorem rule_e0cec71978f7_9 (e : Evidence) :
    favorable (review check_e0cec71978f7_9 e) ↔ supported check_e0cec71978f7_9 e :=
  review_iff check_e0cec71978f7_9 e
example : tests check_e0cec71978f7_9 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《吐鲁番市大风灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd402a71007ed
原文节选
第十五条（节选）　造成严重灾害的大风天气结束后，市、区（县）人民政府应当组织气象主管机构以及住房和城乡建设、交通运输、民政等部门，对预报预警、应急响应和救援保障等方面进行分析总结，制定改进措施。
事后履责分支核对
-/
def check_afc1b4cfc2f7_15 : Rule := ⟨"造成严重灾害的大风天气结束后", .after, "市、区（县）人民政府", .duty, "组织气象主管机构以及住房和城乡建设、交通运输、民政等部门，对预报预警、应急响应和救援保障等方面进行分析总结，制定改进措施"⟩
theorem rule_afc1b4cfc2f7_15 (e : Evidence) :
    favorable (review check_afc1b4cfc2f7_15 e) ↔ supported check_afc1b4cfc2f7_15 e :=
  review_iff check_afc1b4cfc2f7_15 e
example : tests check_afc1b4cfc2f7_15 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
