import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《滁州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019081b6508934ff
原文节选
第三十条（节选）　物业服务人应当按照物业服务合同的约定，履行车辆停放管理义务，并加强巡查，
并列行为核对
-/
def check_a25b383dc692_30 : Rule := ⟨"物业服务人", "按照物业服务合同的约定，履行车辆停放管理义务", .none, "加强巡查"⟩
theorem rule_a25b383dc692_30 (e : Evidence) :
    review check_a25b383dc692_30 e = .met ↔ fulfilled check_a25b383dc692_30 e :=
  met_iff check_a25b383dc692_30 e
example : tests check_a25b383dc692_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《滁州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cdb00ddba4eda
原文节选
第二十条（节选）　配套绿化工程因季节原因不能同步交付使用的，应当向城市绿化行政主管部门备案，并在此后的第一个绿化季节完成绿化，
并列行为核对
-/
def check_49cd2bc0ffd3_20 : Rule := ⟨"配套绿化工程因季节原因不能同步交付使用的，", "向城市绿化行政主管部门备案", .none, "在此后的第一个绿化季节完成绿化"⟩
theorem rule_49cd2bc0ffd3_20 (e : Evidence) :
    review check_49cd2bc0ffd3_20 e = .met ↔ fulfilled check_49cd2bc0ffd3_20 e :=
  met_iff check_49cd2bc0ffd3_20 e
example : tests check_49cd2bc0ffd3_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第十七条（节选）　市、县、区人民政府应当组织有关部门建立饮用水水源保护联合监测、联合执法、应急联动、信息共享的协作机制,并督促乡镇人民政府、街道办事处及有关部门落实饮用水水源监管职责。
并列行为核对
-/
def check_ce9b5e1b2b82_17 : Rule := ⟨"市、县、区人民政府", "组织有关部门建立饮用水水源保护联合监测、联合执法、应急联动、信息共享的协作机制,", .none, "督促乡镇人民政府、街道办事处及有关部门落实饮用水水源监管职责"⟩
theorem rule_ce9b5e1b2b82_17 (e : Evidence) :
    review check_ce9b5e1b2b82_17 e = .met ↔ fulfilled check_ce9b5e1b2b82_17 e :=
  met_iff check_ce9b5e1b2b82_17 e
example : tests check_ce9b5e1b2b82_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《滁州市市区饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eaf7552a81
原文节选
第二十五条（节选）　市及受益县、区财政部门应当安排饮用水水源保护和生态保护补偿专项资金，并纳入年度财政预算，
并列行为核对
-/
def check_ce9b5e1b2b82_25 : Rule := ⟨"市及受益县、区财政部门", "安排饮用水水源保护和生态保护补偿专项资金", .none, "纳入年度财政预算"⟩
theorem rule_ce9b5e1b2b82_25 (e : Evidence) :
    review check_ce9b5e1b2b82_25 e = .met ↔ fulfilled check_ce9b5e1b2b82_25 e :=
  met_iff check_ce9b5e1b2b82_25 e
example : tests check_ce9b5e1b2b82_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第十条（节选）　从事房屋建筑、建（构）筑物拆除、市政基础设施工程施工、河道整治、公路建设等施工单位，应当承担工程施工期间的扬尘污染防治责任，制定、落实具体的扬尘污染防治实施方案，并向有关监督管理部门备案。
并列行为核对
-/
def check_ad7f44e6dc70_10 : Rule := ⟨"从事房屋建筑、建（构）筑物拆除、市政基础设施工程施工、河道整治、公路建设等施工单位，", "承担工程施工期间的扬尘污染防治责任，制定、落实具体的扬尘污染防治实施方案", .none, "向有关监督管理部门备案"⟩
theorem rule_ad7f44e6dc70_10 (e : Evidence) :
    review check_ad7f44e6dc70_10 e = .met ↔ fulfilled check_ad7f44e6dc70_10 e :=
  met_iff check_ad7f44e6dc70_10 e
example : tests check_ad7f44e6dc70_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
