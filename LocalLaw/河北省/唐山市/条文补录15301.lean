import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第八条（节选）　税务机关应当持续优化税务服务，依法精简办税资料和流程，简并申报缴税次数，压减办税时间，拓宽办税渠道，逐步实现全程网上办税；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e0e297951f33_8 : Rule :=
  ⟨"税务机关", "税务机关", "", "持续优化税务服务，依法精简办税资料和流程，简并申报缴税次数，压减办税时间，拓宽办税渠道，逐步实现全程网上办税", .duty⟩
theorem rule_e0e297951f33_8 (e : Evidence) :
    review check_e0e297951f33_8 e = outcome check_e0e297951f33_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0e297951f33_8.context = .yes ∧ e.party check_e0e297951f33_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0e297951f33_8.action = .yes ∧ qualification check_e0e297951f33_8 e = .yes :=
  review_iff check_e0e297951f33_8 e
example : tests check_e0e297951f33_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第二十四条（节选）　市、县级人民政府应当加强城市规划、建设和治理，加快城市更新，营造生态优美宜居、城市文明和谐、社会平安稳定、公共服务完善的城市环境和鼓励创新创业、亲商安商的氛围，打造有利于大众创业万众创新、有利于经营主体发展的区域特色营商环境品牌。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e0e297951f33_24 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "加强城市规划、建设和治理，加快城市更新，营造生态优美宜居、城市文明和谐、社会平安稳定、公共服务完善的城市环境和鼓励创新创业、亲商安商的氛围，打造有利于大众创业万众创新、有利于经营主体发展的区域特色营商环境品牌", .duty⟩
theorem rule_e0e297951f33_24 (e : Evidence) :
    review check_e0e297951f33_24 e = outcome check_e0e297951f33_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0e297951f33_24.context = .yes ∧ e.party check_e0e297951f33_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0e297951f33_24.action = .yes ∧ qualification check_e0e297951f33_24 e = .yes :=
  review_iff check_e0e297951f33_24 e
example : tests check_e0e297951f33_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第十八条（节选）　通过提供虚假材料或者信息取得的养犬登记证、犬牌无效，应当由公安机关依法予以吊销。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95c68c1d4b17_18 : Rule :=
  ⟨"通过提供虚假材料或者信息取得的养犬登记证、犬牌无效，", "本分句依上下文确定的适用主体", "", "由公安机关依法予以吊销", .duty⟩
theorem rule_95c68c1d4b17_18 (e : Evidence) :
    review check_95c68c1d4b17_18 e = outcome check_95c68c1d4b17_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_95c68c1d4b17_18.context = .yes ∧ e.party check_95c68c1d4b17_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95c68c1d4b17_18.action = .yes ∧ qualification check_95c68c1d4b17_18 e = .yes :=
  review_iff check_95c68c1d4b17_18 e
example : tests check_95c68c1d4b17_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bc3006d017bc9752a6910c6
原文节选
第二十九条（节选）　养犬人或者管理人未尽看管责任，致使犬只危害交通安全，造成交通事故的，应当依法承担相应的民事责任；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_95c68c1d4b17_29 : Rule :=
  ⟨"养犬人或者管理人未尽看管责任，致使犬只危害交通安全，造成交通事故的，", "本分句依上下文确定的适用主体", "依法", "承担相应的民事责任", .duty⟩
theorem rule_95c68c1d4b17_29 (e : Evidence) :
    review check_95c68c1d4b17_29 e = outcome check_95c68c1d4b17_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_95c68c1d4b17_29.context = .yes ∧ e.party check_95c68c1d4b17_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_95c68c1d4b17_29.action = .yes ∧ qualification check_95c68c1d4b17_29 e = .yes :=
  review_iff check_95c68c1d4b17_29 e
example : tests check_95c68c1d4b17_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第四十五条（节选）　新建、改建、扩建的二次供水设施，产权人应当依法委托供水单位统一维护管理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8f7c494d0a49_45 : Rule :=
  ⟨"新建、改建、扩建的二次供水设施，产权人", "本分句依上下文确定的适用主体", "依法", "委托供水单位统一维护管理", .duty⟩
theorem rule_8f7c494d0a49_45 (e : Evidence) :
    review check_8f7c494d0a49_45 e = outcome check_8f7c494d0a49_45.mode true ↔ e.sameEvent = true ∧
    e.applies check_8f7c494d0a49_45.context = .yes ∧ e.party check_8f7c494d0a49_45.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8f7c494d0a49_45.action = .yes ∧ qualification check_8f7c494d0a49_45 e = .yes :=
  review_iff check_8f7c494d0a49_45 e
example : tests check_8f7c494d0a49_45 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《唐山市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c1091ef981f6e
原文节选
第九条（节选）　在不影响正常通行的情况下，生态环境主管部门会同公安机关交通管理部门，对在道路上行驶的机动车，可以通过遥感监测、摄像拍照、现场检测等措施对机动车大气污染物排放状况进行监督抽测。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_30e7bc99428b_9 : Rule :=
  ⟨"在不影响正常通行的情况下，生态环境主管部门会同公安机关交通管理部门，对在道路上行驶的机动车，", "本分句依上下文确定的适用主体", "", "通过遥感监测、摄像拍照、现场检测等措施对机动车大气污染物排放状况进行监督抽测", .choice⟩
theorem rule_30e7bc99428b_9 (e : Evidence) :
    review check_30e7bc99428b_9 e = outcome check_30e7bc99428b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_30e7bc99428b_9.context = .yes ∧ e.party check_30e7bc99428b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_30e7bc99428b_9.action = .yes ∧ qualification check_30e7bc99428b_9 e = .yes :=
  review_iff check_30e7bc99428b_9 e
example : tests check_30e7bc99428b_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第四条（节选）　工业遗产的保护与利用，应当发挥工业遗产所有权人的主体作用，坚持政府引导、社会参与，科学规划、分类管理，保护优先、合理利用，动态传承、高质量发展的原则。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ea45c1d5c9d0_4 : Rule :=
  ⟨"工业遗产的保护与利用，", "本分句依上下文确定的适用主体", "", "发挥工业遗产所有权人的主体作用，坚持政府引导、社会参与，科学规划、分类管理，保护优先、合理利用，动态传承、高质量发展的原则", .duty⟩
theorem rule_ea45c1d5c9d0_4 (e : Evidence) :
    review check_ea45c1d5c9d0_4 e = outcome check_ea45c1d5c9d0_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_ea45c1d5c9d0_4.context = .yes ∧ e.party check_ea45c1d5c9d0_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ea45c1d5c9d0_4.action = .yes ∧ qualification check_ea45c1d5c9d0_4 e = .yes :=
  review_iff check_ea45c1d5c9d0_4 e
example : tests check_ea45c1d5c9d0_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第三十条（节选）　港口危险货物储存单位主要负责人和安全管理人员应当接受市海洋口岸和港航行政管理部门组织的安全生产知识和管理能力考核；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_931d96bd138a_30 : Rule :=
  ⟨"港口危险货物储存单位主要负责人和安全管理人员", "港口危险货物储存单位主要负责人和安全管理人员", "", "接受市海洋口岸和港航行政管理部门组织的安全生产知识和管理能力考核", .duty⟩
theorem rule_931d96bd138a_30 (e : Evidence) :
    review check_931d96bd138a_30 e = outcome check_931d96bd138a_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_931d96bd138a_30.context = .yes ∧ e.party check_931d96bd138a_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_931d96bd138a_30.action = .yes ∧ qualification check_931d96bd138a_30 e = .yes :=
  review_iff check_931d96bd138a_30 e
example : tests check_931d96bd138a_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第十六条（节选）　国家机关、社会团体、企业事业单位和其他组织及个人应当采取病媒生物预防控制措施，将病媒生物密度控制在国家规定的标准范围内。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7a147b275d23_16 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位和其他组织及个人", "国家机关、社会团体、企业事业单位和其他组织及个人", "", "采取病媒生物预防控制措施，将病媒生物密度控制在国家规定的标准范围内", .duty⟩
theorem rule_7a147b275d23_16 (e : Evidence) :
    review check_7a147b275d23_16 e = outcome check_7a147b275d23_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_7a147b275d23_16.context = .yes ∧ e.party check_7a147b275d23_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7a147b275d23_16.action = .yes ∧ qualification check_7a147b275d23_16 e = .yes :=
  review_iff check_7a147b275d23_16 e
example : tests check_7a147b275d23_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市献血用血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b5a18379d
原文节选
第七条（节选）　采供血机构应当向献血公民发放无偿献血证。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_effd397e1e1c_7 : Rule :=
  ⟨"采供血机构", "采供血机构", "", "向献血公民发放无偿献血证", .duty⟩
theorem rule_effd397e1e1c_7 (e : Evidence) :
    review check_effd397e1e1c_7 e = outcome check_effd397e1e1c_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_effd397e1e1c_7.context = .yes ∧ e.party check_effd397e1e1c_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_effd397e1e1c_7.action = .yes ∧ qualification check_effd397e1e1c_7 e = .yes :=
  review_iff check_effd397e1e1c_7 e
example : tests check_effd397e1e1c_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第十四条（节选）　市、县级人民政府应当加强自然保护地体系建设，对重要生态系统和物种资源实施强制性保护，防止人为因素造成自然生态和自然文化遗产原真性、完整性的破坏。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9474c35c808_14 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "加强自然保护地体系建设，对重要生态系统和物种资源实施强制性保护，防止人为因素造成自然生态和自然文化遗产原真性、完整性的破坏", .duty⟩
theorem rule_f9474c35c808_14 (e : Evidence) :
    review check_f9474c35c808_14 e = outcome check_f9474c35c808_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9474c35c808_14.context = .yes ∧ e.party check_f9474c35c808_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9474c35c808_14.action = .yes ∧ qualification check_f9474c35c808_14 e = .yes :=
  review_iff check_f9474c35c808_14 e
example : tests check_f9474c35c808_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第二十四条（节选）　加快岸电设施建设，积极推进靠港船舶岸基供电，实行港口码头岸基供电管理，新建码头应当规划、设计和建设岸基供电设施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f9474c35c808_24 : Rule :=
  ⟨"加快岸电设施建设，积极推进靠港船舶岸基供电，实行港口码头岸基供电管理，新建码头", "本分句依上下文确定的适用主体", "", "规划、设计和建设岸基供电设施", .duty⟩
theorem rule_f9474c35c808_24 (e : Evidence) :
    review check_f9474c35c808_24 e = outcome check_f9474c35c808_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_f9474c35c808_24.context = .yes ∧ e.party check_f9474c35c808_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f9474c35c808_24.action = .yes ∧ qualification check_f9474c35c808_24 e = .yes :=
  review_iff check_f9474c35c808_24 e
example : tests check_f9474c35c808_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第五条（节选）　发展改革、财政、公安、教育、生态环境、住房和城乡建设、交通运输、市场监管、地方金融监管、应急管理、工业和信息化、卫生健康、商务、司法行政、民政、税务等部门和人民法院、人民检察院、中国人民银行唐山市中心支行，应当在各自职责范围内做好社会信用建设工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a34b40b41280_5 : Rule :=
  ⟨"发展改革、财政、公安、教育、生态环境、住房和城乡建设、交通运输、市场监管、地方金融监管、应急管理、工业和信息化、卫生健康、商务、司法行政、民政、税务等部门和人民法院、人民检察院、中国人民银行唐山市中心支行，", "本分句依上下文确定的适用主体", "", "在各自职责范围内做好社会信用建设工作", .duty⟩
theorem rule_a34b40b41280_5 (e : Evidence) :
    review check_a34b40b41280_5 e = outcome check_a34b40b41280_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_a34b40b41280_5.context = .yes ∧ e.party check_a34b40b41280_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a34b40b41280_5.action = .yes ∧ qualification check_a34b40b41280_5 e = .yes :=
  review_iff check_a34b40b41280_5 e
example : tests check_a34b40b41280_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第九条（节选）　行业、区域工资集体协商应当就最低支付工资、计时工资、计件单价和劳动定额等进行协商。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eebbfd0624f9_9 : Rule :=
  ⟨"行业、区域工资集体协商", "本分句依上下文确定的适用主体", "", "就最低支付工资、计时工资、计件单价和劳动定额等进行协商", .duty⟩
theorem rule_eebbfd0624f9_9 (e : Evidence) :
    review check_eebbfd0624f9_9 e = outcome check_eebbfd0624f9_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_eebbfd0624f9_9.context = .yes ∧ e.party check_eebbfd0624f9_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eebbfd0624f9_9.action = .yes ∧ qualification check_eebbfd0624f9_9 e = .yes :=
  review_iff check_eebbfd0624f9_9 e
example : tests check_eebbfd0624f9_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第九条（节选）　网信部门及其他有关部门应当加强对未成年人网络保护工作的监督检查，依法惩处利用网络从事危害未成年人身心健康的活动，监督网络产品和服务提供者履行预防未成年人沉迷网络的义务，为未成年人提供安全、健康的网络环境。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81ba530044de_9 : Rule :=
  ⟨"网信部门及其他有关部门", "网信部门及其他有关部门", "", "加强对未成年人网络保护工作的监督检查，依法惩处利用网络从事危害未成年人身心健康的活动，监督网络产品和服务提供者履行预防未成年人沉迷网络的义务，为未成年人提供安全、健康的网络环境", .duty⟩
theorem rule_81ba530044de_9 (e : Evidence) :
    review check_81ba530044de_9 e = outcome check_81ba530044de_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_81ba530044de_9.context = .yes ∧ e.party check_81ba530044de_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81ba530044de_9.action = .yes ∧ qualification check_81ba530044de_9 e = .yes :=
  review_iff check_81ba530044de_9 e
example : tests check_81ba530044de_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第四十四条（节选）　依法进行查询的单位和个人应当严格按照查询目的和使用范围使用有关信息，严格遵守保密义务，并按要求签署保密承诺书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81ba530044de_44 : Rule :=
  ⟨"依法进行查询的单位和个人", "依法进行查询的单位和个人", "", "严格按照查询目的和使用范围使用有关信息，严格遵守保密义务，并按要求签署保密承诺书", .duty⟩
theorem rule_81ba530044de_44 (e : Evidence) :
    review check_81ba530044de_44 e = outcome check_81ba530044de_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_81ba530044de_44.context = .yes ∧ e.party check_81ba530044de_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81ba530044de_44.action = .yes ∧ qualification check_81ba530044de_44 e = .yes :=
  review_iff check_81ba530044de_44 e
example : tests check_81ba530044de_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
