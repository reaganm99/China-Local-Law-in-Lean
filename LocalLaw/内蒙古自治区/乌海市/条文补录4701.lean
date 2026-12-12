import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文节选
第二十条（节选）　市、区人民政府及其有关部门应当组织实施饮用水水源地安全保障达标建设和规范化整治，限期完成保护区内违规建设项目的迁建、拆除或者关闭、退出，确保饮用水安全。
层级履行核对
-/
def check_219fd1f3191a_20 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "组织实施饮用水水源地安全保障达标建设和规范化整治，限期完成保护区内违规建设项目的迁建、拆除或者关闭、退出，确保饮用水安全"⟩
theorem rule_219fd1f3191a_20 (e : Evidence) :
    review check_219fd1f3191a_20 e = .differentLevel ↔
    (e check_219fd1f3191a_20).area = .yes ∧ ∃ k, (e check_219fd1f3191a_20).category = some k ∧
      k ∉ check_219fd1f3191a_20.named := other_level_iff check_219fd1f3191a_20 e
example : tests check_219fd1f3191a_20 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《乌海市矿区环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b84ae4ae7
原文节选
第九条（节选）　市、区人民政府及有关部门应当严格按照国家和自治区绿色矿山标准和规范，统筹指导推进绿色矿山建设，建立政府主导、部门联动、企业主建、社会监督的绿色矿业发展机制，推进矿山企业转型升级。
层级履行核对
-/
def check_57ba10c74ad3_9 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "有关部门"), true, .duty, "严格按照国家和自治区绿色矿山标准和规范，统筹指导推进绿色矿山建设，建立政府主导、部门联动、企业主建、社会监督的绿色矿业发展机制，推进矿山企业转型升级"⟩
theorem rule_57ba10c74ad3_9 (e : Evidence) :
    review check_57ba10c74ad3_9 e = .differentLevel ↔
    (e check_57ba10c74ad3_9).area = .yes ∧ ∃ k, (e check_57ba10c74ad3_9).category = some k ∧
      k ∉ check_57ba10c74ad3_9.named := other_level_iff check_57ba10c74ad3_9 e
example : tests check_57ba10c74ad3_9 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文节选
第四条（节选）　市、区人民政府水行政主管部门负责本行政区域内节约用水监督管理工作，各相关部门按照各自职责做好节约用水相关工作。
层级职责核对
-/
def check_8e3948ef8961_4 : Rule :=
  ⟨"市、区人民政府", [.city, .district], (some "水行政主管部门"), false, .assignment, "本行政区域内节约用水监督管理工作，各相关部门按照各自职责做好节约用水相关工作"⟩
theorem rule_8e3948ef8961_4 (e : Evidence) :
    review check_8e3948ef8961_4 e = .differentLevel ↔
    (e check_8e3948ef8961_4).area = .yes ∧ ∃ k, (e check_8e3948ef8961_4).category = some k ∧
      k ∉ check_8e3948ef8961_4.named := other_level_iff check_8e3948ef8961_4 e
example : tests check_8e3948ef8961_4 =
    [.differentLevel, .assigned, .differentLevel, .differentLevel, .differentLevel, .assigned, .differentLevel, .differentLevel, .assigned, .assigned, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .assigned, .differentBody] := by rfl

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第九条（节选）　区人民政府应当承担城市和农区防洪工程设施的建设和维护；
层级履行核对
-/
def check_913cf19ad073_9 : Rule :=
  ⟨"区人民政府", [.district], none, false, .duty, "承担城市和农区防洪工程设施的建设和维护"⟩
theorem rule_913cf19ad073_9 (e : Evidence) :
    review check_913cf19ad073_9 e = .differentLevel ↔
    (e check_913cf19ad073_9).area = .yes ∧ ∃ k, (e check_913cf19ad073_9).category = some k ∧
      k ∉ check_913cf19ad073_9.named := other_level_iff check_913cf19ad073_9 e
example : tests check_913cf19ad073_9 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
