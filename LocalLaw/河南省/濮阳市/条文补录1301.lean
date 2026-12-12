import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《濮阳市停车管理服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc76b5dd5b4b
原文节选
第十六条（节选）　城市道路红线与建筑红线之间的区域，不得擅自设置停车设施。
擅自行为限制
-/
def check_7ae6a03363fe_16 : Rule := ⟨.unilateral, "城市道路红线与建筑红线之间的区域，", "擅自", "设置停车设施"⟩
theorem rule_7ae6a03363fe_16 (e : Evidence) :
    review check_7ae6a03363fe_16 e = .conflict ↔ conflictFacts check_7ae6a03363fe_16 e :=
  conflict_iff check_7ae6a03363fe_16 e
example : tests check_7ae6a03363fe_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第十五条（节选）　禁止擅自关闭、闲置或者拆除农村生活垃圾处置设施、场所。
擅自行为限制
-/
def check_409e03e541f8_15 : Rule := ⟨.unilateral, "", "擅自", "关闭、闲置或者拆除农村生活垃圾处置设施、场所"⟩
theorem rule_409e03e541f8_15 (e : Evidence) :
    review check_409e03e541f8_15 e = .conflict ↔ conflictFacts check_409e03e541f8_15 e :=
  conflict_iff check_409e03e541f8_15 e
example : tests check_409e03e541f8_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第二十三条（节选）　非经河道主管机关批准，不得擅自填堵、占用卫河故道。
擅自行为限制
-/
def check_ade3587b5d82_23 : Rule := ⟨.unilateral, "非经河道主管机关批准，", "擅自", "填堵、占用卫河故道"⟩
theorem rule_ade3587b5d82_23 (e : Evidence) :
    review check_ade3587b5d82_23 e = .conflict ↔ conflictFacts check_ade3587b5d82_23 e :=
  conflict_iff check_ade3587b5d82_23 e
example : tests check_ade3587b5d82_23 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第九条（节选）　禁止擅自将自建的供水管道与城乡公共供水管网系统连接。
擅自行为限制
-/
def check_076c07539ec0_9 : Rule := ⟨.unilateral, "", "擅自", "将自建的供水管道与城乡公共供水管网系统连接"⟩
theorem rule_076c07539ec0_9 (e : Evidence) :
    review check_076c07539ec0_9 e = .conflict ↔ conflictFacts check_076c07539ec0_9 e :=
  conflict_iff check_076c07539ec0_9 e
example : tests check_076c07539ec0_9 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《濮阳市城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3576e2714d
原文节选
第二十一条（节选）　禁止擅自改装、拆除或者迁移城乡公共供水设施。
擅自行为限制
-/
def check_076c07539ec0_21 : Rule := ⟨.unilateral, "", "擅自", "改装、拆除或者迁移城乡公共供水设施"⟩
theorem rule_076c07539ec0_21 (e : Evidence) :
    review check_076c07539ec0_21 e = .conflict ↔ conflictFacts check_076c07539ec0_21 e :=
  conflict_iff check_076c07539ec0_21 e
example : tests check_076c07539ec0_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第九条（节选）　禁止无排污许可证或者违反排污许可证的规定排放大气污染物。
直接禁止行为
-/
def check_2a5cc839d0b2_9 : Rule := ⟨.direct, "", "", "无排污许可证或者违反排污许可证的规定排放大气污染物"⟩
theorem rule_2a5cc839d0b2_9 (e : Evidence) :
    review check_2a5cc839d0b2_9 e = .conflict ↔ conflictFacts check_2a5cc839d0b2_9 e :=
  conflict_iff check_2a5cc839d0b2_9 e
example : tests check_2a5cc839d0b2_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第十五条（节选）　对未通过节能审查、生态环境影响评价审查的项目，有关部门不得批准开工建设。
直接禁止行为
-/
def check_2a5cc839d0b2_15 : Rule := ⟨.direct, "对未通过节能审查、生态环境影响评价审查的项目，有关部门", "", "批准开工建设"⟩
theorem rule_2a5cc839d0b2_15 (e : Evidence) :
    review check_2a5cc839d0b2_15 e = .conflict ↔ conflictFacts check_2a5cc839d0b2_15 e :=
  conflict_iff check_2a5cc839d0b2_15 e
example : tests check_2a5cc839d0b2_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第三十八条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_2a5cc839d0b2_38 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_2a5cc839d0b2_38 (e : Evidence) :
    review check_2a5cc839d0b2_38 e = .conflict ↔ conflictFacts check_2a5cc839d0b2_38 e :=
  conflict_iff check_2a5cc839d0b2_38 e
example : tests check_2a5cc839d0b2_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《濮阳市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e33369a4e41
原文节选
第九条（节选）　禁煤区内，任何单位和个人不得生产加工、销售和燃用散煤。
直接禁止行为
-/
def check_e4025a4eb01d_9 : Rule := ⟨.direct, "禁煤区内，任何单位和个人", "", "生产加工、销售和燃用散煤"⟩
theorem rule_e4025a4eb01d_9 (e : Evidence) :
    review check_e4025a4eb01d_9 e = .conflict ↔ conflictFacts check_e4025a4eb01d_9 e :=
  conflict_iff check_e4025a4eb01d_9 e
example : tests check_e4025a4eb01d_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第二十七条（节选）　马颊河保护重点区域内禁止建设畜禽养殖场、水产养殖场；
直接禁止行为
-/
def check_64efa20cae60_27 : Rule := ⟨.direct, "马颊河保护重点区域内", "", "建设畜禽养殖场、水产养殖场"⟩
theorem rule_64efa20cae60_27 (e : Evidence) :
    review check_64efa20cae60_27 e = .conflict ↔ conflictFacts check_64efa20cae60_27 e :=
  conflict_iff check_64efa20cae60_27 e
example : tests check_64efa20cae60_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《濮阳市马颊河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e344ac06575
原文节选
第三十二条（节选）　马颊河保护重点区域内禁止擅自从事占用、围垦、取土、取水、砍伐林木等行为。
擅自行为限制
-/
def check_64efa20cae60_32 : Rule := ⟨.unilateral, "马颊河保护重点区域内", "擅自", "从事占用、围垦、取土、取水、砍伐林木等行为"⟩
theorem rule_64efa20cae60_32 (e : Evidence) :
    review check_64efa20cae60_32 e = .conflict ↔ conflictFacts check_64efa20cae60_32 e :=
  conflict_iff check_64efa20cae60_32 e
example : tests check_64efa20cae60_32 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
