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

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第十八条（节选）　各级人民政府应当扶持、鼓励单位和个人发展苗木生产，办好苗圃，保证义务植树所需苗木。
各级职责
-/
def check_89eb8488d368_18 : Rule := ⟨.localLevels, "各级人民政府", "扶持、鼓励单位和个人发展苗木生产，办好苗圃，保证义务植树所需苗木", false⟩
theorem rule_89eb8488d368_18 (xs : List Entry) :
    review check_89eb8488d368_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_89eb8488d368_18 x :=
  witness _ _
example : tests check_89eb8488d368_18 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第五条（节选）　各级人民政府应当将乡村振兴促进工作纳入国民经济和社会发展规划，建立健全乡村振兴考核评价制度、工作年度报告制度和监督检查制度。
各级职责
-/
def check_a8975c7c9aa4_5 : Rule := ⟨.localLevels, "各级人民政府", "将乡村振兴促进工作纳入国民经济和社会发展规划，建立健全乡村振兴考核评价制度、工作年度报告制度和监督检查制度", false⟩
theorem rule_a8975c7c9aa4_5 (xs : List Entry) :
    review check_a8975c7c9aa4_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8975c7c9aa4_5 x :=
  witness _ _
example : tests check_a8975c7c9aa4_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第七条（节选）　各级人民政府及其有关部门应当采取多种形式，广泛宣传乡村振兴促进相关法律法规和政策，鼓励、支持人民团体、社会组织、企业事业单位等社会各方面参与乡村振兴促进相关活动。
各级职责
-/
def check_a8975c7c9aa4_7 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "采取多种形式，广泛宣传乡村振兴促进相关法律法规和政策，鼓励、支持人民团体、社会组织、企业事业单位等社会各方面参与乡村振兴促进相关活动", false⟩
theorem rule_a8975c7c9aa4_7 (xs : List Entry) :
    review check_a8975c7c9aa4_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8975c7c9aa4_7 x :=
  witness _ _
example : tests check_a8975c7c9aa4_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第十八条（节选）　各级人民政府应当推进农产品产地初加工、精深加工和副产品综合利用，培育农产品加工产业集群和龙头企业，提高农产品加工业发展水平。
各级职责
-/
def check_a8975c7c9aa4_18 : Rule := ⟨.localLevels, "各级人民政府", "推进农产品产地初加工、精深加工和副产品综合利用，培育农产品加工产业集群和龙头企业，提高农产品加工业发展水平", false⟩
theorem rule_a8975c7c9aa4_18 (xs : List Entry) :
    review check_a8975c7c9aa4_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8975c7c9aa4_18 x :=
  witness _ _
example : tests check_a8975c7c9aa4_18 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第二十九条（节选）　各级人民政府应当坚持以社会主义核心价值观为引领，继承和弘扬中华优秀传统文化、革命文化、社会主义先进文化，加强乡村思想道德建设和公共文化服务，培育文明乡风、良好家风、淳朴民风，提高乡村社会文明程度。
各级职责
-/
def check_a8975c7c9aa4_29 : Rule := ⟨.localLevels, "各级人民政府", "坚持以社会主义核心价值观为引领，继承和弘扬中华优秀传统文化、革命文化、社会主义先进文化，加强乡村思想道德建设和公共文化服务，培育文明乡风、良好家风、淳朴民风，提高乡村社会文明程度", false⟩
theorem rule_a8975c7c9aa4_29 (xs : List Entry) :
    review check_a8975c7c9aa4_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8975c7c9aa4_29 x :=
  witness _ _
example : tests check_a8975c7c9aa4_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第三十条（节选）　各级人民政府应当加强乡村精神文明建设，拓展新时代文明实践中心建设，丰富乡村居民精神文化生活，倡导科学健康的生产生活方式。
各级职责
-/
def check_a8975c7c9aa4_30 : Rule := ⟨.localLevels, "各级人民政府", "加强乡村精神文明建设，拓展新时代文明实践中心建设，丰富乡村居民精神文化生活，倡导科学健康的生产生活方式", false⟩
theorem rule_a8975c7c9aa4_30 (xs : List Entry) :
    review check_a8975c7c9aa4_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8975c7c9aa4_30 x :=
  witness _ _
example : tests check_a8975c7c9aa4_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第三十一条（节选）　各级人民政府应当挖掘和保护利用乡村优秀传统文化，加强非物质文化遗产保护，支持农村非物质文化遗产传承人和民间艺人开展传承、传播活动。
各级职责
-/
def check_a8975c7c9aa4_31 : Rule := ⟨.localLevels, "各级人民政府", "挖掘和保护利用乡村优秀传统文化，加强非物质文化遗产保护，支持农村非物质文化遗产传承人和民间艺人开展传承、传播活动", false⟩
theorem rule_a8975c7c9aa4_31 (xs : List Entry) :
    review check_a8975c7c9aa4_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8975c7c9aa4_31 x :=
  witness _ _
example : tests check_a8975c7c9aa4_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第三十二条（节选）　各级人民政府应当健全乡村公共文化服务体系，加强乡村综合性文化服务中心和公共文化体育设施建设，提高乡村公共文化产品和服务供给质量，繁荣农村文化市场。
各级职责
-/
def check_a8975c7c9aa4_32 : Rule := ⟨.localLevels, "各级人民政府", "健全乡村公共文化服务体系，加强乡村综合性文化服务中心和公共文化体育设施建设，提高乡村公共文化产品和服务供给质量，繁荣农村文化市场", false⟩
theorem rule_a8975c7c9aa4_32 (xs : List Entry) :
    review check_a8975c7c9aa4_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8975c7c9aa4_32 x :=
  witness _ _
example : tests check_a8975c7c9aa4_32 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第四十六条（节选）　各级人民政府应当引导和支持农村集体经济组织发挥依法管理集体资产、合理开发集体资源、服务集体成员等方面的作用，保障农村集体经济组织的独立运营。
各级职责
-/
def check_a8975c7c9aa4_46 : Rule := ⟨.localLevels, "各级人民政府", "引导和支持农村集体经济组织发挥依法管理集体资产、合理开发集体资源、服务集体成员等方面的作用，保障农村集体经济组织的独立运营", false⟩
theorem rule_a8975c7c9aa4_46 (xs : List Entry) :
    review check_a8975c7c9aa4_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8975c7c9aa4_46 x :=
  witness _ _
example : tests check_a8975c7c9aa4_46 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第四十八条（节选）　各级人民政府应当推进法治乡村建设，深入开展法治宣传教育，全面推进农村精准普法，提高农民法治素养。
各级职责
-/
def check_a8975c7c9aa4_48 : Rule := ⟨.localLevels, "各级人民政府", "推进法治乡村建设，深入开展法治宣传教育，全面推进农村精准普法，提高农民法治素养", false⟩
theorem rule_a8975c7c9aa4_48 (xs : List Entry) :
    review check_a8975c7c9aa4_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8975c7c9aa4_48 x :=
  witness _ _
example : tests check_a8975c7c9aa4_48 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第四十九条（节选）　各级人民政府应当加强农村基层社会治安综合治理，完善区、乡镇、村三级综合治理中心功能和运行机制，健全农村公共安全体系，强化农村公共卫生、安全生产、防灾减灾救灾、应急救援、应急广播、食品、药品、交通、消防等安全管理责任，推进平安乡村建设。
各级职责
-/
def check_a8975c7c9aa4_49 : Rule := ⟨.localLevels, "各级人民政府", "加强农村基层社会治安综合治理，完善区、乡镇、村三级综合治理中心功能和运行机制，健全农村公共安全体系，强化农村公共卫生、安全生产、防灾减灾救灾、应急救援、应急广播、食品、药品、交通、消防等安全管理责任，推进平安乡村建设", false⟩
theorem rule_a8975c7c9aa4_49 (xs : List Entry) :
    review check_a8975c7c9aa4_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8975c7c9aa4_49 x :=
  witness _ _
example : tests check_a8975c7c9aa4_49 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第五十五条（节选）　各级人民政府应当加强对农村留守儿童和妇女、老年人以及残疾人、困境儿童的关爱服务，推动日间照料中心等养老服务设施建设，支持发展农村普惠型养老服务和互助性养老。
各级职责
-/
def check_a8975c7c9aa4_55 : Rule := ⟨.localLevels, "各级人民政府", "加强对农村留守儿童和妇女、老年人以及残疾人、困境儿童的关爱服务，推动日间照料中心等养老服务设施建设，支持发展农村普惠型养老服务和互助性养老", false⟩
theorem rule_a8975c7c9aa4_55 (xs : List Entry) :
    review check_a8975c7c9aa4_55 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8975c7c9aa4_55 x :=
  witness _ _
example : tests check_a8975c7c9aa4_55 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第五十六条（节选）　各级人民政府应当完善涉农资金统筹整合长效机制，强化财政资金监督管理，全面实施预算绩效管理，提高财政资金使用效益。
各级职责
-/
def check_a8975c7c9aa4_56 : Rule := ⟨.localLevels, "各级人民政府", "完善涉农资金统筹整合长效机制，强化财政资金监督管理，全面实施预算绩效管理，提高财政资金使用效益", false⟩
theorem rule_a8975c7c9aa4_56 (xs : List Entry) :
    review check_a8975c7c9aa4_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8975c7c9aa4_56 x :=
  witness _ _
example : tests check_a8975c7c9aa4_56 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第六十七条（节选）　各级人民政府应当每年向上一级人民政府报告乡村振兴促进工作情况。
各级职责
-/
def check_a8975c7c9aa4_67 : Rule := ⟨.localLevels, "各级人民政府", "每年向上一级人民政府报告乡村振兴促进工作情况", false⟩
theorem rule_a8975c7c9aa4_67 (xs : List Entry) :
    review check_a8975c7c9aa4_67 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8975c7c9aa4_67 x :=
  witness _ _
example : tests check_a8975c7c9aa4_67 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第四条（节选）　本市各级人民政府及卫生、民政、交通、公安、财政等有关部门应当依法采取措施，积极支持人体器官捐献工作。
各级职责
-/
def check_d49b3a6daff5_4 : Rule := ⟨.localLevels, "本市各级人民政府及卫生、民政、交通、公安、财政等有关部门", "依法采取措施，积极支持人体器官捐献工作", false⟩
theorem rule_d49b3a6daff5_4 (xs : List Entry) :
    review check_d49b3a6daff5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d49b3a6daff5_4 x :=
  witness _ _
example : tests check_d49b3a6daff5_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第六条（节选）　各级人民政府应当坚持人口与发展综合决策，组织协调政府部门和社会各方面共同做好人口与计划生育工作。
各级职责
-/
def check_a0fc0b3c2f55_6 : Rule := ⟨.localLevels, "各级人民政府", "坚持人口与发展综合决策，组织协调政府部门和社会各方面共同做好人口与计划生育工作", false⟩
theorem rule_a0fc0b3c2f55_6 (xs : List Entry) :
    review check_a0fc0b3c2f55_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0fc0b3c2f55_6 x :=
  witness _ _
example : tests check_a0fc0b3c2f55_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第七条（节选）　各级人民政府应当把人口与计划生育经费纳入年度财政预算，保障人口与计划生育工作必要的经费，并根据国民经济和社会发展状况逐步提高人口与计划生育经费投入的总体水平。
各级职责
-/
def check_a0fc0b3c2f55_7 : Rule := ⟨.localLevels, "各级人民政府", "把人口与计划生育经费纳入年度财政预算，保障人口与计划生育工作必要的经费，并根据国民经济和社会发展状况逐步提高人口与计划生育经费投入的总体水平", false⟩
theorem rule_a0fc0b3c2f55_7 (xs : List Entry) :
    review check_a0fc0b3c2f55_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0fc0b3c2f55_7 x :=
  witness _ _
example : tests check_a0fc0b3c2f55_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第十一条（节选）　居民委员会、村民委员会应当依法做好计划生育工作，维护居民、村民计划生育合法权益，引导居民、村民参与计划生育工作。
村居委员会职责
-/
def check_a0fc0b3c2f55_11 : Rule := ⟨.committees, "居民委员会、村民委员会", "依法做好计划生育工作，维护居民、村民计划生育合法权益，引导居民、村民参与计划生育工作", false⟩
theorem rule_a0fc0b3c2f55_11 (xs : List Entry) :
    review check_a0fc0b3c2f55_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0fc0b3c2f55_11 x :=
  witness _ _
example : tests check_a0fc0b3c2f55_11 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第三十条（节选）　各级人民政府应当建立计划生育和生殖保健服务制度，保障居民获得婚前保健及孕产期保健等服务，防止或者减少出生缺陷，提高出生婴儿健康水平。
各级职责
-/
def check_a0fc0b3c2f55_30 : Rule := ⟨.localLevels, "各级人民政府", "建立计划生育和生殖保健服务制度，保障居民获得婚前保健及孕产期保健等服务，防止或者减少出生缺陷，提高出生婴儿健康水平", false⟩
theorem rule_a0fc0b3c2f55_30 (xs : List Entry) :
    review check_a0fc0b3c2f55_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0fc0b3c2f55_30 x :=
  witness _ _
example : tests check_a0fc0b3c2f55_30 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第四条（节选）　乡镇人民政府和街道办事处应当配合做好辖区内人工影响天气工作。
乡镇和街道职责
-/
def check_f6cb13ad1e55_4 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "配合做好辖区内人工影响天气工作", false⟩
theorem rule_f6cb13ad1e55_4 (xs : List Entry) :
    review check_f6cb13ad1e55_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f6cb13ad1e55_4 x :=
  witness _ _
example : tests check_f6cb13ad1e55_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第四条（节选）　各级人民政府应当加强对优化营商环境工作的组织领导，制定实施优化营商环境政策措施，建立优化营商环境工作协调机制，协调解决优化营商环境中的重大问题。
各级职责
-/
def check_f1fa9058ea0b_4 : Rule := ⟨.localLevels, "各级人民政府", "加强对优化营商环境工作的组织领导，制定实施优化营商环境政策措施，建立优化营商环境工作协调机制，协调解决优化营商环境中的重大问题", false⟩
theorem rule_f1fa9058ea0b_4 (xs : List Entry) :
    review check_f1fa9058ea0b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1fa9058ea0b_4 x :=
  witness _ _
example : tests check_f1fa9058ea0b_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第十三条（节选）　各级人民政府、有关部门应当执行政务服务事项标准，实行全市同一政务服务事项按照同一标准办理。
各级职责
-/
def check_f1fa9058ea0b_13 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "执行政务服务事项标准，实行全市同一政务服务事项按照同一标准办理", false⟩
theorem rule_f1fa9058ea0b_13 (xs : List Entry) :
    review check_f1fa9058ea0b_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1fa9058ea0b_13 x :=
  witness _ _
example : tests check_f1fa9058ea0b_13 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第四条（节选）　任何单位和个人不得干扰、妨碍电网调度。
普遍禁止
-/
def check_1932c9dd51bc_4 : Rule := ⟨.publicActors, "任何单位和个人", "干扰、妨碍电网调度", true⟩
theorem rule_1932c9dd51bc_4 (xs : List Entry) :
    review check_1932c9dd51bc_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1932c9dd51bc_4 x :=
  witness _ _
example : tests check_1932c9dd51bc_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第五条（节选）　任何单位和个人不得干预中小企业正当的生产经营活动。
普遍禁止
-/
def check_fd08311c2ccb_5 : Rule := ⟨.publicActors, "任何单位和个人", "干预中小企业正当的生产经营活动", true⟩
theorem rule_fd08311c2ccb_5 (xs : List Entry) :
    review check_fd08311c2ccb_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd08311c2ccb_5 x :=
  witness _ _
example : tests check_fd08311c2ccb_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第四十九条（节选）　任何单位和个人不得利用职权或者职权影响占有或者使用中小企业财产，强制或者变相强制中小企业购买指定产品、接受指定服务或者提供赞助。
普遍禁止
-/
def check_fd08311c2ccb_49 : Rule := ⟨.publicActors, "任何单位和个人", "利用职权或者职权影响占有或者使用中小企业财产，强制或者变相强制中小企业购买指定产品、接受指定服务或者提供赞助", true⟩
theorem rule_fd08311c2ccb_49 (xs : List Entry) :
    review check_fd08311c2ccb_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd08311c2ccb_49 x :=
  witness _ _
example : tests check_fd08311c2ccb_49 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第三十二条（节选）　各级人民政府及其有关部门应当依法履行职责，保护商业经营者的合法权益。
各级职责
-/
def check_40171d116b14_32 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "依法履行职责，保护商业经营者的合法权益", false⟩
theorem rule_40171d116b14_32 (xs : List Entry) :
    review check_40171d116b14_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40171d116b14_32 x :=
  witness _ _
example : tests check_40171d116b14_32 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内精神文明建设工作。
乡镇和街道职责
-/
def check_11b3d906f18f_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内精神文明建设工作", false⟩
theorem rule_11b3d906f18f_7 (xs : List Entry) :
    review check_11b3d906f18f_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11b3d906f18f_7 x :=
  witness _ _
example : tests check_11b3d906f18f_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第三十七条（节选）　居民委员会、村民委员会应当宣传倡导科学文明的生活方式，开展文明社区、文明村创建活动，发现和宣传道德先进典型，组织居民参与社会公益活动，引导居民养成文明习惯。
村居委员会职责
-/
def check_11b3d906f18f_37 : Rule := ⟨.committees, "居民委员会、村民委员会", "宣传倡导科学文明的生活方式，开展文明社区、文明村创建活动，发现和宣传道德先进典型，组织居民参与社会公益活动，引导居民养成文明习惯", false⟩
theorem rule_11b3d906f18f_37 (xs : List Entry) :
    review check_11b3d906f18f_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_11b3d906f18f_37 x :=
  witness _ _
example : tests check_11b3d906f18f_37 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当定期举办乡镇（街道）社区运动会。
乡镇和街道职责
-/
def check_ccea61a72eec_12 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "定期举办乡镇（街道）社区运动会", false⟩
theorem rule_ccea61a72eec_12 (xs : List Entry) :
    review check_ccea61a72eec_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ccea61a72eec_12 x :=
  witness _ _
example : tests check_ccea61a72eec_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第十四条（节选）　居民委员会、村民委员会应当组织开展覆盖广泛、灵活多样、便于参与的社区全民健身活动，开展以家庭为单位参加的经常性、趣味性健身活动。
村居委员会职责
-/
def check_ccea61a72eec_14 : Rule := ⟨.committees, "居民委员会、村民委员会", "组织开展覆盖广泛、灵活多样、便于参与的社区全民健身活动，开展以家庭为单位参加的经常性、趣味性健身活动", false⟩
theorem rule_ccea61a72eec_14 (xs : List Entry) :
    review check_ccea61a72eec_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ccea61a72eec_14 x :=
  witness _ _
example : tests check_ccea61a72eec_14 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第九条（节选）　各级人民政府应当采取措施，鼓励和支持自然人、法人和非法人组织参与公共文化服务。
各级职责
-/
def check_41fc1e2ce7db_9 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，鼓励和支持自然人、法人和非法人组织参与公共文化服务", false⟩
theorem rule_41fc1e2ce7db_9 (xs : List Entry) :
    review check_41fc1e2ce7db_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41fc1e2ce7db_9 x :=
  witness _ _
example : tests check_41fc1e2ce7db_9 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第十三条（节选）　村民委员会、居民委员会应当设置村（社区）基层综合性文化服务中心。
村居委员会职责
-/
def check_41fc1e2ce7db_13 : Rule := ⟨.committees, "村民委员会、居民委员会", "设置村（社区）基层综合性文化服务中心", false⟩
theorem rule_41fc1e2ce7db_13 (xs : List Entry) :
    review check_41fc1e2ce7db_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41fc1e2ce7db_13 x :=
  witness _ _
example : tests check_41fc1e2ce7db_13 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第十七条（节选）　各级人民政府应当加强对公共设施资源的整合，采取新建、改建、扩建、合建、租赁、综合利用已有公共设施等多种方式，合理利用公共设施资源提供公共文化服务。
各级职责
-/
def check_41fc1e2ce7db_17 : Rule := ⟨.localLevels, "各级人民政府", "加强对公共设施资源的整合，采取新建、改建、扩建、合建、租赁、综合利用已有公共设施等多种方式，合理利用公共设施资源提供公共文化服务", false⟩
theorem rule_41fc1e2ce7db_17 (xs : List Entry) :
    review check_41fc1e2ce7db_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41fc1e2ce7db_17 x :=
  witness _ _
example : tests check_41fc1e2ce7db_17 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第二十三条（节选）　各级人民政府应当加强对公共文化设施管理单位的考核评价，完善公共文化设施使用效能和服务质量考核评价制度，将公众对公共文化服务满意度作为考核评价指标之一。
各级职责
-/
def check_41fc1e2ce7db_23 : Rule := ⟨.localLevels, "各级人民政府", "加强对公共文化设施管理单位的考核评价，完善公共文化设施使用效能和服务质量考核评价制度，将公众对公共文化服务满意度作为考核评价指标之一", false⟩
theorem rule_41fc1e2ce7db_23 (xs : List Entry) :
    review check_41fc1e2ce7db_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41fc1e2ce7db_23 x :=
  witness _ _
example : tests check_41fc1e2ce7db_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第三十三条（节选）　各级人民政府应当加大对村、社区公共文化服务的供给，为村、社区开展公共文化活动提供支持，面向村、社区等基层开展流动文化服务。
各级职责
-/
def check_41fc1e2ce7db_33 : Rule := ⟨.localLevels, "各级人民政府", "加大对村、社区公共文化服务的供给，为村、社区开展公共文化活动提供支持，面向村、社区等基层开展流动文化服务", false⟩
theorem rule_41fc1e2ce7db_33 (xs : List Entry) :
    review check_41fc1e2ce7db_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41fc1e2ce7db_33 x :=
  witness _ _
example : tests check_41fc1e2ce7db_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第三十四条（节选）　各级人民政府及有关部门应当为未成年人、老年人、残疾人等群体提供有针对性、便利可及的公共文化服务。
各级职责
-/
def check_41fc1e2ce7db_34 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "为未成年人、老年人、残疾人等群体提供有针对性、便利可及的公共文化服务", false⟩
theorem rule_41fc1e2ce7db_34 (xs : List Entry) :
    review check_41fc1e2ce7db_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41fc1e2ce7db_34 x :=
  witness _ _
example : tests check_41fc1e2ce7db_34 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第三十六条（节选）　任何组织和个人不得利用公共文化设施、文化产品、文化活动以及其他相关服务，从事危害国家安全、损害社会公共利益、违背公序良俗和其他违反法律法规的活动。
普遍禁止
-/
def check_41fc1e2ce7db_36 : Rule := ⟨.publicActors, "任何组织和个人", "利用公共文化设施、文化产品、文化活动以及其他相关服务，从事危害国家安全、损害社会公共利益、违背公序良俗和其他违反法律法规的活动", true⟩
theorem rule_41fc1e2ce7db_36 (xs : List Entry) :
    review check_41fc1e2ce7db_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41fc1e2ce7db_36 x :=
  witness _ _
example : tests check_41fc1e2ce7db_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第三十九条（节选）　村民委员会、居民委员会应当安排专职或者兼职人员，承担村（社区）基层综合性文化服务中心的日常管理，区、乡镇人民政府按照本市有关规定给予必要的经费支持。
村居委员会职责
-/
def check_41fc1e2ce7db_39 : Rule := ⟨.committees, "村民委员会、居民委员会", "安排专职或者兼职人员，承担村（社区）基层综合性文化服务中心的日常管理，区、乡镇人民政府按照本市有关规定给予必要的经费支持", false⟩
theorem rule_41fc1e2ce7db_39 (xs : List Entry) :
    review check_41fc1e2ce7db_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_41fc1e2ce7db_39 x :=
  witness _ _
example : tests check_41fc1e2ce7db_39 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第五条（节选）　居民委员会、村民委员会应当配合有关部门做好养犬管理工作。
村居委员会职责
-/
def check_47538edad17c_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "配合有关部门做好养犬管理工作", false⟩
theorem rule_47538edad17c_5 (xs : List Entry) :
    review check_47538edad17c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_47538edad17c_5 x :=
  witness _ _
example : tests check_47538edad17c_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第七条（节选）　村民委员会、居民委员会应当发挥基层群众性自治组织功能，协助做好养老服务相关工作。
村居委员会职责
-/
def check_c1f051990a50_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众性自治组织功能，协助做好养老服务相关工作", false⟩
theorem rule_c1f051990a50_7 (xs : List Entry) :
    review check_c1f051990a50_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c1f051990a50_7 x :=
  witness _ _
example : tests check_c1f051990a50_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第十九条（节选）　乡镇人民政府、街道办事处应当根据服务满意度等情况，定期对本辖区居家社区养老服务机构服务质量进行评价，评价结果在社区公开。
乡镇和街道职责
-/
def check_c1f051990a50_19 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据服务满意度等情况，定期对本辖区居家社区养老服务机构服务质量进行评价，评价结果在社区公开", false⟩
theorem rule_c1f051990a50_19 (xs : List Entry) :
    review check_c1f051990a50_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c1f051990a50_19 x :=
  witness _ _
example : tests check_c1f051990a50_19 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第十六条（节选）　各级人民政府及其有关部门应当鼓励科技示范户、农业种养大户、农业示范企业、农民专业合作组织接收参加农民教育培训的人员进行实习操作。
各级职责
-/
def check_4cf63227d35b_16 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "鼓励科技示范户、农业种养大户、农业示范企业、农民专业合作组织接收参加农民教育培训的人员进行实习操作", false⟩
theorem rule_4cf63227d35b_16 (xs : List Entry) :
    review check_4cf63227d35b_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cf63227d35b_16 x :=
  witness _ _
example : tests check_4cf63227d35b_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4ecb842580
原文节选
第四十六条（节选）　任何单位和个人不得收购、贩卖、屠宰、加工、随意弃置病死动物和病害动物产品。
普遍禁止
-/
def check_1be1187dbca8_46 : Rule := ⟨.publicActors, "任何单位和个人", "收购、贩卖、屠宰、加工、随意弃置病死动物和病害动物产品", true⟩
theorem rule_1be1187dbca8_46 (xs : List Entry) :
    review check_1be1187dbca8_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1be1187dbca8_46 x :=
  witness _ _
example : tests check_1be1187dbca8_46 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第二十二条（节选）　任何组织和个人不得非法干预和侵犯华侨投资设立的企业依法享有的经营管理自主权。
普遍禁止
-/
def check_afcb3a1cbe7d_22 : Rule := ⟨.publicActors, "任何组织和个人", "非法干预和侵犯华侨投资设立的企业依法享有的经营管理自主权", true⟩
theorem rule_afcb3a1cbe7d_22 (xs : List Entry) :
    review check_afcb3a1cbe7d_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_afcb3a1cbe7d_22 x :=
  witness _ _
example : tests check_afcb3a1cbe7d_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第十六条（节选）　任何单位和个人不得擅自设置、移动或者涂抹、改动、损毁历史风貌建筑和历史风貌建筑区的保护标志。
普遍禁止
-/
def check_69180cb24895_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动或者涂抹、改动、损毁历史风貌建筑和历史风貌建筑区的保护标志", true⟩
theorem rule_69180cb24895_16 (xs : List Entry) :
    review check_69180cb24895_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_69180cb24895_16 x :=
  witness _ _
example : tests check_69180cb24895_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市反食品浪费若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a3dc5eb2617
原文节选
第九条（节选）　居民委员会、村民委员会应当将厉行节约、反对浪费纳入社区居民公约、村规民约，协助做好反食品浪费工作。
村居委员会职责
-/
def check_6a6e1f1f0643_9 : Rule := ⟨.committees, "居民委员会、村民委员会", "将厉行节约、反对浪费纳入社区居民公约、村规民约，协助做好反食品浪费工作", false⟩
theorem rule_6a6e1f1f0643_9 (xs : List Entry) :
    review check_6a6e1f1f0643_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a6e1f1f0643_9 x :=
  witness _ _
example : tests check_6a6e1f1f0643_9 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第二十六条（节选）　本市各级人民政府应当重点保护未污染的耕地、林地、草地和饮用水水源地。
各级职责
-/
def check_3edf90c2581f_26 : Rule := ⟨.localLevels, "本市各级人民政府", "重点保护未污染的耕地、林地、草地和饮用水水源地", false⟩
theorem rule_3edf90c2581f_26 (xs : List Entry) :
    review check_3edf90c2581f_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3edf90c2581f_26 x :=
  witness _ _
example : tests check_3edf90c2581f_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第四条（节选）　任何单位和个人不得侵占和挪用。
普遍禁止
-/
def check_8f06f2d45a09_4 : Rule := ⟨.publicActors, "任何单位和个人", "侵占和挪用", true⟩
theorem rule_8f06f2d45a09_4 (xs : List Entry) :
    review check_8f06f2d45a09_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8f06f2d45a09_4 x :=
  witness _ _
example : tests check_8f06f2d45a09_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第四十四条（节选）　各级人民政府、有关部门应当健全再生水利用设施建设和再生水利用的激励措施，加强再生水利用知识宣传普及，提高全社会科学使用再生水和节约用水意识，形成珍惜、保护水资源的良好社会氛围。
各级职责
-/
def check_4973dc53ebc4_44 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "健全再生水利用设施建设和再生水利用的激励措施，加强再生水利用知识宣传普及，提高全社会科学使用再生水和节约用水意识，形成珍惜、保护水资源的良好社会氛围", false⟩
theorem rule_4973dc53ebc4_44 (xs : List Entry) :
    review check_4973dc53ebc4_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4973dc53ebc4_44 x :=
  witness _ _
example : tests check_4973dc53ebc4_44 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第十条（节选）　本市各级人民政府应当采取措施，确保土地利用总体规划确定的各自行政区域内基本农田的数量不减少。
各级职责
-/
def check_b05ff8383ac8_10 : Rule := ⟨.localLevels, "本市各级人民政府", "采取措施，确保土地利用总体规划确定的各自行政区域内基本农田的数量不减少", false⟩
theorem rule_b05ff8383ac8_10 (xs : List Entry) :
    review check_b05ff8383ac8_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b05ff8383ac8_10 x :=
  witness _ _
example : tests check_b05ff8383ac8_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第十三条（节选）　任何单位和个人不得破坏或者擅自改变基本农田保护区标志。
普遍禁止
-/
def check_b05ff8383ac8_13 : Rule := ⟨.publicActors, "任何单位和个人", "破坏或者擅自改变基本农田保护区标志", true⟩
theorem rule_b05ff8383ac8_13 (xs : List Entry) :
    review check_b05ff8383ac8_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b05ff8383ac8_13 x :=
  witness _ _
example : tests check_b05ff8383ac8_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当履行大气污染防治的监督管理职责，保护和改善大气环境。
乡镇和街道职责
-/
def check_9a0d228dba15_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "履行大气污染防治的监督管理职责，保护和改善大气环境", false⟩
theorem rule_9a0d228dba15_3 (xs : List Entry) :
    review check_9a0d228dba15_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9a0d228dba15_3 x :=
  witness _ _
example : tests check_9a0d228dba15_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第三条（节选）　各级人民政府应当重视和加强妇女权益的保障工作，贯彻落实有关妇女权益的法律、法规。
各级职责
-/
def check_a245b9d067f2_3 : Rule := ⟨.localLevels, "各级人民政府", "重视和加强妇女权益的保障工作，贯彻落实有关妇女权益的法律、法规", false⟩
theorem rule_a245b9d067f2_3 (xs : List Entry) :
    review check_a245b9d067f2_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a245b9d067f2_3 x :=
  witness _ _
example : tests check_a245b9d067f2_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责开展妇女权益保障工作，指导村民委员会、居民委员会做好妇女权益保障工作。
乡镇和街道职责
-/
def check_a245b9d067f2_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责开展妇女权益保障工作，指导村民委员会、居民委员会做好妇女权益保障工作", false⟩
theorem rule_a245b9d067f2_4 (xs : List Entry) :
    review check_a245b9d067f2_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a245b9d067f2_4 x :=
  witness _ _
example : tests check_a245b9d067f2_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第二十二条（节选）　任何组织和个人不得歧视被拐卖、绑架的妇女。
普遍禁止
-/
def check_a245b9d067f2_22 : Rule := ⟨.publicActors, "任何组织和个人", "歧视被拐卖、绑架的妇女", true⟩
theorem rule_a245b9d067f2_22 (xs : List Entry) :
    review check_a245b9d067f2_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a245b9d067f2_22 x :=
  witness _ _
example : tests check_a245b9d067f2_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第三十一条（节选）　居民委员会、村民委员会应当协助政府做好相关工作。
村居委员会职责
-/
def check_a245b9d067f2_31 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助政府做好相关工作", false⟩
theorem rule_a245b9d067f2_31 (xs : List Entry) :
    review check_a245b9d067f2_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a245b9d067f2_31 x :=
  witness _ _
example : tests check_a245b9d067f2_31 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第三十三条（节选）　各级人民政府和有关部门应当根据城乡妇女的需求和社会用工岗位需要等，开展适合妇女的职业教育、创业就业培训和实用技能培训。
各级职责
-/
def check_a245b9d067f2_33 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "根据城乡妇女的需求和社会用工岗位需要等，开展适合妇女的职业教育、创业就业培训和实用技能培训", false⟩
theorem rule_a245b9d067f2_33 (xs : List Entry) :
    review check_a245b9d067f2_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a245b9d067f2_33 x :=
  witness _ _
example : tests check_a245b9d067f2_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第四十三条（节选）　各级人民政府和有关部门应当按照有关规定，为符合条件的困难妇女提供必要的生育救助。
各级职责
-/
def check_a245b9d067f2_43 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "按照有关规定，为符合条件的困难妇女提供必要的生育救助", false⟩
theorem rule_a245b9d067f2_43 (xs : List Entry) :
    review check_a245b9d067f2_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a245b9d067f2_43 x :=
  witness _ _
example : tests check_a245b9d067f2_43 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第八条（节选）　任何单位和个人不得擅自将规划的幼儿园建设用地，改作他用。
普遍禁止
-/
def check_14e681cbdce0_8 : Rule := ⟨.publicActors, "任何单位和个人", "擅自将规划的幼儿园建设用地，改作他用", true⟩
theorem rule_14e681cbdce0_8 (xs : List Entry) :
    review check_14e681cbdce0_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_14e681cbdce0_8 x :=
  witness _ _
example : tests check_14e681cbdce0_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第三十条（节选）　任何单位和个人不得违反规定向幼儿园收取或者摊派费用。
普遍禁止
-/
def check_14e681cbdce0_30 : Rule := ⟨.publicActors, "任何单位和个人", "违反规定向幼儿园收取或者摊派费用", true⟩
theorem rule_14e681cbdce0_30 (xs : List Entry) :
    review check_14e681cbdce0_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_14e681cbdce0_30 x :=
  witness _ _
example : tests check_14e681cbdce0_30 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第七条（节选）　任何单位和个人都应当支持学校安全工作，依法维护学校安全。
普遍义务
-/
def check_3812ede41d41_7 : Rule := ⟨.publicActors, "任何单位和个人都", "支持学校安全工作，依法维护学校安全", false⟩
theorem rule_3812ede41d41_7 (xs : List Entry) :
    review check_3812ede41d41_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3812ede41d41_7 x :=
  witness _ _
example : tests check_3812ede41d41_7 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当明确宗教事务管理工作人员，做好管辖区域内的宗教事务管理工作。
乡镇和街道职责
-/
def check_8b3b780d39d7_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确宗教事务管理工作人员，做好管辖区域内的宗教事务管理工作", false⟩
theorem rule_8b3b780d39d7_6 (xs : List Entry) :
    review check_8b3b780d39d7_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b3b780d39d7_6 x :=
  witness _ _
example : tests check_8b3b780d39d7_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第二十五条（节选）　村民委员会、居民委员会应当协助乡镇人民政府、街道办事处对宗教临时活动地点的活动进行监督管理。
村居委员会职责
-/
def check_8b3b780d39d7_25 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助乡镇人民政府、街道办事处对宗教临时活动地点的活动进行监督管理", false⟩
theorem rule_8b3b780d39d7_25 (xs : List Entry) :
    review check_8b3b780d39d7_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b3b780d39d7_25 x :=
  witness _ _
example : tests check_8b3b780d39d7_25 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第三十五条（节选）　任何组织或者个人不得擅自出版、印刷或者复制、发行、进口境外宗教类出版物及印刷品。
普遍禁止
-/
def check_8b3b780d39d7_35 : Rule := ⟨.publicActors, "任何组织或者个人", "擅自出版、印刷或者复制、发行、进口境外宗教类出版物及印刷品", true⟩
theorem rule_8b3b780d39d7_35 (xs : List Entry) :
    review check_8b3b780d39d7_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b3b780d39d7_35 x :=
  witness _ _
example : tests check_8b3b780d39d7_35 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第四十条（节选）　任何组织或者个人不得侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产。
普遍禁止
-/
def check_8b3b780d39d7_40 : Rule := ⟨.publicActors, "任何组织或者个人", "侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产", true⟩
theorem rule_8b3b780d39d7_40 (xs : List Entry) :
    review check_8b3b780d39d7_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b3b780d39d7_40 x :=
  witness _ _
example : tests check_8b3b780d39d7_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第四十八条（节选）　任何组织或者个人不得利用公益慈善活动传教。
普遍禁止
-/
def check_8b3b780d39d7_48 : Rule := ⟨.publicActors, "任何组织或者个人", "利用公益慈善活动传教", true⟩
theorem rule_8b3b780d39d7_48 (xs : List Entry) :
    review check_8b3b780d39d7_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b3b780d39d7_48 x :=
  witness _ _
example : tests check_8b3b780d39d7_48 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第二十四条（节选）　本市各级人民政府及其有关部门应当依法监管学校周边经营、服务、施工建设等行为，疏导交通，维护学校周边治安和交通管理秩序。
各级职责
-/
def check_a5d0d9d206bc_24 : Rule := ⟨.localLevels, "本市各级人民政府及其有关部门", "依法监管学校周边经营、服务、施工建设等行为，疏导交通，维护学校周边治安和交通管理秩序", false⟩
theorem rule_a5d0d9d206bc_24 (xs : List Entry) :
    review check_a5d0d9d206bc_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a5d0d9d206bc_24 x :=
  witness _ _
example : tests check_a5d0d9d206bc_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff4227664a9
原文节选
第二十五条（节选）　任何单位和个人不得擅自拆除防空警报设施。
普遍禁止
-/
def check_c64f659481e4_25 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除防空警报设施", true⟩
theorem rule_c64f659481e4_25 (xs : List Entry) :
    review check_c64f659481e4_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c64f659481e4_25 x :=
  witness _ _
example : tests check_c64f659481e4_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第十条（节选）　本市各级人民政府、监察委员会、人民法院、人民检察院应当加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作。
各级职责
-/
def check_05ecc0f8c64e_10 : Rule := ⟨.localLevels, "本市各级人民政府、监察委员会、人民法院、人民检察院", "加强同代表的联系，听取代表的意见和建议，加强和改进各方面工作", false⟩
theorem rule_05ecc0f8c64e_10 (xs : List Entry) :
    review check_05ecc0f8c64e_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_05ecc0f8c64e_10 x :=
  witness _ _
example : tests check_05ecc0f8c64e_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff
原文节选
第十九条（节选）　任何组织和个人不得破坏、危害与国防密切相关的设施。
普遍禁止
-/
def check_3a0d0d1d67c3_19 : Rule := ⟨.publicActors, "任何组织和个人", "破坏、危害与国防密切相关的设施", true⟩
theorem rule_3a0d0d1d67c3_19 (xs : List Entry) :
    review check_3a0d0d1d67c3_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a0d0d1d67c3_19 x :=
  witness _ _
example : tests check_3a0d0d1d67c3_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第十条（节选）　本市各级人民政府应当依法保障丧失劳动能力又无经济来源或者生活确有困难的归侨、侨眷的基本生活。
各级职责
-/
def check_c74f1b2cd4e7_10 : Rule := ⟨.localLevels, "本市各级人民政府", "依法保障丧失劳动能力又无经济来源或者生活确有困难的归侨、侨眷的基本生活", false⟩
theorem rule_c74f1b2cd4e7_10 (xs : List Entry) :
    review check_c74f1b2cd4e7_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c74f1b2cd4e7_10 x :=
  witness _ _
example : tests check_c74f1b2cd4e7_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第十四条（节选）　各级人民政府应当鼓励和支持社会各方面利用各种渠道筹集资金兴办老年福利事业。
各级职责
-/
def check_cfb3ec064d78_14 : Rule := ⟨.localLevels, "各级人民政府", "鼓励和支持社会各方面利用各种渠道筹集资金兴办老年福利事业", false⟩
theorem rule_cfb3ec064d78_14 (xs : List Entry) :
    review check_cfb3ec064d78_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfb3ec064d78_14 x :=
  witness _ _
example : tests check_cfb3ec064d78_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第十八条（节选）　各级人民政府应当对老年人和老年人组织依法兴办的为老年人低偿服务的经济实体，给予规范、支持和帮助。
各级职责
-/
def check_cfb3ec064d78_18 : Rule := ⟨.localLevels, "各级人民政府", "对老年人和老年人组织依法兴办的为老年人低偿服务的经济实体，给予规范、支持和帮助", false⟩
theorem rule_cfb3ec064d78_18 (xs : List Entry) :
    review check_cfb3ec064d78_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cfb3ec064d78_18 x :=
  witness _ _
example : tests check_cfb3ec064d78_18 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第二十条（节选）　各级人民政府应当重视发展少数民族养老事业，支持社会力量兴办符合少数民族需要的养老服务设施。
各级职责
-/
def check_ff8bfe264e50_20 : Rule := ⟨.localLevels, "各级人民政府", "重视发展少数民族养老事业，支持社会力量兴办符合少数民族需要的养老服务设施", false⟩
theorem rule_ff8bfe264e50_20 (xs : List Entry) :
    review check_ff8bfe264e50_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff8bfe264e50_20 x :=
  witness _ _
example : tests check_ff8bfe264e50_20 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第二十一条（节选）　各级人民政府应当采取措施，鼓励企业招用少数民族职工。
各级职责
-/
def check_ff8bfe264e50_21 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，鼓励企业招用少数民族职工", false⟩
theorem rule_ff8bfe264e50_21 (xs : List Entry) :
    review check_ff8bfe264e50_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff8bfe264e50_21 x :=
  witness _ _
example : tests check_ff8bfe264e50_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第二十二条（节选）　各级人民政府应当对以少数民族为主要服务对象的企业的合法生产经营活动，予以支持。
各级职责
-/
def check_ff8bfe264e50_22 : Rule := ⟨.localLevels, "各级人民政府", "对以少数民族为主要服务对象的企业的合法生产经营活动，予以支持", false⟩
theorem rule_ff8bfe264e50_22 (xs : List Entry) :
    review check_ff8bfe264e50_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff8bfe264e50_22 x :=
  witness _ _
example : tests check_ff8bfe264e50_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第二十三条（节选）　各级人民政府应当重视发展少数民族教育事业，加强对少数民族教育事业的领导和支持。
各级职责
-/
def check_ff8bfe264e50_23 : Rule := ⟨.localLevels, "各级人民政府", "重视发展少数民族教育事业，加强对少数民族教育事业的领导和支持", false⟩
theorem rule_ff8bfe264e50_23 (xs : List Entry) :
    review check_ff8bfe264e50_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff8bfe264e50_23 x :=
  witness _ _
example : tests check_ff8bfe264e50_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第二十五条（节选）　各级人民政府应当重视少数民族文化建设，加强对少数民族文化遗产的继承、保护，开展具有民族特色的、健康的文化艺术活动，帮助民族乡、民族村和少数民族公民较集中的区域建立文化站、文化室等设施。
各级职责
-/
def check_ff8bfe264e50_25 : Rule := ⟨.localLevels, "各级人民政府", "重视少数民族文化建设，加强对少数民族文化遗产的继承、保护，开展具有民族特色的、健康的文化艺术活动，帮助民族乡、民族村和少数民族公民较集中的区域建立文化站、文化室等设施", false⟩
theorem rule_ff8bfe264e50_25 (xs : List Entry) :
    review check_ff8bfe264e50_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff8bfe264e50_25 x :=
  witness _ _
example : tests check_ff8bfe264e50_25 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第二十七条（节选）　各级人民政府应当有计划地组织少数民族开展具有民族特点的传统体育活动，培养少数民族体育人才，逐步建立少数民族传统体育项目训练基地，帮助民族乡、民族村和少数民族公民较集中的区域建立、完善体育活动场所和设施。
各级职责
-/
def check_ff8bfe264e50_27 : Rule := ⟨.localLevels, "各级人民政府", "有计划地组织少数民族开展具有民族特点的传统体育活动，培养少数民族体育人才，逐步建立少数民族传统体育项目训练基地，帮助民族乡、民族村和少数民族公民较集中的区域建立、完善体育活动场所和设施", false⟩
theorem rule_ff8bfe264e50_27 (xs : List Entry) :
    review check_ff8bfe264e50_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff8bfe264e50_27 x :=
  witness _ _
example : tests check_ff8bfe264e50_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第四十六条（节选）　乡镇人民政府、街道办事处应当指导社区、物业服务企业合理设置装修垃圾投放点，采取必要的污染防治措施，保持周边环境整洁。
乡镇和街道职责
-/
def check_d33e5e249ba3_46 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "指导社区、物业服务企业合理设置装修垃圾投放点，采取必要的污染防治措施，保持周边环境整洁", false⟩
theorem rule_d33e5e249ba3_46 (xs : List Entry) :
    review check_d33e5e249ba3_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d33e5e249ba3_46 x :=
  witness _ _
example : tests check_d33e5e249ba3_46 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第五十七条（节选）　乡镇人民政府、街道办事处应当加强辖区内农村集贸市场的建设和管理，引导商贩进入市场经营。
乡镇和街道职责
-/
def check_d33e5e249ba3_57 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强辖区内农村集贸市场的建设和管理，引导商贩进入市场经营", false⟩
theorem rule_d33e5e249ba3_57 (xs : List Entry) :
    review check_d33e5e249ba3_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d33e5e249ba3_57 x :=
  witness _ _
example : tests check_d33e5e249ba3_57 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第五十八条（节选）　乡镇人民政府、街道办事处应当按照有关规定和标准规范，设置生活垃圾收集设施，配备垃圾运输工具。
乡镇和街道职责
-/
def check_d33e5e249ba3_58 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照有关规定和标准规范，设置生活垃圾收集设施，配备垃圾运输工具", false⟩
theorem rule_d33e5e249ba3_58 (xs : List Entry) :
    review check_d33e5e249ba3_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d33e5e249ba3_58 x :=
  witness _ _
example : tests check_d33e5e249ba3_58 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当做好社会治安综合治理、维护社会稳定的工作，动员、组织群防群治力量，共同维护社会治安和社会秩序，保障辖区公共安全。
乡镇和街道职责
-/
def check_28bde0b0a6f8_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好社会治安综合治理、维护社会稳定的工作，动员、组织群防群治力量，共同维护社会治安和社会秩序，保障辖区公共安全", false⟩
theorem rule_28bde0b0a6f8_13 (xs : List Entry) :
    review check_28bde0b0a6f8_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_28bde0b0a6f8_13 x :=
  witness _ _
example : tests check_28bde0b0a6f8_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第十五条（节选）　居民委员会、村民委员会应当在街道办事处、乡镇人民政府指导下，建立健全社区、村平安建设联防联控等工作制度，推动平安建设相关内容纳入居民公约、村规民约，组织引导居民、村民参与平安建设活动，促进自治、法治、德治相结合。
村居委员会职责
-/
def check_28bde0b0a6f8_15 : Rule := ⟨.committees, "居民委员会、村民委员会", "在街道办事处、乡镇人民政府指导下，建立健全社区、村平安建设联防联控等工作制度，推动平安建设相关内容纳入居民公约、村规民约，组织引导居民、村民参与平安建设活动，促进自治、法治、德治相结合", false⟩
theorem rule_28bde0b0a6f8_15 (xs : List Entry) :
    review check_28bde0b0a6f8_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_28bde0b0a6f8_15 x :=
  witness _ _
example : tests check_28bde0b0a6f8_15 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第十九条（节选）　各级人民政府应当充分发挥市场机制作用，引导支持各类社会组织和市场主体发挥专业优势，积极参加服务社会、防控风险、化解纠纷等工作。
各级职责
-/
def check_28bde0b0a6f8_19 : Rule := ⟨.localLevels, "各级人民政府", "充分发挥市场机制作用，引导支持各类社会组织和市场主体发挥专业优势，积极参加服务社会、防控风险、化解纠纷等工作", false⟩
theorem rule_28bde0b0a6f8_19 (xs : List Entry) :
    review check_28bde0b0a6f8_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_28bde0b0a6f8_19 x :=
  witness _ _
example : tests check_28bde0b0a6f8_19 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第二十七条（节选）　任何组织和个人不得利用宗教进行危害国家安全、破坏社会秩序、损害公民身心健康、妨碍国家教育制度，以及其他损害国家利益、社会公共利益和公民合法权益等违法活动。
普遍禁止
-/
def check_28bde0b0a6f8_27 : Rule := ⟨.publicActors, "任何组织和个人", "利用宗教进行危害国家安全、破坏社会秩序、损害公民身心健康、妨碍国家教育制度，以及其他损害国家利益、社会公共利益和公民合法权益等违法活动", true⟩
theorem rule_28bde0b0a6f8_27 (xs : List Entry) :
    review check_28bde0b0a6f8_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_28bde0b0a6f8_27 x :=
  witness _ _
example : tests check_28bde0b0a6f8_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第三十六条（节选）　各级人民政府应当组织做好预防未成年人犯罪工作。
各级职责
-/
def check_28bde0b0a6f8_36 : Rule := ⟨.localLevels, "各级人民政府", "组织做好预防未成年人犯罪工作", false⟩
theorem rule_28bde0b0a6f8_36 (xs : List Entry) :
    review check_28bde0b0a6f8_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_28bde0b0a6f8_36 x :=
  witness _ _
example : tests check_28bde0b0a6f8_36 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e874243ee4e44
原文节选
第四十六条（节选）　各级人民政府和有关部门应当依法组织开展有组织犯罪预防和治理工作。
各级职责
-/
def check_28bde0b0a6f8_46 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "依法组织开展有组织犯罪预防和治理工作", false⟩
theorem rule_28bde0b0a6f8_46 (xs : List Entry) :
    review check_28bde0b0a6f8_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_28bde0b0a6f8_46 x :=
  witness _ _
example : tests check_28bde0b0a6f8_46 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第三十二条（节选）　任何单位和个人不得伪造志愿服务记录。
普遍禁止
-/
def check_b53dc4842997_32 : Rule := ⟨.publicActors, "任何单位和个人", "伪造志愿服务记录", true⟩
theorem rule_b53dc4842997_32 (xs : List Entry) :
    review check_b53dc4842997_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b53dc4842997_32 x :=
  witness _ _
example : tests check_b53dc4842997_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第十六条（节选）　各级人民政府及教育、人力资源和社会保障等有关部门应当支持部队培养人才，协助开展部队官兵学历教育和各类培训，培养军地两用人才。
各级职责
-/
def check_aa359b6e4a3e_16 : Rule := ⟨.localLevels, "各级人民政府及教育、人力资源和社会保障等有关部门", "支持部队培养人才，协助开展部队官兵学历教育和各类培训，培养军地两用人才", false⟩
theorem rule_aa359b6e4a3e_16 (xs : List Entry) :
    review check_aa359b6e4a3e_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa359b6e4a3e_16 x :=
  witness _ _
example : tests check_aa359b6e4a3e_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第二十八条（节选）　任何单位或者个人不得擅自设置、使用无线电干扰、屏蔽设备。
普遍禁止
-/
def check_a9f4e770646b_28 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自设置、使用无线电干扰、屏蔽设备", true⟩
theorem rule_a9f4e770646b_28 (xs : List Entry) :
    review check_a9f4e770646b_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a9f4e770646b_28 x :=
  witness _ _
example : tests check_a9f4e770646b_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第二十九条（节选）　任何单位或者个人不得为非法设置、使用无线电台（站）提供场所、设备等便利条件。
普遍禁止
-/
def check_a9f4e770646b_29 : Rule := ⟨.publicActors, "任何单位或者个人", "为非法设置、使用无线电台（站）提供场所、设备等便利条件", true⟩
theorem rule_a9f4e770646b_29 (xs : List Entry) :
    review check_a9f4e770646b_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a9f4e770646b_29 x :=
  witness _ _
example : tests check_a9f4e770646b_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第三条（节选）　各级人民政府应当引导全社会树立正确的成才观，为未成年人健康成长营造良好的社会环境。
各级职责
-/
def check_e3984df81cb9_3 : Rule := ⟨.localLevels, "各级人民政府", "引导全社会树立正确的成才观，为未成年人健康成长营造良好的社会环境", false⟩
theorem rule_e3984df81cb9_3 (xs : List Entry) :
    review check_e3984df81cb9_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e3984df81cb9_3 x :=
  witness _ _
example : tests check_e3984df81cb9_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第三十七条（节选）　居民委员会、村民委员会应当设置专人专岗负责未成年人保护工作，协助政府有关部门宣传未成年人保护方面的法律法规，指导、帮助和监督未成年人的父母或者其他监护人或者代为照护未成年人的被委托人依法履行监护或者照护职责，建立留守未成年人、困境未成年人信息档案并给予关爱帮扶。
村居委员会职责
-/
def check_e3984df81cb9_37 : Rule := ⟨.committees, "居民委员会、村民委员会", "设置专人专岗负责未成年人保护工作，协助政府有关部门宣传未成年人保护方面的法律法规，指导、帮助和监督未成年人的父母或者其他监护人或者代为照护未成年人的被委托人依法履行监护或者照护职责，建立留守未成年人、困境未成年人信息档案并给予关爱帮扶", false⟩
theorem rule_e3984df81cb9_37 (xs : List Entry) :
    review check_e3984df81cb9_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e3984df81cb9_37 x :=
  witness _ _
example : tests check_e3984df81cb9_37 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第四十四条（节选）　任何组织或者个人不得向未成年人提供或者展示可能影响其身心健康的精神文化产品。
普遍禁止
-/
def check_e3984df81cb9_44 : Rule := ⟨.publicActors, "任何组织或者个人", "向未成年人提供或者展示可能影响其身心健康的精神文化产品", true⟩
theorem rule_e3984df81cb9_44 (xs : List Entry) :
    review check_e3984df81cb9_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e3984df81cb9_44 x :=
  witness _ _
example : tests check_e3984df81cb9_44 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第四条（节选）　任何组织或者个人不得指定、委派或者撤换村民委员会成员。
普遍禁止
-/
def check_86e101a0c174_4 : Rule := ⟨.publicActors, "任何组织或者个人", "指定、委派或者撤换村民委员会成员", true⟩
theorem rule_86e101a0c174_4 (xs : List Entry) :
    review check_86e101a0c174_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86e101a0c174_4 x :=
  witness _ _
example : tests check_86e101a0c174_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第十一条（节选）　乡镇人民政府和街道办事处应当建立健全档案工作制度规范，指定人员负责管理本机关档案，按照规定向有关档案馆移交档案，监督、指导所属单位以及基层群众性自治组织等的档案工作。
乡镇和街道职责
-/
def check_a01d2347a516_11 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "建立健全档案工作制度规范，指定人员负责管理本机关档案，按照规定向有关档案馆移交档案，监督、指导所属单位以及基层群众性自治组织等的档案工作", false⟩
theorem rule_a01d2347a516_11 (xs : List Entry) :
    review check_a01d2347a516_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a01d2347a516_11 x :=
  witness _ _
example : tests check_a01d2347a516_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第十五条（节选）　各级人民政府及其有关部门应当建立和完善以社区康复为基础、专业康复机构为骨干、残疾人家庭为依托的残疾人康复服务体系，利用各类资源为残疾人康复服务。
各级职责
-/
def check_f1feda06fcc4_15 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "建立和完善以社区康复为基础、专业康复机构为骨干、残疾人家庭为依托的残疾人康复服务体系，利用各类资源为残疾人康复服务", false⟩
theorem rule_f1feda06fcc4_15 (xs : List Entry) :
    review check_f1feda06fcc4_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1feda06fcc4_15 x :=
  witness _ _
example : tests check_f1feda06fcc4_15 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第二十六条（节选）　各级人民政府应当对残疾人劳动就业统筹规划，制定优惠政策和具体扶持保护措施，拓宽残疾人就业渠道，保障残疾人就业权利。
各级职责
-/
def check_f1feda06fcc4_26 : Rule := ⟨.localLevels, "各级人民政府", "对残疾人劳动就业统筹规划，制定优惠政策和具体扶持保护措施，拓宽残疾人就业渠道，保障残疾人就业权利", false⟩
theorem rule_f1feda06fcc4_26 (xs : List Entry) :
    review check_f1feda06fcc4_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1feda06fcc4_26 x :=
  witness _ _
example : tests check_f1feda06fcc4_26 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第二十九条（节选）　各级人民政府应当将残疾人就业服务机构纳入公共就业服务体系统筹管理。
各级职责
-/
def check_f1feda06fcc4_29 : Rule := ⟨.localLevels, "各级人民政府", "将残疾人就业服务机构纳入公共就业服务体系统筹管理", false⟩
theorem rule_f1feda06fcc4_29 (xs : List Entry) :
    review check_f1feda06fcc4_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1feda06fcc4_29 x :=
  witness _ _
example : tests check_f1feda06fcc4_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第三十一条（节选）　各级人民政府以及文化、体育、教育等有关部门应当加大对残疾人文化体育事业的投入，积极组织残疾人开展群众性文化、体育、娱乐活动，促进残疾人文化体育事业发展。
各级职责
-/
def check_f1feda06fcc4_31 : Rule := ⟨.localLevels, "各级人民政府以及文化、体育、教育等有关部门", "加大对残疾人文化体育事业的投入，积极组织残疾人开展群众性文化、体育、娱乐活动，促进残疾人文化体育事业发展", false⟩
theorem rule_f1feda06fcc4_31 (xs : List Entry) :
    review check_f1feda06fcc4_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1feda06fcc4_31 x :=
  witness _ _
example : tests check_f1feda06fcc4_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第三十六条（节选）　各级人民政府应当对用人单位招用符合就业困难人员条件的残疾人，给予基本养老保险、基本医疗保险和失业保险补贴。
各级职责
-/
def check_f1feda06fcc4_36 : Rule := ⟨.localLevels, "各级人民政府", "对用人单位招用符合就业困难人员条件的残疾人，给予基本养老保险、基本医疗保险和失业保险补贴", false⟩
theorem rule_f1feda06fcc4_36 (xs : List Entry) :
    review check_f1feda06fcc4_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1feda06fcc4_36 x :=
  witness _ _
example : tests check_f1feda06fcc4_36 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第四十条（节选）　任何单位或者个人不得损毁或者擅自占用无障碍设施。
普遍禁止
-/
def check_f1feda06fcc4_40 : Rule := ⟨.publicActors, "任何单位或者个人", "损毁或者擅自占用无障碍设施", true⟩
theorem rule_f1feda06fcc4_40 (xs : List Entry) :
    review check_f1feda06fcc4_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f1feda06fcc4_40 x :=
  witness _ _
example : tests check_f1feda06fcc4_40 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第四十一条（节选）　任何单位或者个人不得在国家和本市规定的收费项目、标准以外对民办学校增设收费项目、提高收费标准。
普遍禁止
-/
def check_34d0618c519f_41 : Rule := ⟨.publicActors, "任何单位或者个人", "在国家和本市规定的收费项目、标准以外对民办学校增设收费项目、提高收费标准", true⟩
theorem rule_34d0618c519f_41 (xs : List Entry) :
    review check_34d0618c519f_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34d0618c519f_41 x :=
  witness _ _
example : tests check_34d0618c519f_41 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当配合做好法律援助工作。
乡镇和街道职责
-/
def check_8a4910fa2c92_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合做好法律援助工作", false⟩
theorem rule_8a4910fa2c92_5 (xs : List Entry) :
    review check_8a4910fa2c92_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8a4910fa2c92_5 x :=
  witness _ _
example : tests check_8a4910fa2c92_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第七条（节选）　各级人民政府和有关部门应当加强对国家版图意识的宣传教育，增强公民的国家版图意识。
各级职责
-/
def check_fdd73ddfb5d6_7 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "加强对国家版图意识的宣传教育，增强公民的国家版图意识", false⟩
theorem rule_fdd73ddfb5d6_7 (xs : List Entry) :
    review check_fdd73ddfb5d6_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fdd73ddfb5d6_7 x :=
  witness _ _
example : tests check_fdd73ddfb5d6_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第十二条（节选）　乡、镇人民政府和街道办事处应当做好本辖区测量标志的保护工作。
乡镇和街道职责
-/
def check_fdd73ddfb5d6_12 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "做好本辖区测量标志的保护工作", false⟩
theorem rule_fdd73ddfb5d6_12 (xs : List Entry) :
    review check_fdd73ddfb5d6_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fdd73ddfb5d6_12 x :=
  witness _ _
example : tests check_fdd73ddfb5d6_12 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第二十六条（节选）　任何单位和个人不得擅自公布本市行政区域内的重要地理信息数据。
普遍禁止
-/
def check_fdd73ddfb5d6_26 : Rule := ⟨.publicActors, "任何单位和个人", "擅自公布本市行政区域内的重要地理信息数据", true⟩
theorem rule_fdd73ddfb5d6_26 (xs : List Entry) :
    review check_fdd73ddfb5d6_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fdd73ddfb5d6_26 x :=
  witness _ _
example : tests check_fdd73ddfb5d6_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第三十六条（节选）　任何组织和个人不得干涉、压制有关保护消费者合法权益的真实报道。
普遍禁止
-/
def check_25aa9dd86caf_36 : Rule := ⟨.publicActors, "任何组织和个人", "干涉、压制有关保护消费者合法权益的真实报道", true⟩
theorem rule_25aa9dd86caf_36 (xs : List Entry) :
    review check_25aa9dd86caf_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_25aa9dd86caf_36 x :=
  witness _ _
example : tests check_25aa9dd86caf_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当落实消防安全网格化管理责任，将消防安全管理工作纳入网格化管理服务平台，开展消防宣传和应急疏散演练。
乡镇和街道职责
-/
def check_cc42897975d9_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "落实消防安全网格化管理责任，将消防安全管理工作纳入网格化管理服务平台，开展消防宣传和应急疏散演练", false⟩
theorem rule_cc42897975d9_4 (xs : List Entry) :
    review check_cc42897975d9_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc42897975d9_4 x :=
  witness _ _
example : tests check_cc42897975d9_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第三十二条（节选）　乡镇人民政府、街道办事处应当组织落实本辖区内电动车安全宣传教育、停放充电管理等工作。
乡镇和街道职责
-/
def check_cc42897975d9_32 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织落实本辖区内电动车安全宣传教育、停放充电管理等工作", false⟩
theorem rule_cc42897975d9_32 (xs : List Entry) :
    review check_cc42897975d9_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc42897975d9_32 x :=
  witness _ _
example : tests check_cc42897975d9_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第二十七条（节选）　各级人民政府应当鼓励有关单位优先安排当地居民参与湿地管护。
各级职责
-/
def check_39ebd596ca3b_27 : Rule := ⟨.localLevels, "各级人民政府", "鼓励有关单位优先安排当地居民参与湿地管护", false⟩
theorem rule_39ebd596ca3b_27 (xs : List Entry) :
    review check_39ebd596ca3b_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39ebd596ca3b_27 x :=
  witness _ _
example : tests check_39ebd596ca3b_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第四条（节选）　各级人民政府应当将爱国卫生工作纳入工作目标责任制，定期研究和解决爱国卫生工作中的重大问题。
各级职责
-/
def check_cdf1fbc5e57d_4 : Rule := ⟨.localLevels, "各级人民政府", "将爱国卫生工作纳入工作目标责任制，定期研究和解决爱国卫生工作中的重大问题", false⟩
theorem rule_cdf1fbc5e57d_4 (xs : List Entry) :
    review check_cdf1fbc5e57d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cdf1fbc5e57d_4 x :=
  witness _ _
example : tests check_cdf1fbc5e57d_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第四十三条（节选）　任何单位和个人不得占用或者改作他用。
普遍禁止
-/
def check_d020bc3e5b24_43 : Rule := ⟨.publicActors, "任何单位和个人", "占用或者改作他用", true⟩
theorem rule_d020bc3e5b24_43 (xs : List Entry) :
    review check_d020bc3e5b24_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d020bc3e5b24_43 x :=
  witness _ _
example : tests check_d020bc3e5b24_43 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c730940808
原文节选
第十四条（节选）　任何单位或者个人不得雇用他人冒名顶替献血。
普遍禁止
-/
def check_56e5d664e1ad_14 : Rule := ⟨.publicActors, "任何单位或者个人", "雇用他人冒名顶替献血", true⟩
theorem rule_56e5d664e1ad_14 (xs : List Entry) :
    review check_56e5d664e1ad_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_56e5d664e1ad_14 x :=
  witness _ _
example : tests check_56e5d664e1ad_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市生态文明教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22f1ec5cf7
原文节选
第十三条（节选）　居民委员会、村民委员会应当根据自身特点，结合绿色社区创建和美丽村庄、美丽庭院建设等工作实际，依托新时代文明实践中心，采取多种形式对居民、村民开展经常性的生态文明教育活动。
村居委员会职责
-/
def check_23eba352c589_13 : Rule := ⟨.committees, "居民委员会、村民委员会", "根据自身特点，结合绿色社区创建和美丽村庄、美丽庭院建设等工作实际，依托新时代文明实践中心，采取多种形式对居民、村民开展经常性的生态文明教育活动", false⟩
theorem rule_23eba352c589_13 (xs : List Entry) :
    review check_23eba352c589_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_23eba352c589_13 x :=
  witness _ _
example : tests check_23eba352c589_13 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当明确承担生态环境保护责任的机构和人员，落实生态环境保护相关职责。
乡镇和街道职责
-/
def check_bff3b40f8659_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确承担生态环境保护责任的机构和人员，落实生态环境保护相关职责", false⟩
theorem rule_bff3b40f8659_6 (xs : List Entry) :
    review check_bff3b40f8659_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bff3b40f8659_6 x :=
  witness _ _
example : tests check_bff3b40f8659_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第四十七条（节选）　居民委员会、村民委员会应当配合乡镇人民政府、街道办事处以及相关部门，做好生活垃圾源头减量和分类投放的组织、动员、宣传、指导工作。
村居委员会职责
-/
def check_97e8557f0368_47 : Rule := ⟨.committees, "居民委员会、村民委员会", "配合乡镇人民政府、街道办事处以及相关部门，做好生活垃圾源头减量和分类投放的组织、动员、宣传、指导工作", false⟩
theorem rule_97e8557f0368_47 (xs : List Entry) :
    review check_97e8557f0368_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97e8557f0368_47 x :=
  witness _ _
example : tests check_97e8557f0368_47 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第五十七条（节选）　乡镇人民政府、街道办事处应当将生活垃圾管理工作纳入城市网格化管理，督促生活垃圾分类投放管理责任人履行管理责任，加强对辖区内生活垃圾分类投放、收集、运输工作的组织协调和监督指导。
乡镇和街道职责
-/
def check_97e8557f0368_57 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将生活垃圾管理工作纳入城市网格化管理，督促生活垃圾分类投放管理责任人履行管理责任，加强对辖区内生活垃圾分类投放、收集、运输工作的组织协调和监督指导", false⟩
theorem rule_97e8557f0368_57 (xs : List Entry) :
    review check_97e8557f0368_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97e8557f0368_57 x :=
  witness _ _
example : tests check_97e8557f0368_57 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第二十四条（节选）　村民委员会、居民委员会应当组织网格员、人民调解员、社区法律顾问、平安志愿者等人员，发挥社会治安综合治理中心工作站作用，就地预防、排查和化解矛盾纠纷。
村居委员会职责
-/
def check_2aa8d306f41a_24 : Rule := ⟨.committees, "村民委员会、居民委员会", "组织网格员、人民调解员、社区法律顾问、平安志愿者等人员，发挥社会治安综合治理中心工作站作用，就地预防、排查和化解矛盾纠纷", false⟩
theorem rule_2aa8d306f41a_24 (xs : List Entry) :
    review check_2aa8d306f41a_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2aa8d306f41a_24 x :=
  witness _ _
example : tests check_2aa8d306f41a_24 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第四十五条（节选）　各级人民政府应当对矛盾纠纷多元化解工作所需经费给予支持和保障，在预算中适当安排人民调解工作经费，依法将劳动争议仲裁工作经费、农村土地承包经营纠纷仲裁工作经费等纳入财政预算，为行政调解组织以及其他由行政主管部门设立的调解组织提供必要工作条件。
各级职责
-/
def check_2aa8d306f41a_45 : Rule := ⟨.localLevels, "各级人民政府", "对矛盾纠纷多元化解工作所需经费给予支持和保障，在预算中适当安排人民调解工作经费，依法将劳动争议仲裁工作经费、农村土地承包经营纠纷仲裁工作经费等纳入财政预算，为行政调解组织以及其他由行政主管部门设立的调解组织提供必要工作条件", false⟩
theorem rule_2aa8d306f41a_45 (xs : List Entry) :
    review check_2aa8d306f41a_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2aa8d306f41a_45 x :=
  witness _ _
example : tests check_2aa8d306f41a_45 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第七条（节选）　各级人民政府应当采取有效措施，加强对科学技术进步工作的组织和管理，优化科学技术发展环境，推进科学技术进步。
各级职责
-/
def check_31d3ab42cd18_7 : Rule := ⟨.localLevels, "各级人民政府", "采取有效措施，加强对科学技术进步工作的组织和管理，优化科学技术发展环境，推进科学技术进步", false⟩
theorem rule_31d3ab42cd18_7 (xs : List Entry) :
    review check_31d3ab42cd18_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_31d3ab42cd18_7 x :=
  witness _ _
example : tests check_31d3ab42cd18_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当明确专门工作力量，在区人民政府组织领导下，依法依规开展巡查巡护、隐患排查、信息传递、先期处置、组织群众疏散撤离、应急宣传和演练等突发事件应对有关工作。
乡镇和街道职责
-/
def check_17aebc376d83_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "明确专门工作力量，在区人民政府组织领导下，依法依规开展巡查巡护、隐患排查、信息传递、先期处置、组织群众疏散撤离、应急宣传和演练等突发事件应对有关工作", false⟩
theorem rule_17aebc376d83_13 (xs : List Entry) :
    review check_17aebc376d83_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_17aebc376d83_13 x :=
  witness _ _
example : tests check_17aebc376d83_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第三十一条（节选）　各级人民政府应当将突发事件应对工作所需经费纳入本级财政预算，并加强资金管理，提高资金使用绩效。
各级职责
-/
def check_17aebc376d83_31 : Rule := ⟨.localLevels, "各级人民政府", "将突发事件应对工作所需经费纳入本级财政预算，并加强资金管理，提高资金使用绩效", false⟩
theorem rule_17aebc376d83_31 (xs : List Entry) :
    review check_17aebc376d83_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_17aebc376d83_31 x :=
  witness _ _
example : tests check_17aebc376d83_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第四条（节选）　居民委员会、村民委员会应当组织社区居民、村民落实好突发公共卫生事件应急工作要求。
村居委员会职责
-/
def check_65f63c8970f6_4 : Rule := ⟨.committees, "居民委员会、村民委员会", "组织社区居民、村民落实好突发公共卫生事件应急工作要求", false⟩
theorem rule_65f63c8970f6_4 (xs : List Entry) :
    review check_65f63c8970f6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65f63c8970f6_4 x :=
  witness _ _
example : tests check_65f63c8970f6_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第十条（节选）　各级人民政府及粮食和储备、农业农村、教育等部门应当采取多种形式加强粮食安全宣传教育，依托世界粮食日、全国粮食安全宣传周、全国土地日、中国农民丰收节等组织开展粮食安全集中宣传教育活动，提升全社会粮食安全意识，引导形成爱惜粮食、节约粮食的良好风尚。
各级职责
-/
def check_23a30bbbffe6_10 : Rule := ⟨.localLevels, "各级人民政府及粮食和储备、农业农村、教育等部门", "采取多种形式加强粮食安全宣传教育，依托世界粮食日、全国粮食安全宣传周、全国土地日、中国农民丰收节等组织开展粮食安全集中宣传教育活动，提升全社会粮食安全意识，引导形成爱惜粮食、节约粮食的良好风尚", false⟩
theorem rule_23a30bbbffe6_10 (xs : List Entry) :
    review check_23a30bbbffe6_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_23a30bbbffe6_10 x :=
  witness _ _
example : tests check_23a30bbbffe6_10 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第九条（节选）　任何组织和个人不得对红色资源进行损毁、侵占、破坏、污损或者歪曲、亵渎。
普遍禁止
-/
def check_73ae437a02ae_9 : Rule := ⟨.publicActors, "任何组织和个人", "对红色资源进行损毁、侵占、破坏、污损或者歪曲、亵渎", true⟩
theorem rule_73ae437a02ae_9 (xs : List Entry) :
    review check_73ae437a02ae_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73ae437a02ae_9 x :=
  witness _ _
example : tests check_73ae437a02ae_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第二十一条（节选）　任何组织和个人不得擅自设置、移动、涂改、损毁红色资源保护标志、纪念标志。
普遍禁止
-/
def check_73ae437a02ae_21 : Rule := ⟨.publicActors, "任何组织和个人", "擅自设置、移动、涂改、损毁红色资源保护标志、纪念标志", true⟩
theorem rule_73ae437a02ae_21 (xs : List Entry) :
    review check_73ae437a02ae_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_73ae437a02ae_21 x :=
  witness _ _
example : tests check_73ae437a02ae_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第八条（节选）　各级人民政府及市和区、县统计行政管理部门应当对揭发、检举统计违法行为有功的单位和个人给予奖励。
各级职责
-/
def check_4f213ae6c14b_8 : Rule := ⟨.localLevels, "各级人民政府及市和区、县统计行政管理部门", "对揭发、检举统计违法行为有功的单位和个人给予奖励", false⟩
theorem rule_4f213ae6c14b_8 (xs : List Entry) :
    review check_4f213ae6c14b_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f213ae6c14b_8 x :=
  witness _ _
example : tests check_4f213ae6c14b_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第九条（节选）　乡、镇人民政府和街道办事处应当设置专职统计人员，建立健全统计信息网络。
乡镇和街道职责
-/
def check_4f213ae6c14b_9 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "设置专职统计人员，建立健全统计信息网络", false⟩
theorem rule_4f213ae6c14b_9 (xs : List Entry) :
    review check_4f213ae6c14b_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f213ae6c14b_9 x :=
  witness _ _
example : tests check_4f213ae6c14b_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第十九条（节选）　任何单位和个人不得擅自涂改或者销毁统计原始记录和统计资料。
普遍禁止
-/
def check_4f213ae6c14b_19 : Rule := ⟨.publicActors, "任何单位和个人", "擅自涂改或者销毁统计原始记录和统计资料", true⟩
theorem rule_4f213ae6c14b_19 (xs : List Entry) :
    review check_4f213ae6c14b_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f213ae6c14b_19 x :=
  witness _ _
example : tests check_4f213ae6c14b_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第二十一条（节选）　各级人民政府应当采取措施，逐步实现信息资源共享。
各级职责
-/
def check_4f213ae6c14b_21 : Rule := ⟨.localLevels, "各级人民政府", "采取措施，逐步实现信息资源共享", false⟩
theorem rule_4f213ae6c14b_21 (xs : List Entry) :
    review check_4f213ae6c14b_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f213ae6c14b_21 x :=
  witness _ _
example : tests check_4f213ae6c14b_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市老年人教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66ced0738
原文节选
第四条（节选）　各级人民政府应当统筹本行政区的教育、文化、体育等资源，积极发展老年人学校。
各级职责
-/
def check_6c21e014ad3a_4 : Rule := ⟨.localLevels, "各级人民政府", "统筹本行政区的教育、文化、体育等资源，积极发展老年人学校", false⟩
theorem rule_6c21e014ad3a_4 (xs : List Entry) :
    review check_6c21e014ad3a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c21e014ad3a_4 x :=
  witness _ _
example : tests check_6c21e014ad3a_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市老年人教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c66ced0738
原文节选
第八条（节选）　各级人民政府应当根据本行政区老龄人口对老年人教育发展的需求，逐步增加老年人教育经费，主要用于政府举办的老年人学校。
各级职责
-/
def check_6c21e014ad3a_8 : Rule := ⟨.localLevels, "各级人民政府", "根据本行政区老龄人口对老年人教育发展的需求，逐步增加老年人教育经费，主要用于政府举办的老年人学校", false⟩
theorem rule_6c21e014ad3a_8 (xs : List Entry) :
    review check_6c21e014ad3a_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c21e014ad3a_8 x :=
  witness _ _
example : tests check_6c21e014ad3a_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第四十一条（节选）　各级人民政府应当创造公平就业环境。
各级职责
-/
def check_8b2b9d4ca953_41 : Rule := ⟨.localLevels, "各级人民政府", "创造公平就业环境", false⟩
theorem rule_8b2b9d4ca953_41 (xs : List Entry) :
    review check_8b2b9d4ca953_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8b2b9d4ca953_41 x :=
  witness _ _
example : tests check_8b2b9d4ca953_41 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第十一条（节选）　任何单位和个人不得伪造、假冒、转让肥料登记证或者肥料登记证号。
普遍禁止
-/
def check_f226822ee1b4_11 : Rule := ⟨.publicActors, "任何单位和个人", "伪造、假冒、转让肥料登记证或者肥料登记证号", true⟩
theorem rule_f226822ee1b4_11 (xs : List Entry) :
    review check_f226822ee1b4_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f226822ee1b4_11 x :=
  witness _ _
example : tests check_f226822ee1b4_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第三十四条（节选）　任何单位和个人不得擅自转移、销售或者销毁已被查封、扣押的肥料产品。
普遍禁止
-/
def check_f226822ee1b4_34 : Rule := ⟨.publicActors, "任何单位和个人", "擅自转移、销售或者销毁已被查封、扣押的肥料产品", true⟩
theorem rule_f226822ee1b4_34 (xs : List Entry) :
    review check_f226822ee1b4_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f226822ee1b4_34 x :=
  witness _ _
example : tests check_f226822ee1b4_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第五条（节选）　任何单位和个人都应当履行节约用水的义务。
普遍义务
-/
def check_4d01c3ceb63c_5 : Rule := ⟨.publicActors, "任何单位和个人都", "履行节约用水的义务", false⟩
theorem rule_4d01c3ceb63c_5 (xs : List Entry) :
    review check_4d01c3ceb63c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4d01c3ceb63c_5 x :=
  witness _ _
example : tests check_4d01c3ceb63c_5 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第八条（节选）　居民委员会、村民委员会应当运用多种形式普及节能知识，倡导节能环保的生活方式。
村居委员会职责
-/
def check_bd5974a5473a_8 : Rule := ⟨.committees, "居民委员会、村民委员会", "运用多种形式普及节能知识，倡导节能环保的生活方式", false⟩
theorem rule_bd5974a5473a_8 (xs : List Entry) :
    review check_bd5974a5473a_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd5974a5473a_8 x :=
  witness _ _
example : tests check_bd5974a5473a_8 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第二十六条（节选）　乡镇人民政府、街道办事处应当帮助见义勇为人员家庭解决生产生活中的实际困难。
乡镇和街道职责
-/
def check_43572fc1f7f1_26 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "帮助见义勇为人员家庭解决生产生活中的实际困难", false⟩
theorem rule_43572fc1f7f1_26 (xs : List Entry) :
    review check_43572fc1f7f1_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_43572fc1f7f1_26 x :=
  witness _ _
example : tests check_43572fc1f7f1_26 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
