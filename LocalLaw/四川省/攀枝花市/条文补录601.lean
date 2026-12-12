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

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第十六条（节选）　新建、改建、扩建经过噪声敏感建筑物集中区域的高速公路、城市高架、铁路和城市轨道交通线路等的，建设单位应当在可能造成噪声污染的重点路段采取铺设低噪声路面材料、设置声屏障、种植绿化带或者其他减少振动、降低噪声的措施，符合有关交通基础设施工程技术规范以及标准要求。
分句条件义务
-/
def check_c131f019448e_16 : Branch := ⟨.d, "新建、改建、扩建经过噪声敏感建筑物集中区域的高速公路、城市高架、铁路和城市轨道交通线路等的", "建设单位", "在可能造成噪声污染的重点路段采取铺设低噪声路面材料、设置声屏障、种植绿化带或者其他减少振动、降低噪声的措施，符合有关交通基础设施工程技术规范以及标准要求", ""⟩
theorem rule_c131f019448e_16 (e) :
    evaluate check_c131f019448e_16 e = .opposed ↔ Violated check_c131f019448e_16 e :=
  conflict_iff _ _
example : tests check_c131f019448e_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《攀枝花市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0423da4dd5e16
原文节选
第二十六条（节选）　新区开发、旧城改建、住宅小区建设、城市道路拓建以及其他大型公用建筑建设时，应当按照环境卫生设施设置规定和标准配套建设公共厕所、垃圾中转站等环境卫生设施，并与其主体工程同时设计、同时施工、同时验收、同时投入使用。
条件下的两项义务
-/
def check_f6dbdcda5567_26 : Branch := ⟨.dd, "新区开发、旧城改建、住宅小区建设、城市道路拓建以及其他大型公用建筑建设时", "", "按照环境卫生设施设置规定和标准配套建设公共厕所、垃圾中转站等环境卫生设施", "与其主体工程同时设计、同时施工、同时验收、同时投入使用"⟩
theorem rule_f6dbdcda5567_26 (e) :
    evaluate check_f6dbdcda5567_26 e = .opposed ↔ Violated check_f6dbdcda5567_26 e :=
  conflict_iff _ _
example : tests check_f6dbdcda5567_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第十四条（节选）　项目建设经批准占用耕地的，建设单位应当依法将所占用耕地耕作层的土壤进行剥离，用于新开垦耕地、劣质地或者其他耕地的土壤改良、被污染耕地的治理、高标准农田建设、土地复垦等。
分句条件义务
-/
def check_bfeb50896226_14 : Branch := ⟨.d, "项目建设经批准占用耕地的", "建设单位", "依法将所占用耕地耕作层的土壤进行剥离，用于新开垦耕地、劣质地或者其他耕地的土壤改良、被污染耕地的治理、高标准农田建设、土地复垦等", ""⟩
theorem rule_bfeb50896226_14 (e) :
    evaluate check_bfeb50896226_14 e = .opposed ↔ Violated check_bfeb50896226_14 e :=
  conflict_iff _ _
example : tests check_bfeb50896226_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《攀枝花市安宁河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba78d78680b19
原文节选
第二十七条（节选）　未进行资源化利用的，应当依法依规进行填埋、焚烧等无害化处置。
分句条件义务
-/
def check_bfeb50896226_27 : Branch := ⟨.d, "未进行资源化利用的", "", "依法依规进行填埋、焚烧等无害化处置", ""⟩
theorem rule_bfeb50896226_27 (e) :
    evaluate check_bfeb50896226_27 e = .opposed ↔ Violated check_bfeb50896226_27 e :=
  conflict_iff _ _
example : tests check_bfeb50896226_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《攀枝花市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0423dbe1651a0
原文节选
第二十五条（节选）　因见义勇为受到人身伤害的，市、县（区）人民政府应当按照有关规定给予救助；
分句条件义务
-/
def check_541bb13ef9fa_25 : Branch := ⟨.d, "因见义勇为受到人身伤害的", "市、县（区）人民政府", "按照有关规定给予救助", ""⟩
theorem rule_541bb13ef9fa_25 (e) :
    evaluate check_541bb13ef9fa_25 e = .opposed ↔ Violated check_541bb13ef9fa_25 e :=
  conflict_iff _ _
example : tests check_541bb13ef9fa_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第二十二条（节选）　任何单位和个人不得破坏和侵占森林防火道路、标志、宣传碑（牌）、瞭望台（塔）、隔离带、生物防火林带、航空灭火设施、视频监控、通讯设备等设施设备，不得干扰依法设置的森林草原防火专用电台频率的正常使用。
两项禁止
-/
def check_c23d817f35af_22 : Branch := ⟨.bb, "", "任何单位和个人", "破坏和侵占森林防火道路、标志、宣传碑（牌）、瞭望台（塔）、隔离带、生物防火林带、航空灭火设施、视频监控、通讯设备等设施设备", "干扰依法设置的森林草原防火专用电台频率的正常使用"⟩
theorem rule_c23d817f35af_22 (e) :
    evaluate check_c23d817f35af_22 e = .opposed ↔ Violated check_c23d817f35af_22 e :=
  conflict_iff _ _
example : tests check_c23d817f35af_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第二十四条（节选）　县（区）人民政府或者其委托的林业和草原行政主管部门、乡（镇）人民政府、街道办事处接到野外用火申请后，应当核查用火单位或个人的申请及防灭火安全措施，并依法予以审批及指导实施。
条件下的两项义务
-/
def check_c23d817f35af_24 : Branch := ⟨.dd, "县（区）人民政府或者其委托的林业和草原行政主管部门、乡（镇）人民政府、街道办事处接到野外用火申请后", "", "核查用火单位或个人的申请及防灭火安全措施", "依法予以审批及指导实施"⟩
theorem rule_c23d817f35af_24 (e) :
    evaluate check_c23d817f35af_24 e = .opposed ↔ Violated check_c23d817f35af_24 e :=
  conflict_iff _ _
example : tests check_c23d817f35af_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《攀枝花市森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176928d1edb2149
原文节选
第四十条（节选）　森林草原火灾扑灭后，应当及时返还被征用的物资、设备和交通运输工具，并依照有关规定给予补偿。
条件下的两项义务
-/
def check_c23d817f35af_40 : Branch := ⟨.dd, "森林草原火灾扑灭后", "", "及时返还被征用的物资、设备和交通运输工具", "依照有关规定给予补偿"⟩
theorem rule_c23d817f35af_40 (e) :
    evaluate check_c23d817f35af_40 e = .opposed ↔ Violated check_c23d817f35af_40 e :=
  conflict_iff _ _
example : tests check_c23d817f35af_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文节选
第十五条（节选）　任何单位和个人不得破坏、侵占、损毁观音岩引水工程管线、建筑物、构筑物及其观测、防汛、通信、发电、输变电、水文、生态环境保护、交通、管理等附属设施，不得干扰或者妨碍工程运营管理单位的正常工作。
两项禁止
-/
def check_db7acd05272a_15 : Branch := ⟨.bb, "", "任何单位和个人", "破坏、侵占、损毁观音岩引水工程管线、建筑物、构筑物及其观测、防汛、通信、发电、输变电、水文、生态环境保护、交通、管理等附属设施", "干扰或者妨碍工程运营管理单位的正常工作"⟩
theorem rule_db7acd05272a_15 (e) :
    evaluate check_db7acd05272a_15 e = .opposed ↔ Violated check_db7acd05272a_15 e :=
  conflict_iff _ _
example : tests check_db7acd05272a_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《攀枝花市观音岩引水工程管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7f8c017be8dd8fdd4895
原文节选
第十九条（节选）　观音岩引水工程运营管理单位对观音岩引水工程进行巡查、养护、抢修、抢险等作业时，有关单位和个人应当予以配合，不得阻扰、妨碍。
条件下的义务与禁止
-/
def check_db7acd05272a_19 : Branch := ⟨.db, "观音岩引水工程运营管理单位对观音岩引水工程进行巡查、养护、抢修、抢险等作业时", "有关单位和个人", "予以配合", "阻扰、妨碍"⟩
theorem rule_db7acd05272a_19 (e) :
    evaluate check_db7acd05272a_19 e = .opposed ↔ Violated check_db7acd05272a_19 e :=
  conflict_iff _ _
example : tests check_db7acd05272a_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
