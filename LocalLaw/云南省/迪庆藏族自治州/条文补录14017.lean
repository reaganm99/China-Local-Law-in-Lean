import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《迪庆藏族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a3ee590470249
原文节选
第九条（节选）　文化主管部门负责具体调查工作，其他有关部门可以对其工作领域内的非物质文化遗产进行调查，取得的实物图片、资料复制件应当汇交给同级文化主管部门。
同句分段核对可选行为与义务
-/
def check_5ec0b2def8e8_9 : Rule :=
  ⟨⟨"文化主管部门负责具体调查工作，其他有关部门", .option, "对其工作领域内的非物质文化遗产进行调查"⟩, ⟨"取得的实物图片、资料复制件", .duty, "汇交给同级文化主管部门"⟩⟩
theorem rule_5ec0b2def8e8_9 (a b : Evidence) :
    review check_5ec0b2def8e8_9 a b =
      (interpret check_5ec0b2def8e8_9.first.mode .yes, interpret check_5ec0b2def8e8_9.second.mode .yes) ↔
      (a.applies check_5ec0b2def8e8_9.first = .yes ∧ a.occurrence check_5ec0b2def8e8_9.first = .yes) ∧
      (b.applies check_5ec0b2def8e8_9.second = .yes ∧ b.occurrence check_5ec0b2def8e8_9.second = .yes) :=
  review_iff check_5ec0b2def8e8_9 a b
example : tests check_5ec0b2def8e8_9 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第八条（节选）　城市规划控制区内的电力、通信、给排水、供暖、供气等管线应当埋设入地，已架设管线应当逐步改造。
同句分段核对义务与义务
-/
def check_1d9ccb0f1607_8 : Rule :=
  ⟨⟨"城市规划控制区内的电力、通信、给排水、供暖、供气等管线", .duty, "埋设入地"⟩, ⟨"已架设管线", .duty, "逐步改造"⟩⟩
theorem rule_1d9ccb0f1607_8 (a b : Evidence) :
    review check_1d9ccb0f1607_8 a b =
      (interpret check_1d9ccb0f1607_8.first.mode .yes, interpret check_1d9ccb0f1607_8.second.mode .yes) ↔
      (a.applies check_1d9ccb0f1607_8.first = .yes ∧ a.occurrence check_1d9ccb0f1607_8.first = .yes) ∧
      (b.applies check_1d9ccb0f1607_8.second = .yes ∧ b.occurrence check_1d9ccb0f1607_8.second = .yes) :=
  review_iff check_1d9ccb0f1607_8 a b
example : tests check_1d9ccb0f1607_8 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第十三条（节选）　城市道路、公共建筑、商业服务建筑、居住区以及其他公共场所等建设工程，应当配套建设无障碍设施；未建设无障碍设施的，应当逐步改造，并加强对无障碍设施的维护。
同句分段核对义务与义务
-/
def check_1d9ccb0f1607_13 : Rule :=
  ⟨⟨"城市道路、公共建筑、商业服务建筑、居住区以及其他公共场所等建设工程，", .duty, "配套建设无障碍设施"⟩, ⟨"未建设无障碍设施的，", .duty, "逐步改造，并加强对无障碍设施的维护"⟩⟩
theorem rule_1d9ccb0f1607_13 (a b : Evidence) :
    review check_1d9ccb0f1607_13 a b =
      (interpret check_1d9ccb0f1607_13.first.mode .yes, interpret check_1d9ccb0f1607_13.second.mode .yes) ↔
      (a.applies check_1d9ccb0f1607_13.first = .yes ∧ a.occurrence check_1d9ccb0f1607_13.first = .yes) ∧
      (b.applies check_1d9ccb0f1607_13.second = .yes ∧ b.occurrence check_1d9ccb0f1607_13.second = .yes) :=
  review_iff check_1d9ccb0f1607_13 a b
example : tests check_1d9ccb0f1607_13 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第三十条（节选）　城市管理部门应当合理设置信息公布栏或者广告栏，社区、居民小区应当设置便民信息栏。
同句分段核对义务与义务
-/
def check_1d9ccb0f1607_30 : Rule :=
  ⟨⟨"城市管理部门", .duty, "合理设置信息公布栏或者广告栏"⟩, ⟨"社区、居民小区", .duty, "设置便民信息栏"⟩⟩
theorem rule_1d9ccb0f1607_30 (a b : Evidence) :
    review check_1d9ccb0f1607_30 a b =
      (interpret check_1d9ccb0f1607_30.first.mode .yes, interpret check_1d9ccb0f1607_30.second.mode .yes) ↔
      (a.applies check_1d9ccb0f1607_30.first = .yes ∧ a.occurrence check_1d9ccb0f1607_30.first = .yes) ∧
      (b.applies check_1d9ccb0f1607_30.second = .yes ∧ b.occurrence check_1d9ccb0f1607_30.second = .yes) :=
  review_iff check_1d9ccb0f1607_30 a b
example : tests check_1d9ccb0f1607_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第三十一条（节选）　户外广告、店名招牌、指示牌及其他户外设施应当保持外型美观、安全牢固和整洁完好，超过批准期限和闲置的应当及时拆除。
同句分段核对义务与义务
-/
def check_1d9ccb0f1607_31 : Rule :=
  ⟨⟨"户外广告、店名招牌、指示牌及其他户外设施", .duty, "保持外型美观、安全牢固和整洁完好"⟩, ⟨"超过批准期限和闲置的", .duty, "及时拆除"⟩⟩
theorem rule_1d9ccb0f1607_31 (a b : Evidence) :
    review check_1d9ccb0f1607_31 a b =
      (interpret check_1d9ccb0f1607_31.first.mode .yes, interpret check_1d9ccb0f1607_31.second.mode .yes) ↔
      (a.applies check_1d9ccb0f1607_31.first = .yes ∧ a.occurrence check_1d9ccb0f1607_31.first = .yes) ∧
      (b.applies check_1d9ccb0f1607_31.second = .yes ∧ b.occurrence check_1d9ccb0f1607_31.second = .yes) :=
  review_iff check_1d9ccb0f1607_31 a b
example : tests check_1d9ccb0f1607_31 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《迪庆藏族自治州香格里拉城市管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9f6bb5a07d3
原文节选
第三十七条（节选）　施划临时停车泊位应当避开主干道，不得影响行人和车辆通行。
同句分段核对义务与禁止
-/
def check_1d9ccb0f1607_37 : Rule :=
  ⟨⟨"施划临时停车泊位", .duty, "避开主干道"⟩, ⟨"", .ban, "影响行人和车辆通行"⟩⟩
theorem rule_1d9ccb0f1607_37 (a b : Evidence) :
    review check_1d9ccb0f1607_37 a b =
      (interpret check_1d9ccb0f1607_37.first.mode .yes, interpret check_1d9ccb0f1607_37.second.mode .yes) ↔
      (a.applies check_1d9ccb0f1607_37.first = .yes ∧ a.occurrence check_1d9ccb0f1607_37.first = .yes) ∧
      (b.applies check_1d9ccb0f1607_37.second = .yes ∧ b.occurrence check_1d9ccb0f1607_37.second = .yes) :=
  review_iff check_1d9ccb0f1607_37 a b
example : tests check_1d9ccb0f1607_37 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
