import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第二十条（节选）　施工单位对工程施工质量和安全生产负责，履行下列工程质量和安全生产职责：（一）建立安全生产风险管控制度，开展施工安全专项风险评估，按照规范编制并落实施工组织设计；对危险性较大的分部分项工程，按照规范编制并落实安全专项施工方案；（二）在工程开工前和分部分项工程施工前进行安全生产条件自查，并将工程开工前和危险性较大的分部分项工程施工前的安全生产条件自查合格报告报监理单位；
按引导语核对前两项义务
-/
def check_a0174035763a_20 : Rule :=
  ⟨"施工单位对工程施工质量和安全生产负责，履行下列工程质量和安全生产职责", .must, "建立安全生产风险管控制度，开展施工安全专项风险评估，按照规范编制并落实施工组织设计；对危险性较大的分部分项工程，按照规范编制并落实安全专项施工方案", "在工程开工前和分部分项工程施工前进行安全生产条件自查，并将工程开工前和危险性较大的分部分项工程施工前的安全生产条件自查合格报告报监理单位"⟩
theorem rule_a0174035763a_20 (e : Evidence) (i : Position) :
    review check_a0174035763a_20 e i = .fulfilled ↔
    e.applies check_a0174035763a_20 i (words check_a0174035763a_20 i) = .yes ∧
    e.fact check_a0174035763a_20 i (words check_a0174035763a_20 i) = .yes :=
  positive_iff check_a0174035763a_20 e i
example : tests check_a0174035763a_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第二十二条（节选）　监理单位根据独立、客观、公正原则，对所监理的工程履行下列工程质量和安全生产监理职责：（一）审查施工安全专项风险评估报告、施工组织设计、危险性较大的分部分项工程的安全专项施工方案、工程开工报告，核查工程开工前和危险性较大的分部分项工程施工前的安全生产条件，对不符合监理规范规定或者合同约定的，不得签字确认；（二）检查施工单位的质量和安全生产保障措施落实情况，核查施工单位主要管理人员和关键设备到位情况，核查相关从业人员依法应当取得的执业资格证书或者考核合格证书，核查相关设备的合格证书、检验检测报告或者验收报告；
按引导语核对前两项的归属
-/
def check_a0174035763a_22 : Rule :=
  ⟨"监理单位根据独立、客观、公正原则，对所监理的工程履行下列工程质量和安全生产监理职责", .member, "审查施工安全专项风险评估报告、施工组织设计、危险性较大的分部分项工程的安全专项施工方案、工程开工报告，核查工程开工前和危险性较大的分部分项工程施工前的安全生产条件，对不符合监理规范规定或者合同约定的，不得签字确认", "检查施工单位的质量和安全生产保障措施落实情况，核查施工单位主要管理人员和关键设备到位情况，核查相关从业人员依法应当取得的执业资格证书或者考核合格证书，核查相关设备的合格证书、检验检测报告或者验收报告"⟩
theorem rule_a0174035763a_22 (e : Evidence) (i : Position) :
    review check_a0174035763a_22 e i = .listed ↔
    e.applies check_a0174035763a_22 i (words check_a0174035763a_22 i) = .yes ∧
    e.fact check_a0174035763a_22 i (words check_a0174035763a_22 i) = .yes :=
  positive_iff check_a0174035763a_22 e i
example : tests check_a0174035763a_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省交通建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017688904ab2157e
原文节选
第三十九条（节选）　本条例中下列用语的含义：（一）公路工程，是指公路的路基和路面工程、桥梁工程、隧道工程以及公路沿线附属设施工程。（二）水运工程，是指港口工程、航道工程、修造船厂水工建筑物工程以及相关的附属设施工程。
按引导语核对前两项的归属
-/
def check_a0174035763a_39 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "公路工程，是指公路的路基和路面工程、桥梁工程、隧道工程以及公路沿线附属设施工程", "水运工程，是指港口工程、航道工程、修造船厂水工建筑物工程以及相关的附属设施工程"⟩
theorem rule_a0174035763a_39 (e : Evidence) (i : Position) :
    review check_a0174035763a_39 e i = .listed ↔
    e.applies check_a0174035763a_39 i (words check_a0174035763a_39 i) = .yes ∧
    e.fact check_a0174035763a_39 i (words check_a0174035763a_39 i) = .yes :=
  positive_iff check_a0174035763a_39 e i
example : tests check_a0174035763a_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第八条（节选）　禁止生产、销售下列产品：（一）《产品质量法》等有关产品质量的法律、行政法规禁止生产、销售的产品；（二）不符合保障人体健康和人身、财产安全的地方标准的产品；
按引导语核对前两项禁止事项
-/
def check_1987789056d3_8 : Rule :=
  ⟨"禁止生产、销售下列产品", .ban, "《产品质量法》等有关产品质量的法律、行政法规禁止生产、销售的产品", "不符合保障人体健康和人身、财产安全的地方标准的产品"⟩
theorem rule_1987789056d3_8 (e : Evidence) (i : Position) :
    review check_1987789056d3_8 e i = .prohibited ↔
    e.applies check_1987789056d3_8 i (words check_1987789056d3_8 i) = .yes ∧
    e.fact check_1987789056d3_8 i (words check_1987789056d3_8 i) = .yes :=
  positive_iff check_1987789056d3_8 e i
example : tests check_1987789056d3_8 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第二十条（节选）　检验、判定产品质量的依据是：（一）国家标准、行业标准、地方标准和经依法备案的企业标准；（二）产品标识、产品说明中明示的内容或者以实物样品等方式表明的质量状况；
按引导语核对前两项的归属
-/
def check_1987789056d3_20 : Rule :=
  ⟨"检验、判定产品质量的依据是", .member, "国家标准、行业标准、地方标准和经依法备案的企业标准", "产品标识、产品说明中明示的内容或者以实物样品等方式表明的质量状况"⟩
theorem rule_1987789056d3_20 (e : Evidence) (i : Position) :
    review check_1987789056d3_20 e i = .listed ↔
    e.applies check_1987789056d3_20 i (words check_1987789056d3_20 i) = .yes ∧
    e.fact check_1987789056d3_20 i (words check_1987789056d3_20 i) = .yes :=
  positive_iff check_1987789056d3_20 e i
example : tests check_1987789056d3_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第四十条（节选）　质量技术监督部门、工商行政管理部门及其工作人员违反本条例规定有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：（一）违反规定发布公告、公告失实或者向新闻媒体提供失实信息的；（二）违反规定采取查封、扣押措施或者不及时解除查封、扣押措施的；
按引导语核对前两项的归属
-/
def check_1987789056d3_40 : Rule :=
  ⟨"质量技术监督部门、工商行政管理部门及其工作人员违反本条例规定有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分", .member, "违反规定发布公告、公告失实或者向新闻媒体提供失实信息的", "违反规定采取查封、扣押措施或者不及时解除查封、扣押措施的"⟩
theorem rule_1987789056d3_40 (e : Evidence) (i : Position) :
    review check_1987789056d3_40 e i = .listed ↔
    e.applies check_1987789056d3_40 i (words check_1987789056d3_40 i) = .yes ∧
    e.fact check_1987789056d3_40 i (words check_1987789056d3_40 i) = .yes :=
  positive_iff check_1987789056d3_40 e i
example : tests check_1987789056d3_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第四条（节选）　国家权力机关中的下列人员，由省人大常委会任免：（一）在省人大常委会主任因为健康情况不能工作或者缺位时，由省人大常委会在副主任中推选一人代理主任的职务，直到主任恢复健康或者省人民代表大会选出新的主任为止；（二）在省人民代表大会闭会期间，根据省人大常委会主任会议提名，任免省人大专门委员会的个别副主任委员和部分委员；
按引导语核对前两项的归属
-/
def check_17a953c60732_4 : Rule :=
  ⟨"国家权力机关中的下列人员，由省人大常委会任免", .member, "在省人大常委会主任因为健康情况不能工作或者缺位时，由省人大常委会在副主任中推选一人代理主任的职务，直到主任恢复健康或者省人民代表大会选出新的主任为止", "在省人民代表大会闭会期间，根据省人大常委会主任会议提名，任免省人大专门委员会的个别副主任委员和部分委员"⟩
theorem rule_17a953c60732_4 (e : Evidence) (i : Position) :
    review check_17a953c60732_4 e i = .listed ↔
    e.applies check_17a953c60732_4 i (words check_17a953c60732_4 i) = .yes ∧
    e.fact check_17a953c60732_4 i (words check_17a953c60732_4 i) = .yes :=
  positive_iff check_17a953c60732_4 e i
example : tests check_17a953c60732_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45ee83476
原文节选
第三十三条（节选）　县级以上地方总工会发现企业有下列侵犯职工民主管理权利情形之一的，可以发出整改意见书，要求企业予以纠正；对拒不改正的，可以向同级人力资源和社会保障主管部门提出劳动法律监督处理建议书：（一）不按规定建立企业民主管理制度的；（二）不提交应当提交职工代表大会审议、通过、决定的事项的；
按引导语核对前两项的归属
-/
def check_4bce3ffa604a_33 : Rule :=
  ⟨"县级以上地方总工会发现企业有下列侵犯职工民主管理权利情形之一的，可以发出整改意见书，要求企业予以纠正；对拒不改正的，可以向同级人力资源和社会保障主管部门提出劳动法律监督处理建议书", .member, "不按规定建立企业民主管理制度的", "不提交应当提交职工代表大会审议、通过、决定的事项的"⟩
theorem rule_4bce3ffa604a_33 (e : Evidence) (i : Position) :
    review check_4bce3ffa604a_33 e i = .listed ↔
    e.applies check_4bce3ffa604a_33 i (words check_4bce3ffa604a_33 i) = .yes ∧
    e.fact check_4bce3ffa604a_33 i (words check_4bce3ffa604a_33 i) = .yes :=
  positive_iff check_4bce3ffa604a_33 e i
example : tests check_4bce3ffa604a_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省公共信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295b9f6c31
原文节选
第十一条（节选）　信息主体的下列信息应当作为不良信息记入其信用档案：（一）以欺骗、贿赂等不正当手段取得行政许可、行政确认、行政给付、行政奖励的信息；（二）在法定期限内未提起行政复议、行政诉讼，或者经行政复议、行政诉讼最终维持原决定的行政处罚信息，但适用简易程序作出的除外；
按引导语核对前两项的归属
-/
def check_9254a041d75b_11 : Rule :=
  ⟨"信息主体的下列信息应当作为不良信息记入其信用档案", .member, "以欺骗、贿赂等不正当手段取得行政许可、行政确认、行政给付、行政奖励的信息", "在法定期限内未提起行政复议、行政诉讼，或者经行政复议、行政诉讼最终维持原决定的行政处罚信息，但适用简易程序作出的除外"⟩
theorem rule_9254a041d75b_11 (e : Evidence) (i : Position) :
    review check_9254a041d75b_11 e i = .listed ↔
    e.applies check_9254a041d75b_11 i (words check_9254a041d75b_11 i) = .yes ∧
    e.fact check_9254a041d75b_11 i (words check_9254a041d75b_11 i) = .yes :=
  positive_iff check_9254a041d75b_11 e i
example : tests check_9254a041d75b_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第二十条（节选）　勤务辅警在人民警察带领下可以协助从事下列工作：（一）维护案（事）件现场秩序，保护案（事）件现场；（二）处置突发性、群体性事件；
按引导语核对前两项的归属
-/
def check_27ae4f0e088d_20 : Rule :=
  ⟨"勤务辅警在人民警察带领下可以协助从事下列工作", .member, "维护案（事）件现场秩序，保护案（事）件现场", "处置突发性、群体性事件"⟩
theorem rule_27ae4f0e088d_20 (e : Evidence) (i : Position) :
    review check_27ae4f0e088d_20 e i = .listed ↔
    e.applies check_27ae4f0e088d_20 i (words check_27ae4f0e088d_20 i) = .yes ∧
    e.fact check_27ae4f0e088d_20 i (words check_27ae4f0e088d_20 i) = .yes :=
  positive_iff check_27ae4f0e088d_20 e i
example : tests check_27ae4f0e088d_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第二十一条（节选）　文职辅警可以协助从事下列公安机关非执法岗位相关工作：（一）文书助理、档案管理、接线查询、窗口服务、证件办理、信息采集与录入等行政管理工作；（二）心理咨询、医疗、翻译、计算机网络维护、软件研发、通讯保障、现场勘查、检验鉴定等技术支持工作；
按引导语核对前两项的归属
-/
def check_27ae4f0e088d_21 : Rule :=
  ⟨"文职辅警可以协助从事下列公安机关非执法岗位相关工作", .member, "文书助理、档案管理、接线查询、窗口服务、证件办理、信息采集与录入等行政管理工作", "心理咨询、医疗、翻译、计算机网络维护、软件研发、通讯保障、现场勘查、检验鉴定等技术支持工作"⟩
theorem rule_27ae4f0e088d_21 (e : Evidence) (i : Position) :
    review check_27ae4f0e088d_21 e i = .listed ↔
    e.applies check_27ae4f0e088d_21 i (words check_27ae4f0e088d_21 i) = .yes ∧
    e.fact check_27ae4f0e088d_21 i (words check_27ae4f0e088d_21 i) = .yes :=
  positive_iff check_27ae4f0e088d_21 e i
example : tests check_27ae4f0e088d_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第二十六条（节选）　在历史文化名城、街区、名镇、名村保护范围内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_40b7dda35bc5_26 : Rule :=
  ⟨"在历史文化名城、街区、名镇、名村保护范围内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_40b7dda35bc5_26 (e : Evidence) (i : Position) :
    review check_40b7dda35bc5_26 e i = .prohibited ↔
    e.applies check_40b7dda35bc5_26 i (words check_40b7dda35bc5_26 i) = .yes ∧
    e.fact check_40b7dda35bc5_26 i (words check_40b7dda35bc5_26 i) = .yes :=
  positive_iff check_40b7dda35bc5_26 e i
example : tests check_40b7dda35bc5_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第二十七条（节选）　下列人员按以下规定登记：（一）机关、团体、企业事业单位的人员，在单位所在选区登记；（二）驻在城市市区的县人民政府及其所属的机关、团体、企业事业单位的人员，只参加县人民代表大会代表的选举，在县选举委员会划分的选区登记；
按引导语核对前两项的归属
-/
def check_9ec180083ac7_27 : Rule :=
  ⟨"下列人员按以下规定登记", .member, "机关、团体、企业事业单位的人员，在单位所在选区登记", "驻在城市市区的县人民政府及其所属的机关、团体、企业事业单位的人员，只参加县人民代表大会代表的选举，在县选举委员会划分的选区登记"⟩
theorem rule_9ec180083ac7_27 (e : Evidence) (i : Position) :
    review check_9ec180083ac7_27 e i = .listed ↔
    e.applies check_9ec180083ac7_27 i (words check_9ec180083ac7_27 i) = .yes ∧
    e.fact check_9ec180083ac7_27 i (words check_9ec180083ac7_27 i) = .yes :=
  positive_iff check_9ec180083ac7_27 e i
example : tests check_9ec180083ac7_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省可再生能源开发利用促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d8ae41e01d10
原文节选
第四十条（节选）　本条例下列用语的含义：（一）生物质能，是指利用自然界的植物、粪便以及城乡有机废物转化成的能源。（二）生物液体燃料，是指利用生物质资源生产的甲醇、乙醇和生物柴油等液体燃料。
按引导语核对前两项的归属
-/
def check_b1a3141355f3_40 : Rule :=
  ⟨"本条例下列用语的含义", .member, "生物质能，是指利用自然界的植物、粪便以及城乡有机废物转化成的能源", "生物液体燃料，是指利用生物质资源生产的甲醇、乙醇和生物柴油等液体燃料"⟩
theorem rule_b1a3141355f3_40 (e : Evidence) (i : Position) :
    review check_b1a3141355f3_40 e i = .listed ↔
    e.applies check_b1a3141355f3_40 i (words check_b1a3141355f3_40 i) = .yes ∧
    e.fact check_b1a3141355f3_40 i (words check_b1a3141355f3_40 i) = .yes :=
  positive_iff check_b1a3141355f3_40 e i
example : tests check_b1a3141355f3_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f53a1c3563
原文节选
第四十八条（节选）　司法鉴定机构或者司法鉴定人有下列情形之一的，由省司法行政部门给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，撤销登记：（一）因严重不负责任造成当事人合法权益重大损失的；（二）提供虚假证明文件或者采取其他欺诈手段，骗取登记的；
按引导语核对前两项的归属
-/
def check_e4ea9ff0f7c0_48 : Rule :=
  ⟨"司法鉴定机构或者司法鉴定人有下列情形之一的，由省司法行政部门给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，撤销登记", .member, "因严重不负责任造成当事人合法权益重大损失的", "提供虚假证明文件或者采取其他欺诈手段，骗取登记的"⟩
theorem rule_e4ea9ff0f7c0_48 (e : Evidence) (i : Position) :
    review check_e4ea9ff0f7c0_48 e i = .listed ↔
    e.applies check_e4ea9ff0f7c0_48 i (words check_e4ea9ff0f7c0_48 i) = .yes ∧
    e.fact check_e4ea9ff0f7c0_48 i (words check_e4ea9ff0f7c0_48 i) = .yes :=
  positive_iff check_e4ea9ff0f7c0_48 e i
example : tests check_e4ea9ff0f7c0_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928dd3b0f91bac
原文节选
第十三条（节选）　国土空间总体规划分为省、设区的市、县（市）、乡镇四级，一般以行政区域为编制范围，规划期限一般为十五年，主要包括下列内容：（一）国民经济和社会发展规划纲要、国家和省重大战略实施的空间保障方案；（二）农业、生态、城镇等主体功能空间总体格局，各类用途分区以及约束性指标、用途准入和退出等管制要求，村庄发展管控方向分类、村庄建设边界范围；
按引导语核对前两项的归属
-/
def check_60cad60d0f0b_13 : Rule :=
  ⟨"国土空间总体规划分为省、设区的市、县（市）、乡镇四级，一般以行政区域为编制范围，规划期限一般为十五年，主要包括下列内容", .member, "国民经济和社会发展规划纲要、国家和省重大战略实施的空间保障方案", "农业、生态、城镇等主体功能空间总体格局，各类用途分区以及约束性指标、用途准入和退出等管制要求，村庄发展管控方向分类、村庄建设边界范围"⟩
theorem rule_60cad60d0f0b_13 (e : Evidence) (i : Position) :
    review check_60cad60d0f0b_13 e i = .listed ↔
    e.applies check_60cad60d0f0b_13 i (words check_60cad60d0f0b_13 i) = .yes ∧
    e.fact check_60cad60d0f0b_13 i (words check_60cad60d0f0b_13 i) = .yes :=
  positive_iff check_60cad60d0f0b_13 e i
example : tests check_60cad60d0f0b_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第五十二条（节选）　本办法下列用语的含义：（一）节能监察，是指节能主管部门依法对用能单位执行节能法律、法规、规章和节能标准的情况进行监督检查，督促用能单位加强节能管理、提高能源利用效率，并对违法用能行为依法予以查处的活动。（二）民用建筑，是指居住建筑、国家机关办公建筑和商业、服务业、教育、卫生等其他公共建筑。
按引导语核对前两项的归属
-/
def check_c8c53797ea94_52 : Rule :=
  ⟨"本办法下列用语的含义", .member, "节能监察，是指节能主管部门依法对用能单位执行节能法律、法规、规章和节能标准的情况进行监督检查，督促用能单位加强节能管理、提高能源利用效率，并对违法用能行为依法予以查处的活动", "民用建筑，是指居住建筑、国家机关办公建筑和商业、服务业、教育、卫生等其他公共建筑"⟩
theorem rule_c8c53797ea94_52 (e : Evidence) (i : Position) :
    review check_c8c53797ea94_52 e i = .listed ↔
    e.applies check_c8c53797ea94_52 i (words check_c8c53797ea94_52 i) = .yes ∧
    e.fact check_c8c53797ea94_52 i (words check_c8c53797ea94_52 i) = .yes :=
  positive_iff check_c8c53797ea94_52 e i
example : tests check_c8c53797ea94_52 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第四十一条（节选）　机动车行驶时变更车道应当提前开启转向灯，并遵守下列规定：（一）不得一次性变更两条以上机动车道，但符合交通信号要求的除外；（二）左右两侧车道的机动车向中间车道变更时，左侧车道的机动车让右侧车道的机动车先予变更。
按引导语核对前两项的归属
-/
def check_8466f6c8c5a3_41 : Rule :=
  ⟨"机动车行驶时变更车道应当提前开启转向灯，并遵守下列规定", .member, "不得一次性变更两条以上机动车道，但符合交通信号要求的除外", "左右两侧车道的机动车向中间车道变更时，左侧车道的机动车让右侧车道的机动车先予变更"⟩
theorem rule_8466f6c8c5a3_41 (e : Evidence) (i : Position) :
    review check_8466f6c8c5a3_41 e i = .listed ↔
    e.applies check_8466f6c8c5a3_41 i (words check_8466f6c8c5a3_41 i) = .yes ∧
    e.fact check_8466f6c8c5a3_41 i (words check_8466f6c8c5a3_41 i) = .yes :=
  positive_iff check_8466f6c8c5a3_41 e i
example : tests check_8466f6c8c5a3_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第四十四条（节选）　下列机动车在道路上行驶的速度，应当遵守以下规定：（一）手扶拖拉机最高时速为二十公里，其他拖拉机最高时速为四十公里；（二）三轮汽车、轮式专用机械车、轻便摩托车最高时速为四十公里；
按引导语核对前两项的归属
-/
def check_8466f6c8c5a3_44 : Rule :=
  ⟨"下列机动车在道路上行驶的速度，应当遵守以下规定", .member, "手扶拖拉机最高时速为二十公里，其他拖拉机最高时速为四十公里", "三轮汽车、轮式专用机械车、轻便摩托车最高时速为四十公里"⟩
theorem rule_8466f6c8c5a3_44 (e : Evidence) (i : Position) :
    review check_8466f6c8c5a3_44 e i = .listed ↔
    e.applies check_8466f6c8c5a3_44 i (words check_8466f6c8c5a3_44 i) = .yes ∧
    e.fact check_8466f6c8c5a3_44 i (words check_8466f6c8c5a3_44 i) = .yes :=
  positive_iff check_8466f6c8c5a3_44 e i
example : tests check_8466f6c8c5a3_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第七十四条（节选）　机动车驾驶人有下列情形之一的，处五十元罚款，属于机动车所有人或者管理人责任的，处罚所有人或者管理人：（一）不按规定戴安全头盔的；（二）不按规定使用安全带的；
按引导语核对前两项的归属
-/
def check_8466f6c8c5a3_74 : Rule :=
  ⟨"机动车驾驶人有下列情形之一的，处五十元罚款，属于机动车所有人或者管理人责任的，处罚所有人或者管理人", .member, "不按规定戴安全头盔的", "不按规定使用安全带的"⟩
theorem rule_8466f6c8c5a3_74 (e : Evidence) (i : Position) :
    review check_8466f6c8c5a3_74 e i = .listed ↔
    e.applies check_8466f6c8c5a3_74 i (words check_8466f6c8c5a3_74 i) = .yes ∧
    e.fact check_8466f6c8c5a3_74 i (words check_8466f6c8c5a3_74 i) = .yes :=
  positive_iff check_8466f6c8c5a3_74 e i
example : tests check_8466f6c8c5a3_74 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第七十七条（节选）　机动车驾驶人有下列情形之一的，处二百元罚款，属于机动车所有人或者管理人责任的，处罚所有人或者管理人：（一）不按交通警察指挥通行的；（二）逆向行驶的；
按引导语核对前两项的归属
-/
def check_8466f6c8c5a3_77 : Rule :=
  ⟨"机动车驾驶人有下列情形之一的，处二百元罚款，属于机动车所有人或者管理人责任的，处罚所有人或者管理人", .member, "不按交通警察指挥通行的", "逆向行驶的"⟩
theorem rule_8466f6c8c5a3_77 (e : Evidence) (i : Position) :
    review check_8466f6c8c5a3_77 e i = .listed ↔
    e.applies check_8466f6c8c5a3_77 i (words check_8466f6c8c5a3_77 i) = .yes ∧
    e.fact check_8466f6c8c5a3_77 i (words check_8466f6c8c5a3_77 i) = .yes :=
  positive_iff check_8466f6c8c5a3_77 e i
example : tests check_8466f6c8c5a3_77 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第八十条（节选）　机动车驾驶人驾驶货运机动车违反规定载客的，按以下标准处以罚款：（一）载客人数五人以下的，处五百元罚款；（二）载客人数六人以上十人以下的，处一千元罚款；
按引导语核对前两项的归属
-/
def check_8466f6c8c5a3_80 : Rule :=
  ⟨"机动车驾驶人驾驶货运机动车违反规定载客的，按以下标准处以罚款", .member, "载客人数五人以下的，处五百元罚款", "载客人数六人以上十人以下的，处一千元罚款"⟩
theorem rule_8466f6c8c5a3_80 (e : Evidence) (i : Position) :
    review check_8466f6c8c5a3_80 e i = .listed ↔
    e.applies check_8466f6c8c5a3_80 i (words check_8466f6c8c5a3_80 i) = .yes ∧
    e.fact check_8466f6c8c5a3_80 i (words check_8466f6c8c5a3_80 i) = .yes :=
  positive_iff check_8466f6c8c5a3_80 e i
example : tests check_8466f6c8c5a3_80 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第八十一条（节选）　机动车驾驶人驾驶货运机动车载物超过行驶证上核定载质量的，按以下标准处以罚款：（一）超过核定载质量未达百分之三十的，处二百元罚款；（二）超过核定载质量百分之三十以上未达百分之一百的，处五百元罚款；
按引导语核对前两项的归属
-/
def check_8466f6c8c5a3_81 : Rule :=
  ⟨"机动车驾驶人驾驶货运机动车载物超过行驶证上核定载质量的，按以下标准处以罚款", .member, "超过核定载质量未达百分之三十的，处二百元罚款", "超过核定载质量百分之三十以上未达百分之一百的，处五百元罚款"⟩
theorem rule_8466f6c8c5a3_81 (e : Evidence) (i : Position) :
    review check_8466f6c8c5a3_81 e i = .listed ↔
    e.applies check_8466f6c8c5a3_81 i (words check_8466f6c8c5a3_81 i) = .yes ∧
    e.fact check_8466f6c8c5a3_81 i (words check_8466f6c8c5a3_81 i) = .yes :=
  positive_iff check_8466f6c8c5a3_81 e i
example : tests check_8466f6c8c5a3_81 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第九十条（节选）　公安机关交通管理部门及其交通警察有下列情形之一的，对负有直接责任的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反规定的条件、程序作出审批决定或者发放牌证、许可证的；（二）发生有重大伤亡和有重大影响的交通事故后，故意隐瞒不报或者拖延报告的；
按引导语核对前两项的归属
-/
def check_8466f6c8c5a3_90 : Rule :=
  ⟨"公安机关交通管理部门及其交通警察有下列情形之一的，对负有直接责任的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "违反规定的条件、程序作出审批决定或者发放牌证、许可证的", "发生有重大伤亡和有重大影响的交通事故后，故意隐瞒不报或者拖延报告的"⟩
theorem rule_8466f6c8c5a3_90 (e : Evidence) (i : Position) :
    review check_8466f6c8c5a3_90 e i = .listed ↔
    e.applies check_8466f6c8c5a3_90 i (words check_8466f6c8c5a3_90 i) = .yes ∧
    e.fact check_8466f6c8c5a3_90 i (words check_8466f6c8c5a3_90 i) = .yes :=
  positive_iff check_8466f6c8c5a3_90 e i
example : tests check_8466f6c8c5a3_90 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第四条（节选）　平安建设的主要任务包括：（一）维护国家政治安全；（二）防范和化解重点领域风险；
按引导语核对前两项义务
-/
def check_444d655d7443_4 : Rule :=
  ⟨"平安建设的主要任务包括", .must, "维护国家政治安全", "防范和化解重点领域风险"⟩
theorem rule_444d655d7443_4 (e : Evidence) (i : Position) :
    review check_444d655d7443_4 e i = .fulfilled ↔
    e.applies check_444d655d7443_4 i (words check_444d655d7443_4 i) = .yes ∧
    e.fact check_444d655d7443_4 i (words check_444d655d7443_4 i) = .yes :=
  positive_iff check_444d655d7443_4 e i
example : tests check_444d655d7443_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第三十二条（节选）　广告主有下列行为之一的，由市场监督管理部门责令停止发布广告，责令在相应范围内消除影响，处广告费用一倍以上三倍以下罚款，广告费用无法计算或者明显偏低的，处十万元以上二十万元以下罚款；情节严重的，处广告费用三倍以上五倍以下罚款，广告费用无法计算或者明显偏低的，处二十万元以上一百万元以下罚款：（一）违反本条例第十条规定发布食品广告的；（二）违反本条例第十一条规定发布化妆品广告、美容广告的；
按引导语核对前两项的归属
-/
def check_f88a3c505d39_32 : Rule :=
  ⟨"广告主有下列行为之一的，由市场监督管理部门责令停止发布广告，责令在相应范围内消除影响，处广告费用一倍以上三倍以下罚款，广告费用无法计算或者明显偏低的，处十万元以上二十万元以下罚款；情节严重的，处广告费用三倍以上五倍以下罚款，广告费用无法计算或者明显偏低的，处二十万元以上一百万元以下罚款", .member, "违反本条例第十条规定发布食品广告的", "违反本条例第十一条规定发布化妆品广告、美容广告的"⟩
theorem rule_f88a3c505d39_32 (e : Evidence) (i : Position) :
    review check_f88a3c505d39_32 e i = .listed ↔
    e.applies check_f88a3c505d39_32 i (words check_f88a3c505d39_32 i) = .yes ∧
    e.fact check_f88a3c505d39_32 i (words check_f88a3c505d39_32 i) = .yes :=
  positive_iff check_f88a3c505d39_32 e i
example : tests check_f88a3c505d39_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第十九条（节选）　广播电视台（站）不得播放有下列内容的节目：（一）危害国家统一、主权、领土完整或者损害国家利益的；（二）危害民族团结或者损害民族尊严的；
按引导语核对前两项禁止事项
-/
def check_572cf33c114c_19 : Rule :=
  ⟨"广播电视台（站）不得播放有下列内容的节目", .ban, "危害国家统一、主权、领土完整或者损害国家利益的", "危害民族团结或者损害民族尊严的"⟩
theorem rule_572cf33c114c_19 (e : Evidence) (i : Position) :
    review check_572cf33c114c_19 e i = .prohibited ↔
    e.applies check_572cf33c114c_19 i (words check_572cf33c114c_19 i) = .yes ∧
    e.fact check_572cf33c114c_19 i (words check_572cf33c114c_19 i) = .yes :=
  positive_iff check_572cf33c114c_19 e i
example : tests check_572cf33c114c_19 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第四十一条（节选）　本条例下列用语的含义：（一）松材线虫病发生区，是指以县级行政区域为单位，由省级以上林业行政主管部门鉴定确认发生松材线虫病的地区。（二）松材线虫病重点预防区，是指经省人民政府批准公布的易发生松材线虫病，需要特别保护的世界自然文化遗产、国家级重点风景名胜区和有特殊意义的重点生态区域。
按引导语核对前两项的归属
-/
def check_8c7969bfd8c5_41 : Rule :=
  ⟨"本条例下列用语的含义", .member, "松材线虫病发生区，是指以县级行政区域为单位，由省级以上林业行政主管部门鉴定确认发生松材线虫病的地区", "松材线虫病重点预防区，是指经省人民政府批准公布的易发生松材线虫病，需要特别保护的世界自然文化遗产、国家级重点风景名胜区和有特殊意义的重点生态区域"⟩
theorem rule_8c7969bfd8c5_41 (e : Evidence) (i : Position) :
    review check_8c7969bfd8c5_41 e i = .listed ↔
    e.applies check_8c7969bfd8c5_41 i (words check_8c7969bfd8c5_41 i) = .yes ∧
    e.fact check_8c7969bfd8c5_41 i (words check_8c7969bfd8c5_41 i) = .yes :=
  positive_iff check_8c7969bfd8c5_41 e i
example : tests check_8c7969bfd8c5_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第八条（节选）　各级森林消防指挥部（所）组织、指挥和协调本行政区域内森林消防工作，主要职责是：（一）贯彻执行并监督森林消防法律、法规、规章和相关措施的实施；（二）组织开展森林消防宣传和教育；
按引导语核对前两项义务
-/
def check_d5c92af4539d_8 : Rule :=
  ⟨"各级森林消防指挥部（所）组织、指挥和协调本行政区域内森林消防工作，主要职责是", .must, "贯彻执行并监督森林消防法律、法规、规章和相关措施的实施", "组织开展森林消防宣传和教育"⟩
theorem rule_d5c92af4539d_8 (e : Evidence) (i : Position) :
    review check_d5c92af4539d_8 e i = .fulfilled ↔
    e.applies check_d5c92af4539d_8 i (words check_d5c92af4539d_8 i) = .yes ∧
    e.fact check_d5c92af4539d_8 i (words check_d5c92af4539d_8 i) = .yes :=
  positive_iff check_d5c92af4539d_8 e i
example : tests check_d5c92af4539d_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第十三条（节选）　除法律、法规和国家另有规定外，政府采购的采购人、采购代理机构以及依法必须进行招标项目的招标人，不得实施下列行为：（一）限定供应商、投标人的所有制形式、组织形式或者股权结构；（二）以在本地登记、注册或者设立分支机构等作为参与政府采购、投标活动的资格条件；
按引导语核对前两项的归属
-/
def check_e1daa62f07b2_13 : Rule :=
  ⟨"除法律、法规和国家另有规定外，政府采购的采购人、采购代理机构以及依法必须进行招标项目的招标人，不得实施下列行为", .member, "限定供应商、投标人的所有制形式、组织形式或者股权结构", "以在本地登记、注册或者设立分支机构等作为参与政府采购、投标活动的资格条件"⟩
theorem rule_e1daa62f07b2_13 (e : Evidence) (i : Position) :
    review check_e1daa62f07b2_13 e i = .listed ↔
    e.applies check_e1daa62f07b2_13 i (words check_e1daa62f07b2_13 i) = .yes ∧
    e.fact check_e1daa62f07b2_13 i (words check_e1daa62f07b2_13 i) = .yes :=
  positive_iff check_e1daa62f07b2_13 e i
example : tests check_e1daa62f07b2_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省河湖长制规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529
原文节选
第十六条（节选）　乡级以上河湖长以及协助其履职的联系单位违反本规定，有下列行为之一的，由有权机关责令限期改正；情节严重的，依法给予处分：（一）未按照规定的巡查周期或者巡查事项进行巡查；（二）对巡查发现的问题或者违法行为未按照规定及时处理、报告；
按引导语核对前两项的归属
-/
def check_f25a06d57161_16 : Rule :=
  ⟨"乡级以上河湖长以及协助其履职的联系单位违反本规定，有下列行为之一的，由有权机关责令限期改正；情节严重的，依法给予处分", .member, "未按照规定的巡查周期或者巡查事项进行巡查", "对巡查发现的问题或者违法行为未按照规定及时处理、报告"⟩
theorem rule_f25a06d57161_16 (e : Evidence) (i : Position) :
    review check_f25a06d57161_16 e i = .listed ↔
    e.applies check_f25a06d57161_16 i (words check_f25a06d57161_16 i) = .yes ∧
    e.fact check_f25a06d57161_16 i (words check_f25a06d57161_16 i) = .yes :=
  positive_iff check_f25a06d57161_16 e i
example : tests check_f25a06d57161_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文节选
第二十三条（节选）　对违反本条例的行为，公安边防部门实施行政处罚的具体权限如下：（一）公安边防总队、公安边防支队、海警支队可以实施本条例规定的行政处罚；（二）公安边防大队可以实施警告、五千元以下罚款的行政处罚；
按引导语核对前两项的归属
-/
def check_2a1744aeb26f_23 : Rule :=
  ⟨"对违反本条例的行为，公安边防部门实施行政处罚的具体权限如下", .member, "公安边防总队、公安边防支队、海警支队可以实施本条例规定的行政处罚", "公安边防大队可以实施警告、五千元以下罚款的行政处罚"⟩
theorem rule_2a1744aeb26f_23 (e : Evidence) (i : Position) :
    review check_2a1744aeb26f_23 e i = .listed ↔
    e.applies check_2a1744aeb26f_23 i (words check_2a1744aeb26f_23 i) = .yes ∧
    e.fact check_2a1744aeb26f_23 i (words check_2a1744aeb26f_23 i) = .yes :=
  positive_iff check_2a1744aeb26f_23 e i
example : tests check_2a1744aeb26f_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第九条（节选）　乡镇人民政府、街道办事处应当履行下列消防工作职责：（一）确定负责消防工作的机构和人员，落实消防安全网格化管理措施；（二）根据当地经济发展和消防工作需要，建立专职消防队、志愿消防队；
按引导语核对前两项义务
-/
def check_3c86310b273e_9 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当履行下列消防工作职责", .must, "确定负责消防工作的机构和人员，落实消防安全网格化管理措施", "根据当地经济发展和消防工作需要，建立专职消防队、志愿消防队"⟩
theorem rule_3c86310b273e_9 (e : Evidence) (i : Position) :
    review check_3c86310b273e_9 e i = .fulfilled ↔
    e.applies check_3c86310b273e_9 i (words check_3c86310b273e_9 i) = .yes ∧
    e.fact check_3c86310b273e_9 i (words check_3c86310b273e_9 i) = .yes :=
  positive_iff check_3c86310b273e_9 e i
example : tests check_3c86310b273e_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第五十一条（节选）　本条例下列用语的含义：（一）燃气设施，是指人工煤气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气工程、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等。（二）燃气工程，是指燃气设施新建、改建、扩建工程。
按引导语核对前两项的归属
-/
def check_f8c3d578aea2_51 : Rule :=
  ⟨"本条例下列用语的含义", .member, "燃气设施，是指人工煤气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气工程、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等", "燃气工程，是指燃气设施新建、改建、扩建工程"⟩
theorem rule_f8c3d578aea2_51 (e : Evidence) (i : Position) :
    review check_f8c3d578aea2_51 e i = .listed ↔
    e.applies check_f8c3d578aea2_51 i (words check_f8c3d578aea2_51 i) = .yes ∧
    e.fact check_f8c3d578aea2_51 i (words check_f8c3d578aea2_51 i) = .yes :=
  positive_iff check_f8c3d578aea2_51 e i
example : tests check_f8c3d578aea2_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第三十一条（节选）　禁止下列危害管道安全或者建设的行为:（一）擅自开启、关闭管道阀门；（二）在埋地管道上方的巡查便道上行驶重型车辆；
按引导语核对前两项禁止事项
-/
def check_2076f8be197a_31 : Rule :=
  ⟨"禁止下列危害管道安全或者建设的行为", .ban, "擅自开启、关闭管道阀门", "在埋地管道上方的巡查便道上行驶重型车辆"⟩
theorem rule_2076f8be197a_31 (e : Evidence) (i : Position) :
    review check_2076f8be197a_31 e i = .prohibited ↔
    e.applies check_2076f8be197a_31 i (words check_2076f8be197a_31 i) = .yes ∧
    e.fact check_2076f8be197a_31 i (words check_2076f8be197a_31 i) = .yes :=
  positive_iff check_2076f8be197a_31 e i
example : tests check_2076f8be197a_31 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第二十二条（节选）　医疗救助采取下列方式：（一）对第二十一条第一项至第三项规定的救助对象参加基本医疗保险、大病保险的个人缴费部分，给予补贴；（二）对医疗救助对象经基本医疗保险、大病保险和其他补充医疗保险支付后，个人及其家庭难以承担的规定范围内的医疗费用，给予补助。
按引导语核对前两项的归属
-/
def check_f99aa438d81a_22 : Rule :=
  ⟨"医疗救助采取下列方式", .member, "对第二十一条第一项至第三项规定的救助对象参加基本医疗保险、大病保险的个人缴费部分，给予补贴", "对医疗救助对象经基本医疗保险、大病保险和其他补充医疗保险支付后，个人及其家庭难以承担的规定范围内的医疗费用，给予补助"⟩
theorem rule_f99aa438d81a_22 (e : Evidence) (i : Position) :
    review check_f99aa438d81a_22 e i = .listed ↔
    e.applies check_f99aa438d81a_22 i (words check_f99aa438d81a_22 i) = .yes ∧
    e.fact check_f99aa438d81a_22 i (words check_f99aa438d81a_22 i) = .yes :=
  positive_iff check_f99aa438d81a_22 e i
example : tests check_f99aa438d81a_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第十一条（节选）　下列计量器具依法实行强制检定；未经检定、检定不合格或者超过检定周期的，不得使用：（一）社会公用计量标准；（二）企业、事业单位和省有关部门使用的最高计量标准；
按引导语核对前两项的归属
-/
def check_1bc26374fed5_11 : Rule :=
  ⟨"下列计量器具依法实行强制检定；未经检定、检定不合格或者超过检定周期的，不得使用", .member, "社会公用计量标准", "企业、事业单位和省有关部门使用的最高计量标准"⟩
theorem rule_1bc26374fed5_11 (e : Evidence) (i : Position) :
    review check_1bc26374fed5_11 e i = .listed ↔
    e.applies check_1bc26374fed5_11 i (words check_1bc26374fed5_11 i) = .yes ∧
    e.fact check_1bc26374fed5_11 i (words check_1bc26374fed5_11 i) = .yes :=
  positive_iff check_1bc26374fed5_11 e i
example : tests check_1bc26374fed5_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
