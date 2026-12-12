import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第十一条（节选）　人事代表工作委员会应当在会议期间为大会议案建议组履行职责提供下列服务：（一）协助接收代表或者代表团依法向大会提出的建议、批评和意见，提出交办意见，转有关机关、组织研究办理；（二）对代表或者代表团提出的建议、批评和意见进行综合分析，提出分析报告；
列举前两项分别核对
-/
def check_3cdd77cc9c63_11 : Rule :=
  ⟨"人事代表工作委员会应当在会议期间为大会议案建议组履行职责提供下列服务", .must, "协助接收代表或者代表团依法向大会提出的建议、批评和意见，提出交办意见，转有关机关、组织研究办理", "对代表或者代表团提出的建议、批评和意见进行综合分析，提出分析报告"⟩
theorem rule_3cdd77cc9c63_11 (e : Evidence) (i : Position) :
    review check_3cdd77cc9c63_11 e i = .fulfilled ↔
    e.applies check_3cdd77cc9c63_11 i (words check_3cdd77cc9c63_11 i) = .yes ∧
    e.fact check_3cdd77cc9c63_11 i (words check_3cdd77cc9c63_11 i) = .yes :=
  positive_iff check_3cdd77cc9c63_11 e i
example : tests check_3cdd77cc9c63_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山西省人民代表大会代表议案的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
原文节选
第十四条（节选）　人事代表工作委员会应当在会议期间为大会议案建议组履行职责提供下列服务：（一）协助接收代表或者代表团依法向大会提出的议案，向议案审查委员会提出代表议案的初步审查意见；（二）协助召开议案审查委员会会议。
列举前两项分别核对
-/
def check_fdab52b8d9b8_14 : Rule :=
  ⟨"人事代表工作委员会应当在会议期间为大会议案建议组履行职责提供下列服务", .must, "协助接收代表或者代表团依法向大会提出的议案，向议案审查委员会提出代表议案的初步审查意见", "协助召开议案审查委员会会议"⟩
theorem rule_fdab52b8d9b8_14 (e : Evidence) (i : Position) :
    review check_fdab52b8d9b8_14 e i = .fulfilled ↔
    e.applies check_fdab52b8d9b8_14 i (words check_fdab52b8d9b8_14 i) = .yes ∧
    e.fact check_fdab52b8d9b8_14 i (words check_fdab52b8d9b8_14 i) = .yes :=
  positive_iff check_fdab52b8d9b8_14 e i
example : tests check_fdab52b8d9b8_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第十五条（节选）　主席团的主要职责是：（一）主持代表大会会议；（二）领导代表大会各委员会的工作；
列举前两项归类核对
-/
def check_0e2a86c0d302_15 : Rule :=
  ⟨"主席团的主要职责是", .member, "主持代表大会会议", "领导代表大会各委员会的工作"⟩
theorem rule_0e2a86c0d302_15 (e : Evidence) (i : Position) :
    review check_0e2a86c0d302_15 e i = .listed ↔
    e.applies check_0e2a86c0d302_15 i (words check_0e2a86c0d302_15 i) = .yes ∧
    e.fact check_0e2a86c0d302_15 i (words check_0e2a86c0d302_15 i) = .yes :=
  positive_iff check_0e2a86c0d302_15 e i
example : tests check_0e2a86c0d302_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第二十七条（节选）　历史文化名城、名镇、名村和街区的保护内容包括：（一）整体历史空间环境，包括传统格局、历史风貌、自然景观和环境等；（二）历史地段、文物古迹和历史建筑；
列举前两项归类核对
-/
def check_19d203796cb7_27 : Rule :=
  ⟨"历史文化名城、名镇、名村和街区的保护内容包括", .member, "整体历史空间环境，包括传统格局、历史风貌、自然景观和环境等", "历史地段、文物古迹和历史建筑"⟩
theorem rule_19d203796cb7_27 (e : Evidence) (i : Position) :
    review check_19d203796cb7_27 e i = .listed ↔
    e.applies check_19d203796cb7_27 i (words check_19d203796cb7_27 i) = .yes ∧
    e.fact check_19d203796cb7_27 i (words check_19d203796cb7_27 i) = .yes :=
  positive_iff check_19d203796cb7_27 e i
example : tests check_19d203796cb7_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会监督司法工作办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281058bd50b8
原文节选
第十五条（节选）　常务委员会任命的司法工作人员应当按照规定书面或者口头报告履职情况，履职报告的主要内容包括：（一）履行法定职责的情况；（二）办理代表建议、批评和意见的情况；
列举前两项归类核对
-/
def check_2645c4bd67ee_15 : Rule :=
  ⟨"常务委员会任命的司法工作人员应当按照规定书面或者口头报告履职情况，履职报告的主要内容包括", .member, "履行法定职责的情况", "办理代表建议、批评和意见的情况"⟩
theorem rule_2645c4bd67ee_15 (e : Evidence) (i : Position) :
    review check_2645c4bd67ee_15 e i = .listed ↔
    e.applies check_2645c4bd67ee_15 i (words check_2645c4bd67ee_15 i) = .yes ∧
    e.fact check_2645c4bd67ee_15 i (words check_2645c4bd67ee_15 i) = .yes :=
  positive_iff check_2645c4bd67ee_15 e i
example : tests check_2645c4bd67ee_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第十五条（节选）　下列规范性文件，应当报送本级人大常委会备案：（一）省、设区的市人民政府制定的规章；（二）人民政府及其办公厅（室）制定的行政规范性文件；
列举前两项分别核对
-/
def check_53cb005f1437_15 : Rule :=
  ⟨"下列规范性文件，应当报送本级人大常委会备案", .must, "省、设区的市人民政府制定的规章", "人民政府及其办公厅（室）制定的行政规范性文件"⟩
theorem rule_53cb005f1437_15 (e : Evidence) (i : Position) :
    review check_53cb005f1437_15 e i = .fulfilled ↔
    e.applies check_53cb005f1437_15 i (words check_53cb005f1437_15 i) = .yes ∧
    e.fact check_53cb005f1437_15 i (words check_53cb005f1437_15 i) = .yes :=
  positive_iff check_53cb005f1437_15 e i
example : tests check_53cb005f1437_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山西省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193662a60bd180d
原文节选
第十六条（节选）　下列规范性文件，应当报送上一级人大常委会备案：（一）设区的市、县（市、区）人民代表大会及其常务委员会作出的决议、决定；（二）设区的市人民政府制定的规章；
列举前两项分别核对
-/
def check_53cb005f1437_16 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人大常委会备案", .must, "设区的市、县（市、区）人民代表大会及其常务委员会作出的决议、决定", "设区的市人民政府制定的规章"⟩
theorem rule_53cb005f1437_16 (e : Evidence) (i : Position) :
    review check_53cb005f1437_16 e i = .fulfilled ↔
    e.applies check_53cb005f1437_16 i (words check_53cb005f1437_16 i) = .yes ∧
    e.fact check_53cb005f1437_16 i (words check_53cb005f1437_16 i) = .yes :=
  positive_iff check_53cb005f1437_16 e i
example : tests check_53cb005f1437_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山西省城乡垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd42158b0587
原文节选
第二十条（节选）　生活垃圾分类投放管理责任人应当履行下列管理责任：（一）建立生活垃圾分类日常管理制度；（二）按照分类标准和实际需要，合理设置生活垃圾分类投放点和收集容器，保持收集容器正常使用；
列举前两项分别核对
-/
def check_87fdbc05e6f0_20 : Rule :=
  ⟨"生活垃圾分类投放管理责任人应当履行下列管理责任", .must, "建立生活垃圾分类日常管理制度", "按照分类标准和实际需要，合理设置生活垃圾分类投放点和收集容器，保持收集容器正常使用"⟩
theorem rule_87fdbc05e6f0_20 (e : Evidence) (i : Position) :
    review check_87fdbc05e6f0_20 e i = .fulfilled ↔
    e.applies check_87fdbc05e6f0_20 i (words check_87fdbc05e6f0_20 i) = .yes ∧
    e.fact check_87fdbc05e6f0_20 i (words check_87fdbc05e6f0_20 i) = .yes :=
  positive_iff check_87fdbc05e6f0_20 e i
example : tests check_87fdbc05e6f0_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第十条（节选）　平遥古城保护的重点内容包括：（一）整体历史风貌、传统格局和空间尺度；（二）传统街巷、传统院落、传统民居、传统作坊、传统店铺的建筑高度、立面形式、院落布局、空间结构、建筑造型、老墙风貌；
列举前两项归类核对
-/
def check_5b7b12dccc7e_10 : Rule :=
  ⟨"平遥古城保护的重点内容包括", .member, "整体历史风貌、传统格局和空间尺度", "传统街巷、传统院落、传统民居、传统作坊、传统店铺的建筑高度、立面形式、院落布局、空间结构、建筑造型、老墙风貌"⟩
theorem rule_5b7b12dccc7e_10 (e : Evidence) (i : Position) :
    review check_5b7b12dccc7e_10 e i = .listed ↔
    e.applies check_5b7b12dccc7e_10 i (words check_5b7b12dccc7e_10 i) = .yes ∧
    e.fact check_5b7b12dccc7e_10 i (words check_5b7b12dccc7e_10 i) = .yes :=
  positive_iff check_5b7b12dccc7e_10 e i
example : tests check_5b7b12dccc7e_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第三十条（节选）　县级以上人民政府应当组织有关部门对下列抗震设防情况进行监督检查：（一）新建、扩建、改建建设工程的抗震设防情况；（二）未达到抗震设防要求的建设工程的抗震加固或者改造情况；
列举前两项分别核对
-/
def check_638e27c35494_30 : Rule :=
  ⟨"县级以上人民政府应当组织有关部门对下列抗震设防情况进行监督检查", .must, "新建、扩建、改建建设工程的抗震设防情况", "未达到抗震设防要求的建设工程的抗震加固或者改造情况"⟩
theorem rule_638e27c35494_30 (e : Evidence) (i : Position) :
    review check_638e27c35494_30 e i = .fulfilled ↔
    e.applies check_638e27c35494_30 i (words check_638e27c35494_30 i) = .yes ∧
    e.fact check_638e27c35494_30 i (words check_638e27c35494_30 i) = .yes :=
  positive_iff check_638e27c35494_30 e i
example : tests check_638e27c35494_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第三十二条（节选）　住房和城乡建设、交通运输、水利、煤炭、教育、文化、卫生、电力、铁路、民航等有关管理部门，应当按照职责分工对下列抗震设防情况进行监督检查：（一）设计单位按照工程建设强制性标准进行抗震设计的情况；（二）超限工程专项审查的情况；
列举前两项分别核对
-/
def check_638e27c35494_32 : Rule :=
  ⟨"住房和城乡建设、交通运输、水利、煤炭、教育、文化、卫生、电力、铁路、民航等有关管理部门，应当按照职责分工对下列抗震设防情况进行监督检查", .must, "设计单位按照工程建设强制性标准进行抗震设计的情况", "超限工程专项审查的情况"⟩
theorem rule_638e27c35494_32 (e : Evidence) (i : Position) :
    review check_638e27c35494_32 e i = .fulfilled ↔
    e.applies check_638e27c35494_32 i (words check_638e27c35494_32 i) = .yes ∧
    e.fact check_638e27c35494_32 i (words check_638e27c35494_32 i) = .yes :=
  positive_iff check_638e27c35494_32 e i
example : tests check_638e27c35494_32 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第三十条（节选）　县级以上档案主管部门应当对下列档案进行重点监督检查：（一）具有永久保存价值的档案；（二）重要会议、重点领域、重大项目以及举办重大活动和应对突发事件过程中形成的档案；
列举前两项分别核对
-/
def check_41982529919a_30 : Rule :=
  ⟨"县级以上档案主管部门应当对下列档案进行重点监督检查", .must, "具有永久保存价值的档案", "重要会议、重点领域、重大项目以及举办重大活动和应对突发事件过程中形成的档案"⟩
theorem rule_41982529919a_30 (e : Evidence) (i : Position) :
    review check_41982529919a_30 e i = .fulfilled ↔
    e.applies check_41982529919a_30 i (words check_41982529919a_30 i) = .yes ∧
    e.fact check_41982529919a_30 i (words check_41982529919a_30 i) = .yes :=
  positive_iff check_41982529919a_30 e i
example : tests check_41982529919a_30 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280726de48ec
原文节选
第二十四条（节选）　严禁破坏水工程和干扰管理秩序的下列行为：（一）毁坏、盗窃水工程的物资、器材、设备；（二）抢水、霸水和偷水；
列举前两项禁止核对
-/
def check_3de1d05ccfc0_24 : Rule :=
  ⟨"严禁破坏水工程和干扰管理秩序的下列行为", .ban, "毁坏、盗窃水工程的物资、器材、设备", "抢水、霸水和偷水"⟩
theorem rule_3de1d05ccfc0_24 (e : Evidence) (i : Position) :
    review check_3de1d05ccfc0_24 e i = .prohibited ↔
    e.applies check_3de1d05ccfc0_24 i (words check_3de1d05ccfc0_24 i) = .yes ∧
    e.fact check_3de1d05ccfc0_24 i (words check_3de1d05ccfc0_24 i) = .yes :=
  positive_iff check_3de1d05ccfc0_24 e i
example : tests check_3de1d05ccfc0_24 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第四十四条（节选）　下列城市或者乡镇应当建立政府专职消防队：（一）消防站数量未达到国家标准规定的城市；（二）县级人民政府所在地的镇和国家标准规定的乡镇；
列举前两项分别核对
-/
def check_926a84e4ae54_44 : Rule :=
  ⟨"下列城市或者乡镇应当建立政府专职消防队", .must, "消防站数量未达到国家标准规定的城市", "县级人民政府所在地的镇和国家标准规定的乡镇"⟩
theorem rule_926a84e4ae54_44 (e : Evidence) (i : Position) :
    review check_926a84e4ae54_44 e i = .fulfilled ↔
    e.applies check_926a84e4ae54_44 i (words check_926a84e4ae54_44 i) = .yes ∧
    e.fact check_926a84e4ae54_44 i (words check_926a84e4ae54_44 i) = .yes :=
  positive_iff check_926a84e4ae54_44 e i
example : tests check_926a84e4ae54_44 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《山西省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8854c251b39
原文节选
第三十三条（节选）　行政执法监督主要包括以下内容：（一）法律、法规、规章的实施情况；（二）行政执法主体、人员和执法程序的合法性；
列举前两项归类核对
-/
def check_c7eb78371378_33 : Rule :=
  ⟨"行政执法监督主要包括以下内容", .member, "法律、法规、规章的实施情况", "行政执法主体、人员和执法程序的合法性"⟩
theorem rule_c7eb78371378_33 (e : Evidence) (i : Position) :
    review check_c7eb78371378_33 e i = .listed ↔
    e.applies check_c7eb78371378_33 i (words check_c7eb78371378_33 i) = .yes ∧
    e.fact check_c7eb78371378_33 i (words check_c7eb78371378_33 i) = .yes :=
  positive_iff check_c7eb78371378_33 e i
example : tests check_c7eb78371378_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc7675f5b04ab
原文节选
第二十二条（节选）　预算执行情况监督包括下列主要内容：（一）执行本级人民代表大会及其常务委员会决议、决定情况；（二）预算收支与财政政策执行情况；
列举前两项归类核对
-/
def check_b4b156ea0d40_22 : Rule :=
  ⟨"预算执行情况监督包括下列主要内容", .member, "执行本级人民代表大会及其常务委员会决议、决定情况", "预算收支与财政政策执行情况"⟩
theorem rule_b4b156ea0d40_22 (e : Evidence) (i : Position) :
    review check_b4b156ea0d40_22 e i = .listed ↔
    e.applies check_b4b156ea0d40_22 i (words check_b4b156ea0d40_22 i) = .yes ∧
    e.fact check_b4b156ea0d40_22 i (words check_b4b156ea0d40_22 i) = .yes :=
  positive_iff check_b4b156ea0d40_22 e i
example : tests check_b4b156ea0d40_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山西省食品小作坊小经营店小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d029181675468
原文节选
第三十六条（节选）　乡（镇）人民政府、街道办事处的食品安全工作人员和村（居）民委员会的食品安全监督员，应当依法对食品小作坊、小经营店和小摊点的生产经营活动开展现场巡查：（一）督促和帮助无证生产经营者及时办理有关手续；（二）督促和引导食品小摊点在划定区域和时段经营；
列举前两项分别核对
-/
def check_e87f9fb5337d_36 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处的食品安全工作人员和村（居）民委员会的食品安全监督员，应当依法对食品小作坊、小经营店和小摊点的生产经营活动开展现场巡查", .must, "督促和帮助无证生产经营者及时办理有关手续", "督促和引导食品小摊点在划定区域和时段经营"⟩
theorem rule_e87f9fb5337d_36 (e : Evidence) (i : Position) :
    review check_e87f9fb5337d_36 e i = .fulfilled ↔
    e.applies check_e87f9fb5337d_36 i (words check_e87f9fb5337d_36 i) = .yes ∧
    e.fact check_e87f9fb5337d_36 i (words check_e87f9fb5337d_36 i) = .yes :=
  positive_iff check_e87f9fb5337d_36 e i
example : tests check_e87f9fb5337d_36 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
