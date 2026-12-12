import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第十七条（节选）　临街建筑物、构筑物的所有人或者使用人不得违规改变建筑物、构筑物形态和装饰风格、色彩。
直接禁止行为
-/
def check_0ed34c737008_17 : Rule := ⟨.direct, "临街建筑物、构筑物的所有人或者使用人", "", "违规改变建筑物、构筑物形态和装饰风格、色彩"⟩
theorem rule_0ed34c737008_17 (e : Evidence) :
    review check_0ed34c737008_17 e = .conflict ↔ conflictFacts check_0ed34c737008_17 e :=
  conflict_iff check_0ed34c737008_17 e
example : tests check_0ed34c737008_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第十八条（节选）　单位和个人不得在居住区的公共区域内堆放物品或者搭建设施。
直接禁止行为
-/
def check_0ed34c737008_18 : Rule := ⟨.direct, "单位和个人", "", "在居住区的公共区域内堆放物品或者搭建设施"⟩
theorem rule_0ed34c737008_18 (e : Evidence) :
    review check_0ed34c737008_18 e = .conflict ↔ conflictFacts check_0ed34c737008_18 e :=
  conflict_iff check_0ed34c737008_18 e
example : tests check_0ed34c737008_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第二十二条（节选）　禁止擅自在信息栏以外的建筑物、围墙、地面、雕塑、楼道、立杆、树木上等张贴、喷涂、刻画各类信息。
擅自行为限制
-/
def check_0ed34c737008_22 : Rule := ⟨.unilateral, "", "擅自", "在信息栏以外的建筑物、围墙、地面、雕塑、楼道、立杆、树木上等张贴、喷涂、刻画各类信息"⟩
theorem rule_0ed34c737008_22 (e : Evidence) :
    review check_0ed34c737008_22 e = .conflict ↔ conflictFacts check_0ed34c737008_22 e :=
  conflict_iff check_0ed34c737008_22 e
example : tests check_0ed34c737008_22 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第三十一条（节选）　从事车辆修理、装饰、清洗等作业不得妨碍门前道路通行或者占用公共区域堆放设备、废弃物；
直接禁止行为
-/
def check_0ed34c737008_31 : Rule := ⟨.direct, "从事车辆修理、装饰、清洗等作业", "", "妨碍门前道路通行或者占用公共区域堆放设备、废弃物"⟩
theorem rule_0ed34c737008_31 (e : Evidence) :
    review check_0ed34c737008_31 e = .conflict ↔ conflictFacts check_0ed34c737008_31 e :=
  conflict_iff check_0ed34c737008_31 e
example : tests check_0ed34c737008_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第三十七条（节选）　禁止随意倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾。
直接禁止行为
-/
def check_0ed34c737008_37 : Rule := ⟨.direct, "", "", "随意倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾"⟩
theorem rule_0ed34c737008_37 (e : Evidence) :
    review check_0ed34c737008_37 e = .conflict ↔ conflictFacts check_0ed34c737008_37 e :=
  conflict_iff check_0ed34c737008_37 e
example : tests check_0ed34c737008_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第十九条（节选）　村域内自然资源、风景名胜、森林公园、湿地草原、饮用水水源等依法保护的区域以及易发自然灾害、不适宜生产生活的区域，不得规划建设新庄点。
直接禁止行为
-/
def check_d03d68c0bed9_19 : Rule := ⟨.direct, "村域内自然资源、风景名胜、森林公园、湿地草原、饮用水水源等依法保护的区域以及易发自然灾害、不适宜生产生活的区域，", "", "规划建设新庄点"⟩
theorem rule_d03d68c0bed9_19 (e : Evidence) :
    review check_d03d68c0bed9_19 e = .conflict ↔ conflictFacts check_d03d68c0bed9_19 e :=
  conflict_iff check_d03d68c0bed9_19 e
example : tests check_d03d68c0bed9_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第三十一条（节选）　未依法进行环境影响评价的开发利用规划，不得组织实施；
直接禁止行为
-/
def check_d03d68c0bed9_31 : Rule := ⟨.direct, "未依法进行环境影响评价的开发利用规划，", "", "组织实施"⟩
theorem rule_d03d68c0bed9_31 (e : Evidence) :
    review check_d03d68c0bed9_31 e = .conflict ↔ conflictFacts check_d03d68c0bed9_31 e :=
  conflict_iff check_d03d68c0bed9_31 e
example : tests check_d03d68c0bed9_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吴忠市村庄规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176658024227a0e
原文节选
第四十八条（节选）　建设单位或者个人不得擅自改变乡村建设规划许可证许可的事项；
擅自行为限制
-/
def check_d03d68c0bed9_48 : Rule := ⟨.unilateral, "建设单位或者个人", "擅自", "改变乡村建设规划许可证许可的事项"⟩
theorem rule_d03d68c0bed9_48 (e : Evidence) :
    review check_d03d68c0bed9_48 e = .conflict ↔ conflictFacts check_d03d68c0bed9_48 e :=
  conflict_iff check_d03d68c0bed9_48 e
example : tests check_d03d68c0bed9_48 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《吴忠市清水河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2a26b2801187
原文节选
第十四条（节选）　禁止未依法取得排污许可证或者违反排污许可证规定排放水污染物。
直接禁止行为
-/
def check_53c37b4b4f46_14 : Rule := ⟨.direct, "", "", "未依法取得排污许可证或者违反排污许可证规定排放水污染物"⟩
theorem rule_53c37b4b4f46_14 (e : Evidence) :
    review check_53c37b4b4f46_14 e = .conflict ↔ conflictFacts check_53c37b4b4f46_14 e :=
  conflict_iff check_53c37b4b4f46_14 e
example : tests check_53c37b4b4f46_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
