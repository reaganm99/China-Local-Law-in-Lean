import LocalLaw.Accountability

/- 核对原文处分分支的适用条件、责任事由、明示机关与责任对象、处分用语。
列举式保留主体前文并取各项的析取，单句将整个条件作为一个事由，不拆解其中的并列关系。
机关、对象未单列时在适用前提中核实。事实认定、权限和依法处理的其他要求由外部提供。
匹配仅表示与本分支相符，不作实际处分决定，不处理刑事责任等其他分支。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Accountability

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第二十五条（节选）　国家机关的工作人员在水系保护工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_235a1e614333_25 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关的工作人员在水系保护工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_235a1e614333_25 (e : Evidence) :
    review check_235a1e614333_25 e = .matched ↔ supported check_235a1e614333_25 e :=
  matched_iff check_235a1e614333_25 e
example : tests check_235a1e614333_25 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第五十四条（节选）　国家工作人员在全域旅游发展工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_f15b0f499e32_54 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在全域旅游发展工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_f15b0f499e32_54 (e : Evidence) :
    review check_f15b0f499e32_54 e = .matched ↔ supported check_f15b0f499e32_54 e :=
  matched_iff check_f15b0f499e32_54 e
example : tests check_f15b0f499e32_54 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《拉萨市古村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810172019c85522d1a
原文节选
第三十条（节选）　市、县（区）、乡（镇）人民政府（街道办事处）及相关责任单位的工作人员玩忽职守、滥用职权、徇私舞弊的，由其所在单位或者上级主管部门给予行政处分；
履职行为行政处分核对
-/
def check_726544264685_30 : Rule := ⟨"", "由其所在单位或者上级主管部门给予行政处分", some "其所在单位或者上级主管部门", none, .administrative,
    "市、县（区）、乡（镇）人民政府（街道办事处）及相关责任单位的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_726544264685_30 (e : Evidence) :
    review check_726544264685_30 e = .matched ↔ supported check_726544264685_30 e :=
  matched_iff check_726544264685_30 e
example : tests check_726544264685_30 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《拉萨市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01962411c3fa3e77
原文节选
第三十九条（节选）　有关部门的工作人员在城市供水用水管理中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_5dca7e863091_39 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "有关部门的工作人员在城市供水用水管理中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_5dca7e863091_39 (e : Evidence) :
    review check_5dca7e863091_39 e = .matched ↔ supported check_5dca7e863091_39 e :=
  matched_iff check_5dca7e863091_39 e
example : tests check_5dca7e863091_39 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第三十八条（节选）　各级人民政府、有关部门在城市管理工作中不履行职责、违反规定履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的，对负有责任的领导人员和直接责任人员依法给予处分。
履职行为处分核对
-/
def check_4cba56d63f79_38 : Rule := ⟨"", "对负有责任的领导人员和直接责任人员依法给予处分", none, some "负有责任的领导人员和直接责任人员", .discipline,
    "各级人民政府、有关部门在城市管理工作中不履行职责、违反规定履行职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的", []⟩
theorem rule_4cba56d63f79_38 (e : Evidence) :
    review check_4cba56d63f79_38 e = .matched ↔ supported check_4cba56d63f79_38 e :=
  matched_iff check_4cba56d63f79_38 e
example : tests check_4cba56d63f79_38 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第三十一条（节选）　国家工作人员在建筑垃圾管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_d62f32ccbf35_31 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在建筑垃圾管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_d62f32ccbf35_31 (e : Evidence) :
    review check_d62f32ccbf35_31 e = .matched ↔ supported check_d62f32ccbf35_31 e :=
  matched_iff check_d62f32ccbf35_31 e
example : tests check_d62f32ccbf35_31 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文节选
第十七条（节选）　有关行政管理人员违反本条例规定，有下列情形之一的，由其所在单位或者上级主管部门对负有直接责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不执行或者擅自变更自然保护区总体规划、详细规划的；（二）对破坏自然资源和自然环境等违法行为不予处理的；（三）违法批准在自然保护区内建设污染自然环境或者破坏自然资源项目的；（四）违法批准在自然保护区内开展生产经营活动的；（五）超越权限批准进入自然保护区从事相关活动的；（六）其他滥用职权、玩忽职守、徇私舞弊的行为。
列举行为处分核对
-/
def check_debea8418514_17 : Rule := ⟨"有关行政管理人员违反本条例规定，", "由其所在单位或者上级主管部门对负有直接责任的主管人员和其他直接责任人员依法给予处分", some "其所在单位或者上级主管部门", some "负有直接责任的主管人员和其他直接责任人员", .discipline,
    "不执行或者擅自变更自然保护区总体规划、详细规划的", ["对破坏自然资源和自然环境等违法行为不予处理的", "违法批准在自然保护区内建设污染自然环境或者破坏自然资源项目的", "违法批准在自然保护区内开展生产经营活动的", "超越权限批准进入自然保护区从事相关活动的", "其他滥用职权、玩忽职守、徇私舞弊的行为"]⟩
theorem rule_debea8418514_17 (e : Evidence) :
    review check_debea8418514_17 e = .matched ↔ supported check_debea8418514_17 e :=
  matched_iff check_debea8418514_17 e
example : tests check_debea8418514_17 =
    [.matched, .wrongForm, .outside, .noGround, .wrongOffice, .wrongPerson, .pending, .pending, .pending] := by rfl

/- 《拉萨市拉鲁湿地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813fede5498
原文节选
第二十条（节选）　管理机构和相关部门工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假，造成保护区自然环境、景观等被破坏的，由其所在单位或上级主管部门给予行政处分。
履职行为行政处分核对
-/
def check_49b6eea29375_20 : Rule := ⟨"", "由其所在单位或上级主管部门给予行政处分", some "其所在单位或上级主管部门", none, .administrative,
    "管理机构和相关部门工作人员滥用职权、玩忽职守、徇私舞弊、弄虚作假，造成保护区自然环境、景观等被破坏的", []⟩
theorem rule_49b6eea29375_20 (e : Evidence) :
    review check_49b6eea29375_20 e = .matched ↔ supported check_49b6eea29375_20 e :=
  matched_iff check_49b6eea29375_20 e
example : tests check_49b6eea29375_20 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第二十九条（节选）　国家机关工作人员在停车场管理工作中玩忽职守、滥用职权、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_a19eb95e29a2_29 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关工作人员在停车场管理工作中玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_a19eb95e29a2_29 (e : Evidence) :
    review check_a19eb95e29a2_29 e = .matched ↔ supported check_a19eb95e29a2_29 e :=
  matched_iff check_a19eb95e29a2_29 e
example : tests check_a19eb95e29a2_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第三十一条（节选）　水主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的，由所在单位或其上级主管部门给予行政处分；
履职行为行政处分核对
-/
def check_d3f1b09438f5_31 : Rule := ⟨"", "由所在单位或其上级主管部门给予行政处分", some "所在单位或其上级主管部门", none, .administrative,
    "水主管部门的工作人员玩忽职守、滥用职权、徇私舞弊的", []⟩
theorem rule_d3f1b09438f5_31 (e : Evidence) :
    review check_d3f1b09438f5_31 e = .matched ↔ supported check_d3f1b09438f5_31 e :=
  matched_iff check_d3f1b09438f5_31 e
example : tests check_d3f1b09438f5_31 =
    [.wrongForm, .matched, .outside, .noGround, .wrongOffice, .matched, .pending, .pending, .pending] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第三十二条（节选）　国家工作人员在海绵城市建设管理工作中有滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_f4b7430b8971_32 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在海绵城市建设管理工作中有滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_f4b7430b8971_32 (e : Evidence) :
    review check_f4b7430b8971_32 e = .matched ↔ supported check_f4b7430b8971_32 e :=
  matched_iff check_f4b7430b8971_32 e
example : tests check_f4b7430b8971_32 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第二十九条（节选）　国家工作人员在爱国卫生工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_89b5bd1e1f8d_29 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家工作人员在爱国卫生工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_89b5bd1e1f8d_29 (e : Evidence) :
    review check_89b5bd1e1f8d_29 e = .matched ↔ supported check_89b5bd1e1f8d_29 e :=
  matched_iff check_89b5bd1e1f8d_29 e
example : tests check_89b5bd1e1f8d_29 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第二十七条（节选）　国家机关及其工作人员在网格化服务管理工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处分。
履职行为处分核对
-/
def check_03d3aea62d63_27 : Rule := ⟨"", "依法给予处分", none, none, .discipline,
    "国家机关及其工作人员在网格化服务管理工作中滥用职权、玩忽职守、徇私舞弊的", []⟩
theorem rule_03d3aea62d63_27 (e : Evidence) :
    review check_03d3aea62d63_27 e = .matched ↔ supported check_03d3aea62d63_27 e :=
  matched_iff check_03d3aea62d63_27 e
example : tests check_03d3aea62d63_27 =
    [.matched, .wrongForm, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第四十条（节选）　老城区保护机构工作人员在工作中玩忽职守、徇私舞弊、滥用职权的，依法给予行政处分；
履职行为行政处分核对
-/
def check_f03be32c6508_40 : Rule := ⟨"", "依法给予行政处分", none, none, .administrative,
    "老城区保护机构工作人员在工作中玩忽职守、徇私舞弊、滥用职权的", []⟩
theorem rule_f03be32c6508_40 (e : Evidence) :
    review check_f03be32c6508_40 e = .matched ↔ supported check_f03be32c6508_40 e :=
  matched_iff check_f03be32c6508_40 e
example : tests check_f03be32c6508_40 =
    [.wrongForm, .matched, .outside, .noGround, .matched, .matched, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
