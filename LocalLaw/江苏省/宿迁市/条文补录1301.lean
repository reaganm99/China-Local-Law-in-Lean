import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第三十条（节选）　签署后的劳动合同由企业和产业工人各执一份，企业不得以任何理由扣押由产业工人持有的劳动合同。
直接禁止行为
-/
def check_9dd47e6b6c41_30 : Rule := ⟨.direct, "签署后的劳动合同由企业和产业工人各执一份，企业", "", "以任何理由扣押由产业工人持有的劳动合同"⟩
theorem rule_9dd47e6b6c41_30 (e : Evidence) :
    review check_9dd47e6b6c41_30 e = .conflict ↔ conflictFacts check_9dd47e6b6c41_30 e :=
  conflict_iff check_9dd47e6b6c41_30 e
example : tests check_9dd47e6b6c41_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿迁市优化涉企行政检查条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
原文节选
第六条（节选）　未列入涉企行政检查事项清单的事项不得实施检查。
直接禁止行为
-/
def check_a7fbb1ecba24_6 : Rule := ⟨.direct, "未列入涉企行政检查事项清单的事项", "", "实施检查"⟩
theorem rule_a7fbb1ecba24_6 (e : Evidence) :
    review check_a7fbb1ecba24_6 e = .conflict ↔ conflictFacts check_a7fbb1ecba24_6 e :=
  conflict_iff check_a7fbb1ecba24_6 e
example : tests check_a7fbb1ecba24_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第五十九条（节选）　专业经营单位不得因部分最终用户未履行交费义务停止已交费用户和共用部位的服务。
直接禁止行为
-/
def check_9df7081475d8_59 : Rule := ⟨.direct, "专业经营单位", "", "因部分最终用户未履行交费义务停止已交费用户和共用部位的服务"⟩
theorem rule_9df7081475d8_59 (e : Evidence) :
    review check_9df7081475d8_59 e = .conflict ↔ conflictFacts check_9df7081475d8_59 e :=
  conflict_iff check_9df7081475d8_59 e
example : tests check_9df7081475d8_59 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第六十三条（节选）　物业管理区域内按照规划建设的公共建筑和共用设施设备，不得擅自改变用途。
擅自行为限制
-/
def check_9df7081475d8_63 : Rule := ⟨.unilateral, "物业管理区域内按照规划建设的公共建筑和共用设施设备，", "擅自", "改变用途"⟩
theorem rule_9df7081475d8_63 (e : Evidence) :
    review check_9df7081475d8_63 e = .conflict ↔ conflictFacts check_9df7081475d8_63 e :=
  conflict_iff check_9df7081475d8_63 e
example : tests check_9df7081475d8_63 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿迁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954150da2226ea
原文节选
第八条（节选）　禁止在重点管理区内饲养大型犬、烈性犬。
直接禁止行为
-/
def check_c80d78761488_8 : Rule := ⟨.direct, "", "", "在重点管理区内饲养大型犬、烈性犬"⟩
theorem rule_c80d78761488_8 (e : Evidence) :
    review check_c80d78761488_8 e = .conflict ↔ conflictFacts check_c80d78761488_8 e :=
  conflict_iff check_c80d78761488_8 e
example : tests check_c80d78761488_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第八条（节选）　禁止向马陵河排放水污染物。
直接禁止行为
-/
def check_5dc8c9ed18b2_8 : Rule := ⟨.direct, "", "", "向马陵河排放水污染物"⟩
theorem rule_5dc8c9ed18b2_8 (e : Evidence) :
    review check_5dc8c9ed18b2_8 e = .conflict ↔ conflictFacts check_5dc8c9ed18b2_8 e :=
  conflict_iff check_5dc8c9ed18b2_8 e
example : tests check_5dc8c9ed18b2_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第十条（节选）　古黄河从皂河闸至果园古黄河调度闸之间的河道不得新设置入河排污口。
直接禁止行为
-/
def check_5dc8c9ed18b2_10 : Rule := ⟨.direct, "古黄河从皂河闸至果园古黄河调度闸之间的河道", "", "新设置入河排污口"⟩
theorem rule_5dc8c9ed18b2_10 (e : Evidence) :
    review check_5dc8c9ed18b2_10 e = .conflict ↔ conflictFacts check_5dc8c9ed18b2_10 e :=
  conflict_iff check_5dc8c9ed18b2_10 e
example : tests check_5dc8c9ed18b2_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第十六条（节选）　古黄河、西民便河的堤顶和河道迎水坡上不得种植农作物；
直接禁止行为
-/
def check_5dc8c9ed18b2_16 : Rule := ⟨.direct, "古黄河、西民便河的堤顶和河道迎水坡上", "", "种植农作物"⟩
theorem rule_5dc8c9ed18b2_16 (e : Evidence) :
    review check_5dc8c9ed18b2_16 e = .conflict ↔ conflictFacts check_5dc8c9ed18b2_16 e :=
  conflict_iff check_5dc8c9ed18b2_16 e
example : tests check_5dc8c9ed18b2_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿迁市古黄河马陵河西民便河水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08509cbd61121
原文节选
第十九条（节选）　在蓝线控制范围内，不得擅自减少河道水域和滩地面积；
擅自行为限制
-/
def check_5dc8c9ed18b2_19 : Rule := ⟨.unilateral, "在蓝线控制范围内，", "擅自", "减少河道水域和滩地面积"⟩
theorem rule_5dc8c9ed18b2_19 (e : Evidence) :
    review check_5dc8c9ed18b2_19 e = .conflict ↔ conflictFacts check_5dc8c9ed18b2_19 e :=
  conflict_iff check_5dc8c9ed18b2_19 e
example : tests check_5dc8c9ed18b2_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第十九条（节选）　城市居住区以及机关、事业单位、社会团体等单位不得因改建、扩建或者改造配套工程设施降低绿地率。
直接禁止行为
-/
def check_bd5ad874cf01_19 : Rule := ⟨.direct, "城市居住区以及机关、事业单位、社会团体等单位", "", "因改建、扩建或者改造配套工程设施降低绿地率"⟩
theorem rule_bd5ad874cf01_19 (e : Evidence) :
    review check_bd5ad874cf01_19 e = .conflict ↔ conflictFacts check_bd5ad874cf01_19 e :=
  conflict_iff check_bd5ad874cf01_19 e
example : tests check_bd5ad874cf01_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第三十六条（节选）　绿地地下空间的开发利用，不得影响树木正常生长和绿地的使用功能。
直接禁止行为
-/
def check_bd5ad874cf01_36 : Rule := ⟨.direct, "绿地地下空间的开发利用，", "", "影响树木正常生长和绿地的使用功能"⟩
theorem rule_bd5ad874cf01_36 (e : Evidence) :
    review check_bd5ad874cf01_36 e = .conflict ↔ conflictFacts check_bd5ad874cf01_36 e :=
  conflict_iff check_bd5ad874cf01_36 e
example : tests check_bd5ad874cf01_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第四十一条（节选）　被监督检查的单位和人员不得拒绝、阻挠、妨碍行政执法人员依法进行监督检查。
直接禁止行为
-/
def check_bd5ad874cf01_41 : Rule := ⟨.direct, "被监督检查的单位和人员", "", "拒绝、阻挠、妨碍行政执法人员依法进行监督检查"⟩
theorem rule_bd5ad874cf01_41 (e : Evidence) :
    review check_bd5ad874cf01_41 e = .conflict ↔ conflictFacts check_bd5ad874cf01_41 e :=
  conflict_iff check_bd5ad874cf01_41 e
example : tests check_bd5ad874cf01_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第十条（节选）　不得利用公益性户外广告设施发布商业性广告。
直接禁止行为
-/
def check_7efeecd3398a_10 : Rule := ⟨.direct, "", "", "利用公益性户外广告设施发布商业性广告"⟩
theorem rule_7efeecd3398a_10 (e : Evidence) :
    review check_7efeecd3398a_10 e = .conflict ↔ conflictFacts check_7efeecd3398a_10 e :=
  conflict_iff check_7efeecd3398a_10 e
example : tests check_7efeecd3398a_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第四十二条（节选）　旅行社不得以零负团费或者其他不合理的低价形式诱骗旅游者、组织旅游活动并通过强制安排购物或者另行付费旅游项目获取回扣等不正当利益。
直接禁止行为
-/
def check_7bd1d74e24e6_42 : Rule := ⟨.direct, "旅行社", "", "以零负团费或者其他不合理的低价形式诱骗旅游者、组织旅游活动并通过强制安排购物或者另行付费旅游项目获取回扣等不正当利益"⟩
theorem rule_7bd1d74e24e6_42 (e : Evidence) :
    review check_7bd1d74e24e6_42 e = .conflict ↔ conflictFacts check_7bd1d74e24e6_42 e :=
  conflict_iff check_7bd1d74e24e6_42 e
example : tests check_7bd1d74e24e6_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第三十六条（节选）　禁止在法律、法规和国家有关文件的规定外增设失信惩戒措施或者加重惩戒。
直接禁止行为
-/
def check_5079ded6f420_36 : Rule := ⟨.direct, "", "", "在法律、法规和国家有关文件的规定外增设失信惩戒措施或者加重惩戒"⟩
theorem rule_5079ded6f420_36 (e : Evidence) :
    review check_5079ded6f420_36 e = .conflict ↔ conflictFacts check_5079ded6f420_36 e :=
  conflict_iff check_5079ded6f420_36 e
example : tests check_5079ded6f420_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《宿迁市骆马湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850947c937ab
原文节选
第十三条（节选）　无船名船号、无船舶证书、无船籍港的船舶不得进入骆马湖区域。
直接禁止行为
-/
def check_2c8c98e524ed_13 : Rule := ⟨.direct, "无船名船号、无船舶证书、无船籍港的船舶", "", "进入骆马湖区域"⟩
theorem rule_2c8c98e524ed_13 (e : Evidence) :
    review check_2c8c98e524ed_13 e = .conflict ↔ conflictFacts check_2c8c98e524ed_13 e :=
  conflict_iff check_2c8c98e524ed_13 e
example : tests check_2c8c98e524ed_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
