import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第十七条（节选）　鼓励和支持基层群众性自治组织、基层老年协会、业主委员会、网格员、家庭医生、养老服务人员、社会工作者、志愿者、老党员、低龄健康老年人、亲属邻里等，采取上门探视、电话、视频等方式，定期对特殊困难老年人的生活状况进行探访关爱。
政策表述与事项
-/
def check_43f60a68e5f4_17 : Rule := ⟨"", [.encourage, .support], .none, "基层群众性自治组织、基层老年协会、业主委员会、网格员、家庭医生、养老服务人员、社会工作者、志愿者、老党员、低龄健康老年人、亲属邻里等，采取上门探视、电话、视频等方式，定期对特殊困难老年人的生活状况进行探访关爱"⟩
theorem rule_43f60a68e5f4_17 (e : Evidence) (cs : List Claim) :
    review check_43f60a68e5f4_17 e cs = .matchesText ↔ applies check_43f60a68e5f4_17 e cs :=
  matches_iff check_43f60a68e5f4_17 e cs
example : tests check_43f60a68e5f4_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第二十二条（节选）　鼓励民间资本投资兴办养老机构，并逐步向品牌化、连锁化发展；
政策表述与事项
-/
def check_43f60a68e5f4_22 : Rule := ⟨"", [.encourage], .none, "民间资本投资兴办养老机构，并逐步向品牌化、连锁化发展"⟩
theorem rule_43f60a68e5f4_22 (e : Evidence) (cs : List Claim) :
    review check_43f60a68e5f4_22 e cs = .matchesText ↔ applies check_43f60a68e5f4_22 e cs :=
  matches_iff check_43f60a68e5f4_22 e cs
example : tests check_43f60a68e5f4_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第二十八条（节选）　鼓励和支持建立城乡养老服务协作机制，通过人员培训、技术指导等方式，促进城乡养老服务均衡发展。
政策表述与事项
-/
def check_43f60a68e5f4_28 : Rule := ⟨"", [.encourage, .support], .none, "建立城乡养老服务协作机制，通过人员培训、技术指导等方式，促进城乡养老服务均衡发展"⟩
theorem rule_43f60a68e5f4_28 (e : Evidence) (cs : List Claim) :
    review check_43f60a68e5f4_28 e cs = .matchesText ↔ applies check_43f60a68e5f4_28 e cs :=
  matches_iff check_43f60a68e5f4_28 e cs
example : tests check_43f60a68e5f4_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第三十四条（节选）　鼓励医疗卫生机构与养老服务机构建立签约合作机制，为老年人提供便捷的医疗卫生服务。
政策表述与事项
-/
def check_43f60a68e5f4_34 : Rule := ⟨"", [.encourage], .none, "医疗卫生机构与养老服务机构建立签约合作机制，为老年人提供便捷的医疗卫生服务"⟩
theorem rule_43f60a68e5f4_34 (e : Evidence) (cs : List Claim) :
    review check_43f60a68e5f4_34 e cs = .matchesText ↔ applies check_43f60a68e5f4_34 e cs :=
  matches_iff check_43f60a68e5f4_34 e cs
example : tests check_43f60a68e5f4_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第三十七条（节选）　鼓励普通高校、职业院校设置老年医学、健康养老、康复、护理等养老服务相关专业或者开设相关课程，在养老服务机构、医疗卫生机构设立实习实训基地，培养养老服务专业人才。
政策表述与事项
-/
def check_43f60a68e5f4_37 : Rule := ⟨"", [.encourage], .none, "普通高校、职业院校设置老年医学、健康养老、康复、护理等养老服务相关专业或者开设相关课程，在养老服务机构、医疗卫生机构设立实习实训基地，培养养老服务专业人才"⟩
theorem rule_43f60a68e5f4_37 (e : Evidence) (cs : List Claim) :
    review check_43f60a68e5f4_37 e cs = .matchesText ↔ applies check_43f60a68e5f4_37 e cs :=
  matches_iff check_43f60a68e5f4_37 e cs
example : tests check_43f60a68e5f4_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第十二条（节选）　鼓励支持科研教学单位、社会组织以及个人，在农业、工业和养殖业等领域开展地下微咸水、咸水开发利用的科学研究和技术推广工作。
政策表述与事项
-/
def check_c03a27a1bde6_12 : Rule := ⟨"", [.encourage, .support], .none, "科研教学单位、社会组织以及个人，在农业、工业和养殖业等领域开展地下微咸水、咸水开发利用的科学研究和技术推广工作"⟩
theorem rule_c03a27a1bde6_12 (e : Evidence) (cs : List Claim) :
    review check_c03a27a1bde6_12 e cs = .matchesText ↔ applies check_c03a27a1bde6_12 e cs :=
  matches_iff check_c03a27a1bde6_12 e cs
example : tests check_c03a27a1bde6_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961d8099c65e4f
原文节选
第三十五条（节选）　鼓励和引导社会力量发挥融资、专业、技术和管理优势，参与水利基础设施建设。
政策表述与事项
-/
def check_c03a27a1bde6_35 : Rule := ⟨"", [.encourage, .guide], .none, "社会力量发挥融资、专业、技术和管理优势，参与水利基础设施建设"⟩
theorem rule_c03a27a1bde6_35 (e : Evidence) (cs : List Claim) :
    review check_c03a27a1bde6_35 e cs = .matchesText ↔ applies check_c03a27a1bde6_35 e cs :=
  matches_iff check_c03a27a1bde6_35 e cs
example : tests check_c03a27a1bde6_35 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185762e6b5114bf
原文节选
第二十八条（节选）　鼓励利用现代信息技术，建立二次供水设施远程管理控制系统，提高管理效率和服务水平。
政策表述与事项
-/
def check_08883c70dd4b_28 : Rule := ⟨"", [.encourage], .none, "利用现代信息技术，建立二次供水设施远程管理控制系统，提高管理效率和服务水平"⟩
theorem rule_08883c70dd4b_28 (e : Evidence) (cs : List Claim) :
    review check_08883c70dd4b_28 e cs = .matchesText ↔ applies check_08883c70dd4b_28 e cs :=
  matches_iff check_08883c70dd4b_28 e cs
example : tests check_08883c70dd4b_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第三十六条（节选）　鼓励和支持有关部门和单位对垃圾回收利用，减少城市垃圾。
政策表述与事项
-/
def check_9967c2792ecc_36 : Rule := ⟨"", [.encourage, .support], .none, "有关部门和单位对垃圾回收利用，减少城市垃圾"⟩
theorem rule_9967c2792ecc_36 (e : Evidence) (cs : List Claim) :
    review check_9967c2792ecc_36 e cs = .matchesText ↔ applies check_9967c2792ecc_36 e cs :=
  matches_iff check_9967c2792ecc_36 e cs
example : tests check_9967c2792ecc_36 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市快递条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763129b05cc1
原文节选
第六条（节选）　鼓励邮政企业在确保邮政普遍服务质量的前提下，与其他快递经营企业共享邮政营业网点、智能信包箱、邮政运输网络等基础设施资源。
政策表述与事项
-/
def check_fcc82348d1ae_6 : Rule := ⟨"", [.encourage], .none, "邮政企业在确保邮政普遍服务质量的前提下，与其他快递经营企业共享邮政营业网点、智能信包箱、邮政运输网络等基础设施资源"⟩
theorem rule_fcc82348d1ae_6 (e : Evidence) (cs : List Claim) :
    review check_fcc82348d1ae_6 e cs = .matchesText ↔ applies check_fcc82348d1ae_6 e cs :=
  matches_iff check_fcc82348d1ae_6 e cs
example : tests check_fcc82348d1ae_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第二十一条（节选）　鼓励和支持建立各类志愿服务组织，推动全社会积极开展志愿服务活动。
政策表述与事项
-/
def check_a072fd6734b9_21 : Rule := ⟨"", [.encourage, .support], .none, "建立各类志愿服务组织，推动全社会积极开展志愿服务活动"⟩
theorem rule_a072fd6734b9_21 (e : Evidence) (cs : List Claim) :
    review check_a072fd6734b9_21 e cs = .matchesText ↔ applies check_a072fd6734b9_21 e cs :=
  matches_iff check_a072fd6734b9_21 e cs
example : tests check_a072fd6734b9_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第二十五条（节选）　鼓励和支持单位、个人开展扶贫、济困、扶老、救孤、恤病、助残、优抚等慈善公益活动，依法保障慈善公益活动参与者的合法权益。
政策表述与事项
-/
def check_a072fd6734b9_25 : Rule := ⟨"", [.encourage, .support], .none, "单位、个人开展扶贫、济困、扶老、救孤、恤病、助残、优抚等慈善公益活动，依法保障慈善公益活动参与者的合法权益"⟩
theorem rule_a072fd6734b9_25 (e : Evidence) (cs : List Claim) :
    review check_a072fd6734b9_25 e cs = .matchesText ↔ applies check_a072fd6734b9_25 e cs :=
  matches_iff check_a072fd6734b9_25 e cs
example : tests check_a072fd6734b9_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0a20e5597f
原文节选
第二十九条（节选）　鼓励、支持、引导国家机关、企业事业单位和其他组织在本单位通过设置文明行为宣传栏、荣誉墙、提示牌等方式参与文明行为宣传。
政策表述与事项
-/
def check_a072fd6734b9_29 : Rule := ⟨"", [.encourage, .support, .guide], .none, "国家机关、企业事业单位和其他组织在本单位通过设置文明行为宣传栏、荣誉墙、提示牌等方式参与文明行为宣传"⟩
theorem rule_a072fd6734b9_29 (e : Evidence) (cs : List Claim) :
    review check_a072fd6734b9_29 e cs = .matchesText ↔ applies check_a072fd6734b9_29 e cs :=
  matches_iff check_a072fd6734b9_29 e cs
example : tests check_a072fd6734b9_29 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第八条（节选）　鼓励公民、法人或者非法人组织依法设立文物保护社会基金，或者通过捐赠、举办公益活动等方式参与文物保护。
政策表述与事项
-/
def check_ccd1e62d2979_8 : Rule := ⟨"", [.encourage], .none, "公民、法人或者非法人组织依法设立文物保护社会基金，或者通过捐赠、举办公益活动等方式参与文物保护"⟩
theorem rule_ccd1e62d2979_8 (e : Evidence) (cs : List Claim) :
    review check_ccd1e62d2979_8 e cs = .matchesText ↔ applies check_ccd1e62d2979_8 e cs :=
  matches_iff check_ccd1e62d2979_8 e cs
example : tests check_ccd1e62d2979_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第三十条（节选）　鼓励公民、法人和非法人组织利用其合法收藏的文物依法设立博物馆，并依法办理登记备案手续。
政策表述与事项
-/
def check_ccd1e62d2979_30 : Rule := ⟨"", [.encourage], .none, "公民、法人和非法人组织利用其合法收藏的文物依法设立博物馆，并依法办理登记备案手续"⟩
theorem rule_ccd1e62d2979_30 (e : Evidence) (cs : List Claim) :
    review check_ccd1e62d2979_30 e cs = .matchesText ↔ applies check_ccd1e62d2979_30 e cs :=
  matches_iff check_ccd1e62d2979_30 e cs
example : tests check_ccd1e62d2979_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019888d4a0f04fd5
原文节选
第四条（节选）　引导和支持业主中的中共党员通过法定程序成为业主代表、业主委员会或者物业管理委员会成员，发挥先锋模范作用，依法履行职责。
政策表述与事项
-/
def check_56d1cfab6dd6_4 : Rule := ⟨"", [.guide, .support], .none, "业主中的中共党员通过法定程序成为业主代表、业主委员会或者物业管理委员会成员，发挥先锋模范作用，依法履行职责"⟩
theorem rule_56d1cfab6dd6_4 (e : Evidence) (cs : List Claim) :
    review check_56d1cfab6dd6_4 e cs = .matchesText ↔ applies check_56d1cfab6dd6_4 e cs :=
  matches_iff check_56d1cfab6dd6_4 e cs
example : tests check_56d1cfab6dd6_4 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市生态环境保护若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019642cf3bce6bf7
原文节选
第十二条（节选）　鼓励县级人民政府通过依托一般工业固体废物利用处置企业、园区统筹规划建设集中转运点或者政府委托第三方服务等方式，建立健全一般固体废物收运体系。
政策表述与事项
-/
def check_30e576357e9a_12 : Rule := ⟨"", [.encourage], .none, "县级人民政府通过依托一般工业固体废物利用处置企业、园区统筹规划建设集中转运点或者政府委托第三方服务等方式，建立健全一般固体废物收运体系"⟩
theorem rule_30e576357e9a_12 (e : Evidence) (cs : List Claim) :
    review check_30e576357e9a_12 e cs = .matchesText ↔ applies check_30e576357e9a_12 e cs :=
  matches_iff check_30e576357e9a_12 e cs
example : tests check_30e576357e9a_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第二十八条（节选）　引导农村居民使用节水型器具，创建节水型乡村。
政策表述与事项
-/
def check_3c866d3e024b_28 : Rule := ⟨"", [.guide], .none, "农村居民使用节水型器具，创建节水型乡村"⟩
theorem rule_3c866d3e024b_28 (e : Evidence) (cs : List Claim) :
    review check_3c866d3e024b_28 e cs = .matchesText ↔ applies check_3c866d3e024b_28 e cs :=
  matches_iff check_3c866d3e024b_28 e cs
example : tests check_3c866d3e024b_28 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第三十一条（节选）　支持已建工业园区开展以节水为重点内容的转型升级改造，加快节水及水循环利用设施建设。
政策表述与事项
-/
def check_3c866d3e024b_31 : Rule := ⟨"", [.support], .none, "已建工业园区开展以节水为重点内容的转型升级改造，加快节水及水循环利用设施建设"⟩
theorem rule_3c866d3e024b_31 (e : Evidence) (cs : List Claim) :
    review check_3c866d3e024b_31 e cs = .matchesText ↔ applies check_3c866d3e024b_31 e cs :=
  matches_iff check_3c866d3e024b_31 e cs
example : tests check_3c866d3e024b_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第四十三条（节选）　支持单位和个人投资建设再生水利用设施，从事再生水经营。
政策表述与事项
-/
def check_3c866d3e024b_43 : Rule := ⟨"", [.support], .none, "单位和个人投资建设再生水利用设施，从事再生水经营"⟩
theorem rule_3c866d3e024b_43 (e : Evidence) (cs : List Claim) :
    review check_3c866d3e024b_43 e cs = .matchesText ↔ applies check_3c866d3e024b_43 e cs :=
  matches_iff check_3c866d3e024b_43 e cs
example : tests check_3c866d3e024b_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第十三条（节选）　鼓励本市非物质文化遗产代表性项目的代表性传承人、保护单位跨区域设立传承场所，与外地进行交流合作，协同开展传承实践。
政策表述与事项
-/
def check_21ca395ce06e_13 : Rule := ⟨"", [.encourage], .none, "本市非物质文化遗产代表性项目的代表性传承人、保护单位跨区域设立传承场所，与外地进行交流合作，协同开展传承实践"⟩
theorem rule_21ca395ce06e_13 (e : Evidence) (cs : List Claim) :
    review check_21ca395ce06e_13 e cs = .matchesText ↔ applies check_21ca395ce06e_13 e cs :=
  matches_iff check_21ca395ce06e_13 e cs
example : tests check_21ca395ce06e_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第十八条（节选）　鼓励市、县（市、区）人民政府将保护较好的文化生态保护区，按照规定申报国家级、省级文化生态保护区。
政策表述与事项
-/
def check_21ca395ce06e_18 : Rule := ⟨"", [.encourage], .none, "市、县（市、区）人民政府将保护较好的文化生态保护区，按照规定申报国家级、省级文化生态保护区"⟩
theorem rule_21ca395ce06e_18 (e : Evidence) (cs : List Claim) :
    review check_21ca395ce06e_18 e cs = .matchesText ↔ applies check_21ca395ce06e_18 e cs :=
  matches_iff check_21ca395ce06e_18 e cs
example : tests check_21ca395ce06e_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第二十一条（节选）　支持非物质文化遗产相关行业组织、法律服务专业机构等，依法为代表性传承人和保护单位的知识产权保护提供指导、咨询、信息等服务。
政策表述与事项
-/
def check_21ca395ce06e_21 : Rule := ⟨"", [.support], .none, "非物质文化遗产相关行业组织、法律服务专业机构等，依法为代表性传承人和保护单位的知识产权保护提供指导、咨询、信息等服务"⟩
theorem rule_21ca395ce06e_21 (e : Evidence) (cs : List Claim) :
    review check_21ca395ce06e_21 e cs = .matchesText ↔ applies check_21ca395ce06e_21 e cs :=
  matches_iff check_21ca395ce06e_21 e cs
example : tests check_21ca395ce06e_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《衡水市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b0bc10b5990
原文节选
第二十二条（节选）　鼓励和支持自然人、法人和非法人组织，依法成立非物质文化遗产研究机构，整理、翻译、出版非物质文化遗产原始文献、典籍、资料等，设立展示和传承场所，举办公益性非物质文化遗产展示活动。
政策表述与事项
-/
def check_21ca395ce06e_22 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人和非法人组织，依法成立非物质文化遗产研究机构，整理、翻译、出版非物质文化遗产原始文献、典籍、资料等，设立展示和传承场所，举办公益性非物质文化遗产展示活动"⟩
theorem rule_21ca395ce06e_22 (e : Evidence) (cs : List Claim) :
    review check_21ca395ce06e_22 e cs = .matchesText ↔ applies check_21ca395ce06e_22 e cs :=
  matches_iff check_21ca395ce06e_22 e cs
example : tests check_21ca395ce06e_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
