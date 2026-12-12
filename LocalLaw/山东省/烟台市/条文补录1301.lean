import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《烟台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d36570fc33f08
原文节选
第十一条（节选）　禁止饲养、繁殖、经营烈性犬和列入禁养名录的大型犬。
直接禁止行为
-/
def check_65ac9a69cffc_11 : Rule := ⟨.direct, "", "", "饲养、繁殖、经营烈性犬和列入禁养名录的大型犬"⟩
theorem rule_65ac9a69cffc_11 (e : Evidence) :
    review check_65ac9a69cffc_11 e = .conflict ↔ conflictFacts check_65ac9a69cffc_11 e :=
  conflict_iff check_65ac9a69cffc_11 e
example : tests check_65ac9a69cffc_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《烟台市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb96e4f08b3
原文节选
第三十一条（节选）　禁止利用养老机构的场地、建筑物、设施开展与养老服务无关的活动。
直接禁止行为
-/
def check_bd1639866ec0_31 : Rule := ⟨.direct, "", "", "利用养老机构的场地、建筑物、设施开展与养老服务无关的活动"⟩
theorem rule_bd1639866ec0_31 (e : Evidence) :
    review check_bd1639866ec0_31 e = .conflict ↔ conflictFacts check_bd1639866ec0_31 e :=
  conflict_iff check_bd1639866ec0_31 e
example : tests check_bd1639866ec0_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第八条（节选）　任何单位和个人不得非法采挖养马岛范围内的砂石资源；
直接禁止行为
-/
def check_9f80de44b6b3_8 : Rule := ⟨.direct, "任何单位和个人", "", "非法采挖养马岛范围内的砂石资源"⟩
theorem rule_9f80de44b6b3_8 (e : Evidence) :
    review check_9f80de44b6b3_8 e = .conflict ↔ conflictFacts check_9f80de44b6b3_8 e :=
  conflict_iff check_9f80de44b6b3_8 e
example : tests check_9f80de44b6b3_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《烟台市养马岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d644825ef4
原文节选
第十五条（节选）　严格控制养马岛建设用地规模，岛内禁止进行住宅房地产开发。
直接禁止行为
-/
def check_9f80de44b6b3_15 : Rule := ⟨.direct, "严格控制养马岛建设用地规模，岛内", "", "进行住宅房地产开发"⟩
theorem rule_9f80de44b6b3_15 (e : Evidence) :
    review check_9f80de44b6b3_15 e = .conflict ↔ conflictFacts check_9f80de44b6b3_15 e :=
  conflict_iff check_9f80de44b6b3_15 e
example : tests check_9f80de44b6b3_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《烟台市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f72978f0e22
原文节选
第十一条（节选）　在城市公共供水管网覆盖区域不得新建地下水取水工程；
直接禁止行为
-/
def check_331ac3496683_11 : Rule := ⟨.direct, "在城市公共供水管网覆盖区域", "", "新建地下水取水工程"⟩
theorem rule_331ac3496683_11 (e : Evidence) :
    review check_331ac3496683_11 e = .conflict ↔ conflictFacts check_331ac3496683_11 e :=
  conflict_iff check_331ac3496683_11 e
example : tests check_331ac3496683_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《烟台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d52bae5ef2
原文节选
第二十条（节选）　文明上网，不得编造、发布、传播低俗、虚假、淫秽、暴力信息或者损害他人合法权益的信息。
直接禁止行为
-/
def check_b4325cb4e769_20 : Rule := ⟨.direct, "文明上网，", "", "编造、发布、传播低俗、虚假、淫秽、暴力信息或者损害他人合法权益的信息"⟩
theorem rule_b4325cb4e769_20 (e : Evidence) :
    review check_b4325cb4e769_20 e = .conflict ↔ conflictFacts check_b4325cb4e769_20 e :=
  conflict_iff check_b4325cb4e769_20 e
example : tests check_b4325cb4e769_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第二十六条（节选）　禁止强制或者变相强制民营经济组织参加指定培训、指定服务、接受有偿新闻、征订报刊、购买指定产品或者法律、法规规定以外的保险。
直接禁止行为
-/
def check_e5b0635233d0_26 : Rule := ⟨.direct, "", "", "强制或者变相强制民营经济组织参加指定培训、指定服务、接受有偿新闻、征订报刊、购买指定产品或者法律、法规规定以外的保险"⟩
theorem rule_e5b0635233d0_26 (e : Evidence) :
    review check_e5b0635233d0_26 e = .conflict ↔ conflictFacts check_e5b0635233d0_26 e :=
  conflict_iff check_e5b0635233d0_26 e
example : tests check_e5b0635233d0_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第十五条（节选）　在航道、港口水域、港外锚地、安全作业区、引航员登离水域，禁止从事养殖、种植、捕捞和其他影响海上交通安全的作业或者活动。
直接禁止行为
-/
def check_f8f28f0c95a6_15 : Rule := ⟨.direct, "在航道、港口水域、港外锚地、安全作业区、引航员登离水域，", "", "从事养殖、种植、捕捞和其他影响海上交通安全的作业或者活动"⟩
theorem rule_f8f28f0c95a6_15 (e : Evidence) :
    review check_f8f28f0c95a6_15 e = .conflict ↔ conflictFacts check_f8f28f0c95a6_15 e :=
  conflict_iff check_f8f28f0c95a6_15 e
example : tests check_f8f28f0c95a6_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《烟台市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
原文节选
第四十条（节选）　禁止使用游艇从事休闲渔业、捕捞、养殖辅助等活动。
直接禁止行为
-/
def check_f8f28f0c95a6_40 : Rule := ⟨.direct, "", "", "使用游艇从事休闲渔业、捕捞、养殖辅助等活动"⟩
theorem rule_f8f28f0c95a6_40 (e : Evidence) :
    review check_f8f28f0c95a6_40 e = .conflict ↔ conflictFacts check_f8f28f0c95a6_40 e :=
  conflict_iff check_f8f28f0c95a6_40 e
example : tests check_f8f28f0c95a6_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第二十八条（节选）　禁止在氮磷浓度严重超标的近岸海域新增或者扩大投饵、投肥、投饲海水养殖规模。
直接禁止行为
-/
def check_e4c982dcb40d_28 : Rule := ⟨.direct, "", "", "在氮磷浓度严重超标的近岸海域新增或者扩大投饵、投肥、投饲海水养殖规模"⟩
theorem rule_e4c982dcb40d_28 (e : Evidence) :
    review check_e4c982dcb40d_28 e = .conflict ↔ conflictFacts check_e4c982dcb40d_28 e :=
  conflict_iff check_e4c982dcb40d_28 e
example : tests check_e4c982dcb40d_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《烟台市海洋生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d3ff8b5eea
原文节选
第三十六条（节选）　禁止无船名船号、无船舶证书、无船籍港的船舶航行、作业或者在海上停泊。
直接禁止行为
-/
def check_e4c982dcb40d_36 : Rule := ⟨.direct, "", "", "无船名船号、无船舶证书、无船籍港的船舶航行、作业或者在海上停泊"⟩
theorem rule_e4c982dcb40d_36 (e : Evidence) :
    review check_e4c982dcb40d_36 e = .conflict ↔ conflictFacts check_e4c982dcb40d_36 e :=
  conflict_iff check_e4c982dcb40d_36 e
example : tests check_e4c982dcb40d_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《烟台市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7b154b752a3
原文节选
第十五条（节选）　禁止生产、销售、使用列入国家淘汰名录的高耗水技术、工艺、设备和产品。
直接禁止行为
-/
def check_6401d47f0ce9_15 : Rule := ⟨.direct, "", "", "生产、销售、使用列入国家淘汰名录的高耗水技术、工艺、设备和产品"⟩
theorem rule_6401d47f0ce9_15 (e : Evidence) :
    review check_6401d47f0ce9_15 e = .conflict ↔ conflictFacts check_6401d47f0ce9_15 e :=
  conflict_iff check_6401d47f0ce9_15 e
example : tests check_6401d47f0ce9_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第十四条（节选）　严格保护芝罘岛沿海防护林，不得擅自缩小林地面积；
擅自行为限制
-/
def check_80597f13aeed_14 : Rule := ⟨.unilateral, "严格保护芝罘岛沿海防护林，", "擅自", "缩小林地面积"⟩
theorem rule_80597f13aeed_14 (e : Evidence) :
    review check_80597f13aeed_14 e = .conflict ↔ conflictFacts check_80597f13aeed_14 e :=
  conflict_iff check_80597f13aeed_14 e
example : tests check_80597f13aeed_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《烟台市芝罘岛生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023d7c924681e
原文节选
第十八条（节选）　禁止在芝罘岛私建坟墓。
直接禁止行为
-/
def check_80597f13aeed_18 : Rule := ⟨.direct, "", "", "在芝罘岛私建坟墓"⟩
theorem rule_80597f13aeed_18 (e : Evidence) :
    review check_80597f13aeed_18 e = .conflict ↔ conflictFacts check_80597f13aeed_18 e :=
  conflict_iff check_80597f13aeed_18 e
example : tests check_80597f13aeed_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《烟台市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023d7058c5ef6
原文节选
第十二条（节选）　禁止在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目；
直接禁止行为
-/
def check_d9ce413369ea_12 : Rule := ⟨.direct, "", "", "在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目"⟩
theorem rule_d9ce413369ea_12 (e : Evidence) :
    review check_d9ce413369ea_12 e = .conflict ↔ conflictFacts check_d9ce413369ea_12 e :=
  conflict_iff check_d9ce413369ea_12 e
example : tests check_d9ce413369ea_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
