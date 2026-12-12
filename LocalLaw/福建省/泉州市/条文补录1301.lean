import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《泉州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1855571662fc0
原文节选
第三十条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、扩建、改建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_b6387b71898a_30 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、扩建、改建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_b6387b71898a_30 (e : Evidence) :
    review check_b6387b71898a_30 e = .conflict ↔ conflictFacts check_b6387b71898a_30 e :=
  conflict_iff check_b6387b71898a_30 e
example : tests check_b6387b71898a_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《泉州市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05f397317441
原文节选
第二十四条（节选）　禁止在法律、法规和党中央、国务院政策文件规定以外增设惩戒措施、扩大惩戒对象范围或者在法定惩戒标准上加重惩戒。
直接禁止行为
-/
def check_c3f7e276aea0_24 : Rule := ⟨.direct, "", "", "在法律、法规和党中央、国务院政策文件规定以外增设惩戒措施、扩大惩戒对象范围或者在法定惩戒标准上加重惩戒"⟩
theorem rule_c3f7e276aea0_24 (e : Evidence) :
    review check_c3f7e276aea0_24 e = .conflict ↔ conflictFacts check_c3f7e276aea0_24 e :=
  conflict_iff check_c3f7e276aea0_24 e
example : tests check_c3f7e276aea0_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
