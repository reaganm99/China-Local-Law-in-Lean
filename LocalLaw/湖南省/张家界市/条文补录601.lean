import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第十四条（节选）　投资主管部门审批景区等重大旅游建设项目时，应当告知旅游主管部门；
分句条件义务
-/
def check_3511dabcf897_14 : Branch := ⟨.d, "投资主管部门审批景区等重大旅游建设项目时", "", "告知旅游主管部门", ""⟩
theorem rule_3511dabcf897_14 (e) :
    evaluate check_3511dabcf897_14 e = .opposed ↔ Violated check_3511dabcf897_14 e :=
  conflict_iff _ _
example : tests check_3511dabcf897_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张家界市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016855fef9b30e1b
原文节选
第二十四条（节选）　对权利人的合法权益造成损害的，应当依法赔偿。
分句条件义务
-/
def check_3511dabcf897_24 : Branch := ⟨.d, "对权利人的合法权益造成损害的", "", "依法赔偿", ""⟩
theorem rule_3511dabcf897_24 (e) :
    evaluate check_3511dabcf897_24 e = .opposed ↔ Violated check_3511dabcf897_24 e :=
  conflict_iff _ _
example : tests check_3511dabcf897_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《张家界市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
原文节选
第十二条（节选）　建设公共停车场和公共建筑配建的专用停车场时，应当同步配建停车场信息管理系统，并接入全市智慧停车公共服务系统。
条件下的两项义务
-/
def check_ccf69c6c2aaf_12 : Branch := ⟨.dd, "建设公共停车场和公共建筑配建的专用停车场时", "", "同步配建停车场信息管理系统", "接入全市智慧停车公共服务系统"⟩
theorem rule_ccf69c6c2aaf_12 (e) :
    evaluate check_ccf69c6c2aaf_12 e = .opposed ↔ Violated check_ccf69c6c2aaf_12 e :=
  conflict_iff _ _
example : tests check_ccf69c6c2aaf_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
