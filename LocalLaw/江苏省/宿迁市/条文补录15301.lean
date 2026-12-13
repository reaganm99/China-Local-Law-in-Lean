import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第三十五条（节选）　在本市就业的产业工人，可以根据法律、法规和政策规定，在就业地享有子女教育、社会救助、社会保障、文化体育、基本医疗卫生等公共服务的权利。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9dd47e6b6c41_35 : Rule :=
  ⟨"在本市就业的产业工人，", "本分句依上下文确定的适用主体", "", "根据法律、法规和政策规定，在就业地享有子女教育、社会救助、社会保障、文化体育、基本医疗卫生等公共服务的权利", .choice⟩
theorem rule_9dd47e6b6c41_35 (e : Evidence) :
    review check_9dd47e6b6c41_35 e = outcome check_9dd47e6b6c41_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_9dd47e6b6c41_35.context = .yes ∧ e.party check_9dd47e6b6c41_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9dd47e6b6c41_35.action = .yes ∧ qualification check_9dd47e6b6c41_35 e = .yes :=
  review_iff check_9dd47e6b6c41_35 e
example : tests check_9dd47e6b6c41_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文节选
第三条（节选）　市、县（区）人民政府应当加强对养犬管理工作的领导，将其纳入社会治理工作体系，协调解决养犬管理工作中的重大问题，并将养犬管理工作经费纳入本级财政预算。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c80d78761488_3 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "加强对养犬管理工作的领导，将其纳入社会治理工作体系，协调解决养犬管理工作中的重大问题，并将养犬管理工作经费纳入本级财政预算", .duty⟩
theorem rule_c80d78761488_3 (e : Evidence) :
    review check_c80d78761488_3 e = outcome check_c80d78761488_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_c80d78761488_3.context = .yes ∧ e.party check_c80d78761488_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c80d78761488_3.action = .yes ∧ qualification check_c80d78761488_3 e = .yes :=
  review_iff check_c80d78761488_3 e
example : tests check_c80d78761488_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文节选
第二十二条（节选）　农业农村主管部门应当及时向社会公布无害化处理场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c80d78761488_22 : Rule :=
  ⟨"农业农村主管部门", "农业农村主管部门", "及时", "向社会公布无害化处理场所", .duty⟩
theorem rule_c80d78761488_22 (e : Evidence) :
    review check_c80d78761488_22 e = outcome check_c80d78761488_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_c80d78761488_22.context = .yes ∧ e.party check_c80d78761488_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c80d78761488_22.action = .yes ∧ qualification check_c80d78761488_22 e = .yes :=
  review_iff check_c80d78761488_22 e
example : tests check_c80d78761488_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文节选
第二十三条（节选）　市、县人民政府应当通过组织建设、购买服务或者其他方式，提供犬只留检、收容、无害化处理场所。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c80d78761488_23 : Rule :=
  ⟨"市、县人民政府", "市、县人民政府", "", "通过组织建设、购买服务或者其他方式，提供犬只留检、收容、无害化处理场所", .duty⟩
theorem rule_c80d78761488_23 (e : Evidence) :
    review check_c80d78761488_23 e = outcome check_c80d78761488_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_c80d78761488_23.context = .yes ∧ e.party check_c80d78761488_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c80d78761488_23.action = .yes ∧ qualification check_c80d78761488_23 e = .yes :=
  review_iff check_c80d78761488_23 e
example : tests check_c80d78761488_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第三十三条（节选）　县（区）交通运输主管部门、乡镇人民政府设置限高、限宽设施时，应当进行可行性、必要性会商论证，并征求公安机关的意见。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0bdce701464a_33 : Rule :=
  ⟨"县（区）交通运输主管部门、乡镇人民政府设置限高、限宽设施时，", "本分句依上下文确定的适用主体", "", "进行可行性、必要性会商论证，并征求公安机关的意见", .duty⟩
theorem rule_0bdce701464a_33 (e : Evidence) :
    review check_0bdce701464a_33 e = outcome check_0bdce701464a_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bdce701464a_33.context = .yes ∧ e.party check_0bdce701464a_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bdce701464a_33.action = .yes ∧ qualification check_0bdce701464a_33 e = .yes :=
  review_iff check_0bdce701464a_33 e
example : tests check_0bdce701464a_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第九条（节选）　向古黄河、西民便河排放工业废水、医疗污水以及其他依照法律、行政法规规定实行排污许可管理的企业事业单位和其他生产经营者，应当取得排污许可证；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5dc8c9ed18b2_9 : Rule :=
  ⟨"向古黄河、西民便河排放工业废水、医疗污水以及其他依照法律、行政法规规定实行排污许可管理的企业事业单位和其他生产经营者，", "本分句依上下文确定的适用主体", "", "取得排污许可证", .duty⟩
theorem rule_5dc8c9ed18b2_9 (e : Evidence) :
    review check_5dc8c9ed18b2_9 e = outcome check_5dc8c9ed18b2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dc8c9ed18b2_9.context = .yes ∧ e.party check_5dc8c9ed18b2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dc8c9ed18b2_9.action = .yes ∧ qualification check_5dc8c9ed18b2_9 e = .yes :=
  review_iff check_5dc8c9ed18b2_9 e
example : tests check_5dc8c9ed18b2_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第十三条（节选）　学校、科研机构、企业等单位实验、检验、化验产生的废液，属于危险废物的，应当按照危险废物有关的管理规定单独收集，分类安全处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5dc8c9ed18b2_13 : Rule :=
  ⟨"学校、科研机构、企业等单位实验、检验、化验产生的废液，属于危险废物的，", "本分句依上下文确定的适用主体", "", "按照危险废物有关的管理规定单独收集，分类安全处置", .duty⟩
theorem rule_5dc8c9ed18b2_13 (e : Evidence) :
    review check_5dc8c9ed18b2_13 e = outcome check_5dc8c9ed18b2_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dc8c9ed18b2_13.context = .yes ∧ e.party check_5dc8c9ed18b2_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dc8c9ed18b2_13.action = .yes ∧ qualification check_5dc8c9ed18b2_13 e = .yes :=
  review_iff check_5dc8c9ed18b2_13 e
example : tests check_5dc8c9ed18b2_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第二十一条（节选）　在本条第一款第二项规定的范围之外从事规模化畜禽养殖的，应当符合国家有关畜禽养殖污染防治的要求，自行或者委托他人对畜禽养殖废弃物开展综合利用和无害化处理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5dc8c9ed18b2_21 : Rule :=
  ⟨"在本条第一款第二项规定的范围之外从事规模化畜禽养殖的，", "本分句依上下文确定的适用主体", "", "符合国家有关畜禽养殖污染防治的要求，自行或者委托他人对畜禽养殖废弃物开展综合利用和无害化处理", .duty⟩
theorem rule_5dc8c9ed18b2_21 (e : Evidence) :
    review check_5dc8c9ed18b2_21 e = outcome check_5dc8c9ed18b2_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dc8c9ed18b2_21.context = .yes ∧ e.party check_5dc8c9ed18b2_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dc8c9ed18b2_21.action = .yes ∧ qualification check_5dc8c9ed18b2_21 e = .yes :=
  review_iff check_5dc8c9ed18b2_21 e
example : tests check_5dc8c9ed18b2_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第三十八条（节选）　管线应急抢修需要占用、挖掘城市道路的，可以先行施工，同时通知住房和城乡建设主管部门和公安交通管理部门，依法补办批准手续。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2321b96cf4fd_38 : Rule :=
  ⟨"管线应急抢修需要占用、挖掘城市道路的，", "本分句依上下文确定的适用主体", "", "先行施工，同时通知住房和城乡建设主管部门和公安交通管理部门，依法补办批准手续", .choice⟩
theorem rule_2321b96cf4fd_38 (e : Evidence) :
    review check_2321b96cf4fd_38 e = outcome check_2321b96cf4fd_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_2321b96cf4fd_38.context = .yes ∧ e.party check_2321b96cf4fd_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2321b96cf4fd_38.action = .yes ∧ qualification check_2321b96cf4fd_38 e = .yes :=
  review_iff check_2321b96cf4fd_38 e
example : tests check_2321b96cf4fd_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第二十条（节选）　金属冶炼、建筑施工、船舶修造、船舶拆解、运输单位和危险物品的生产、经营、储存、装卸单位以及其他高危行业、领域生产经营单位应当实行负责人现场带班制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7605cb52c4c_20 : Rule :=
  ⟨"金属冶炼、建筑施工、船舶修造、船舶拆解、运输单位和危险物品的生产、经营、储存、装卸单位以及其他高危行业、领域生产经营单位", "金属冶炼、建筑施工、船舶修造、船舶拆解、运输单位和危险物品的生产、经营、储存、装卸单位以及其他高危行业、领域生产经营单位", "", "实行负责人现场带班制度", .duty⟩
theorem rule_e7605cb52c4c_20 (e : Evidence) :
    review check_e7605cb52c4c_20 e = outcome check_e7605cb52c4c_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7605cb52c4c_20.context = .yes ∧ e.party check_e7605cb52c4c_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7605cb52c4c_20.action = .yes ∧ qualification check_e7605cb52c4c_20 e = .yes :=
  review_iff check_e7605cb52c4c_20 e
example : tests check_e7605cb52c4c_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第二十七条（节选）　在餐饮、学校、医院、农贸市场、商住混合体、群租房等人员密集场所使用燃气的，应当安装使用燃气泄漏安全保护装置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e7605cb52c4c_27 : Rule :=
  ⟨"在餐饮、学校、医院、农贸市场、商住混合体、群租房等人员密集场所使用燃气的，", "本分句依上下文确定的适用主体", "", "安装使用燃气泄漏安全保护装置", .duty⟩
theorem rule_e7605cb52c4c_27 (e : Evidence) :
    review check_e7605cb52c4c_27 e = outcome check_e7605cb52c4c_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_e7605cb52c4c_27.context = .yes ∧ e.party check_e7605cb52c4c_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e7605cb52c4c_27.action = .yes ∧ qualification check_e7605cb52c4c_27 e = .yes :=
  review_iff check_e7605cb52c4c_27 e
example : tests check_e7605cb52c4c_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第十八条（节选）　产生、收集、贮存、运输、利用、处置工业危险废物的单位，应当依法制定意外事故的防范措施和应急预案，并向生态环境主管部门和其他负有工业危险废物污染防治监督管理职责的部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba91a7143633_18 : Rule :=
  ⟨"产生、收集、贮存、运输、利用、处置工业危险废物的单位，", "本分句依上下文确定的适用主体", "依法", "制定意外事故的防范措施和应急预案，并向生态环境主管部门和其他负有工业危险废物污染防治监督管理职责的部门备案", .duty⟩
theorem rule_ba91a7143633_18 (e : Evidence) :
    review check_ba91a7143633_18 e = outcome check_ba91a7143633_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba91a7143633_18.context = .yes ∧ e.party check_ba91a7143633_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba91a7143633_18.action = .yes ∧ qualification check_ba91a7143633_18 e = .yes :=
  review_iff check_ba91a7143633_18 e
example : tests check_ba91a7143633_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第十九条（节选）　收集、贮存、运输、利用、处置工业危险废物的单位，应当按照国家有关规定，投保环境污染责任强制保险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba91a7143633_19 : Rule :=
  ⟨"收集、贮存、运输、利用、处置工业危险废物的单位，", "本分句依上下文确定的适用主体", "", "按照国家有关规定，投保环境污染责任强制保险", .duty⟩
theorem rule_ba91a7143633_19 (e : Evidence) :
    review check_ba91a7143633_19 e = outcome check_ba91a7143633_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba91a7143633_19.context = .yes ∧ e.party check_ba91a7143633_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba91a7143633_19.action = .yes ∧ qualification check_ba91a7143633_19 e = .yes :=
  review_iff check_ba91a7143633_19 e
example : tests check_ba91a7143633_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第二十八条（节选）　酒产区地下水保护区内既有的化工园区和化工项目以及工业集聚区、危险废物处置场、危险废物填埋场、垃圾填埋场或者焚烧场等的运营、管理单位，应当采取防渗漏、防扬散、防雨淋等措施，并建设地下水水质监测井进行监测，防止地下水污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ec398fad8ef5_28 : Rule :=
  ⟨"酒产区地下水保护区内既有的化工园区和化工项目以及工业集聚区、危险废物处置场、危险废物填埋场、垃圾填埋场或者焚烧场等的运营、管理单位，", "本分句依上下文确定的适用主体", "", "采取防渗漏、防扬散、防雨淋等措施，并建设地下水水质监测井进行监测，防止地下水污染", .duty⟩
theorem rule_ec398fad8ef5_28 (e : Evidence) :
    review check_ec398fad8ef5_28 e = outcome check_ec398fad8ef5_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_ec398fad8ef5_28.context = .yes ∧ e.party check_ec398fad8ef5_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ec398fad8ef5_28.action = .yes ∧ qualification check_ec398fad8ef5_28 e = .yes :=
  review_iff check_ec398fad8ef5_28 e
example : tests check_ec398fad8ef5_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第十二条（节选）　政府专职消防救援队伍应当加强与国家综合性消防救援队伍的联勤联训，提升协同救援能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f98c956b8467_12 : Rule :=
  ⟨"政府专职消防救援队伍", "本分句依上下文确定的适用主体", "", "加强与国家综合性消防救援队伍的联勤联训，提升协同救援能力", .duty⟩
theorem rule_f98c956b8467_12 (e : Evidence) :
    review check_f98c956b8467_12 e = outcome check_f98c956b8467_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_f98c956b8467_12.context = .yes ∧ e.party check_f98c956b8467_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f98c956b8467_12.action = .yes ∧ qualification check_f98c956b8467_12 e = .yes :=
  review_iff check_f98c956b8467_12 e
example : tests check_f98c956b8467_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第二十七条（节选）　化工园区应当统筹考虑规划面积、产业结构和布局、规模、重大危险源和事故风险等因素，按照国家和省相关标准，科学规划建设消防救援站，确保人员、车辆、装备、器材满足园区事故救援处置需要。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f98c956b8467_27 : Rule :=
  ⟨"化工园区", "本分句依上下文确定的适用主体", "", "统筹考虑规划面积、产业结构和布局、规模、重大危险源和事故风险等因素，按照国家和省相关标准，科学规划建设消防救援站，确保人员、车辆、装备、器材满足园区事故救援处置需要", .duty⟩
theorem rule_f98c956b8467_27 (e : Evidence) :
    review check_f98c956b8467_27 e = outcome check_f98c956b8467_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_f98c956b8467_27.context = .yes ∧ e.party check_f98c956b8467_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f98c956b8467_27.action = .yes ∧ qualification check_f98c956b8467_27 e = .yes :=
  review_iff check_f98c956b8467_27 e
example : tests check_f98c956b8467_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
