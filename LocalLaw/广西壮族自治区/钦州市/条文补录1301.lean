import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文节选
第九条（节选）　临时建筑不得用作农贸市场经营。
直接禁止行为
-/
def check_9e8259f8f749_9 : Rule := ⟨.direct, "临时建筑", "", "用作农贸市场经营"⟩
theorem rule_9e8259f8f749_9 (e : Evidence) :
    review check_9e8259f8f749_9 e = .conflict ↔ conflictFacts check_9e8259f8f749_9 e :=
  conflict_iff check_9e8259f8f749_9 e
example : tests check_9e8259f8f749_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第十九条（节选）　开采的坭兴陶土一般用于制作日用陶产品和工艺美术陶产品，不得用于制作低附加值的砖、瓦等普通建筑材料或者用于填土等。
直接禁止行为
-/
def check_5dae1cc927b7_19 : Rule := ⟨.direct, "开采的坭兴陶土一般用于制作日用陶产品和工艺美术陶产品，", "", "用于制作低附加值的砖、瓦等普通建筑材料或者用于填土等"⟩
theorem rule_5dae1cc927b7_19 (e : Evidence) :
    review check_5dae1cc927b7_19 e = .conflict ↔ conflictFacts check_5dae1cc927b7_19 e :=
  conflict_iff check_5dae1cc927b7_19 e
example : tests check_5dae1cc927b7_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《钦州市坭兴陶土资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824dc52672c
原文节选
第二十一条（节选）　禁止无证开采的坭兴陶土进入流通领域。
直接禁止行为
-/
def check_5dae1cc927b7_21 : Rule := ⟨.direct, "", "", "无证开采的坭兴陶土进入流通领域"⟩
theorem rule_5dae1cc927b7_21 (e : Evidence) :
    review check_5dae1cc927b7_21 e = .conflict ↔ conflictFacts check_5dae1cc927b7_21 e :=
  conflict_iff check_5dae1cc927b7_21 e
example : tests check_5dae1cc927b7_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第三十三条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_b837ab368e97_33 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_b837ab368e97_33 (e : Evidence) :
    review check_b837ab368e97_33 e = .conflict ↔ conflictFacts check_b837ab368e97_33 e :=
  conflict_iff check_b837ab368e97_33 e
example : tests check_b837ab368e97_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
