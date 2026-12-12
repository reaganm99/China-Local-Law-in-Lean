import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《鹤壁市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1c95945405
原文节选
第二十条（节选）　市、卫河流域县级人民政府水行政主管部门应当会同生态环境主管部门和海河水利委员会及其所属管理机构，按照国家、省确定的卫河流域生态流量目标，制定本行政区内生态流量保障方案并组织实施。
并列行为核对
-/
def check_856b8d6d6417_20 : Rule := ⟨"市、卫河流域县级人民政府水行政主管部门", "会同生态环境主管部门和海河水利委员会及其所属管理机构，按照国家、省确定的卫河流域生态流量目标，制定本行政区内生态流量保障方案", .none, "组织实施"⟩
theorem rule_856b8d6d6417_20 (e : Evidence) :
    review check_856b8d6d6417_20 e = .met ↔ fulfilled check_856b8d6d6417_20 e :=
  met_iff check_856b8d6d6417_20 e
example : tests check_856b8d6d6417_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鹤壁市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f16a4ad225e
原文节选
第十一条（节选）　市人民政府水行政主管部门应当根据省人民政府下达的地下水取用水总量控制和水位控制指标，制定市、县（区）地下水取用水总量控制和水位控制指标，并在此基础上制定地下水年度取用水计划。
并列行为核对
-/
def check_dbaa281283b3_11 : Rule := ⟨"市人民政府水行政主管部门", "根据省人民政府下达的地下水取用水总量控制和水位控制指标，制定市、县（区）地下水取用水总量控制和水位控制指标", .none, "在此基础上制定地下水年度取用水计划"⟩
theorem rule_dbaa281283b3_11 (e : Evidence) :
    review check_dbaa281283b3_11 e = .met ↔ fulfilled check_dbaa281283b3_11 e :=
  met_iff check_dbaa281283b3_11 e
example : tests check_dbaa281283b3_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第十五条（节选）　立法规划、立法计划应当印发常务委员会组成人员并向社会公布。
并列公开核对
-/
def check_5839faa4836e_15 : Rule := ⟨"立法规划、立法计划", "印发常务委员会组成人员", .audience "向社会", "公布"⟩
theorem rule_5839faa4836e_15 (e : Evidence) :
    review check_5839faa4836e_15 e = .met ↔ fulfilled check_5839faa4836e_15 e :=
  met_iff check_5839faa4836e_15 e
example : tests check_5839faa4836e_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第二十七条（节选）　提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的资料。
并列行为核对
-/
def check_5839faa4836e_27 : Rule := ⟨"提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的资料"⟩
theorem rule_5839faa4836e_27 (e : Evidence) :
    review check_5839faa4836e_27 e = .met ↔ fulfilled check_5839faa4836e_27 e :=
  met_iff check_5839faa4836e_27 e
example : tests check_5839faa4836e_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第十二条（节选）　改建建筑物阳台应当经城乡规划行政主管部门批准，并符合城市容貌标准。
并列行为核对
-/
def check_c9df224107f8_12 : Rule := ⟨"改建建筑物阳台", "经城乡规划行政主管部门批准", .none, "符合城市容貌标准"⟩
theorem rule_c9df224107f8_12 (e : Evidence) :
    review check_c9df224107f8_12 e = .met ↔ fulfilled check_c9df224107f8_12 e :=
  met_iff check_c9df224107f8_12 e
example : tests check_c9df224107f8_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《鹤壁市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183830e3ee9024a
原文节选
第十五条（节选）　机关、企业、学校以及医院、车站、商场、公园等公共场所应当设置电动自行车停放区域，并按照有关规定配套建设充电设施。
并列行为核对
-/
def check_9360361b7127_15 : Rule := ⟨"机关、企业、学校以及医院、车站、商场、公园等公共场所", "设置电动自行车停放区域", .none, "按照有关规定配套建设充电设施"⟩
theorem rule_9360361b7127_15 (e : Evidence) :
    review check_9360361b7127_15 e = .met ↔ fulfilled check_9360361b7127_15 e :=
  met_iff check_9360361b7127_15 e
example : tests check_9360361b7127_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
