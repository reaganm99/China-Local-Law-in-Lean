import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《邵阳市地方特色食品传承与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ea10d02a3d
原文节选
第十六条（节选）　市、县（市、区）人民政府市场监督管理部门应当指导、督促生产经营者建立地方特色食品质量安全追溯体系。
层级履行核对
-/
def check_94c339873187_16 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], (some "市场监督管理部门"), false, .duty, "指导、督促生产经营者建立地方特色食品质量安全追溯体系"⟩
theorem rule_94c339873187_16 (e : Evidence) :
    review check_94c339873187_16 e = .differentLevel ↔
    (e check_94c339873187_16).area = .yes ∧ ∃ k, (e check_94c339873187_16).category = some k ∧
      k ∉ check_94c339873187_16.named := other_level_iff check_94c339873187_16 e
example : tests check_94c339873187_16 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第十九条（节选）　市、县（市）人民政府应当在永久保护绿地区域设置显著标识，注明永久保护绿地名称、界址、确定时间、管理责任单位等内容。
层级履行核对
-/
def check_20e99a3c1324_19 : Rule :=
  ⟨"市、县（市）人民政府", [.city, .county, .countyCity], none, false, .duty, "在永久保护绿地区域设置显著标识，注明永久保护绿地名称、界址、确定时间、管理责任单位等内容"⟩
theorem rule_20e99a3c1324_19 (e : Evidence) :
    review check_20e99a3c1324_19 e = .differentLevel ↔
    (e check_20e99a3c1324_19).area = .yes ∧ ∃ k, (e check_20e99a3c1324_19).category = some k ∧
      k ∉ check_20e99a3c1324_19.named := other_level_iff check_20e99a3c1324_19 e
example : tests check_20e99a3c1324_19 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9c33800056c
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当整合公共服务资源，建立和完善文明行为实践组织体系，在市、县（市、区）、乡镇（街道）、村（社区）建立新时代文明实践中心（所、站），通过市民学校、道德讲堂等，开展社会主义核心价值观、中华优秀传统文化、社会公德、职业道德、家庭美德、个人品德以及法律法规等宣传教育工作。
层级履行核对
-/
def check_e495f8387536_22 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "整合公共服务资源，建立和完善文明行为实践组织体系，在市、县（市、区）、乡镇（街道）、村（社区）建立新时代文明实践中心（所、站），通过市民学校、道德讲堂等，开展社会主义核心价值观、中华优秀传统文化、社会公德、职业道德、家庭美德、个人品德以及法律法规等宣传教育工作"⟩
theorem rule_e495f8387536_22 (e : Evidence) :
    review check_e495f8387536_22 e = .differentLevel ↔
    (e check_e495f8387536_22).area = .yes ∧ ∃ k, (e check_e495f8387536_22).category = some k ∧
      k ∉ check_e495f8387536_22.named := other_level_iff check_e495f8387536_22 e
example : tests check_e495f8387536_22 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第十三条（节选）　乡镇人民政府可以根据村民意愿，在编制村庄规划时，设置农村村（组）住房集中建设点，鼓励村民采取适度集中连片、多户联建等办法建房，集约节约用地。
层级权限核对
-/
def check_d61771679628_13 : Rule :=
  ⟨"乡镇人民政府", [.township, .town], none, false, .power, "根据村民意愿，在编制村庄规划时，设置农村村（组）住房集中建设点，鼓励村民采取适度集中连片、多户联建等办法建房，集约节约用地"⟩
theorem rule_d61771679628_13 (e : Evidence) :
    review check_d61771679628_13 e = .differentLevel ↔
    (e check_d61771679628_13).area = .yes ∧ ∃ k, (e check_d61771679628_13).category = some k ∧
      k ∉ check_d61771679628_13.named := other_level_iff check_d61771679628_13 e
example : tests check_d61771679628_13 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .empowered, .empowered, .empowered, .empowered, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .empowered, .differentBody, .pending] := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第二十四条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当指导乡镇人民政府加强对村民建房施工质量和安全情况的监督管理。
层级履行核对
-/
def check_d61771679628_24 : Rule :=
  ⟨"县（市、区）人民政府", [.countyCity, .county, .district], (some "住房和城乡建设主管部门"), false, .duty, "指导乡镇人民政府加强对村民建房施工质量和安全情况的监督管理"⟩
theorem rule_d61771679628_24 (e : Evidence) :
    review check_d61771679628_24 e = .differentLevel ↔
    (e check_d61771679628_24).area = .yes ∧ ∃ k, (e check_d61771679628_24).category = some k ∧
      k ∉ check_d61771679628_24.named := other_level_iff check_d61771679628_24 e
example : tests check_d61771679628_24 =
    [.differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《邵阳市村庄规划和村民建房管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f9b88784054e
原文节选
第二十八条（节选）　乡镇人民政府应当整合村民建房规划许可和用地审批服务流程，推行一件事一次办，一张表格、一次申请、一同审批、一并发证；
层级履行核对
-/
def check_d61771679628_28 : Rule :=
  ⟨"乡镇人民政府", [.township, .town], none, false, .duty, "整合村民建房规划许可和用地审批服务流程，推行一件事一次办，一张表格、一次申请、一同审批、一并发证"⟩
theorem rule_d61771679628_28 (e : Evidence) :
    review check_d61771679628_28 e = .differentLevel ↔
    (e check_d61771679628_28).area = .yes ∧ ∃ k, (e check_d61771679628_28).category = some k ∧
      k ∉ check_d61771679628_28.named := other_level_iff check_d61771679628_28 e
example : tests check_d61771679628_28 =
    [.differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第七条（节选）　市、县（市、区）人民政府应当运用网络技术和科技手段，在排污口、大坝以及行政区划交界断面等场所设置视频监控、遥感监测等设备，提高监管能力，促进资江流域精细化管理。
层级履行核对
-/
def check_35b2af2797c6_7 : Rule :=
  ⟨"市、县（市、区）人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "运用网络技术和科技手段，在排污口、大坝以及行政区划交界断面等场所设置视频监控、遥感监测等设备，提高监管能力，促进资江流域精细化管理"⟩
theorem rule_35b2af2797c6_7 (e : Evidence) :
    review check_35b2af2797c6_7 e = .differentLevel ↔
    (e check_35b2af2797c6_7).area = .yes ∧ ∃ k, (e check_35b2af2797c6_7).category = some k ∧
      k ∉ check_35b2af2797c6_7.named := other_level_iff check_35b2af2797c6_7 e
example : tests check_35b2af2797c6_7 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
