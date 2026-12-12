import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第二十八条（节选）　禁止在游览景区内设立、张贴广告。
直接禁止行为
-/
def check_e398a73395eb_28 : Rule := ⟨.direct, "", "", "在游览景区内设立、张贴广告"⟩
theorem rule_e398a73395eb_28 (e : Evidence) :
    review check_e398a73395eb_28 e = .conflict ↔ conflictFacts check_e398a73395eb_28 e :=
  conflict_iff check_e398a73395eb_28 e
example : tests check_e398a73395eb_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ece76a34803cb
原文节选
第十八条（节选）　主席团成员不得担任国家行政机关的职务；
直接禁止行为
-/
def check_c2c6ff74b783_18 : Rule := ⟨.direct, "主席团成员", "", "担任国家行政机关的职务"⟩
theorem rule_c2c6ff74b783_18 (e : Evidence) :
    review check_c2c6ff74b783_18 e = .conflict ↔ conflictFacts check_c2c6ff74b783_18 e :=
  conflict_iff check_c2c6ff74b783_18 e
example : tests check_c2c6ff74b783_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第三十一条（节选）　各级人民政府和有关部门、公共人力资源服务机构举办的招聘会，不得向用人单位、求职者收取费用。
直接禁止行为
-/
def check_9979e6132a52_31 : Rule := ⟨.direct, "各级人民政府和有关部门、公共人力资源服务机构举办的招聘会，", "", "向用人单位、求职者收取费用"⟩
theorem rule_9979e6132a52_31 (e : Evidence) :
    review check_9979e6132a52_31 e = .conflict ↔ conflictFacts check_9979e6132a52_31 e :=
  conflict_iff check_9979e6132a52_31 e
example : tests check_9979e6132a52_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e3e78122cff
原文节选
第二十三条（节选）　省人民代表大会常务委员会的组成人员，不得担任国家行政机关、监察机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_71f958398023_23 : Rule := ⟨.direct, "省人民代表大会常务委员会的组成人员，", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_71f958398023_23 (e : Evidence) :
    review check_71f958398023_23 e = .conflict ↔ conflictFacts check_71f958398023_23 e :=
  conflict_iff check_71f958398023_23 e
example : tests check_71f958398023_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第四条（节选）　人民调解委员会调解民间纠纷不得收取费用。
直接禁止行为
-/
def check_d4b4f63cb8ab_4 : Rule := ⟨.direct, "人民调解委员会调解民间纠纷", "", "收取费用"⟩
theorem rule_d4b4f63cb8ab_4 (e : Evidence) :
    review check_d4b4f63cb8ab_4 e = .conflict ↔ conflictFacts check_d4b4f63cb8ab_4 e :=
  conflict_iff check_d4b4f63cb8ab_4 e
example : tests check_d4b4f63cb8ab_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第八条（节选）　企业在核准登记的经营范围内依法享有自主经营权，任何单位和个人不得非法干预。
直接禁止行为
-/
def check_7a3bfb0c86f2_8 : Rule := ⟨.direct, "企业在核准登记的经营范围内依法享有自主经营权，任何单位和个人", "", "非法干预"⟩
theorem rule_7a3bfb0c86f2_8 (e : Evidence) :
    review check_7a3bfb0c86f2_8 e = .conflict ↔ conflictFacts check_7a3bfb0c86f2_8 e :=
  conflict_iff check_7a3bfb0c86f2_8 e
example : tests check_7a3bfb0c86f2_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第十四条（节选）　禁止以非法拘禁或者其他非法限制企业经营管理者人身自由的方式解决经济纠纷。
直接禁止行为
-/
def check_7a3bfb0c86f2_14 : Rule := ⟨.direct, "", "", "以非法拘禁或者其他非法限制企业经营管理者人身自由的方式解决经济纠纷"⟩
theorem rule_7a3bfb0c86f2_14 (e : Evidence) :
    review check_7a3bfb0c86f2_14 e = .conflict ↔ conflictFacts check_7a3bfb0c86f2_14 e :=
  conflict_iff check_7a3bfb0c86f2_14 e
example : tests check_7a3bfb0c86f2_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第二十三条（节选）　职工代表大会依法在其职权范围内审议通过的决议和事项，非经职工代表大会同意不得变更或撤销。
直接禁止行为
-/
def check_a57eea822575_23 : Rule := ⟨.direct, "职工代表大会依法在其职权范围内审议通过的决议和事项，非经职工代表大会同意", "", "变更或撤销"⟩
theorem rule_a57eea822575_23 (e : Evidence) :
    review check_a57eea822575_23 e = .conflict ↔ conflictFacts check_a57eea822575_23 e :=
  conflict_iff check_a57eea822575_23 e
example : tests check_a57eea822575_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df31ed1e0b
原文节选
第二十八条（节选）　职工代表履行职责受法律保护，任何组织和个人不得妨碍和打击报复。
直接禁止行为
-/
def check_a57eea822575_28 : Rule := ⟨.direct, "职工代表履行职责受法律保护，任何组织和个人", "", "妨碍和打击报复"⟩
theorem rule_a57eea822575_28 (e : Evidence) :
    review check_a57eea822575_28 e = .conflict ↔ conflictFacts check_a57eea822575_28 e :=
  conflict_iff check_a57eea822575_28 e
example : tests check_a57eea822575_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第二十五条（节选）　禁止现场搅拌砂浆的具体期限由县（市）人民政府规定。
直接禁止行为
-/
def check_ac211aa3058c_25 : Rule := ⟨.direct, "", "", "现场搅拌砂浆的具体期限由县（市）人民政府规定"⟩
theorem rule_ac211aa3058c_25 (e : Evidence) :
    review check_ac211aa3058c_25 e = .conflict ↔ conflictFacts check_ac211aa3058c_25 e :=
  conflict_iff check_ac211aa3058c_25 e
example : tests check_ac211aa3058c_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第三条（节选）　台湾同胞投资者的投资、投资收益和其他合法权益受法律保护，任何组织或者个人不得侵占和损害。
直接禁止行为
-/
def check_e4eaec802e44_3 : Rule := ⟨.direct, "台湾同胞投资者的投资、投资收益和其他合法权益受法律保护，任何组织或者个人", "", "侵占和损害"⟩
theorem rule_e4eaec802e44_3 (e : Evidence) :
    review check_e4eaec802e44_3 e = .conflict ↔ conflictFacts check_e4eaec802e44_3 e :=
  conflict_iff check_e4eaec802e44_3 e
example : tests check_e4eaec802e44_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第二十八条（节选）　台湾同胞投资者的生产经营自主权受法律保护，任何组织或者个人不得非法干预和侵犯。
直接禁止行为
-/
def check_e4eaec802e44_28 : Rule := ⟨.direct, "台湾同胞投资者的生产经营自主权受法律保护，任何组织或者个人", "", "非法干预和侵犯"⟩
theorem rule_e4eaec802e44_28 (e : Evidence) :
    review check_e4eaec802e44_28 e = .conflict ↔ conflictFacts check_e4eaec802e44_28 e :=
  conflict_iff check_e4eaec802e44_28 e
example : tests check_e4eaec802e44_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第三条（节选）　其他任何组织和个人不得使用公证名称、从事公证业务。
直接禁止行为
-/
def check_76c26e2caae5_3 : Rule := ⟨.direct, "其他任何组织和个人", "", "使用公证名称、从事公证业务"⟩
theorem rule_76c26e2caae5_3 (e : Evidence) :
    review check_76c26e2caae5_3 e = .conflict ↔ conflictFacts check_76c26e2caae5_3 e :=
  conflict_iff check_76c26e2caae5_3 e
example : tests check_76c26e2caae5_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第六条（节选）　律师事务所不得为没有取得律师执业证书的人员出具律师身份的有关证明。
直接禁止行为
-/
def check_24e6fb19d3e7_6 : Rule := ⟨.direct, "律师事务所", "", "为没有取得律师执业证书的人员出具律师身份的有关证明"⟩
theorem rule_24e6fb19d3e7_6 (e : Evidence) :
    review check_24e6fb19d3e7_6 e = .conflict ↔ conflictFacts check_24e6fb19d3e7_6 e :=
  conflict_iff check_24e6fb19d3e7_6 e
example : tests check_24e6fb19d3e7_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省关于律师执业的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d99cf0c53
原文节选
第七条（节选）　律师不得以非律师身份从事有偿法律服务。
直接禁止行为
-/
def check_24e6fb19d3e7_7 : Rule := ⟨.direct, "律师", "", "以非律师身份从事有偿法律服务"⟩
theorem rule_24e6fb19d3e7_7 (e : Evidence) :
    review check_24e6fb19d3e7_7 e = .conflict ↔ conflictFacts check_24e6fb19d3e7_7 e :=
  conflict_iff check_24e6fb19d3e7_7 e
example : tests check_24e6fb19d3e7_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第二十条（节选）　农业机械行政主管部门及其所属的农业机械安全监督管理机构不得举办或者参与举办拖拉机驾驶培训学校、驾驶培训班。
直接禁止行为
-/
def check_ad99656251ee_20 : Rule := ⟨.direct, "农业机械行政主管部门及其所属的农业机械安全监督管理机构", "", "举办或者参与举办拖拉机驾驶培训学校、驾驶培训班"⟩
theorem rule_ad99656251ee_20 (e : Evidence) :
    review check_ad99656251ee_20 e = .conflict ↔ conflictFacts check_ad99656251ee_20 e :=
  conflict_iff check_ad99656251ee_20 e
example : tests check_ad99656251ee_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第十条（节选）　农业生态环境保护区内不得建设污染农业生态环境的设施；
直接禁止行为
-/
def check_41386f0ad75b_10 : Rule := ⟨.direct, "农业生态环境保护区内", "", "建设污染农业生态环境的设施"⟩
theorem rule_41386f0ad75b_10 (e : Evidence) :
    review check_41386f0ad75b_10 e = .conflict ↔ conflictFacts check_41386f0ad75b_10 e :=
  conflict_iff check_41386f0ad75b_10 e
example : tests check_41386f0ad75b_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第十五条（节选）　不得露天焚烧或者向水体弃置农作物秸秆。
直接禁止行为
-/
def check_41386f0ad75b_15 : Rule := ⟨.direct, "", "", "露天焚烧或者向水体弃置农作物秸秆"⟩
theorem rule_41386f0ad75b_15 (e : Evidence) :
    review check_41386f0ad75b_15 e = .conflict ↔ conflictFacts check_41386f0ad75b_15 e :=
  conflict_iff check_41386f0ad75b_15 e
example : tests check_41386f0ad75b_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ececb3b0308ca
原文节选
第二十五条（节选）　不得擅自在农业用地上堆放导致污染或者改变土地用途的固体废弃物。
擅自行为限制
-/
def check_41386f0ad75b_25 : Rule := ⟨.unilateral, "", "擅自", "在农业用地上堆放导致污染或者改变土地用途的固体废弃物"⟩
theorem rule_41386f0ad75b_25 (e : Evidence) :
    review check_41386f0ad75b_25 e = .conflict ↔ conflictFacts check_41386f0ad75b_25 e :=
  conflict_iff check_41386f0ad75b_25 e
example : tests check_41386f0ad75b_25 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第十七条（节选）　禁止伪造农业投入品销售记录。
直接禁止行为
-/
def check_a962fe5dc407_17 : Rule := ⟨.direct, "", "", "伪造农业投入品销售记录"⟩
theorem rule_a962fe5dc407_17 (e : Evidence) :
    review check_a962fe5dc407_17 e = .conflict ↔ conflictFacts check_a962fe5dc407_17 e :=
  conflict_iff check_a962fe5dc407_17 e
example : tests check_a962fe5dc407_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第二十九条（节选）　禁止伪造农产品销售记录。
直接禁止行为
-/
def check_a962fe5dc407_29 : Rule := ⟨.direct, "", "", "伪造农产品销售记录"⟩
theorem rule_a962fe5dc407_29 (e : Evidence) :
    review check_a962fe5dc407_29 e = .conflict ↔ conflictFacts check_a962fe5dc407_29 e :=
  conflict_iff check_a962fe5dc407_29 e
example : tests check_a962fe5dc407_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第二十九条（节选）　农业行政主管部门、种子管理机构及其工作人员不得参与和从事种子生产、经营活动；
直接禁止行为
-/
def check_13d312b14424_29 : Rule := ⟨.direct, "农业行政主管部门、种子管理机构及其工作人员", "", "参与和从事种子生产、经营活动"⟩
theorem rule_13d312b14424_29 (e : Evidence) :
    review check_13d312b14424_29 e = .conflict ↔ conflictFacts check_13d312b14424_29 e :=
  conflict_iff check_13d312b14424_29 e
example : tests check_13d312b14424_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第二十四条（节选）　禁止生产与销售国家明令淘汰和假冒伪劣的农村能源产品。
直接禁止行为
-/
def check_4d620c48defe_24 : Rule := ⟨.direct, "", "", "生产与销售国家明令淘汰和假冒伪劣的农村能源产品"⟩
theorem rule_4d620c48defe_24 (e : Evidence) :
    review check_4d620c48defe_24 e = .conflict ↔ conflictFacts check_4d620c48defe_24 e :=
  conflict_iff check_4d620c48defe_24 e
example : tests check_4d620c48defe_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省凌家滩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf3e7c0f22
原文节选
第十二条（节选）　凌家滩遗址保护范围内不得进行与凌家滩遗址保护无关的建设活动。
直接禁止行为
-/
def check_a3468dc7078a_12 : Rule := ⟨.direct, "凌家滩遗址保护范围内", "", "进行与凌家滩遗址保护无关的建设活动"⟩
theorem rule_a3468dc7078a_12 (e : Evidence) :
    review check_a3468dc7078a_12 e = .conflict ↔ conflictFacts check_a3468dc7078a_12 e :=
  conflict_iff check_a3468dc7078a_12 e
example : tests check_a3468dc7078a_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第二十四条（节选）　兼职仲裁员在聘任期间不得担任受聘仲裁委员会受理的劳动人事争议案件的委托代理人。
直接禁止行为
-/
def check_5546a2343297_24 : Rule := ⟨.direct, "兼职仲裁员在聘任期间", "", "担任受聘仲裁委员会受理的劳动人事争议案件的委托代理人"⟩
theorem rule_5546a2343297_24 (e : Evidence) :
    review check_5546a2343297_24 e = .conflict ↔ conflictFacts check_5546a2343297_24 e :=
  conflict_iff check_5546a2343297_24 e
example : tests check_5546a2343297_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第四十九条（节选）　用人单位被罚的款项应在自有资金中列支，不得摊入生产成本。
直接禁止行为
-/
def check_4c8391f57392_49 : Rule := ⟨.direct, "用人单位被罚的款项应在自有资金中列支，", "", "摊入生产成本"⟩
theorem rule_4c8391f57392_49 (e : Evidence) :
    review check_4c8391f57392_49 e = .conflict ↔ conflictFacts check_4c8391f57392_49 e :=
  conflict_iff check_4c8391f57392_49 e
example : tests check_4c8391f57392_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第四条（节选）　华侨捐赠的财产受法律保护，任何单位和个人不得侵占、挪用、毁坏。
直接禁止行为
-/
def check_0cd88a91fe5b_4 : Rule := ⟨.direct, "华侨捐赠的财产受法律保护，任何单位和个人", "", "侵占、挪用、毁坏"⟩
theorem rule_0cd88a91fe5b_4 (e : Evidence) :
    review check_0cd88a91fe5b_4 e = .conflict ↔ conflictFacts check_0cd88a91fe5b_4 e :=
  conflict_iff check_0cd88a91fe5b_4 e
example : tests check_0cd88a91fe5b_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第十一条（节选）　经营者不得利用广告贬低其他经营者的商品。
直接禁止行为
-/
def check_9dac0ab1fb2e_11 : Rule := ⟨.direct, "经营者", "", "利用广告贬低其他经营者的商品"⟩
theorem rule_9dac0ab1fb2e_11 (e : Evidence) :
    review check_9dac0ab1fb2e_11 e = .conflict ↔ conflictFacts check_9dac0ab1fb2e_11 e :=
  conflict_iff check_9dac0ab1fb2e_11 e
example : tests check_9dac0ab1fb2e_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第十三条（节选）　经营者销售商品不得违背消费者的意愿搭售商品或者附加其他不合理的条件。
直接禁止行为
-/
def check_9dac0ab1fb2e_13 : Rule := ⟨.direct, "经营者销售商品", "", "违背消费者的意愿搭售商品或者附加其他不合理的条件"⟩
theorem rule_9dac0ab1fb2e_13 (e : Evidence) :
    review check_9dac0ab1fb2e_13 e = .conflict ↔ conflictFacts check_9dac0ab1fb2e_13 e :=
  conflict_iff check_9dac0ab1fb2e_13 e
example : tests check_9dac0ab1fb2e_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第十六条（节选）　经营者不得采用财物、旅游度假及其他手段进行贿赂以销售或者购买商品。
直接禁止行为
-/
def check_9dac0ab1fb2e_16 : Rule := ⟨.direct, "经营者", "", "采用财物、旅游度假及其他手段进行贿赂以销售或者购买商品"⟩
theorem rule_9dac0ab1fb2e_16 (e : Evidence) :
    review check_9dac0ab1fb2e_16 e = .conflict ↔ conflictFacts check_9dac0ab1fb2e_16 e :=
  conflict_iff check_9dac0ab1fb2e_16 e
example : tests check_9dac0ab1fb2e_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第二十二条（节选）　自然资源部门对新建、改建、扩建粘土砖生产项目不得办理土地使用权证和采矿许可证。
直接禁止行为
-/
def check_f331111242ed_22 : Rule := ⟨.direct, "自然资源部门对新建、改建、扩建粘土砖生产项目", "", "办理土地使用权证和采矿许可证"⟩
theorem rule_f331111242ed_22 (e : Evidence) :
    review check_f331111242ed_22 e = .conflict ↔ conflictFacts check_f331111242ed_22 e :=
  conflict_iff check_f331111242ed_22 e
example : tests check_f331111242ed_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第二十四条（节选）　设计单位对建筑工程不得设计使用实心粘土砖；
直接禁止行为
-/
def check_f331111242ed_24 : Rule := ⟨.direct, "设计单位对建筑工程", "", "设计使用实心粘土砖"⟩
theorem rule_f331111242ed_24 (e : Evidence) :
    review check_f331111242ed_24 e = .conflict ↔ conflictFacts check_f331111242ed_24 e :=
  conflict_iff check_f331111242ed_24 e
example : tests check_f331111242ed_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第三十八条（节选）　未列入名册管理的司法鉴定机构和司法鉴定人，不得从事司法鉴定业务。
直接禁止行为
-/
def check_f750bbe7913a_38 : Rule := ⟨.direct, "未列入名册管理的司法鉴定机构和司法鉴定人，", "", "从事司法鉴定业务"⟩
theorem rule_f750bbe7913a_38 (e : Evidence) :
    review check_f750bbe7913a_38 e = .conflict ↔ conflictFacts check_f750bbe7913a_38 e :=
  conflict_iff check_f750bbe7913a_38 e
example : tests check_f750bbe7913a_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第四十七条（节选）　与调查的问题有利害关系的常务委员会组成人员和其他人员不得参加调查委员会。
直接禁止行为
-/
def check_4c700194e7f5_47 : Rule := ⟨.direct, "与调查的问题有利害关系的常务委员会组成人员和其他人员", "", "参加调查委员会"⟩
theorem rule_4c700194e7f5_47 (e : Evidence) :
    review check_4c700194e7f5_47 e = .conflict ↔ conflictFacts check_4c700194e7f5_47 e :=
  conflict_iff check_4c700194e7f5_47 e
example : tests check_4c700194e7f5_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第三十条（节选）　公民参加各级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_8238333422ae_30 : Rule := ⟨.direct, "公民参加各级人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_8238333422ae_30 (e : Evidence) :
    review check_8238333422ae_30 e = .conflict ↔ conflictFacts check_8238333422ae_30 e :=
  conflict_iff check_8238333422ae_30 e
example : tests check_8238333422ae_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第三十九条（节选）　代表候选人及其近亲属不得担任监票人、计票人。
直接禁止行为
-/
def check_8238333422ae_39 : Rule := ⟨.direct, "代表候选人及其近亲属", "", "担任监票人、计票人"⟩
theorem rule_8238333422ae_39 (e : Evidence) :
    review check_8238333422ae_39 e = .conflict ↔ conflictFacts check_8238333422ae_39 e :=
  conflict_iff check_8238333422ae_39 e
example : tests check_8238333422ae_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第三十五条（节选）　土地权属争议处理期间，任何一方不得改变土地的现状和破坏其附着物。
直接禁止行为
-/
def check_a790cf29f769_35 : Rule := ⟨.direct, "土地权属争议处理期间，任何一方", "", "改变土地的现状和破坏其附着物"⟩
theorem rule_a790cf29f769_35 (e : Evidence) :
    review check_a790cf29f769_35 e = .conflict ↔ conflictFacts check_a790cf29f769_35 e :=
  conflict_iff check_a790cf29f769_35 e
example : tests check_a790cf29f769_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc46081b14
原文节选
第十五条（节选）　禁止以有偿方式确定城市公共汽车客运经营权。
直接禁止行为
-/
def check_6a7ae0dcc4db_15 : Rule := ⟨.direct, "", "", "以有偿方式确定城市公共汽车客运经营权"⟩
theorem rule_6a7ae0dcc4db_15 (e : Evidence) :
    review check_6a7ae0dcc4db_15 e = .conflict ↔ conflictFacts check_6a7ae0dcc4db_15 e :=
  conflict_iff check_6a7ae0dcc4db_15 e
example : tests check_6a7ae0dcc4db_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第十二条（节选）　禁止堆放、吊挂有碍市容的物品。
直接禁止行为
-/
def check_1c86b9f9bc44_12 : Rule := ⟨.direct, "", "", "堆放、吊挂有碍市容的物品"⟩
theorem rule_1c86b9f9bc44_12 (e : Evidence) :
    review check_1c86b9f9bc44_12 e = .conflict ↔ conflictFacts check_1c86b9f9bc44_12 e :=
  conflict_iff check_1c86b9f9bc44_12 e
example : tests check_1c86b9f9bc44_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a50308b5d1269
原文节选
第三十二条（节选）　城市环境卫生专业规划中确定的环境卫生设施用地，任何单位和个人不得占用或者改变其使用性质。
直接禁止行为
-/
def check_1c86b9f9bc44_32 : Rule := ⟨.direct, "城市环境卫生专业规划中确定的环境卫生设施用地，任何单位和个人", "", "占用或者改变其使用性质"⟩
theorem rule_1c86b9f9bc44_32 (e : Evidence) :
    review check_1c86b9f9bc44_32 e = .conflict ↔ conflictFacts check_1c86b9f9bc44_32 e :=
  conflict_iff check_1c86b9f9bc44_32 e
example : tests check_1c86b9f9bc44_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第六条（节选）　禁止非法交易房地产。
直接禁止行为
-/
def check_3134aba95732_6 : Rule := ⟨.direct, "", "", "非法交易房地产"⟩
theorem rule_3134aba95732_6 (e : Evidence) :
    review check_3134aba95732_6 e = .conflict ↔ conflictFacts check_3134aba95732_6 e :=
  conflict_iff check_3134aba95732_6 e
example : tests check_3134aba95732_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第十八条（节选）　预售当事人不得自行变更商品房预售合同或发票上的姓名或名称。
直接禁止行为
-/
def check_3134aba95732_18 : Rule := ⟨.direct, "预售当事人", "", "自行变更商品房预售合同或发票上的姓名或名称"⟩
theorem rule_3134aba95732_18 (e : Evidence) :
    review check_3134aba95732_18 e = .conflict ↔ conflictFacts check_3134aba95732_18 e :=
  conflict_iff check_3134aba95732_18 e
example : tests check_3134aba95732_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第十三条（节选）　禁止无证或者超越资质证书规定的经营范围承担城镇供水工程的勘察、设计、施工、监理任务。
直接禁止行为
-/
def check_d8df6690cc69_13 : Rule := ⟨.direct, "", "", "无证或者超越资质证书规定的经营范围承担城镇供水工程的勘察、设计、施工、监理任务"⟩
theorem rule_d8df6690cc69_13 (e : Evidence) :
    review check_d8df6690cc69_13 e = .conflict ↔ conflictFacts check_d8df6690cc69_13 e :=
  conflict_iff check_d8df6690cc69_13 e
example : tests check_d8df6690cc69_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第二十二条（节选）　禁止在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目；
直接禁止行为
-/
def check_d8df6690cc69_22 : Rule := ⟨.direct, "", "", "在饮用水水源一级保护区内新建、改建、扩建与供水设施和保护水源无关的建设项目"⟩
theorem rule_d8df6690cc69_22 (e : Evidence) :
    review check_d8df6690cc69_22 e = .conflict ↔ conflictFacts check_d8df6690cc69_22 e :=
  conflict_iff check_d8df6690cc69_22 e
example : tests check_d8df6690cc69_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第二十四条（节选）　禁止在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目；
直接禁止行为
-/
def check_d8df6690cc69_24 : Rule := ⟨.direct, "", "", "在饮用水水源准保护区内新建、扩建对水体污染严重的建设项目"⟩
theorem rule_d8df6690cc69_24 (e : Evidence) :
    review check_d8df6690cc69_24 e = .conflict ↔ conflictFacts check_d8df6690cc69_24 e :=
  conflict_iff check_d8df6690cc69_24 e
example : tests check_d8df6690cc69_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第四十七条（节选）　禁止产生或者使用有毒有害物质的单位将其生产用水管网系统与城镇公共供水管网系统直接连接。
直接禁止行为
-/
def check_d8df6690cc69_47 : Rule := ⟨.direct, "", "", "产生或者使用有毒有害物质的单位将其生产用水管网系统与城镇公共供水管网系统直接连接"⟩
theorem rule_d8df6690cc69_47 (e : Evidence) :
    review check_d8df6690cc69_47 e = .conflict ↔ conflictFacts check_d8df6690cc69_47 e :=
  conflict_iff check_d8df6690cc69_47 e
example : tests check_d8df6690cc69_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第二十二条（节选）　禁止个人从事管道燃气经营活动。
直接禁止行为
-/
def check_5a97323663a8_22 : Rule := ⟨.direct, "", "", "个人从事管道燃气经营活动"⟩
theorem rule_5a97323663a8_22 (e : Evidence) :
    review check_5a97323663a8_22 e = .conflict ↔ conflictFacts check_5a97323663a8_22 e :=
  conflict_iff check_5a97323663a8_22 e
example : tests check_5a97323663a8_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第十三条（节选）　划定基本农田保护区时不得擅自改变原承包者的承包经营权。
擅自行为限制
-/
def check_65c0a827f5db_13 : Rule := ⟨.unilateral, "划定基本农田保护区时", "擅自", "改变原承包者的承包经营权"⟩
theorem rule_65c0a827f5db_13 (e : Evidence) :
    review check_65c0a827f5db_13 e = .conflict ↔ conflictFacts check_65c0a827f5db_13 e :=
  conflict_iff check_65c0a827f5db_13 e
example : tests check_65c0a827f5db_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第十六条（节选）　在基本农田保护区内不得设立非农业开发区和工业小区。
直接禁止行为
-/
def check_65c0a827f5db_16 : Rule := ⟨.direct, "在基本农田保护区内", "", "设立非农业开发区和工业小区"⟩
theorem rule_65c0a827f5db_16 (e : Evidence) :
    review check_65c0a827f5db_16 e = .conflict ↔ conflictFacts check_65c0a827f5db_16 e :=
  conflict_iff check_65c0a827f5db_16 e
example : tests check_65c0a827f5db_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第二十二条（节选）　收取的土地闲置费用于开发新耕地，不得挪作他用。
直接禁止行为
-/
def check_65c0a827f5db_22 : Rule := ⟨.direct, "收取的土地闲置费用于开发新耕地，", "", "挪作他用"⟩
theorem rule_65c0a827f5db_22 (e : Evidence) :
    review check_65c0a827f5db_22 e = .conflict ↔ conflictFacts check_65c0a827f5db_22 e :=
  conflict_iff check_65c0a827f5db_22 e
example : tests check_65c0a827f5db_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第二十条（节选）　幼儿园及其工作人员不得擅自为幼儿群体性服用药品。
擅自行为限制
-/
def check_4a2203e96636_20 : Rule := ⟨.unilateral, "幼儿园及其工作人员", "擅自", "为幼儿群体性服用药品"⟩
theorem rule_4a2203e96636_20 (e : Evidence) :
    review check_4a2203e96636_20 e = .conflict ↔ conflictFacts check_4a2203e96636_20 e :=
  conflict_iff check_4a2203e96636_20 e
example : tests check_4a2203e96636_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第二十四条（节选）　幼儿园不得组织幼儿参加礼仪性、商业性活动。
直接禁止行为
-/
def check_4a2203e96636_24 : Rule := ⟨.direct, "幼儿园", "", "组织幼儿参加礼仪性、商业性活动"⟩
theorem rule_4a2203e96636_24 (e : Evidence) :
    review check_4a2203e96636_24 e = .conflict ↔ conflictFacts check_4a2203e96636_24 e :=
  conflict_iff check_4a2203e96636_24 e
example : tests check_4a2203e96636_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第二十五条（节选）　幼儿园在正常开园时间以内，不得举办任何形式的特色班、兴趣班、实验班。
直接禁止行为
-/
def check_4a2203e96636_25 : Rule := ⟨.direct, "幼儿园在正常开园时间以内，", "", "举办任何形式的特色班、兴趣班、实验班"⟩
theorem rule_4a2203e96636_25 (e : Evidence) :
    review check_4a2203e96636_25 e = .conflict ↔ conflictFacts check_4a2203e96636_25 e :=
  conflict_iff check_4a2203e96636_25 e
example : tests check_4a2203e96636_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4bd616f5
原文节选
第四十二条（节选）　禁止在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所。
直接禁止行为
-/
def check_761811f510b9_42 : Rule := ⟨.direct, "", "", "在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所"⟩
theorem rule_761811f510b9_42 (e : Evidence) :
    review check_761811f510b9_42 e = .conflict ↔ conflictFacts check_761811f510b9_42 e :=
  conflict_iff check_761811f510b9_42 e
example : tests check_761811f510b9_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第六条（节选）　农村土地承包及承包合同的管理工作经费列入同级财政预算，不得向农民收取。
直接禁止行为
-/
def check_f13257741bc5_6 : Rule := ⟨.direct, "农村土地承包及承包合同的管理工作经费列入同级财政预算，", "", "向农民收取"⟩
theorem rule_f13257741bc5_6 (e : Evidence) :
    review check_f13257741bc5_6 e = .conflict ↔ conflictFacts check_f13257741bc5_6 e :=
  conflict_iff check_f13257741bc5_6 e
example : tests check_f13257741bc5_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第二十一条（节选）　承包方依法取得的土地承包经营权受法律保护，任何单位和个人不得侵犯承包方依法使用承包地、自主组织生产经营、处置产品和取得承包收益的权利。
直接禁止行为
-/
def check_f13257741bc5_21 : Rule := ⟨.direct, "承包方依法取得的土地承包经营权受法律保护，任何单位和个人", "", "侵犯承包方依法使用承包地、自主组织生产经营、处置产品和取得承包收益的权利"⟩
theorem rule_f13257741bc5_21 (e : Evidence) :
    review check_f13257741bc5_21 e = .conflict ↔ conflictFacts check_f13257741bc5_21 e :=
  conflict_iff check_f13257741bc5_21 e
example : tests check_f13257741bc5_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第二十四条（节选）　承包期内，发包方不得调整承包地。
直接禁止行为
-/
def check_f13257741bc5_24 : Rule := ⟨.direct, "承包期内，发包方", "", "调整承包地"⟩
theorem rule_f13257741bc5_24 (e : Evidence) :
    review check_f13257741bc5_24 e = .conflict ↔ conflictFacts check_f13257741bc5_24 e :=
  conflict_iff check_f13257741bc5_24 e
example : tests check_f13257741bc5_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第十条（节选）　具有管理公共事务职能的单位不得加入农民专业合作社。
直接禁止行为
-/
def check_df2309c455d7_10 : Rule := ⟨.direct, "具有管理公共事务职能的单位", "", "加入农民专业合作社"⟩
theorem rule_df2309c455d7_10 (e : Evidence) :
    review check_df2309c455d7_10 e = .conflict ↔ conflictFacts check_df2309c455d7_10 e :=
  conflict_iff check_df2309c455d7_10 e
example : tests check_df2309c455d7_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第二十四条（节选）　禁止向生活垃圾收集设施、建筑垃圾消纳设施和场所投放工业固体废物。
直接禁止行为
-/
def check_0f9032ecef29_24 : Rule := ⟨.direct, "", "", "向生活垃圾收集设施、建筑垃圾消纳设施和场所投放工业固体废物"⟩
theorem rule_0f9032ecef29_24 (e : Evidence) :
    review check_0f9032ecef29_24 e = .conflict ↔ conflictFacts check_0f9032ecef29_24 e :=
  conflict_iff check_0f9032ecef29_24 e
example : tests check_0f9032ecef29_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第三十条（节选）　任何单位和个人不得在铁路公路沿线、耕地、山谷、水库、河塘沟渠、林地等违规堆放或者填埋生活垃圾；
直接禁止行为
-/
def check_0f9032ecef29_30 : Rule := ⟨.direct, "任何单位和个人", "", "在铁路公路沿线、耕地、山谷、水库、河塘沟渠、林地等违规堆放或者填埋生活垃圾"⟩
theorem rule_0f9032ecef29_30 (e : Evidence) :
    review check_0f9032ecef29_30 e = .conflict ↔ conflictFacts check_0f9032ecef29_30 e :=
  conflict_iff check_0f9032ecef29_30 e
example : tests check_0f9032ecef29_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第四十二条（节选）　禁止未依法取得资格的单位和个人从事废弃电器电子产品拆解经营活动。
直接禁止行为
-/
def check_0f9032ecef29_42 : Rule := ⟨.direct, "", "", "未依法取得资格的单位和个人从事废弃电器电子产品拆解经营活动"⟩
theorem rule_0f9032ecef29_42 (e : Evidence) :
    review check_0f9032ecef29_42 e = .conflict ↔ conflictFacts check_0f9032ecef29_42 e :=
  conflict_iff check_0f9032ecef29_42 e
example : tests check_0f9032ecef29_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第四十四条（节选）　禁止将废弃机动车辆、船舶交由不符合国家和省有关规定的单位或者个人拆解。
直接禁止行为
-/
def check_0f9032ecef29_44 : Rule := ⟨.direct, "", "", "将废弃机动车辆、船舶交由不符合国家和省有关规定的单位或者个人拆解"⟩
theorem rule_0f9032ecef29_44 (e : Evidence) :
    review check_0f9032ecef29_44 e = .conflict ↔ conflictFacts check_0f9032ecef29_44 e :=
  conflict_iff check_0f9032ecef29_44 e
example : tests check_0f9032ecef29_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第四十九条（节选）　不得擅自倾倒、堆放。
擅自行为限制
-/
def check_0f9032ecef29_49 : Rule := ⟨.unilateral, "", "擅自", "倾倒、堆放"⟩
theorem rule_0f9032ecef29_49 (e : Evidence) :
    review check_0f9032ecef29_49 e = .conflict ↔ conflictFacts check_0f9032ecef29_49 e :=
  conflict_iff check_0f9032ecef29_49 e
example : tests check_0f9032ecef29_49 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第二十七条（节选）　从事土壤污染状况调查和土壤污染风险评估报告编制的单位，不得参与同一地块的风险管控、修复项目施工；
直接禁止行为
-/
def check_f81f171ae96c_27 : Rule := ⟨.direct, "从事土壤污染状况调查和土壤污染风险评估报告编制的单位，", "", "参与同一地块的风险管控、修复项目施工"⟩
theorem rule_f81f171ae96c_27 (e : Evidence) :
    review check_f81f171ae96c_27 e = .conflict ↔ conflictFacts check_f81f171ae96c_27 e :=
  conflict_iff check_f81f171ae96c_27 e
example : tests check_f81f171ae96c_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172ca512f300ab2
原文节选
第二十三条（节选）　居民委员会管理本居民委员会的财产，任何单位和个人不得侵占和挪用。
直接禁止行为
-/
def check_207c37535c43_23 : Rule := ⟨.direct, "居民委员会管理本居民委员会的财产，任何单位和个人", "", "侵占和挪用"⟩
theorem rule_207c37535c43_23 (e : Evidence) :
    review check_207c37535c43_23 e = .conflict ↔ conflictFacts check_207c37535c43_23 e :=
  conflict_iff check_207c37535c43_23 e
example : tests check_207c37535c43_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第三十三条（节选）　禁止以殴打、捆绑、残害、限制人身自由以及经常性谩骂、恐吓等方式对妇女实施家庭暴力。
直接禁止行为
-/
def check_a8e4bc7c704c_33 : Rule := ⟨.direct, "", "", "以殴打、捆绑、残害、限制人身自由以及经常性谩骂、恐吓等方式对妇女实施家庭暴力"⟩
theorem rule_a8e4bc7c704c_33 (e : Evidence) :
    review check_a8e4bc7c704c_33 e = .conflict ↔ conflictFacts check_a8e4bc7c704c_33 e :=
  conflict_iff check_a8e4bc7c704c_33 e
example : tests check_a8e4bc7c704c_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第六条（节选）　各级工会委员会由会员大会或者会员代表大会民主选举产生，任何组织不得直接委派。
直接禁止行为
-/
def check_62a0a78be093_6 : Rule := ⟨.direct, "各级工会委员会由会员大会或者会员代表大会民主选举产生，任何组织", "", "直接委派"⟩
theorem rule_62a0a78be093_6 (e : Evidence) :
    review check_62a0a78be093_6 e = .conflict ↔ conflictFacts check_62a0a78be093_6 e :=
  conflict_iff check_62a0a78be093_6 e
example : tests check_62a0a78be093_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第十条（节选）　开展定向募捐，不得采取或者变相采取公开募捐的方式。
直接禁止行为
-/
def check_60c3ae8f77e9_10 : Rule := ⟨.direct, "开展定向募捐，", "", "采取或者变相采取公开募捐的方式"⟩
theorem rule_60c3ae8f77e9_10 (e : Evidence) :
    review check_60c3ae8f77e9_10 e = .conflict ↔ conflictFacts check_60c3ae8f77e9_10 e :=
  conflict_iff check_60c3ae8f77e9_10 e
example : tests check_60c3ae8f77e9_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第十三条（节选）　接受委托编制标底的单位及其人员不得参与编制与该招标项目有关的投标文件。
直接禁止行为
-/
def check_a387c888d0f2_13 : Rule := ⟨.direct, "接受委托编制标底的单位及其人员", "", "参与编制与该招标项目有关的投标文件"⟩
theorem rule_a387c888d0f2_13 (e : Evidence) :
    review check_a387c888d0f2_13 e = .conflict ↔ conflictFacts check_a387c888d0f2_13 e :=
  conflict_iff check_a387c888d0f2_13 e
example : tests check_a387c888d0f2_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4d0f205a7
原文节选
第十七条（节选）　招标投标交易市场与政府部门及其所属机构、招标代理机构不得存在隶属关系或者其他利益关系。
直接禁止行为
-/
def check_a387c888d0f2_17 : Rule := ⟨.direct, "招标投标交易市场与政府部门及其所属机构、招标代理机构", "", "存在隶属关系或者其他利益关系"⟩
theorem rule_a387c888d0f2_17 (e : Evidence) :
    review check_a387c888d0f2_17 e = .conflict ↔ conflictFacts check_a387c888d0f2_17 e :=
  conflict_iff check_a387c888d0f2_17 e
example : tests check_a387c888d0f2_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国标准化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941aef65507604
原文节选
第十七条（节选）　不符合强制性标准的产品、服务，不得生产、销售、进口或者提供。
直接禁止行为
-/
def check_bf4738d333a2_17 : Rule := ⟨.direct, "不符合强制性标准的产品、服务，", "", "生产、销售、进口或者提供"⟩
theorem rule_bf4738d333a2_17 (e : Evidence) :
    review check_bf4738d333a2_17 e = .conflict ↔ conflictFacts check_bf4738d333a2_17 e :=
  conflict_iff check_bf4738d333a2_17 e
example : tests check_bf4738d333a2_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第二十二条（节选）　任何内设机构和个人不得拒绝归档或者据为己有。
直接禁止行为
-/
def check_2e0a6486a30a_22 : Rule := ⟨.direct, "任何内设机构和个人", "", "拒绝归档或者据为己有"⟩
theorem rule_2e0a6486a30a_22 (e : Evidence) :
    review check_2e0a6486a30a_22 e = .conflict ↔ conflictFacts check_2e0a6486a30a_22 e :=
  conflict_iff check_2e0a6486a30a_22 e
example : tests check_2e0a6486a30a_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第十四条（节选）　禁止采伐石山裸露地和江河两岸、水库周围的陡坡地以及容易发生崩塌、滑坡等地质灾害地的林木。
直接禁止行为
-/
def check_772ad1cc7705_14 : Rule := ⟨.direct, "", "", "采伐石山裸露地和江河两岸、水库周围的陡坡地以及容易发生崩塌、滑坡等地质灾害地的林木"⟩
theorem rule_772ad1cc7705_14 (e : Evidence) :
    review check_772ad1cc7705_14 e = .conflict ↔ conflictFacts check_772ad1cc7705_14 e :=
  conflict_iff check_772ad1cc7705_14 e
example : tests check_772ad1cc7705_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcebfb4a326b
原文节选
第二十三条（节选）　严禁任何单位和个人采用技术手段对胎儿做性别鉴定。
直接禁止行为
-/
def check_69b69d4a2061_23 : Rule := ⟨.direct, "", "", "任何单位和个人采用技术手段对胎儿做性别鉴定"⟩
theorem rule_69b69d4a2061_23 (e : Evidence) :
    review check_69b69d4a2061_23 e = .conflict ↔ conflictFacts check_69b69d4a2061_23 e :=
  conflict_iff check_69b69d4a2061_23 e
example : tests check_69b69d4a2061_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fadfdf732a
原文节选
第十八条（节选）　在水土流失重点预防区和重点治理区、城市规划区范围内，禁止新建破坏植被、损坏地貌等可能造成水土流失的露天采矿生产建设项目。
直接禁止行为
-/
def check_7613982e552a_18 : Rule := ⟨.direct, "在水土流失重点预防区和重点治理区、城市规划区范围内，", "", "新建破坏植被、损坏地貌等可能造成水土流失的露天采矿生产建设项目"⟩
theorem rule_7613982e552a_18 (e : Evidence) :
    review check_7613982e552a_18 e = .conflict ↔ conflictFacts check_7613982e552a_18 e :=
  conflict_iff check_7613982e552a_18 e
example : tests check_7613982e552a_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第十四条（节选）　任何单位和个人引水、截（蓄）水、排水，不得损害公共利益和他人的合法权益。
直接禁止行为
-/
def check_d947b7882b46_14 : Rule := ⟨.direct, "任何单位和个人引水、截（蓄）水、排水，", "", "损害公共利益和他人的合法权益"⟩
theorem rule_d947b7882b46_14 (e : Evidence) :
    review check_d947b7882b46_14 e = .conflict ↔ conflictFacts check_d947b7882b46_14 e :=
  conflict_iff check_d947b7882b46_14 e
example : tests check_d947b7882b46_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第三十一条（节选）　在城市公共供水管网覆盖的区域内，禁止新建地下水取水井用于餐饮、浴池、洗车等服务业和水空调、小区和单位集中供水等。
直接禁止行为
-/
def check_d947b7882b46_31 : Rule := ⟨.direct, "在城市公共供水管网覆盖的区域内，", "", "新建地下水取水井用于餐饮、浴池、洗车等服务业和水空调、小区和单位集中供水等"⟩
theorem rule_d947b7882b46_31 (e : Evidence) :
    review check_d947b7882b46_31 e = .conflict ↔ conflictFacts check_d947b7882b46_31 e :=
  conflict_iff check_d947b7882b46_31 e
example : tests check_d947b7882b46_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第三十三条（节选）　禁止任何单位和个人伪造、涂改、冒用取水许可证。
直接禁止行为
-/
def check_d947b7882b46_33 : Rule := ⟨.direct, "", "", "任何单位和个人伪造、涂改、冒用取水许可证"⟩
theorem rule_d947b7882b46_33 (e : Evidence) :
    review check_d947b7882b46_33 e = .conflict ↔ conflictFacts check_d947b7882b46_33 e :=
  conflict_iff check_d947b7882b46_33 e
example : tests check_d947b7882b46_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第十三条（节选）　烟草专卖批发企业不得向无烟草专卖零售许可证的单位或者个人提供烟草制品。
直接禁止行为
-/
def check_88171c16cdfe_13 : Rule := ⟨.direct, "烟草专卖批发企业", "", "向无烟草专卖零售许可证的单位或者个人提供烟草制品"⟩
theorem rule_88171c16cdfe_13 (e : Evidence) :
    review check_88171c16cdfe_13 e = .conflict ↔ conflictFacts check_88171c16cdfe_13 e :=
  conflict_iff check_88171c16cdfe_13 e
example : tests check_88171c16cdfe_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第十九条（节选）　禁止在广播电台、电视台、报刊播放、刊登烟草广告。
直接禁止行为
-/
def check_88171c16cdfe_19 : Rule := ⟨.direct, "", "", "在广播电台、电视台、报刊播放、刊登烟草广告"⟩
theorem rule_88171c16cdfe_19 (e : Evidence) :
    review check_88171c16cdfe_19 e = .conflict ↔ conflictFacts check_88171c16cdfe_19 e :=
  conflict_iff check_88171c16cdfe_19 e
example : tests check_88171c16cdfe_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d156c7c8d
原文节选
第二十八条（节选）　矿山企业不得录用童工；
直接禁止行为
-/
def check_f641ea2e23fc_28 : Rule := ⟨.direct, "矿山企业", "", "录用童工"⟩
theorem rule_f641ea2e23fc_28 (e : Evidence) :
    review check_f641ea2e23fc_28 e = .conflict ↔ conflictFacts check_f641ea2e23fc_28 e :=
  conflict_iff check_f641ea2e23fc_28 e
example : tests check_f641ea2e23fc_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第十一条（节选）　赡养人不得违背老年人意愿将老年人与其配偶分开生活。
直接禁止行为
-/
def check_c7d8836680aa_11 : Rule := ⟨.direct, "赡养人", "", "违背老年人意愿将老年人与其配偶分开生活"⟩
theorem rule_c7d8836680aa_11 (e : Evidence) :
    review check_c7d8836680aa_11 e = .conflict ↔ conflictFacts check_c7d8836680aa_11 e :=
  conflict_iff check_c7d8836680aa_11 e
example : tests check_c7d8836680aa_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第十二条（节选）　赡养协议的内容不得违反法律、法规的规定和老年人的意愿。
直接禁止行为
-/
def check_c7d8836680aa_12 : Rule := ⟨.direct, "赡养协议的内容", "", "违反法律、法规的规定和老年人的意愿"⟩
theorem rule_c7d8836680aa_12 (e : Evidence) :
    review check_c7d8836680aa_12 e = .conflict ↔ conflictFacts check_c7d8836680aa_12 e :=
  conflict_iff check_c7d8836680aa_12 e
example : tests check_c7d8836680aa_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第十三条（节选）　子女或者其他亲属不得干涉老年人离婚、再婚及婚后的生活。
直接禁止行为
-/
def check_c7d8836680aa_13 : Rule := ⟨.direct, "子女或者其他亲属", "", "干涉老年人离婚、再婚及婚后的生活"⟩
theorem rule_c7d8836680aa_13 (e : Evidence) :
    review check_c7d8836680aa_13 e = .conflict ↔ conflictFacts check_c7d8836680aa_13 e :=
  conflict_iff check_c7d8836680aa_13 e
example : tests check_c7d8836680aa_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第四十一条（节选）　机动车驾驶人不得疲劳驾驶机动车。
直接禁止行为
-/
def check_aef7a980b8d3_41 : Rule := ⟨.direct, "机动车驾驶人", "", "疲劳驾驶机动车"⟩
theorem rule_aef7a980b8d3_41 (e : Evidence) :
    review check_aef7a980b8d3_41 e = .conflict ↔ conflictFacts check_aef7a980b8d3_41 e :=
  conflict_iff check_aef7a980b8d3_41 e
example : tests check_aef7a980b8d3_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第十六条（节选）　在河道、湖泊、水库内开发旅游项目，不得影响河道、湖泊、水库的防洪安全。
直接禁止行为
-/
def check_e15fc4cfeab0_16 : Rule := ⟨.direct, "在河道、湖泊、水库内开发旅游项目，", "", "影响河道、湖泊、水库的防洪安全"⟩
theorem rule_e15fc4cfeab0_16 (e : Evidence) :
    review check_e15fc4cfeab0_16 e = .conflict ↔ conflictFacts check_e15fc4cfeab0_16 e :=
  conflict_iff check_e15fc4cfeab0_16 e
example : tests check_e15fc4cfeab0_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第三十四条（节选）　上游地区不得擅自增大泄流量；
擅自行为限制
-/
def check_e15fc4cfeab0_34 : Rule := ⟨.unilateral, "上游地区", "擅自", "增大泄流量"⟩
theorem rule_e15fc4cfeab0_34 (e : Evidence) :
    review check_e15fc4cfeab0_34 e = .conflict ↔ conflictFacts check_e15fc4cfeab0_34 e :=
  conflict_iff check_e15fc4cfeab0_34 e
example : tests check_e15fc4cfeab0_34 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第三十七条（节选）　新建、改建、扩建建设工程，不得影响城市排水与污水处理设施安全。
直接禁止行为
-/
def check_e721475e534e_37 : Rule := ⟨.direct, "新建、改建、扩建建设工程，", "", "影响城市排水与污水处理设施安全"⟩
theorem rule_e721475e534e_37 (e : Evidence) :
    review check_e721475e534e_37 e = .conflict ↔ conflictFacts check_e721475e534e_37 e :=
  conflict_iff check_e721475e534e_37 e
example : tests check_e721475e534e_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第八条（节选）　广播电台、电视台不得出租、转让播出时段。
直接禁止行为
-/
def check_a6fb4b4326b4_8 : Rule := ⟨.direct, "广播电台、电视台", "", "出租、转让播出时段"⟩
theorem rule_a6fb4b4326b4_8 (e : Evidence) :
    review check_a6fb4b4326b4_8 e = .conflict ↔ conflictFacts check_a6fb4b4326b4_8 e :=
  conflict_iff check_a6fb4b4326b4_8 e
example : tests check_a6fb4b4326b4_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第十三条（节选）　经核准使用的频率、频段不得出租、转让。
直接禁止行为
-/
def check_a6fb4b4326b4_13 : Rule := ⟨.direct, "经核准使用的频率、频段", "", "出租、转让"⟩
theorem rule_a6fb4b4326b4_13 (e : Evidence) :
    review check_a6fb4b4326b4_13 e = .conflict ↔ conflictFacts check_a6fb4b4326b4_13 e :=
  conflict_iff check_a6fb4b4326b4_13 e
example : tests check_a6fb4b4326b4_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第二十条（节选）　禁止播放虚假新闻和有偿新闻。
直接禁止行为
-/
def check_a6fb4b4326b4_20 : Rule := ⟨.direct, "", "", "播放虚假新闻和有偿新闻"⟩
theorem rule_a6fb4b4326b4_20 (e : Evidence) :
    review check_a6fb4b4326b4_20 e = .conflict ↔ conflictFacts check_a6fb4b4326b4_20 e :=
  conflict_iff check_a6fb4b4326b4_20 e
example : tests check_a6fb4b4326b4_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第十条（节选）　禁止伪造、涂改、买卖、借用资质等级证书。
直接禁止行为
-/
def check_7e4076edc1b0_10 : Rule := ⟨.direct, "", "", "伪造、涂改、买卖、借用资质等级证书"⟩
theorem rule_7e4076edc1b0_10 (e : Evidence) :
    review check_7e4076edc1b0_10 e = .conflict ↔ conflictFacts check_7e4076edc1b0_10 e :=
  conflict_iff check_7e4076edc1b0_10 e
example : tests check_7e4076edc1b0_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第二十三条（节选）　禁止承包单位将工程分包给不具备相应资质条件的单位。
直接禁止行为
-/
def check_7e4076edc1b0_23 : Rule := ⟨.direct, "", "", "承包单位将工程分包给不具备相应资质条件的单位"⟩
theorem rule_7e4076edc1b0_23 (e : Evidence) :
    review check_7e4076edc1b0_23 e = .conflict ↔ conflictFacts check_7e4076edc1b0_23 e :=
  conflict_iff check_7e4076edc1b0_23 e
example : tests check_7e4076edc1b0_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773c6faf555caf
原文节选
第三十七条（节选）　建设单位不得明示或者暗示施工单位使用不合格的建筑材料、建筑构配件和设备。
直接禁止行为
-/
def check_7e4076edc1b0_37 : Rule := ⟨.direct, "建设单位", "", "明示或者暗示施工单位使用不合格的建筑材料、建筑构配件和设备"⟩
theorem rule_7e4076edc1b0_37 (e : Evidence) :
    review check_7e4076edc1b0_37 e = .conflict ↔ conflictFacts check_7e4076edc1b0_37 e :=
  conflict_iff check_7e4076edc1b0_37 e
example : tests check_7e4076edc1b0_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807463fc7b10bf
原文节选
第十一条（节选）　发包方与承包方不得订立背离招投标文件实质性内容的其他协议。
直接禁止行为
-/
def check_49976b2cb930_11 : Rule := ⟨.direct, "发包方与承包方", "", "订立背离招投标文件实质性内容的其他协议"⟩
theorem rule_49976b2cb930_11 (e : Evidence) :
    review check_49976b2cb930_11 e = .conflict ↔ conflictFacts check_49976b2cb930_11 e :=
  conflict_iff check_49976b2cb930_11 e
example : tests check_49976b2cb930_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第十一条（节选）　技术中介机构和技术经纪人不得隐瞒委托方或者第三方的真实情况；
直接禁止行为
-/
def check_ddacd40fa304_11 : Rule := ⟨.direct, "技术中介机构和技术经纪人", "", "隐瞒委托方或者第三方的真实情况"⟩
theorem rule_ddacd40fa304_11 (e : Evidence) :
    review check_ddacd40fa304_11 e = .conflict ↔ conflictFacts check_ddacd40fa304_11 e :=
  conflict_iff check_ddacd40fa304_11 e
example : tests check_ddacd40fa304_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d01807457514a0cc7
原文节选
第二十六条（节选）　任何单位和个人用水不得损害公共利益和他人的合法权益。
直接禁止行为
-/
def check_38276d6bed22_26 : Rule := ⟨.direct, "任何单位和个人用水", "", "损害公共利益和他人的合法权益"⟩
theorem rule_38276d6bed22_26 (e : Evidence) :
    review check_38276d6bed22_26 e = .conflict ↔ conflictFacts check_38276d6bed22_26 e :=
  conflict_iff check_38276d6bed22_26 e
example : tests check_38276d6bed22_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第二十四条（节选）　美术品经营单位不得经营盗用他人名义的美术品。
直接禁止行为
-/
def check_fe34fe33036a_24 : Rule := ⟨.direct, "美术品经营单位", "", "经营盗用他人名义的美术品"⟩
theorem rule_fe34fe33036a_24 (e : Evidence) :
    review check_fe34fe33036a_24 e = .conflict ↔ conflictFacts check_fe34fe33036a_24 e :=
  conflict_iff check_fe34fe33036a_24 e
example : tests check_fe34fe33036a_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省文化市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128472fa00645
原文节选
第二十八条（节选）　文化经营许可证件，不得涂改、倒卖、出租、出借或者转让。
直接禁止行为
-/
def check_fe34fe33036a_28 : Rule := ⟨.direct, "文化经营许可证件，", "", "涂改、倒卖、出租、出借或者转让"⟩
theorem rule_fe34fe33036a_28 (e : Evidence) :
    review check_fe34fe33036a_28 e = .conflict ↔ conflictFacts check_fe34fe33036a_28 e :=
  conflict_iff check_fe34fe33036a_28 e
example : tests check_fe34fe33036a_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第十六条（节选）　平台企业、平台用工合作企业不得设置侵害新就业形态劳动者劳动权益的考核指标。
直接禁止行为
-/
def check_e09639a590d7_16 : Rule := ⟨.direct, "平台企业、平台用工合作企业", "", "设置侵害新就业形态劳动者劳动权益的考核指标"⟩
theorem rule_e09639a590d7_16 (e : Evidence) :
    review check_e09639a590d7_16 e = .conflict ↔ conflictFacts check_e09639a590d7_16 e :=
  conflict_iff check_e09639a590d7_16 e
example : tests check_e09639a590d7_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第四十一条（节选）　不得以安排旅游者购物、自付费项目的回扣代替导游服务费用。
直接禁止行为
-/
def check_950f5ebbbdd9_41 : Rule := ⟨.direct, "", "", "以安排旅游者购物、自付费项目的回扣代替导游服务费用"⟩
theorem rule_950f5ebbbdd9_41 (e : Evidence) :
    review check_950f5ebbbdd9_41 e = .conflict ↔ conflictFacts check_950f5ebbbdd9_41 e :=
  conflict_iff check_950f5ebbbdd9_41 e
example : tests check_950f5ebbbdd9_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第三十四条（节选）　在居民区、学校、医院、养老院等人口密集的区域内，禁止设置、使用超过国家规定的电磁辐射环境标准的无线电台（站）。
直接禁止行为
-/
def check_679c8df46a00_34 : Rule := ⟨.direct, "在居民区、学校、医院、养老院等人口密集的区域内，", "", "设置、使用超过国家规定的电磁辐射环境标准的无线电台（站）"⟩
theorem rule_679c8df46a00_34 (e : Evidence) :
    review check_679c8df46a00_34 e = .conflict ↔ conflictFacts check_679c8df46a00_34 e :=
  conflict_iff check_679c8df46a00_34 e
example : tests check_679c8df46a00_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第三十九条（节选）　禁止擅自设置、使用无线电压制、阻断、干扰设备。
擅自行为限制
-/
def check_679c8df46a00_39 : Rule := ⟨.unilateral, "", "擅自", "设置、使用无线电压制、阻断、干扰设备"⟩
theorem rule_679c8df46a00_39 (e : Evidence) :
    review check_679c8df46a00_39 e = .conflict ↔ conflictFacts check_679c8df46a00_39 e :=
  conflict_iff check_679c8df46a00_39 e
example : tests check_679c8df46a00_39 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第十条（节选）　不得实施虐待、遗弃以及其他侵犯未成年人身心健康、财产权益或者不依法履行未成年人保护义务的行为。
直接禁止行为
-/
def check_c64f875be52e_10 : Rule := ⟨.direct, "", "", "实施虐待、遗弃以及其他侵犯未成年人身心健康、财产权益或者不依法履行未成年人保护义务的行为"⟩
theorem rule_c64f875be52e_10 (e : Evidence) :
    review check_c64f875be52e_10 e = .conflict ↔ conflictFacts check_c64f875be52e_10 e :=
  conflict_iff check_c64f875be52e_10 e
example : tests check_c64f875be52e_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第十九条（节选）　校外培训机构不得违反规定对未成年学生开展学科类培训。
直接禁止行为
-/
def check_c64f875be52e_19 : Rule := ⟨.direct, "校外培训机构", "", "违反规定对未成年学生开展学科类培训"⟩
theorem rule_c64f875be52e_19 (e : Evidence) :
    review check_c64f875be52e_19 e = .conflict ↔ conflictFacts check_c64f875be52e_19 e :=
  conflict_iff check_c64f875be52e_19 e
example : tests check_c64f875be52e_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第三十八条（节选）　网络产品和服务提供者不得向未成年人提供诱导其沉迷的产品和服务。
直接禁止行为
-/
def check_c64f875be52e_38 : Rule := ⟨.direct, "网络产品和服务提供者", "", "向未成年人提供诱导其沉迷的产品和服务"⟩
theorem rule_c64f875be52e_38 (e : Evidence) :
    review check_c64f875be52e_38 e = .conflict ↔ conflictFacts check_c64f875be52e_38 e :=
  conflict_iff check_c64f875be52e_38 e
example : tests check_c64f875be52e_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第二十八条（节选）　在主要景点和核心景区内，不得建设宾馆、招待所、疗养院等设施。
直接禁止行为
-/
def check_e7ee7db05ead_28 : Rule := ⟨.direct, "在主要景点和核心景区内，", "", "建设宾馆、招待所、疗养院等设施"⟩
theorem rule_e7ee7db05ead_28 (e : Evidence) :
    review check_e7ee7db05ead_28 e = .conflict ↔ conflictFacts check_e7ee7db05ead_28 e :=
  conflict_iff check_e7ee7db05ead_28 e
example : tests check_e7ee7db05ead_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第二十九条（节选）　禁止在森林公园内排放超标的污染物和倾倒固体废物、危险废物。
直接禁止行为
-/
def check_e7ee7db05ead_29 : Rule := ⟨.direct, "", "", "在森林公园内排放超标的污染物和倾倒固体废物、危险废物"⟩
theorem rule_e7ee7db05ead_29 (e : Evidence) :
    review check_e7ee7db05ead_29 e = .conflict ↔ conflictFacts check_e7ee7db05ead_29 e :=
  conflict_iff check_e7ee7db05ead_29 e
example : tests check_e7ee7db05ead_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第三十一条（节选）　禁止在森林公园内新建坟墓。
直接禁止行为
-/
def check_e7ee7db05ead_31 : Rule := ⟨.direct, "", "", "在森林公园内新建坟墓"⟩
theorem rule_e7ee7db05ead_31 (e : Evidence) :
    review check_e7ee7db05ead_31 e = .conflict ↔ conflictFacts check_e7ee7db05ead_31 e :=
  conflict_iff check_e7ee7db05ead_31 e
example : tests check_e7ee7db05ead_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第十八条（节选）　普通高级中等学校、中等职业学校和高等学校，不得拒绝招收符合国家规定录取要求的残疾学生。
直接禁止行为
-/
def check_37b92f9c4313_18 : Rule := ⟨.direct, "普通高级中等学校、中等职业学校和高等学校，", "", "拒绝招收符合国家规定录取要求的残疾学生"⟩
theorem rule_37b92f9c4313_18 (e : Evidence) :
    review check_37b92f9c4313_18 e = .conflict ↔ conflictFacts check_37b92f9c4313_18 e :=
  conflict_iff check_37b92f9c4313_18 e
example : tests check_37b92f9c4313_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第十二条（节选）　其他任何单位和个人不得以任何方式向社会公开发布。
直接禁止行为
-/
def check_76b96af48ee4_12 : Rule := ⟨.direct, "其他任何单位和个人", "", "以任何方式向社会公开发布"⟩
theorem rule_76b96af48ee4_12 (e : Evidence) :
    review check_76b96af48ee4_12 e = .conflict ↔ conflictFacts check_76b96af48ee4_12 e :=
  conflict_iff check_76b96af48ee4_12 e
example : tests check_76b96af48ee4_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第七条（节选）　禁止损坏航道、航标、导航等设施。
直接禁止行为
-/
def check_43af8a84b3e8_7 : Rule := ⟨.direct, "", "", "损坏航道、航标、导航等设施"⟩
theorem rule_43af8a84b3e8_7 (e : Evidence) :
    review check_43af8a84b3e8_7 e = .conflict ↔ conflictFacts check_43af8a84b3e8_7 e :=
  conflict_iff check_43af8a84b3e8_7 e
example : tests check_43af8a84b3e8_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca10aa0aca
原文节选
第十一条（节选）　禁止在航道内流动加油（气）。
直接禁止行为
-/
def check_43af8a84b3e8_11 : Rule := ⟨.direct, "", "", "在航道内流动加油（气）"⟩
theorem rule_43af8a84b3e8_11 (e : Evidence) :
    review check_43af8a84b3e8_11 e = .conflict ↔ conflictFacts check_43af8a84b3e8_11 e :=
  conflict_iff check_43af8a84b3e8_11 e
example : tests check_43af8a84b3e8_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第十九条（节选）　其他任何单位和个人不得向社会发布水文情报预报。
直接禁止行为
-/
def check_bca1ff00ceb9_19 : Rule := ⟨.direct, "其他任何单位和个人", "", "向社会发布水文情报预报"⟩
theorem rule_bca1ff00ceb9_19 (e : Evidence) :
    review check_bca1ff00ceb9_19 e = .conflict ↔ conflictFacts check_bca1ff00ceb9_19 e :=
  conflict_iff check_bca1ff00ceb9_19 e
example : tests check_bca1ff00ceb9_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第四十二条（节选）　县级以上人民政府交通运输主管部门、水路运输管理机构及其工作人员不得参与或者变相参与水路运输及水路运输辅助业务经营活动。
直接禁止行为
-/
def check_ecdabc431c35_42 : Rule := ⟨.direct, "县级以上人民政府交通运输主管部门、水路运输管理机构及其工作人员", "", "参与或者变相参与水路运输及水路运输辅助业务经营活动"⟩
theorem rule_ecdabc431c35_42 (e : Evidence) :
    review check_ecdabc431c35_42 e = .conflict ↔ conflictFacts check_ecdabc431c35_42 e :=
  conflict_iff check_ecdabc431c35_42 e
example : tests check_ecdabc431c35_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第三十一条（节选）　纳入国土空间规划的公共消防设施用地，任何单位和个人不得擅自改变土地使用性质。
擅自行为限制
-/
def check_797aea3f5e44_31 : Rule := ⟨.unilateral, "纳入国土空间规划的公共消防设施用地，任何单位和个人", "擅自", "改变土地使用性质"⟩
theorem rule_797aea3f5e44_31 (e : Evidence) :
    review check_797aea3f5e44_31 e = .conflict ↔ conflictFacts check_797aea3f5e44_31 e :=
  conflict_iff check_797aea3f5e44_31 e
example : tests check_797aea3f5e44_31 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第四十一条（节选）　禁止在商场、集贸市场、公共娱乐场所以及具有火灾危险的车间、仓库等违反规定设置员工集体宿舍。
直接禁止行为
-/
def check_797aea3f5e44_41 : Rule := ⟨.direct, "", "", "在商场、集贸市场、公共娱乐场所以及具有火灾危险的车间、仓库等违反规定设置员工集体宿舍"⟩
theorem rule_797aea3f5e44_41 (e : Evidence) :
    review check_797aea3f5e44_41 e = .conflict ↔ conflictFacts check_797aea3f5e44_41 e :=
  conflict_iff check_797aea3f5e44_41 e
example : tests check_797aea3f5e44_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第五十三条（节选）　禁止谎报火警。
直接禁止行为
-/
def check_797aea3f5e44_53 : Rule := ⟨.direct, "", "", "谎报火警"⟩
theorem rule_797aea3f5e44_53 (e : Evidence) :
    review check_797aea3f5e44_53 e = .conflict ↔ conflictFacts check_797aea3f5e44_53 e :=
  conflict_iff check_797aea3f5e44_53 e
example : tests check_797aea3f5e44_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省淮河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ddbf68c33e78
原文节选
第二十五条（节选）　人工回灌补给地下水，不得恶化地下水质。
直接禁止行为
-/
def check_4cf22a455649_25 : Rule := ⟨.direct, "人工回灌补给地下水，", "", "恶化地下水质"⟩
theorem rule_4cf22a455649_25 (e : Evidence) :
    review check_4cf22a455649_25 e = .conflict ↔ conflictFacts check_4cf22a455649_25 e :=
  conflict_iff check_4cf22a455649_25 e
example : tests check_4cf22a455649_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第十六条（节选）　禁止在湖泊饮用水水源保护区内设置排污口；
直接禁止行为
-/
def check_859254ef0180_16 : Rule := ⟨.direct, "", "", "在湖泊饮用水水源保护区内设置排污口"⟩
theorem rule_859254ef0180_16 (e : Evidence) :
    review check_859254ef0180_16 e = .conflict ↔ conflictFacts check_859254ef0180_16 e :=
  conflict_iff check_859254ef0180_16 e
example : tests check_859254ef0180_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第二十三条（节选）　禁止在湖泊管理范围和保护范围内新建不符合国家产业政策的化学制浆、印染、染料、酿造、制革、电镀、炼油、农药、水泥以及其他排放含磷、氮、重金属等严重污染水环境的项目。
直接禁止行为
-/
def check_859254ef0180_23 : Rule := ⟨.direct, "", "", "在湖泊管理范围和保护范围内新建不符合国家产业政策的化学制浆、印染、染料、酿造、制革、电镀、炼油、农药、水泥以及其他排放含磷、氮、重金属等严重污染水环境的项目"⟩
theorem rule_859254ef0180_23 (e : Evidence) :
    review check_859254ef0180_23 e = .conflict ↔ conflictFacts check_859254ef0180_23 e :=
  conflict_iff check_859254ef0180_23 e
example : tests check_859254ef0180_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省湖泊管理保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074626aaa0fe9
原文节选
第二十四条（节选）　禁止任何人进入湖泊类型的自然保护区的核心区。
直接禁止行为
-/
def check_859254ef0180_24 : Rule := ⟨.direct, "", "", "任何人进入湖泊类型的自然保护区的核心区"⟩
theorem rule_859254ef0180_24 (e : Evidence) :
    review check_859254ef0180_24 e = .conflict ↔ conflictFacts check_859254ef0180_24 e :=
  conflict_iff check_859254ef0180_24 e
example : tests check_859254ef0180_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第十三条（节选）　未依法进行环境影响评价的开发利用规划，不得组织实施；
直接禁止行为
-/
def check_9818ce7a0287_13 : Rule := ⟨.direct, "未依法进行环境影响评价的开发利用规划，", "", "组织实施"⟩
theorem rule_9818ce7a0287_13 (e : Evidence) :
    review check_9818ce7a0287_13 e = .conflict ↔ conflictFacts check_9818ce7a0287_13 e :=
  conflict_iff check_9818ce7a0287_13 e
example : tests check_9818ce7a0287_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941afe47786812
原文节选
第十八条（节选）　环境信用评价不得向参评企业收取费用。
直接禁止行为
-/
def check_9818ce7a0287_18 : Rule := ⟨.direct, "环境信用评价", "", "向参评企业收取费用"⟩
theorem rule_9818ce7a0287_18 (e : Evidence) :
    review check_9818ce7a0287_18 e = .conflict ↔ conflictFacts check_9818ce7a0287_18 e :=
  conflict_iff check_9818ce7a0287_18 e
example : tests check_9818ce7a0287_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省电力设施和电能保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9e8e418d1
原文节选
第十八条（节选）　新建架空电力线路不得跨越储存易燃、易爆物品仓库的区域；
直接禁止行为
-/
def check_d623e5a040e0_18 : Rule := ⟨.direct, "新建架空电力线路", "", "跨越储存易燃、易爆物品仓库的区域"⟩
theorem rule_d623e5a040e0_18 (e : Evidence) :
    review check_d623e5a040e0_18 e = .conflict ↔ conflictFacts check_d623e5a040e0_18 e :=
  conflict_iff check_d623e5a040e0_18 e
example : tests check_d623e5a040e0_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省畜产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760759728f3655
原文节选
第十条（节选）　禁止向畜禽饲养场所排放有毒有害物或者倾倒、填埋废弃物。
直接禁止行为
-/
def check_5bf7acbd44e9_10 : Rule := ⟨.direct, "", "", "向畜禽饲养场所排放有毒有害物或者倾倒、填埋废弃物"⟩
theorem rule_5bf7acbd44e9_10 (e : Evidence) :
    review check_5bf7acbd44e9_10 e = .conflict ↔ conflictFacts check_5bf7acbd44e9_10 e :=
  conflict_iff check_5bf7acbd44e9_10 e
example : tests check_5bf7acbd44e9_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省矿产资源管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841bba4013c
原文节选
第四十条（节选）　开采者不得向非指定单位销售。
直接禁止行为
-/
def check_a5e857bb1b65_40 : Rule := ⟨.direct, "开采者", "", "向非指定单位销售"⟩
theorem rule_a5e857bb1b65_40 (e : Evidence) :
    review check_a5e857bb1b65_40 e = .conflict ↔ conflictFacts check_a5e857bb1b65_40 e :=
  conflict_iff check_a5e857bb1b65_40 e
example : tests check_a5e857bb1b65_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省矿区生态保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ecf4a49295e9d
原文节选
第十七条（节选）　禁止矿区生态保护修复工程勘查、设计、施工和监理单位超越其资质等级许可的范围承揽矿区生态保护修复业务。
直接禁止行为
-/
def check_113bc7058f59_17 : Rule := ⟨.direct, "", "", "矿区生态保护修复工程勘查、设计、施工和监理单位超越其资质等级许可的范围承揽矿区生态保护修复业务"⟩
theorem rule_113bc7058f59_17 (e : Evidence) :
    review check_113bc7058f59_17 e = .conflict ↔ conflictFacts check_113bc7058f59_17 e :=
  conflict_iff check_113bc7058f59_17 e
example : tests check_113bc7058f59_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文节选
第七条（节选）　任何组织或者个人不得要求学校代其向学生收取行政性、事业性、公益性费用；
直接禁止行为
-/
def check_6a0d08999792_7 : Rule := ⟨.direct, "任何组织或者个人", "", "要求学校代其向学生收取行政性、事业性、公益性费用"⟩
theorem rule_6a0d08999792_7 (e : Evidence) :
    review check_6a0d08999792_7 e = .conflict ↔ conflictFacts check_6a0d08999792_7 e :=
  conflict_iff check_6a0d08999792_7 e
example : tests check_6a0d08999792_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省禁止义务教育阶段乱收费条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284beee00ac1
原文节选
第十条（节选）　财政部门应及时足额拨付，任何组织或者个人不得挪用、克扣。
直接禁止行为
-/
def check_6a0d08999792_10 : Rule := ⟨.direct, "财政部门应及时足额拨付，任何组织或者个人", "", "挪用、克扣"⟩
theorem rule_6a0d08999792_10 (e : Evidence) :
    review check_6a0d08999792_10 e = .conflict ↔ conflictFacts check_6a0d08999792_10 e :=
  conflict_iff check_6a0d08999792_10 e
example : tests check_6a0d08999792_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第十八条（节选）　禁止刻划、涂污、损坏旧址、遗址、纪念设施或者场所。
直接禁止行为
-/
def check_e62c607305a7_18 : Rule := ⟨.direct, "", "", "刻划、涂污、损坏旧址、遗址、纪念设施或者场所"⟩
theorem rule_e62c607305a7_18 (e : Evidence) :
    review check_e62c607305a7_18 e = .conflict ↔ conflictFacts check_e62c607305a7_18 e :=
  conflict_iff check_e62c607305a7_18 e
example : tests check_e62c607305a7_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第二十条（节选）　不得违反国家有关规定作虚假宣传、收取费用。
直接禁止行为
-/
def check_43e4e6395104_20 : Rule := ⟨.direct, "", "", "违反国家有关规定作虚假宣传、收取费用"⟩
theorem rule_43e4e6395104_20 (e : Evidence) :
    review check_43e4e6395104_20 e = .conflict ↔ conflictFacts check_43e4e6395104_20 e :=
  conflict_iff check_43e4e6395104_20 e
example : tests check_43e4e6395104_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第十五条（节选）　被检测单位不得拒绝检测。
直接禁止行为
-/
def check_2b082d3eb167_15 : Rule := ⟨.direct, "被检测单位", "", "拒绝检测"⟩
theorem rule_2b082d3eb167_15 (e : Evidence) :
    review check_2b082d3eb167_15 e = .conflict ↔ conflictFacts check_2b082d3eb167_15 e :=
  conflict_iff check_2b082d3eb167_15 e
example : tests check_2b082d3eb167_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第十七条（节选）　禁止使用伪造的节能产品认证标志或者冒用节能产品认证标志。
直接禁止行为
-/
def check_2b082d3eb167_17 : Rule := ⟨.direct, "", "", "使用伪造的节能产品认证标志或者冒用节能产品认证标志"⟩
theorem rule_2b082d3eb167_17 (e : Evidence) :
    review check_2b082d3eb167_17 e = .conflict ↔ conflictFacts check_2b082d3eb167_17 e :=
  conflict_iff check_2b082d3eb167_17 e
example : tests check_2b082d3eb167_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第二十九条（节选）　非因法定事由，用人单位不得解除劳动关系。
直接禁止行为
-/
def check_24a5bc6495e9_29 : Rule := ⟨.direct, "非因法定事由，用人单位", "", "解除劳动关系"⟩
theorem rule_24a5bc6495e9_29 (e : Evidence) :
    review check_24a5bc6495e9_29 e = .conflict ↔ conflictFacts check_24a5bc6495e9_29 e :=
  conflict_iff check_24a5bc6495e9_29 e
example : tests check_24a5bc6495e9_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第二十一条（节选）　严禁伪造检定、检测数据。
直接禁止行为
-/
def check_e8ba5ef856ed_21 : Rule := ⟨.direct, "", "", "伪造检定、检测数据"⟩
theorem rule_e8ba5ef856ed_21 (e : Evidence) :
    review check_e8ba5ef856ed_21 e = .conflict ↔ conflictFacts check_e8ba5ef856ed_21 e :=
  conflict_iff check_e8ba5ef856ed_21 e
example : tests check_e8ba5ef856ed_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第三十五条（节选）　客运经营者、货运经营者不得出租、转让车辆营运证、班线客运标志牌。
直接禁止行为
-/
def check_36842c2a0965_35 : Rule := ⟨.direct, "客运经营者、货运经营者", "", "出租、转让车辆营运证、班线客运标志牌"⟩
theorem rule_36842c2a0965_35 (e : Evidence) :
    review check_36842c2a0965_35 e = .conflict ↔ conflictFacts check_36842c2a0965_35 e :=
  conflict_iff check_36842c2a0965_35 e
example : tests check_36842c2a0965_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831be4c1525fca
原文节选
第二十二条（节选）　铁路线路安全保护区内禁止烧荒、放养牲畜、种植影响铁路线路安全和行车瞭望的树木等植物。
直接禁止行为
-/
def check_312269b9ddcc_22 : Rule := ⟨.direct, "铁路线路安全保护区内", "", "烧荒、放养牲畜、种植影响铁路线路安全和行车瞭望的树木等植物"⟩
theorem rule_312269b9ddcc_22 (e : Evidence) :
    review check_312269b9ddcc_22 e = .conflict ↔ conflictFacts check_312269b9ddcc_22 e :=
  conflict_iff check_312269b9ddcc_22 e
example : tests check_312269b9ddcc_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第二十条（节选）　禁止擅自恢复已铅封或者盲断的管路、阀门。
擅自行为限制
-/
def check_a0207cd7bf41_20 : Rule := ⟨.unilateral, "", "擅自", "恢复已铅封或者盲断的管路、阀门"⟩
theorem rule_a0207cd7bf41_20 (e : Evidence) :
    review check_a0207cd7bf41_20 e = .conflict ↔ conflictFacts check_a0207cd7bf41_20 e :=
  conflict_iff check_a0207cd7bf41_20 e
example : tests check_a0207cd7bf41_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第二十五条（节选）　船舶污染物的送交、接收、转运、处置单位注册和使用信息系统，不得弄虚作假。
直接禁止行为
-/
def check_a0207cd7bf41_25 : Rule := ⟨.direct, "船舶污染物的送交、接收、转运、处置单位注册和使用信息系统，", "", "弄虚作假"⟩
theorem rule_a0207cd7bf41_25 (e : Evidence) :
    review check_a0207cd7bf41_25 e = .conflict ↔ conflictFacts check_a0207cd7bf41_25 e :=
  conflict_iff check_a0207cd7bf41_25 e
example : tests check_a0207cd7bf41_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
