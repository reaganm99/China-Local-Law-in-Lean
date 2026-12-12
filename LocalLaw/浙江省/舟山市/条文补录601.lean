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

/- 《舟山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e114b985c58
原文节选
第二十六条（节选）　临时禁入区域划定后，应当向社会公布，并设置犬只禁入标志。
条件下的两项义务
-/
def check_771c48d5516c_26 : Branch := ⟨.dd, "临时禁入区域划定后", "", "向社会公布", "设置犬只禁入标志"⟩
theorem rule_771c48d5516c_26 (e) :
    evaluate check_771c48d5516c_26 e = .opposed ↔ Violated check_771c48d5516c_26 e :=
  conflict_iff _ _
example : tests check_771c48d5516c_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第二十二条（节选）　居住区和行政办公、学校、科研、体育、文化设施等用地绿化工程竣工验收合格后，建设单位应当在建设工程项目所在地的显著位置公示绿化用地平面图，并标明绿化用地的面积、养护管理责任人等内容。
条件下的两项义务
-/
def check_c4dc3e24eb88_22 : Branch := ⟨.dd, "居住区和行政办公、学校、科研、体育、文化设施等用地绿化工程竣工验收合格后", "建设单位", "在建设工程项目所在地的显著位置公示绿化用地平面图", "标明绿化用地的面积、养护管理责任人等内容"⟩
theorem rule_c4dc3e24eb88_22 (e) :
    evaluate check_c4dc3e24eb88_22 e = .opposed ↔ Violated check_c4dc3e24eb88_22 e :=
  conflict_iff _ _
example : tests check_c4dc3e24eb88_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第二十九条（节选）　属于违法行为的，应当及时告知有关行政执法部门。
分句条件义务
-/
def check_93f0a4f444e3_29 : Branch := ⟨.d, "属于违法行为的", "", "及时告知有关行政执法部门", ""⟩
theorem rule_93f0a4f444e3_29 (e) :
    evaluate check_93f0a4f444e3_29 e = .opposed ↔ Violated check_93f0a4f444e3_29 e :=
  conflict_iff _ _
example : tests check_93f0a4f444e3_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第三十条（节选）　有关行政主管部门接到举报后，应当依法及时处理，并为举报人保密。
条件下的两项义务
-/
def check_93f0a4f444e3_30 : Branch := ⟨.dd, "有关行政主管部门接到举报后", "", "依法及时处理", "为举报人保密"⟩
theorem rule_93f0a4f444e3_30 (e) :
    evaluate check_93f0a4f444e3_30 e = .opposed ↔ Violated check_93f0a4f444e3_30 e :=
  conflict_iff _ _
example : tests check_93f0a4f444e3_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第二十条（节选）　属于危险废物的，应当另行填写危险废物转移联单。
分句条件义务
-/
def check_490b523c692c_20 : Branch := ⟨.d, "属于危险废物的", "", "另行填写危险废物转移联单", ""⟩
theorem rule_490b523c692c_20 (e) :
    evaluate check_490b523c692c_20 e = .opposed ↔ Violated check_490b523c692c_20 e :=
  conflict_iff _ _
example : tests check_490b523c692c_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第二十二条（节选）　运输危险废物的，应当按照国家规定取得相应的运输资质，并遵守国家有关危险货物运输管理的规定。
条件下的两项义务
-/
def check_490b523c692c_22 : Branch := ⟨.dd, "运输危险废物的", "", "按照国家规定取得相应的运输资质", "遵守国家有关危险货物运输管理的规定"⟩
theorem rule_490b523c692c_22 (e) :
    evaluate check_490b523c692c_22 e = .opposed ↔ Violated check_490b523c692c_22 e :=
  conflict_iff _ _
example : tests check_490b523c692c_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《舟山市港口船舶污染物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b7d8319369c
原文节选
第二十六条（节选）　市、县（区）人民政府及有关部门在编制相关规划时，应当按照船舶污染物接收和处置的需求，科学评估、合理布局船舶污染物接收和处置设施、场所建设。
分句条件义务
-/
def check_490b523c692c_26 : Branch := ⟨.d, "市、县（区）人民政府及有关部门在编制相关规划时", "", "按照船舶污染物接收和处置的需求，科学评估、合理布局船舶污染物接收和处置设施、场所建设", ""⟩
theorem rule_490b523c692c_26 (e) :
    evaluate check_490b523c692c_26 e = .opposed ↔ Violated check_490b523c692c_26 e :=
  conflict_iff _ _
example : tests check_490b523c692c_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第四十八条（节选）　情况紧急时，应当启动管理预案，并书面报告物业所在地的县（区）人民政府。
条件下的两项义务
-/
def check_74c4a0b62f43_48 : Branch := ⟨.dd, "情况紧急时", "", "启动管理预案", "书面报告物业所在地的县（区）人民政府"⟩
theorem rule_74c4a0b62f43_48 (e) :
    evaluate check_74c4a0b62f43_48 e = .opposed ↔ Violated check_74c4a0b62f43_48 e :=
  conflict_iff _ _
example : tests check_74c4a0b62f43_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第五十一条（节选）　业主和非业主使用人在房屋装修开工前，应当将房屋装修图纸或者说明报送物业服务企业；
分句条件义务
-/
def check_74c4a0b62f43_51 : Branch := ⟨.d, "业主和非业主使用人在房屋装修开工前", "", "将房屋装修图纸或者说明报送物业服务企业", ""⟩
theorem rule_74c4a0b62f43_51 (e) :
    evaluate check_74c4a0b62f43_51 e = .opposed ↔ Violated check_74c4a0b62f43_51 e :=
  conflict_iff _ _
example : tests check_74c4a0b62f43_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第五十三条（节选）　对妨碍小区公共道路通行的，物业服务企业应当及时劝阻；
分句条件义务
-/
def check_74c4a0b62f43_53 : Branch := ⟨.d, "对妨碍小区公共道路通行的", "物业服务企业", "及时劝阻", ""⟩
theorem rule_74c4a0b62f43_53 (e) :
    evaluate check_74c4a0b62f43_53 e = .opposed ↔ Violated check_74c4a0b62f43_53 e :=
  conflict_iff _ _
example : tests check_74c4a0b62f43_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《舟山市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170c77600aa6619
原文节选
第二十五条（节选）　到基层和企业兼职、挂职的科技人员做出突出贡献的，应当优先评聘其专业技术职务；
分句条件义务
-/
def check_f721f1f9ba54_25 : Branch := ⟨.d, "到基层和企业兼职、挂职的科技人员做出突出贡献的", "", "优先评聘其专业技术职务", ""⟩
theorem rule_f721f1f9ba54_25 (e) :
    evaluate check_f721f1f9ba54_25 e = .opposed ↔ Violated check_f721f1f9ba54_25 e :=
  conflict_iff _ _
example : tests check_f721f1f9ba54_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《舟山市陆源污水间接排放海洋管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7dd9271340
原文节选
第七条（节选）　向城镇污水集中处理设施排放陆源污水的，应当依法取得污水排入排水管网许可证（以下称排水许可证），并按照排水许可证的规定排放陆源污水。
条件下的两项义务
-/
def check_46095584ded9_7 : Branch := ⟨.dd, "向城镇污水集中处理设施排放陆源污水的", "", "依法取得污水排入排水管网许可证（以下称排水许可证）", "按照排水许可证的规定排放陆源污水"⟩
theorem rule_46095584ded9_7 (e) :
    evaluate check_46095584ded9_7 e = .opposed ↔ Violated check_46095584ded9_7 e :=
  conflict_iff _ _
example : tests check_46095584ded9_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
