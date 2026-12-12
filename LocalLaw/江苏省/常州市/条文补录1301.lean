import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《常州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a5351871e2a01
原文节选
第五十五条（节选）　禁止超权限、超范围、超数额、超时限对经营主体财产和经营者个人财产实施查封、扣押、冻结等强制措施。
直接禁止行为
-/
def check_1b1079f1390b_55 : Rule := ⟨.direct, "", "", "超权限、超范围、超数额、超时限对经营主体财产和经营者个人财产实施查封、扣押、冻结等强制措施"⟩
theorem rule_1b1079f1390b_55 (e : Evidence) :
    review check_1b1079f1390b_55 e = .conflict ↔ conflictFacts check_1b1079f1390b_55 e :=
  conflict_iff check_1b1079f1390b_55 e
example : tests check_1b1079f1390b_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第十八条（节选）　监事由业主和居（村）民委员会成员担任，业主委员会成员不得兼任监事。
直接禁止行为
-/
def check_b8e68550ffb2_18 : Rule := ⟨.direct, "监事由业主和居（村）民委员会成员担任，业主委员会成员", "", "兼任监事"⟩
theorem rule_b8e68550ffb2_18 (e : Evidence) :
    review check_b8e68550ffb2_18 e = .conflict ↔ conflictFacts check_b8e68550ffb2_18 e :=
  conflict_iff check_b8e68550ffb2_18 e
example : tests check_b8e68550ffb2_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《常州市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d6fad076fad
原文节选
第十九条（节选）　线路运营权不得转让、变相转让或者出租、变相出租。
直接禁止行为
-/
def check_f610e5a9c0ba_19 : Rule := ⟨.direct, "线路运营权", "", "转让、变相转让或者出租、变相出租"⟩
theorem rule_f610e5a9c0ba_19 (e : Evidence) :
    review check_f610e5a9c0ba_19 e = .conflict ↔ conflictFacts check_f610e5a9c0ba_19 e :=
  conflict_iff check_f610e5a9c0ba_19 e
example : tests check_f610e5a9c0ba_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《常州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d709a096fb8
原文节选
第二十三条（节选）　领养人不得销售领养的犬只。
直接禁止行为
-/
def check_c36c09a03563_23 : Rule := ⟨.direct, "领养人", "", "销售领养的犬只"⟩
theorem rule_c36c09a03563_23 (e : Evidence) :
    review check_c36c09a03563_23 e = .conflict ↔ conflictFacts check_c36c09a03563_23 e :=
  conflict_iff check_c36c09a03563_23 e
example : tests check_c36c09a03563_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第三十五条（节选）　禁止以恶意低价、商业贿赂等不正当竞争手段获取消防技术服务业务。
直接禁止行为
-/
def check_245a87d91a38_35 : Rule := ⟨.direct, "", "", "以恶意低价、商业贿赂等不正当竞争手段获取消防技术服务业务"⟩
theorem rule_245a87d91a38_35 (e : Evidence) :
    review check_245a87d91a38_35 e = .conflict ↔ conflictFacts check_245a87d91a38_35 e :=
  conflict_iff check_245a87d91a38_35 e
example : tests check_245a87d91a38_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《常州市焦溪古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c9401777f9062b80374
原文节选
第十七条（节选）　在焦溪古镇保护范围内不得新设架空线路。
直接禁止行为
-/
def check_26eddc1a7457_17 : Rule := ⟨.direct, "在焦溪古镇保护范围内", "", "新设架空线路"⟩
theorem rule_26eddc1a7457_17 (e : Evidence) :
    review check_26eddc1a7457_17 e = .conflict ↔ conflictFacts check_26eddc1a7457_17 e :=
  conflict_iff check_26eddc1a7457_17 e
example : tests check_26eddc1a7457_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第十七条（节选）　禁止随意倾倒、丢弃、抛撒、遗撒、堆放或者焚烧生活垃圾。
直接禁止行为
-/
def check_677d81819e91_17 : Rule := ⟨.direct, "", "", "随意倾倒、丢弃、抛撒、遗撒、堆放或者焚烧生活垃圾"⟩
theorem rule_677d81819e91_17 (e : Evidence) :
    review check_677d81819e91_17 e = .conflict ↔ conflictFacts check_677d81819e91_17 e :=
  conflict_iff check_677d81819e91_17 e
example : tests check_677d81819e91_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第三十五条（节选）　内部办公场所不得使用一次性杯具。
直接禁止行为
-/
def check_677d81819e91_35 : Rule := ⟨.direct, "内部办公场所", "", "使用一次性杯具"⟩
theorem rule_677d81819e91_35 (e : Evidence) :
    review check_677d81819e91_35 e = .conflict ↔ conflictFacts check_677d81819e91_35 e :=
  conflict_iff check_677d81819e91_35 e
example : tests check_677d81819e91_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《常州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6a7f72f0f08
原文节选
第九条（节选）　禁止将报废的零部件用于电梯生产。
直接禁止行为
-/
def check_31a59af7b458_9 : Rule := ⟨.direct, "", "", "将报废的零部件用于电梯生产"⟩
theorem rule_31a59af7b458_9 (e : Evidence) :
    review check_31a59af7b458_9 e = .conflict ↔ conflictFacts check_31a59af7b458_9 e :=
  conflict_iff check_31a59af7b458_9 e
example : tests check_31a59af7b458_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《常州市网络餐饮服务食品安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca41b98003b7a
原文节选
第六条（节选）　入网餐饮服务提供者不得采购或者使用不符合食品安全标准的食品、食品添加剂以及食品相关产品。
直接禁止行为
-/
def check_83b57a8ffa29_6 : Rule := ⟨.direct, "入网餐饮服务提供者", "", "采购或者使用不符合食品安全标准的食品、食品添加剂以及食品相关产品"⟩
theorem rule_83b57a8ffa29_6 (e : Evidence) :
    review check_83b57a8ffa29_6 e = .conflict ↔ conflictFacts check_83b57a8ffa29_6 e :=
  conflict_iff check_83b57a8ffa29_6 e
example : tests check_83b57a8ffa29_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第二十三条（节选）　禁止在非机动车上加装或者使用动力装置、遮雨（阳）篷等影响交通安全的装置。
直接禁止行为
-/
def check_924585373bff_23 : Rule := ⟨.direct, "", "", "在非机动车上加装或者使用动力装置、遮雨（阳）篷等影响交通安全的装置"⟩
theorem rule_924585373bff_23 (e : Evidence) :
    review check_924585373bff_23 e = .conflict ↔ conflictFacts check_924585373bff_23 e :=
  conflict_iff check_924585373bff_23 e
example : tests check_924585373bff_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
