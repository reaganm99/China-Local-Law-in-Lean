import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第十五条（节选）　任何组织和个人不得在确定的绿化带规划用地范围内擅自经营建设、林木砍伐、采石挖沙、开荒耕作。
普遍禁止
-/
def check_31bf17b1427c_15 : Rule := ⟨.publicActors, "任何组织和个人", "在确定的绿化带规划用地范围内擅自经营建设、林木砍伐、采石挖沙、开荒耕作", true⟩
theorem rule_31bf17b1427c_15 (xs : List Entry) :
    review check_31bf17b1427c_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_31bf17b1427c_15 x :=
  witness _ _
example : tests check_31bf17b1427c_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第五十条（节选）　任何单位和个人不得擅自改变公共厕所用途。
普遍禁止
-/
def check_aca150766727_50 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变公共厕所用途", true⟩
theorem rule_aca150766727_50 (xs : List Entry) :
    review check_aca150766727_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aca150766727_50 x :=
  witness _ _
example : tests check_aca150766727_50 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第五十一条（节选）　任何单位和个人不得擅自拆除、迁移、改建、停用公共环境卫生设施和改变环境卫生设施公共用途。
普遍禁止
-/
def check_aca150766727_51 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、迁移、改建、停用公共环境卫生设施和改变环境卫生设施公共用途", true⟩
theorem rule_aca150766727_51 (xs : List Entry) :
    review check_aca150766727_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aca150766727_51 x :=
  witness _ _
example : tests check_aca150766727_51 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第五条（节选）　村（居）民委员会应当加强文明行为宣传、教育和引导，组织村（居）民依法制定和实施村规民约、居民公约，培育文明乡风。
村居委员会职责
-/
def check_e4ea37d0610d_5 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为宣传、教育和引导，组织村（居）民依法制定和实施村规民约、居民公约，培育文明乡风", false⟩
theorem rule_e4ea37d0610d_5 (xs : List Entry) :
    review check_e4ea37d0610d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e4ea37d0610d_5 x :=
  witness _ _
example : tests check_e4ea37d0610d_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第十一条（节选）　各级人民政府应当把普及科学卫生知识、改善饮用水条件、改善厕所和环境卫生治理、除害防病等工作列入目标管理责任制。
各级职责
-/
def check_3f81fb051c07_11 : Rule := ⟨.localLevels, "各级人民政府", "把普及科学卫生知识、改善饮用水条件、改善厕所和环境卫生治理、除害防病等工作列入目标管理责任制", false⟩
theorem rule_3f81fb051c07_11 (xs : List Entry) :
    review check_3f81fb051c07_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3f81fb051c07_11 x :=
  witness _ _
example : tests check_3f81fb051c07_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照职责做好本区域内红色资源保护传承工作。
乡镇和街道职责
-/
def check_4524668c2df9_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本区域内红色资源保护传承工作", false⟩
theorem rule_4524668c2df9_5 (xs : List Entry) :
    review check_4524668c2df9_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4524668c2df9_5 x :=
  witness _ _
example : tests check_4524668c2df9_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昌都市芒康盐井古盐田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788486e760477
原文节选
第八条（节选）　任何单位和个人不得擅自移动、拆除和损毁。
普遍禁止
-/
def check_32a775fc5d39_8 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、拆除和损毁", true⟩
theorem rule_32a775fc5d39_8 (xs : List Entry) :
    review check_32a775fc5d39_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_32a775fc5d39_8 x :=
  witness _ _
example : tests check_32a775fc5d39_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当依法做好本辖区内饮用水水源地保护、宣传教育等工作，并配合相关主管部门开展水源地的监督检查、污染源排查、水源工程设施维护等相关工作。
乡镇和街道职责
-/
def check_a12d7e6b2700_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "依法做好本辖区内饮用水水源地保护、宣传教育等工作，并配合相关主管部门开展水源地的监督检查、污染源排查、水源工程设施维护等相关工作", false⟩
theorem rule_a12d7e6b2700_7 (xs : List Entry) :
    review check_a12d7e6b2700_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a12d7e6b2700_7 x :=
  witness _ _
example : tests check_a12d7e6b2700_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第十七条（节选）　任何单位和个人不得涂抹、损毁或者擅自移动饮用水水源保护区和分散式饮用水水源保护范围的地理界标、警示标志、护栏围网等隔离防护设施以及宣传牌。
普遍禁止
-/
def check_a12d7e6b2700_17 : Rule := ⟨.publicActors, "任何单位和个人", "涂抹、损毁或者擅自移动饮用水水源保护区和分散式饮用水水源保护范围的地理界标、警示标志、护栏围网等隔离防护设施以及宣传牌", true⟩
theorem rule_a12d7e6b2700_17 (xs : List Entry) :
    review check_a12d7e6b2700_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a12d7e6b2700_17 x :=
  witness _ _
example : tests check_a12d7e6b2700_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
