import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《七台河市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894cbbf3432742
原文节选
第六条（节选）　鼓励单位和个人以捐资、认建、认养、植树纪念等形式参与城市绿化的建设和养护工作。
鼓励事项
-/
def check_3394170469fc_6 : Rule := ⟨.encourage, "", none, "单位和个人以捐资、认建、认养、植树纪念等形式参与城市绿化的建设和养护工作"⟩
theorem rule_3394170469fc_6 (e : Evidence) (c : Claim) :
    review check_3394170469fc_6 e c = .matchesText ↔ applies check_3394170469fc_6 e c :=
  matches_iff check_3394170469fc_6 e c
example : tests check_3394170469fc_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文节选
第十一条（节选）　鼓励建设单位将建筑垃圾减量化目标和措施纳入招标文件、合同文本。
鼓励事项
-/
def check_0404b09ee550_11 : Rule := ⟨.encourage, "", none, "建设单位将建筑垃圾减量化目标和措施纳入招标文件、合同文本"⟩
theorem rule_0404b09ee550_11 (e : Evidence) (c : Claim) :
    review check_0404b09ee550_11 e c = .matchesText ↔ applies check_0404b09ee550_11 e c :=
  matches_iff check_0404b09ee550_11 e c
example : tests check_0404b09ee550_11 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《七台河市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfee617204f2
原文节选
第二十五条（节选）　鼓励使用财政资金的工程建设项目和国有资金占控股或主导地位的工程建设项目使用建筑垃圾资源化利用产品。
鼓励事项
-/
def check_0404b09ee550_25 : Rule := ⟨.encourage, "", none, "使用财政资金的工程建设项目和国有资金占控股或主导地位的工程建设项目使用建筑垃圾资源化利用产品"⟩
theorem rule_0404b09ee550_25 (e : Evidence) (c : Claim) :
    review check_0404b09ee550_25 e c = .matchesText ↔ applies check_0404b09ee550_25 e c :=
  matches_iff check_0404b09ee550_25 e c
example : tests check_0404b09ee550_25 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第二十条（节选）　鼓励临街单位为环卫工人和其他户外工作人员等提供饮水、避雨、取暖、如厕等爱心服务。
鼓励事项
-/
def check_eeaafe91fb3f_20 : Rule := ⟨.encourage, "", none, "临街单位为环卫工人和其他户外工作人员等提供饮水、避雨、取暖、如厕等爱心服务"⟩
theorem rule_eeaafe91fb3f_20 (e : Evidence) (c : Claim) :
    review check_eeaafe91fb3f_20 e c = .matchesText ↔ applies check_eeaafe91fb3f_20 e c :=
  matches_iff check_eeaafe91fb3f_20 e c
example : tests check_eeaafe91fb3f_20 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第二十一条（节选）　鼓励火车站、汽车站、医疗机构、大型商场等公共场所设立母婴室等便利设施。
鼓励事项
-/
def check_eeaafe91fb3f_21 : Rule := ⟨.encourage, "", none, "火车站、汽车站、医疗机构、大型商场等公共场所设立母婴室等便利设施"⟩
theorem rule_eeaafe91fb3f_21 (e : Evidence) (c : Claim) :
    review check_eeaafe91fb3f_21 e c = .matchesText ↔ applies check_eeaafe91fb3f_21 e c :=
  matches_iff check_eeaafe91fb3f_21 e c
example : tests check_eeaafe91fb3f_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《七台河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177052f97731f4f
原文节选
第二十三条（节选）　鼓励行业协会等社会组织、公共场所经营管理单位及其他企业事业单位依法制定文明行为公约、守则。
鼓励事项
-/
def check_eeaafe91fb3f_23 : Rule := ⟨.encourage, "", none, "行业协会等社会组织、公共场所经营管理单位及其他企业事业单位依法制定文明行为公约、守则"⟩
theorem rule_eeaafe91fb3f_23 (e : Evidence) (c : Claim) :
    review check_eeaafe91fb3f_23 e c = .matchesText ↔ applies check_eeaafe91fb3f_23 e c :=
  matches_iff check_eeaafe91fb3f_23 e c
example : tests check_eeaafe91fb3f_23 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《七台河市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3ffcc155ca1
原文节选
第十条（节选）　鼓励社会资本投资建设生态停车场、停车楼、地下停车场等集约化独立公共停车设施。
鼓励事项
-/
def check_db33760e3529_10 : Rule := ⟨.encourage, "", none, "社会资本投资建设生态停车场、停车楼、地下停车场等集约化独立公共停车设施"⟩
theorem rule_db33760e3529_10 (e : Evidence) (c : Claim) :
    review check_db33760e3529_10 e c = .matchesText ↔ applies check_db33760e3529_10 e c :=
  matches_iff check_db33760e3529_10 e c
example : tests check_db33760e3529_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第二十二条（节选）　支持关键共性技术自主创新和产业化推广。
支持事项
-/
def check_2a112754cd8e_22 : Rule := ⟨.support, "", none, "关键共性技术自主创新和产业化推广"⟩
theorem rule_2a112754cd8e_22 (e : Evidence) (c : Claim) :
    review check_2a112754cd8e_22 e c = .matchesText ↔ applies check_2a112754cd8e_22 e c :=
  matches_iff check_2a112754cd8e_22 e c
example : tests check_2a112754cd8e_22 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《七台河市煤矸石污染环境防治和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c05f4d6c75
原文节选
第二十四条（节选）　鼓励设计、施工单位按照市场规则在设计、建筑施工中优先选用符合国家或者行业质量标准的煤矸石及其制品。
鼓励事项
-/
def check_2a112754cd8e_24 : Rule := ⟨.encourage, "", none, "设计、施工单位按照市场规则在设计、建筑施工中优先选用符合国家或者行业质量标准的煤矸石及其制品"⟩
theorem rule_2a112754cd8e_24 (e : Evidence) (c : Claim) :
    review check_2a112754cd8e_24 e c = .matchesText ↔ applies check_2a112754cd8e_24 e c :=
  matches_iff check_2a112754cd8e_24 e c
example : tests check_2a112754cd8e_24 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第十二条（节选）　鼓励县（区）人民政府编制符合乡村风貌的农村住房设计通用图集供村民免费使用。
鼓励事项
-/
def check_e0e6eb9a73f8_12 : Rule := ⟨.encourage, "", none, "县（区）人民政府编制符合乡村风貌的农村住房设计通用图集供村民免费使用"⟩
theorem rule_e0e6eb9a73f8_12 (e : Evidence) (c : Claim) :
    review check_e0e6eb9a73f8_12 e c = .matchesText ↔ applies check_e0e6eb9a73f8_12 e c :=
  matches_iff check_e0e6eb9a73f8_12 e c
example : tests check_e0e6eb9a73f8_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《七台河市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0aab88b736b
原文节选
第二十三条（节选）　鼓励和支持建立后续管护市场化运作机制。
鼓励与支持事项
-/
def check_e0e6eb9a73f8_23 : Rule := ⟨.both, "", none, "建立后续管护市场化运作机制"⟩
theorem rule_e0e6eb9a73f8_23 (e : Evidence) (c : Claim) :
    review check_e0e6eb9a73f8_23 e c = .matchesText ↔ applies check_e0e6eb9a73f8_23 e c :=
  matches_iff check_e0e6eb9a73f8_23 e c
example : tests check_e0e6eb9a73f8_23 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
