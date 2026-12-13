import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第九条（节选）　在其周围30米范围内，不得设置生活居住区和修建禽畜饲养场、渗水厕所、渗水坑等污染源，不得堆放垃圾、粪便、废渣等污染物或者铺设污水渠道等。
同句分段核对禁止与禁止
-/
def check_801b24a25628_9 : Rule :=
  ⟨⟨"在其周围30米范围内，", .ban, "设置生活居住区和修建禽畜饲养场、渗水厕所、渗水坑等污染源"⟩, ⟨"", .ban, "堆放垃圾、粪便、废渣等污染物或者铺设污水渠道等"⟩⟩
theorem rule_801b24a25628_9 (a b : Evidence) :
    review check_801b24a25628_9 a b =
      (interpret check_801b24a25628_9.first.mode .yes, interpret check_801b24a25628_9.second.mode .yes) ↔
      (a.applies check_801b24a25628_9.first = .yes ∧ a.occurrence check_801b24a25628_9.first = .yes) ∧
      (b.applies check_801b24a25628_9.second = .yes ∧ b.occurrence check_801b24a25628_9.second = .yes) :=
  review_iff check_801b24a25628_9 a b
example : tests check_801b24a25628_9 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《贵州省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196137e9c6e4ba2
原文节选
第四十七条（节选）　自然资源主管部门和其他有关部门依法实施监督检查，被检查单位及其有关人员应当予以配合，不得拒绝、阻碍。
同句分段核对义务与禁止
-/
def check_7d8b127ab40a_47 : Rule :=
  ⟨⟨"自然资源主管部门和其他有关部门依法实施监督检查，被检查单位及其有关人员", .duty, "予以配合"⟩, ⟨"", .ban, "拒绝、阻碍"⟩⟩
theorem rule_7d8b127ab40a_47 (a b : Evidence) :
    review check_7d8b127ab40a_47 a b =
      (interpret check_7d8b127ab40a_47.first.mode .yes, interpret check_7d8b127ab40a_47.second.mode .yes) ↔
      (a.applies check_7d8b127ab40a_47.first = .yes ∧ a.occurrence check_7d8b127ab40a_47.first = .yes) ∧
      (b.applies check_7d8b127ab40a_47.second = .yes ∧ b.occurrence check_7d8b127ab40a_47.second = .yes) :=
  review_iff check_7d8b127ab40a_47 a b
example : tests check_7d8b127ab40a_47 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
