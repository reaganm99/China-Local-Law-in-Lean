import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第十一条（节选）　县（市）人民政府住房和城乡建设行政主管部门对既有住宅不符合国家现行住宅设计规范温度要求的，应当逐步进行建筑节能改造和供热系统改造，供热单位和热用户应当予以配合。
同句分段核对义务与义务
-/
def check_81004d15fdac_11 : Rule :=
  ⟨⟨"县（市）人民政府住房和城乡建设行政主管部门对既有住宅不符合国家现行住宅设计规范温度要求的，", .duty, "逐步进行建筑节能改造和供热系统改造"⟩, ⟨"供热单位和热用户", .duty, "予以配合"⟩⟩
theorem rule_81004d15fdac_11 (a b : Evidence) :
    review check_81004d15fdac_11 a b =
      (interpret check_81004d15fdac_11.first.mode .yes, interpret check_81004d15fdac_11.second.mode .yes) ↔
      (a.applies check_81004d15fdac_11.first = .yes ∧ a.occurrence check_81004d15fdac_11.first = .yes) ∧
      (b.applies check_81004d15fdac_11.second = .yes ∧ b.occurrence check_81004d15fdac_11.second = .yes) :=
  review_iff check_81004d15fdac_11 a b
example : tests check_81004d15fdac_11 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第二十七条（节选）　任何单位和个人不得擅自在城市道路和其他公共区域设置地桩、地锁或者其他障碍物影响机动车停放和行人通行，不得擅自设置停车泊位或者利用公共免费停车泊位收取费用。
同句分段核对禁止与禁止
-/
def check_2801b7164ddf_27 : Rule :=
  ⟨⟨"任何单位和个人", .ban, "擅自在城市道路和其他公共区域设置地桩、地锁或者其他障碍物影响机动车停放和行人通行"⟩, ⟨"", .ban, "擅自设置停车泊位或者利用公共免费停车泊位收取费用"⟩⟩
theorem rule_2801b7164ddf_27 (a b : Evidence) :
    review check_2801b7164ddf_27 a b =
      (interpret check_2801b7164ddf_27.first.mode .yes, interpret check_2801b7164ddf_27.second.mode .yes) ↔
      (a.applies check_2801b7164ddf_27.first = .yes ∧ a.occurrence check_2801b7164ddf_27.first = .yes) ∧
      (b.applies check_2801b7164ddf_27.second = .yes ∧ b.occurrence check_2801b7164ddf_27.second = .yes) :=
  review_iff check_2801b7164ddf_27 a b
example : tests check_2801b7164ddf_27 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《临夏回族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1a578d3273ec0
原文节选
第五十二条（节选）　自治州、县（市）人民政府文化和旅游主管部门应当会同有关部门依照法律法规和国家规定对本行政区域内黄河文化保护工作实施监督检查，及时发现并督促纠正存在的问题，监督检查结果应当依法向社会公布。
同句分段核对义务与义务
-/
def check_0ad06c494d1c_52 : Rule :=
  ⟨⟨"自治州、县（市）人民政府文化和旅游主管部门", .duty, "会同有关部门依照法律法规和国家规定对本行政区域内黄河文化保护工作实施监督检查，及时发现并督促纠正存在的问题"⟩, ⟨"监督检查结果", .duty, "依法向社会公布"⟩⟩
theorem rule_0ad06c494d1c_52 (a b : Evidence) :
    review check_0ad06c494d1c_52 a b =
      (interpret check_0ad06c494d1c_52.first.mode .yes, interpret check_0ad06c494d1c_52.second.mode .yes) ↔
      (a.applies check_0ad06c494d1c_52.first = .yes ∧ a.occurrence check_0ad06c494d1c_52.first = .yes) ∧
      (b.applies check_0ad06c494d1c_52.second = .yes ∧ b.occurrence check_0ad06c494d1c_52.second = .yes) :=
  review_iff check_0ad06c494d1c_52 a b
example : tests check_0ad06c494d1c_52 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
