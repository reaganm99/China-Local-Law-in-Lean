import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第二十四条（节选）　地下水超采区内严禁审批新建、扩建、改建高耗水项目。
直接禁止行为
-/
def check_1df3539796b1_24 : Rule := ⟨.direct, "地下水超采区内", "", "审批新建、扩建、改建高耗水项目"⟩
theorem rule_1df3539796b1_24 (e : Evidence) :
    review check_1df3539796b1_24 e = .conflict ↔ conflictFacts check_1df3539796b1_24 e :=
  conflict_iff check_1df3539796b1_24 e
example : tests check_1df3539796b1_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《张掖市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a9b0168556c0
原文节选
第十一条（节选）　禁止擅自占用城市道路及其两侧、公共空地、城市公园绿地摆摊设点、堆放物料或者设置障碍物。
擅自行为限制
-/
def check_bdbdb847ecdf_11 : Rule := ⟨.unilateral, "", "擅自", "占用城市道路及其两侧、公共空地、城市公园绿地摆摊设点、堆放物料或者设置障碍物"⟩
theorem rule_bdbdb847ecdf_11 (e : Evidence) :
    review check_bdbdb847ecdf_11 e = .conflict ↔ conflictFacts check_bdbdb847ecdf_11 e :=
  conflict_iff check_bdbdb847ecdf_11 e
example : tests check_bdbdb847ecdf_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《张掖市城市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f9456e5691
原文节选
第四十五条（节选）　本市城市机动车道、非机动车道、人行道内禁止带有动力装置直立驾驶的独轮车和两轮平衡车行驶。
直接禁止行为
-/
def check_36941edfa4e5_45 : Rule := ⟨.direct, "本市城市机动车道、非机动车道、人行道内", "", "带有动力装置直立驾驶的独轮车和两轮平衡车行驶"⟩
theorem rule_36941edfa4e5_45 (e : Evidence) :
    review check_36941edfa4e5_45 e = .conflict ↔ conflictFacts check_36941edfa4e5_45 e :=
  conflict_iff check_36941edfa4e5_45 e
example : tests check_36941edfa4e5_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第十九条（节选）　禁止销售不符合民用散煤质量标准的煤炭。
直接禁止行为
-/
def check_6f8457095d3f_19 : Rule := ⟨.direct, "", "", "销售不符合民用散煤质量标准的煤炭"⟩
theorem rule_6f8457095d3f_19 (e : Evidence) :
    review check_6f8457095d3f_19 e = .conflict ↔ conflictFacts check_6f8457095d3f_19 e :=
  conflict_iff check_6f8457095d3f_19 e
example : tests check_6f8457095d3f_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第二十九条（节选）　禁止生产、进口、销售不符合标准的机动车（船）、非道路移动机械用燃料和氮氧化物还原剂；
直接禁止行为
-/
def check_6f8457095d3f_29 : Rule := ⟨.direct, "", "", "生产、进口、销售不符合标准的机动车（船）、非道路移动机械用燃料和氮氧化物还原剂"⟩
theorem rule_6f8457095d3f_29 (e : Evidence) :
    review check_6f8457095d3f_29 e = .conflict ↔ conflictFacts check_6f8457095d3f_29 e :=
  conflict_iff check_6f8457095d3f_29 e
example : tests check_6f8457095d3f_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第三十条（节选）　禁止生产、进口、销售大气污染物排放超过标准的机动车（船）、非道路移动机械及其发动机。
直接禁止行为
-/
def check_6f8457095d3f_30 : Rule := ⟨.direct, "", "", "生产、进口、销售大气污染物排放超过标准的机动车（船）、非道路移动机械及其发动机"⟩
theorem rule_6f8457095d3f_30 (e : Evidence) :
    review check_6f8457095d3f_30 e = .conflict ↔ conflictFacts check_6f8457095d3f_30 e :=
  conflict_iff check_6f8457095d3f_30 e
example : tests check_6f8457095d3f_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第三十五条（节选）　禁止在人口集中地区对树木、花草喷洒剧毒、高毒农药。
直接禁止行为
-/
def check_6f8457095d3f_35 : Rule := ⟨.direct, "", "", "在人口集中地区对树木、花草喷洒剧毒、高毒农药"⟩
theorem rule_6f8457095d3f_35 (e : Evidence) :
    review check_6f8457095d3f_35 e = .conflict ↔ conflictFacts check_6f8457095d3f_35 e :=
  conflict_iff check_6f8457095d3f_35 e
example : tests check_6f8457095d3f_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《张掖市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fe9f2d0362
原文节选
第四十条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_6f8457095d3f_40 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_6f8457095d3f_40 (e : Evidence) :
    review check_6f8457095d3f_40 e = .conflict ↔ conflictFacts check_6f8457095d3f_40 e :=
  conflict_iff check_6f8457095d3f_40 e
example : tests check_6f8457095d3f_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《张掖市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106003b03ca
原文节选
第四十三条（节选）　禁止在法律、法规和国家有关规定以外增设惩戒措施、扩大惩戒对象范围或者在法定惩戒标准上加重惩戒。
直接禁止行为
-/
def check_409d5a319aa2_43 : Rule := ⟨.direct, "", "", "在法律、法规和国家有关规定以外增设惩戒措施、扩大惩戒对象范围或者在法定惩戒标准上加重惩戒"⟩
theorem rule_409d5a319aa2_43 (e : Evidence) :
    review check_409d5a319aa2_43 e = .conflict ↔ conflictFacts check_409d5a319aa2_43 e :=
  conflict_iff check_409d5a319aa2_43 e
example : tests check_409d5a319aa2_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
