import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第十四条（节选）　全面落实全国统一的市场准入负面清单制度，不得另行制定市场准入性质的负面清单。
直接禁止行为
-/
def check_5ba6611f49a4_14 : Rule := ⟨.direct, "全面落实全国统一的市场准入负面清单制度，", "", "另行制定市场准入性质的负面清单"⟩
theorem rule_5ba6611f49a4_14 (e : Evidence) :
    review check_5ba6611f49a4_14 e = .conflict ↔ conflictFacts check_5ba6611f49a4_14 e :=
  conflict_iff check_5ba6611f49a4_14 e
example : tests check_5ba6611f49a4_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e91b76e1527f
原文节选
第二十二条（节选）　完善政府诚信履约机制，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人变更等为由不履行、不完全履行或者迟延履行约定义务。
直接禁止行为
-/
def check_5ba6611f49a4_22 : Rule := ⟨.direct, "完善政府诚信履约机制，", "", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人变更等为由不履行、不完全履行或者迟延履行约定义务"⟩
theorem rule_5ba6611f49a4_22 (e : Evidence) :
    review check_5ba6611f49a4_22 e = .conflict ↔ conflictFacts check_5ba6611f49a4_22 e :=
  conflict_iff check_5ba6611f49a4_22 e
example : tests check_5ba6611f49a4_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919721b10324f0
原文节选
第六十九条（节选）　市人民政府规章不得设定行政许可和行政强制措施。
直接禁止行为
-/
def check_6cb0dcf265d9_69 : Rule := ⟨.direct, "市人民政府规章", "", "设定行政许可和行政强制措施"⟩
theorem rule_6cb0dcf265d9_69 (e : Evidence) :
    review check_6cb0dcf265d9_69 e = .conflict ↔ conflictFacts check_6cb0dcf265d9_69 e :=
  conflict_iff check_6cb0dcf265d9_69 e
example : tests check_6cb0dcf265d9_69 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第二十四条（节选）　在集中供热管网覆盖地区，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_56768805f4ca_24 : Rule := ⟨.direct, "在集中供热管网覆盖地区，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_56768805f4ca_24 (e : Evidence) :
    review check_56768805f4ca_24 e = .conflict ↔ conflictFacts check_56768805f4ca_24 e :=
  conflict_iff check_56768805f4ca_24 e
example : tests check_56768805f4ca_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f55477f2848da
原文节选
第二十六条（节选）　禁止新增钢铁、焦化、电解铝、水泥、平板玻璃、铸造等产能；
直接禁止行为
-/
def check_56768805f4ca_26 : Rule := ⟨.direct, "", "", "新增钢铁、焦化、电解铝、水泥、平板玻璃、铸造等产能"⟩
theorem rule_56768805f4ca_26 (e : Evidence) :
    review check_56768805f4ca_26 e = .conflict ↔ conflictFacts check_56768805f4ca_26 e :=
  conflict_iff check_56768805f4ca_26 e
example : tests check_56768805f4ca_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《咸阳市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b4494db0ff9
原文节选
第十七条（节选）　禁止以歪曲、贬损等方式对非物质文化遗产项目进行创作、改编、出版、表演、展示、产品开发等活动。
直接禁止行为
-/
def check_f014826b5d4c_17 : Rule := ⟨.direct, "", "", "以歪曲、贬损等方式对非物质文化遗产项目进行创作、改编、出版、表演、展示、产品开发等活动"⟩
theorem rule_f014826b5d4c_17 (e : Evidence) :
    review check_f014826b5d4c_17 e = .conflict ↔ conflictFacts check_f014826b5d4c_17 e :=
  conflict_iff check_f014826b5d4c_17 e
example : tests check_f014826b5d4c_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
