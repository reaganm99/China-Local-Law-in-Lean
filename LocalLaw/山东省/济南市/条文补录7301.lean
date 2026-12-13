import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《济南市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849c10808b1
原文节选
第十八条（节选）　本办法所称地名的有偿冠名，是指人民政府根据企业申请，用体现企业的名称或用商标、品牌作专名命名地名，并向申请人收取地名冠名费的行为。
定义的属类与限定语核对
-/
def check_d29f06259dff_18 : Rule :=
  ⟨"地名的有偿冠名", "人民政府根据企业申请，用体现企业的名称或用商标、品牌作专名命名地名，并向申请人收取地名冠名费", "行为", []⟩
theorem rule_d29f06259dff_18 (e : Evidence) :
    review check_d29f06259dff_18 e = .matched ↔ fits check_d29f06259dff_18 e :=
  matched_iff check_d29f06259dff_18 e
example : tests check_d29f06259dff_18 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第三条（节选）　本条例所称志愿服务是指出于本人自愿，经志愿服务组织安排，无偿为社会和他人提供服务与帮助的行为。
定义的属类与限定语核对
-/
def check_11dc18d790f9_3 : Rule :=
  ⟨"志愿服务", "出于本人自愿，经志愿服务组织安排，无偿为社会和他人提供服务与帮助", "行为", []⟩
theorem rule_11dc18d790f9_3 (e : Evidence) :
    review check_11dc18d790f9_3 e = .matched ↔ fits check_11dc18d790f9_3 e :=
  matched_iff check_11dc18d790f9_3 e
example : tests check_11dc18d790f9_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第四十八条（节选）　本条例所称展示区，是指专项规划在城市重点商业中心内划定，用于引导户外广告和牌匾标识集中设置的区域。
定义的属类与限定语核对
-/
def check_3dd15d4afca7_48 : Rule :=
  ⟨"展示区", "专项规划在城市重点商业中心内划定，用于引导户外广告和牌匾标识集中设置", "区域", []⟩
theorem rule_3dd15d4afca7_48 (e : Evidence) :
    review check_3dd15d4afca7_48 e = .matched ↔ fits check_3dd15d4afca7_48 e :=
  matched_iff check_3dd15d4afca7_48 e
example : tests check_3dd15d4afca7_48 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《济南市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022a78a2a4f03
原文节选
第三十四条（节选）　本条例所称机动车是指由内燃机动力装置驱动或者牵引的，上道路行驶的，供人员乘用或者用于运送物品以及进行专项作业的轮式车辆。
定义的属类与限定语核对
-/
def check_e93ddb2ef599_34 : Rule :=
  ⟨"机动车", "由内燃机动力装置驱动或者牵引的，上道路行驶的，供人员乘用或者用于运送物品以及进行专项作业", "轮式车辆", []⟩
theorem rule_e93ddb2ef599_34 (e : Evidence) :
    review check_e93ddb2ef599_34 e = .matched ↔ fits check_e93ddb2ef599_34 e :=
  matched_iff check_e93ddb2ef599_34 e
example : tests check_e93ddb2ef599_34 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《济南市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a022ac40225457
原文节选
第四十二条（节选）　本条例所称中心城范围，是指东至东巨野河、西至南大沙河以东（归德镇界）、南至南部双尖山、兴隆山一带山体及济莱高速公路、北至黄河及济青高速公路的区域。
定义的属类与限定语核对
-/
def check_c2dd07cbd482_42 : Rule :=
  ⟨"中心城范围", "东至东巨野河、西至南大沙河以东（归德镇界）、南至南部双尖山、兴隆山一带山体及济莱高速公路、北至黄河及济青高速公路", "区域", []⟩
theorem rule_c2dd07cbd482_42 (e : Evidence) :
    review check_c2dd07cbd482_42 e = .matched ↔ fits check_c2dd07cbd482_42 e :=
  matched_iff check_c2dd07cbd482_42 e
example : tests check_c2dd07cbd482_42 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第十四条（节选）　本条例所称业主，是指物业管理区域内不动产权属证书或者不动产登记簿记载的房屋所有权人。
定义的属类与限定语核对
-/
def check_6a0924ef5b6d_14 : Rule :=
  ⟨"业主", "物业管理区域内不动产权属证书或者不动产登记簿记载", "房屋所有权人", []⟩
theorem rule_6a0924ef5b6d_14 (e : Evidence) :
    review check_6a0924ef5b6d_14 e = .matched ↔ fits check_6a0924ef5b6d_14 e :=
  matched_iff check_6a0924ef5b6d_14 e
example : tests check_6a0924ef5b6d_14 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《济南市绩效管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685588a5e70d86
原文节选
第二条（节选）　本条例所称绩效管理，是指根据本行政区域的发展目标和绩效责任单位、个人履行的职责设定绩效目标，实施日常监管，并对目标的完成情况和实际效果进行绩效考核，以达到绩效不断提升的全过程管理。
定义的属类与限定语核对
-/
def check_183554a0a20c_2 : Rule :=
  ⟨"绩效管理", "根据本行政区域的发展目标和绩效责任单位、个人履行的职责设定绩效目标，实施日常监管，并对目标的完成情况和实际效果进行绩效考核，以达到绩效不断提升", "全过程管理", []⟩
theorem rule_183554a0a20c_2 (e : Evidence) :
    review check_183554a0a20c_2 e = .matched ↔ fits check_183554a0a20c_2 e :=
  matched_iff check_183554a0a20c_2 e
example : tests check_183554a0a20c_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第三条（节选）　本条例所称钢结构建筑，是指结构以各种钢构件受力为主，使用各种轻质建材为围护体系的建筑。
定义的属类与限定语核对
-/
def check_f3f9f3acdb3d_3 : Rule :=
  ⟨"钢结构建筑", "结构以各种钢构件受力为主，使用各种轻质建材为围护体系", "建筑", []⟩
theorem rule_f3f9f3acdb3d_3 (e : Evidence) :
    review check_f3f9f3acdb3d_3 e = .matched ↔ fits check_f3f9f3acdb3d_3 e :=
  matched_iff check_f3f9f3acdb3d_3 e
example : tests check_f3f9f3acdb3d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
