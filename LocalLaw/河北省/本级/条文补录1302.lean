import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第三十四条（节选）　在文化生态保护区内从事生产、建设和开发活动，不得破坏非物质文化遗产代表性项目及其依存的建筑物、构筑物、场所、遗址和遗迹。
直接禁止行为
-/
def check_0930f9e5febf_34 : Rule := ⟨.direct, "在文化生态保护区内从事生产、建设和开发活动，", "", "破坏非物质文化遗产代表性项目及其依存的建筑物、构筑物、场所、遗址和遗迹"⟩
theorem rule_0930f9e5febf_34 (e : Evidence) :
    review check_0930f9e5febf_34 e = .conflict ↔ conflictFacts check_0930f9e5febf_34 e :=
  conflict_iff check_0930f9e5febf_34 e
example : tests check_0930f9e5febf_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196c080626bc
原文节选
第三十一条（节选）　风景名胜区内从事经营活动的单位和个人，不得在风景名胜区管理机构指定的地点、区域外揽客、兜售商品。
直接禁止行为
-/
def check_f177ee929501_31 : Rule := ⟨.direct, "风景名胜区内从事经营活动的单位和个人，", "", "在风景名胜区管理机构指定的地点、区域外揽客、兜售商品"⟩
theorem rule_f177ee929501_31 (e : Evidence) :
    review check_f177ee929501_31 e = .conflict ↔ conflictFacts check_f177ee929501_31 e :=
  conflict_iff check_f177ee929501_31 e
example : tests check_f177ee929501_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第十一条（节选）　碘盐不得与有毒、有害物质同载、混放。
直接禁止行为
-/
def check_47ccbc2a936c_11 : Rule := ⟨.direct, "碘盐", "", "与有毒、有害物质同载、混放"⟩
theorem rule_47ccbc2a936c_11 (e : Evidence) :
    review check_47ccbc2a936c_11 e = .conflict ↔ conflictFacts check_47ccbc2a936c_11 e :=
  conflict_iff check_47ccbc2a936c_11 e
example : tests check_47ccbc2a936c_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第六十二条（节选）　严禁大规模开发商业房地产。
直接禁止行为
-/
def check_c3cbbfd622d8_62 : Rule := ⟨.direct, "", "", "大规模开发商业房地产"⟩
theorem rule_c3cbbfd622d8_62 (e : Evidence) :
    review check_c3cbbfd622d8_62 e = .conflict ↔ conflictFacts check_c3cbbfd622d8_62 e :=
  conflict_iff check_c3cbbfd622d8_62 e
example : tests check_c3cbbfd622d8_62 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第七十一条（节选）　严禁违反法定权限、条件、程序对市场主体的财产和企业经营者个人财产实施查封、冻结和扣押等行政强制措施；
直接禁止行为
-/
def check_c3cbbfd622d8_71 : Rule := ⟨.direct, "", "", "违反法定权限、条件、程序对市场主体的财产和企业经营者个人财产实施查封、冻结和扣押等行政强制措施"⟩
theorem rule_c3cbbfd622d8_71 (e : Evidence) :
    review check_c3cbbfd622d8_71 e = .conflict ↔ conflictFacts check_c3cbbfd622d8_71 e :=
  conflict_iff check_c3cbbfd622d8_71 e
example : tests check_c3cbbfd622d8_71 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第二十三条（节选）　禁止在自然保护区实施可能对鸟类生活习性和栖息环境造成危害的噪音侵害、光侵害、食物污染、违规投喂等行为。
直接禁止行为
-/
def check_98953e5f8e97_23 : Rule := ⟨.direct, "", "", "在自然保护区实施可能对鸟类生活习性和栖息环境造成危害的噪音侵害、光侵害、食物污染、违规投喂等行为"⟩
theorem rule_98953e5f8e97_23 (e : Evidence) :
    review check_98953e5f8e97_23 e = .conflict ↔ conflictFacts check_98953e5f8e97_23 e :=
  conflict_iff check_98953e5f8e97_23 e
example : tests check_98953e5f8e97_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第三十八条（节选）　禁止违法违规在自然保护区修筑围堤围埝。
直接禁止行为
-/
def check_98953e5f8e97_38 : Rule := ⟨.direct, "", "", "违法违规在自然保护区修筑围堤围埝"⟩
theorem rule_98953e5f8e97_38 (e : Evidence) :
    review check_98953e5f8e97_38 e = .conflict ↔ conflictFacts check_98953e5f8e97_38 e :=
  conflict_iff check_98953e5f8e97_38 e
example : tests check_98953e5f8e97_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
