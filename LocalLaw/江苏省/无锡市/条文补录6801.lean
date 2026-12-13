import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《无锡市体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b723bddec4cf2
原文节选
第十二条（节选）　体育行政部门负责体育健身休闲、体育场馆服务、体育培训等领域预付卡经营活动的监督管理工作，
分工和事项分别核对
-/
def check_5ca36d02107e_12 : Rule :=
  ⟨"体育行政部门", "", .responsible, none, "体育健身休闲、体育场馆服务、体育培训等领域预付卡经营活动的监督管理工作"⟩
theorem rule_5ca36d02107e_12 (e : Evidence) :
    review check_5ca36d02107e_12 e = .matched ↔ confirmed check_5ca36d02107e_12 e :=
  matched_iff check_5ca36d02107e_12 e
example : tests check_5ca36d02107e_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第二十一条（节选）　生态环境行政主管部门依法负责饮用水水源污染防治的监督管理，
分工和事项分别核对
-/
def check_6c0c2b241c1d_21 : Rule :=
  ⟨"生态环境行政主管部门", "依法", .responsible, none, "饮用水水源污染防治的监督管理"⟩
theorem rule_6c0c2b241c1d_21 (e : Evidence) :
    review check_6c0c2b241c1d_21 e = .matched ↔ confirmed check_6c0c2b241c1d_21 e :=
  matched_iff check_6c0c2b241c1d_21 e
example : tests check_6c0c2b241c1d_21 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《无锡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888fea34003
原文节选
第三十一条（节选）　城市管理行政执法部门负责对流动售犬、违反携犬外出和遛犬规定，
分工和事项分别核对
-/
def check_5109e43796b2_31 : Rule :=
  ⟨"城市管理行政执法部门", "", .responsible, none, "对流动售犬、违反携犬外出和遛犬规定"⟩
theorem rule_5109e43796b2_31 (e : Evidence) :
    review check_5109e43796b2_31 e = .matched ↔ confirmed check_5109e43796b2_31 e :=
  matched_iff check_5109e43796b2_31 e
example : tests check_5109e43796b2_31 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《无锡市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873a8d3eab
原文节选
第七条（节选）　市档案行政管理部门主管全市档案事业，
分工和明示地域核对
-/
def check_494774c1e335_7 : Rule :=
  ⟨"市档案行政管理部门", "", .inCharge, (some "全市"), "档案事业"⟩
theorem rule_494774c1e335_7 (e : Evidence) :
    review check_494774c1e335_7 e = .matched ↔ confirmed check_494774c1e335_7 e :=
  matched_iff check_494774c1e335_7 e
example : tests check_494774c1e335_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《无锡市检察举报条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e52a0aab
原文节选
第三条（节选）　本市各级检察机关负责本条例的组织实施。
分工和事项分别核对
-/
def check_814abf84965b_3 : Rule :=
  ⟨"本市各级检察机关", "", .responsible, none, "本条例的组织实施"⟩
theorem rule_814abf84965b_3 (e : Evidence) :
    review check_814abf84965b_3 e = .matched ↔ confirmed check_814abf84965b_3 e :=
  matched_iff check_814abf84965b_3 e
example : tests check_814abf84965b_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第五条（节选）　水行政主管部门负责本行政区域内水资源节约利用的统一管理和监督工作，
分工和明示地域核对
-/
def check_27c77244cd8b_5 : Rule :=
  ⟨"水行政主管部门", "", .responsible, (some "本行政区域内"), "水资源节约利用的统一管理和监督工作"⟩
theorem rule_27c77244cd8b_5 (e : Evidence) :
    review check_27c77244cd8b_5 e = .matched ↔ confirmed check_27c77244cd8b_5 e :=
  matched_iff check_27c77244cd8b_5 e
example : tests check_27c77244cd8b_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第二十三条（节选）　测绘单位承担测绘项目，
分工和事项分别核对
-/
def check_e4502911af3b_23 : Rule :=
  ⟨"测绘单位", "", .undertake, none, "测绘项目"⟩
theorem rule_e4502911af3b_23 (e : Evidence) :
    review check_e4502911af3b_23 e = .matched ↔ confirmed check_e4502911af3b_23 e :=
  matched_iff check_e4502911af3b_23 e
example : tests check_e4502911af3b_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第三十六条（节选）　测绘主管部门负责本行政区域内永久性测量标志的日常管理工作，
分工和明示地域核对
-/
def check_e4502911af3b_36 : Rule :=
  ⟨"测绘主管部门", "", .responsible, (some "本行政区域内"), "永久性测量标志的日常管理工作"⟩
theorem rule_e4502911af3b_36 (e : Evidence) :
    review check_e4502911af3b_36 e = .matched ↔ confirmed check_e4502911af3b_36 e :=
  matched_iff check_e4502911af3b_36 e
example : tests check_e4502911af3b_36 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第五条（节选）　住房城乡建设部门承担海绵城市建设议事协调的日常工作，
分工和事项分别核对
-/
def check_7af869af640b_5 : Rule :=
  ⟨"住房城乡建设部门", "", .undertake, none, "海绵城市建设议事协调的日常工作"⟩
theorem rule_7af869af640b_5 (e : Evidence) :
    review check_7af869af640b_5 e = .matched ↔ confirmed check_7af869af640b_5 e :=
  matched_iff check_7af869af640b_5 e
example : tests check_7af869af640b_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第五条（节选）　环境卫生行政管理部门主管本行政区域内的生活垃圾分类管理工作。
分工和明示地域核对
-/
def check_9e42d22ba14c_5 : Rule :=
  ⟨"环境卫生行政管理部门", "", .inCharge, (some "本行政区域内的"), "生活垃圾分类管理工作"⟩
theorem rule_9e42d22ba14c_5 (e : Evidence) :
    review check_9e42d22ba14c_5 e = .matched ↔ confirmed check_9e42d22ba14c_5 e :=
  matched_iff check_9e42d22ba14c_5 e
example : tests check_9e42d22ba14c_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
