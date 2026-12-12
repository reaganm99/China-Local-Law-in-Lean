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

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第二十八条（节选）　农业农村行政主管部门应当及时采取必要的控制处理措施，并按照国家规定的程序上报。
并列义务
-/
def check_771c48d5516c_28 : Clause := .both "农业农村行政主管部门" "及时采取必要的控制处理措施" "按照国家规定的程序上报"
theorem rule_771c48d5516c_28 (f : Key → Fact) :
    evaluate check_771c48d5516c_28 f = .opposed ↔ Opposed check_771c48d5516c_28 f :=
  opposed_iff _ _
example : probes check_771c48d5516c_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第二十九条（节选）　单位或者个人发现犬尸的，应当及时报告相关部门。
条件义务
-/
def check_771c48d5516c_29 : Clause := .duty "单位或者个人发现犬尸的" "" "及时报告相关部门"
theorem rule_771c48d5516c_29 (f : Key → Fact) :
    evaluate check_771c48d5516c_29 f = .opposed ↔ Opposed check_771c48d5516c_29 f :=
  opposed_iff _ _
example : probes check_771c48d5516c_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第三十条（节选）　从事犬只经营、诊疗活动的，应当依法办理市场主体登记。
条件义务
-/
def check_771c48d5516c_30 : Clause := .duty "从事犬只经营、诊疗活动的" "" "依法办理市场主体登记"
theorem rule_771c48d5516c_30 (f : Key → Fact) :
    evaluate check_771c48d5516c_30 f = .opposed ↔ Opposed check_771c48d5516c_30 f :=
  opposed_iff _ _
example : probes check_771c48d5516c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第七条（节选）　省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入立法计划的，市人民代表大会及其常务委员会应当避免就同一事项制定地方性法规。
条件义务
-/
def check_f406f8e72cc4_7 : Clause := .duty "省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入立法计划的" "市人民代表大会及其常务委员会" "避免就同一事项制定地方性法规"
theorem rule_f406f8e72cc4_7 (f : Key → Fact) :
    evaluate check_f406f8e72cc4_7 f = .opposed ↔ Opposed check_f406f8e72cc4_7 f :=
  opposed_iff _ _
example : probes check_f406f8e72cc4_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第八条（节选）　市有关部门和单位申报列入市人民代表大会常务委员会立法计划的立法项目的，应当按照规定提出制定该地方性法规的可行性报告、地方性法规草案建议稿和相关材料。
条件义务
-/
def check_f406f8e72cc4_8 : Clause := .duty "市有关部门和单位申报列入市人民代表大会常务委员会立法计划的立法项目的" "" "按照规定提出制定该地方性法规的可行性报告、地方性法规草案建议稿和相关材料"
theorem rule_f406f8e72cc4_8 (f : Key → Fact) :
    evaluate check_f406f8e72cc4_8 f = .opposed ↔ Opposed check_f406f8e72cc4_8 f :=
  opposed_iff _ _
example : probes check_f406f8e72cc4_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第十二条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_f406f8e72cc4_12 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_f406f8e72cc4_12 (f : Key → Fact) :
    evaluate check_f406f8e72cc4_12 f = .opposed ↔ Opposed check_f406f8e72cc4_12 f :=
  opposed_iff _ _
example : probes check_f406f8e72cc4_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第二十七条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_f406f8e72cc4_27 : Clause := .duty "不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_f406f8e72cc4_27 (f : Key → Fact) :
    evaluate check_f406f8e72cc4_27 f = .opposed ↔ Opposed check_f406f8e72cc4_27 f :=
  opposed_iff _ _
example : probes check_f406f8e72cc4_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第三十八条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_f406f8e72cc4_38 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_f406f8e72cc4_38 (f : Key → Fact) :
    evaluate check_f406f8e72cc4_38 f = .opposed ↔ Opposed check_f406f8e72cc4_38 f :=
  opposed_iff _ _
example : probes check_f406f8e72cc4_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第五十三条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_f406f8e72cc4_53 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_f406f8e72cc4_53 (f : Key → Fact) :
    evaluate check_f406f8e72cc4_53 f = .opposed ↔ Opposed check_f406f8e72cc4_53 f :=
  opposed_iff _ _
example : probes check_f406f8e72cc4_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市国家级海洋特别保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8cc427469f4
原文节选
第六条（节选）　保护区所在地乡(镇)人民政府应当履行属地管理职责，并协助保护区管理机构及有关主管部门做好保护区的相关工作。
并列义务
-/
def check_8ea69aa23dd1_6 : Clause := .both "保护区所在地乡(镇)人民政府" "履行属地管理职责" "协助保护区管理机构及有关主管部门做好保护区的相关工作"
theorem rule_8ea69aa23dd1_6 (f : Key → Fact) :
    evaluate check_8ea69aa23dd1_6 f = .opposed ↔ Opposed check_8ea69aa23dd1_6 f :=
  opposed_iff _ _
example : probes check_8ea69aa23dd1_6 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第十一条（节选）　因城市建设需要调整城市绿地控制线的，应当依法报原审批机关批准。
条件义务
-/
def check_c4dc3e24eb88_11 : Clause := .duty "因城市建设需要调整城市绿地控制线的" "" "依法报原审批机关批准"
theorem rule_c4dc3e24eb88_11 (f : Key → Fact) :
    evaluate check_c4dc3e24eb88_11 f = .opposed ↔ Opposed check_c4dc3e24eb88_11 f :=
  opposed_iff _ _
example : probes check_c4dc3e24eb88_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第十七条（节选）　市、县（区）人民政府应当划定旧城区林荫道路的保护范围，并予以公布。
并列义务
-/
def check_c4dc3e24eb88_17 : Clause := .both "市、县（区）人民政府" "划定旧城区林荫道路的保护范围" "予以公布"
theorem rule_c4dc3e24eb88_17 (f : Key → Fact) :
    evaluate check_c4dc3e24eb88_17 f = .opposed ↔ Opposed check_c4dc3e24eb88_17 f :=
  opposed_iff _ _
example : probes check_c4dc3e24eb88_17 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第二十四条（节选）　城市绿化行政主管部门应当对养护管理责任人的养护管理工作进行监督、检查，并给予技术指导。
并列义务
-/
def check_c4dc3e24eb88_24 : Clause := .both "城市绿化行政主管部门" "对养护管理责任人的养护管理工作进行监督、检查" "给予技术指导"
theorem rule_c4dc3e24eb88_24 (f : Key → Fact) :
    evaluate check_c4dc3e24eb88_24 f = .opposed ↔ Opposed check_c4dc3e24eb88_24 f :=
  opposed_iff _ _
example : probes check_c4dc3e24eb88_24 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第二十八条（节选）　树木生长影响市政管线、交通安全以及居民采光、通风或者居住安全的，养护管理责任人应当及时修剪。
条件义务
-/
def check_c4dc3e24eb88_28 : Clause := .duty "树木生长影响市政管线、交通安全以及居民采光、通风或者居住安全的" "养护管理责任人" "及时修剪"
theorem rule_c4dc3e24eb88_28 (f : Key → Fact) :
    evaluate check_c4dc3e24eb88_28 f = .opposed ↔ Opposed check_c4dc3e24eb88_28 f :=
  opposed_iff _ _
example : probes check_c4dc3e24eb88_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce16afc23094
原文节选
第十条（节选）　出租汽车经营者暂停或者终止经营的，应当依法办理相关手续。
条件义务
-/
def check_f6201bbfb285_10 : Clause := .duty "出租汽车经营者暂停或者终止经营的" "" "依法办理相关手续"
theorem rule_f6201bbfb285_10 (f : Key → Fact) :
    evaluate check_f6201bbfb285_10 f = .opposed ↔ Opposed check_f6201bbfb285_10 f :=
  opposed_iff _ _
example : probes check_f6201bbfb285_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第二十条（节选）　确需变更的，应当按原审批程序办理变更手续。
条件义务
-/
def check_ac2e5769b9c7_20 : Clause := .duty "确需变更的" "" "按原审批程序办理变更手续"
theorem rule_ac2e5769b9c7_20 (f : Key → Fact) :
    evaluate check_ac2e5769b9c7_20 f = .opposed ↔ Opposed check_ac2e5769b9c7_20 f :=
  opposed_iff _ _
example : probes check_ac2e5769b9c7_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第二十四条（节选）　利用公共场地、公共设施等公共载体设置户外商业广告的，应当通过拍卖、招标等公平竞争的方式取得使用权。
条件义务
-/
def check_ac2e5769b9c7_24 : Clause := .duty "利用公共场地、公共设施等公共载体设置户外商业广告的" "" "通过拍卖、招标等公平竞争的方式取得使用权"
theorem rule_ac2e5769b9c7_24 (f : Key → Fact) :
    evaluate check_ac2e5769b9c7_24 f = .opposed ↔ Opposed check_ac2e5769b9c7_24 f :=
  opposed_iff _ _
example : probes check_ac2e5769b9c7_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第二十九条（节选）　依法设置的户外广告和招牌在设置期间因城市规划调整和公共利益需要提前拆除的，应当依法给予补偿。
条件义务
-/
def check_ac2e5769b9c7_29 : Clause := .duty "依法设置的户外广告和招牌在设置期间因城市规划调整和公共利益需要提前拆除的" "" "依法给予补偿"
theorem rule_ac2e5769b9c7_29 (f : Key → Fact) :
    evaluate check_ac2e5769b9c7_29 f = .opposed ↔ Opposed check_ac2e5769b9c7_29 f :=
  opposed_iff _ _
example : probes check_ac2e5769b9c7_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第十四条（节选）　船舶生活污水经处置单位处理后排入市政排水管网的，处置单位应当依法取得城镇污水排入排水管网许可证。
条件义务
-/
def check_490b523c692c_14 : Clause := .duty "船舶生活污水经处置单位处理后排入市政排水管网的" "处置单位" "依法取得城镇污水排入排水管网许可证"
theorem rule_490b523c692c_14 (f : Key → Fact) :
    evaluate check_490b523c692c_14 f = .opposed ↔ Opposed check_490b523c692c_14 f :=
  opposed_iff _ _
example : probes check_490b523c692c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第十六条（节选）　船舶含有毒有害液体物质污水不能达标排放的，应当由具备相应能力的船舶污染物接收单位接收。
条件义务
-/
def check_490b523c692c_16 : Clause := .duty "船舶含有毒有害液体物质污水不能达标排放的" "" "由具备相应能力的船舶污染物接收单位接收"
theorem rule_490b523c692c_16 (f : Key → Fact) :
    evaluate check_490b523c692c_16 f = .opposed ↔ Opposed check_490b523c692c_16 f :=
  opposed_iff _ _
example : probes check_490b523c692c_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第二十四条（节选）　处置危险废物的，应当按照国家有关规定取得相应的资质。
条件义务
-/
def check_490b523c692c_24 : Clause := .duty "处置危险废物的" "" "按照国家有关规定取得相应的资质"
theorem rule_490b523c692c_24 (f : Key → Fact) :
    evaluate check_490b523c692c_24 f = .opposed ↔ Opposed check_490b523c692c_24 f :=
  opposed_iff _ _
example : probes check_490b523c692c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第二十八条（节选）　港口、码头、装卸站和从事船舶修造的单位应当在船舶污染物的产生点、贮存场所、出入口以及单位内部的运输路径设置符合技术规范的视频监控设施，并保证其正常运行。
并列义务
-/
def check_490b523c692c_28 : Clause := .both "港口、码头、装卸站和从事船舶修造的单位" "在船舶污染物的产生点、贮存场所、出入口以及单位内部的运输路径设置符合技术规范的视频监控设施" "保证其正常运行"
theorem rule_490b523c692c_28 (f : Key → Fact) :
    evaluate check_490b523c692c_28 f = .opposed ↔ Opposed check_490b523c692c_28 f :=
  opposed_iff _ _
example : probes check_490b523c692c_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第四十六条（节选）　物业服务企业决定在合同期限届满后不再提供物业服务的，应当在届满九十日前书面通知业主委员会。
条件义务
-/
def check_74c4a0b62f43_46 : Clause := .duty "物业服务企业决定在合同期限届满后不再提供物业服务的" "" "在届满九十日前书面通知业主委员会"
theorem rule_74c4a0b62f43_46 (f : Key → Fact) :
    evaluate check_74c4a0b62f43_46 f = .opposed ↔ Opposed check_74c4a0b62f43_46 f :=
  opposed_iff _ _
example : probes check_74c4a0b62f43_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第五十五条（节选）　物业管理区域内既有住宅需要加装电梯的，应当符合规划、建设、特种设备、消防等方面的法律、法规、安全技术规范以及标准要求。
条件义务
-/
def check_74c4a0b62f43_55 : Clause := .duty "物业管理区域内既有住宅需要加装电梯的" "" "符合规划、建设、特种设备、消防等方面的法律、法规、安全技术规范以及标准要求"
theorem rule_74c4a0b62f43_55 (f : Key → Fact) :
    evaluate check_74c4a0b62f43_55 f = .opposed ↔ Opposed check_74c4a0b62f43_55 f :=
  opposed_iff _ _
example : probes check_74c4a0b62f43_55 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文节选
第十九条（节选）　停泊舟山区域的船舶需要瓶装燃气作为生活用气的，瓶装燃气经营者应当以船舶登记名称和船长身份信息进行实名登记。
条件义务
-/
def check_d280b65c46e7_19 : Clause := .duty "停泊舟山区域的船舶需要瓶装燃气作为生活用气的" "瓶装燃气经营者" "以船舶登记名称和船长身份信息进行实名登记"
theorem rule_d280b65c46e7_19 (f : Key → Fact) :
    evaluate check_d280b65c46e7_19 f = .opposed ↔ Opposed check_d280b65c46e7_19 f :=
  opposed_iff _ _
example : probes check_d280b65c46e7_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第二十六条（节选）　在保修期限内出现质量问题的，应当依法予以免费修理或者更换。
条件义务
-/
def check_c08b5b96b71b_26 : Clause := .duty "在保修期限内出现质量问题的" "" "依法予以免费修理或者更换"
theorem rule_c08b5b96b71b_26 (f : Key → Fact) :
    evaluate check_c08b5b96b71b_26 f = .opposed ↔ Opposed check_c08b5b96b71b_26 f :=
  opposed_iff _ _
example : probes check_c08b5b96b71b_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第三十三条（节选）　因电梯事故造成人身伤害的，电梯使用单位应当组织做好受伤人员的救助工作。
条件义务
-/
def check_c08b5b96b71b_33 : Clause := .duty "因电梯事故造成人身伤害的" "电梯使用单位" "组织做好受伤人员的救助工作"
theorem rule_c08b5b96b71b_33 (f : Key → Fact) :
    evaluate check_c08b5b96b71b_33 f = .opposed ↔ Opposed check_c08b5b96b71b_33 f :=
  opposed_iff _ _
example : probes check_c08b5b96b71b_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《舟山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cd1e3e6336a
原文节选
第三十五条（节选）　电梯相关信息已录入智慧电梯管理应用的，市场监督管理部门不得要求相关单位和机构重复提交。
条件禁止
-/
def check_c08b5b96b71b_35 : Clause := .ban "电梯相关信息已录入智慧电梯管理应用的" "市场监督管理部门" "要求相关单位和机构重复提交"
theorem rule_c08b5b96b71b_35 (f : Key → Fact) :
    evaluate check_c08b5b96b71b_35 f = .opposed ↔ Opposed check_c08b5b96b71b_35 f :=
  opposed_iff _ _
example : probes check_c08b5b96b71b_35 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
