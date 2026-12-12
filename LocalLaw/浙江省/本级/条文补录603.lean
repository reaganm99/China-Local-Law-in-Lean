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

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第十九条（节选）　自然资源主管部门或者乡镇人民政府对违法建筑实施强制拆除的，应当书面告知当事人到场；
分句条件义务
-/
def check_da4b94333363_19 : Branch := ⟨.d, "自然资源主管部门或者乡镇人民政府对违法建筑实施强制拆除的", "", "书面告知当事人到场", ""⟩
theorem rule_da4b94333363_19 (e) :
    evaluate check_da4b94333363_19 e = .opposed ↔ Violated check_da4b94333363_19 e :=
  conflict_iff _ _
example : tests check_da4b94333363_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第二十四条（节选）　对当事人合法权益造成损害的，应当依法予以赔偿。
分句条件义务
-/
def check_da4b94333363_24 : Branch := ⟨.d, "对当事人合法权益造成损害的", "", "依法予以赔偿", ""⟩
theorem rule_da4b94333363_24 (e) :
    evaluate check_da4b94333363_24 e = .opposed ↔ Violated check_da4b94333363_24 e :=
  conflict_iff _ _
example : tests check_da4b94333363_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第十二条（节选）　车辆因客观原因无法行驶的，班车客运、包车客运经营者应当安排旅客换乘或者退票，不得加收费用；
条件下的义务与禁止
-/
def check_d5b278273081_12 : Branch := ⟨.db, "车辆因客观原因无法行驶的", "班车客运、包车客运经营者", "安排旅客换乘或者退票", "加收费用"⟩
theorem rule_d5b278273081_12 (e) :
    evaluate check_d5b278273081_12 e = .opposed ↔ Violated check_d5b278273081_12 e :=
  conflict_iff _ _
example : tests check_d5b278273081_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第十八条（节选）　巡游出租车营运权通过其他公平方式授予经营者的，市、县人民政府应当事先明确营运权期限、承运人责任险投保义务、车辆配置最低标准、车辆最长使用年限、服务质量等要求，并向社会公开。
条件下的两项义务
-/
def check_d5b278273081_18 : Branch := ⟨.dd, "巡游出租车营运权通过其他公平方式授予经营者的", "市、县人民政府", "事先明确营运权期限、承运人责任险投保义务、车辆配置最低标准、车辆最长使用年限、服务质量等要求", "向社会公开"⟩
theorem rule_d5b278273081_18 (e) :
    evaluate check_d5b278273081_18 e = .opposed ↔ Violated check_d5b278273081_18 e :=
  conflict_iff _ _
example : tests check_d5b278273081_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第四十七条（节选）　市、县人民政府组织编制国土空间规划和批准交通运输相关专项规划时，应当合理确定道路运输站（场）布局和站（场）及其必要配套设施建设需要的规划用地面积，并通过资金补助等措施扶持站（场）建设。
条件下的两项义务
-/
def check_d5b278273081_47 : Branch := ⟨.dd, "市、县人民政府组织编制国土空间规划和批准交通运输相关专项规划时", "", "合理确定道路运输站（场）布局和站（场）及其必要配套设施建设需要的规划用地面积", "通过资金补助等措施扶持站（场）建设"⟩
theorem rule_d5b278273081_47 (e) :
    evaluate check_d5b278273081_47 e = .opposed ↔ Violated check_d5b278273081_47 e :=
  conflict_iff _ _
example : tests check_d5b278273081_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第六十四条（节选）　对车辆依法解除扣押后，交通运输主管部门应当通知当事人限期领取车辆；
分句条件义务
-/
def check_d5b278273081_64 : Branch := ⟨.d, "对车辆依法解除扣押后", "交通运输主管部门", "通知当事人限期领取车辆", ""⟩
theorem rule_d5b278273081_64 (e) :
    evaluate check_d5b278273081_64 e = .opposed ↔ Violated check_d5b278273081_64 e :=
  conflict_iff _ _
example : tests check_d5b278273081_64 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省鉴湖水域保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
原文节选
第十条（节选）　向水体排放含热废水的，必须保证水体水温符合水环境标准。
分句条件义务
-/
def check_d16b582efcd8_10 : Branch := ⟨.d, "向水体排放含热废水的", "", "保证水体水温符合水环境标准", ""⟩
theorem rule_d16b582efcd8_10 (e) :
    evaluate check_d16b582efcd8_10 e = .opposed ↔ Violated check_d16b582efcd8_10 e :=
  conflict_iff _ _
example : tests check_d16b582efcd8_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第十三条（节选）　在市级河道上建设的，应当取得设区的市水行政主管部门签署的规划同意书；
分句条件义务
-/
def check_8361e885f9b8_13 : Branch := ⟨.d, "在市级河道上建设的", "", "取得设区的市水行政主管部门签署的规划同意书", ""⟩
theorem rule_8361e885f9b8_13 (e) :
    evaluate check_8361e885f9b8_13 e = .opposed ↔ Violated check_8361e885f9b8_13 e :=
  conflict_iff _ _
example : tests check_8361e885f9b8_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第十二条（节选）　建设项目涉及铁路安全依法需要征得铁路运输企业同意的，建设单位应当按照铁路运输企业要求提供勘察设计、安全评估等材料；
分句条件义务
-/
def check_e87d283d2616_12 : Branch := ⟨.d, "建设项目涉及铁路安全依法需要征得铁路运输企业同意的", "建设单位", "按照铁路运输企业要求提供勘察设计、安全评估等材料", ""⟩
theorem rule_e87d283d2616_12 (e) :
    evaluate check_e87d283d2616_12 e = .opposed ↔ Violated check_e87d283d2616_12 e :=
  conflict_iff _ _
example : tests check_e87d283d2616_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814290f2081693
原文节选
第二十六条（节选）　加固、修剪不足以消除安全隐患的，铁路运输企业应当依法报经批准后砍伐。
分句条件义务
-/
def check_e87d283d2616_26 : Branch := ⟨.d, "加固、修剪不足以消除安全隐患的", "铁路运输企业", "依法报经批准后砍伐", ""⟩
theorem rule_e87d283d2616_26 (e) :
    evaluate check_e87d283d2616_26 e = .opposed ↔ Violated check_e87d283d2616_26 e :=
  conflict_iff _ _
example : tests check_e87d283d2616_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第三十六条（节选）　转移指令解除前，被转移人员不得擅自返回；
分句条件禁止
-/
def check_95084866da84_36 : Branch := ⟨.b, "转移指令解除前", "被转移人员", "擅自返回", ""⟩
theorem rule_95084866da84_36 (e) :
    evaluate check_95084866da84_36 e = .opposed ↔ Violated check_95084866da84_36 e :=
  conflict_iff _ _
example : tests check_95084866da84_36 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省防汛防台抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e29f1017a32954046065d
原文节选
第四十七条（节选）　不能及时修复的，应当及时排除安全隐患，并限期修复。
条件下的两项义务
-/
def check_95084866da84_47 : Branch := ⟨.dd, "不能及时修复的", "", "及时排除安全隐患", "限期修复"⟩
theorem rule_95084866da84_47 (e) :
    evaluate check_95084866da84_47 e = .opposed ↔ Violated check_95084866da84_47 e :=
  conflict_iff _ _
example : tests check_95084866da84_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第十二条（节选）　地震工作主管部门接到报告后，应当立即登记、组织调查核实，并及时予以回复。
条件下的两项义务
-/
def check_3c5f1e60fb23_12 : Branch := ⟨.dd, "地震工作主管部门接到报告后", "", "立即登记、组织调查核实", "及时予以回复"⟩
theorem rule_3c5f1e60fb23_12 (e) :
    evaluate check_3c5f1e60fb23_12 e = .opposed ↔ Violated check_3c5f1e60fb23_12 e :=
  conflict_iff _ _
example : tests check_3c5f1e60fb23_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d99fe1921ed8
原文节选
第十九条（节选）　扩建、改建、装修房屋建筑及其附属设施时，不得擅自改变主体结构，不得破坏抗震设施与减震、隔震装置。
条件下的两项禁止
-/
def check_3c5f1e60fb23_19 : Branch := ⟨.bb, "扩建、改建、装修房屋建筑及其附属设施时", "", "擅自改变主体结构", "破坏抗震设施与减震、隔震装置"⟩
theorem rule_3c5f1e60fb23_19 (e) :
    evaluate check_3c5f1e60fb23_19 e = .opposed ↔ Violated check_3c5f1e60fb23_19 e :=
  conflict_iff _ _
example : tests check_3c5f1e60fb23_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第三十八条（节选）　其他车辆和行人遇到执行院前医疗急救任务的救护车和人员时，应当让行；
分句条件义务
-/
def check_eadb481e1c82_38 : Branch := ⟨.d, "其他车辆和行人遇到执行院前医疗急救任务的救护车和人员时", "", "让行", ""⟩
theorem rule_eadb481e1c82_38 (e) :
    evaluate check_eadb481e1c82_38 e = .opposed ↔ Violated check_eadb481e1c82_38 e :=
  conflict_iff _ _
example : tests check_eadb481e1c82_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f79a6c3821
原文节选
第九条（节选）　县级以上人民政府出台涉及重大财政政策的规范性文件前，应当征求本级人民代表大会常务委员会意见；
分句条件义务
-/
def check_010f64d20836_9 : Branch := ⟨.d, "县级以上人民政府出台涉及重大财政政策的规范性文件前", "", "征求本级人民代表大会常务委员会意见", ""⟩
theorem rule_010f64d20836_9 (e) :
    evaluate check_010f64d20836_9 e = .opposed ↔ Violated check_010f64d20836_9 e :=
  conflict_iff _ _
example : tests check_010f64d20836_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第二十九条（节选）　确需临时建设的，应当按照城乡规划法、《浙江省城乡规划条例》规定的城市、镇规划区内临时建设的许可条件和程序，办理临时建设用地规划许可证或者临时建设工程规划许可证。
分句条件义务
-/
def check_5e3d94522811_29 : Branch := ⟨.d, "确需临时建设的", "", "按照城乡规划法、《浙江省城乡规划条例》规定的城市、镇规划区内临时建设的许可条件和程序，办理临时建设用地规划许可证或者临时建设工程规划许可证", ""⟩
theorem rule_5e3d94522811_29 (e) :
    evaluate check_5e3d94522811_29 e = .opposed ↔ Violated check_5e3d94522811_29 e :=
  conflict_iff _ _
example : tests check_5e3d94522811_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第三十五条（节选）　任何单位和个人不得向风景名胜区内的江河、湖海、瀑布、溪流等水体倾倒工业固体废物、生活垃圾、建筑垃圾或者其他废物，不得新建排污口。
两项禁止
-/
def check_5e3d94522811_35 : Branch := ⟨.bb, "", "任何单位和个人", "向风景名胜区内的江河、湖海、瀑布、溪流等水体倾倒工业固体废物、生活垃圾、建筑垃圾或者其他废物", "新建排污口"⟩
theorem rule_5e3d94522811_35 (e) :
    evaluate check_5e3d94522811_35 e = .opposed ↔ Violated check_5e3d94522811_35 e :=
  conflict_iff _ _
example : tests check_5e3d94522811_35 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859fda6195c
原文节选
第三十六条（节选）　确需采伐的，应当经风景名胜区管理机构审核，并依照有关法律、法规的规定办理审批手续。
条件下的两项义务
-/
def check_5e3d94522811_36 : Branch := ⟨.dd, "确需采伐的", "", "经风景名胜区管理机构审核", "依照有关法律、法规的规定办理审批手续"⟩
theorem rule_5e3d94522811_36 (e) :
    evaluate check_5e3d94522811_36 e = .opposed ↔ Violated check_5e3d94522811_36 e :=
  conflict_iff _ _
example : tests check_5e3d94522811_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第二十六条（节选）　县级以上人民政府公安机关在划定、调整危险化学品运输车辆通行区域或者指定剧毒化学品运输车辆线路时，应当避开饮用水水源保护区；
分句条件义务
-/
def check_438db5583ffe_26 : Branch := ⟨.d, "县级以上人民政府公安机关在划定、调整危险化学品运输车辆通行区域或者指定剧毒化学品运输车辆线路时", "", "避开饮用水水源保护区", ""⟩
theorem rule_438db5583ffe_26 (e) :
    evaluate check_438db5583ffe_26 e = .opposed ↔ Violated check_438db5583ffe_26 e :=
  conflict_iff _ _
example : tests check_438db5583ffe_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第三十三条（节选）　发现问题时，应当及时采取措施并向有关主管部门报告。
分句条件义务
-/
def check_438db5583ffe_33 : Branch := ⟨.d, "发现问题时", "", "及时采取措施并向有关主管部门报告", ""⟩
theorem rule_438db5583ffe_33 (e) :
    evaluate check_438db5583ffe_33 e = .opposed ↔ Violated check_438db5583ffe_33 e :=
  conflict_iff _ _
example : tests check_438db5583ffe_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bf7721bfb
原文节选
第三十六条（节选）　饮用水水源污染事故跨行政区域的，应当及时将有关情况通报可能受污染事故影响地区的人民政府和共同的上一级人民政府。
分句条件义务
-/
def check_438db5583ffe_36 : Branch := ⟨.d, "饮用水水源污染事故跨行政区域的", "", "及时将有关情况通报可能受污染事故影响地区的人民政府和共同的上一级人民政府", ""⟩
theorem rule_438db5583ffe_36 (e) :
    evaluate check_438db5583ffe_36 e = .opposed ↔ Violated check_438db5583ffe_36 e :=
  conflict_iff _ _
example : tests check_438db5583ffe_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省高质量发展建设共同富裕示范区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905d96ae655474
原文节选
第四十五条（节选）　无法保障农村居民单独建房需求的，应当通过宅基地资格权退出补偿、公寓式住宅安置等方式解决其住房困难。
分句条件义务
-/
def check_968e59c30dc9_45 : Branch := ⟨.d, "无法保障农村居民单独建房需求的", "", "通过宅基地资格权退出补偿、公寓式住宅安置等方式解决其住房困难", ""⟩
theorem rule_968e59c30dc9_45 (e) :
    evaluate check_968e59c30dc9_45 e = .opposed ↔ Violated check_968e59c30dc9_45 e :=
  conflict_iff _ _
example : tests check_968e59c30dc9_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《温州市民间融资管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f51da33543
原文节选
第三十九条（节选）　因民间融资产生纠纷的，当事人应当依法维护权益，不得使用暴力或者以暴力相威胁解决纠纷。
条件下的义务与禁止
-/
def check_4dca232a2ed6_39 : Branch := ⟨.db, "因民间融资产生纠纷的", "当事人", "依法维护权益", "使用暴力或者以暴力相威胁解决纠纷"⟩
theorem rule_4dca232a2ed6_39 (e) :
    evaluate check_4dca232a2ed6_39 e = .opposed ↔ Violated check_4dca232a2ed6_39 e :=
  conflict_iff _ _
example : tests check_4dca232a2ed6_39 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
