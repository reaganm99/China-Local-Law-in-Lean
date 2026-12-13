import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《包头市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190915f2479754c
原文节选
第六十九条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3cb1c0258161_69 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", "本分句依上下文确定的适用主体", "", "会同有关设区的市人民代表大会及其常务委员会建立区域协同立法工作机制，协同制定地方性法规，在本行政区域或者有关区域内实施", .choice⟩
theorem rule_3cb1c0258161_69 (e : Evidence) :
    review check_3cb1c0258161_69 e = outcome check_3cb1c0258161_69.mode true ↔ e.sameEvent = true ∧
    e.applies check_3cb1c0258161_69.context = .yes ∧ e.party check_3cb1c0258161_69.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3cb1c0258161_69.action = .yes ∧ qualification check_3cb1c0258161_69 e = .yes :=
  review_iff check_3cb1c0258161_69 e
example : tests check_3cb1c0258161_69 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《包头市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b964cfe23a9
原文节选
第四十八条（节选）　市人民代表大会常务委员会主任、秘书长，市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长的候选人数可以多一人，进行差额选举；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d46332588422_48 : Rule :=
  ⟨"市人民代表大会常务委员会主任、秘书长，市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长的候选人数", "本分句依上下文确定的适用主体", "", "多一人，进行差额选举", .choice⟩
theorem rule_d46332588422_48 (e : Evidence) :
    review check_d46332588422_48 e = outcome check_d46332588422_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_d46332588422_48.context = .yes ∧ e.party check_d46332588422_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d46332588422_48.action = .yes ∧ qualification check_d46332588422_48 e = .yes :=
  review_iff check_d46332588422_48 e
example : tests check_d46332588422_48 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第二十一条（节选）　市、旗县区人民政府有关部门应当按照“谁认定、谁修复”原则，做好各领域信用修复工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bdab6769688f_21 : Rule :=
  ⟨"市、旗县区人民政府有关部门", "市、旗县区人民政府有关部门", "", "按照“谁认定、谁修复”原则，做好各领域信用修复工作", .duty⟩
theorem rule_bdab6769688f_21 (e : Evidence) :
    review check_bdab6769688f_21 e = outcome check_bdab6769688f_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdab6769688f_21.context = .yes ∧ e.party check_bdab6769688f_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdab6769688f_21.action = .yes ∧ qualification check_bdab6769688f_21 e = .yes :=
  review_iff check_bdab6769688f_21 e
example : tests check_bdab6769688f_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9710beb4e2b
原文节选
第三十九条（节选）　市、旗县区人民政府应当践行绿水青山就是金山银山理念，严守生态保护红线，严格施行生态空间管控，加强自然资源和生物多样性保护，强化水、土壤、大气等污染防治，积极应对气候变化，加快建设人与自然和谐共生的美丽包头。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bdab6769688f_39 : Rule :=
  ⟨"市、旗县区人民政府", "市、旗县区人民政府", "", "践行绿水青山就是金山银山理念，严守生态保护红线，严格施行生态空间管控，加强自然资源和生物多样性保护，强化水、土壤、大气等污染防治，积极应对气候变化，加快建设人与自然和谐共生的美丽包头", .duty⟩
theorem rule_bdab6769688f_39 (e : Evidence) :
    review check_bdab6769688f_39 e = outcome check_bdab6769688f_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_bdab6769688f_39.context = .yes ∧ e.party check_bdab6769688f_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bdab6769688f_39.action = .yes ∧ qualification check_bdab6769688f_39 e = .yes :=
  review_iff check_bdab6769688f_39 e
example : tests check_bdab6769688f_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文节选
第二条（节选）　在本市行政区域内养犬和对养犬的管理，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1f6bf4449de_2 : Rule :=
  ⟨"在本市行政区域内养犬和对养犬的管理，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_b1f6bf4449de_2 (e : Evidence) :
    review check_b1f6bf4449de_2 e = outcome check_b1f6bf4449de_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1f6bf4449de_2.context = .yes ∧ e.party check_b1f6bf4449de_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1f6bf4449de_2.action = .yes ∧ qualification check_b1f6bf4449de_2 e = .yes :=
  review_iff check_b1f6bf4449de_2 e
example : tests check_b1f6bf4449de_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文节选
第三条（节选）　市和旗县区人民政府、稀土高新技术产业开发区管理机构应当加强对养犬管理工作的领导，建立由公安、财政、城市管理综合执法、市场监督管理、住房和城乡建设、农牧、卫生健康等部门参加的养犬管理联席会议制度，协商解决养犬管理中的重大问题。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1f6bf4449de_3 : Rule :=
  ⟨"市和旗县区人民政府、稀土高新技术产业开发区管理机构", "市和旗县区人民政府、稀土高新技术产业开发区管理机构", "", "加强对养犬管理工作的领导，建立由公安、财政、城市管理综合执法、市场监督管理、住房和城乡建设、农牧、卫生健康等部门参加的养犬管理联席会议制度，协商解决养犬管理中的重大问题", .duty⟩
theorem rule_b1f6bf4449de_3 (e : Evidence) :
    review check_b1f6bf4449de_3 e = outcome check_b1f6bf4449de_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1f6bf4449de_3.context = .yes ∧ e.party check_b1f6bf4449de_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1f6bf4449de_3.action = .yes ∧ qualification check_b1f6bf4449de_3 e = .yes :=
  review_iff check_b1f6bf4449de_3 e
example : tests check_b1f6bf4449de_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文节选
第十条（节选）　公安派出所对符合条件的养犬人应当即时发放养犬登记证、犬牌。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1f6bf4449de_10 : Rule :=
  ⟨"公安派出所对符合条件的养犬人", "本分句依上下文确定的适用主体", "", "即时发放养犬登记证、犬牌", .duty⟩
theorem rule_b1f6bf4449de_10 (e : Evidence) :
    review check_b1f6bf4449de_10 e = outcome check_b1f6bf4449de_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1f6bf4449de_10.context = .yes ∧ e.party check_b1f6bf4449de_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1f6bf4449de_10.action = .yes ∧ qualification check_b1f6bf4449de_10 e = .yes :=
  review_iff check_b1f6bf4449de_10 e
example : tests check_b1f6bf4449de_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文节选
第十五条（节选）　犬只死亡或者失踪的，养犬人应当到登记机关办理注销手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1f6bf4449de_15 : Rule :=
  ⟨"犬只死亡或者失踪的，养犬人", "本分句依上下文确定的适用主体", "", "到登记机关办理注销手续", .duty⟩
theorem rule_b1f6bf4449de_15 (e : Evidence) :
    review check_b1f6bf4449de_15 e = outcome check_b1f6bf4449de_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1f6bf4449de_15.context = .yes ∧ e.party check_b1f6bf4449de_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1f6bf4449de_15.action = .yes ∧ qualification check_b1f6bf4449de_15 e = .yes :=
  review_iff check_b1f6bf4449de_15 e
example : tests check_b1f6bf4449de_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文节选
第十六条（节选）　领养人应当符合本条例规定的条件并办理相关手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1f6bf4449de_16 : Rule :=
  ⟨"领养人", "本分句依上下文确定的适用主体", "", "符合本条例规定的条件并办理相关手续", .duty⟩
theorem rule_b1f6bf4449de_16 (e : Evidence) :
    review check_b1f6bf4449de_16 e = outcome check_b1f6bf4449de_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1f6bf4449de_16.context = .yes ∧ e.party check_b1f6bf4449de_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1f6bf4449de_16.action = .yes ∧ qualification check_b1f6bf4449de_16 e = .yes :=
  review_iff check_b1f6bf4449de_16 e
example : tests check_b1f6bf4449de_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c69e972578f
原文节选
第二十二条（节选）　从事犬类规模养殖、销售和犬只寄养、托管、训练、诊疗、美容等活动的经营者，应当采取有效措施预防、制止犬只扰民。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b1f6bf4449de_22 : Rule :=
  ⟨"从事犬类规模养殖、销售和犬只寄养、托管、训练、诊疗、美容等活动的经营者，", "本分句依上下文确定的适用主体", "", "采取有效措施预防、制止犬只扰民", .duty⟩
theorem rule_b1f6bf4449de_22 (e : Evidence) :
    review check_b1f6bf4449de_22 e = outcome check_b1f6bf4449de_22.mode true ↔ e.sameEvent = true ∧
    e.applies check_b1f6bf4449de_22.context = .yes ∧ e.party check_b1f6bf4449de_22.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b1f6bf4449de_22.action = .yes ∧ qualification check_b1f6bf4449de_22 e = .yes :=
  review_iff check_b1f6bf4449de_22 e
example : tests check_b1f6bf4449de_22 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
原文节选
第十九条（节选）　非地名行政主管部门编辑并公开出版的涉及本市的地图、交通指南、电话号码簿等地名密集出版物和开展地名信息化服务，应当以地名行政主管部门的地名资料为准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_be39493878b4_19 : Rule :=
  ⟨"非地名行政主管部门编辑并公开出版的涉及本市的地图、交通指南、电话号码簿等地名密集出版物和开展地名信息化服务，", "本分句依上下文确定的适用主体", "", "以地名行政主管部门的地名资料为准", .duty⟩
theorem rule_be39493878b4_19 (e : Evidence) :
    review check_be39493878b4_19 e = outcome check_be39493878b4_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_be39493878b4_19.context = .yes ∧ e.party check_be39493878b4_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be39493878b4_19.action = .yes ∧ qualification check_be39493878b4_19 e = .yes :=
  review_iff check_be39493878b4_19 e
example : tests check_be39493878b4_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第十二条（节选）　规划区范围、规划区内建设用地规模、基础设施和公共服务设施用地、绿化和广场用地、水源地和水系、基本农田、环境保护、自然与历史文化遗产保护以及防灾减灾等内容，应当作为城市总体规划、镇总体规划的强制性内容。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4bcc27febdad_12 : Rule :=
  ⟨"规划区范围、规划区内建设用地规模、基础设施和公共服务设施用地、绿化和广场用地、水源地和水系、基本农田、环境保护、自然与历史文化遗产保护以及防灾减灾等内容，", "本分句依上下文确定的适用主体", "", "作为城市总体规划、镇总体规划的强制性内容", .duty⟩
theorem rule_4bcc27febdad_12 (e : Evidence) :
    review check_4bcc27febdad_12 e = outcome check_4bcc27febdad_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bcc27febdad_12.context = .yes ∧ e.party check_4bcc27febdad_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bcc27febdad_12.action = .yes ∧ qualification check_4bcc27febdad_12 e = .yes :=
  review_iff check_4bcc27febdad_12 e
example : tests check_4bcc27febdad_12 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第二十六条（节选）　市、旗县区人民政府应当统筹推进城市交通和燃气、热力、给排水、供电、通信等地下管网管廊的规划、建设和管理，避免道路重复开挖。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ece0151f5db6_26 : Rule :=
  ⟨"市、旗县区人民政府", "市、旗县区人民政府", "", "统筹推进城市交通和燃气、热力、给排水、供电、通信等地下管网管廊的规划、建设和管理，避免道路重复开挖", .duty⟩
theorem rule_ece0151f5db6_26 (e : Evidence) :
    review check_ece0151f5db6_26 e = outcome check_ece0151f5db6_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_ece0151f5db6_26.context = .yes ∧ e.party check_ece0151f5db6_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ece0151f5db6_26.action = .yes ∧ qualification check_ece0151f5db6_26 e = .yes :=
  review_iff check_ece0151f5db6_26 e
example : tests check_ece0151f5db6_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48e6d31d1100
原文节选
第三十四条（节选）　市人民政府城市绿化主管部门应当组织城市绿化的科学研究，推广先进技术，建立种源库，促进绿化科技成果的转化；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fb6ea4ccd338_34 : Rule :=
  ⟨"市人民政府城市绿化主管部门", "市人民政府城市绿化主管部门", "", "组织城市绿化的科学研究，推广先进技术，建立种源库，促进绿化科技成果的转化", .duty⟩
theorem rule_fb6ea4ccd338_34 (e : Evidence) :
    review check_fb6ea4ccd338_34 e = outcome check_fb6ea4ccd338_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_fb6ea4ccd338_34.context = .yes ∧ e.party check_fb6ea4ccd338_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fb6ea4ccd338_34.action = .yes ∧ qualification check_fb6ea4ccd338_34 e = .yes :=
  review_iff check_fb6ea4ccd338_34 e
example : tests check_fb6ea4ccd338_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第三十一条（节选）　任何组织和个人发现未成年人携带该类器具时，可以予以劝阻，必要时报告公安机关处理。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_99d6c6655cee_31 : Rule :=
  ⟨"任何组织和个人发现未成年人携带该类器具时，", "本分句依上下文确定的适用主体", "", "予以劝阻，必要时报告公安机关处理", .choice⟩
theorem rule_99d6c6655cee_31 (e : Evidence) :
    review check_99d6c6655cee_31 e = outcome check_99d6c6655cee_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_99d6c6655cee_31.context = .yes ∧ e.party check_99d6c6655cee_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_99d6c6655cee_31.action = .yes ∧ qualification check_99d6c6655cee_31 e = .yes :=
  review_iff check_99d6c6655cee_31 e
example : tests check_99d6c6655cee_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第十一条（节选）　市、旗县区人民政府，有关部门应当根据本级气象灾害防御规划，结合本地气象灾害的特点和可能造成的危害，组织制定本行政区域的气象灾害应急预案，报上一级人民政府、有关部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fbcaefad7311_11 : Rule :=
  ⟨"市、旗县区人民政府", "有关部门", "", "根据本级气象灾害防御规划，结合本地气象灾害的特点和可能造成的危害，组织制定本行政区域的气象灾害应急预案，报上一级人民政府、有关部门备案", .duty⟩
theorem rule_fbcaefad7311_11 (e : Evidence) :
    review check_fbcaefad7311_11 e = outcome check_fbcaefad7311_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbcaefad7311_11.context = .yes ∧ e.party check_fbcaefad7311_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbcaefad7311_11.action = .yes ∧ qualification check_fbcaefad7311_11 e = .yes :=
  review_iff check_fbcaefad7311_11 e
example : tests check_fbcaefad7311_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a118e651b20e1b
原文节选
第二十八条（节选）　市、旗县区人民政府应当组织气象主管机构和发展改革、自然资源、生态环境、交通运输、水务、农牧、文化旅游广电、应急管理、林业草原等部门和水文、电力、铁路、民航等单位建立气象灾害信息共享平台。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fbcaefad7311_28 : Rule :=
  ⟨"市、旗县区人民政府", "市、旗县区人民政府", "", "组织气象主管机构和发展改革、自然资源、生态环境、交通运输、水务、农牧、文化旅游广电、应急管理、林业草原等部门和水文、电力、铁路、民航等单位建立气象灾害信息共享平台", .duty⟩
theorem rule_fbcaefad7311_28 (e : Evidence) :
    review check_fbcaefad7311_28 e = outcome check_fbcaefad7311_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_fbcaefad7311_28.context = .yes ∧ e.party check_fbcaefad7311_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fbcaefad7311_28.action = .yes ∧ qualification check_fbcaefad7311_28 e = .yes :=
  review_iff check_fbcaefad7311_28 e
example : tests check_fbcaefad7311_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019192c9ada11888
原文节选
第三条（节选）　本市河道管理，应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_882f73f9d970_3 : Rule :=
  ⟨"本市河道管理，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线", .duty⟩
theorem rule_882f73f9d970_3 (e : Evidence) :
    review check_882f73f9d970_3 e = outcome check_882f73f9d970_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_882f73f9d970_3.context = .yes ∧ e.party check_882f73f9d970_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_882f73f9d970_3.action = .yes ∧ qualification check_882f73f9d970_3 e = .yes :=
  review_iff check_882f73f9d970_3 e
example : tests check_882f73f9d970_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b48fe55ee0dd6
原文节选
第三十四条（节选）　以燃气为动力能源的运输用户和燃气供气站点，必须执行有关的国家标准或者行业标准，建立专门的安全管理制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7ab5320e6888_34 : Rule :=
  ⟨"以燃气为动力能源的运输用户和燃气供气站点，", "本分句依上下文确定的适用主体", "", "执行有关的国家标准或者行业标准，建立专门的安全管理制度", .duty⟩
theorem rule_7ab5320e6888_34 (e : Evidence) :
    review check_7ab5320e6888_34 e = outcome check_7ab5320e6888_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ab5320e6888_34.context = .yes ∧ e.party check_7ab5320e6888_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ab5320e6888_34.action = .yes ∧ qualification check_7ab5320e6888_34 e = .yes :=
  review_iff check_7ab5320e6888_34 e
example : tests check_7ab5320e6888_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第十六条（节选）　各类公共场所、医疗卫生机构、服务行业应当结合各自特点，通过宣传栏、电子显示屏等形式开展卫生宣传和健康教育活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9f5e7c9cad1_16 : Rule :=
  ⟨"各类公共场所、医疗卫生机构、服务行业", "本分句依上下文确定的适用主体", "", "结合各自特点，通过宣传栏、电子显示屏等形式开展卫生宣传和健康教育活动", .duty⟩
theorem rule_a9f5e7c9cad1_16 (e : Evidence) :
    review check_a9f5e7c9cad1_16 e = outcome check_a9f5e7c9cad1_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9f5e7c9cad1_16.context = .yes ∧ e.party check_a9f5e7c9cad1_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9f5e7c9cad1_16.action = .yes ∧ qualification check_a9f5e7c9cad1_16 e = .yes :=
  review_iff check_a9f5e7c9cad1_16 e
example : tests check_a9f5e7c9cad1_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282281a96475
原文节选
第二十三条（节选）　市和旗县区爱卫会应当根据当地病媒生物活动高峰规律，组织集中统一的病媒生物预防控制活动。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a9f5e7c9cad1_23 : Rule :=
  ⟨"市和旗县区爱卫会", "本分句依上下文确定的适用主体", "", "根据当地病媒生物活动高峰规律，组织集中统一的病媒生物预防控制活动", .duty⟩
theorem rule_a9f5e7c9cad1_23 (e : Evidence) :
    review check_a9f5e7c9cad1_23 e = outcome check_a9f5e7c9cad1_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a9f5e7c9cad1_23.context = .yes ∧ e.party check_a9f5e7c9cad1_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a9f5e7c9cad1_23.action = .yes ∧ qualification check_a9f5e7c9cad1_23 e = .yes :=
  review_iff check_a9f5e7c9cad1_23 e
example : tests check_a9f5e7c9cad1_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《包头市稀土高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e658f8257a
原文节选
第十三条（节选）　经批准，公安、工商、税务、法院等部门，可以在开发区内设立派出机构或者分支机构，依法履行职责。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_5fef78e1f209_13 : Rule :=
  ⟨"经批准，公安、工商、税务、法院等部门，", "本分句依上下文确定的适用主体", "", "在开发区内设立派出机构或者分支机构，依法履行职责", .choice⟩
theorem rule_5fef78e1f209_13 (e : Evidence) :
    review check_5fef78e1f209_13 e = outcome check_5fef78e1f209_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_5fef78e1f209_13.context = .yes ∧ e.party check_5fef78e1f209_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5fef78e1f209_13.action = .yes ∧ qualification check_5fef78e1f209_13 e = .yes :=
  review_iff check_5fef78e1f209_13 e
example : tests check_5fef78e1f209_13 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
