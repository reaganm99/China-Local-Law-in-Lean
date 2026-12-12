import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第十三条（节选）　供热企业不得延迟或者提前结束供热。
直接禁止行为
-/
def check_b895a1a5951d_13 : Rule := ⟨.direct, "供热企业", "", "延迟或者提前结束供热"⟩
theorem rule_b895a1a5951d_13 (e : Evidence) :
    review check_b895a1a5951d_13 e = .conflict ↔ conflictFacts check_b895a1a5951d_13 e :=
  conflict_iff check_b895a1a5951d_13 e
example : tests check_b895a1a5951d_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潍坊市出租汽车经营服务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c453e8dd14ff
原文节选
第九条（节选）　禁止在出租汽车上设置影响安全驾驶、破坏车容车貌、覆盖营运设备的广告牌以及其他设施。
直接禁止行为
-/
def check_c545c05869d9_9 : Rule := ⟨.direct, "", "", "在出租汽车上设置影响安全驾驶、破坏车容车貌、覆盖营运设备的广告牌以及其他设施"⟩
theorem rule_c545c05869d9_9 (e : Evidence) :
    review check_c545c05869d9_9 e = .conflict ↔ conflictFacts check_c545c05869d9_9 e :=
  conflict_iff check_c545c05869d9_9 e
example : tests check_c545c05869d9_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第二十九条（节选）　任何单位和个人不得冒用历史文化名城、历史文化名镇、历史文化名村和历史文化街区称号；
直接禁止行为
-/
def check_25ca18dd5896_29 : Rule := ⟨.direct, "任何单位和个人", "", "冒用历史文化名城、历史文化名镇、历史文化名村和历史文化街区称号"⟩
theorem rule_25ca18dd5896_29 (e : Evidence) :
    review check_25ca18dd5896_29 e = .conflict ↔ conflictFacts check_25ca18dd5896_29 e :=
  conflict_iff check_25ca18dd5896_29 e
example : tests check_25ca18dd5896_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第五条（节选）　禁止新建、改建、扩建严重污染大气环境的项目。
直接禁止行为
-/
def check_141d49870ee7_5 : Rule := ⟨.direct, "", "", "新建、改建、扩建严重污染大气环境的项目"⟩
theorem rule_141d49870ee7_5 (e : Evidence) :
    review check_141d49870ee7_5 e = .conflict ↔ conflictFacts check_141d49870ee7_5 e :=
  conflict_iff check_141d49870ee7_5 e
example : tests check_141d49870ee7_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第八条（节选）　禁止在本市行政区域内销售和燃用不符合散煤质量标准的煤炭。
直接禁止行为
-/
def check_141d49870ee7_8 : Rule := ⟨.direct, "", "", "在本市行政区域内销售和燃用不符合散煤质量标准的煤炭"⟩
theorem rule_141d49870ee7_8 (e : Evidence) :
    review check_141d49870ee7_8 e = .conflict ↔ conflictFacts check_141d49870ee7_8 e :=
  conflict_iff check_141d49870ee7_8 e
example : tests check_141d49870ee7_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第十一条（节选）　在本市行政区域内，禁止销售、使用挥发性有机物含量不符合国家标准、行业标准、地方标准的产品。
直接禁止行为
-/
def check_141d49870ee7_11 : Rule := ⟨.direct, "在本市行政区域内，", "", "销售、使用挥发性有机物含量不符合国家标准、行业标准、地方标准的产品"⟩
theorem rule_141d49870ee7_11 (e : Evidence) :
    review check_141d49870ee7_11 e = .conflict ↔ conflictFacts check_141d49870ee7_11 e :=
  conflict_iff check_141d49870ee7_11 e
example : tests check_141d49870ee7_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潍坊市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023ddc3c67ceb
原文节选
第十六条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_141d49870ee7_16 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_141d49870ee7_16 (e : Evidence) :
    review check_141d49870ee7_16 e = .conflict ↔ conflictFacts check_141d49870ee7_16 e :=
  conflict_iff check_141d49870ee7_16 e
example : tests check_141d49870ee7_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第三十三条（节选）　海岸带严格保护区域内，禁止设置排污口。
直接禁止行为
-/
def check_52b38420a9d9_33 : Rule := ⟨.direct, "海岸带严格保护区域内，", "", "设置排污口"⟩
theorem rule_52b38420a9d9_33 (e : Evidence) :
    review check_52b38420a9d9_33 e = .conflict ↔ conflictFacts check_52b38420a9d9_33 e :=
  conflict_iff check_52b38420a9d9_33 e
example : tests check_52b38420a9d9_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第四十四条（节选）　禁止组织未成年人参加火灾扑救。
直接禁止行为
-/
def check_7e65bc0b89c6_44 : Rule := ⟨.direct, "", "", "组织未成年人参加火灾扑救"⟩
theorem rule_7e65bc0b89c6_44 (e : Evidence) :
    review check_7e65bc0b89c6_44 e = .conflict ↔ conflictFacts check_7e65bc0b89c6_44 e :=
  conflict_iff check_7e65bc0b89c6_44 e
example : tests check_7e65bc0b89c6_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第二十九条（节选）　发生火灾、地震等影响电梯安全运行的突发性事件时，禁止乘用电梯逃生。
直接禁止行为
-/
def check_fc4a37c559f5_29 : Rule := ⟨.direct, "发生火灾、地震等影响电梯安全运行的突发性事件时，", "", "乘用电梯逃生"⟩
theorem rule_fc4a37c559f5_29 (e : Evidence) :
    review check_fc4a37c559f5_29 e = .conflict ↔ conflictFacts check_fc4a37c559f5_29 e :=
  conflict_iff check_fc4a37c559f5_29 e
example : tests check_fc4a37c559f5_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文节选
第五条（节选）　本市行政区域内禁止经营、使用国家禁用农药。
直接禁止行为
-/
def check_0f345feee653_5 : Rule := ⟨.direct, "本市行政区域内", "", "经营、使用国家禁用农药"⟩
theorem rule_0f345feee653_5 (e : Evidence) :
    review check_0f345feee653_5 e = .conflict ↔ conflictFacts check_0f345feee653_5 e :=
  conflict_iff check_0f345feee653_5 e
example : tests check_0f345feee653_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第二十六条（节选）　禁止歪曲、丑化、亵渎、否定红色文化资源。
直接禁止行为
-/
def check_0aed0c475d80_26 : Rule := ⟨.direct, "", "", "歪曲、丑化、亵渎、否定红色文化资源"⟩
theorem rule_0aed0c475d80_26 (e : Evidence) :
    review check_0aed0c475d80_26 e = .conflict ↔ conflictFacts check_0aed0c475d80_26 e :=
  conflict_iff check_0aed0c475d80_26 e
example : tests check_0aed0c475d80_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
