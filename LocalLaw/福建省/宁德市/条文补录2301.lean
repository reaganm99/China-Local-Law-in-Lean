import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《宁德市三都澳海域环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19baa3cce0cbf
原文节选
第五条（节选）　有关乡（镇）人民政府、街道办事处应当加强做好三都澳海域环境保护相关工作，并指导村（居）委会配合做好三都澳海域环境保护工作。
并列行为核对
-/
def check_a22f20a4fa58_5 : Rule := ⟨"有关乡（镇）人民政府、街道办事处", "加强做好三都澳海域环境保护相关工作", .none, "指导村（居）委会配合做好三都澳海域环境保护工作"⟩
theorem rule_a22f20a4fa58_5 (e : Evidence) :
    review check_a22f20a4fa58_5 e = .met ↔ fulfilled check_a22f20a4fa58_5 e :=
  met_iff check_a22f20a4fa58_5 e
example : tests check_a22f20a4fa58_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第十九条（节选）　向市人民代表大会及其常务委员会提出法规案，应当同时提交法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_be098a8d2e5b_19 : Rule := ⟨"向市人民代表大会及其常务委员会提出法规案，", "同时提交法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_be098a8d2e5b_19 (e : Evidence) :
    review check_be098a8d2e5b_19 e = .met ↔ fulfilled check_be098a8d2e5b_19 e :=
  met_iff check_be098a8d2e5b_19 e
example : tests check_be098a8d2e5b_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175727c2be640a9
原文节选
第二十一条（节选）　街道办事处、乡（镇）人民政府应当在公共场所、街道、住宅区等区域定点设置公共招贴栏，满足公众发布信息需要，并负责日常管理和保洁。
并列行为核对
-/
def check_1afae8ff2aa6_21 : Rule := ⟨"街道办事处、乡（镇）人民政府", "在公共场所、街道、住宅区等区域定点设置公共招贴栏，满足公众发布信息需要", .none, "负责日常管理和保洁"⟩
theorem rule_1afae8ff2aa6_21 (e : Evidence) :
    review check_1afae8ff2aa6_21 e = .met ↔ fulfilled check_1afae8ff2aa6_21 e :=
  met_iff check_1afae8ff2aa6_21 e
example : tests check_1afae8ff2aa6_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第七条（节选）　编制幼儿园布局专项规划，应当根据国民经济与社会发展规划纲要、教育事业发展规划、土地利用总体规划和城乡规划，并统筹考虑本行政区域幼儿园现状和学龄前儿童数量、分布、增长趋势，
并列行为核对
-/
def check_aa29410bbfca_7 : Rule := ⟨"编制幼儿园布局专项规划，", "根据国民经济与社会发展规划纲要、教育事业发展规划、土地利用总体规划和城乡规划", .none, "统筹考虑本行政区域幼儿园现状和学龄前儿童数量、分布、增长趋势"⟩
theorem rule_aa29410bbfca_7 (e : Evidence) :
    review check_aa29410bbfca_7 e = .met ↔ fulfilled check_aa29410bbfca_7 e :=
  met_iff check_aa29410bbfca_7 e
example : tests check_aa29410bbfca_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁德市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3714717a4029
原文节选
第九条（节选）　编制户外广告设置专项规划、户外广告和招牌设置导则，应当向社会公示，并采取听证会、论证会等形式听取相关行业组织、有关专家和社会公众的意见。
并列行为核对
-/
def check_8469af3207e6_9 : Rule := ⟨"编制户外广告设置专项规划、户外广告和招牌设置导则，", "向社会公示", .none, "采取听证会、论证会等形式听取相关行业组织、有关专家和社会公众的意见"⟩
theorem rule_8469af3207e6_9 (e : Evidence) :
    review check_8469af3207e6_9 e = .met ↔ fulfilled check_8469af3207e6_9 e :=
  met_iff check_8469af3207e6_9 e
example : tests check_8469af3207e6_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第十八条（节选）　新建、改建、扩建的公共建筑、商业街区、旅游区、劳动密集型厂区等，应当配建、增建电动自行车集中停放场所和集中充电等配套设施，并做到与主体工程同步规划、同步设计、同步建设、同步验收、同步投入使用。
并列行为核对
-/
def check_1663955cf742_18 : Rule := ⟨"新建、改建、扩建的公共建筑、商业街区、旅游区、劳动密集型厂区等，", "配建、增建电动自行车集中停放场所和集中充电等配套设施", .none, "做到与主体工程同步规划、同步设计、同步建设、同步验收、同步投入使用"⟩
theorem rule_1663955cf742_18 (e : Evidence) :
    review check_1663955cf742_18 e = .met ↔ fulfilled check_1663955cf742_18 e :=
  met_iff check_1663955cf742_18 e
example : tests check_1663955cf742_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第二十一条（节选）　本市各级人民政府及有关部门应当对矛盾纠纷多元化解工作所需经费给予必要的支持和保障，并纳入财政预算，
并列行为核对
-/
def check_cc412dd96e5b_21 : Rule := ⟨"本市各级人民政府及有关部门", "对矛盾纠纷多元化解工作所需经费给予必要的支持和保障", .none, "纳入财政预算"⟩
theorem rule_cc412dd96e5b_21 (e : Evidence) :
    review check_cc412dd96e5b_21 e = .met ↔ fulfilled check_cc412dd96e5b_21 e :=
  met_iff check_cc412dd96e5b_21 e
example : tests check_cc412dd96e5b_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第十三条（节选）　市、县（市、区）人民政府应当根据区域发展规划，将水质良好、水量稳定的水库、重要河道、湖泊作为备用饮用水水源地，同时规划建设应急、备用饮用水水源地，并逐步配套相应的供水管网和其他相关设施，
并列行为核对
-/
def check_d7fa16089cf9_13 : Rule := ⟨"市、县（市、区）人民政府", "根据区域发展规划，将水质良好、水量稳定的水库、重要河道、湖泊作为备用饮用水水源地，同时规划建设应急、备用饮用水水源地", .none, "逐步配套相应的供水管网和其他相关设施"⟩
theorem rule_d7fa16089cf9_13 (e : Evidence) :
    review check_d7fa16089cf9_13 e = .met ↔ fulfilled check_d7fa16089cf9_13 e :=
  met_iff check_d7fa16089cf9_13 e
example : tests check_d7fa16089cf9_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
