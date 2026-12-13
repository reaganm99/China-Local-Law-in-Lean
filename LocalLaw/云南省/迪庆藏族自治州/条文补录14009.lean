import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《迪庆藏族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601928a204f8013a9
原文节选
第六条（节选）　乡（镇）人民政府负责组织实施本行政区域内的乡村清洁工作，主要职责是：（一）制定乡村清洁工作方案和措施；（二）组织或者协助实施垃圾、污水处理和乡村卫生公厕等乡村清洁基础设施建设，并进行日常维护和管理；（三）组织开展垃圾清扫、分类收集、转运和处理，分区分类推进乡村污水治理；（四）建立完善乡村清洁经费收支管理制度，对乡村清洁经费收支情况进行监督；（五）建立落实乡村清洁巡查和举报等制度，督促、指导村（居）民委员会和有关单位履行乡村清洁工作职责；（六）监督管理和检查评估乡村清洁工作；（七）组织开展乡村卫生整治和清洁公益活动，维护公共场所环境卫生；（八）其他有关乡村清洁的事项。
职责清单中适用项目的记录
-/
def check_9c91266d1792_6 : Rule :=
  ⟨"乡（镇）人民政府负责组织实施本行政区域内的乡村清洁工作，主要职责是：", .role, ["制定乡村清洁工作方案和措施", "组织或者协助实施垃圾、污水处理和乡村卫生公厕等乡村清洁基础设施建设，并进行日常维护和管理", "组织开展垃圾清扫、分类收集、转运和处理，分区分类推进乡村污水治理", "建立完善乡村清洁经费收支管理制度，对乡村清洁经费收支情况进行监督", "建立落实乡村清洁巡查和举报等制度，督促、指导村（居）民委员会和有关单位履行乡村清洁工作职责", "监督管理和检查评估乡村清洁工作", "组织开展乡村卫生整治和清洁公益活动，维护公共场所环境卫生", "其他有关乡村清洁的事项"]⟩
theorem rule_9c91266d1792_6 (e : Evidence) :
    confirmed check_9c91266d1792_6 e = true ↔ e.sameCase = true ∧ e.common check_9c91266d1792_6.head = .yes ∧
      (∃ s ∈ check_9c91266d1792_6.items, matched check_9c91266d1792_6 e s = true) ∧
      (requiresAll check_9c91266d1792_6.mode = true → ∀ s ∈ check_9c91266d1792_6.items, accounted check_9c91266d1792_6 e s = true) :=
  confirmed_iff check_9c91266d1792_6 e
set_option maxRecDepth 4096 in
example : tests check_9c91266d1792_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第十六条（节选）　代表性传承人享有下列权利：（一）开展知识和技艺传授、艺术创作与生产、展示、表演、学术研究等活动；（二）合理利用非物质文化遗产代表性项目，提供相关产品和服务；（三）依法取得传承、传播或者其他活动相应的报酬；（四）其他与非物质文化遗产保护相关的权利。
列举事项的分项归属
-/
def check_5ec0b2def8e8_16 : Rule :=
  ⟨"代表性传承人享有下列权利：", .candidate, ["开展知识和技艺传授、艺术创作与生产、展示、表演、学术研究等活动", "合理利用非物质文化遗产代表性项目，提供相关产品和服务", "依法取得传承、传播或者其他活动相应的报酬", "其他与非物质文化遗产保护相关的权利"]⟩
theorem rule_5ec0b2def8e8_16 (e : Evidence) :
    confirmed check_5ec0b2def8e8_16 e = true ↔ e.sameCase = true ∧ e.common check_5ec0b2def8e8_16.head = .yes ∧
      (∃ s ∈ check_5ec0b2def8e8_16.items, matched check_5ec0b2def8e8_16 e s = true) ∧
      (requiresAll check_5ec0b2def8e8_16.mode = true → ∀ s ∈ check_5ec0b2def8e8_16.items, accounted check_5ec0b2def8e8_16 e s = true) :=
  confirmed_iff check_5ec0b2def8e8_16 e
set_option maxRecDepth 4096 in
example : tests check_5ec0b2def8e8_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第三十条（节选）　部门联席会议主要履行下列职责：（一）研究制定联合保护措施；（二）联合推进重要项目实施；（三）协调解决突出问题；（四）指导、督促、检查相关部门非物质文化遗产保护和管理工作，检查结果报同级人民政府；（五）其他需要协调解决的重要事项。
职责清单中适用项目的记录
-/
def check_5ec0b2def8e8_30 : Rule :=
  ⟨"部门联席会议主要履行下列职责：", .role, ["研究制定联合保护措施", "联合推进重要项目实施", "协调解决突出问题", "指导、督促、检查相关部门非物质文化遗产保护和管理工作，检查结果报同级人民政府", "其他需要协调解决的重要事项"]⟩
theorem rule_5ec0b2def8e8_30 (e : Evidence) :
    confirmed check_5ec0b2def8e8_30 e = true ↔ e.sameCase = true ∧ e.common check_5ec0b2def8e8_30.head = .yes ∧
      (∃ s ∈ check_5ec0b2def8e8_30.items, matched check_5ec0b2def8e8_30 e s = true) ∧
      (requiresAll check_5ec0b2def8e8_30.mode = true → ∀ s ∈ check_5ec0b2def8e8_30.items, accounted check_5ec0b2def8e8_30 e s = true) :=
  confirmed_iff check_5ec0b2def8e8_30 e
set_option maxRecDepth 4096 in
example : tests check_5ec0b2def8e8_30 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第十条（节选）　城市规划区内禁止下列行为：（一）擅自扩大建筑面积或者在屋顶、地下进行加层；（二）擅自侵占、封堵建筑物公共区域；（三）擅自改变房屋用途和规划技术指标；（四）擅自改造经有关部门标识的具有民族特色风貌的建筑或者重点保护的民居；（五）在城市规划面山区域内进行挖砂采石取土、毁坏林木、围猎等破坏生态环境的行为。
列举禁令的行为命中
-/
def check_1d9ccb0f1607_10 : Rule :=
  ⟨"城市规划区内禁止下列行为：", .prohibited, ["擅自扩大建筑面积或者在屋顶、地下进行加层", "擅自侵占、封堵建筑物公共区域", "擅自改变房屋用途和规划技术指标", "擅自改造经有关部门标识的具有民族特色风貌的建筑或者重点保护的民居", "在城市规划面山区域内进行挖砂采石取土、毁坏林木、围猎等破坏生态环境的行为"]⟩
theorem rule_1d9ccb0f1607_10 (e : Evidence) :
    confirmed check_1d9ccb0f1607_10 e = true ↔ e.sameCase = true ∧ e.common check_1d9ccb0f1607_10.head = .yes ∧
      (∃ s ∈ check_1d9ccb0f1607_10.items, matched check_1d9ccb0f1607_10 e s = true) ∧
      (requiresAll check_1d9ccb0f1607_10.mode = true → ∀ s ∈ check_1d9ccb0f1607_10.items, accounted check_1d9ccb0f1607_10 e s = true) :=
  confirmed_iff check_1d9ccb0f1607_10 e
set_option maxRecDepth 4096 in
example : tests check_1d9ccb0f1607_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第十四条（节选）　禁止下列影响城市供水的行为：（一）擅自在城市规划区内开采地下水；（二）在城市饮用水水源保护区范围内设置排污口、排放污水、倾倒废物以及进行挖砂采石等影响水质的活动。
列举禁令的行为命中
-/
def check_1d9ccb0f1607_14 : Rule :=
  ⟨"禁止下列影响城市供水的行为：", .prohibited, ["擅自在城市规划区内开采地下水", "在城市饮用水水源保护区范围内设置排污口、排放污水、倾倒废物以及进行挖砂采石等影响水质的活动"]⟩
theorem rule_1d9ccb0f1607_14 (e : Evidence) :
    confirmed check_1d9ccb0f1607_14 e = true ↔ e.sameCase = true ∧ e.common check_1d9ccb0f1607_14.head = .yes ∧
      (∃ s ∈ check_1d9ccb0f1607_14.items, matched check_1d9ccb0f1607_14 e s = true) ∧
      (requiresAll check_1d9ccb0f1607_14.mode = true → ∀ s ∈ check_1d9ccb0f1607_14.items, accounted check_1d9ccb0f1607_14 e s = true) :=
  confirmed_iff check_1d9ccb0f1607_14 e
set_option maxRecDepth 4096 in
example : tests check_1d9ccb0f1607_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第十五条（节选）　城市规划区内的河（湖）及其管理范围内禁止下列行为：（一）挖砂取土，排放污水，倾倒垃圾、废渣、粪便以及其他废弃物；（二）擅自建设建（构）筑物；（三）擅自养殖、捕捞或者种植农作物；（四）擅自堵截、填埋、覆盖河道和在河道上架设桥梁、管道；（五）其他损害、侵占城市河（湖）的行为。
列举禁令的行为命中
-/
def check_1d9ccb0f1607_15 : Rule :=
  ⟨"城市规划区内的河（湖）及其管理范围内禁止下列行为：", .prohibited, ["挖砂取土，排放污水，倾倒垃圾、废渣、粪便以及其他废弃物", "擅自建设建（构）筑物", "擅自养殖、捕捞或者种植农作物", "擅自堵截、填埋、覆盖河道和在河道上架设桥梁、管道", "其他损害、侵占城市河（湖）的行为"]⟩
theorem rule_1d9ccb0f1607_15 (e : Evidence) :
    confirmed check_1d9ccb0f1607_15 e = true ↔ e.sameCase = true ∧ e.common check_1d9ccb0f1607_15.head = .yes ∧
      (∃ s ∈ check_1d9ccb0f1607_15.items, matched check_1d9ccb0f1607_15 e s = true) ∧
      (requiresAll check_1d9ccb0f1607_15.mode = true → ∀ s ∈ check_1d9ccb0f1607_15.items, accounted check_1d9ccb0f1607_15 e s = true) :=
  confirmed_iff check_1d9ccb0f1607_15 e
set_option maxRecDepth 4096 in
example : tests check_1d9ccb0f1607_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第二十六条（节选）　禁止下列影响市容和环境卫生的行为：（一）擅自利用临街的各种建（构）筑物破墙开店、搭设棚房、改建阳台；（二）在公共区域乱倒垃圾、污水，随地吐痰、便溺，乱扔果皮、纸屑、烟头等废弃物，从建（构）筑物内、车内向外掷物、泼水；（三）在城市主要街道两侧和景观区域内临街建（构）筑物的阳台外、门窗外或者其他公共场所、公共设施上吊挂、晾晒和堆放物品；（四）擅自在公共场所组织商业游行、兜售商品等；（五）其他损害市容市貌的行为。
列举禁令的行为命中
-/
def check_1d9ccb0f1607_26 : Rule :=
  ⟨"禁止下列影响市容和环境卫生的行为：", .prohibited, ["擅自利用临街的各种建（构）筑物破墙开店、搭设棚房、改建阳台", "在公共区域乱倒垃圾、污水，随地吐痰、便溺，乱扔果皮、纸屑、烟头等废弃物，从建（构）筑物内、车内向外掷物、泼水", "在城市主要街道两侧和景观区域内临街建（构）筑物的阳台外、门窗外或者其他公共场所、公共设施上吊挂、晾晒和堆放物品", "擅自在公共场所组织商业游行、兜售商品等", "其他损害市容市貌的行为"]⟩
theorem rule_1d9ccb0f1607_26 (e : Evidence) :
    confirmed check_1d9ccb0f1607_26 e = true ↔ e.sameCase = true ∧ e.common check_1d9ccb0f1607_26.head = .yes ∧
      (∃ s ∈ check_1d9ccb0f1607_26.items, matched check_1d9ccb0f1607_26 e s = true) ∧
      (requiresAll check_1d9ccb0f1607_26.mode = true → ∀ s ∈ check_1d9ccb0f1607_26.items, accounted check_1d9ccb0f1607_26 e s = true) :=
  confirmed_iff check_1d9ccb0f1607_26 e
set_option maxRecDepth 4096 in
example : tests check_1d9ccb0f1607_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
