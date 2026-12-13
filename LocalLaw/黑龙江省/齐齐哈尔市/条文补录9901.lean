import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第二十三条（节选）　市人民政府也可以委托有关部门负责人到会作报告。
可选委托记录
-/
def check_1d64eb3027bf_23 : Rule :=
  ⟨"市人民政府也", "委托有关部门负责人到会作报告", .delegate⟩
theorem rule_1d64eb3027bf_23 (e : Evidence) :
    (review check_1d64eb3027bf_23 e = success check_1d64eb3027bf_23.mode ↔
      e.scope check_1d64eb3027bf_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1d64eb3027bf_23 e = .yes ∧ e.actionRecord check_1d64eb3027bf_23.action = .yes) ∧
    (review check_1d64eb3027bf_23 e = .unused ↔
      e.scope check_1d64eb3027bf_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1d64eb3027bf_23 e, unused_iff check_1d64eb3027bf_23 e⟩
example : tests check_1d64eb3027bf_23 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《齐齐哈尔市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585199c701259
原文节选
第三十二条（节选）　任免案、撤职案逐人表决，根据情况也可以合并表决。
可选行为记录
-/
def check_1d64eb3027bf_32 : Rule :=
  ⟨"任免案、撤职案逐人表决，根据情况也", "合并表决", .ordinary⟩
theorem rule_1d64eb3027bf_32 (e : Evidence) :
    (review check_1d64eb3027bf_32 e = success check_1d64eb3027bf_32.mode ↔
      e.scope check_1d64eb3027bf_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1d64eb3027bf_32 e = .yes ∧ e.actionRecord check_1d64eb3027bf_32.action = .yes) ∧
    (review check_1d64eb3027bf_32 e = .unused ↔
      e.scope check_1d64eb3027bf_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1d64eb3027bf_32 e, unused_iff check_1d64eb3027bf_32 e⟩
example : tests check_1d64eb3027bf_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《齐齐哈尔市历史街区历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f4b182b22b60
原文节选
第十四条（节选）　历史建筑集中成片，建筑式样、空间格局和街区景观能够较完整地体现本市某一历史时期地域风貌或者时代特色的街区，可以确定为本市历史街区。
可选行为记录
-/
def check_7677cf8e5ebb_14 : Rule :=
  ⟨"历史建筑集中成片，建筑式样、空间格局和街区景观能够较完整地体现本市某一历史时期地域风貌或者时代特色的街区，", "确定为本市历史街区", .ordinary⟩
theorem rule_7677cf8e5ebb_14 (e : Evidence) :
    (review check_7677cf8e5ebb_14 e = success check_7677cf8e5ebb_14.mode ↔
      e.scope check_7677cf8e5ebb_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_7677cf8e5ebb_14 e = .yes ∧ e.actionRecord check_7677cf8e5ebb_14.action = .yes) ∧
    (review check_7677cf8e5ebb_14 e = .unused ↔
      e.scope check_7677cf8e5ebb_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_7677cf8e5ebb_14 e, unused_iff check_7677cf8e5ebb_14 e⟩
example : tests check_7677cf8e5ebb_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《齐齐哈尔市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f4b83ced2b9d
原文节选
第三十九条（节选）　分期建设的建设项目，经城乡规划行政主管部门批准，可以分期核发建设工程规划许可证或者乡村建设规划许可证。
可选行为记录
-/
def check_50564963874a_39 : Rule :=
  ⟨"分期建设的建设项目，经城乡规划行政主管部门批准，", "分期核发建设工程规划许可证或者乡村建设规划许可证", .ordinary⟩
theorem rule_50564963874a_39 (e : Evidence) :
    (review check_50564963874a_39 e = success check_50564963874a_39.mode ↔
      e.scope check_50564963874a_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_50564963874a_39 e = .yes ∧ e.actionRecord check_50564963874a_39.action = .yes) ∧
    (review check_50564963874a_39 e = .unused ↔
      e.scope check_50564963874a_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_50564963874a_39 e, unused_iff check_50564963874a_39 e⟩
example : tests check_50564963874a_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第十二条（节选）　政府按照城市道路发展规划改建、拓宽城市道路和城市道路与公路结合部的，公路行政主管部门按照国家有关规定，可以在资金上给予补助。
可选行为记录
-/
def check_a8236ae3b22d_12 : Rule :=
  ⟨"政府按照城市道路发展规划改建、拓宽城市道路和城市道路与公路结合部的，公路行政主管部门按照国家有关规定，", "在资金上给予补助", .ordinary⟩
theorem rule_a8236ae3b22d_12 (e : Evidence) :
    (review check_a8236ae3b22d_12 e = success check_a8236ae3b22d_12.mode ↔
      e.scope check_a8236ae3b22d_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_a8236ae3b22d_12 e = .yes ∧ e.actionRecord check_a8236ae3b22d_12.action = .yes) ∧
    (review check_a8236ae3b22d_12 e = .unused ↔
      e.scope check_a8236ae3b22d_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_a8236ae3b22d_12 e, unused_iff check_a8236ae3b22d_12 e⟩
example : tests check_a8236ae3b22d_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
