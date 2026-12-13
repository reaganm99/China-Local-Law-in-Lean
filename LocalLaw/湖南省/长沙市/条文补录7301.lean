import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《长沙市人民代表大会常务委员会立法听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ebb183926
原文节选
第三条（节选）　本办法所称立法听证是指以公开举行会议的形式听取、收集公众对法规案的意见和建议，为常务委员会立法决策提供依据的活动。
定义的属类与限定语核对
-/
def check_159bd244cdb1_3 : Rule :=
  ⟨"立法听证", "以公开举行会议的形式听取、收集公众对法规案的意见和建议，为常务委员会立法决策提供依据", "活动", []⟩
theorem rule_159bd244cdb1_3 (e : Evidence) :
    review check_159bd244cdb1_3 e = .matched ↔ fits check_159bd244cdb1_3 e :=
  matched_iff check_159bd244cdb1_3 e
example : tests check_159bd244cdb1_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《长沙市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281eed8f6051
原文节选
第二条（节选）　本条例所称城乡建设档案是指在城乡规划、建设及其管理活动中直接形成的对国家和社会有保存价值的文字、图纸、图表、声像等纸质、电子和其他载体形式的材料。
定义的属类与限定语核对
-/
def check_f9d79e449f34_2 : Rule :=
  ⟨"城乡建设档案", "在城乡规划、建设及其管理活动中直接形成的对国家和社会有保存价值的文字、图纸、图表、声像等纸质、电子和其他载体形式", "材料", []⟩
theorem rule_f9d79e449f34_2 (e : Evidence) :
    review check_f9d79e449f34_2 e = .matched ↔ fits check_f9d79e449f34_2 e :=
  matched_iff check_f9d79e449f34_2 e
example : tests check_f9d79e449f34_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《长沙市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a45045ff6d3c
原文节选
第五十三条（节选）　本条例所称二次供水，是指当民用与工业建筑用水对水压、水量的要求超过城镇公共供水或自建设施供水管网能力时，通过储存、加压等设施经管道供给用户或者自用的供水方式。
定义的属类与限定语核对
-/
def check_d905177eea96_53 : Rule :=
  ⟨"二次供水", "当民用与工业建筑用水对水压、水量的要求超过城镇公共供水或自建设施供水管网能力时，通过储存、加压等设施经管道供给用户或者自用", "供水方式", []⟩
theorem rule_d905177eea96_53 (e : Evidence) :
    review check_d905177eea96_53 e = .matched ↔ fits check_d905177eea96_53 e :=
  matched_iff check_d905177eea96_53 e
example : tests check_d905177eea96_53 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《长沙市城市公共客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d8efa5ed6
原文节选
第六十五条（节选）　本条例所称城市公共客运是指利用城市公共汽车、出租汽车等公共交通工具及城市公共客运设施为公众提供交通服务的活动。
定义的属类与限定语核对
-/
def check_186f49e2f736_65 : Rule :=
  ⟨"城市公共客运", "利用城市公共汽车、出租汽车等公共交通工具及城市公共客运设施为公众提供交通服务", "活动", []⟩
theorem rule_186f49e2f736_65 (e : Evidence) :
    review check_186f49e2f736_65 e = .matched ↔ fits check_186f49e2f736_65 e :=
  matched_iff check_186f49e2f736_65 e
example : tests check_186f49e2f736_65 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《长沙市城市地下管线工程档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821b28b6380
原文节选
第三条（节选）　本条例所称地下管线工程档案，是指在地下管线工程的规划、建设及其管理活动中直接形成的对国家和社会具有保存价值的文宇、图表、声像、电子等各种载体的文件材料。
定义的属类与限定语核对
-/
def check_d5d0d0730aab_3 : Rule :=
  ⟨"地下管线工程档案", "在地下管线工程的规划、建设及其管理活动中直接形成的对国家和社会具有保存价值的文宇、图表、声像、电子等各种载体", "文件材料", []⟩
theorem rule_d5d0d0730aab_3 (e : Evidence) :
    review check_d5d0d0730aab_3 e = .matched ↔ fits check_d5d0d0730aab_3 e :=
  matched_iff check_d5d0d0730aab_3 e
example : tests check_d5d0d0730aab_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《长沙市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ef24be88718da
原文节选
第二条（节选）　本条例所称城市管理，是指为满足广大市民生活和工作需要，人民政府及其相关行政管理部门依法对城市公共设施和道路交通、市容环卫、环境保护、园林绿化等公共事务、秩序进行管理的活动。
定义的属类与限定语核对
-/
def check_936d43f730bf_2 : Rule :=
  ⟨"城市管理", "为满足广大市民生活和工作需要，人民政府及其相关行政管理部门依法对城市公共设施和道路交通、市容环卫、环境保护、园林绿化等公共事务、秩序进行管理", "活动", []⟩
theorem rule_936d43f730bf_2 (e : Evidence) :
    review check_936d43f730bf_2 e = .matched ↔ fits check_936d43f730bf_2 e :=
  matched_iff check_936d43f730bf_2 e
example : tests check_936d43f730bf_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
