import LocalLaw.Commendations

/- 仅核对单位或个人所作贡献等条件以及条文列明的表彰、奖励形式。
办理机关、评定标准、适用的外部规定、例外和程序均须另行核实。
顿号并列与合称单独处理，保留“和”与“或者”的区别。
不判断实际是否获奖，不推定有请求权、具体奖项或金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Commendations

/- 《浙江省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854697013e9
原文节选
第五条（节选）　对在矿山安全生产，防止矿山事故，参加矿山抢险救护，进行矿山安全科学技术研究等方面取得显著成绩的单位或者个人，各级人民政府及其安全生产监督管理部门、矿山企业主管部门和矿山企业应当给予表彰或者奖励。
表彰或者奖励适用对象核对
-/
def check_faaa796157c7_5 : Rule :=
  ⟨"对", "在矿山安全生产，防止矿山事故，参加矿山抢险救护，进行矿山安全科学技术研究等方面取得显著成绩的", true, true, "，各级人民政府及其安全生产监督管理部门、矿山企业主管部门和矿山企业应当给予", .either⟩
theorem rule_faaa796157c7_5 (e : Evidence) :
    review check_faaa796157c7_5 e = .either ↔ ready check_faaa796157c7_5 e :=
  ready_iff check_faaa796157c7_5 e
example : tests check_faaa796157c7_5 =
    [.either, .either, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第十条（节选）　对文物保护工作中有显著成绩的单位和个人，由县级以上人民政府或者文物行政部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_50e39c7537f2_10 : Rule :=
  ⟨"对", "文物保护工作中有显著成绩的", true, true, "，由县级以上人民政府或者文物行政部门给予", .listed⟩
theorem rule_50e39c7537f2_10 (e : Evidence) :
    review check_50e39c7537f2_10 e = .listed ↔ ready check_50e39c7537f2_10 e :=
  ready_iff check_50e39c7537f2_10 e
example : tests check_50e39c7537f2_10 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《浙江省松材线虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb244bf2139
原文节选
第十条（节选）　县级以上人民政府及其林业行政主管部门对在松材线虫病防治工作中做出显著成绩的单位和个人，给予表彰。
表彰适用对象核对
-/
def check_8c7969bfd8c5_10 : Rule :=
  ⟨"县级以上人民政府及其林业行政主管部门对", "在松材线虫病防治工作中做出显著成绩的", true, true, "，给予", .praise⟩
theorem rule_8c7969bfd8c5_10 (e : Evidence) :
    review check_8c7969bfd8c5_10 e = .praise ↔ ready check_8c7969bfd8c5_10 e :=
  ready_iff check_8c7969bfd8c5_10 e
example : tests check_8c7969bfd8c5_10 =
    [.praise, .praise, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第十条（节选）　对积极推行殡葬改革、取得显著成绩的单位和个人，各级人民政府和有关部门应当给予表彰和奖励。
表彰和奖励适用对象核对
-/
def check_a5d48e7916ba_10 : Rule :=
  ⟨"对", "积极推行殡葬改革、取得显著成绩的", true, true, "，各级人民政府和有关部门应当给予", .both⟩
theorem rule_a5d48e7916ba_10 (e : Evidence) :
    review check_a5d48e7916ba_10 e = .both ↔ ready check_a5d48e7916ba_10 e :=
  ready_iff check_a5d48e7916ba_10 e
example : tests check_a5d48e7916ba_10 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第七条（节选）　对开展法律援助工作成绩突出的单位和个人，由县级以上人民政府或者司法行政部门给予表彰、奖励。
表彰、奖励适用对象核对
-/
def check_8bd008931384_7 : Rule :=
  ⟨"对", "开展法律援助工作成绩突出的", true, true, "，由县级以上人民政府或者司法行政部门给予", .listed⟩
theorem rule_8bd008931384_7 (e : Evidence) :
    review check_8bd008931384_7 e = .listed ↔ ready check_8bd008931384_7 e :=
  ready_iff check_8bd008931384_7 e
example : tests check_8bd008931384_7 =
    [.listed, .listed, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《浙江省鉴湖水域保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fcf9d1ef9
原文节选
第十六条（节选）　凡认真执行和遵守本条例，对保护鉴湖水域作出显著贡献的单位和个人，由有关市、县（区）人民政府给予奖励。
奖励适用对象核对
-/
def check_d16b582efcd8_16 : Rule :=
  ⟨"凡认真执行和遵守本条例，对", "保护鉴湖水域作出显著贡献的", true, true, "，由有关市、县（区）人民政府给予", .reward⟩
theorem rule_d16b582efcd8_16 (e : Evidence) :
    review check_d16b582efcd8_16 e = .reward ↔ ready check_d16b582efcd8_16 e :=
  ready_iff check_d16b582efcd8_16 e
example : tests check_d16b582efcd8_16 =
    [.reward, .reward, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第六条（节选）　县级以上人民政府及文化行政部门对非物质文化遗产保护工作中做出显著成绩的单位和个人，应当予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_27d97e437ab1_6 : Rule :=
  ⟨"县级以上人民政府及文化行政部门对", "非物质文化遗产保护工作中做出显著成绩的", true, true, "，应当予以", .both⟩
theorem rule_27d97e437ab1_6 (e : Evidence) :
    review check_27d97e437ab1_6 e = .both ↔ ready check_27d97e437ab1_6 e :=
  ready_iff check_27d97e437ab1_6 e
example : tests check_27d97e437ab1_6 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

/- 《浙江省预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f46d3519
原文节选
第二十四条（节选）　各级人民政府对预防和制止家庭暴力工作有突出贡献的单位和个人，应当予以表彰和奖励。
表彰和奖励适用对象核对
-/
def check_87c4c658a4ee_24 : Rule :=
  ⟨"各级人民政府对", "预防和制止家庭暴力工作有突出贡献的", true, true, "，应当予以", .both⟩
theorem rule_87c4c658a4ee_24 (e : Evidence) :
    review check_87c4c658a4ee_24 e = .both ↔ ready check_87c4c658a4ee_24 e :=
  ready_iff check_87c4c658a4ee_24 e
example : tests check_87c4c658a4ee_24 =
    [.both, .both, .pending, .missingAchievement, .pending, .differentBody,
     .pending, .conditionsUnmet, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
