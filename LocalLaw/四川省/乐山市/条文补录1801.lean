import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第二十二条（节选）　市人民政府应当根据乐山历史文化名城保护规划要求，采取有效措施加强对以桂花楼皇华台历史文化街区、文庙老霄顶历史地段和嘉州古城墙等为代表的嘉州古城历史遗存的保护利用，
依明示要求办理
-/
def check_97f6520b1cbd_22 : Rule := ⟨"市人民政府", .instruction, "根据乐山历史文化名城保护规划要求", "采取有效措施加强对以桂花楼皇华台历史文化街区、文庙老霄顶历史地段和嘉州古城墙等为代表的嘉州古城历史遗存的保护利用"⟩
theorem rule_97f6520b1cbd_22 (e : Evidence) :
    review check_97f6520b1cbd_22 e = .missing ↔ gap check_97f6520b1cbd_22 e :=
  gap_iff check_97f6520b1cbd_22 e
example : tests check_97f6520b1cbd_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第二十六条（节选）　市人民政府应当根据规划和生态环境保护的要求，组织市中区人民政府、乐山大佛保护管理机构和发展改革、经济信息化、自然资源、生态环境、文化旅游、林业园林等有关部门制定产业和建设项目准入负面清单，
依明示要求办理
-/
def check_97f6520b1cbd_26 : Rule := ⟨"市人民政府", .instruction, "根据规划和生态环境保护的要求", "组织市中区人民政府、乐山大佛保护管理机构和发展改革、经济信息化、自然资源、生态环境、文化旅游、林业园林等有关部门制定产业和建设项目准入负面清单"⟩
theorem rule_97f6520b1cbd_26 (e : Evidence) :
    review check_97f6520b1cbd_26 e = .missing ↔ gap check_97f6520b1cbd_26 e :=
  gap_iff check_97f6520b1cbd_26 e
example : tests check_97f6520b1cbd_26 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乐山市主城区规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b81ffe25866
原文节选
第十七条（节选）　主城区范围内属于城镇开发边界外的区域应当按照国家和省有关规定，加快建设宜居宜业和美乡村，
依明示要求办理
-/
def check_df4e2491fc71_17 : Rule := ⟨"主城区范围内属于城镇开发边界外的区域", .instruction, "按照国家和省有关规定", "加快建设宜居宜业和美乡村"⟩
theorem rule_df4e2491fc71_17 (e : Evidence) :
    review check_df4e2491fc71_17 e = .missing ↔ gap check_df4e2491fc71_17 e :=
  gap_iff check_df4e2491fc71_17 e
example : tests check_df4e2491fc71_17 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第二十四条（节选）　从事新区开发、旧区改造和住宅小区开发建设的单位和机关、团体、学校、医院、企事业单位、公共场所经营管理单位、物业小区，应当按照城市卫生设施配备标准和生活垃圾分类的要求，设置统一标识的垃圾容器以及其他配套的环境卫生设施，
依明示要求办理
-/
def check_2aaf9b5d74ea_24 : Rule := ⟨"从事新区开发、旧区改造和住宅小区开发建设的单位和机关、团体、学校、医院、企事业单位、公共场所经营管理单位、物业小区，", .instruction, "按照城市卫生设施配备标准和生活垃圾分类的要求", "设置统一标识的垃圾容器以及其他配套的环境卫生设施"⟩
theorem rule_2aaf9b5d74ea_24 (e : Evidence) :
    review check_2aaf9b5d74ea_24 e = .missing ↔ gap check_2aaf9b5d74ea_24 e :=
  gap_iff check_2aaf9b5d74ea_24 e
example : tests check_2aaf9b5d74ea_24 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乐山市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13eae9e456aec
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当根据城市空间承载能力、停放设施资源、公众出行需求和交通规划要求，规范互联网租赁车辆经营，
依明示要求办理
-/
def check_2aaf9b5d74ea_32 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "根据城市空间承载能力、停放设施资源、公众出行需求和交通规划要求", "规范互联网租赁车辆经营"⟩
theorem rule_2aaf9b5d74ea_32 (e : Evidence) :
    review check_2aaf9b5d74ea_32 e = .missing ↔ gap check_2aaf9b5d74ea_32 e :=
  gap_iff check_2aaf9b5d74ea_32 e
example : tests check_2aaf9b5d74ea_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乐山市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e9bdcde3cf4
原文节选
第十二条（节选）　畜禽养殖者应当根据养殖规模和污染防治要求，采取合理设置防护距离、控制养殖密度、加强圈舍通风、保持合理清粪频次、覆盖恶臭发生源、密闭处理污染物等措施，
依明示要求办理
-/
def check_5e7772b01814_12 : Rule := ⟨"畜禽养殖者", .instruction, "根据养殖规模和污染防治要求", "采取合理设置防护距离、控制养殖密度、加强圈舍通风、保持合理清粪频次、覆盖恶臭发生源、密闭处理污染物等措施"⟩
theorem rule_5e7772b01814_12 (e : Evidence) :
    review check_5e7772b01814_12 e = .missing ↔ gap check_5e7772b01814_12 e :=
  gap_iff check_5e7772b01814_12 e
example : tests check_5e7772b01814_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《乐山市集中式饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9dac2f696a
原文节选
第十条（节选）　市、县（市、区）人民政府应当按照国家相关技术规范，组织编制集中式饮用水水源保护区划定和调整方案。
依明示要求办理
-/
def check_ee8a81935659_10 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照国家相关技术规范", "组织编制集中式饮用水水源保护区划定和调整方案"⟩
theorem rule_ee8a81935659_10 (e : Evidence) :
    review check_ee8a81935659_10 e = .missing ↔ gap check_ee8a81935659_10 e :=
  gap_iff check_ee8a81935659_10 e
example : tests check_ee8a81935659_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第三十条（节选）　乐山市人民政府应当根据规划和生态环境保护的要求，组织峨眉山市人民政府、峨眉山保护管理机构和发展改革、经济信息化、自然资源、生态环境、文化旅游、林业园林等有关部门制定产业和建设项目准入负面清单，
依明示要求办理
-/
def check_6ddf28d3f5e0_30 : Rule := ⟨"乐山市人民政府", .instruction, "根据规划和生态环境保护的要求", "组织峨眉山市人民政府、峨眉山保护管理机构和发展改革、经济信息化、自然资源、生态环境、文化旅游、林业园林等有关部门制定产业和建设项目准入负面清单"⟩
theorem rule_6ddf28d3f5e0_30 (e : Evidence) :
    review check_6ddf28d3f5e0_30 e = .missing ↔ gap check_6ddf28d3f5e0_30 e :=
  gap_iff check_6ddf28d3f5e0_30 e
example : tests check_6ddf28d3f5e0_30 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement
