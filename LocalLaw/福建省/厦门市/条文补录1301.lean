import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第六条（节选）　设区的市的地方性法规不得同宪法、法律、行政法规和本省法规相抵触。
直接禁止行为
-/
def check_1da5582e4105_6 : Rule := ⟨.direct, "设区的市的地方性法规", "", "同宪法、法律、行政法规和本省法规相抵触"⟩
theorem rule_1da5582e4105_6 (e : Evidence) :
    review check_1da5582e4105_6 e = .conflict ↔ conflictFacts check_1da5582e4105_6 e :=
  conflict_iff check_1da5582e4105_6 e
example : tests check_1da5582e4105_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第五十八条（节选）　法规解释、具体应用问题的解释不得与法规的原意相违背。
直接禁止行为
-/
def check_1da5582e4105_58 : Rule := ⟨.direct, "法规解释、具体应用问题的解释", "", "与法规的原意相违背"⟩
theorem rule_1da5582e4105_58 (e : Evidence) :
    review check_1da5582e4105_58 e = .conflict ↔ conflictFacts check_1da5582e4105_58 e :=
  conflict_iff check_1da5582e4105_58 e
example : tests check_1da5582e4105_58 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第二十五条（节选）　对直接负责的主管人员或者其他责任人员所处的罚款，不得在农村集体财务中列支或者变相列支。
直接禁止行为
-/
def check_3e68379f5f17_25 : Rule := ⟨.direct, "对直接负责的主管人员或者其他责任人员所处的罚款，", "", "在农村集体财务中列支或者变相列支"⟩
theorem rule_3e68379f5f17_25 (e : Evidence) :
    review check_3e68379f5f17_25 e = .conflict ↔ conflictFacts check_3e68379f5f17_25 e :=
  conflict_iff check_3e68379f5f17_25 e
example : tests check_3e68379f5f17_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802eeba4490
原文节选
第十一条（节选）　受赠单位不得要求捐赠人在捐赠款物之外再承担资金使用项目的相关税费。
直接禁止行为
-/
def check_0d49b7259674_11 : Rule := ⟨.direct, "受赠单位", "", "要求捐赠人在捐赠款物之外再承担资金使用项目的相关税费"⟩
theorem rule_0d49b7259674_11 (e : Evidence) :
    review check_0d49b7259674_11 e = .conflict ↔ conflictFacts check_0d49b7259674_11 e :=
  conflict_iff check_0d49b7259674_11 e
example : tests check_0d49b7259674_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第二十条（节选）　禁止在城镇地区建筑物、构筑物、公共设施和树木上涂写、刻画。
直接禁止行为
-/
def check_d60bbb56fa37_20 : Rule := ⟨.direct, "", "", "在城镇地区建筑物、构筑物、公共设施和树木上涂写、刻画"⟩
theorem rule_d60bbb56fa37_20 (e : Evidence) :
    review check_d60bbb56fa37_20 e = .conflict ↔ conflictFacts check_d60bbb56fa37_20 e :=
  conflict_iff check_d60bbb56fa37_20 e
example : tests check_d60bbb56fa37_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第二十四条（节选）　禁止在城镇地区道路上冲洗各种机动车辆。
直接禁止行为
-/
def check_d60bbb56fa37_24 : Rule := ⟨.direct, "", "", "在城镇地区道路上冲洗各种机动车辆"⟩
theorem rule_d60bbb56fa37_24 (e : Evidence) :
    review check_d60bbb56fa37_24 e = .conflict ↔ conflictFacts check_d60bbb56fa37_24 e :=
  conflict_iff check_d60bbb56fa37_24 e
example : tests check_d60bbb56fa37_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第二十条（节选）　禁止偷取和破坏设置在城市道路范围内的各类管线的井盖。
直接禁止行为
-/
def check_18b1a9e58074_20 : Rule := ⟨.direct, "", "", "偷取和破坏设置在城市道路范围内的各类管线的井盖"⟩
theorem rule_18b1a9e58074_20 (e : Evidence) :
    review check_18b1a9e58074_20 e = .conflict ↔ conflictFacts check_18b1a9e58074_20 e :=
  conflict_iff check_18b1a9e58074_20 e
example : tests check_18b1a9e58074_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第二十四条（节选）　禁止在航道、锚地、掉头区等通航水域和交通管制区、禁锚区、施工作业区内进行捕捞和养殖。
直接禁止行为
-/
def check_476dde04e2fc_24 : Rule := ⟨.direct, "", "", "在航道、锚地、掉头区等通航水域和交通管制区、禁锚区、施工作业区内进行捕捞和养殖"⟩
theorem rule_476dde04e2fc_24 (e : Evidence) :
    review check_476dde04e2fc_24 e = .conflict ↔ conflictFacts check_476dde04e2fc_24 e :=
  conflict_iff check_476dde04e2fc_24 e
example : tests check_476dde04e2fc_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第二十八条（节选）　海上构筑物、船舶、设施以及岸上照射的灯光，不得影响助航标志的效能和船舶的安全航行。
直接禁止行为
-/
def check_476dde04e2fc_28 : Rule := ⟨.direct, "海上构筑物、船舶、设施以及岸上照射的灯光，", "", "影响助航标志的效能和船舶的安全航行"⟩
theorem rule_476dde04e2fc_28 (e : Evidence) :
    review check_476dde04e2fc_28 e = .conflict ↔ conflictFacts check_476dde04e2fc_28 e :=
  conflict_iff check_476dde04e2fc_28 e
example : tests check_476dde04e2fc_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d9e4b70e6
原文节选
第三十八条（节选）　从事客运的船舶（含滚装客船）、木质船不得装运危险货物。
直接禁止行为
-/
def check_476dde04e2fc_38 : Rule := ⟨.direct, "从事客运的船舶（含滚装客船）、木质船", "", "装运危险货物"⟩
theorem rule_476dde04e2fc_38 (e : Evidence) :
    review check_476dde04e2fc_38 e = .conflict ↔ conflictFacts check_476dde04e2fc_38 e :=
  conflict_iff check_476dde04e2fc_38 e
example : tests check_476dde04e2fc_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第二十一条（节选）　在海域使用权争议解决前，任何一方不得改变海域使用现状。
直接禁止行为
-/
def check_f2cb1e6fbf80_21 : Rule := ⟨.direct, "在海域使用权争议解决前，任何一方", "", "改变海域使用现状"⟩
theorem rule_f2cb1e6fbf80_21 (e : Evidence) :
    review check_f2cb1e6fbf80_21 e = .conflict ↔ conflictFacts check_f2cb1e6fbf80_21 e :=
  conflict_iff check_f2cb1e6fbf80_21 e
example : tests check_f2cb1e6fbf80_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第十二条（节选）　禁止在厦门海域开采海砂和采挖、破坏珊瑚。
直接禁止行为
-/
def check_e3ad5a99602b_12 : Rule := ⟨.direct, "", "", "在厦门海域开采海砂和采挖、破坏珊瑚"⟩
theorem rule_e3ad5a99602b_12 (e : Evidence) :
    review check_e3ad5a99602b_12 e = .conflict ↔ conflictFacts check_e3ad5a99602b_12 e :=
  conflict_iff check_e3ad5a99602b_12 e
example : tests check_e3ad5a99602b_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市海洋生态环境保护规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
原文节选
第十五条（节选）　禁止向开放水域投放水生外来种、杂交种等不符合生态要求的水生生物。
直接禁止行为
-/
def check_e3ad5a99602b_15 : Rule := ⟨.direct, "", "", "向开放水域投放水生外来种、杂交种等不符合生态要求的水生生物"⟩
theorem rule_e3ad5a99602b_15 (e : Evidence) :
    review check_e3ad5a99602b_15 e = .conflict ↔ conflictFacts check_e3ad5a99602b_15 e :=
  conflict_iff check_e3ad5a99602b_15 e
example : tests check_e3ad5a99602b_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第十九条（节选）　禁止使用有毒有害的固体废物围海、填海。
直接禁止行为
-/
def check_993539fdd7ec_19 : Rule := ⟨.direct, "", "", "使用有毒有害的固体废物围海、填海"⟩
theorem rule_993539fdd7ec_19 (e : Evidence) :
    review check_993539fdd7ec_19 e = .conflict ↔ conflictFacts check_993539fdd7ec_19 e :=
  conflict_iff check_993539fdd7ec_19 e
example : tests check_993539fdd7ec_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第三十九条（节选）　禁止露天烧烤食品的时段和区域由各区人民政府划定并向社会公布。
直接禁止行为
-/
def check_993539fdd7ec_39 : Rule := ⟨.direct, "", "", "露天烧烤食品的时段和区域由各区人民政府划定并向社会公布"⟩
theorem rule_993539fdd7ec_39 (e : Evidence) :
    review check_993539fdd7ec_39 e = .conflict ↔ conflictFacts check_993539fdd7ec_39 e :=
  conflict_iff check_993539fdd7ec_39 e
example : tests check_993539fdd7ec_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第四十条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_993539fdd7ec_40 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_993539fdd7ec_40 (e : Evidence) :
    review check_993539fdd7ec_40 e = .conflict ↔ conflictFacts check_993539fdd7ec_40 e :=
  conflict_iff check_993539fdd7ec_40 e
example : tests check_993539fdd7ec_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第四十五条（节选）　禁止在城市建成区的居民住宅楼（包括商住综合楼的住宅部分）从事产生噪声、振动的生产经营活动。
直接禁止行为
-/
def check_993539fdd7ec_45 : Rule := ⟨.direct, "", "", "在城市建成区的居民住宅楼（包括商住综合楼的住宅部分）从事产生噪声、振动的生产经营活动"⟩
theorem rule_993539fdd7ec_45 (e : Evidence) :
    review check_993539fdd7ec_45 e = .conflict ↔ conflictFacts check_993539fdd7ec_45 e :=
  conflict_iff check_993539fdd7ec_45 e
example : tests check_993539fdd7ec_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第四十六条（节选）　禁止在噪声敏感建筑物集中区域使用高音广播喇叭。
直接禁止行为
-/
def check_993539fdd7ec_46 : Rule := ⟨.direct, "", "", "在噪声敏感建筑物集中区域使用高音广播喇叭"⟩
theorem rule_993539fdd7ec_46 (e : Evidence) :
    review check_993539fdd7ec_46 e = .conflict ↔ conflictFacts check_993539fdd7ec_46 e :=
  conflict_iff check_993539fdd7ec_46 e
example : tests check_993539fdd7ec_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfcc73d45afc
原文节选
第二十条（节选）　在已建成和规划建设的热电联产集中供热项目的供热范围内，不得单独新建锅炉。
直接禁止行为
-/
def check_ea9fad361c4a_20 : Rule := ⟨.direct, "在已建成和规划建设的热电联产集中供热项目的供热范围内，", "", "单独新建锅炉"⟩
theorem rule_ea9fad361c4a_20 (e : Evidence) :
    review check_ea9fad361c4a_20 e = .conflict ↔ conflictFacts check_ea9fad361c4a_20 e :=
  conflict_iff check_ea9fad361c4a_20 e
example : tests check_ea9fad361c4a_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第六条（节选）　风景名胜资源受国家保护，任何单位和个人不得破坏风景名胜资源。
直接禁止行为
-/
def check_7f80dd1bf002_6 : Rule := ⟨.direct, "风景名胜资源受国家保护，任何单位和个人", "", "破坏风景名胜资源"⟩
theorem rule_7f80dd1bf002_6 (e : Evidence) :
    review check_7f80dd1bf002_6 e = .conflict ↔ conflictFacts check_7f80dd1bf002_6 e :=
  conflict_iff check_7f80dd1bf002_6 e
example : tests check_7f80dd1bf002_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第十六条（节选）　禁止以任何名义或者方式出让或者变相出让国家所有的风景名胜资源。
直接禁止行为
-/
def check_7f80dd1bf002_16 : Rule := ⟨.direct, "", "", "以任何名义或者方式出让或者变相出让国家所有的风景名胜资源"⟩
theorem rule_7f80dd1bf002_16 (e : Evidence) :
    review check_7f80dd1bf002_16 e = .conflict ↔ conflictFacts check_7f80dd1bf002_16 e :=
  conflict_iff check_7f80dd1bf002_16 e
example : tests check_7f80dd1bf002_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第十七条（节选）　禁止在鼓浪屿———万石山风景名胜区的重要景点新建、扩建各类招待所、培训中心、歌舞厅以及度假、休养、疗养、住宅等设施。
直接禁止行为
-/
def check_7f80dd1bf002_17 : Rule := ⟨.direct, "", "", "在鼓浪屿———万石山风景名胜区的重要景点新建、扩建各类招待所、培训中心、歌舞厅以及度假、休养、疗养、住宅等设施"⟩
theorem rule_7f80dd1bf002_17 (e : Evidence) :
    review check_7f80dd1bf002_17 e = .conflict ↔ conflictFacts check_7f80dd1bf002_17 e :=
  conflict_iff check_7f80dd1bf002_17 e
example : tests check_7f80dd1bf002_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《厦门市风景名胜资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff5234a64e8
原文节选
第十九条（节选）　在风景名胜资源保护范围内，不得新建与风景、游览无关或者破坏景观、污染环境、危害安全、妨碍游览的项目、设施和商业广告。
直接禁止行为
-/
def check_7f80dd1bf002_19 : Rule := ⟨.direct, "在风景名胜资源保护范围内，", "", "新建与风景、游览无关或者破坏景观、污染环境、危害安全、妨碍游览的项目、设施和商业广告"⟩
theorem rule_7f80dd1bf002_19 (e : Evidence) :
    review check_7f80dd1bf002_19 e = .conflict ↔ conflictFacts check_7f80dd1bf002_19 e :=
  conflict_iff check_7f80dd1bf002_19 e
example : tests check_7f80dd1bf002_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
