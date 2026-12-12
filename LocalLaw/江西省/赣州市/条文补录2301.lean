import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《赣南客家围屋保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec60db2f6f3c
原文节选
第十六条（节选）　赣南客家围屋保护名录自公布之日起一年内，所在地县级人民政府应当组织文物、自然资源等有关部门编制赣南客家围屋保护发展规划，报市人民政府批准并向社会公布。
并列公开核对
-/
def check_c6344acd3aa4_16 : Rule := ⟨"赣南客家围屋保护名录自公布之日起一年内，所在地县级人民政府", "组织文物、自然资源等有关部门编制赣南客家围屋保护发展规划，报市人民政府批准", .audience "向社会", "公布"⟩
theorem rule_c6344acd3aa4_16 (e : Evidence) :
    review check_c6344acd3aa4_16 e = .met ↔ fulfilled check_c6344acd3aa4_16 e :=
  met_iff check_c6344acd3aa4_16 e
example : tests check_c6344acd3aa4_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第十五条（节选）　农村住房建设应当依法取得乡村建设规划许可证和农村宅基地批准书，并按照许可和审批的内容进行建设。
并列行为核对
-/
def check_714b3f54f059_15 : Rule := ⟨"农村住房建设", "依法取得乡村建设规划许可证和农村宅基地批准书", .none, "按照许可和审批的内容进行建设"⟩
theorem rule_714b3f54f059_15 (e : Evidence) :
    review check_714b3f54f059_15 e = .met ↔ fulfilled check_714b3f54f059_15 e :=
  met_iff check_714b3f54f059_15 e
example : tests check_714b3f54f059_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第三十三条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当对农村建筑工匠开展专业技能和安全知识等培训，建立农村建筑工匠数据库，并依法实行信息公开。
并列依据核对
-/
def check_714b3f54f059_33 : Rule := ⟨"县（市、区）人民政府住房和城乡建设主管部门", "对农村建筑工匠开展专业技能和安全知识等培训，建立农村建筑工匠数据库", .legalBasis "依法", "实行信息公开"⟩
theorem rule_714b3f54f059_33 (e : Evidence) :
    review check_714b3f54f059_33 e = .met ↔ fulfilled check_714b3f54f059_33 e :=
  met_iff check_714b3f54f059_33 e
example : tests check_714b3f54f059_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《赣州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8afacc36026
原文节选
第三十四条（节选）　承运建筑垃圾的运输车辆应当安装车载定位装置并保持正常使用，
并列行为核对
-/
def check_cbe634df6daf_34 : Rule := ⟨"承运建筑垃圾的运输车辆", "安装车载定位装置", .none, "保持正常使用"⟩
theorem rule_cbe634df6daf_34 (e : Evidence) :
    review check_cbe634df6daf_34 e = .met ↔ fulfilled check_cbe634df6daf_34 e :=
  met_iff check_cbe634df6daf_34 e
example : tests check_cbe634df6daf_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《赣州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8b379017f24
原文节选
第二十一条（节选）　从事石材加工等活动，应当设置封闭车间，并采取洒水、喷淋等防尘措施，
并列行为核对
-/
def check_7c48223a669e_21 : Rule := ⟨"从事石材加工等活动，", "设置封闭车间", .none, "采取洒水、喷淋等防尘措施"⟩
theorem rule_7c48223a669e_21 (e : Evidence) :
    review check_7c48223a669e_21 e = .met ↔ fulfilled check_7c48223a669e_21 e :=
  met_iff check_7c48223a669e_21 e
example : tests check_7c48223a669e_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第十三条（节选）　在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域，开办可能造成水土流失的生产建设项目，生产建设单位应当依法编制水土保持方案，并报县级以上人民政府水行政主管部门审批。
并列行为核对
-/
def check_184970c0b804_13 : Rule := ⟨"在山区、丘陵区、风沙区以及水土保持规划确定的容易发生水土流失的其他区域，开办可能造成水土流失的生产建设项目，生产建设单位", "依法编制水土保持方案", .none, "报县级以上人民政府水行政主管部门审批"⟩
theorem rule_184970c0b804_13 (e : Evidence) :
    review check_184970c0b804_13 e = .met ↔ fulfilled check_184970c0b804_13 e :=
  met_iff check_184970c0b804_13 e
example : tests check_184970c0b804_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第二十条（节选）　市、县级人民政府应当按照属地管理和分级负担原则，将水土保持生态效益补偿纳入本行政区域的生态效益补偿范围，并安排一定生态效益补偿资金用于水土流失预防和治理。
并列行为核对
-/
def check_184970c0b804_20 : Rule := ⟨"市、县级人民政府", "按照属地管理和分级负担原则，将水土保持生态效益补偿纳入本行政区域的生态效益补偿范围", .none, "安排一定生态效益补偿资金用于水土流失预防和治理"⟩
theorem rule_184970c0b804_20 (e : Evidence) :
    review check_184970c0b804_20 e = .met ↔ fulfilled check_184970c0b804_20 e :=
  met_iff check_184970c0b804_20 e
example : tests check_184970c0b804_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第二十七条（节选）　市、县（市、区）人民政府有关部门应当按照行政管理职能，依法建立健全行政调解组织，开展行政调解活动，并向社会公告行政调解事项目录。
并列公开核对
-/
def check_12aaa2da370d_27 : Rule := ⟨"市、县（市、区）人民政府有关部门", "按照行政管理职能，依法建立健全行政调解组织，开展行政调解活动", .audience "向社会", "公告行政调解事项目录"⟩
theorem rule_12aaa2da370d_27 (e : Evidence) :
    review check_12aaa2da370d_27 e = .met ↔ fulfilled check_12aaa2da370d_27 e :=
  met_iff check_12aaa2da370d_27 e
example : tests check_12aaa2da370d_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《赣州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e1bcf998b572a
原文节选
第二十七条（节选）　市、县级人民政府生态环境等主管部门应当对饮用水水源保护区、准保护区和饮用水供水单位周边区域的环境状况和污染风险定期进行调查评估，筛查可能存在的污染风险因素,并采取相应的风险防范措施。
并列行为核对
-/
def check_a65a7667c67c_27 : Rule := ⟨"市、县级人民政府生态环境等主管部门", "对饮用水水源保护区、准保护区和饮用水供水单位周边区域的环境状况和污染风险定期进行调查评估，筛查可能存在的污染风险因素,", .none, "采取相应的风险防范措施"⟩
theorem rule_a65a7667c67c_27 (e : Evidence) :
    review check_a65a7667c67c_27 e = .met ↔ fulfilled check_a65a7667c67c_27 e :=
  met_iff check_a65a7667c67c_27 e
example : tests check_a65a7667c67c_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
