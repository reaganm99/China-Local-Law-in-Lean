import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第十一条（节选）　鼓励成立乡村旅游合作社，采取以土地使用权和经营权、房屋、村落资源、非物质文化遗产等入股方式参与利益分配。
政策表述与事项
-/
def check_35e5170346a1_11 : Rule := ⟨"", [.encourage], .none, "成立乡村旅游合作社，采取以土地使用权和经营权、房屋、村落资源、非物质文化遗产等入股方式参与利益分配"⟩
theorem rule_35e5170346a1_11 (e : Evidence) (cs : List Claim) :
    review check_35e5170346a1_11 e cs = .matchesText ↔ applies check_35e5170346a1_11 e cs :=
  matches_iff check_35e5170346a1_11 e cs
example : tests check_35e5170346a1_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第十六条（节选）　鼓励和支持乡村农业农耕、民族民俗、非遗文化的研究、保护和利用，建设乡村博物馆，丰富乡村文化内涵。
政策表述与事项
-/
def check_35e5170346a1_16 : Rule := ⟨"", [.encourage, .support], .none, "乡村农业农耕、民族民俗、非遗文化的研究、保护和利用，建设乡村博物馆，丰富乡村文化内涵"⟩
theorem rule_35e5170346a1_16 (e : Evidence) (cs : List Claim) :
    review check_35e5170346a1_16 e cs = .matchesText ↔ applies check_35e5170346a1_16 e cs :=
  matches_iff check_35e5170346a1_16 e cs
example : tests check_35e5170346a1_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第十七条（节选）　鼓励开发具有地方特色的非遗产品、手工艺品、农特产品、文创产品、食品等乡村旅游商品，培育特色乡村旅游商品品牌。
政策表述与事项
-/
def check_35e5170346a1_17 : Rule := ⟨"", [.encourage], .none, "开发具有地方特色的非遗产品、手工艺品、农特产品、文创产品、食品等乡村旅游商品，培育特色乡村旅游商品品牌"⟩
theorem rule_35e5170346a1_17 (e : Evidence) (cs : List Claim) :
    review check_35e5170346a1_17 e cs = .matchesText ↔ applies check_35e5170346a1_17 e cs :=
  matches_iff check_35e5170346a1_17 e cs
example : tests check_35e5170346a1_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第六条（节选）　鼓励社会资本参与农村人居环境治理项目的建设、运营和维护，逐步提高农村人居环境治理的市场化、专业化水平。
政策表述与事项
-/
def check_b649b4c03e2e_6 : Rule := ⟨"", [.encourage], .none, "社会资本参与农村人居环境治理项目的建设、运营和维护，逐步提高农村人居环境治理的市场化、专业化水平"⟩
theorem rule_b649b4c03e2e_6 (e : Evidence) (cs : List Claim) :
    review check_b649b4c03e2e_6 e cs = .matchesText ↔ applies check_b649b4c03e2e_6 e cs :=
  matches_iff check_b649b4c03e2e_6 e cs
example : tests check_b649b4c03e2e_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第十一条（节选）　鼓励开展秸秆综合利用、畜禽养殖废弃物资源化利用和废旧农膜、农业包装废弃物回收利用等技术研究，推广应用先进技术，提高农村人居环境治理的科技化水平。
政策表述与事项
-/
def check_b649b4c03e2e_11 : Rule := ⟨"", [.encourage], .none, "开展秸秆综合利用、畜禽养殖废弃物资源化利用和废旧农膜、农业包装废弃物回收利用等技术研究，推广应用先进技术，提高农村人居环境治理的科技化水平"⟩
theorem rule_b649b4c03e2e_11 (e : Evidence) (cs : List Claim) :
    review check_b649b4c03e2e_11 e cs = .matchesText ↔ applies check_b649b4c03e2e_11 e cs :=
  matches_iff check_b649b4c03e2e_11 e cs
example : tests check_b649b4c03e2e_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白城市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04e51596281f
原文节选
第十四条（节选）　鼓励相邻乡（镇）、村联合建设农村人居环境治理基础设施，节约利用投资和土地资源，实现区域统筹、共建共享。
政策表述与事项
-/
def check_b649b4c03e2e_14 : Rule := ⟨"", [.encourage], .none, "相邻乡（镇）、村联合建设农村人居环境治理基础设施，节约利用投资和土地资源，实现区域统筹、共建共享"⟩
theorem rule_b649b4c03e2e_14 (e : Evidence) (cs : List Claim) :
    review check_b649b4c03e2e_14 e cs = .matchesText ↔ applies check_b649b4c03e2e_14 e cs :=
  matches_iff check_b649b4c03e2e_14 e cs
example : tests check_b649b4c03e2e_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白城市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04dcb07d55dc
原文节选
第九条（节选）　鼓励和支持运用新技术、新工艺、新装备推进反餐饮浪费工作，将信息技术、物联网、人工智能和现代餐饮管理相结合，推进智慧食堂、智慧餐厅建设，提高节约用餐管理数字化、智能化水平。
政策表述与事项
-/
def check_771c1fab33d0_9 : Rule := ⟨"", [.encourage, .support], .none, "运用新技术、新工艺、新装备推进反餐饮浪费工作，将信息技术、物联网、人工智能和现代餐饮管理相结合，推进智慧食堂、智慧餐厅建设，提高节约用餐管理数字化、智能化水平"⟩
theorem rule_771c1fab33d0_9 (e : Evidence) (cs : List Claim) :
    review check_771c1fab33d0_9 e cs = .matchesText ↔ applies check_771c1fab33d0_9 e cs :=
  matches_iff check_771c1fab33d0_9 e cs
example : tests check_771c1fab33d0_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白城市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1c753721ed
原文节选
第七条（节选）　鼓励单位和个人通过认种、认养、捐赠和志愿服务等方式，依法参与城市公园的建设、管理和保护。
政策表述与事项
-/
def check_44e3bef40776_7 : Rule := ⟨"", [.encourage], .none, "单位和个人通过认种、认养、捐赠和志愿服务等方式，依法参与城市公园的建设、管理和保护"⟩
theorem rule_44e3bef40776_7 (e : Evidence) (cs : List Claim) :
    review check_44e3bef40776_7 e cs = .matchesText ↔ applies check_44e3bef40776_7 e cs :=
  matches_iff check_44e3bef40776_7 e cs
example : tests check_44e3bef40776_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第十五条（节选）　鼓励新建房地产开发项目增加居家养老、文化体育、医疗等功能，满足业主居家养老需要。
政策表述与事项
-/
def check_9cdedb8abc3d_15 : Rule := ⟨"", [.encourage], .none, "新建房地产开发项目增加居家养老、文化体育、医疗等功能，满足业主居家养老需要"⟩
theorem rule_9cdedb8abc3d_15 (e : Evidence) (cs : List Claim) :
    review check_9cdedb8abc3d_15 e cs = .matchesText ↔ applies check_9cdedb8abc3d_15 e cs :=
  matches_iff check_9cdedb8abc3d_15 e cs
example : tests check_9cdedb8abc3d_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第十六条（节选）　鼓励农村集体经济组织依法使用集体土地，为本组织成员建设非营利性居家养老服务用房。
政策表述与事项
-/
def check_9cdedb8abc3d_16 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织依法使用集体土地，为本组织成员建设非营利性居家养老服务用房"⟩
theorem rule_9cdedb8abc3d_16 (e : Evidence) (cs : List Claim) :
    review check_9cdedb8abc3d_16 e cs = .matchesText ↔ applies check_9cdedb8abc3d_16 e cs :=
  matches_iff check_9cdedb8abc3d_16 e cs
example : tests check_9cdedb8abc3d_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第二十条（节选）　支持商业保险机构发展与长期护理保险相衔接的商业护理保险，参与长期护理保险经办服务。
政策表述与事项
-/
def check_9cdedb8abc3d_20 : Rule := ⟨"", [.support], .none, "商业保险机构发展与长期护理保险相衔接的商业护理保险，参与长期护理保险经办服务"⟩
theorem rule_9cdedb8abc3d_20 (e : Evidence) (cs : List Claim) :
    review check_9cdedb8abc3d_20 e cs = .matchesText ↔ applies check_9cdedb8abc3d_20 e cs :=
  matches_iff check_9cdedb8abc3d_20 e cs
example : tests check_9cdedb8abc3d_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第二十一条（节选）　鼓励和支持居家养老服务机构按照有关服务内容和标准，在失能、失智以及有需求的老年人家中设置家庭养老床位，安装必要的呼叫应答、信息传输和服务监控等设备，提供规范化、专业化居家养老服务。
政策表述与事项
-/
def check_9cdedb8abc3d_21 : Rule := ⟨"", [.encourage, .support], .none, "居家养老服务机构按照有关服务内容和标准，在失能、失智以及有需求的老年人家中设置家庭养老床位，安装必要的呼叫应答、信息传输和服务监控等设备，提供规范化、专业化居家养老服务"⟩
theorem rule_9cdedb8abc3d_21 (e : Evidence) (cs : List Claim) :
    review check_9cdedb8abc3d_21 e cs = .matchesText ↔ applies check_9cdedb8abc3d_21 e cs :=
  matches_iff check_9cdedb8abc3d_21 e cs
example : tests check_9cdedb8abc3d_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第十二条（节选）　鼓励机场、车站、商场、医疗卫生机构等公共场所配备独立的母婴室，为老年人、残疾人、儿童等特殊群体配建安全便利的通行、卫生设施。
政策表述与事项
-/
def check_54c40e0d3ebe_12 : Rule := ⟨"", [.encourage], .none, "机场、车站、商场、医疗卫生机构等公共场所配备独立的母婴室，为老年人、残疾人、儿童等特殊群体配建安全便利的通行、卫生设施"⟩
theorem rule_54c40e0d3ebe_12 (e : Evidence) (cs : List Claim) :
    review check_54c40e0d3ebe_12 e cs = .matchesText ↔ applies check_54c40e0d3ebe_12 e cs :=
  matches_iff check_54c40e0d3ebe_12 e cs
example : tests check_54c40e0d3ebe_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第十三条（节选）　鼓励国家机关、企事业单位和其他组织利用本单位场所、设施设立学雷锋志愿服务站、公益阅读点，为环卫工人等户外劳动者和其他需要帮助的人员提供饮用水、餐食加热、便携设备充电、避风避雨、读书看报等便利服务。
政策表述与事项
-/
def check_54c40e0d3ebe_13 : Rule := ⟨"", [.encourage], .none, "国家机关、企事业单位和其他组织利用本单位场所、设施设立学雷锋志愿服务站、公益阅读点，为环卫工人等户外劳动者和其他需要帮助的人员提供饮用水、餐食加热、便携设备充电、避风避雨、读书看报等便利服务"⟩
theorem rule_54c40e0d3ebe_13 (e : Evidence) (cs : List Claim) :
    review check_54c40e0d3ebe_13 e cs = .matchesText ↔ applies check_54c40e0d3ebe_13 e cs :=
  matches_iff check_54c40e0d3ebe_13 e cs
example : tests check_54c40e0d3ebe_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第十四条（节选）　鼓励国家机关、企事业单位、社会团体和其他组织结合自身实际，组织开展各种文明行为评选活动。
政策表述与事项
-/
def check_54c40e0d3ebe_14 : Rule := ⟨"", [.encourage], .none, "国家机关、企事业单位、社会团体和其他组织结合自身实际，组织开展各种文明行为评选活动"⟩
theorem rule_54c40e0d3ebe_14 (e : Evidence) (cs : List Claim) :
    review check_54c40e0d3ebe_14 e cs = .matchesText ↔ applies check_54c40e0d3ebe_14 e cs :=
  matches_iff check_54c40e0d3ebe_14 e cs
example : tests check_54c40e0d3ebe_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《白城市草原生态保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410c5f7094948
原文节选
第十八条（节选）　鼓励承包使用草原的单位和个人，采取治虫灭鼠、围栏封育、节水灌溉等综合措施培育草原。
政策表述与事项
-/
def check_d2b66277f2e8_18 : Rule := ⟨"", [.encourage], .none, "承包使用草原的单位和个人，采取治虫灭鼠、围栏封育、节水灌溉等综合措施培育草原"⟩
theorem rule_d2b66277f2e8_18 (e : Evidence) (cs : List Claim) :
    review check_d2b66277f2e8_18 e cs = .matchesText ↔ applies check_d2b66277f2e8_18 e cs :=
  matches_iff check_d2b66277f2e8_18 e cs
example : tests check_d2b66277f2e8_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
