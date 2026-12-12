import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《韶关市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a206938ac34a01
原文节选
第十七条（节选）　传统村落所在地乡（镇）人民政府、街道办事处应当组织村（居）民委员会对传统村落内有损毁危险的传统风貌建筑进行普查登记，并将普查登记结果报县（市、区）住房城乡建设主管部门。
并列行为核对
-/
def check_da5f5b2408cd_17 : Rule := ⟨"传统村落所在地乡（镇）人民政府、街道办事处", "组织村（居）民委员会对传统村落内有损毁危险的传统风貌建筑进行普查登记", .none, "将普查登记结果报县（市、区）住房城乡建设主管部门"⟩
theorem rule_da5f5b2408cd_17 (e : Evidence) :
    review check_da5f5b2408cd_17 e = .met ↔ fulfilled check_da5f5b2408cd_17 e :=
  met_iff check_da5f5b2408cd_17 e
example : tests check_da5f5b2408cd_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第十九条（节选）　向市人民代表大会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_a8ca1805338b_19 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_a8ca1805338b_19 (e : Evidence) :
    review check_a8ca1805338b_19 e = .met ↔ fulfilled check_a8ca1805338b_19 e :=
  met_iff check_a8ca1805338b_19 e
example : tests check_a8ca1805338b_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第三十一条（节选）　向市人民代表大会常务委员会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_a8ca1805338b_31 : Rule := ⟨"向市人民代表大会常务委员会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_a8ca1805338b_31 (e : Evidence) :
    review check_a8ca1805338b_31 e = .met ↔ fulfilled check_a8ca1805338b_31 e :=
  met_iff check_a8ca1805338b_31 e
example : tests check_a8ca1805338b_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《韶关市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fda1840c514a
原文节选
第十九条（节选）　从事建筑垃圾消纳场经营的单位应当向市、县（市）人民政府环境卫生主管部门申请办理建筑垃圾处置核准，并按照国家有关规定提交相关材料。
并列行为核对
-/
def check_48c968b262ab_19 : Rule := ⟨"从事建筑垃圾消纳场经营的单位", "向市、县（市）人民政府环境卫生主管部门申请办理建筑垃圾处置核准", .none, "按照国家有关规定提交相关材料"⟩
theorem rule_48c968b262ab_19 (e : Evidence) :
    review check_48c968b262ab_19 e = .met ↔ fulfilled check_48c968b262ab_19 e :=
  met_iff check_48c968b262ab_19 e
example : tests check_48c968b262ab_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《韶关市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f9b58ddf2d10
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当对见义勇为、自愿捐献、慈善公益、志愿服务等文明行为促进工作中表现突出的单位和个人进行表彰和奖励，并按照自愿原则，
并列行为核对
-/
def check_f2c5ccbe066d_28 : Rule := ⟨"市、县（市、区）人民政府", "对见义勇为、自愿捐献、慈善公益、志愿服务等文明行为促进工作中表现突出的单位和个人进行表彰和奖励", .none, "按照自愿原则"⟩
theorem rule_f2c5ccbe066d_28 (e : Evidence) :
    review check_f2c5ccbe066d_28 e = .met ↔ fulfilled check_f2c5ccbe066d_28 e :=
  met_iff check_f2c5ccbe066d_28 e
example : tests check_f2c5ccbe066d_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第九条（节选）　南雄市各镇（街道）应当协助有关部门做好珠玑古巷历史文化资源保护工作，并指导村（居）民委员会组织制定珠玑古巷历史文化资源保护村规民约（居民公约）。
并列行为核对
-/
def check_53ddcadd0308_9 : Rule := ⟨"南雄市各镇（街道）", "协助有关部门做好珠玑古巷历史文化资源保护工作", .none, "指导村（居）民委员会组织制定珠玑古巷历史文化资源保护村规民约（居民公约）"⟩
theorem rule_53ddcadd0308_9 (e : Evidence) :
    review check_53ddcadd0308_9 e = .met ↔ fulfilled check_53ddcadd0308_9 e :=
  met_iff check_53ddcadd0308_9 e
example : tests check_53ddcadd0308_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
