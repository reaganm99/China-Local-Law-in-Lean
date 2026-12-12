import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第八条（节选）　县级以上人民政府农业农村、乡村振兴等部门负责本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查；
直接负责事项
-/
def check_6de1e1ec983d_8 : Rule := ⟨.direct, "县级以上人民政府农业农村、乡村振兴等部门", "本行政区域内乡村振兴促进工作的统筹协调、指导和监督检查"⟩
theorem rule_6de1e1ec983d_8 (x : Record) :
    assess check_6de1e1ec983d_8 x = .missing ↔
      x.inScope check_6de1e1ec983d_8.office check_6de1e1ec983d_8.matter = .yes ∧
      allocation check_6de1e1ec983d_8 x = .yes ∧ x.performed check_6de1e1ec983d_8.office check_6de1e1ec983d_8.matter = .no :=
  missing_iff _ _
example : tests check_6de1e1ec983d_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第八条（节选）　县级以上人民政府有关部门在各自职责范围内，做好人民调解相关工作。
职责分工事项
-/
def check_396b79cd5006_8 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "做好人民调解相关工作"⟩
theorem rule_396b79cd5006_8 (x : Record) :
    assess check_396b79cd5006_8 x = .missing ↔
      x.inScope check_396b79cd5006_8.office check_396b79cd5006_8.matter = .yes ∧
      allocation check_396b79cd5006_8 x = .yes ∧ x.performed check_396b79cd5006_8.office check_396b79cd5006_8.matter = .no :=
  missing_iff _ _
example : tests check_396b79cd5006_8 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第五条（节选）　公安机关负责本行政区域内辅警的管理和使用。
直接负责事项
-/
def check_07d966e92372_5 : Rule := ⟨.direct, "公安机关", "本行政区域内辅警的管理和使用"⟩
theorem rule_07d966e92372_5 (x : Record) :
    assess check_07d966e92372_5 x = .missing ↔
      x.inScope check_07d966e92372_5.office check_07d966e92372_5.matter = .yes ∧
      allocation check_07d966e92372_5 x = .yes ∧ x.performed check_07d966e92372_5.office check_07d966e92372_5.matter = .no :=
  missing_iff _ _
example : tests check_07d966e92372_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第六条（节选）　市（地）人民政府交通主管部门负责本行政区域内省道、县道的养护、管理。
直接负责事项
-/
def check_e82a8b2dd0b1_6 : Rule := ⟨.direct, "市（地）人民政府交通主管部门", "本行政区域内省道、县道的养护、管理"⟩
theorem rule_e82a8b2dd0b1_6 (x : Record) :
    assess check_e82a8b2dd0b1_6 x = .missing ↔
      x.inScope check_e82a8b2dd0b1_6.office check_e82a8b2dd0b1_6.matter = .yes ∧
      allocation check_e82a8b2dd0b1_6 x = .yes ∧ x.performed check_e82a8b2dd0b1_6.office check_e82a8b2dd0b1_6.matter = .no :=
  missing_iff _ _
example : tests check_e82a8b2dd0b1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区反间谍安全防范条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b30177658d117d0ed3
原文节选
第六条（节选）　其他有关部门在各自职责范围内做好反间谍安全防范工作。
职责分工事项
-/
def check_2e27e3878e01_6 : Rule := ⟨.allocated, "其他有关部门", "做好反间谍安全防范工作"⟩
theorem rule_2e27e3878e01_6 (x : Record) :
    assess check_2e27e3878e01_6 x = .missing ↔
      x.inScope check_2e27e3878e01_6.office check_2e27e3878e01_6.matter = .yes ∧
      allocation check_2e27e3878e01_6 x = .yes ∧ x.performed check_2e27e3878e01_6.office check_2e27e3878e01_6.matter = .no :=
  missing_iff _ _
example : tests check_2e27e3878e01_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第五条（节选）　自治区各级人民代表大会专门委员会和常务委员会的办事机构负责办理有关监督的具体工作。
直接负责事项
-/
def check_89497bbd3ef3_5 : Rule := ⟨.direct, "自治区各级人民代表大会专门委员会和常务委员会的办事机构", "办理有关监督的具体工作"⟩
theorem rule_89497bbd3ef3_5 (x : Record) :
    assess check_89497bbd3ef3_5 x = .missing ↔
      x.inScope check_89497bbd3ef3_5.office check_89497bbd3ef3_5.matter = .yes ∧
      allocation check_89497bbd3ef3_5 x = .yes ∧ x.performed check_89497bbd3ef3_5.office check_89497bbd3ef3_5.matter = .no :=
  missing_iff _ _
example : tests check_89497bbd3ef3_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第六条（节选）　发展改革、经济和信息化、自然资源、住房城乡建设、交通运输、水行政、农业农村、商务、卫生健康、市场监管、邮政、海关等部门在各自职责范围内，负责对固体废物污染环境防治工作实施监督管理。
职责分工事项
-/
def check_8ec04bb8721f_6 : Rule := ⟨.allocated, "发展改革、经济和信息化、自然资源、住房城乡建设、交通运输、水行政、农业农村、商务、卫生健康、市场监管、邮政、海关等部门", "负责对固体废物污染环境防治工作实施监督管理"⟩
theorem rule_8ec04bb8721f_6 (x : Record) :
    assess check_8ec04bb8721f_6 x = .missing ↔
      x.inScope check_8ec04bb8721f_6.office check_8ec04bb8721f_6.matter = .yes ∧
      allocation check_8ec04bb8721f_6 x = .yes ∧ x.performed check_8ec04bb8721f_6.office check_8ec04bb8721f_6.matter = .no :=
  missing_iff _ _
example : tests check_8ec04bb8721f_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第六条（节选）　其他有关部门在各自职责范围内对大气污染防治实施监督管理。
职责分工事项
-/
def check_1c5e40ec8ca9_6 : Rule := ⟨.allocated, "其他有关部门", "对大气污染防治实施监督管理"⟩
theorem rule_1c5e40ec8ca9_6 (x : Record) :
    assess check_1c5e40ec8ca9_6 x = .missing ↔
      x.inScope check_1c5e40ec8ca9_6.office check_1c5e40ec8ca9_6.matter = .yes ∧
      allocation check_1c5e40ec8ca9_6 x = .yes ∧ x.performed check_1c5e40ec8ca9_6.office check_1c5e40ec8ca9_6.matter = .no :=
  missing_iff _ _
example : tests check_1c5e40ec8ca9_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第四条（节选）　县级以上人民政府农业农村主管部门负责本行政区域内农牧民专业合作社的指导、扶持和服务等工作。
直接负责事项
-/
def check_d65b11640eb8_4 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门", "本行政区域内农牧民专业合作社的指导、扶持和服务等工作"⟩
theorem rule_d65b11640eb8_4 (x : Record) :
    assess check_d65b11640eb8_4 x = .missing ↔
      x.inScope check_d65b11640eb8_4.office check_d65b11640eb8_4.matter = .yes ∧
      allocation check_d65b11640eb8_4 x = .yes ∧ x.performed check_d65b11640eb8_4.office check_d65b11640eb8_4.matter = .no :=
  missing_iff _ _
example : tests check_d65b11640eb8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第五十二条（节选）　常委会办事机构负责监督工作公开的具体工作。
直接负责事项
-/
def check_f88e84215aea_52 : Rule := ⟨.direct, "常委会办事机构", "监督工作公开的具体工作"⟩
theorem rule_f88e84215aea_52 (x : Record) :
    assess check_f88e84215aea_52 x = .missing ↔
      x.inScope check_f88e84215aea_52.office check_f88e84215aea_52.matter = .yes ∧
      allocation check_f88e84215aea_52 x = .yes ∧ x.performed check_f88e84215aea_52.office check_f88e84215aea_52.matter = .no :=
  missing_iff _ _
example : tests check_f88e84215aea_52 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第五条（节选）　县级以上人民政府发展改革、民政、财政、人力资源社会保障、生态环境、住房城乡建设、水利、审计、统计、林业草原等有关部门按照各自职责，做好土地管理相关工作。
职责分工事项
-/
def check_b0e19c782bc7_5 : Rule := ⟨.allocated, "县级以上人民政府发展改革、民政、财政、人力资源社会保障、生态环境、住房城乡建设、水利、审计、统计、林业草原等有关部门", "做好土地管理相关工作"⟩
theorem rule_b0e19c782bc7_5 (x : Record) :
    assess check_b0e19c782bc7_5 x = .missing ↔
      x.inScope check_b0e19c782bc7_5.office check_b0e19c782bc7_5.matter = .yes ∧
      allocation check_b0e19c782bc7_5 x = .yes ∧ x.performed check_b0e19c782bc7_5.office check_b0e19c782bc7_5.matter = .no :=
  missing_iff _ _
example : tests check_b0e19c782bc7_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第五十四条（节选）　市场监督管理、卫生健康、文化等部门应当按照各自职责，加强对未成年人食品、药品、玩具、用具等产品和游戏游艺设备、游乐设施的监督管理。
职责分工事项
-/
def check_4bf38e4a815f_54 : Rule := ⟨.allocated, "市场监督管理、卫生健康、文化等部门", "加强对未成年人食品、药品、玩具、用具等产品和游戏游艺设备、游乐设施的监督管理"⟩
theorem rule_4bf38e4a815f_54 (x : Record) :
    assess check_4bf38e4a815f_54 x = .missing ↔
      x.inScope check_4bf38e4a815f_54.office check_4bf38e4a815f_54.matter = .yes ∧
      allocation check_4bf38e4a815f_54 x = .yes ∧ x.performed check_4bf38e4a815f_54.office check_4bf38e4a815f_54.matter = .no :=
  missing_iff _ _
example : tests check_4bf38e4a815f_54 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a5bf10f7254
原文节选
第九条（节选）　县级以上人民政府民政部门负责指导村民委员会成员的培训工作。
直接负责事项
-/
def check_d25459ebc595_9 : Rule := ⟨.direct, "县级以上人民政府民政部门", "指导村民委员会成员的培训工作"⟩
theorem rule_d25459ebc595_9 (x : Record) :
    assess check_d25459ebc595_9 x = .missing ↔
      x.inScope check_d25459ebc595_9.office check_d25459ebc595_9.matter = .yes ∧
      allocation check_d25459ebc595_9 x = .yes ∧ x.performed check_d25459ebc595_9.office check_d25459ebc595_9.matter = .no :=
  missing_iff _ _
example : tests check_d25459ebc595_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第四条（节选）　县级以上人民政府发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、应急管理、城市管理等部门在各自职责范围内做好林业相关工作。
职责分工事项
-/
def check_e48b5233847f_4 : Rule := ⟨.allocated, "县级以上人民政府发展改革、公安、财政、自然资源、生态环境、住房城乡建设、交通运输、水利、农业农村、应急管理、城市管理等部门", "做好林业相关工作"⟩
theorem rule_e48b5233847f_4 (x : Record) :
    assess check_e48b5233847f_4 x = .missing ↔
      x.inScope check_e48b5233847f_4.office check_e48b5233847f_4.matter = .yes ∧
      allocation check_e48b5233847f_4 x = .yes ∧ x.performed check_e48b5233847f_4.office check_e48b5233847f_4.matter = .no :=
  missing_iff _ _
example : tests check_e48b5233847f_4 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第十四条（节选）　各级人民政府的有关职能部门在各自职责范围内，配合卫生健康行政部门做好母婴保健工作。
职责分工事项
-/
def check_2d3f842df26e_14 : Rule := ⟨.allocated, "各级人民政府的有关职能部门", "配合卫生健康行政部门做好母婴保健工作"⟩
theorem rule_2d3f842df26e_14 (x : Record) :
    assess check_2d3f842df26e_14 x = .missing ↔
      x.inScope check_2d3f842df26e_14.office check_2d3f842df26e_14.matter = .yes ∧
      allocation check_2d3f842df26e_14 x = .yes ∧ x.performed check_2d3f842df26e_14.office check_2d3f842df26e_14.matter = .no :=
  missing_iff _ _
example : tests check_2d3f842df26e_14 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第四十二条（节选）　县级以上人民政府水行政主管部门负责对水土保持情况的监督检查。
直接负责事项
-/
def check_e236ca883642_42 : Rule := ⟨.direct, "县级以上人民政府水行政主管部门", "对水土保持情况的监督检查"⟩
theorem rule_e236ca883642_42 (x : Record) :
    assess check_e236ca883642_42 x = .missing ↔
      x.inScope check_e236ca883642_42.office check_e236ca883642_42.matter = .yes ∧
      allocation check_e236ca883642_42 x = .yes ∧ x.performed check_e236ca883642_42.office check_e236ca883642_42.matter = .no :=
  missing_iff _ _
example : tests check_e236ca883642_42 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第六条（节选）　自治区人民政府水行政主管部门负责全区水资源的统一管理和监督工作。
直接负责事项
-/
def check_2a384ddce6c1_6 : Rule := ⟨.direct, "自治区人民政府水行政主管部门", "全区水资源的统一管理和监督工作"⟩
theorem rule_2a384ddce6c1_6 (x : Record) :
    assess check_2a384ddce6c1_6 x = .missing ↔
      x.inScope check_2a384ddce6c1_6.office check_2a384ddce6c1_6.matter = .yes ∧
      allocation check_2a384ddce6c1_6 x = .yes ∧ x.performed check_2a384ddce6c1_6.office check_2a384ddce6c1_6.matter = .no :=
  missing_iff _ _
example : tests check_2a384ddce6c1_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第十七条（节选）　自治区人民政府发展改革部门和水行政主管部门负责全区水资源的宏观调配。
直接负责事项
-/
def check_2a384ddce6c1_17 : Rule := ⟨.direct, "自治区人民政府发展改革部门和水行政主管部门", "全区水资源的宏观调配"⟩
theorem rule_2a384ddce6c1_17 (x : Record) :
    assess check_2a384ddce6c1_17 x = .missing ↔
      x.inScope check_2a384ddce6c1_17.office check_2a384ddce6c1_17.matter = .yes ∧
      allocation check_2a384ddce6c1_17 x = .yes ∧ x.performed check_2a384ddce6c1_17.office check_2a384ddce6c1_17.matter = .no :=
  missing_iff _ _
example : tests check_2a384ddce6c1_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第五条（节选）　设区的市（地区）、县（市、区）人民政府（行署）科学技术行政部门负责本行政区域的科学技术进步工作。
直接负责事项
-/
def check_54079843570b_5 : Rule := ⟨.direct, "设区的市（地区）、县（市、区）人民政府（行署）科学技术行政部门", "本行政区域的科学技术进步工作"⟩
theorem rule_54079843570b_5 (x : Record) :
    assess check_54079843570b_5 x = .missing ↔
      x.inScope check_54079843570b_5.office check_54079843570b_5.matter = .yes ∧
      allocation check_54079843570b_5 x = .yes ∧ x.performed check_54079843570b_5.office check_54079843570b_5.matter = .no :=
  missing_iff _ _
example : tests check_54079843570b_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区布达拉宫文化遗产保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab5b9c0c166b
原文节选
第五条（节选）　文物保护管理机构负责布达拉宫文化遗产保护范围内的保护管理工作。
直接负责事项
-/
def check_bc75d3aab00d_5 : Rule := ⟨.direct, "文物保护管理机构", "布达拉宫文化遗产保护范围内的保护管理工作"⟩
theorem rule_bc75d3aab00d_5 (x : Record) :
    assess check_bc75d3aab00d_5 x = .missing ↔
      x.inScope check_bc75d3aab00d_5.office check_bc75d3aab00d_5.matter = .yes ∧
      allocation check_bc75d3aab00d_5 x = .yes ∧ x.performed check_bc75d3aab00d_5.office check_bc75d3aab00d_5.matter = .no :=
  missing_iff _ _
example : tests check_bc75d3aab00d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第三条（节选）　自治区人民政府住房和城乡建设主管部门负责全区建筑市场活动的监督管理工作；
直接负责事项
-/
def check_06ac4c5cfcec_3 : Rule := ⟨.direct, "自治区人民政府住房和城乡建设主管部门", "全区建筑市场活动的监督管理工作"⟩
theorem rule_06ac4c5cfcec_3 (x : Record) :
    assess check_06ac4c5cfcec_3 x = .missing ↔
      x.inScope check_06ac4c5cfcec_3.office check_06ac4c5cfcec_3.matter = .yes ∧
      allocation check_06ac4c5cfcec_3 x = .yes ∧ x.performed check_06ac4c5cfcec_3.office check_06ac4c5cfcec_3.matter = .no :=
  missing_iff _ _
example : tests check_06ac4c5cfcec_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第三十六条（节选）　县级以上人民政府住房和城乡建设主管部门负责本行政区域内工程质量监督管理工作。
直接负责事项
-/
def check_06ac4c5cfcec_36 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "本行政区域内工程质量监督管理工作"⟩
theorem rule_06ac4c5cfcec_36 (x : Record) :
    assess check_06ac4c5cfcec_36 x = .missing ↔
      x.inScope check_06ac4c5cfcec_36.office check_06ac4c5cfcec_36.matter = .yes ∧
      allocation check_06ac4c5cfcec_36 x = .yes ∧ x.performed check_06ac4c5cfcec_36.office check_06ac4c5cfcec_36.matter = .no :=
  missing_iff _ _
example : tests check_06ac4c5cfcec_36 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第五条（节选）　县级以上人民政府住房和城乡建设主管部门负责本行政区域内建设工程的安全生产监督管理。
直接负责事项
-/
def check_0fc350cb0dbe_5 : Rule := ⟨.direct, "县级以上人民政府住房和城乡建设主管部门", "本行政区域内建设工程的安全生产监督管理"⟩
theorem rule_0fc350cb0dbe_5 (x : Record) :
    assess check_0fc350cb0dbe_5 x = .missing ↔
      x.inScope check_0fc350cb0dbe_5.office check_0fc350cb0dbe_5.matter = .yes ∧
      allocation check_0fc350cb0dbe_5 x = .yes ∧ x.performed check_0fc350cb0dbe_5.office check_0fc350cb0dbe_5.matter = .no :=
  missing_iff _ _
example : tests check_0fc350cb0dbe_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第六条（节选）　自治区林业草原主管部门负责南北山绿化的政策制定、工作指导和监督管理。
直接负责事项
-/
def check_c480ad08e44b_6 : Rule := ⟨.direct, "自治区林业草原主管部门", "南北山绿化的政策制定、工作指导和监督管理"⟩
theorem rule_c480ad08e44b_6 (x : Record) :
    assess check_c480ad08e44b_6 x = .missing ↔
      x.inScope check_c480ad08e44b_6.office check_c480ad08e44b_6.matter = .yes ∧
      allocation check_c480ad08e44b_6 x = .yes ∧ x.performed check_c480ad08e44b_6.office check_c480ad08e44b_6.matter = .no :=
  missing_iff _ _
example : tests check_c480ad08e44b_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第九条（节选）　县级以上人民政府旅游主管部门负责本行政区域内旅游业的统筹协调、综合指导和监督管理工作。
直接负责事项
-/
def check_88912db05c36_9 : Rule := ⟨.direct, "县级以上人民政府旅游主管部门", "本行政区域内旅游业的统筹协调、综合指导和监督管理工作"⟩
theorem rule_88912db05c36_9 (x : Record) :
    assess check_88912db05c36_9 x = .missing ↔
      x.inScope check_88912db05c36_9.office check_88912db05c36_9.matter = .yes ∧
      allocation check_88912db05c36_9 x = .yes ∧ x.performed check_88912db05c36_9.office check_88912db05c36_9.matter = .no :=
  missing_iff _ _
example : tests check_88912db05c36_9 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第二十二条（节选）　县级以上人民政府民族事务部门负责本区域民族团结进步模范区创建的综合协调、服务指导、督促检查等具体工作。
直接负责事项
-/
def check_a8e2555458c8_22 : Rule := ⟨.direct, "县级以上人民政府民族事务部门", "本区域民族团结进步模范区创建的综合协调、服务指导、督促检查等具体工作"⟩
theorem rule_a8e2555458c8_22 (x : Record) :
    assess check_a8e2555458c8_22 x = .missing ↔
      x.inScope check_a8e2555458c8_22.office check_a8e2555458c8_22.matter = .yes ∧
      allocation check_a8e2555458c8_22 x = .yes ∧ x.performed check_a8e2555458c8_22.office check_a8e2555458c8_22.matter = .no :=
  missing_iff _ _
example : tests check_a8e2555458c8_22 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第八条（节选）　市（地）、县级气象主管机构负责本行政区域内气候资源监测、分析、评价、综合调查等工作。
直接负责事项
-/
def check_94a51d5fa0e1_8 : Rule := ⟨.direct, "市（地）、县级气象主管机构", "本行政区域内气候资源监测、分析、评价、综合调查等工作"⟩
theorem rule_94a51d5fa0e1_8 (x : Record) :
    assess check_94a51d5fa0e1_8 x = .missing ↔
      x.inScope check_94a51d5fa0e1_8.office check_94a51d5fa0e1_8.matter = .yes ∧
      allocation check_94a51d5fa0e1_8 x = .yes ∧ x.performed check_94a51d5fa0e1_8.office check_94a51d5fa0e1_8.matter = .no :=
  missing_iff _ _
example : tests check_94a51d5fa0e1_8 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第十七条（节选）　自治区、市（地）气象主管机构负责组织本行政区域的综合气候资源区划、单项气候资源区划以及专题气候资源区划。
直接负责事项
-/
def check_94a51d5fa0e1_17 : Rule := ⟨.direct, "自治区、市（地）气象主管机构", "组织本行政区域的综合气候资源区划、单项气候资源区划以及专题气候资源区划"⟩
theorem rule_94a51d5fa0e1_17 (x : Record) :
    assess check_94a51d5fa0e1_17 x = .missing ↔
      x.inScope check_94a51d5fa0e1_17.office check_94a51d5fa0e1_17.matter = .yes ∧
      allocation check_94a51d5fa0e1_17 x = .yes ∧ x.performed check_94a51d5fa0e1_17.office check_94a51d5fa0e1_17.matter = .no :=
  missing_iff _ _
example : tests check_94a51d5fa0e1_17 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第四条（节选）　各级人民政府水行政主管部门负责本行政区域内水利工程的监督管理工作。
直接负责事项
-/
def check_f40b13485c62_4 : Rule := ⟨.direct, "各级人民政府水行政主管部门", "本行政区域内水利工程的监督管理工作"⟩
theorem rule_f40b13485c62_4 (x : Record) :
    assess check_f40b13485c62_4 x = .missing ↔
      x.inScope check_f40b13485c62_4.office check_f40b13485c62_4.matter = .yes ∧
      allocation check_f40b13485c62_4 x = .yes ∧ x.performed check_f40b13485c62_4.office check_f40b13485c62_4.matter = .no :=
  missing_iff _ _
example : tests check_f40b13485c62_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第七条（节选）　县级以上人民政府有关部门在各自职责范围内，开展流动人口服务管理工作。
职责分工事项
-/
def check_485bb695aa8b_7 : Rule := ⟨.allocated, "县级以上人民政府有关部门", "开展流动人口服务管理工作"⟩
theorem rule_485bb695aa8b_7 (x : Record) :
    assess check_485bb695aa8b_7 x = .missing ↔
      x.inScope check_485bb695aa8b_7.office check_485bb695aa8b_7.matter = .yes ∧
      allocation check_485bb695aa8b_7 x = .yes ∧ x.performed check_485bb695aa8b_7.office check_485bb695aa8b_7.matter = .no :=
  missing_iff _ _
example : tests check_485bb695aa8b_7 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第二十六条（节选）　公安机关负责居住登记及居住证的申领受理、制作、发放、签注等管理工作；
直接负责事项
-/
def check_485bb695aa8b_26 : Rule := ⟨.direct, "公安机关", "居住登记及居住证的申领受理、制作、发放、签注等管理工作"⟩
theorem rule_485bb695aa8b_26 (x : Record) :
    assess check_485bb695aa8b_26 x = .missing ↔
      x.inScope check_485bb695aa8b_26.office check_485bb695aa8b_26.matter = .yes ∧
      allocation check_485bb695aa8b_26 x = .yes ∧ x.performed check_485bb695aa8b_26.office check_485bb695aa8b_26.matter = .no :=
  missing_iff _ _
example : tests check_485bb695aa8b_26 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第六条（节选）　县级以上人民政府测绘地理信息主管部门负责本行政区域测绘工作的统一监督管理。
直接负责事项
-/
def check_b60c080c7ac0_6 : Rule := ⟨.direct, "县级以上人民政府测绘地理信息主管部门", "本行政区域测绘工作的统一监督管理"⟩
theorem rule_b60c080c7ac0_6 (x : Record) :
    assess check_b60c080c7ac0_6 x = .missing ↔
      x.inScope check_b60c080c7ac0_6.office check_b60c080c7ac0_6.matter = .yes ∧
      allocation check_b60c080c7ac0_6 x = .yes ∧ x.performed check_b60c080c7ac0_6.office check_b60c080c7ac0_6.matter = .no :=
  missing_iff _ _
example : tests check_b60c080c7ac0_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第六条（节选）　县级以上人民政府其他有关部门在各自的职责范围内依法做好消防工作。
职责分工事项
-/
def check_a62c00e7ea04_6 : Rule := ⟨.allocated, "县级以上人民政府其他有关部门", "依法做好消防工作"⟩
theorem rule_a62c00e7ea04_6 (x : Record) :
    assess check_a62c00e7ea04_6 x = .missing ↔
      x.inScope check_a62c00e7ea04_6.office check_a62c00e7ea04_6.matter = .yes ∧
      allocation check_a62c00e7ea04_6 x = .yes ∧ x.performed check_a62c00e7ea04_6.office check_a62c00e7ea04_6.matter = .no :=
  missing_iff _ _
example : tests check_a62c00e7ea04_6 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第五十四条（节选）　消防救援机构负责火灾事故调查工作。
直接负责事项
-/
def check_a62c00e7ea04_54 : Rule := ⟨.direct, "消防救援机构", "火灾事故调查工作"⟩
theorem rule_a62c00e7ea04_54 (x : Record) :
    assess check_a62c00e7ea04_54 x = .missing ↔
      x.inScope check_a62c00e7ea04_54.office check_a62c00e7ea04_54.matter = .yes ∧
      allocation check_a62c00e7ea04_54 x = .yes ∧ x.performed check_a62c00e7ea04_54.office check_a62c00e7ea04_54.matter = .no :=
  missing_iff _ _
example : tests check_a62c00e7ea04_54 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第三条（节选）　县级以上人民政府价格主管部门负责本行政区域内涉案财物价格认定工作的指导、协调和监督管理。
直接负责事项
-/
def check_d7f4c34d8333_3 : Rule := ⟨.direct, "县级以上人民政府价格主管部门", "本行政区域内涉案财物价格认定工作的指导、协调和监督管理"⟩
theorem rule_d7f4c34d8333_3 (x : Record) :
    assess check_d7f4c34d8333_3 x = .missing ↔
      x.inScope check_d7f4c34d8333_3.office check_d7f4c34d8333_3.matter = .yes ∧
      allocation check_d7f4c34d8333_3 x = .yes ∧ x.performed check_d7f4c34d8333_3.office check_d7f4c34d8333_3.matter = .no :=
  missing_iff _ _
example : tests check_d7f4c34d8333_3 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第六条（节选）　自治区人民政府体育主管部门负责登山活动的管理工作。
直接负责事项
-/
def check_f134837770a5_6 : Rule := ⟨.direct, "自治区人民政府体育主管部门", "登山活动的管理工作"⟩
theorem rule_f134837770a5_6 (x : Record) :
    assess check_f134837770a5_6 x = .missing ↔
      x.inScope check_f134837770a5_6.office check_f134837770a5_6.matter = .yes ∧
      allocation check_f134837770a5_6 x = .yes ∧ x.performed check_f134837770a5_6.office check_f134837770a5_6.matter = .no :=
  missing_iff _ _
example : tests check_f134837770a5_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第十一条（节选）　自治区人民政府地质矿产主管部门负责本行政区域内矿产资源勘查、开采的监督管理工作。
直接负责事项
-/
def check_94352a7cabee_11 : Rule := ⟨.direct, "自治区人民政府地质矿产主管部门", "本行政区域内矿产资源勘查、开采的监督管理工作"⟩
theorem rule_94352a7cabee_11 (x : Record) :
    assess check_94352a7cabee_11 x = .missing ↔
      x.inScope check_94352a7cabee_11.office check_94352a7cabee_11.matter = .yes ∧
      allocation check_94352a7cabee_11 x = .yes ∧ x.performed check_94352a7cabee_11.office check_94352a7cabee_11.matter = .no :=
  missing_iff _ _
example : tests check_94352a7cabee_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第六条（节选）　地（市）、县（区）网信部门负责统筹协调本行政区域内的网络信息安全和监督管理工作。
直接负责事项
-/
def check_40f5add89353_6 : Rule := ⟨.direct, "地（市）、县（区）网信部门", "统筹协调本行政区域内的网络信息安全和监督管理工作"⟩
theorem rule_40f5add89353_6 (x : Record) :
    assess check_40f5add89353_6 x = .missing ↔
      x.inScope check_40f5add89353_6.office check_40f5add89353_6.matter = .yes ∧
      allocation check_40f5add89353_6 x = .yes ∧ x.performed check_40f5add89353_6.office check_40f5add89353_6.matter = .no :=
  missing_iff _ _
example : tests check_40f5add89353_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第六条（节选）　自治区人民政府药品监督管理部门负责全区药品监督管理工作。
直接负责事项
-/
def check_bcd8c72adc58_6 : Rule := ⟨.direct, "自治区人民政府药品监督管理部门", "全区药品监督管理工作"⟩
theorem rule_bcd8c72adc58_6 (x : Record) :
    assess check_bcd8c72adc58_6 x = .missing ↔
      x.inScope check_bcd8c72adc58_6.office check_bcd8c72adc58_6.matter = .yes ∧
      allocation check_bcd8c72adc58_6 x = .yes ∧ x.performed check_bcd8c72adc58_6.office check_bcd8c72adc58_6.matter = .no :=
  missing_iff _ _
example : tests check_bcd8c72adc58_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第四十条（节选）　地（市）行署（人民政府）、县（区）人民政府药品监督管理部门负责本行政区域内药品不良反应报告和监测的管理工作。
直接负责事项
-/
def check_bcd8c72adc58_40 : Rule := ⟨.direct, "地（市）行署（人民政府）、县（区）人民政府药品监督管理部门", "本行政区域内药品不良反应报告和监测的管理工作"⟩
theorem rule_bcd8c72adc58_40 (x : Record) :
    assess check_bcd8c72adc58_40 x = .missing ↔
      x.inScope check_bcd8c72adc58_40.office check_bcd8c72adc58_40.matter = .yes ∧
      allocation check_bcd8c72adc58_40 x = .yes ∧ x.performed check_bcd8c72adc58_40.office check_bcd8c72adc58_40.matter = .no :=
  missing_iff _ _
example : tests check_bcd8c72adc58_40 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39953420017b
原文节选
第十条（节选）　县级以上人民政府负责本行政区域内的行政执法监督工作。
直接负责事项
-/
def check_d6e4d08b4c84_10 : Rule := ⟨.direct, "县级以上人民政府", "本行政区域内的行政执法监督工作"⟩
theorem rule_d6e4d08b4c84_10 (x : Record) :
    assess check_d6e4d08b4c84_10 x = .missing ↔
      x.inScope check_d6e4d08b4c84_10.office check_d6e4d08b4c84_10.matter = .yes ∧
      allocation check_d6e4d08b4c84_10 x = .yes ∧ x.performed check_d6e4d08b4c84_10.office check_d6e4d08b4c84_10.matter = .no :=
  missing_iff _ _
example : tests check_d6e4d08b4c84_10 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第六条（节选）　县级以上社会治安综合治理部门负责见义勇为人员的奖励和保障工作的组织、协调、考核和见义勇为行为的确认、表彰等工作。
直接负责事项
-/
def check_9964549933cd_6 : Rule := ⟨.direct, "县级以上社会治安综合治理部门", "见义勇为人员的奖励和保障工作的组织、协调、考核和见义勇为行为的确认、表彰等工作"⟩
theorem rule_9964549933cd_6 (x : Record) :
    assess check_9964549933cd_6 x = .missing ↔
      x.inScope check_9964549933cd_6.office check_9964549933cd_6.matter = .yes ∧
      allocation check_9964549933cd_6 x = .yes ∧ x.performed check_9964549933cd_6.office check_9964549933cd_6.matter = .no :=
  missing_iff _ _
example : tests check_9964549933cd_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第五条（节选）　自治区通信主管部门负责全区通信设施规划、建设与保护的组织协调和监督管理工作。
直接负责事项
-/
def check_6c815ebee569_5 : Rule := ⟨.direct, "自治区通信主管部门", "全区通信设施规划、建设与保护的组织协调和监督管理工作"⟩
theorem rule_6c815ebee569_5 (x : Record) :
    assess check_6c815ebee569_5 x = .missing ↔
      x.inScope check_6c815ebee569_5.office check_6c815ebee569_5.matter = .yes ∧
      allocation check_6c815ebee569_5 x = .yes ∧ x.performed check_6c815ebee569_5.office check_6c815ebee569_5.matter = .no :=
  missing_iff _ _
example : tests check_6c815ebee569_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第五条（节选）　自治区人民政府公安机关交通管理部门负责全区道路交通安全管理工作。
直接负责事项
-/
def check_cd73cbb174f5_5 : Rule := ⟨.direct, "自治区人民政府公安机关交通管理部门", "全区道路交通安全管理工作"⟩
theorem rule_cd73cbb174f5_5 (x : Record) :
    assess check_cd73cbb174f5_5 x = .missing ↔
      x.inScope check_cd73cbb174f5_5.office check_cd73cbb174f5_5.matter = .yes ∧
      allocation check_cd73cbb174f5_5 x = .yes ∧ x.performed check_cd73cbb174f5_5.office check_cd73cbb174f5_5.matter = .no :=
  missing_iff _ _
example : tests check_cd73cbb174f5_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第十一条（节选）　农业农村主管部门负责拖拉机的登记、检验和拖拉机驾驶人的考试、发证和审验。
直接负责事项
-/
def check_cd73cbb174f5_11 : Rule := ⟨.direct, "农业农村主管部门", "拖拉机的登记、检验和拖拉机驾驶人的考试、发证和审验"⟩
theorem rule_cd73cbb174f5_11 (x : Record) :
    assess check_cd73cbb174f5_11 x = .missing ↔
      x.inScope check_cd73cbb174f5_11.office check_cd73cbb174f5_11.matter = .yes ∧
      allocation check_cd73cbb174f5_11 x = .yes ∧ x.performed check_cd73cbb174f5_11.office check_cd73cbb174f5_11.matter = .no :=
  missing_iff _ _
example : tests check_cd73cbb174f5_11 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第二十一条（节选）　自治区人民政府公安机关交通管理部门负责全区车辆登记和驾驶人考试、发证工作的指导、检查和监督。
直接负责事项
-/
def check_cd73cbb174f5_21 : Rule := ⟨.direct, "自治区人民政府公安机关交通管理部门", "全区车辆登记和驾驶人考试、发证工作的指导、检查和监督"⟩
theorem rule_cd73cbb174f5_21 (x : Record) :
    assess check_cd73cbb174f5_21 x = .missing ↔
      x.inScope check_cd73cbb174f5_21.office check_cd73cbb174f5_21.matter = .yes ∧
      allocation check_cd73cbb174f5_21 x = .yes ∧ x.performed check_cd73cbb174f5_21.office check_cd73cbb174f5_21.matter = .no :=
  missing_iff _ _
example : tests check_cd73cbb174f5_21 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第五十九条（节选）　口岸国际道路运输管理机构负责口岸地包括口岸查验现场的国际道路运输管理及监督检查工作。
直接负责事项
-/
def check_0ee86020247a_59 : Rule := ⟨.direct, "口岸国际道路运输管理机构", "口岸地包括口岸查验现场的国际道路运输管理及监督检查工作"⟩
theorem rule_0ee86020247a_59 (x : Record) :
    assess check_0ee86020247a_59 x = .missing ↔
      x.inScope check_0ee86020247a_59.office check_0ee86020247a_59.matter = .yes ∧
      allocation check_0ee86020247a_59 x = .yes ∧ x.performed check_0ee86020247a_59.office check_0ee86020247a_59.matter = .no :=
  missing_iff _ _
example : tests check_0ee86020247a_59 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第四条（节选）　自治区邮政管理机构负责全区邮政普遍服务和邮政市场的监督管理工作。
直接负责事项
-/
def check_0d2d1d5d9e34_4 : Rule := ⟨.direct, "自治区邮政管理机构", "全区邮政普遍服务和邮政市场的监督管理工作"⟩
theorem rule_0d2d1d5d9e34_4 (x : Record) :
    assess check_0d2d1d5d9e34_4 x = .missing ↔
      x.inScope check_0d2d1d5d9e34_4.office check_0d2d1d5d9e34_4.matter = .yes ∧
      allocation check_0d2d1d5d9e34_4 x = .yes ∧ x.performed check_0d2d1d5d9e34_4.office check_0d2d1d5d9e34_4.matter = .no :=
  missing_iff _ _
example : tests check_0d2d1d5d9e34_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
