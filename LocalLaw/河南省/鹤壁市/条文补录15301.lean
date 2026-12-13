import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《鹤壁市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb1a4b6d94d2c
原文节选
第二十三条（节选）　设有自行车道的公园，应当允许未安装动力装置的自行车进入。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5c0c15245c16_23 : Rule :=
  ⟨"设有自行车道的公园，", "本分句依上下文确定的适用主体", "", "允许未安装动力装置的自行车进入", .duty⟩
theorem rule_5c0c15245c16_23 (e : Evidence) :
    review check_5c0c15245c16_23 e = outcome check_5c0c15245c16_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5c0c15245c16_23.context = .yes ∧ e.party check_5c0c15245c16_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5c0c15245c16_23.action = .yes ∧ qualification check_5c0c15245c16_23 e = .yes :=
  review_iff check_5c0c15245c16_23 e
example : tests check_5c0c15245c16_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第十九条（节选）　市、县（区）人民政府生态环境等主管部门应当加强地下水污染防治工作，确保地下水饮用水水源环境安全，实施重点工业行业和城镇生活污染防治，严格控制农业面源污染，推进地下水生态修复。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dbaa281283b3_19 : Rule :=
  ⟨"市、县（区）人民政府生态环境等主管部门", "市、县（区）人民政府生态环境等主管部门", "", "加强地下水污染防治工作，确保地下水饮用水水源环境安全，实施重点工业行业和城镇生活污染防治，严格控制农业面源污染，推进地下水生态修复", .duty⟩
theorem rule_dbaa281283b3_19 (e : Evidence) :
    review check_dbaa281283b3_19 e = outcome check_dbaa281283b3_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_dbaa281283b3_19.context = .yes ∧ e.party check_dbaa281283b3_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dbaa281283b3_19.action = .yes ∧ qualification check_dbaa281283b3_19 e = .yes :=
  review_iff check_dbaa281283b3_19 e
example : tests check_dbaa281283b3_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鹤壁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06c725bc83e02
原文节选
第三十四条（节选）　市、县（区）人民政府及其相关部门应当积极推广缓控释肥新技术，指导农业生产经营者科学合理施用农药、化肥、薄膜等农业投入品，防止农业面源污染，降低大气污染物排放量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1b642e31db52_34 : Rule :=
  ⟨"市、县（区）人民政府及其相关部门", "市、县（区）人民政府及其相关部门", "", "积极推广缓控释肥新技术，指导农业生产经营者科学合理施用农药、化肥、薄膜等农业投入品，防止农业面源污染，降低大气污染物排放量", .duty⟩
theorem rule_1b642e31db52_34 (e : Evidence) :
    review check_1b642e31db52_34 e = outcome check_1b642e31db52_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_1b642e31db52_34.context = .yes ∧ e.party check_1b642e31db52_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1b642e31db52_34.action = .yes ∧ qualification check_1b642e31db52_34 e = .yes :=
  review_iff check_1b642e31db52_34 e
example : tests check_1b642e31db52_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鹤壁市循环经济生态城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2935c545d6
原文节选
第二十一条（节选）　市、县（区）人民政府应当支持开发利用太阳能、风能、生物质能等绿色能源。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_815670e9a2aa_21 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "支持开发利用太阳能、风能、生物质能等绿色能源", .duty⟩
theorem rule_815670e9a2aa_21 (e : Evidence) :
    review check_815670e9a2aa_21 e = outcome check_815670e9a2aa_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_815670e9a2aa_21.context = .yes ∧ e.party check_815670e9a2aa_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_815670e9a2aa_21.action = .yes ∧ qualification check_815670e9a2aa_21 e = .yes :=
  review_iff check_815670e9a2aa_21 e
example : tests check_815670e9a2aa_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第十六条（节选）　市、县、区人民政府及其有关部门应当选优配齐服务管家、法律服务专员、警务服务专员、首席金融服务专员、营商环境监督员组成的“五位一体”服务专员，强化服务力量，为民营企业提供精准、高效服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ca5b4197d59e_16 : Rule :=
  ⟨"市、县、区人民政府及其有关部门", "市、县、区人民政府及其有关部门", "", "选优配齐服务管家、法律服务专员、警务服务专员、首席金融服务专员、营商环境监督员组成的“五位一体”服务专员，强化服务力量，为民营企业提供精准、高效服务", .duty⟩
theorem rule_ca5b4197d59e_16 (e : Evidence) :
    review check_ca5b4197d59e_16 e = outcome check_ca5b4197d59e_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_ca5b4197d59e_16.context = .yes ∧ e.party check_ca5b4197d59e_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ca5b4197d59e_16.action = .yes ∧ qualification check_ca5b4197d59e_16 e = .yes :=
  review_iff check_ca5b4197d59e_16 e
example : tests check_ca5b4197d59e_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
