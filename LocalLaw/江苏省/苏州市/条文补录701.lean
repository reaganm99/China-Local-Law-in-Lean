import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第四条（节选）　本市各级人民政府应当高标准统筹推进乡村建设，按照区域协同发展要求，片区化、组团式推进基础设施和公共服务设施共建共享共用。
各级职责
-/
def check_c2dd2bc45fb5_4 : Rule := ⟨.localLevels, "本市各级人民政府", "高标准统筹推进乡村建设，按照区域协同发展要求，片区化、组团式推进基础设施和公共服务设施共建共享共用", false⟩
theorem rule_c2dd2bc45fb5_4 (xs : List Entry) :
    review check_c2dd2bc45fb5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2dd2bc45fb5_4 x :=
  witness _ _
example : tests check_c2dd2bc45fb5_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第十八条（节选）　本市各级人民政府和有关部门应当按照有关规定对乡村的红色资源、古建筑、传统民居等，实行分级分类保护。
各级职责
-/
def check_c2dd2bc45fb5_18 : Rule := ⟨.localLevels, "本市各级人民政府和有关部门", "按照有关规定对乡村的红色资源、古建筑、传统民居等，实行分级分类保护", false⟩
theorem rule_c2dd2bc45fb5_18 (xs : List Entry) :
    review check_c2dd2bc45fb5_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2dd2bc45fb5_18 x :=
  witness _ _
example : tests check_c2dd2bc45fb5_18 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第二十三条（节选）　本市各级人民政府应当建立政府主导、多方参与的乡村基础设施、公共服务设施的维护管理机制，明确维护管理主体、责任和要求。
各级职责
-/
def check_c2dd2bc45fb5_23 : Rule := ⟨.localLevels, "本市各级人民政府", "建立政府主导、多方参与的乡村基础设施、公共服务设施的维护管理机制，明确维护管理主体、责任和要求", false⟩
theorem rule_c2dd2bc45fb5_23 (xs : List Entry) :
    review check_c2dd2bc45fb5_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2dd2bc45fb5_23 x :=
  witness _ _
example : tests check_c2dd2bc45fb5_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967bd42f9e4c03
原文节选
第八条（节选）　本市各级人民政府和有关部门应当根据营商环境评价结果，及时制定、调整优化营商环境政策措施。
各级职责
-/
def check_2395f509a9ed_8 : Rule := ⟨.localLevels, "本市各级人民政府和有关部门", "根据营商环境评价结果，及时制定、调整优化营商环境政策措施", false⟩
theorem rule_2395f509a9ed_8 (xs : List Entry) :
    review check_2395f509a9ed_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2395f509a9ed_8 x :=
  witness _ _
example : tests check_2395f509a9ed_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f020bb10f6b
原文节选
第四十六条（节选）　任何单位和个人不得擅自改变既有公共汽车客运服务设施用地的用途。
普遍禁止
-/
def check_b348a4d7de94_46 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变既有公共汽车客运服务设施用地的用途", true⟩
theorem rule_b348a4d7de94_46 (xs : List Entry) :
    review check_b348a4d7de94_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b348a4d7de94_46 x :=
  witness _ _
example : tests check_b348a4d7de94_46 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第四条（节选）　本市各级人民政府应当每年组织开展依法养犬、文明养犬、科学养犬的集中宣传和养犬管理专项整治行动。
各级职责
-/
def check_62377885dc7e_4 : Rule := ⟨.localLevels, "本市各级人民政府", "每年组织开展依法养犬、文明养犬、科学养犬的集中宣传和养犬管理专项整治行动", false⟩
theorem rule_62377885dc7e_4 (xs : List Entry) :
    review check_62377885dc7e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62377885dc7e_4 x :=
  witness _ _
example : tests check_62377885dc7e_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f18ce28a0634
原文节选
第六条（节选）　居民委员会、村民委员会应当依法调解因养犬引起的纠纷。
村居委员会职责
-/
def check_62377885dc7e_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "依法调解因养犬引起的纠纷", false⟩
theorem rule_62377885dc7e_6 (xs : List Entry) :
    review check_62377885dc7e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_62377885dc7e_6 x :=
  witness _ _
example : tests check_62377885dc7e_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第六条（节选）　本市各级人民政府、城市管理等部门应当加强市容环卫知识的宣传教育，增强公民的环境卫生意识，树立良好的社会文明风尚。
各级职责
-/
def check_de15729894bf_6 : Rule := ⟨.localLevels, "本市各级人民政府、城市管理等部门", "加强市容环卫知识的宣传教育，增强公民的环境卫生意识，树立良好的社会文明风尚", false⟩
theorem rule_de15729894bf_6 (xs : List Entry) :
    review check_de15729894bf_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de15729894bf_6 x :=
  witness _ _
example : tests check_de15729894bf_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第七条（节选）　任何单位和个人都应当尊重环卫工作人员及其劳动。
普遍义务
-/
def check_de15729894bf_7 : Rule := ⟨.publicActors, "任何单位和个人都", "尊重环卫工作人员及其劳动", false⟩
theorem rule_de15729894bf_7 (xs : List Entry) :
    review check_de15729894bf_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de15729894bf_7 x :=
  witness _ _
example : tests check_de15729894bf_7 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第三十五条（节选）　任何单位和个人不得随意倾倒、抛撒、堆放。
普遍禁止
-/
def check_de15729894bf_35 : Rule := ⟨.publicActors, "任何单位和个人", "随意倾倒、抛撒、堆放", true⟩
theorem rule_de15729894bf_35 (xs : List Entry) :
    review check_de15729894bf_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de15729894bf_35 x :=
  witness _ _
example : tests check_de15729894bf_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174a0ca8d500150
原文节选
第六条（节选）　居民委员会、村民委员会应当在有关部门的指导下做好妇女权益保障工作。
村居委员会职责
-/
def check_d1d6580b7926_6 : Rule := ⟨.committees, "居民委员会、村民委员会", "在有关部门的指导下做好妇女权益保障工作", false⟩
theorem rule_d1d6580b7926_6 (xs : List Entry) :
    review check_d1d6580b7926_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d1d6580b7926_6 x :=
  witness _ _
example : tests check_d1d6580b7926_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第五条（节选）　本市各级人民政府应当加强安全生产基础设施建设和安全生产监管能力建设，所需经费列入本级预算。
各级职责
-/
def check_a9176b608e05_5 : Rule := ⟨.localLevels, "本市各级人民政府", "加强安全生产基础设施建设和安全生产监管能力建设，所需经费列入本级预算", false⟩
theorem rule_a9176b608e05_5 (xs : List Entry) :
    review check_a9176b608e05_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a9176b608e05_5 x :=
  witness _ _
example : tests check_a9176b608e05_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第十条（节选）　本市各级人民政府应当按照规定加强安全教育体验馆、安全生产培训中心等安全生产教育实践基地建设，定期开展安全生产宣传教育培训。
各级职责
-/
def check_a9176b608e05_10 : Rule := ⟨.localLevels, "本市各级人民政府", "按照规定加强安全教育体验馆、安全生产培训中心等安全生产教育实践基地建设，定期开展安全生产宣传教育培训", false⟩
theorem rule_a9176b608e05_10 (xs : List Entry) :
    review check_a9176b608e05_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a9176b608e05_10 x :=
  witness _ _
example : tests check_a9176b608e05_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第五条（节选）　村民委员会、居民委员会应当依法协助做好平安建设相关工作。
村居委员会职责
-/
def check_9dab65973c46_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "依法协助做好平安建设相关工作", false⟩
theorem rule_9dab65973c46_5 (xs : List Entry) :
    review check_9dab65973c46_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9dab65973c46_5 x :=
  witness _ _
example : tests check_9dab65973c46_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第四条（节选）　本市各级人民政府和有关部门应当实行数据工作与业务工作协同管理，推动数据要素跨地区、跨部门、跨层级的流通利用和融合应用，引导全社会参与经济、生活、治理等领域全面数字化转型。
各级职责
-/
def check_d4fabcc0b2f3_4 : Rule := ⟨.localLevels, "本市各级人民政府和有关部门", "实行数据工作与业务工作协同管理，推动数据要素跨地区、跨部门、跨层级的流通利用和融合应用，引导全社会参与经济、生活、治理等领域全面数字化转型", false⟩
theorem rule_d4fabcc0b2f3_4 (xs : List Entry) :
    review check_d4fabcc0b2f3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d4fabcc0b2f3_4 x :=
  witness _ _
example : tests check_d4fabcc0b2f3_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第七条（节选）　居民委员会、村民委员会应当加强文明行为宣传和引导，协助做好文明行为促进相关工作，开展文明社区、文明村创建活动，推动将文明行为规范纳入居民公约、村规民约。
村居委员会职责
-/
def check_92cac1c3cecb_7 : Rule := ⟨.committees, "居民委员会、村民委员会", "加强文明行为宣传和引导，协助做好文明行为促进相关工作，开展文明社区、文明村创建活动，推动将文明行为规范纳入居民公约、村规民约", false⟩
theorem rule_92cac1c3cecb_7 (xs : List Entry) :
    review check_92cac1c3cecb_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_92cac1c3cecb_7 x :=
  witness _ _
example : tests check_92cac1c3cecb_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第七条（节选）　社区居民委员会、村民委员会应当指定人员负责档案工作。
村居委员会职责
-/
def check_3bcc3d766935_7 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "指定人员负责档案工作", false⟩
theorem rule_3bcc3d766935_7 (xs : List Entry) :
    review check_3bcc3d766935_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3bcc3d766935_7 x :=
  witness _ _
example : tests check_3bcc3d766935_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第二十条（节选）　本市各级人民政府以及有关部门应当充分利用园林、公园、历史文化街区、文化馆（站）、博物馆、交通枢纽等公共场所，开展洞庭山碧螺春茶文化的展示、展览、培训、讲座、学术交流等多种形式的活动。
各级职责
-/
def check_00c0b51e63f3_20 : Rule := ⟨.localLevels, "本市各级人民政府以及有关部门", "充分利用园林、公园、历史文化街区、文化馆（站）、博物馆、交通枢纽等公共场所，开展洞庭山碧螺春茶文化的展示、展览、培训、讲座、学术交流等多种形式的活动", false⟩
theorem rule_00c0b51e63f3_20 (xs : List Entry) :
    review check_00c0b51e63f3_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_00c0b51e63f3_20 x :=
  witness _ _
example : tests check_00c0b51e63f3_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834e46a74ef
原文节选
第四条（节选）　各级人民政府应当开展城乡消防安全指标体系建设，每年对社会消防安全指标指数进行统计、分析，接受公众监督。
各级职责
-/
def check_cc9c866624d6_4 : Rule := ⟨.localLevels, "各级人民政府", "开展城乡消防安全指标体系建设，每年对社会消防安全指标指数进行统计、分析，接受公众监督", false⟩
theorem rule_cc9c866624d6_4 (xs : List Entry) :
    review check_cc9c866624d6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc9c866624d6_4 x :=
  witness _ _
example : tests check_cc9c866624d6_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第二十五条（节选）　本市各级人民政府及其林业、住房和城乡建设、水务等部门应当按照职责加强对本行政区域内城市湿地的管理和保护，采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能。
各级职责
-/
def check_e1a12cb1528a_25 : Rule := ⟨.localLevels, "本市各级人民政府及其林业、住房和城乡建设、水务等部门", "按照职责加强对本行政区域内城市湿地的管理和保护，采取城市水系治理和生态修复等措施，提升城市湿地生态质量，发挥城市湿地雨洪调蓄、净化水质、休闲游憩、科普教育等功能", false⟩
theorem rule_e1a12cb1528a_25 (xs : List Entry) :
    review check_e1a12cb1528a_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e1a12cb1528a_25 x :=
  witness _ _
example : tests check_e1a12cb1528a_25 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第十条（节选）　居民委员会、村民委员会应当通过宣传栏、电子屏和发放资料等方式，开展献血宣传教育。
村居委员会职责
-/
def check_c99da1dd989b_10 : Rule := ⟨.committees, "居民委员会、村民委员会", "通过宣传栏、电子屏和发放资料等方式，开展献血宣传教育", false⟩
theorem rule_c99da1dd989b_10 (xs : List Entry) :
    review check_c99da1dd989b_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c99da1dd989b_10 x :=
  witness _ _
example : tests check_c99da1dd989b_10 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市禁止猎捕陆生野生动物条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175884f2c1551e5
原文节选
第五条（节选）　县级以上人民政府或者林业行政主管部门应当对保护陆生野生动物资源和制止或者检举侵占、破坏陆生野生动物资源行为有功的单位和个人给予奖励。
县级以上职责
-/
def check_106e6fd3205b_5 : Rule := ⟨.countyUp, "县级以上人民政府或者林业行政主管部门", "对保护陆生野生动物资源和制止或者检举侵占、破坏陆生野生动物资源行为有功的单位和个人给予奖励", false⟩
theorem rule_106e6fd3205b_5 (xs : List Entry) :
    review check_106e6fd3205b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_106e6fd3205b_5 x :=
  witness _ _
example : tests check_106e6fd3205b_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第四条（节选）　任何单位和个人不得歧视、侮辱、虐待精神障碍患者。
普遍禁止
-/
def check_d5bf01dbb330_4 : Rule := ⟨.publicActors, "任何单位和个人", "歧视、侮辱、虐待精神障碍患者", true⟩
theorem rule_d5bf01dbb330_4 (xs : List Entry) :
    review check_d5bf01dbb330_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d5bf01dbb330_4 x :=
  witness _ _
example : tests check_d5bf01dbb330_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第七条（节选）　本市各级人民政府应当根据经济社会发展水平和精神卫生工作需要，建立精神卫生工作保障机制，将精神卫生工作经费列入本级财政预算。
各级职责
-/
def check_d5bf01dbb330_7 : Rule := ⟨.localLevels, "本市各级人民政府", "根据经济社会发展水平和精神卫生工作需要，建立精神卫生工作保障机制，将精神卫生工作经费列入本级财政预算", false⟩
theorem rule_d5bf01dbb330_7 (xs : List Entry) :
    review check_d5bf01dbb330_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d5bf01dbb330_7 x :=
  witness _ _
example : tests check_d5bf01dbb330_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第十条（节选）　本市各级人民政府及其有关部门应当按照有关规定保障家庭经济困难人员、残疾人、困境儿童、优抚对象家庭人员等群体的终身学习权益，为其提供帮助和便利。
各级职责
-/
def check_20e22f94e454_10 : Rule := ⟨.localLevels, "本市各级人民政府及其有关部门", "按照有关规定保障家庭经济困难人员、残疾人、困境儿童、优抚对象家庭人员等群体的终身学习权益，为其提供帮助和便利", false⟩
theorem rule_20e22f94e454_10 (xs : List Entry) :
    review check_20e22f94e454_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20e22f94e454_10 x :=
  witness _ _
example : tests check_20e22f94e454_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865814381968a8
原文节选
第二十五条（节选）　居民委员会、村民委员会应当加强终身学习宣传和引导，协助做好终身学习促进相关工作，推动将终身学习纳入居民公约、村规民约。
村居委员会职责
-/
def check_20e22f94e454_25 : Rule := ⟨.committees, "居民委员会、村民委员会", "加强终身学习宣传和引导，协助做好终身学习促进相关工作，推动将终身学习纳入居民公约、村规民约", false⟩
theorem rule_20e22f94e454_25 (xs : List Entry) :
    review check_20e22f94e454_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20e22f94e454_25 x :=
  witness _ _
example : tests check_20e22f94e454_25 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第二十二条（节选）　本市各级人民政府应当支持公共供水管网改造，逐步开展管网独立分区计量管理。
各级职责
-/
def check_768ada05973f_22 : Rule := ⟨.localLevels, "本市各级人民政府", "支持公共供水管网改造，逐步开展管网独立分区计量管理", false⟩
theorem rule_768ada05973f_22 (xs : List Entry) :
    review check_768ada05973f_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_768ada05973f_22 x :=
  witness _ _
example : tests check_768ada05973f_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《苏州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a083ffb4012c00
原文节选
第二十四条（节选）　本市各级人民政府应当鼓励、扶持居民使用节水型生活用水器具，采取优惠政策，加大资金投入，推进居民生活用水户节约用水器具改造。
各级职责
-/
def check_768ada05973f_24 : Rule := ⟨.localLevels, "本市各级人民政府", "鼓励、扶持居民使用节水型生活用水器具，采取优惠政策，加大资金投入，推进居民生活用水户节约用水器具改造", false⟩
theorem rule_768ada05973f_24 (xs : List Entry) :
    review check_768ada05973f_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_768ada05973f_24 x :=
  witness _ _
example : tests check_768ada05973f_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
