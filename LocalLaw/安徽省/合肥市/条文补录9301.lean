import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第五条（节选）　市、县（市）区人民政府经济和信息化部门是促进民营经济发展的行政主管部门，应当指导、协调、服务民营经济的发展，并会同有关部门做好下列工作：（一）组织宣传、解读并实施促进民营经济发展的法律、法规、政策；（二）定期发布有关民营经济发展的行业动态、优惠政策等信息；（三）研究民营经济发展现状，拟订促进民营经济发展的具体措施；（四）举办民营中小企业与大型企业配套合作对接活动，鼓励、指导民营中小企业开展网络销售；（五）指导、协调民营经济组织创业、融资、参与科技创新、申请科研项目、申报专利、登记版权、人才培训等工作；（六）协助企业建立健全财务管理制度，引导民营企业提升经营、管理水平，建立现代企业制度；（七）管理、使用民营经济发展专项资金；（八）落实民营经济组织应当享有的优惠政策和奖励；（九）依法维护民营经济组织的合法权益。
按项核对列明工作
-/
def check_a9054735f30c_5 : Rule :=
  ⟨"市、县（市）区人民政府经济和信息化部门是促进民营经济发展的行政主管部门，应当指导、协调、服务民营经济的发展，并会同有关部门做好下列工作：", .task, ["组织宣传、解读并实施促进民营经济发展的法律、法规、政策", "定期发布有关民营经济发展的行业动态、优惠政策等信息", "研究民营经济发展现状，拟订促进民营经济发展的具体措施", "举办民营中小企业与大型企业配套合作对接活动，鼓励、指导民营中小企业开展网络销售", "指导、协调民营经济组织创业、融资、参与科技创新、申请科研项目、申报专利、登记版权、人才培训等工作", "协助企业建立健全财务管理制度，引导民营企业提升经营、管理水平，建立现代企业制度", "管理、使用民营经济发展专项资金", "落实民营经济组织应当享有的优惠政策和奖励", "依法维护民营经济组织的合法权益"]⟩
theorem rule_a9054735f30c_5 (i : Nat) (e : Evidence) :
    review check_a9054735f30c_5 i e = positive check_a9054735f30c_5.mode ↔
    e.scope check_a9054735f30c_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a9054735f30c_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a9054735f30c_5 i e
example : tests check_a9054735f30c_5 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《合肥市公共资源交易管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96e213d25016e24d29280002b
原文节选
第十一条（节选）　下列项目应当列入公共资源交易目录：（一）依法应当公开招标、邀请招标的工程建设项目；（二）依法应当集中采购的政府采购项目；（三）依法应当公开交易的国有资产项目；（四）以招标、拍卖、挂牌方式出让国有土地使用权和矿业权项目；（五）特许经营项目、经营性户外广告载体使用权出让或者租赁项目；（六）行政、事业单位资产租赁项目；（七）排污权等各类环境资源交易项目；（八）农村集体产权交易项目；（九）国家、省、市规定应当列入目录的其他交易项目。
按项核对办理要求
-/
def check_8d9ba4f5e1fb_11 : Rule :=
  ⟨"下列项目应当列入公共资源交易目录：", .duty, ["依法应当公开招标、邀请招标的工程建设项目", "依法应当集中采购的政府采购项目", "依法应当公开交易的国有资产项目", "以招标、拍卖、挂牌方式出让国有土地使用权和矿业权项目", "特许经营项目、经营性户外广告载体使用权出让或者租赁项目", "行政、事业单位资产租赁项目", "排污权等各类环境资源交易项目", "农村集体产权交易项目", "国家、省、市规定应当列入目录的其他交易项目"]⟩
theorem rule_8d9ba4f5e1fb_11 (i : Nat) (e : Evidence) :
    review check_8d9ba4f5e1fb_11 i e = positive check_8d9ba4f5e1fb_11.mode ↔
    e.scope check_8d9ba4f5e1fb_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8d9ba4f5e1fb_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8d9ba4f5e1fb_11 i e
example : tests check_8d9ba4f5e1fb_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《合肥市劳动用工条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd6273012e5
原文节选
第十四条（节选）　用人单位可以通过下列途径招收劳动者：（一）委托公共就业服务机构或者职业中介机构；（二）参加职业招聘洽谈会；（三）利用人力资源市场信息网络发布招用信息；（四）通过大众传播媒介发布招用信息；（五）利用本企业场所、企业网站等自有途径发布招聘信息；（六）其他合法途径。
按项核对可选方式
-/
def check_6b6e6808be09_14 : Rule :=
  ⟨"用人单位可以通过下列途径招收劳动者：", .option, ["委托公共就业服务机构或者职业中介机构", "参加职业招聘洽谈会", "利用人力资源市场信息网络发布招用信息", "通过大众传播媒介发布招用信息", "利用本企业场所、企业网站等自有途径发布招聘信息", "其他合法途径"]⟩
theorem rule_6b6e6808be09_14 (i : Nat) (e : Evidence) :
    review check_6b6e6808be09_14 i e = positive check_6b6e6808be09_14.mode ↔
    e.scope check_6b6e6808be09_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6b6e6808be09_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6b6e6808be09_14 i e
example : tests check_6b6e6808be09_14 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《合肥市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975219a72e29b3
原文节选
第十三条（节选）　网格服务管理人员按照下列规定履行职责：（一）网格长负责统筹协调所属网格的网格化服务管理工作；（二）专职网格员负责所属网格的具体服务管理工作，开展日常巡查走访，发现、报送、办理或者协助办理有关事项；（三）兼职网格员协助网格长、专职网格员开展工作。
按项核对办理规定
-/
def check_82f0cc302c97_13 : Rule :=
  ⟨"网格服务管理人员按照下列规定履行职责：", .standard, ["网格长负责统筹协调所属网格的网格化服务管理工作", "专职网格员负责所属网格的具体服务管理工作，开展日常巡查走访，发现、报送、办理或者协助办理有关事项", "兼职网格员协助网格长、专职网格员开展工作"]⟩
theorem rule_82f0cc302c97_13 (i : Nat) (e : Evidence) :
    review check_82f0cc302c97_13 i e = positive check_82f0cc302c97_13.mode ↔
    e.scope check_82f0cc302c97_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_82f0cc302c97_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_82f0cc302c97_13 i e
example : tests check_82f0cc302c97_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第十九条（节选）　修改控制性详细规划应当按照下列程序进行：（一）组织专家对修改的必要性和可行性进行论证；（二）在本地主要媒体上公示或者采用其他形式征求相关利害关系人意见，必要时应当组织听证；（三）依法提出修改建议并附论证、公示等相关材料，报原审批机关审查同意；（四）组织编制修改方案。
按项核对办理要求
-/
def check_17f0adbb0342_19 : Rule :=
  ⟨"修改控制性详细规划应当按照下列程序进行：", .duty, ["组织专家对修改的必要性和可行性进行论证", "在本地主要媒体上公示或者采用其他形式征求相关利害关系人意见，必要时应当组织听证", "依法提出修改建议并附论证、公示等相关材料，报原审批机关审查同意", "组织编制修改方案"]⟩
theorem rule_17f0adbb0342_19 (i : Nat) (e : Evidence) :
    review check_17f0adbb0342_19 i e = positive check_17f0adbb0342_19.mode ↔
    e.scope check_17f0adbb0342_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_17f0adbb0342_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_17f0adbb0342_19 i e
example : tests check_17f0adbb0342_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第三十三条（节选）　在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当持下列材料向市、县（市）城乡规划主管部门或者省人民政府确定的镇人民政府申请办理建设工程规划许可证：（一）使用土地的有关证明文件；（二）依据测绘成果绘制的规定比例尺现状地形图；（三）建设工程设计方案，需要建设单位编制修建性详细规划的建设项目，还应当提交依法审定的修建性详细规划；（四）以划拨土地方式取得建设用地的，应当提供建设项目批准、核准或者备案文件；（五）法律、法规、规章规定的其他资料。
按项核对办理要求
-/
def check_17f0adbb0342_33 : Rule :=
  ⟨"在城市、镇规划区内进行建筑物、构筑物、道路、管线和其他工程建设的，建设单位或者个人应当持下列材料向市、县（市）城乡规划主管部门或者省人民政府确定的镇人民政府申请办理建设工程规划许可证：", .duty, ["使用土地的有关证明文件", "依据测绘成果绘制的规定比例尺现状地形图", "建设工程设计方案，需要建设单位编制修建性详细规划的建设项目，还应当提交依法审定的修建性详细规划", "以划拨土地方式取得建设用地的，应当提供建设项目批准、核准或者备案文件", "法律、法规、规章规定的其他资料"]⟩
theorem rule_17f0adbb0342_33 (i : Nat) (e : Evidence) :
    review check_17f0adbb0342_33 i e = positive check_17f0adbb0342_33.mode ↔
    e.scope check_17f0adbb0342_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_17f0adbb0342_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_17f0adbb0342_33 i e
example : tests check_17f0adbb0342_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第四十四条（节选）　因土地整治、道路建设或者其他项目建设需要，对村庄进行整体搬迁并新建村民住宅，且需要使用农用地的，按照下列程序申领乡村建设规划许可证：（一）村（居）民委员会提出用地申请，镇、乡人民政府审核后，由市、县（市）城乡规划主管部门核定用地位置、使用性质及开发强度等规划条件；（二）村（居）民委员会持市、县（市）城乡规划主管部门的核定意见到国土资源行政主管部门办理农用地转用和用地审批手续；（三）镇、乡人民政府组织编制村庄建设规划，报市、县（市）城乡规划主管部门批准；（四）市、县（市）城乡规划主管部门根据批准的村庄建设规划，对村民发放乡村建设规划许可证。
按项核对办理规定
-/
def check_17f0adbb0342_44 : Rule :=
  ⟨"因土地整治、道路建设或者其他项目建设需要，对村庄进行整体搬迁并新建村民住宅，且需要使用农用地的，按照下列程序申领乡村建设规划许可证：", .standard, ["村（居）民委员会提出用地申请，镇、乡人民政府审核后，由市、县（市）城乡规划主管部门核定用地位置、使用性质及开发强度等规划条件", "村（居）民委员会持市、县（市）城乡规划主管部门的核定意见到国土资源行政主管部门办理农用地转用和用地审批手续", "镇、乡人民政府组织编制村庄建设规划，报市、县（市）城乡规划主管部门批准", "市、县（市）城乡规划主管部门根据批准的村庄建设规划，对村民发放乡村建设规划许可证"]⟩
theorem rule_17f0adbb0342_44 (i : Nat) (e : Evidence) :
    review check_17f0adbb0342_44 i e = positive check_17f0adbb0342_44.mode ↔
    e.scope check_17f0adbb0342_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_17f0adbb0342_44 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_17f0adbb0342_44 i e
example : tests check_17f0adbb0342_44 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《合肥市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e68517de5
原文节选
第四十六条（节选）　在城市、镇规划区内的建设工程竣工验收前，建设单位或者个人应当持下列材料向市、县（市）城乡规划主管部门申请规划核实：(一)《建设工程规划核实申请表》；(二)《建设工程规划许可证》及附件、附表；(三)城乡规划主管部门批准的修建性详细规划和建设时序方案；(四)竣工测量成果资料；(五)建设工程竣工全套蓝图；(六)城乡规划主管部门要求提供的其他材料。
按项核对办理要求
-/
def check_17f0adbb0342_46 : Rule :=
  ⟨"在城市、镇规划区内的建设工程竣工验收前，建设单位或者个人应当持下列材料向市、县（市）城乡规划主管部门申请规划核实：", .duty, ["《建设工程规划核实申请表》", "《建设工程规划许可证》及附件、附表", "城乡规划主管部门批准的修建性详细规划和建设时序方案", "竣工测量成果资料", "建设工程竣工全套蓝图", "城乡规划主管部门要求提供的其他材料"]⟩
theorem rule_17f0adbb0342_46 (i : Nat) (e : Evidence) :
    review check_17f0adbb0342_46 i e = positive check_17f0adbb0342_46.mode ↔
    e.scope check_17f0adbb0342_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_17f0adbb0342_46 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_17f0adbb0342_46 i e
example : tests check_17f0adbb0342_46 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《合肥市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcae0912d173f
原文节选
第二十六条（节选）　在城市轨道交通设施范围内，下列活动应当征得城市轨道交通建设运营单位同意：（一）设置商业网点；（二）摄制、发布广告；（三）摄制电影、电视；（四）开展商业宣传、销售；（五）其他应当征得城市轨道交通建设运营单位同意的活动。
按项核对办理要求
-/
def check_e1d4b77b5a38_26 : Rule :=
  ⟨"在城市轨道交通设施范围内，下列活动应当征得城市轨道交通建设运营单位同意：", .duty, ["设置商业网点", "摄制、发布广告", "摄制电影、电视", "开展商业宣传、销售", "其他应当征得城市轨道交通建设运营单位同意的活动"]⟩
theorem rule_e1d4b77b5a38_26 (i : Nat) (e : Evidence) :
    review check_e1d4b77b5a38_26 i e = positive check_e1d4b77b5a38_26.mode ↔
    e.scope check_e1d4b77b5a38_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e1d4b77b5a38_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e1d4b77b5a38_26 i e
example : tests check_e1d4b77b5a38_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《合肥市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9fc3e18e2
原文节选
第八条（节选）　下列耕地应当划入基本农田保护区：（一）经县级以上人民政府、国务院有关部门批准确定的粮、棉、油生产基地和名、特、优、稀、新农产品生产基地；（二）有良好水利条件与水土保持设施的耕地；（三）正在实施改造计划以及可以改造的集中连片的中、低产田；（四）蔬菜生产基地；（五）农业开发项目和农业技术推广实验示范用地；（六）农业教学、科研用地和农作物良种繁育基地；（七）花卉、苗木、饲草、桑茶以及其他需要特殊保护的耕地。
按项核对办理要求
-/
def check_3f953737490f_8 : Rule :=
  ⟨"下列耕地应当划入基本农田保护区：", .duty, ["经县级以上人民政府、国务院有关部门批准确定的粮、棉、油生产基地和名、特、优、稀、新农产品生产基地", "有良好水利条件与水土保持设施的耕地", "正在实施改造计划以及可以改造的集中连片的中、低产田", "蔬菜生产基地", "农业开发项目和农业技术推广实验示范用地", "农业教学、科研用地和农作物良种繁育基地", "花卉、苗木、饲草、桑茶以及其他需要特殊保护的耕地"]⟩
theorem rule_3f953737490f_8 (i : Nat) (e : Evidence) :
    review check_3f953737490f_8 i e = positive check_3f953737490f_8.mode ↔
    e.scope check_3f953737490f_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3f953737490f_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3f953737490f_8 i e
example : tests check_3f953737490f_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第十四条（节选）　管理责任人应当按照下列规定确定：（一）实施物业管理的住宅小区，物业服务企业为管理责任人；（二）机关、团体、学校以及其他企业事业单位，本单位为管理责任人；（三）经营场所、公共场所以及其他场所，经营管理单位或者产权人为管理责任人。
按项核对办理要求
-/
def check_5a8f058c4f93_14 : Rule :=
  ⟨"管理责任人应当按照下列规定确定：", .duty, ["实施物业管理的住宅小区，物业服务企业为管理责任人", "机关、团体、学校以及其他企业事业单位，本单位为管理责任人", "经营场所、公共场所以及其他场所，经营管理单位或者产权人为管理责任人"]⟩
theorem rule_5a8f058c4f93_14 (i : Nat) (e : Evidence) :
    review check_5a8f058c4f93_14 i e = positive check_5a8f058c4f93_14.mode ↔
    e.scope check_5a8f058c4f93_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5a8f058c4f93_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5a8f058c4f93_14 i e
example : tests check_5a8f058c4f93_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《合肥市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd81aa4f0678f
原文节选
第二十七条（节选）　建筑垃圾可以按照下列规定分类处理：（一）工程渣土和干化处理后的工程泥浆用于土方平衡、场地平整、道路建设、环境治理或烧结制品等；（二）工程垃圾、拆除垃圾、装修垃圾用于生产再生骨料、再生建材、道路材料等。
按项核对可选方式
-/
def check_5a8f058c4f93_27 : Rule :=
  ⟨"建筑垃圾可以按照下列规定分类处理：", .option, ["工程渣土和干化处理后的工程泥浆用于土方平衡、场地平整、道路建设、环境治理或烧结制品等", "工程垃圾、拆除垃圾、装修垃圾用于生产再生骨料、再生建材、道路材料等"]⟩
theorem rule_5a8f058c4f93_27 (i : Nat) (e : Evidence) :
    review check_5a8f058c4f93_27 i e = positive check_5a8f058c4f93_27.mode ↔
    e.scope check_5a8f058c4f93_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5a8f058c4f93_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5a8f058c4f93_27 i e
example : tests check_5a8f058c4f93_27 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第八条（节选）　文物保护经费应当用于下列活动：（一）需由政府承担费用的文物考古调查、勘探、发掘；（二）博物馆的免费开放；（三）国有博物馆藏品的征集、保护以及对捐赠者的奖励;（四）国有不可移动文物的修缮、保养；（五）保护管理责任人和文物保护人员的相关费用；（六）文物的宣传、保护、研究和合理利用等。（七）对文物保护作出显著成绩和贡献的单位或者个人的奖励；（八）其他文物保护方面的支出。
按项核对办理要求
-/
def check_c88ce677dfa7_8 : Rule :=
  ⟨"文物保护经费应当用于下列活动：", .duty, ["需由政府承担费用的文物考古调查、勘探、发掘", "博物馆的免费开放", "国有博物馆藏品的征集、保护以及对捐赠者的奖励", "国有不可移动文物的修缮、保养", "保护管理责任人和文物保护人员的相关费用", "文物的宣传、保护、研究和合理利用等", "对文物保护作出显著成绩和贡献的单位或者个人的奖励", "其他文物保护方面的支出"]⟩
theorem rule_c88ce677dfa7_8 (i : Nat) (e : Evidence) :
    review check_c88ce677dfa7_8 i e = positive check_c88ce677dfa7_8.mode ↔
    e.scope check_c88ce677dfa7_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c88ce677dfa7_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c88ce677dfa7_8 i e
example : tests check_c88ce677dfa7_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《合肥市水工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fb11b7f2d
原文节选
第十二条（节选）　确需在水工程管理范围内从事下列活动，必须按管理权限，经市、县（区）水行政主管部门批准或由其会同有关部门批准：（一）修建工程、考古发掘、采砂；（二）拆毁旧堤等原有工程设施；（三）在国家所有的水库、人工水道、沟渠内从事养殖活动，开展经营性旅游、体育或娱乐活动；（四）新建、扩建或变更取水口。
按项核对办理要求
-/
def check_5f508ca6ec35_12 : Rule :=
  ⟨"确需在水工程管理范围内从事下列活动，必须按管理权限，经市、县（区）水行政主管部门批准或由其会同有关部门批准：", .duty, ["修建工程、考古发掘、采砂", "拆毁旧堤等原有工程设施", "在国家所有的水库、人工水道、沟渠内从事养殖活动，开展经营性旅游、体育或娱乐活动", "新建、扩建或变更取水口"]⟩
theorem rule_5f508ca6ec35_12 (i : Nat) (e : Evidence) :
    review check_5f508ca6ec35_12 i e = positive check_5f508ca6ec35_12.mode ↔
    e.scope check_5f508ca6ec35_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f508ca6ec35_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5f508ca6ec35_12 i e
example : tests check_5f508ca6ec35_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第十九条（节选）　在环城公园内进行下列活动，应当经市园林部门审核后，依照有关法律、法规的规定办理审批手续：（一）设置、张贴商业广告；（二）举办大型游乐、文化活动。
按项核对办理要求
-/
def check_f0ff3d26269a_19 : Rule :=
  ⟨"在环城公园内进行下列活动，应当经市园林部门审核后，依照有关法律、法规的规定办理审批手续：", .duty, ["设置、张贴商业广告", "举办大型游乐、文化活动"]⟩
theorem rule_f0ff3d26269a_19 (i : Nat) (e : Evidence) :
    review check_f0ff3d26269a_19 i e = positive check_f0ff3d26269a_19.mode ↔
    e.scope check_f0ff3d26269a_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f0ff3d26269a_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f0ff3d26269a_19 i e
example : tests check_f0ff3d26269a_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第八条（节选）　单位和个人不得违反规定从事下列行为：（一）拼装非机动车；（二）加装、改装、更换不符合相关标准的蓄电池、电动机；（三）加装、改装座位或者加装遮阳篷、挡风板等影响安全驾驶的装置；（四）拆除或者改动限速装置；（五）从事拼装、加装、改装电动自行车经营性活动；（六）法律、法规规定不得从事的其他行为。
按项核对明列禁止
-/
def check_a761f4bb454d_8 : Rule :=
  ⟨"单位和个人不得违反规定从事下列行为：", .ban, ["拼装非机动车", "加装、改装、更换不符合相关标准的蓄电池、电动机", "加装、改装座位或者加装遮阳篷、挡风板等影响安全驾驶的装置", "拆除或者改动限速装置", "从事拼装、加装、改装电动自行车经营性活动", "法律、法规规定不得从事的其他行为"]⟩
theorem rule_a761f4bb454d_8 (i : Nat) (e : Evidence) :
    review check_a761f4bb454d_8 i e = positive check_a761f4bb454d_8.mode ↔
    e.scope check_a761f4bb454d_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a761f4bb454d_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a761f4bb454d_8 i e
example : tests check_a761f4bb454d_8 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第二十一条（节选）　电动自行车不得在下列场所充电：（一）高层民用建筑物公共门厅、楼梯间、疏散通道、安全出口等共用部位；（二）人员密集场所的室内区域；（三）法律、法规规定其他禁止充电的场所。
按项核对明列禁止
-/
def check_a761f4bb454d_21 : Rule :=
  ⟨"电动自行车不得在下列场所充电：", .ban, ["高层民用建筑物公共门厅、楼梯间、疏散通道、安全出口等共用部位", "人员密集场所的室内区域", "法律、法规规定其他禁止充电的场所"]⟩
theorem rule_a761f4bb454d_21 (i : Nat) (e : Evidence) :
    review check_a761f4bb454d_21 i e = positive check_a761f4bb454d_21.mode ↔
    e.scope check_a761f4bb454d_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a761f4bb454d_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a761f4bb454d_21 i e
example : tests check_a761f4bb454d_21 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
