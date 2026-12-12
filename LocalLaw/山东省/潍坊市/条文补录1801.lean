import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第十九条（节选）　市、县（市、区）大数据主管部门应当按照统一标准和规定，组织编制本级公共数据目录，
依明示要求办理
-/
def check_a219ed69cdee_19 : Rule := ⟨"市、县（市、区）大数据主管部门", .instruction, "按照统一标准和规定", "组织编制本级公共数据目录"⟩
theorem rule_a219ed69cdee_19 (e : Evidence) :
    review check_a219ed69cdee_19 e = .missing ↔ gap check_a219ed69cdee_19 e :=
  gap_iff check_a219ed69cdee_19 e
example : tests check_a219ed69cdee_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《潍坊市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075beaefc7c0a
原文节选
第十条（节选）　城市绿化行政主管部门应当按照城市绿地系统规划，编制年度城市绿化建设和养护计划，
依明示要求办理
-/
def check_4dd4e4997210_10 : Rule := ⟨"城市绿化行政主管部门", .instruction, "按照城市绿地系统规划", "编制年度城市绿化建设和养护计划"⟩
theorem rule_4dd4e4997210_10 (e : Evidence) :
    review check_4dd4e4997210_10 e = .missing ↔ gap check_4dd4e4997210_10 e :=
  gap_iff check_4dd4e4997210_10 e
example : tests check_4dd4e4997210_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第三十七条（节选）　工会、共产主义青年团、妇女联合会等群团组织应当根据各自章程规定，发挥自身优势，
依明示要求办理
-/
def check_13f2540452ed_37 : Rule := ⟨"工会、共产主义青年团、妇女联合会等群团组织", .instruction, "根据各自章程规定", "发挥自身优势"⟩
theorem rule_13f2540452ed_37 (e : Evidence) :
    review check_13f2540452ed_37 e = .missing ↔ gap check_13f2540452ed_37 e :=
  gap_iff check_13f2540452ed_37 e
example : tests check_13f2540452ed_37 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第十五条（节选）　市人民政府应当根据海岸带保护专项规划，设立海岸带标识，
依明示要求办理
-/
def check_52b38420a9d9_15 : Rule := ⟨"市人民政府", .instruction, "根据海岸带保护专项规划", "设立海岸带标识"⟩
theorem rule_52b38420a9d9_15 (e : Evidence) :
    review check_52b38420a9d9_15 e = .missing ↔ gap check_52b38420a9d9_15 e :=
  gap_iff check_52b38420a9d9_15 e
example : tests check_52b38420a9d9_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第二十二条（节选）　市人民政府应当按照海岸带保护与利用规划要求，科学合理划定海岸建筑退缩线距离。
依明示要求办理
-/
def check_52b38420a9d9_22 : Rule := ⟨"市人民政府", .instruction, "按照海岸带保护与利用规划要求", "科学合理划定海岸建筑退缩线距离"⟩
theorem rule_52b38420a9d9_22 (e : Evidence) :
    review check_52b38420a9d9_22 e = .missing ↔ gap check_52b38420a9d9_22 e :=
  gap_iff check_52b38420a9d9_22 e
example : tests check_52b38420a9d9_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第三十一条（节选）　公共休闲场所管理单位应当按照海岸带保护要求建立健全管理制度，科学合理设置服务项目，
依明示要求办理
-/
def check_52b38420a9d9_31 : Rule := ⟨"公共休闲场所管理单位", .instruction, "按照海岸带保护要求建立健全管理制度", "科学合理设置服务项目"⟩
theorem rule_52b38420a9d9_31 (e : Evidence) :
    review check_52b38420a9d9_31 e = .missing ↔ gap check_52b38420a9d9_31 e :=
  gap_iff check_52b38420a9d9_31 e
example : tests check_52b38420a9d9_31 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《潍坊市海绵城市建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6f6a848711c5
原文节选
第十一条（节选）　城市新建区域应当按照海绵城市专项规划和建设要求，进行连片建设和全过程管控。
依明示要求办理
-/
def check_4d56495935c9_11 : Rule := ⟨"城市新建区域", .instruction, "按照海绵城市专项规划和建设要求", "进行连片建设和全过程管控"⟩
theorem rule_4d56495935c9_11 (e : Evidence) :
    review check_4d56495935c9_11 e = .missing ↔ gap check_4d56495935c9_11 e :=
  gap_iff check_4d56495935c9_11 e
example : tests check_4d56495935c9_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第二十四条（节选）　公众聚集场所和使用年限超过十五年的电梯，电梯使用单位和维护保养单位应当根据电梯运行的实际状况，协商确定增加维护保养频次和项目。
根据实际情况办理
-/
def check_fc4a37c559f5_24 : Rule := ⟨"公众聚集场所和使用年限超过十五年的电梯，电梯使用单位和维护保养单位", .circumstance, "根据电梯运行的实际状况", "协商确定增加维护保养频次和项目"⟩
theorem rule_fc4a37c559f5_24 (e : Evidence) :
    review check_fc4a37c559f5_24 e = .missing ↔ gap check_fc4a37c559f5_24 e :=
  gap_iff check_fc4a37c559f5_24 e
example : tests check_fc4a37c559f5_24 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《潍坊市风筝文化产业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019153d9ae8f067f
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当按照方便公众参与的原则，合理规划建设群众性风筝放飞场地，
依明示要求办理
-/
def check_167b85096c28_21 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照方便公众参与的原则", "合理规划建设群众性风筝放飞场地"⟩
theorem rule_167b85096c28_21 (e : Evidence) :
    review check_167b85096c28_21 e = .missing ↔ gap check_167b85096c28_21 e :=
  gap_iff check_167b85096c28_21 e
example : tests check_167b85096c28_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
