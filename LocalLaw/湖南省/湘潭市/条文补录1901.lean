import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《湘潭市住宅小区电动车充电和停放安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019324d605ee3b8c
原文节选
第二条（节选）　鼓励社会资本参与电动车集中充电和停放设施的建设和运营，具体办法由湘潭市人民政府制定。
政策表述与事项
-/
def check_dbb88ad2360d_2 : Rule := ⟨"", [.encourage], .none, "社会资本参与电动车集中充电和停放设施的建设和运营，具体办法由湘潭市人民政府制定"⟩
theorem rule_dbb88ad2360d_2 (e : Evidence) (cs : List Claim) :
    review check_dbb88ad2360d_2 e cs = .matchesText ↔ applies check_dbb88ad2360d_2 e cs :=
  matches_iff check_dbb88ad2360d_2 e cs
example : tests check_dbb88ad2360d_2 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湘潭市促进科技成果转化若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019324bf3fb96bbc
原文节选
第四条（节选）　鼓励企业与高等院校、研究开发机构及其他组织共建研究开发平台、技术转移机构、创新联合体和新型研发机构等，共同开展研究开发、成果应用与推广、标准研究与制定等活动，提升产业集群创新能力和成果转化能力。
政策表述与事项
-/
def check_a38f84906b29_4 : Rule := ⟨"", [.encourage], .none, "企业与高等院校、研究开发机构及其他组织共建研究开发平台、技术转移机构、创新联合体和新型研发机构等，共同开展研究开发、成果应用与推广、标准研究与制定等活动，提升产业集群创新能力和成果转化能力"⟩
theorem rule_a38f84906b29_4 (e : Evidence) (cs : List Claim) :
    review check_a38f84906b29_4 e cs = .matchesText ↔ applies check_a38f84906b29_4 e cs :=
  matches_iff check_a38f84906b29_4 e cs
example : tests check_a38f84906b29_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湘潭市居家养老服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7
原文节选
第二条（节选）　倡导家庭成员与老年人共同生活或者就近居住。
政策表述与事项
-/
def check_1dd55f92e894_2 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_1dd55f92e894_2 (e : Evidence) (cs : List Claim) :
    review check_1dd55f92e894_2 e cs = .matchesText ↔ applies check_1dd55f92e894_2 e cs :=
  matches_iff check_1dd55f92e894_2 e cs
example : tests check_1dd55f92e894_2 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湘潭市居家养老服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7
原文节选
第十一条（节选）　鼓励和支持养老机构按照服务内容和标准，在失能、失智以及其他有需求的老年人家中设置家庭养老床位，安装必要的呼叫应答、健康监测、信息传输和服务监控等设备，提供规范化、专业化、智慧化养老服务。
政策表述与事项
-/
def check_1dd55f92e894_11 : Rule := ⟨"", [.encourage, .support], .none, "养老机构按照服务内容和标准，在失能、失智以及其他有需求的老年人家中设置家庭养老床位，安装必要的呼叫应答、健康监测、信息传输和服务监控等设备，提供规范化、专业化、智慧化养老服务"⟩
theorem rule_1dd55f92e894_11 (e : Evidence) (cs : List Claim) :
    review check_1dd55f92e894_11 e cs = .matchesText ↔ applies check_1dd55f92e894_11 e cs :=
  matches_iff check_1dd55f92e894_11 e cs
example : tests check_1dd55f92e894_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湘潭市居家养老服务若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199855cba01998f96ad0314e7
原文节选
第十七条（节选）　鼓励、支持将养老服务相关内容引入公益广告，积极开展养老、孝老、敬老的宣传教育活动，推动养老、孝老、敬老教育进学校、进家庭、进社区、进机关、进企业。
政策表述与事项
-/
def check_1dd55f92e894_17 : Rule := ⟨"", [.encourage, .support], .none, "将养老服务相关内容引入公益广告，积极开展养老、孝老、敬老的宣传教育活动，推动养老、孝老、敬老教育进学校、进家庭、进社区、进机关、进企业"⟩
theorem rule_1dd55f92e894_17 (e : Evidence) (cs : List Claim) :
    review check_1dd55f92e894_17 e cs = .matchesText ↔ applies check_1dd55f92e894_17 e cs :=
  matches_iff check_1dd55f92e894_17 e cs
example : tests check_1dd55f92e894_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第四十四条（节选）　鼓励、支持、引导国家机关、企事业单位和其他组织在本单位通过设置平安建设宣传栏、荣誉墙、提示牌等方式参与平安建设宣传。
政策表述与事项
-/
def check_12f1d109c61f_44 : Rule := ⟨"", [.encourage, .support, .guide], .none, "国家机关、企事业单位和其他组织在本单位通过设置平安建设宣传栏、荣誉墙、提示牌等方式参与平安建设宣传"⟩
theorem rule_12f1d109c61f_44 (e : Evidence) (cs : List Claim) :
    review check_12f1d109c61f_44 e cs = .matchesText ↔ applies check_12f1d109c61f_44 e cs :=
  matches_iff check_12f1d109c61f_44 e cs
example : tests check_12f1d109c61f_44 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第七条（节选）　鼓励和支持单位和个人开展扶贫济困、助残救孤、救灾捐赠等慈善公益活动，依法保护慈善公益活动参与者的合法权益。
政策表述与事项
-/
def check_d06fbeb054ee_7 : Rule := ⟨"", [.encourage, .support], .none, "单位和个人开展扶贫济困、助残救孤、救灾捐赠等慈善公益活动，依法保护慈善公益活动参与者的合法权益"⟩
theorem rule_d06fbeb054ee_7 (e : Evidence) (cs : List Claim) :
    review check_d06fbeb054ee_7 e cs = .matchesText ↔ applies check_d06fbeb054ee_7 e cs :=
  matches_iff check_d06fbeb054ee_7 e cs
example : tests check_d06fbeb054ee_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第十二条（节选）　鼓励和支持国家机关、企事业单位以及其他组织在节假日开放停车场，以及利用本单位场所、设施设立爱心服务点，为环卫工人、公益志愿服务者提供饮用茶水、加热饭菜、遮风避雨等便利服务。
政策表述与事项
-/
def check_d06fbeb054ee_12 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企事业单位以及其他组织在节假日开放停车场，以及利用本单位场所、设施设立爱心服务点，为环卫工人、公益志愿服务者提供饮用茶水、加热饭菜、遮风避雨等便利服务"⟩
theorem rule_d06fbeb054ee_12 (e : Evidence) (cs : List Claim) :
    review check_d06fbeb054ee_12 e cs = .matchesText ↔ applies check_d06fbeb054ee_12 e cs :=
  matches_iff check_d06fbeb054ee_12 e cs
example : tests check_d06fbeb054ee_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湘潭市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9cc95e90651
原文节选
第七条（节选）　鼓励通过制定完善村规民约和村民协商议事机制，对村民建设行为进行自治管理。
政策表述与事项
-/
def check_ff5879871bbb_7 : Rule := ⟨"", [.encourage], .none, "通过制定完善村规民约和村民协商议事机制，对村民建设行为进行自治管理"⟩
theorem rule_ff5879871bbb_7 (e : Evidence) (cs : List Claim) :
    review check_ff5879871bbb_7 e cs = .matchesText ↔ applies check_ff5879871bbb_7 e cs :=
  matches_iff check_ff5879871bbb_7 e cs
example : tests check_ff5879871bbb_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湘潭市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd64c33c91801
原文节选
第二十四条（节选）　倡导低碳、文明出行。
政策表述与事项
-/
def check_5665a8b31a23_24 : Rule := ⟨"", [.advocate], .none, "低碳、文明出行"⟩
theorem rule_5665a8b31a23_24 (e : Evidence) (cs : List Claim) :
    review check_5665a8b31a23_24 e cs = .matchesText ↔ applies check_5665a8b31a23_24 e cs :=
  matches_iff check_5665a8b31a23_24 e cs
example : tests check_5665a8b31a23_24 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湘潭市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018de4a922191b72
原文节选
第四条（节选）　鼓励电梯生产、使用、维护保养等单位、公众聚集场所以及住宅小区的电梯使用管理责任人投保电梯安全责任保险，探索使用住宅专项维修资金购买电梯安全责任保险。
政策表述与事项
-/
def check_8e4e9413bee0_4 : Rule := ⟨"", [.encourage], .none, "电梯生产、使用、维护保养等单位、公众聚集场所以及住宅小区的电梯使用管理责任人投保电梯安全责任保险，探索使用住宅专项维修资金购买电梯安全责任保险"⟩
theorem rule_8e4e9413bee0_4 (e : Evidence) (cs : List Claim) :
    review check_8e4e9413bee0_4 e cs = .matchesText ↔ applies check_8e4e9413bee0_4 e cs :=
  matches_iff check_8e4e9413bee0_4 e cs
example : tests check_8e4e9413bee0_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
