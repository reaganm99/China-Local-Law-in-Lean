import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《南昌市城乡规划管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817503457e4
原文节选
第二十三条（节选）　城市、镇规划区内应当统一规划、集中建设住宅，城市和县人民政府所在地镇的中心区不得新建、改建、扩建零星、低层住宅。
同句分段核对义务与禁止
-/
def check_452da1ed019b_23 : Rule :=
  ⟨⟨"城市、镇规划区内", .duty, "统一规划、集中建设住宅"⟩, ⟨"城市和县人民政府所在地镇的中心区", .ban, "新建、改建、扩建零星、低层住宅"⟩⟩
theorem rule_452da1ed019b_23 (a b : Evidence) :
    review check_452da1ed019b_23 a b =
      (interpret check_452da1ed019b_23.first.mode .yes, interpret check_452da1ed019b_23.second.mode .yes) ↔
      (a.applies check_452da1ed019b_23.first = .yes ∧ a.occurrence check_452da1ed019b_23.first = .yes) ∧
      (b.applies check_452da1ed019b_23.second = .yes ∧ b.occurrence check_452da1ed019b_23.second = .yes) :=
  review_iff check_452da1ed019b_23 a b
example : tests check_452da1ed019b_23 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第十一条（节选）　自然资源主管部门应当统一规划、统筹安排新增管线入地，既有架空管线应当逐步入地敷设。
同句分段核对义务与义务
-/
def check_34d68d0bc6cb_11 : Rule :=
  ⟨⟨"自然资源主管部门", .duty, "统一规划、统筹安排新增管线入地"⟩, ⟨"既有架空管线", .duty, "逐步入地敷设"⟩⟩
theorem rule_34d68d0bc6cb_11 (a b : Evidence) :
    review check_34d68d0bc6cb_11 a b =
      (interpret check_34d68d0bc6cb_11.first.mode .yes, interpret check_34d68d0bc6cb_11.second.mode .yes) ↔
      (a.applies check_34d68d0bc6cb_11.first = .yes ∧ a.occurrence check_34d68d0bc6cb_11.first = .yes) ∧
      (b.applies check_34d68d0bc6cb_11.second = .yes ∧ b.occurrence check_34d68d0bc6cb_11.second = .yes) :=
  review_iff check_34d68d0bc6cb_11 a b
example : tests check_34d68d0bc6cb_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第十一条（节选）　新建、改建、扩建城市道路，应当同时建设无障碍设施，有条件的应当建设港湾式停靠站，并预留绿化用地和环境卫生设施用地。
同句分段核对义务与义务
-/
def check_40c423ded152_11 : Rule :=
  ⟨⟨"新建、改建、扩建城市道路，", .duty, "同时建设无障碍设施"⟩, ⟨"有条件的", .duty, "建设港湾式停靠站，并预留绿化用地和环境卫生设施用地"⟩⟩
theorem rule_40c423ded152_11 (a b : Evidence) :
    review check_40c423ded152_11 a b =
      (interpret check_40c423ded152_11.first.mode .yes, interpret check_40c423ded152_11.second.mode .yes) ↔
      (a.applies check_40c423ded152_11.first = .yes ∧ a.occurrence check_40c423ded152_11.first = .yes) ∧
      (b.applies check_40c423ded152_11.second = .yes ∧ b.occurrence check_40c423ded152_11.second = .yes) :=
  review_iff check_40c423ded152_11 a b
example : tests check_40c423ded152_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《南昌市工业节约能源监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817555157e8
原文节选
第二十四条（节选）　节能监察人员超越职权进行监察或者利用职务之便谋取非法利益的，被监察单位有权拒绝，并可以向工业节能主管部门投诉、举报。
同句分段核对权利与可选行为
-/
def check_91690f3dd64b_24 : Rule :=
  ⟨⟨"节能监察人员超越职权进行监察或者利用职务之便谋取非法利益的，被监察单位", .right, "拒绝"⟩, ⟨"并", .option, "向工业节能主管部门投诉、举报"⟩⟩
theorem rule_91690f3dd64b_24 (a b : Evidence) :
    review check_91690f3dd64b_24 a b =
      (interpret check_91690f3dd64b_24.first.mode .yes, interpret check_91690f3dd64b_24.second.mode .yes) ↔
      (a.applies check_91690f3dd64b_24.first = .yes ∧ a.occurrence check_91690f3dd64b_24.first = .yes) ∧
      (b.applies check_91690f3dd64b_24.second = .yes ∧ b.occurrence check_91690f3dd64b_24.second = .yes) :=
  review_iff check_91690f3dd64b_24 a b
example : tests check_91690f3dd64b_24 =
    [.exercised, .unused, .notExercised, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .exercised] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第五条（节选）　全市科学技术投入的人均水平应当高于全省人均水平，全市科学技术研究开发经费占本市国内生产总值的比例应当达到百分之二以上。
同句分段核对义务与义务
-/
def check_6314b74d9d4b_5 : Rule :=
  ⟨⟨"全市科学技术投入的人均水平", .duty, "高于全省人均水平"⟩, ⟨"全市科学技术研究开发经费占本市国内生产总值的比例", .duty, "达到百分之二以上"⟩⟩
theorem rule_6314b74d9d4b_5 (a b : Evidence) :
    review check_6314b74d9d4b_5 a b =
      (interpret check_6314b74d9d4b_5.first.mode .yes, interpret check_6314b74d9d4b_5.second.mode .yes) ↔
      (a.applies check_6314b74d9d4b_5.first = .yes ∧ a.occurrence check_6314b74d9d4b_5.first = .yes) ∧
      (b.applies check_6314b74d9d4b_5.second = .yes ∧ b.occurrence check_6314b74d9d4b_5.second = .yes) :=
  review_iff check_6314b74d9d4b_5 a b
example : tests check_6314b74d9d4b_5 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
