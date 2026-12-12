import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第五条（节选）　生态环境、发展改革、财政、交通运输、水行政、农业农村、应急管理、市场监督管理、数据管理等主管部门按照各自职责，负责建筑垃圾的相关管理工作。
职责分工事项
-/
def check_e953b6735b21_5 : Rule := ⟨.allocated, "生态环境、发展改革、财政、交通运输、水行政、农业农村、应急管理、市场监督管理、数据管理等主管部门", "负责建筑垃圾的相关管理工作"⟩
theorem rule_e953b6735b21_5 (x : Record) :
    assess check_e953b6735b21_5 x = .missing ↔
      x.inScope check_e953b6735b21_5.office check_e953b6735b21_5.matter = .yes ∧
      allocation check_e953b6735b21_5 x = .yes ∧ x.performed check_e953b6735b21_5.office check_e953b6735b21_5.matter = .no :=
  missing_iff _ _
example : tests check_e953b6735b21_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281773dc5800
原文节选
第五条（节选）　城市管理部门负责户外广告和招牌设置的管理工作。
直接负责事项
-/
def check_4cf09c1a358b_5 : Rule := ⟨.direct, "城市管理部门", "户外广告和招牌设置的管理工作"⟩
theorem rule_4cf09c1a358b_5 (x : Record) :
    assess check_4cf09c1a358b_5 x = .missing ↔
      x.inScope check_4cf09c1a358b_5.office check_4cf09c1a358b_5.matter = .yes ∧
      allocation check_4cf09c1a358b_5 x = .yes ∧ x.performed check_4cf09c1a358b_5.office check_4cf09c1a358b_5.matter = .no :=
  missing_iff _ _
example : tests check_4cf09c1a358b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df5053c47e5
原文节选
第五条（节选）　自然资源和城乡建设主管部门负责新建房屋建筑及其附属工程施工、配套装饰装修工程施工、矿产资源开采、预拌混凝土和预拌砂浆生产以及储备土地等扬尘污染防治的监督管理。
直接负责事项
-/
def check_07c1cb5ad336_5 : Rule := ⟨.direct, "自然资源和城乡建设主管部门", "新建房屋建筑及其附属工程施工、配套装饰装修工程施工、矿产资源开采、预拌混凝土和预拌砂浆生产以及储备土地等扬尘污染防治的监督管理"⟩
theorem rule_07c1cb5ad336_5 (x : Record) :
    assess check_07c1cb5ad336_5 x = .missing ↔
      x.inScope check_07c1cb5ad336_5.office check_07c1cb5ad336_5.matter = .yes ∧
      allocation check_07c1cb5ad336_5 x = .yes ∧ x.performed check_07c1cb5ad336_5.office check_07c1cb5ad336_5.matter = .no :=
  missing_iff _ _
example : tests check_07c1cb5ad336_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《鄂州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830253f73ac
原文节选
第五条（节选）　市、区（开发区）人民政府（管委会）及其相关职能部门、乡镇人民政府、街道办事处、村（居）民委员会应当按照各自职责做好文明行为促进工作。
职责分工事项
-/
def check_abfb1bdaf2ed_5 : Rule := ⟨.allocated, "市、区（开发区）人民政府（管委会）及其相关职能部门、乡镇人民政府、街道办事处、村（居）民委员会", "做好文明行为促进工作"⟩
theorem rule_abfb1bdaf2ed_5 (x : Record) :
    assess check_abfb1bdaf2ed_5 x = .missing ↔
      x.inScope check_abfb1bdaf2ed_5.office check_abfb1bdaf2ed_5.matter = .yes ∧
      allocation check_abfb1bdaf2ed_5 x = .yes ∧ x.performed check_abfb1bdaf2ed_5.office check_abfb1bdaf2ed_5.matter = .no :=
  missing_iff _ _
example : tests check_abfb1bdaf2ed_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂州市现代物流业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a5343422f2698
原文节选
第五条（节选）　发展改革、交通运输、商务、邮政管理、自然资源和城乡建设、经济和信息化、农业农村、数据、应急管理、市场监督管理、统计等部门在各自职责范围内负责现代物流业发展促进工作。
职责分工事项
-/
def check_f56d63836b01_5 : Rule := ⟨.allocated, "发展改革、交通运输、商务、邮政管理、自然资源和城乡建设、经济和信息化、农业农村、数据、应急管理、市场监督管理、统计等部门", "负责现代物流业发展促进工作"⟩
theorem rule_f56d63836b01_5 (x : Record) :
    assess check_f56d63836b01_5 x = .missing ↔
      x.inScope check_f56d63836b01_5.office check_f56d63836b01_5.matter = .yes ∧
      allocation check_f56d63836b01_5 x = .yes ∧ x.performed check_f56d63836b01_5.office check_f56d63836b01_5.matter = .no :=
  missing_iff _ _
example : tests check_f56d63836b01_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第五条（节选）　发展改革、财政、住房和城市更新、城市管理、文化和旅游、卫生健康等主管部门按照各自职责做好长港河保护工作。
职责分工事项
-/
def check_749cfb72197b_5 : Rule := ⟨.allocated, "发展改革、财政、住房和城市更新、城市管理、文化和旅游、卫生健康等主管部门", "做好长港河保护工作"⟩
theorem rule_749cfb72197b_5 (x : Record) :
    assess check_749cfb72197b_5 x = .missing ↔
      x.inScope check_749cfb72197b_5.office check_749cfb72197b_5.matter = .yes ∧
      allocation check_749cfb72197b_5 x = .yes ∧ x.performed check_749cfb72197b_5.office check_749cfb72197b_5.matter = .no :=
  missing_iff _ _
example : tests check_749cfb72197b_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第九条（节选）　市场监督管理、自然资源和城乡建设、住房和城市更新、公安等部门在各自职责范围内，对餐饮服务业油烟污染防治实施监督管理。
职责分工事项
-/
def check_641d34ee6e63_9 : Rule := ⟨.allocated, "市场监督管理、自然资源和城乡建设、住房和城市更新、公安等部门", "对餐饮服务业油烟污染防治实施监督管理"⟩
theorem rule_641d34ee6e63_9 (x : Record) :
    assess check_641d34ee6e63_9 x = .missing ↔
      x.inScope check_641d34ee6e63_9.office check_641d34ee6e63_9.matter = .yes ∧
      allocation check_641d34ee6e63_9 x = .yes ∧ x.performed check_641d34ee6e63_9.office check_641d34ee6e63_9.matter = .no :=
  missing_iff _ _
example : tests check_641d34ee6e63_9 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
