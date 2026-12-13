import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《保定国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b7291e8423ed
原文节选
第二十条（节选）　高新区应当加强与国际高科技园区、境外高等院校和研究开发机构的交流与合作，推动建设国际合作科技园区；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_06886133f445_20 : Rule :=
  ⟨"高新区", "本分句依上下文确定的适用主体", "", "加强与国际高科技园区、境外高等院校和研究开发机构的交流与合作，推动建设国际合作科技园区", .duty⟩
theorem rule_06886133f445_20 (e : Evidence) :
    review check_06886133f445_20 e = outcome check_06886133f445_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_06886133f445_20.context = .yes ∧ e.party check_06886133f445_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_06886133f445_20.action = .yes ∧ qualification check_06886133f445_20 e = .yes :=
  review_iff check_06886133f445_20 e
example : tests check_06886133f445_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第十一条（节选）　物业服务企业应当协助乡级人民政府、街道办事处、居民委员会、村民委员会做好本居住区养犬管理的相关工作，加强对依法养犬、文明养犬、科学养犬的宣传引导，对违法养犬行为进行劝阻，并及时报告有关部门。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bfb76cfe082_11 : Rule :=
  ⟨"物业服务企业", "物业服务企业", "", "协助乡级人民政府、街道办事处、居民委员会、村民委员会做好本居住区养犬管理的相关工作，加强对依法养犬、文明养犬、科学养犬的宣传引导，对违法养犬行为进行劝阻，并及时报告有关部门", .duty⟩
theorem rule_6bfb76cfe082_11 (e : Evidence) :
    review check_6bfb76cfe082_11 e = outcome check_6bfb76cfe082_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfb76cfe082_11.context = .yes ∧ e.party check_6bfb76cfe082_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfb76cfe082_11.action = .yes ∧ qualification check_6bfb76cfe082_11 e = .yes :=
  review_iff check_6bfb76cfe082_11 e
example : tests check_6bfb76cfe082_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第二十一条（节选）　县级公安机关负责养犬登记申请的审查，符合本条例养犬规定的，应当予以登记，采集、录入犬只信息，制作、发放犬只电子标识；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bfb76cfe082_21 : Rule :=
  ⟨"县级公安机关负责养犬登记申请的审查，符合本条例养犬规定的，", "本分句依上下文确定的适用主体", "", "予以登记，采集、录入犬只信息，制作、发放犬只电子标识", .duty⟩
theorem rule_6bfb76cfe082_21 (e : Evidence) :
    review check_6bfb76cfe082_21 e = outcome check_6bfb76cfe082_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfb76cfe082_21.context = .yes ∧ e.party check_6bfb76cfe082_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfb76cfe082_21.action = .yes ∧ qualification check_6bfb76cfe082_21 e = .yes :=
  review_iff check_6bfb76cfe082_21 e
example : tests check_6bfb76cfe082_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第二十三条（节选）　养犬人信息变更、犬只体貌特征发生重大变化的，养犬人应当持养犬登记证到原办理机关办理变更登记手续；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bfb76cfe082_23 : Rule :=
  ⟨"养犬人信息变更、犬只体貌特征发生重大变化的，养犬人", "本分句依上下文确定的适用主体", "", "持养犬登记证到原办理机关办理变更登记手续", .duty⟩
theorem rule_6bfb76cfe082_23 (e : Evidence) :
    review check_6bfb76cfe082_23 e = outcome check_6bfb76cfe082_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfb76cfe082_23.context = .yes ∧ e.party check_6bfb76cfe082_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfb76cfe082_23.action = .yes ∧ qualification check_6bfb76cfe082_23 e = .yes :=
  review_iff check_6bfb76cfe082_23 e
example : tests check_6bfb76cfe082_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第三十三条（节选）　重点管理区内，养犬人携带犬只出户时还应当避开每日七时至九时、十七时至十九时市民出行高峰时段。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bfb76cfe082_33 : Rule :=
  ⟨"重点管理区内，养犬人携带犬只出户时还", "本分句依上下文确定的适用主体", "", "避开每日七时至九时、十七时至十九时市民出行高峰时段", .duty⟩
theorem rule_6bfb76cfe082_33 (e : Evidence) :
    review check_6bfb76cfe082_33 e = outcome check_6bfb76cfe082_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfb76cfe082_33.context = .yes ∧ e.party check_6bfb76cfe082_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfb76cfe082_33.action = .yes ∧ qualification check_6bfb76cfe082_33 e = .yes :=
  review_iff check_6bfb76cfe082_33 e
example : tests check_6bfb76cfe082_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第三十七条（节选）　任何单位和个人不得随意弃置病死犬只。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bfb76cfe082_37 : Rule :=
  ⟨"任何单位和个人", "任何单位和个人", "", "随意弃置病死犬只", .ban⟩
theorem rule_6bfb76cfe082_37 (e : Evidence) :
    review check_6bfb76cfe082_37 e = outcome check_6bfb76cfe082_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfb76cfe082_37.context = .yes ∧ e.party check_6bfb76cfe082_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfb76cfe082_37.action = .yes ∧ qualification check_6bfb76cfe082_37 e = .yes :=
  review_iff check_6bfb76cfe082_37 e
example : tests check_6bfb76cfe082_37 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第四十二条（节选）　公安机关和农业农村部门应当对犬只救助工作进行监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bfb76cfe082_42 : Rule :=
  ⟨"公安机关和农业农村部门", "公安机关和农业农村部门", "", "对犬只救助工作进行监督检查", .duty⟩
theorem rule_6bfb76cfe082_42 (e : Evidence) :
    review check_6bfb76cfe082_42 e = outcome check_6bfb76cfe082_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfb76cfe082_42.context = .yes ∧ e.party check_6bfb76cfe082_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfb76cfe082_42.action = .yes ∧ qualification check_6bfb76cfe082_42 e = .yes :=
  review_iff check_6bfb76cfe082_42 e
example : tests check_6bfb76cfe082_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb3eab755399
原文节选
第四十四条（节选）　县级以上人民政府可以在本辖区划定一定区域作为犬只交易市场。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bfb76cfe082_44 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "在本辖区划定一定区域作为犬只交易市场", .choice⟩
theorem rule_6bfb76cfe082_44 (e : Evidence) :
    review check_6bfb76cfe082_44 e = outcome check_6bfb76cfe082_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bfb76cfe082_44.context = .yes ∧ e.party check_6bfb76cfe082_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bfb76cfe082_44.action = .yes ∧ qualification check_6bfb76cfe082_44 e = .yes :=
  review_iff check_6bfb76cfe082_44 e
example : tests check_6bfb76cfe082_44 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《保定市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176990e08cc2ba0
原文节选
第十三条（节选）　园区开发、大型住宅小区建设以及新建、改建、扩建火车站、长途汽车客运站、旅游景点、大型商业、娱乐、文化、教育、体育、医疗设施等公共设施，以及物流、仓储等物流集散场所时，应当进行交通影响评价。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5d78b5f33c4b_13 : Rule :=
  ⟨"园区开发、大型住宅小区建设以及新建、改建、扩建火车站、长途汽车客运站、旅游景点、大型商业、娱乐、文化、教育、体育、医疗设施等公共设施，以及物流、仓储等物流集散场所时，", "本分句依上下文确定的适用主体", "", "进行交通影响评价", .duty⟩
theorem rule_5d78b5f33c4b_13 (e : Evidence) :
    review check_5d78b5f33c4b_13 e = outcome check_5d78b5f33c4b_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d78b5f33c4b_13.context = .yes ∧ e.party check_5d78b5f33c4b_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d78b5f33c4b_13.action = .yes ∧ qualification check_5d78b5f33c4b_13 e = .yes :=
  review_iff check_5d78b5f33c4b_13 e
example : tests check_5d78b5f33c4b_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e14018068e14a486d92
原文节选
第十九条（节选）　城市园林绿化应当体现生态要求，注重植物群落的多样性、合理性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c0c1300d0bb2_19 : Rule :=
  ⟨"城市园林绿化", "本分句依上下文确定的适用主体", "", "体现生态要求，注重植物群落的多样性、合理性", .duty⟩
theorem rule_c0c1300d0bb2_19 (e : Evidence) :
    review check_c0c1300d0bb2_19 e = outcome check_c0c1300d0bb2_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_c0c1300d0bb2_19.context = .yes ∧ e.party check_c0c1300d0bb2_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c0c1300d0bb2_19.action = .yes ∧ qualification check_c0c1300d0bb2_19 e = .yes :=
  review_iff check_c0c1300d0bb2_19 e
example : tests check_c0c1300d0bb2_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b118504177df1
原文节选
第三十五条（节选）　市、县级人民政府有关部门应当按照职责分工进行日常监管。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_85481e54e05b_35 : Rule :=
  ⟨"市、县级人民政府有关部门", "市、县级人民政府有关部门", "", "按照职责分工进行日常监管", .duty⟩
theorem rule_85481e54e05b_35 (e : Evidence) :
    review check_85481e54e05b_35 e = outcome check_85481e54e05b_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_85481e54e05b_35.context = .yes ∧ e.party check_85481e54e05b_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_85481e54e05b_35.action = .yes ∧ qualification check_85481e54e05b_35 e = .yes :=
  review_iff check_85481e54e05b_35 e
example : tests check_85481e54e05b_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a156d87af83ee3
原文节选
第四十一条（节选）　市、县级人民政府农业农村主管部门应当指导从事种植、养殖的农业生产经营者科学合理使用农药、化肥、兽药、饲料等，减轻对大气环境的影响。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a1c784951de7_41 : Rule :=
  ⟨"市、县级人民政府农业农村主管部门", "市、县级人民政府农业农村主管部门", "", "指导从事种植、养殖的农业生产经营者科学合理使用农药、化肥、兽药、饲料等，减轻对大气环境的影响", .duty⟩
theorem rule_a1c784951de7_41 (e : Evidence) :
    review check_a1c784951de7_41 e = outcome check_a1c784951de7_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_a1c784951de7_41.context = .yes ∧ e.party check_a1c784951de7_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a1c784951de7_41.action = .yes ∧ qualification check_a1c784951de7_41 e = .yes :=
  review_iff check_a1c784951de7_41 e
example : tests check_a1c784951de7_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656601c87a06bf
原文节选
第四十三条（节选）　人民法院、人民检察院、公安机关和市场监督管理等部门对依法没收的可移动工业遗产，应当登记造册，妥善保管，结案后依法处置。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0f896e9abd33_43 : Rule :=
  ⟨"人民法院、人民检察院、公安机关和市场监督管理等部门对依法没收的可移动工业遗产，", "本分句依上下文确定的适用主体", "", "登记造册，妥善保管，结案后依法处置", .duty⟩
theorem rule_0f896e9abd33_43 (e : Evidence) :
    review check_0f896e9abd33_43 e = outcome check_0f896e9abd33_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_0f896e9abd33_43.context = .yes ∧ e.party check_0f896e9abd33_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0f896e9abd33_43.action = .yes ∧ qualification check_0f896e9abd33_43 e = .yes :=
  review_iff check_0f896e9abd33_43 e
example : tests check_0f896e9abd33_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第十一条（节选）　驾驶人、乘车人不得向车外抛洒物品；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d968b67fcb9_11 : Rule :=
  ⟨"驾驶人、乘车人", "本分句依上下文确定的适用主体", "", "向车外抛洒物品", .ban⟩
theorem rule_2d968b67fcb9_11 (e : Evidence) :
    review check_2d968b67fcb9_11 e = outcome check_2d968b67fcb9_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d968b67fcb9_11.context = .yes ∧ e.party check_2d968b67fcb9_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d968b67fcb9_11.action = .yes ∧ qualification check_2d968b67fcb9_11 e = .yes :=
  review_iff check_2d968b67fcb9_11 e
example : tests check_2d968b67fcb9_11 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《保定市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00c7ea15259
原文节选
第三十七条（节选）　公安、应急管理、城市管理综合行政执法等部门，应当在举办重大群体性活动前制定预防和处置不文明行为的预案，及时通过网络、信息、电视、广播等发布相关提示。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d968b67fcb9_37 : Rule :=
  ⟨"公安、应急管理、城市管理综合行政执法等部门，", "本分句依上下文确定的适用主体", "", "在举办重大群体性活动前制定预防和处置不文明行为的预案，及时通过网络、信息、电视、广播等发布相关提示", .duty⟩
theorem rule_2d968b67fcb9_37 (e : Evidence) :
    review check_2d968b67fcb9_37 e = outcome check_2d968b67fcb9_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d968b67fcb9_37.context = .yes ∧ e.party check_2d968b67fcb9_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d968b67fcb9_37.action = .yes ∧ qualification check_2d968b67fcb9_37 e = .yes :=
  review_iff check_2d968b67fcb9_37 e
example : tests check_2d968b67fcb9_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《保定市白洋淀上游生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd24b96924a2b
原文节选
第三十三条（节选）　市、县级农业主管部门及有关部门应当指导农药生产企业、农药经营者设置农药包装物等废弃物回收点，指导农药使用者妥善保管农药包装物等废弃物并及时送交回收点。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_78435a9a53f3_33 : Rule :=
  ⟨"市、县级农业主管部门及有关部门", "市、县级农业主管部门及有关部门", "", "指导农药生产企业、农药经营者设置农药包装物等废弃物回收点，指导农药使用者妥善保管农药包装物等废弃物并及时送交回收点", .duty⟩
theorem rule_78435a9a53f3_33 (e : Evidence) :
    review check_78435a9a53f3_33 e = outcome check_78435a9a53f3_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_78435a9a53f3_33.context = .yes ∧ e.party check_78435a9a53f3_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78435a9a53f3_33.action = .yes ∧ qualification check_78435a9a53f3_33 e = .yes :=
  review_iff check_78435a9a53f3_33 e
example : tests check_78435a9a53f3_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
