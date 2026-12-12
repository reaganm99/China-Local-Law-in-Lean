import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第二十五条（节选）　禁止排放不符合规定的船舶压载水。
直接禁止行为
-/
def check_f953ef1d4022_25 : Rule := ⟨.direct, "", "", "排放不符合规定的船舶压载水"⟩
theorem rule_f953ef1d4022_25 (e : Evidence) :
    review check_f953ef1d4022_25 e = .conflict ↔ conflictFacts check_f953ef1d4022_25 e :=
  conflict_iff check_f953ef1d4022_25 e
example : tests check_f953ef1d4022_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区平陆运河保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601949205af0622a2
原文节选
第二十六条（节选）　平陆运河保护范围内禁止天然林商业性采伐。
直接禁止行为
-/
def check_f953ef1d4022_26 : Rule := ⟨.direct, "平陆运河保护范围内", "", "天然林商业性采伐"⟩
theorem rule_f953ef1d4022_26 (e : Evidence) :
    review check_f953ef1d4022_26 e = .conflict ↔ conflictFacts check_f953ef1d4022_26 e :=
  conflict_iff check_f953ef1d4022_26 e
example : tests check_f953ef1d4022_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第十七条（节选）　禁止企业事业单位和其他生产经营者无排污许可证或者违反排污许可证的规定向水体排放废水、污水。
直接禁止行为
-/
def check_3d2ad24e5d8b_17 : Rule := ⟨.direct, "", "", "企业事业单位和其他生产经营者无排污许可证或者违反排污许可证的规定向水体排放废水、污水"⟩
theorem rule_3d2ad24e5d8b_17 (e : Evidence) :
    review check_3d2ad24e5d8b_17 e = .conflict ↔ conflictFacts check_3d2ad24e5d8b_17 e :=
  conflict_iff check_3d2ad24e5d8b_17 e
example : tests check_3d2ad24e5d8b_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第三十六条（节选）　禁止新建不符合国家产业政策的生产项目以及其他严重污染水环境的生产项目。
直接禁止行为
-/
def check_3d2ad24e5d8b_36 : Rule := ⟨.direct, "", "", "新建不符合国家产业政策的生产项目以及其他严重污染水环境的生产项目"⟩
theorem rule_3d2ad24e5d8b_36 (e : Evidence) :
    review check_3d2ad24e5d8b_36 e = .conflict ↔ conflictFacts check_3d2ad24e5d8b_36 e :=
  conflict_iff check_3d2ad24e5d8b_36 e
example : tests check_3d2ad24e5d8b_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第四十六条（节选）　在城镇雨水、污水分流地区，任何单位和个人不得向雨水收集口、雨水管道排放或者倾倒污水和垃圾等废弃物。
直接禁止行为
-/
def check_3d2ad24e5d8b_46 : Rule := ⟨.direct, "在城镇雨水、污水分流地区，任何单位和个人", "", "向雨水收集口、雨水管道排放或者倾倒污水和垃圾等废弃物"⟩
theorem rule_3d2ad24e5d8b_46 (e : Evidence) :
    review check_3d2ad24e5d8b_46 e = .conflict ↔ conflictFacts check_3d2ad24e5d8b_46 e :=
  conflict_iff check_3d2ad24e5d8b_46 e
example : tests check_3d2ad24e5d8b_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第五十五条（节选）　禁止使用报废或者不符合标准的船舶航行作业。
直接禁止行为
-/
def check_3d2ad24e5d8b_55 : Rule := ⟨.direct, "", "", "使用报废或者不符合标准的船舶航行作业"⟩
theorem rule_3d2ad24e5d8b_55 (e : Evidence) :
    review check_3d2ad24e5d8b_55 e = .conflict ↔ conflictFacts check_3d2ad24e5d8b_55 e :=
  conflict_iff check_3d2ad24e5d8b_55 e
example : tests check_3d2ad24e5d8b_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c552788655fc6
原文节选
第九条（节选）　禁止将有毒有害废物用作肥料或者用于造田和土地复垦。
直接禁止行为
-/
def check_81ffe1dcd294_9 : Rule := ⟨.direct, "", "", "将有毒有害废物用作肥料或者用于造田和土地复垦"⟩
theorem rule_81ffe1dcd294_9 (e : Evidence) :
    review check_81ffe1dcd294_9 e = .conflict ↔ conflictFacts check_81ffe1dcd294_9 e :=
  conflict_iff check_81ffe1dcd294_9 e
example : tests check_81ffe1dcd294_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第二十一条（节选）　禁止以修改保质期或者调换包装等任何方式销售超过保质期的食品、食品添加剂。
直接禁止行为
-/
def check_17b6ffb4d880_21 : Rule := ⟨.direct, "", "", "以修改保质期或者调换包装等任何方式销售超过保质期的食品、食品添加剂"⟩
theorem rule_17b6ffb4d880_21 (e : Evidence) :
    review check_17b6ffb4d880_21 e = .conflict ↔ conflictFacts check_17b6ffb4d880_21 e :=
  conflict_iff check_17b6ffb4d880_21 e
example : tests check_17b6ffb4d880_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
