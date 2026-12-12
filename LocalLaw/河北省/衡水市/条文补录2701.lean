import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《衡水市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8de87930e4a
原文节选
第三条（节选）　养老服务应当与本市经济社会发展水平相适应，
适应关系核对
-/
def check_43f60a68e5f4_3 : Rule := ⟨"养老服务", .relation, "与", "本市经济社会发展水平", "相适应"⟩
theorem rule_43f60a68e5f4_3 (e : Evidence) :
    review check_43f60a68e5f4_3 e = .met ↔ fulfilled check_43f60a68e5f4_3 e :=
  met_iff check_43f60a68e5f4_3 e
example : tests check_43f60a68e5f4_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第十六条（节选）　生产、经营单位设置门店招牌的，应当与建筑风格及周边市容环境相协调，
协调关系核对
-/
def check_9967c2792ecc_16 : Rule := ⟨"生产、经营单位设置门店招牌的，", .relation, "与", "建筑风格及周边市容环境", "相协调"⟩
theorem rule_9967c2792ecc_16 (e : Evidence) :
    review check_9967c2792ecc_16 e = .met ↔ fulfilled check_9967c2792ecc_16 e :=
  met_iff check_9967c2792ecc_16 e
example : tests check_9967c2792ecc_16 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第八条（节选）　工业生产企业应当采取密闭、围挡、遮盖、清扫、洒水等措施，减少内部物料的堆存、传输、装卸等环节产生的粉尘和气态污染物的排放。
明示途径核对
-/
def check_9eefe054f758_8 : Rule := ⟨"工业生产企业", .means, "采取", "密闭、围挡、遮盖、清扫、洒水等措施", "减少内部物料的堆存、传输、装卸等环节产生的粉尘和气态污染物的排放"⟩
theorem rule_9eefe054f758_8 (e : Evidence) :
    review check_9eefe054f758_8 e = .met ↔ fulfilled check_9eefe054f758_8 e :=
  met_iff check_9eefe054f758_8 e
example : tests check_9eefe054f758_8 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第九条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者，应当按照国家和本省有关规定安装、使用、维护大气污染物排放自动监测设备，
遵照依据核对
-/
def check_9eefe054f758_9 : Rule := ⟨"实行排污许可重点管理的企业事业单位和其他生产经营者，", .source, "按照", "国家和本省有关规定", "安装、使用、维护大气污染物排放自动监测设备"⟩
theorem rule_9eefe054f758_9 (e : Evidence) :
    review check_9eefe054f758_9 e = .met ↔ fulfilled check_9eefe054f758_9 e :=
  met_iff check_9eefe054f758_9 e
example : tests check_9eefe054f758_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8ee713a1429
原文节选
第十一条（节选）　储油库、加油站、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，应当按照国家规定安装油气回收装置并保持正常使用。
遵照依据核对
-/
def check_9eefe054f758_11 : Rule := ⟨"储油库、加油站、原油成品油码头、原油成品油运输船舶和油罐车、铁路罐车等，", .source, "按照", "国家规定", "安装油气回收装置并保持正常使用"⟩
theorem rule_9eefe054f758_11 (e : Evidence) :
    review check_9eefe054f758_11 e = .met ↔ fulfilled check_9eefe054f758_11 e :=
  met_iff check_9eefe054f758_11 e
example : tests check_9eefe054f758_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第十五条（节选）　所建设的建筑物、构筑物和其他设施的形式、高度、体量、色调应当与文物保护单位的历史风貌、周边环境相协调。
协调关系核对
-/
def check_ccd1e62d2979_15 : Rule := ⟨"所建设的建筑物、构筑物和其他设施的形式、高度、体量、色调", .relation, "与", "文物保护单位的历史风貌、周边环境", "相协调"⟩
theorem rule_ccd1e62d2979_15 (e : Evidence) :
    review check_ccd1e62d2979_15 e = .met ↔ fulfilled check_ccd1e62d2979_15 e :=
  met_iff check_ccd1e62d2979_15 e
example : tests check_ccd1e62d2979_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb440c56547a
原文节选
第二十一条（节选）　不可移动文物的使用应当与其文物价值、原有的使用功能、内部布局结构相适应，
适应关系核对
-/
def check_ccd1e62d2979_21 : Rule := ⟨"不可移动文物的使用", .relation, "与", "其文物价值、原有的使用功能、内部布局结构", "相适应"⟩
theorem rule_ccd1e62d2979_21 (e : Evidence) :
    review check_ccd1e62d2979_21 e = .met ↔ fulfilled check_ccd1e62d2979_21 e :=
  met_iff check_ccd1e62d2979_21 e
example : tests check_ccd1e62d2979_21 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018edfc1e15b0d58
原文节选
第二十七条（节选）　广播、电视、报刊、网络等新闻媒体应当采取多种形式开展健康知识公益宣传。
明示途径核对
-/
def check_2373aea15ba2_27 : Rule := ⟨"广播、电视、报刊、网络等新闻媒体", .means, "采取", "多种形式", "开展健康知识公益宣传"⟩
theorem rule_2373aea15ba2_27 (e : Evidence) :
    review check_2373aea15ba2_27 e = .met ↔ fulfilled check_2373aea15ba2_27 e :=
  met_iff check_2373aea15ba2_27 e
example : tests check_2373aea15ba2_27 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第十一条（节选）　市、县级人民政府应当依据经济社会发展年度计划和上级下达的用水总量控制指标，落实本行政区域年度用水总量和用水强度控制指标。
遵照依据核对
-/
def check_3c866d3e024b_11 : Rule := ⟨"市、县级人民政府", .source, "依据", "经济社会发展年度计划和上级下达的用水总量控制指标", "落实本行政区域年度用水总量和用水强度控制指标"⟩
theorem rule_3c866d3e024b_11 (e : Evidence) :
    review check_3c866d3e024b_11 e = .met ↔ fulfilled check_3c866d3e024b_11 e :=
  met_iff check_3c866d3e024b_11 e
example : tests check_3c866d3e024b_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第二十二条（节选）　市、县级人民政府及其有关部门应当通过价格改革、水权交易等方式，支持节水服务机构创新节水服务模式；
明示途径核对
-/
def check_3c866d3e024b_22 : Rule := ⟨"市、县级人民政府及其有关部门", .means, "通过", "价格改革、水权交易等方式", "支持节水服务机构创新节水服务模式"⟩
theorem rule_3c866d3e024b_22 (e : Evidence) :
    review check_3c866d3e024b_22 e = .met ↔ fulfilled check_3c866d3e024b_22 e :=
  met_iff check_3c866d3e024b_22 e
example : tests check_3c866d3e024b_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
