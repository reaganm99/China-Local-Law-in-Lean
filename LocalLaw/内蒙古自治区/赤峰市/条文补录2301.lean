import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第四十九条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_68191288a642_49 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_68191288a642_49 (e : Evidence) :
    review check_68191288a642_49 e = .met ↔ fulfilled check_68191288a642_49 e :=
  met_iff check_68191288a642_49 e
example : tests check_68191288a642_49 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第十七条（节选）　生活垃圾填埋场、建筑垃圾消纳场和建筑垃圾资源综合利用处理场，应当实施分区作业，并采取有效措施防治扬尘污染。
并列行为核对
-/
def check_ae57c8ed8677_17 : Rule := ⟨"生活垃圾填埋场、建筑垃圾消纳场和建筑垃圾资源综合利用处理场，", "实施分区作业", .none, "采取有效措施防治扬尘污染"⟩
theorem rule_ae57c8ed8677_17 (e : Evidence) :
    review check_ae57c8ed8677_17 e = .met ↔ fulfilled check_ae57c8ed8677_17 e :=
  met_iff check_ae57c8ed8677_17 e
example : tests check_ae57c8ed8677_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《赤峰市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570cdf083894
原文节选
第三十条（节选）　市、旗县区人民政府扬尘污染防治监督管理部门，应当将产生扬尘污染的企业事业单位和其他生产经营者的相关违法信息记入诚信档案，并向社会公布。
并列公开核对
-/
def check_ae57c8ed8677_30 : Rule := ⟨"市、旗县区人民政府扬尘污染防治监督管理部门，", "将产生扬尘污染的企业事业单位和其他生产经营者的相关违法信息记入诚信档案", .audience "向社会", "公布"⟩
theorem rule_ae57c8ed8677_30 (e : Evidence) :
    review check_ae57c8ed8677_30 e = .met ↔ fulfilled check_ae57c8ed8677_30 e :=
  met_iff check_ae57c8ed8677_30 e
example : tests check_ae57c8ed8677_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第十五条（节选）　旅游景区景点、住宿、餐饮、购物、娱乐等服务的经营者，应当在经营场所醒目位置公示旅游产品和服务的诚信指导价，遵守价格诚信原则，根据市场变化等因素合理确定价格，并按照规定明码标价。
并列行为核对
-/
def check_d778c271d5ab_15 : Rule := ⟨"旅游景区景点、住宿、餐饮、购物、娱乐等服务的经营者，", "在经营场所醒目位置公示旅游产品和服务的诚信指导价，遵守价格诚信原则，根据市场变化等因素合理确定价格", .none, "按照规定明码标价"⟩
theorem rule_d778c271d5ab_15 (e : Evidence) :
    review check_d778c271d5ab_15 e = .met ↔ fulfilled check_d778c271d5ab_15 e :=
  met_iff check_d778c271d5ab_15 e
example : tests check_d778c271d5ab_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《赤峰市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed97dec0e2686
原文节选
第十六条（节选）　旅行社组织和安排旅游活动，应当向旅游者提供本市旅游行业组织制定并公布的旅游产品和服务诚信指导价，
并列行为核对
-/
def check_d778c271d5ab_16 : Rule := ⟨"旅行社组织和安排旅游活动，", "向旅游者提供本市旅游行业组织制定", .none, "公布的旅游产品和服务诚信指导价"⟩
theorem rule_d778c271d5ab_16 (e : Evidence) :
    review check_d778c271d5ab_16 e = .met ↔ fulfilled check_d778c271d5ab_16 e :=
  met_iff check_d778c271d5ab_16 e
example : tests check_d778c271d5ab_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第十九条（节选）　遗址保护管理机构应当对遗址本体保护状况、保护范围和建设控制地带内的自然和人为变化、周边地区开发对遗址本体的影响、游客承载量等进行定期监测、反应性监测和日常监测，并建立监测检查记录档案。
并列行为核对
-/
def check_f4b4f5e90d3d_19 : Rule := ⟨"遗址保护管理机构", "对遗址本体保护状况、保护范围和建设控制地带内的自然和人为变化、周边地区开发对遗址本体的影响、游客承载量等进行定期监测、反应性监测和日常监测", .none, "建立监测检查记录档案"⟩
theorem rule_f4b4f5e90d3d_19 (e : Evidence) :
    review check_f4b4f5e90d3d_19 e = .met ↔ fulfilled check_f4b4f5e90d3d_19 e :=
  met_iff check_f4b4f5e90d3d_19 e
example : tests check_f4b4f5e90d3d_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
