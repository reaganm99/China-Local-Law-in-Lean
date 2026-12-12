import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《威海市传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a166bef18f4dc4
原文节选
第九条（节选）　威海市传统村落名录发生调整的，应当及时公布。
条件义务
-/
def check_820066c043cf_9 : Clause := .duty "威海市传统村落名录发生调整的" "" "及时公布"
theorem rule_820066c043cf_9 (f : Key → Fact) :
    evaluate check_820066c043cf_9 f = .opposed ↔ Opposed check_820066c043cf_9 f :=
  opposed_iff _ _
example : probes check_820066c043cf_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市停车管理和服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a58e85a25cd
原文节选
第十二条（节选）　利用人防工程设置停车场的，应当符合人民防空相关法律、法规规定。
条件义务
-/
def check_b1f0c753829c_12 : Clause := .duty "利用人防工程设置停车场的" "" "符合人民防空相关法律、法规规定"
theorem rule_b1f0c753829c_12 (f : Key → Fact) :
    evaluate check_b1f0c753829c_12 f = .opposed ↔ Opposed check_b1f0c753829c_12 f :=
  opposed_iff _ _
example : probes check_b1f0c753829c_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市刘公岛保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240529035fa3
原文节选
第二十二条（节选）　刘公岛管理机构应当根据刘公岛保护规划合理设置禁火区域，并在显著位置设置标志、标识。
并列义务
-/
def check_c4c35e0d212c_22 : Clause := .both "刘公岛管理机构" "根据刘公岛保护规划合理设置禁火区域" "在显著位置设置标志、标识"
theorem rule_c4c35e0d212c_22 (f : Key → Fact) :
    evaluate check_c4c35e0d212c_22 f = .opposed ↔ Opposed check_c4c35e0d212c_22 f :=
  opposed_iff _ _
example : probes check_c4c35e0d212c_22 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第二十八条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_8dabf71afec6_28 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_8dabf71afec6_28 (f : Key → Fact) :
    evaluate check_8dabf71afec6_28 f = .opposed ↔ Opposed check_8dabf71afec6_28 f :=
  opposed_iff _ _
example : probes check_8dabf71afec6_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7aa011b6077
原文节选
第三十五条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_8dabf71afec6_35 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_8dabf71afec6_35 (f : Key → Fact) :
    evaluate check_8dabf71afec6_35 f = .opposed ↔ Opposed check_8dabf71afec6_35 f :=
  opposed_iff _ _
example : probes check_8dabf71afec6_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市危险废物管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02406928c68ed
原文节选
第十八条（节选）　危险废物在市内转移的，移出地和接收地的区（县级市）生态环境部门应当分别对危险废物的转出和接收过程进行监管。
条件义务
-/
def check_95c2a9fe0e96_18 : Clause := .duty "危险废物在市内转移的" "移出地和接收地的区（县级市）生态环境部门" "分别对危险废物的转出和接收过程进行监管"
theorem rule_95c2a9fe0e96_18 (f : Key → Fact) :
    evaluate check_95c2a9fe0e96_18 f = .opposed ↔ Opposed check_95c2a9fe0e96_18 f :=
  opposed_iff _ _
example : probes check_95c2a9fe0e96_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市危险废物管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02406928c68ed
原文节选
第二十一条（节选）　以焚烧方式处置危险废物的，应当符合国家危险废物焚烧污染控制标准。
条件义务
-/
def check_95c2a9fe0e96_21 : Clause := .duty "以焚烧方式处置危险废物的" "" "符合国家危险废物焚烧污染控制标准"
theorem rule_95c2a9fe0e96_21 (f : Key → Fact) :
    evaluate check_95c2a9fe0e96_21 f = .opposed ↔ Opposed check_95c2a9fe0e96_21 f :=
  opposed_iff _ _
example : probes check_95c2a9fe0e96_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第二十二条（节选）　因工程建设需要改装、拆除或者迁移城乡供水设施的，建设单位应当依照有关法律、法规的规定办理相关手续。
条件义务
-/
def check_0aad0ee87cbc_22 : Clause := .duty "因工程建设需要改装、拆除或者迁移城乡供水设施的" "建设单位" "依照有关法律、法规的规定办理相关手续"
theorem rule_0aad0ee87cbc_22 (f : Key → Fact) :
    evaluate check_0aad0ee87cbc_22 f = .opposed ↔ Opposed check_0aad0ee87cbc_22 f :=
  opposed_iff _ _
example : probes check_0aad0ee87cbc_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第二十三条（节选）　建设项目施工可能影响供水设施安全的，建设单位应当与城乡供水单位商定相应的保护措施。
条件义务
-/
def check_0aad0ee87cbc_23 : Clause := .duty "建设项目施工可能影响供水设施安全的" "建设单位" "与城乡供水单位商定相应的保护措施"
theorem rule_0aad0ee87cbc_23 (f : Key → Fact) :
    evaluate check_0aad0ee87cbc_23 f = .opposed ↔ Opposed check_0aad0ee87cbc_23 f :=
  opposed_iff _ _
example : probes check_0aad0ee87cbc_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第二十五条（节选）　二次供水设施不符合工程建设相关规范标准的，市、区（县级市）人民政府应当组织实施改造。
条件义务
-/
def check_0aad0ee87cbc_25 : Clause := .duty "二次供水设施不符合工程建设相关规范标准的" "市、区（县级市）人民政府" "组织实施改造"
theorem rule_0aad0ee87cbc_25 (f : Key → Fact) :
    evaluate check_0aad0ee87cbc_25 f = .opposed ↔ Opposed check_0aad0ee87cbc_25 f :=
  opposed_iff _ _
example : probes check_0aad0ee87cbc_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市城乡供水安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafb2f26b3153
原文节选
第二十八条（节选）　市、区（县级市）人民政府生态环境部门应当建立水源地水质监测机制，并向城乡供水主管部门提供水质监测数据。
并列义务
-/
def check_0aad0ee87cbc_28 : Clause := .both "市、区（县级市）人民政府生态环境部门" "建立水源地水质监测机制" "向城乡供水主管部门提供水质监测数据"
theorem rule_0aad0ee87cbc_28 (f : Key → Fact) :
    evaluate check_0aad0ee87cbc_28 f = .opposed ↔ Opposed check_0aad0ee87cbc_28 f :=
  opposed_iff _ _
example : probes check_0aad0ee87cbc_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第九条（节选）　市、县级市人民政府应当定期组织有关部门和专家对城市风貌保护状况进行评估，并向本级人民代表大会常务委员会报告评估结果。
并列义务
-/
def check_aa6d0d64f364_9 : Clause := .both "市、县级市人民政府" "定期组织有关部门和专家对城市风貌保护状况进行评估" "向本级人民代表大会常务委员会报告评估结果"
theorem rule_aa6d0d64f364_9 (f : Key → Fact) :
    evaluate check_aa6d0d64f364_9 f = .opposed ↔ Opposed check_aa6d0d64f364_9 f :=
  opposed_iff _ _
example : probes check_aa6d0d64f364_9 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《威海市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0240333d868c5
原文节选
第十八条（节选）　城市风貌保护规划涉及海域使用的，应当符合海洋功能区划。
条件义务
-/
def check_aa6d0d64f364_18 : Clause := .duty "城市风貌保护规划涉及海域使用的" "" "符合海洋功能区划"
theorem rule_aa6d0d64f364_18 (f : Key → Fact) :
    evaluate check_aa6d0d64f364_18 f = .opposed ↔ Opposed check_aa6d0d64f364_18 f :=
  opposed_iff _ _
example : probes check_aa6d0d64f364_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第二十四条（节选）　老年人的家庭设施进行无障碍改造的，市、区（县级市）人民政府住房城乡建设、民政部门应当给予指导。
条件义务
-/
def check_f9d788f9021c_24 : Clause := .duty "老年人的家庭设施进行无障碍改造的" "市、区（县级市）人民政府住房城乡建设、民政部门" "给予指导"
theorem rule_f9d788f9021c_24 (f : Key → Fact) :
    evaluate check_f9d788f9021c_24 f = .opposed ↔ Opposed check_f9d788f9021c_24 f :=
  opposed_iff _ _
example : probes check_f9d788f9021c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市居民养老服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170763fd345023a
原文节选
第三十二条（节选）　小型、微型养老机构和服务组织应当符合国家规定的有关条件，并符合环境保护、卫生防疫和消防安全等有关规定。
并列义务
-/
def check_f9d788f9021c_32 : Clause := .both "小型、微型养老机构和服务组织" "符合国家规定的有关条件" "符合环境保护、卫生防疫和消防安全等有关规定"
theorem rule_f9d788f9021c_32 (f : Key → Fact) :
    evaluate check_f9d788f9021c_32 f = .opposed ↔ Opposed check_f9d788f9021c_32 f :=
  opposed_iff _ _
example : probes check_f9d788f9021c_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《威海市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c7dc6cc50bed
原文节选
第三十二条（节选）　志愿者参加志愿服务活动的，所在单位应当给予支持。
条件义务
-/
def check_7605d4e0e6dc_32 : Clause := .duty "志愿者参加志愿服务活动的" "所在单位" "给予支持"
theorem rule_7605d4e0e6dc_32 (f : Key → Fact) :
    evaluate check_7605d4e0e6dc_32 f = .opposed ↔ Opposed check_7605d4e0e6dc_32 f :=
  opposed_iff _ _
example : probes check_7605d4e0e6dc_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第二十一条（节选）　盛装气体的气瓶超过检验有效期或者达到报废期的，不得销售。
条件禁止
-/
def check_1dd54055c470_21 : Clause := .ban "盛装气体的气瓶超过检验有效期或者达到报废期的" "" "销售"
theorem rule_1dd54055c470_21 (f : Key → Fact) :
    evaluate check_1dd54055c470_21 f = .opposed ↔ Opposed check_1dd54055c470_21 f :=
  opposed_iff _ _
example : probes check_1dd54055c470_21 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第二十九条（节选）　市、县级市人民政府应当划定海上休闲活动区域，并向社会公布。
并列义务
-/
def check_8fc48d1f0467_29 : Clause := .both "市、县级市人民政府" "划定海上休闲活动区域" "向社会公布"
theorem rule_8fc48d1f0467_29 (f : Key → Fact) :
    evaluate check_8fc48d1f0467_29 f = .opposed ↔ Opposed check_8fc48d1f0467_29 f :=
  opposed_iff _ _
example : probes check_8fc48d1f0467_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第三十条（节选）　使用休闲旅游船舶从事经营性海上休闲活动的，休闲旅游船舶经营人应当依法取得交通运输行政管理部门的营运许可。
条件义务
-/
def check_8fc48d1f0467_30 : Clause := .duty "使用休闲旅游船舶从事经营性海上休闲活动的" "休闲旅游船舶经营人" "依法取得交通运输行政管理部门的营运许可"
theorem rule_8fc48d1f0467_30 (f : Key → Fact) :
    evaluate check_8fc48d1f0467_30 f = .opposed ↔ Opposed check_8fc48d1f0467_30 f :=
  opposed_iff _ _
example : probes check_8fc48d1f0467_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d725a00a6b
原文节选
第十九条（节选）　投入使用的海洋牧场平台达到报废标准的，其所有人或者经营人应当依法拆除。
条件义务
-/
def check_d5cae19aab85_19 : Clause := .duty "投入使用的海洋牧场平台达到报废标准的" "其所有人或者经营人" "依法拆除"
theorem rule_d5cae19aab85_19 (f : Key → Fact) :
    evaluate check_d5cae19aab85_19 f = .opposed ↔ Opposed check_d5cae19aab85_19 f :=
  opposed_iff _ _
example : probes check_d5cae19aab85_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第十七条（节选）　未取得取水许可证和采矿许可证的，不得开采温泉资源。
条件禁止
-/
def check_5aebaae81f5b_17 : Clause := .ban "未取得取水许可证和采矿许可证的" "" "开采温泉资源"
theorem rule_5aebaae81f5b_17 (f : Key → Fact) :
    evaluate check_5aebaae81f5b_17 f = .opposed ↔ Opposed check_5aebaae81f5b_17 f :=
  opposed_iff _ _
example : probes check_5aebaae81f5b_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《威海市温泉资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3580269232e3
原文节选
第十九条（节选）　温泉资源开采单位需要变更井位等事项的，应当依法向取水许可和采矿许可的审批机关办理有关手续。
条件义务
-/
def check_5aebaae81f5b_19 : Clause := .duty "温泉资源开采单位需要变更井位等事项的" "" "依法向取水许可和采矿许可的审批机关办理有关手续"
theorem rule_5aebaae81f5b_19 (f : Key → Fact) :
    evaluate check_5aebaae81f5b_19 f = .opposed ↔ Opposed check_5aebaae81f5b_19 f :=
  opposed_iff _ _
example : probes check_5aebaae81f5b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第三十七条（节选）　在人行道上施划临时停车泊位的，不得妨碍行人正常通行。
条件禁止
-/
def check_a351da003a05_37 : Clause := .ban "在人行道上施划临时停车泊位的" "" "妨碍行人正常通行"
theorem rule_a351da003a05_37 (f : Key → Fact) :
    evaluate check_a351da003a05_37 f = .opposed ↔ Opposed check_a351da003a05_37 f :=
  opposed_iff _ _
example : probes check_a351da003a05_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第五十条（节选）　建筑物未预留通道的，应当采用开挖沟槽或者铺设线管、线槽的方式敷设。
条件义务
-/
def check_a351da003a05_50 : Clause := .duty "建筑物未预留通道的" "" "采用开挖沟槽或者铺设线管、线槽的方式敷设"
theorem rule_a351da003a05_50 (f : Key → Fact) :
    evaluate check_a351da003a05_50 f = .opposed ↔ Opposed check_a351da003a05_50 f :=
  opposed_iff _ _
example : probes check_a351da003a05_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第七十三条（节选）　志愿者参加志愿服务活动的，所在单位应当给予支持。
条件义务
-/
def check_a351da003a05_73 : Clause := .duty "志愿者参加志愿服务活动的" "所在单位" "给予支持"
theorem rule_a351da003a05_73 (f : Key → Fact) :
    evaluate check_a351da003a05_73 f = .opposed ↔ Opposed check_a351da003a05_73 f :=
  opposed_iff _ _
example : probes check_a351da003a05_73 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第二十九条（节选）　用水设施、设备损坏造成跑水、冒水、滴水、漏水的，应当及时维修。
条件义务
-/
def check_96c2df1d4fe3_29 : Clause := .duty "用水设施、设备损坏造成跑水、冒水、滴水、漏水的" "" "及时维修"
theorem rule_96c2df1d4fe3_29 (f : Key → Fact) :
    evaluate check_96c2df1d4fe3_29 f = .opposed ↔ Opposed check_96c2df1d4fe3_29 f :=
  opposed_iff _ _
example : probes check_96c2df1d4fe3_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第十三条（节选）　市、区（县级市）人民政府应当在饮用水水源保护区边界设立明显的地理界标和警示标志，并在饮用水水源一级保护区重点地段设置隔离防护设施。
并列义务
-/
def check_ccbaa8488601_13 : Clause := .both "市、区（县级市）人民政府" "在饮用水水源保护区边界设立明显的地理界标和警示标志" "在饮用水水源一级保护区重点地段设置隔离防护设施"
theorem rule_ccbaa8488601_13 (f : Key → Fact) :
    evaluate check_ccbaa8488601_13 f = .opposed ↔ Opposed check_ccbaa8488601_13 f :=
  opposed_iff _ _
example : probes check_ccbaa8488601_13 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第十七条（节选）　县级人民政府公安机关应当划定限制装载有毒有害物质车辆通行的区域，并设置明显标志。
并列义务
-/
def check_ccbaa8488601_17 : Clause := .both "县级人民政府公安机关" "划定限制装载有毒有害物质车辆通行的区域" "设置明显标志"
theorem rule_ccbaa8488601_17 (f : Key → Fact) :
    evaluate check_ccbaa8488601_17 f = .opposed ↔ Opposed check_ccbaa8488601_17 f :=
  opposed_iff _ _
example : probes check_ccbaa8488601_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第二十六条（节选）　市、区（县级市）人民政府应当制定退耕还林实施方案，并组织实施。
并列义务
-/
def check_ccbaa8488601_26 : Clause := .both "市、区（县级市）人民政府" "制定退耕还林实施方案" "组织实施"
theorem rule_ccbaa8488601_26 (f : Key → Fact) :
    evaluate check_ccbaa8488601_26 f = .opposed ↔ Opposed check_ccbaa8488601_26 f :=
  opposed_iff _ _
example : probes check_ccbaa8488601_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《威海市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a024073fc05fb7
原文节选
第二十九条（节选）　市、区（县级市）生态环境主管部门、水文机构应当依法做好饮用水水源地水质监测工作，并依法向社会公开饮用水水源地水质状况信息。
并列义务
-/
def check_ccbaa8488601_29 : Clause := .both "市、区（县级市）生态环境主管部门、水文机构" "依法做好饮用水水源地水质监测工作" "依法向社会公开饮用水水源地水质状况信息"
theorem rule_ccbaa8488601_29 (f : Key → Fact) :
    evaluate check_ccbaa8488601_29 f = .opposed ↔ Opposed check_ccbaa8488601_29 f :=
  opposed_iff _ _
example : probes check_ccbaa8488601_29 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
