import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第十九条（节选）　鼓励和支持乐陵金丝小枣多元化发展，因地制宜引进并带动符合农产品质量安全的其他品种枣类产业发展，推动形成以金丝小枣产业为主、多品种协同发展的产业态势，壮大产业规模。
政策表述与事项
-/
def check_44f21b9e8bee_19 : Rule := ⟨"", [.encourage, .support], .none, "乐陵金丝小枣多元化发展，因地制宜引进并带动符合农产品质量安全的其他品种枣类产业发展，推动形成以金丝小枣产业为主、多品种协同发展的产业态势，壮大产业规模"⟩
theorem rule_44f21b9e8bee_19 (e : Evidence) (cs : List Claim) :
    review check_44f21b9e8bee_19 e cs = .matchesText ↔ applies check_44f21b9e8bee_19 e cs :=
  matches_iff check_44f21b9e8bee_19 e cs
example : tests check_44f21b9e8bee_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第二十四条（节选）　鼓励和支持枣树种植者通过挖掘重要农业文化遗产的生产、生态和文化价值，发展休闲农业、林下经济等方式增加收入，拓展遗产功能，促进农村经济发展。
政策表述与事项
-/
def check_44f21b9e8bee_24 : Rule := ⟨"", [.encourage, .support], .none, "枣树种植者通过挖掘重要农业文化遗产的生产、生态和文化价值，发展休闲农业、林下经济等方式增加收入，拓展遗产功能，促进农村经济发展"⟩
theorem rule_44f21b9e8bee_24 (e : Evidence) (cs : List Claim) :
    review check_44f21b9e8bee_24 e cs = .matchesText ↔ applies check_44f21b9e8bee_24 e cs :=
  matches_iff check_44f21b9e8bee_24 e cs
example : tests check_44f21b9e8bee_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第二十八条（节选）　鼓励和支持商业保险机构开发适合乐陵金丝小枣产业发展的保险产品和服务，探索开展乐陵金丝小枣目标价格保险、气象指数保险等保险产品和服务，扩大险种覆盖面。
政策表述与事项
-/
def check_44f21b9e8bee_28 : Rule := ⟨"", [.encourage, .support], .none, "商业保险机构开发适合乐陵金丝小枣产业发展的保险产品和服务，探索开展乐陵金丝小枣目标价格保险、气象指数保险等保险产品和服务，扩大险种覆盖面"⟩
theorem rule_44f21b9e8bee_28 (e : Evidence) (cs : List Claim) :
    review check_44f21b9e8bee_28 e cs = .matchesText ↔ applies check_44f21b9e8bee_28 e cs :=
  matches_iff check_44f21b9e8bee_28 e cs
example : tests check_44f21b9e8bee_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市乐陵金丝小枣保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a1049ffb82f00
原文节选
第三十一条（节选）　鼓励和支持高等院校、科研机构、企业事业单位联合建立专家工作站、产业技术研究院、科技小院等研发平台，开展技术合作，促进乐陵金丝小枣产业关键技术、设备、产品的研发和科技成果转化。
政策表述与事项
-/
def check_44f21b9e8bee_31 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研机构、企业事业单位联合建立专家工作站、产业技术研究院、科技小院等研发平台，开展技术合作，促进乐陵金丝小枣产业关键技术、设备、产品的研发和科技成果转化"⟩
theorem rule_44f21b9e8bee_31 (e : Evidence) (cs : List Claim) :
    review check_44f21b9e8bee_31 e cs = .matchesText ↔ applies check_44f21b9e8bee_31 e cs :=
  matches_iff check_44f21b9e8bee_31 e cs
example : tests check_44f21b9e8bee_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f40118d0c5c
原文节选
第七条（节选）　鼓励利用清洁能源、工业余热和可再生能源发展供热事业，推广应用节能、高效、环保、安全的供热新技术、新工艺、新设备、新材料，促进节能减排降耗。
政策表述与事项
-/
def check_43aa2e61ea56_7 : Rule := ⟨"", [.encourage], .none, "利用清洁能源、工业余热和可再生能源发展供热事业，推广应用节能、高效、环保、安全的供热新技术、新工艺、新设备、新材料，促进节能减排降耗"⟩
theorem rule_43aa2e61ea56_7 (e : Evidence) (cs : List Claim) :
    review check_43aa2e61ea56_7 e cs = .matchesText ↔ applies check_43aa2e61ea56_7 e cs :=
  matches_iff check_43aa2e61ea56_7 e cs
example : tests check_43aa2e61ea56_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第八条（节选）　鼓励社会力量参与建设和管理全民健身场地设施，组织全民健身活动，为全民健身提供产品和服务，对全民健身事业进行捐赠或者赞助。
政策表述与事项
-/
def check_01a8c92a13f5_8 : Rule := ⟨"", [.encourage], .none, "社会力量参与建设和管理全民健身场地设施，组织全民健身活动，为全民健身提供产品和服务，对全民健身事业进行捐赠或者赞助"⟩
theorem rule_01a8c92a13f5_8 (e : Evidence) (cs : List Claim) :
    review check_01a8c92a13f5_8 e cs = .matchesText ↔ applies check_01a8c92a13f5_8 e cs :=
  matches_iff check_01a8c92a13f5_8 e cs
example : tests check_01a8c92a13f5_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f788ab625d6e
原文节选
第四十一条（节选）　鼓励科研机构、高等院校、企业等开展健身科学研究，依靠科学技术发展全民健身事业。
政策表述与事项
-/
def check_01a8c92a13f5_41 : Rule := ⟨"", [.encourage], .none, "科研机构、高等院校、企业等开展健身科学研究，依靠科学技术发展全民健身事业"⟩
theorem rule_01a8c92a13f5_41 (e : Evidence) (cs : List Claim) :
    review check_01a8c92a13f5_41 e cs = .matchesText ↔ applies check_01a8c92a13f5_41 e cs :=
  matches_iff check_01a8c92a13f5_41 e cs
example : tests check_01a8c92a13f5_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第二十七条（节选）　鼓励民间资本投资兴办养老机构，并逐步向品牌化、连锁化发展；
政策表述与事项
-/
def check_ea2533851d58_27 : Rule := ⟨"", [.encourage], .none, "民间资本投资兴办养老机构，并逐步向品牌化、连锁化发展"⟩
theorem rule_ea2533851d58_27 (e : Evidence) (cs : List Claim) :
    review check_ea2533851d58_27 e cs = .matchesText ↔ applies check_ea2533851d58_27 e cs :=
  matches_iff check_ea2533851d58_27 e cs
example : tests check_ea2533851d58_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第三十七条（节选）　鼓励支持乡村医生、农村养老机构中的护理人员发挥专业特长，为农村居家失能老年人提供上门护理服务，或者对其家庭成员进行护理指导。
政策表述与事项
-/
def check_ea2533851d58_37 : Rule := ⟨"", [.encourage, .support], .none, "乡村医生、农村养老机构中的护理人员发挥专业特长，为农村居家失能老年人提供上门护理服务，或者对其家庭成员进行护理指导"⟩
theorem rule_ea2533851d58_37 (e : Evidence) (cs : List Claim) :
    review check_ea2533851d58_37 e cs = .matchesText ↔ applies check_ea2533851d58_37 e cs :=
  matches_iff check_ea2533851d58_37 e cs
example : tests check_ea2533851d58_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第三十八条（节选）　鼓励乡镇卫生院与养老服务机构之间资源共享，通过医养结合等服务模式，为农村老年人提供养老服务。
政策表述与事项
-/
def check_ea2533851d58_38 : Rule := ⟨"", [.encourage], .none, "乡镇卫生院与养老服务机构之间资源共享，通过医养结合等服务模式，为农村老年人提供养老服务"⟩
theorem rule_ea2533851d58_38 (e : Evidence) (cs : List Claim) :
    review check_ea2533851d58_38 e cs = .matchesText ↔ applies check_ea2533851d58_38 e cs :=
  matches_iff check_ea2533851d58_38 e cs
example : tests check_ea2533851d58_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192bc6ef44127d1
原文节选
第三十九条（节选）　鼓励通过财政补助、村集体自筹、老年人子女承担、社会捐赠等多渠道筹集运营资金，为农村老年人提供助餐配餐服务。
政策表述与事项
-/
def check_ea2533851d58_39 : Rule := ⟨"", [.encourage], .none, "通过财政补助、村集体自筹、老年人子女承担、社会捐赠等多渠道筹集运营资金，为农村老年人提供助餐配餐服务"⟩
theorem rule_ea2533851d58_39 (e : Evidence) (cs : List Claim) :
    review check_ea2533851d58_39 e cs = .matchesText ↔ applies check_ea2533851d58_39 e cs :=
  matches_iff check_ea2533851d58_39 e cs
example : tests check_ea2533851d58_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第十三条（节选）　鼓励和引导新建、改建公共建筑、工业建筑和市政交通项目，按照立体绿化技术规程等要求，实施立体绿化。
政策表述与事项
-/
def check_fc2b1d646032_13 : Rule := ⟨"", [.encourage, .guide], .none, "新建、改建公共建筑、工业建筑和市政交通项目，按照立体绿化技术规程等要求，实施立体绿化"⟩
theorem rule_fc2b1d646032_13 (e : Evidence) (cs : List Claim) :
    review check_fc2b1d646032_13 e cs = .matchesText ↔ applies check_fc2b1d646032_13 e cs :=
  matches_iff check_fc2b1d646032_13 e cs
example : tests check_fc2b1d646032_13 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186351334732052
原文节选
第二十二条（节选）　鼓励社会力量投资建设园林废弃物的收集和处置项目，按照国家有关技术要求对枯枝、落叶、植物残体等进行生态处理及资源化再利用。
政策表述与事项
-/
def check_fc2b1d646032_22 : Rule := ⟨"", [.encourage], .none, "社会力量投资建设园林废弃物的收集和处置项目，按照国家有关技术要求对枯枝、落叶、植物残体等进行生态处理及资源化再利用"⟩
theorem rule_fc2b1d646032_22 (e : Evidence) (cs : List Claim) :
    review check_fc2b1d646032_22 e cs = .matchesText ↔ applies check_fc2b1d646032_22 e cs :=
  matches_iff check_fc2b1d646032_22 e cs
example : tests check_fc2b1d646032_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市大运河文化遗产保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a21d1458ba
原文节选
第二十七条（节选）　鼓励社会力量参与大运河文化研究，加强大运河文化相关研究机构和高端智库建设；
政策表述与事项
-/
def check_c277aa3a10cc_27 : Rule := ⟨"", [.encourage], .none, "社会力量参与大运河文化研究，加强大运河文化相关研究机构和高端智库建设"⟩
theorem rule_c277aa3a10cc_27 (e : Evidence) (cs : List Claim) :
    review check_c277aa3a10cc_27 e cs = .matchesText ↔ applies check_c277aa3a10cc_27 e cs :=
  matches_iff check_c277aa3a10cc_27 e cs
example : tests check_c277aa3a10cc_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第八条（节选）　鼓励新闻媒体开展扒鸡保护相关法律、法规和扒鸡文化的宣传，对违反扒鸡保护与发展的行为进行舆论监督。
政策表述与事项
-/
def check_5203a01d21d4_8 : Rule := ⟨"", [.encourage], .none, "新闻媒体开展扒鸡保护相关法律、法规和扒鸡文化的宣传，对违反扒鸡保护与发展的行为进行舆论监督"⟩
theorem rule_5203a01d21d4_8 (e : Evidence) (cs : List Claim) :
    review check_5203a01d21d4_8 e cs = .matchesText ↔ applies check_5203a01d21d4_8 e cs :=
  matches_iff check_5203a01d21d4_8 e cs
example : tests check_5203a01d21d4_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市扒鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b2a3eb1e328e
原文节选
第十七条（节选）　支持扒鸡生产经营者在传承传统技艺的基础上，运用先进适用技术，加快技术改造，提高产品质量和生产效率。
政策表述与事项
-/
def check_5203a01d21d4_17 : Rule := ⟨"", [.support], .none, "扒鸡生产经营者在传承传统技艺的基础上，运用先进适用技术，加快技术改造，提高产品质量和生产效率"⟩
theorem rule_5203a01d21d4_17 (e : Evidence) (cs : List Claim) :
    review check_5203a01d21d4_17 e cs = .matchesText ↔ applies check_5203a01d21d4_17 e cs :=
  matches_iff check_5203a01d21d4_17 e cs
example : tests check_5203a01d21d4_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f82016975cd98a15bef
原文节选
第六条（节选）　鼓励、引导扬尘污染防治新技术、新工艺、新设备的推广和应用。
政策表述与事项
-/
def check_0470e0d492b7_6 : Rule := ⟨"", [.encourage, .guide], .none, "扬尘污染防治新技术、新工艺、新设备的推广和应用"⟩
theorem rule_0470e0d492b7_6 (e : Evidence) (cs : List Claim) :
    review check_0470e0d492b7_6 e cs = .matchesText ↔ applies check_0470e0d492b7_6 e cs :=
  matches_iff check_0470e0d492b7_6 e cs
example : tests check_0470e0d492b7_6 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017820544e6e3a1f
原文节选
第二十四条（节选）　鼓励和支持扶贫、济困、扶老、救孤、恤病、助残、优抚、赈灾、助学和环保等慈善公益活动，依法保护慈善公益活动当事人的合法权益。
政策表述与事项
-/
def check_ca88c5c4a100_24 : Rule := ⟨"", [.encourage, .support], .none, "扶贫、济困、扶老、救孤、恤病、助残、优抚、赈灾、助学和环保等慈善公益活动，依法保护慈善公益活动当事人的合法权益"⟩
theorem rule_ca88c5c4a100_24 (e : Evidence) (cs : List Claim) :
    review check_ca88c5c4a100_24 e cs = .matchesText ↔ applies check_ca88c5c4a100_24 e cs :=
  matches_iff check_ca88c5c4a100_24 e cs
example : tests check_ca88c5c4a100_24 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01686003a03612ff
原文节选
第三十一条（节选）　鼓励具备开放条件的文物保护单位向公众开放，提供展览展示服务。
政策表述与事项
-/
def check_493a620375db_31 : Rule := ⟨"", [.encourage], .none, "具备开放条件的文物保护单位向公众开放，提供展览展示服务"⟩
theorem rule_493a620375db_31 (e : Evidence) (cs : List Claim) :
    review check_493a620375db_31 e cs = .matchesText ↔ applies check_493a620375db_31 e cs :=
  matches_iff check_493a620375db_31 e cs
example : tests check_493a620375db_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第十五条（节选）　鼓励工作基础好、建设潜力大、粮食产量高的地区，推进高标准农田整县（市、区）、整灌区、整市级示范建设。
政策表述与事项
-/
def check_26e356267ebd_15 : Rule := ⟨"", [.encourage], .none, "工作基础好、建设潜力大、粮食产量高的地区，推进高标准农田整县（市、区）、整灌区、整市级示范建设"⟩
theorem rule_26e356267ebd_15 (e : Evidence) (cs : List Claim) :
    review check_26e356267ebd_15 e cs = .matchesText ↔ applies check_26e356267ebd_15 e cs :=
  matches_iff check_26e356267ebd_15 e cs
example : tests check_26e356267ebd_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《德州市粮食生产促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f784258350ba
原文节选
第三十二条（节选）　鼓励农户、家庭农场、粮食生产专业合作社和社会化服务组织等农业生产经营者，积极应用智慧农业技术，建设智能农田气象站、土壤墒情监测系统、苗情监测系统、虫情监测系统等智能化基础设施，提高粮食生产智能化水平。
政策表述与事项
-/
def check_26e356267ebd_32 : Rule := ⟨"", [.encourage], .none, "农户、家庭农场、粮食生产专业合作社和社会化服务组织等农业生产经营者，积极应用智慧农业技术，建设智能农田气象站、土壤墒情监测系统、苗情监测系统、虫情监测系统等智能化基础设施，提高粮食生产智能化水平"⟩
theorem rule_26e356267ebd_32 (e : Evidence) (cs : List Claim) :
    review check_26e356267ebd_32 e cs = .matchesText ↔ applies check_26e356267ebd_32 e cs :=
  matches_iff check_26e356267ebd_32 e cs
example : tests check_26e356267ebd_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
