import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《镇江市农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e01388444443
原文节选
第十七条（节选）　市交通运输主管部门应当随机抽取建设项目，随机选派检查人员，对农村公路建设项目进行监督检查，并将检查情况向社会公开。
并列行为核对
-/
def check_55469f52a95f_17 : Rule := ⟨"市交通运输主管部门", "随机抽取建设项目，随机选派检查人员，对农村公路建设项目进行监督检查", .none, "将检查情况向社会公开"⟩
theorem rule_55469f52a95f_17 (e : Evidence) :
    review check_55469f52a95f_17 e = .met ↔ fulfilled check_55469f52a95f_17 e :=
  met_iff check_55469f52a95f_17 e
example : tests check_55469f52a95f_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《镇江市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
原文节选
第二十三条（节选）　农贸市场开办者应当在醒目位置设置符合要求的公平秤，供消费者无偿使用，并负责保管、维修和定期送检。
并列行为核对
-/
def check_2b7ce37ec522_23 : Rule := ⟨"农贸市场开办者", "在醒目位置设置符合要求的公平秤，供消费者无偿使用", .none, "负责保管、维修和定期送检"⟩
theorem rule_2b7ce37ec522_23 (e : Evidence) :
    review check_2b7ce37ec522_23 e = .met ↔ fulfilled check_2b7ce37ec522_23 e :=
  met_iff check_2b7ce37ec522_23 e
example : tests check_2b7ce37ec522_23 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《镇江市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738b6eaa0e2f
原文节选
第九条（节选）　南朝陵墓石刻保护规划应当依法编制，依照法定程序批准后公布实施，并报请备案。
并列行为核对
-/
def check_c90b427a2c0c_9 : Rule := ⟨"南朝陵墓石刻保护规划", "依法编制，依照法定程序批准后公布实施", .none, "报请备案"⟩
theorem rule_c90b427a2c0c_9 (e : Evidence) :
    review check_c90b427a2c0c_9 e = .met ↔ fulfilled check_c90b427a2c0c_9 e :=
  met_iff check_c90b427a2c0c_9 e
example : tests check_c90b427a2c0c_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第九条（节选）　历史文化街区、历史文化名镇、历史文化名村、传统村落、历史地段、历史建筑、传统风貌建筑的保护规划应当划定核心保护范围和建设控制地带，并设立界标，
并列行为核对
-/
def check_cb9e1d1b3a21_9 : Rule := ⟨"历史文化街区、历史文化名镇、历史文化名村、传统村落、历史地段、历史建筑、传统风貌建筑的保护规划", "划定核心保护范围和建设控制地带", .none, "设立界标"⟩
theorem rule_cb9e1d1b3a21_9 (e : Evidence) :
    review check_cb9e1d1b3a21_9 e = .met ↔ fulfilled check_cb9e1d1b3a21_9 e :=
  met_iff check_cb9e1d1b3a21_9 e
example : tests check_cb9e1d1b3a21_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《镇江市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc10d8e50076f
原文节选
第三十一条（节选）　市、县级市人民政府应当组织有关部门，收集、挖掘、整理保护名录中保护对象的历史资料信息，建立档案，并持续补充完善，
并列行为核对
-/
def check_cb9e1d1b3a21_31 : Rule := ⟨"市、县级市人民政府", "组织有关部门，收集、挖掘、整理保护名录中保护对象的历史资料信息，建立档案", .none, "持续补充完善"⟩
theorem rule_cb9e1d1b3a21_31 (e : Evidence) :
    review check_cb9e1d1b3a21_31 e = .met ↔ fulfilled check_cb9e1d1b3a21_31 e :=
  met_iff check_cb9e1d1b3a21_31 e
example : tests check_cb9e1d1b3a21_31 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第八条（节选）　建设单位依法对配套建设的工业固体废物污染环境防治设施进行验收时，应当按照经批准的生态环境影响报告书、生态环境影响报告表和实际建设运行情况，形成工业固体废物产生、贮存、利用和处置情况、环境风险防范措施等相关验收报告，并向社会公开。
并列公开核对
-/
def check_422cbb0e73f5_8 : Rule := ⟨"建设单位依法对配套建设的工业固体废物污染环境防治设施进行验收时，", "按照经批准的生态环境影响报告书、生态环境影响报告表和实际建设运行情况，形成工业固体废物产生、贮存、利用和处置情况、环境风险防范措施等相关验收报告", .audience "向社会", "公开"⟩
theorem rule_422cbb0e73f5_8 (e : Evidence) :
    review check_422cbb0e73f5_8 e = .met ↔ fulfilled check_422cbb0e73f5_8 e :=
  met_iff check_422cbb0e73f5_8 e
example : tests check_422cbb0e73f5_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《镇江市房屋安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585369b931355
原文节选
第三十九条（节选）　住房和城乡建设部门应当围绕抗震加固、节能低碳等重点改造领域，加强新技术、新工艺和新材料的推广应用，并将其纳入房屋安全信息平台为公众提供查询服务，
并列行为核对
-/
def check_c5fafa6f8ab2_39 : Rule := ⟨"住房和城乡建设部门", "围绕抗震加固、节能低碳等重点改造领域，加强新技术、新工艺和新材料的推广应用", .none, "将其纳入房屋安全信息平台为公众提供查询服务"⟩
theorem rule_c5fafa6f8ab2_39 (e : Evidence) :
    review check_c5fafa6f8ab2_39 e = .met ↔ fulfilled check_c5fafa6f8ab2_39 e :=
  met_iff check_c5fafa6f8ab2_39 e
example : tests check_c5fafa6f8ab2_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《镇江市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588731209528c
原文节选
第十二条（节选）　安装载人电梯，建设单位应当配置具有安全管理运行参数采集和网络远程传输等功能的智能化装置，实现电梯轿厢内公共移动通信网络信号覆盖，并在电梯机房内安装满足电梯安全运行需要的空气调节器。
并列行为核对
-/
def check_e68a25aa4d11_12 : Rule := ⟨"安装载人电梯，建设单位", "配置具有安全管理运行参数采集和网络远程传输等功能的智能化装置，实现电梯轿厢内公共移动通信网络信号覆盖", .none, "在电梯机房内安装满足电梯安全运行需要的空气调节器"⟩
theorem rule_e68a25aa4d11_12 (e : Evidence) :
    review check_e68a25aa4d11_12 e = .met ↔ fulfilled check_e68a25aa4d11_12 e :=
  met_iff check_e68a25aa4d11_12 e
example : tests check_e68a25aa4d11_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
