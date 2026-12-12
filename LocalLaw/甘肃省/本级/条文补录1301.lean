import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第十九条（节选）　在敦煌莫高窟保护范围和建设控制地带内，禁止任何单位或者个人私自发掘文物。
直接禁止行为
-/
def check_5c4892e7d977_19 : Rule := ⟨.direct, "在敦煌莫高窟保护范围和建设控制地带内，", "", "任何单位或者个人私自发掘文物"⟩
theorem rule_5c4892e7d977_19 (e : Evidence) :
    review check_5c4892e7d977_19 e = .conflict ↔ conflictFacts check_5c4892e7d977_19 e :=
  conflict_iff check_5c4892e7d977_19 e
example : tests check_5c4892e7d977_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第二十条（节选）　在敦煌莫高窟建设控制地带内不得进行影响文物安全及其环境的活动；
直接禁止行为
-/
def check_5c4892e7d977_20 : Rule := ⟨.direct, "在敦煌莫高窟建设控制地带内", "", "进行影响文物安全及其环境的活动"⟩
theorem rule_5c4892e7d977_20 (e : Evidence) :
    review check_5c4892e7d977_20 e = .conflict ↔ conflictFacts check_5c4892e7d977_20 e :=
  conflict_iff check_5c4892e7d977_20 e
example : tests check_5c4892e7d977_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第十四条（节选）　在炳灵寺石窟的建设控制地带内进行建设工程，不得破坏其历史风貌；
直接禁止行为
-/
def check_7e3216d586dd_14 : Rule := ⟨.direct, "在炳灵寺石窟的建设控制地带内进行建设工程，", "", "破坏其历史风貌"⟩
theorem rule_7e3216d586dd_14 (e : Evidence) :
    review check_7e3216d586dd_14 e = .conflict ↔ conflictFacts check_7e3216d586dd_14 e :=
  conflict_iff check_7e3216d586dd_14 e
example : tests check_7e3216d586dd_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第三十二条（节选）　学校不得违反国家和本省规定向学生收取费用。
直接禁止行为
-/
def check_94d3dd12bdde_32 : Rule := ⟨.direct, "学校", "", "违反国家和本省规定向学生收取费用"⟩
theorem rule_94d3dd12bdde_32 (e : Evidence) :
    review check_94d3dd12bdde_32 e = .conflict ↔ conflictFacts check_94d3dd12bdde_32 e :=
  conflict_iff check_94d3dd12bdde_32 e
example : tests check_94d3dd12bdde_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第六十一条（节选）　县级以上人民政府拨付的义务教育经费和专项资金，任何组织和个人不得侵占、截留、挪用。
直接禁止行为
-/
def check_94d3dd12bdde_61 : Rule := ⟨.direct, "县级以上人民政府拨付的义务教育经费和专项资金，任何组织和个人", "", "侵占、截留、挪用"⟩
theorem rule_94d3dd12bdde_61 (e : Evidence) :
    review check_94d3dd12bdde_61 e = .conflict ↔ conflictFacts check_94d3dd12bdde_61 e :=
  conflict_iff check_94d3dd12bdde_61 e
example : tests check_94d3dd12bdde_61 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第四十二条（节选）　主席、副主席不得担任国家行政机关的职务；
直接禁止行为
-/
def check_1c91a4cc3275_42 : Rule := ⟨.direct, "主席、副主席", "", "担任国家行政机关的职务"⟩
theorem rule_1c91a4cc3275_42 (e : Evidence) :
    review check_1c91a4cc3275_42 e = .conflict ↔ conflictFacts check_1c91a4cc3275_42 e :=
  conflict_iff check_1c91a4cc3275_42 e
example : tests check_1c91a4cc3275_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01917cd28519739a
原文节选
第二十七条（节选）　交通运输综合行政执法人员依法履行职责受法律保护，任何组织和个人不得阻挠、妨碍。
直接禁止行为
-/
def check_62c94517d1d2_27 : Rule := ⟨.direct, "交通运输综合行政执法人员依法履行职责受法律保护，任何组织和个人", "", "阻挠、妨碍"⟩
theorem rule_62c94517d1d2_27 (e : Evidence) :
    review check_62c94517d1d2_27 e = .conflict ↔ conflictFacts check_62c94517d1d2_27 e :=
  conflict_iff check_62c94517d1d2_27 e
example : tests check_62c94517d1d2_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第十四条（节选）　不得营销假冒伪劣或者不符合保障人身、财产安全要求的商品。
直接禁止行为
-/
def check_23e5babcda3f_14 : Rule := ⟨.direct, "", "", "营销假冒伪劣或者不符合保障人身、财产安全要求的商品"⟩
theorem rule_23e5babcda3f_14 (e : Evidence) :
    review check_23e5babcda3f_14 e = .conflict ↔ conflictFacts check_23e5babcda3f_14 e :=
  conflict_iff check_23e5babcda3f_14 e
example : tests check_23e5babcda3f_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf94224042c42
原文节选
第五十条（节选）　依法保护中小企业及其出资人、经营者的财产权、经营自主权等合法权益，任何单位和个人不得侵犯其合法权益。
直接禁止行为
-/
def check_8feb23118829_50 : Rule := ⟨.direct, "依法保护中小企业及其出资人、经营者的财产权、经营自主权等合法权益，任何单位和个人", "", "侵犯其合法权益"⟩
theorem rule_8feb23118829_50 (e : Evidence) :
    review check_8feb23118829_50 e = .conflict ↔ conflictFacts check_8feb23118829_50 e :=
  conflict_iff check_8feb23118829_50 e
example : tests check_8feb23118829_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第三十四条（节选）　公共图书馆不得从事或者允许其他组织、个人在馆内从事危害国家安全、损害社会公共利益和其他违反法律法规的活动。
直接禁止行为
-/
def check_096982c4a34c_34 : Rule := ⟨.direct, "公共图书馆", "", "从事或者允许其他组织、个人在馆内从事危害国家安全、损害社会公共利益和其他违反法律法规的活动"⟩
theorem rule_096982c4a34c_34 (e : Evidence) :
    review check_096982c4a34c_34 e = .conflict ↔ conflictFacts check_096982c4a34c_34 e :=
  conflict_iff check_096982c4a34c_34 e
example : tests check_096982c4a34c_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017acbda65042070
原文节选
第十五条（节选）　县级以上人民政府公安机关所属警种、单位和基层所队不得自行组织警务辅助人员招聘工作。
直接禁止行为
-/
def check_0038ef84349d_15 : Rule := ⟨.direct, "县级以上人民政府公安机关所属警种、单位和基层所队", "", "自行组织警务辅助人员招聘工作"⟩
theorem rule_0038ef84349d_15 (e : Evidence) :
    review check_0038ef84349d_15 e = .conflict ↔ conflictFacts check_0038ef84349d_15 e :=
  conflict_iff check_0038ef84349d_15 e
example : tests check_0038ef84349d_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第五十四条（节选）　行人、非机动车、拖拉机、轮式专用机械车、全挂拖斗车以及其他设计最高时速低于七十公里的车辆，不得进入高速公路。
直接禁止行为
-/
def check_85b302223cfa_54 : Rule := ⟨.direct, "行人、非机动车、拖拉机、轮式专用机械车、全挂拖斗车以及其他设计最高时速低于七十公里的车辆，", "", "进入高速公路"⟩
theorem rule_85b302223cfa_54 (e : Evidence) :
    review check_85b302223cfa_54 e = .conflict ↔ conflictFacts check_85b302223cfa_54 e :=
  conflict_iff check_85b302223cfa_54 e
example : tests check_85b302223cfa_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca8c8da027ec2
原文节选
第五十九条（节选）　禁止在收费公路以外的公路上收取车辆通行费。
直接禁止行为
-/
def check_85b302223cfa_59 : Rule := ⟨.direct, "", "", "在收费公路以外的公路上收取车辆通行费"⟩
theorem rule_85b302223cfa_59 (e : Evidence) :
    review check_85b302223cfa_59 e = .conflict ↔ conflictFacts check_85b302223cfa_59 e :=
  conflict_iff check_85b302223cfa_59 e
example : tests check_85b302223cfa_59 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第十六条（节选）　禁止在有毒有害物质超过规定标准的区域生产、捕捞、采集食用农产品和建立农产品生产基地。
直接禁止行为
-/
def check_f553e5b81196_16 : Rule := ⟨.direct, "", "", "在有毒有害物质超过规定标准的区域生产、捕捞、采集食用农产品和建立农产品生产基地"⟩
theorem rule_f553e5b81196_16 (e : Evidence) :
    review check_f553e5b81196_16 e = .conflict ↔ conflictFacts check_f553e5b81196_16 e :=
  conflict_iff check_f553e5b81196_16 e
example : tests check_f553e5b81196_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第二十一条（节选）　禁止生产、销售不符合国家规定的农产品质量安全标准的农产品。
直接禁止行为
-/
def check_f553e5b81196_21 : Rule := ⟨.direct, "", "", "生产、销售不符合国家规定的农产品质量安全标准的农产品"⟩
theorem rule_f553e5b81196_21 (e : Evidence) :
    review check_f553e5b81196_21 e = .conflict ↔ conflictFacts check_f553e5b81196_21 e :=
  conflict_iff check_f553e5b81196_21 e
example : tests check_f553e5b81196_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第二十八条（节选）　禁止使用有毒、有害材料包装农产品。
直接禁止行为
-/
def check_f553e5b81196_28 : Rule := ⟨.direct, "", "", "使用有毒、有害材料包装农产品"⟩
theorem rule_f553e5b81196_28 (e : Evidence) :
    review check_f553e5b81196_28 e = .conflict ↔ conflictFacts check_f553e5b81196_28 e :=
  conflict_iff check_f553e5b81196_28 e
example : tests check_f553e5b81196_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第四十条（节选）　上级农业农村行政主管部门监督抽查的农产品，下级农业农村行政主管部门不得另行重复抽查。
直接禁止行为
-/
def check_f553e5b81196_40 : Rule := ⟨.direct, "上级农业农村行政主管部门监督抽查的农产品，下级农业农村行政主管部门", "", "另行重复抽查"⟩
theorem rule_f553e5b81196_40 (e : Evidence) :
    review check_f553e5b81196_40 e = .conflict ↔ conflictFacts check_f553e5b81196_40 e :=
  conflict_iff check_f553e5b81196_40 e
example : tests check_f553e5b81196_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第十八条（节选）　任何单位和个人不得以降低农作物种子生产标准、缩小隔离范围、哄抬种子价格或者其他不正当手段获取合同约定的种子生产基地；
直接禁止行为
-/
def check_3f8c023d0159_18 : Rule := ⟨.direct, "任何单位和个人", "", "以降低农作物种子生产标准、缩小隔离范围、哄抬种子价格或者其他不正当手段获取合同约定的种子生产基地"⟩
theorem rule_3f8c023d0159_18 (e : Evidence) :
    review check_3f8c023d0159_18 e = .conflict ↔ conflictFacts check_3f8c023d0159_18 e :=
  conflict_iff check_3f8c023d0159_18 e
example : tests check_3f8c023d0159_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第二十七条（节选）　禁止生产经营假、劣种子。
直接禁止行为
-/
def check_3f8c023d0159_27 : Rule := ⟨.direct, "", "", "生产经营假、劣种子"⟩
theorem rule_3f8c023d0159_27 (e : Evidence) :
    review check_3f8c023d0159_27 e = .conflict ↔ conflictFacts check_3f8c023d0159_27 e :=
  conflict_iff check_3f8c023d0159_27 e
example : tests check_3f8c023d0159_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca0155bf32ed9
原文节选
第二十九条（节选）　县级以上人民政府农业农村主管部门在组织种子质量监督检验中，不得向生产经营者收取费用。
直接禁止行为
-/
def check_3f8c023d0159_29 : Rule := ⟨.direct, "县级以上人民政府农业农村主管部门在组织种子质量监督检验中，", "", "向生产经营者收取费用"⟩
theorem rule_3f8c023d0159_29 (e : Evidence) :
    review check_3f8c023d0159_29 e = .conflict ↔ conflictFacts check_3f8c023d0159_29 e :=
  conflict_iff check_3f8c023d0159_29 e
example : tests check_3f8c023d0159_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第十四条（节选）　报刊、广播、电视、互联网等媒体不得制作、刊播宣扬家庭暴力的栏目、节目和广告等。
直接禁止行为
-/
def check_861fa29a8974_14 : Rule := ⟨.direct, "报刊、广播、电视、互联网等媒体", "", "制作、刊播宣扬家庭暴力的栏目、节目和广告等"⟩
theorem rule_861fa29a8974_14 (e : Evidence) :
    review check_861fa29a8974_14 e = .conflict ↔ conflictFacts check_861fa29a8974_14 e :=
  conflict_iff check_861fa29a8974_14 e
example : tests check_861fa29a8974_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cf933d0b22bbf
原文节选
第二十三条（节选）　禁止制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息。
直接禁止行为
-/
def check_6576b4bf35c6_23 : Rule := ⟨.direct, "", "", "制作、发布、传播宣扬量大多吃、暴饮暴食等浪费食品的节目或者音视频信息"⟩
theorem rule_6576b4bf35c6_23 (e : Evidence) :
    review check_6576b4bf35c6_23 e = .conflict ↔ conflictFacts check_6576b4bf35c6_23 e :=
  conflict_iff check_6576b4bf35c6_23 e
example : tests check_6576b4bf35c6_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省合同监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ca8b82b0e
原文节选
第六条（节选）　其他单位和个人不得擅自印制、销售。
擅自行为限制
-/
def check_997b5354c23e_6 : Rule := ⟨.unilateral, "其他单位和个人", "擅自", "印制、销售"⟩
theorem rule_997b5354c23e_6 (e : Evidence) :
    review check_997b5354c23e_6 e = .conflict ↔ conflictFacts check_997b5354c23e_6 e :=
  conflict_iff check_997b5354c23e_6 e
example : tests check_997b5354c23e_6 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第十六条（节选）　不得违反规定使用音响器材产生过大音量。
直接禁止行为
-/
def check_cf53ef22d39b_16 : Rule := ⟨.direct, "", "", "违反规定使用音响器材产生过大音量"⟩
theorem rule_cf53ef22d39b_16 (e : Evidence) :
    review check_cf53ef22d39b_16 e = .conflict ↔ conflictFacts check_cf53ef22d39b_16 e :=
  conflict_iff check_cf53ef22d39b_16 e
example : tests check_cf53ef22d39b_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第十六条（节选）　禁止地震安全性评价单位以其他地震安全性评价单位的名义承揽地震安全性评价业务。
直接禁止行为
-/
def check_d934c067feff_16 : Rule := ⟨.direct, "", "", "地震安全性评价单位以其他地震安全性评价单位的名义承揽地震安全性评价业务"⟩
theorem rule_d934c067feff_16 (e : Evidence) :
    review check_d934c067feff_16 e = .conflict ↔ conflictFacts check_d934c067feff_16 e :=
  conflict_iff check_d934c067feff_16 e
example : tests check_d934c067feff_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3c9a7800eb0
原文节选
第八条（节选）　新建商品房、保障性住房建筑区划红线内供水、供电、供气、供暖管线及配套设施设备的建设安装费用统一纳入房屋开发建设成本，不得另行向买受人收取；
直接禁止行为
-/
def check_bd49e22160c2_8 : Rule := ⟨.direct, "新建商品房、保障性住房建筑区划红线内供水、供电、供气、供暖管线及配套设施设备的建设安装费用统一纳入房屋开发建设成本，", "", "另行向买受人收取"⟩
theorem rule_bd49e22160c2_8 (e : Evidence) :
    review check_bd49e22160c2_8 e = .conflict ↔ conflictFacts check_bd49e22160c2_8 e :=
  conflict_iff check_bd49e22160c2_8 e
example : tests check_bd49e22160c2_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846462ec5e7b6e
原文节选
第二十七条（节选）　用人单位非因法定事由不得辞退或者解除劳动关系。
直接禁止行为
-/
def check_17d1838a5481_27 : Rule := ⟨.direct, "用人单位非因法定事由", "", "辞退或者解除劳动关系"⟩
theorem rule_17d1838a5481_27 (e : Evidence) :
    review check_17d1838a5481_27 e = .conflict ↔ conflictFacts check_17d1838a5481_27 e :=
  conflict_iff check_17d1838a5481_27 e
example : tests check_17d1838a5481_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a0e571457f2f
原文节选
第三十四条（节选）　禁止以殴打、捆绑、残害、限制人身自由以及经常性谩骂、恐吓等方式对妇女实施家庭暴力。
直接禁止行为
-/
def check_572ccde5d809_34 : Rule := ⟨.direct, "", "", "以殴打、捆绑、残害、限制人身自由以及经常性谩骂、恐吓等方式对妇女实施家庭暴力"⟩
theorem rule_572ccde5d809_34 (e : Evidence) :
    review check_572ccde5d809_34 e = .conflict ↔ conflictFacts check_572ccde5d809_34 e :=
  conflict_iff check_572ccde5d809_34 e
example : tests check_572ccde5d809_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第三十二条（节选）　宗教活动场所不得以教派、门宦、人名等冠名。
直接禁止行为
-/
def check_4bc68c1b298e_32 : Rule := ⟨.direct, "宗教活动场所", "", "以教派、门宦、人名等冠名"⟩
theorem rule_4bc68c1b298e_32 (e : Evidence) :
    review check_4bc68c1b298e_32 e = .conflict ↔ conflictFacts check_4bc68c1b298e_32 e :=
  conflict_iff check_4bc68c1b298e_32 e
example : tests check_4bc68c1b298e_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第五十七条（节选）　其他任何组织和个人不得组织朝觐。
直接禁止行为
-/
def check_4bc68c1b298e_57 : Rule := ⟨.direct, "其他任何组织和个人", "", "组织朝觐"⟩
theorem rule_4bc68c1b298e_57 (e : Evidence) :
    review check_4bc68c1b298e_57 e = .conflict ↔ conflictFacts check_4bc68c1b298e_57 e :=
  conflict_iff check_4bc68c1b298e_57 e
example : tests check_4bc68c1b298e_57 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第十六条（节选）　教师要爱护学生，禁止体罚学生。
直接禁止行为
-/
def check_8ea3a0226edc_16 : Rule := ⟨.direct, "教师要爱护学生，", "", "体罚学生"⟩
theorem rule_8ea3a0226edc_16 (e : Evidence) :
    review check_8ea3a0226edc_16 e = .conflict ↔ conflictFacts check_8ea3a0226edc_16 e :=
  conflict_iff check_8ea3a0226edc_16 e
example : tests check_8ea3a0226edc_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第三十二条（节选）　全社会都要关心义务教育的发展，各部门、各单位不得向中、小学校乱摊派各种款项。
直接禁止行为
-/
def check_8ea3a0226edc_32 : Rule := ⟨.direct, "全社会都要关心义务教育的发展，各部门、各单位", "", "向中、小学校乱摊派各种款项"⟩
theorem rule_8ea3a0226edc_32 (e : Evidence) :
    review check_8ea3a0226edc_32 e = .conflict ↔ conflictFacts check_8ea3a0226edc_32 e :=
  conflict_iff check_8ea3a0226edc_32 e
example : tests check_8ea3a0226edc_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第三十六条（节选）　要保护青少年的身心健康，严禁在学生中传播淫秽物品和进行其他有害学生身心健康的活动。
直接禁止行为
-/
def check_8ea3a0226edc_36 : Rule := ⟨.direct, "要保护青少年的身心健康，", "", "在学生中传播淫秽物品和进行其他有害学生身心健康的活动"⟩
theorem rule_8ea3a0226edc_36 (e : Evidence) :
    review check_8ea3a0226edc_36 e = .conflict ↔ conflictFacts check_8ea3a0226edc_36 e :=
  conflict_iff check_8ea3a0226edc_36 e
example : tests check_8ea3a0226edc_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第三十六条（节选）　公民参加各级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_c41837ddbaee_36 : Rule := ⟨.direct, "公民参加各级人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_c41837ddbaee_36 (e : Evidence) :
    review check_c41837ddbaee_36 e = .conflict ↔ conflictFacts check_c41837ddbaee_36 e :=
  conflict_iff check_c41837ddbaee_36 e
example : tests check_c41837ddbaee_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179a28460520912
原文节选
第四十一条（节选）　代表候选人及其近亲属不得担任监票人、计票人。
直接禁止行为
-/
def check_c41837ddbaee_41 : Rule := ⟨.direct, "代表候选人及其近亲属", "", "担任监票人、计票人"⟩
theorem rule_c41837ddbaee_41 (e : Evidence) :
    review check_c41837ddbaee_41 e = .conflict ↔ conflictFacts check_c41837ddbaee_41 e :=
  conflict_iff check_c41837ddbaee_41 e
example : tests check_c41837ddbaee_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第三十六条（节选）　农村村民或者其他宅基地使用人不得超出批准的宅基地用地四至范围占地搭建建筑物、构筑物或者其他附属设施。
直接禁止行为
-/
def check_b31370d62281_36 : Rule := ⟨.direct, "农村村民或者其他宅基地使用人", "", "超出批准的宅基地用地四至范围占地搭建建筑物、构筑物或者其他附属设施"⟩
theorem rule_b31370d62281_36 (e : Evidence) :
    review check_b31370d62281_36 e = .conflict ↔ conflictFacts check_b31370d62281_36 e :=
  conflict_iff check_b31370d62281_36 e
example : tests check_b31370d62281_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第三十八条（节选）　在国土空间规划制定前已建的不符合国土空间规划确定用途的建筑物、构筑物，不得重建、扩建。
直接禁止行为
-/
def check_b31370d62281_38 : Rule := ⟨.direct, "在国土空间规划制定前已建的不符合国土空间规划确定用途的建筑物、构筑物，", "", "重建、扩建"⟩
theorem rule_b31370d62281_38 (e : Evidence) :
    review check_b31370d62281_38 e = .conflict ↔ conflictFacts check_b31370d62281_38 e :=
  conflict_iff check_b31370d62281_38 e
example : tests check_b31370d62281_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第四十一条（节选）　禁止制作、复制、发布、传播或者持有有关未成年人的淫秽色情物品和网络信息。
直接禁止行为
-/
def check_48f5db816f89_41 : Rule := ⟨.direct, "", "", "制作、复制、发布、传播或者持有有关未成年人的淫秽色情物品和网络信息"⟩
theorem rule_48f5db816f89_41 (e : Evidence) :
    review check_48f5db816f89_41 e = .conflict ↔ conflictFacts check_48f5db816f89_41 e :=
  conflict_iff check_48f5db816f89_41 e
example : tests check_48f5db816f89_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第四十二条（节选）　任何组织或者个人不得刊登、播放、张贴或者散发含有危害未成年人身心健康内容的广告；
直接禁止行为
-/
def check_48f5db816f89_42 : Rule := ⟨.direct, "任何组织或者个人", "", "刊登、播放、张贴或者散发含有危害未成年人身心健康内容的广告"⟩
theorem rule_48f5db816f89_42 (e : Evidence) :
    review check_48f5db816f89_42 e = .conflict ↔ conflictFacts check_48f5db816f89_42 e :=
  conflict_iff check_48f5db816f89_42 e
example : tests check_48f5db816f89_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第四十三条（节选）　禁止胁迫、引诱、教唆未成年人参加黑社会性质组织或者从事违法犯罪活动。
直接禁止行为
-/
def check_48f5db816f89_43 : Rule := ⟨.direct, "", "", "胁迫、引诱、教唆未成年人参加黑社会性质组织或者从事违法犯罪活动"⟩
theorem rule_48f5db816f89_43 (e : Evidence) :
    review check_48f5db816f89_43 e = .conflict ↔ conflictFacts check_48f5db816f89_43 e :=
  conflict_iff check_48f5db816f89_43 e
example : tests check_48f5db816f89_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文节选
第六条（节选）　村民代表会议所作决定，不得与村民会议的决定相抵触。
直接禁止行为
-/
def check_1363eea8ec3d_6 : Rule := ⟨.direct, "村民代表会议所作决定，", "", "与村民会议的决定相抵触"⟩
theorem rule_1363eea8ec3d_6 (e : Evidence) :
    review check_1363eea8ec3d_6 e = .conflict ↔ conflictFacts check_1363eea8ec3d_6 e :=
  conflict_iff check_1363eea8ec3d_6 e
example : tests check_1363eea8ec3d_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第二十五条（节选）　禁止毁林开垦、采石、采砂、采土以及其他毁坏林木和林地的行为。
直接禁止行为
-/
def check_f705b04fed9c_25 : Rule := ⟨.direct, "", "", "毁林开垦、采石、采砂、采土以及其他毁坏林木和林地的行为"⟩
theorem rule_f705b04fed9c_25 (e : Evidence) :
    review check_f705b04fed9c_25 e = .conflict ↔ conflictFacts check_f705b04fed9c_25 e :=
  conflict_iff check_f705b04fed9c_25 e
example : tests check_f705b04fed9c_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第二十一条（节选）　任何单位和个人引水、截（蓄）水、排水，不得损害公共利益和他人的合法权益。
直接禁止行为
-/
def check_0c3c655e3f95_21 : Rule := ⟨.direct, "任何单位和个人引水、截（蓄）水、排水，", "", "损害公共利益和他人的合法权益"⟩
theorem rule_0c3c655e3f95_21 (e : Evidence) :
    review check_0c3c655e3f95_21 e = .conflict ↔ conflictFacts check_0c3c655e3f95_21 e :=
  conflict_iff check_0c3c655e3f95_21 e
example : tests check_0c3c655e3f95_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第二十四条（节选）　禁止在饮用水水源保护区内设置排污口。
直接禁止行为
-/
def check_0c3c655e3f95_24 : Rule := ⟨.direct, "", "", "在饮用水水源保护区内设置排污口"⟩
theorem rule_0c3c655e3f95_24 (e : Evidence) :
    review check_0c3c655e3f95_24 e = .conflict ↔ conflictFacts check_0c3c655e3f95_24 e :=
  conflict_iff check_0c3c655e3f95_24 e
example : tests check_0c3c655e3f95_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第三十一条（节选）　禁止非法侵占和违法利用、占用江河湖泊水域和岸线、围湖造地、围垦河道、填埋河湖。
直接禁止行为
-/
def check_0c3c655e3f95_31 : Rule := ⟨.direct, "", "", "非法侵占和违法利用、占用江河湖泊水域和岸线、围湖造地、围垦河道、填埋河湖"⟩
theorem rule_0c3c655e3f95_31 (e : Evidence) :
    review check_0c3c655e3f95_31 e = .conflict ↔ conflictFacts check_0c3c655e3f95_31 e :=
  conflict_iff check_0c3c655e3f95_31 e
example : tests check_0c3c655e3f95_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第四十八条（节选）　节约用水器具、用水计量仪表、水重复利用设施、雨水收集利用设施等节水设备、设施受法律保护，禁止损坏、盗窃、侵占、非法拆除等妨害节水设备、设施正常使用的行为。
直接禁止行为
-/
def check_0c3c655e3f95_48 : Rule := ⟨.direct, "节约用水器具、用水计量仪表、水重复利用设施、雨水收集利用设施等节水设备、设施受法律保护，", "", "损坏、盗窃、侵占、非法拆除等妨害节水设备、设施正常使用的行为"⟩
theorem rule_0c3c655e3f95_48 (e : Evidence) :
    review check_0c3c655e3f95_48 e = .conflict ↔ conflictFacts check_0c3c655e3f95_48 e :=
  conflict_iff check_0c3c655e3f95_48 e
example : tests check_0c3c655e3f95_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905283a59b50a5
原文节选
第二十二条（节选）　禁止在开放水域养殖、投放外来物种和其他非本地物种种质资源。
直接禁止行为
-/
def check_390c586843c6_22 : Rule := ⟨.direct, "", "", "在开放水域养殖、投放外来物种和其他非本地物种种质资源"⟩
theorem rule_390c586843c6_22 (e : Evidence) :
    review check_390c586843c6_22 e = .conflict ↔ conflictFacts check_390c586843c6_22 e :=
  conflict_iff check_390c586843c6_22 e
example : tests check_390c586843c6_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff786940b1
原文节选
第十四条（节选）　禁止特种作业人员无证上岗。
直接禁止行为
-/
def check_921601252106_14 : Rule := ⟨.direct, "", "", "特种作业人员无证上岗"⟩
theorem rule_921601252106_14 (e : Evidence) :
    review check_921601252106_14 e = .conflict ↔ conflictFacts check_921601252106_14 e :=
  conflict_iff check_921601252106_14 e
example : tests check_921601252106_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第十五条（节选）　禁止在行洪河道内种植阻碍行洪的林木和高秆作物。
直接禁止行为
-/
def check_1f2c3ed51a00_15 : Rule := ⟨.direct, "", "", "在行洪河道内种植阻碍行洪的林木和高秆作物"⟩
theorem rule_1f2c3ed51a00_15 (e : Evidence) :
    review check_1f2c3ed51a00_15 e = .conflict ↔ conflictFacts check_1f2c3ed51a00_15 e :=
  conflict_iff check_1f2c3ed51a00_15 e
example : tests check_1f2c3ed51a00_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第二十条（节选）　禁止在坝体修建码头、渠道、堆放杂物、晾晒粮草。
直接禁止行为
-/
def check_1f2c3ed51a00_20 : Rule := ⟨.direct, "", "", "在坝体修建码头、渠道、堆放杂物、晾晒粮草"⟩
theorem rule_1f2c3ed51a00_20 (e : Evidence) :
    review check_1f2c3ed51a00_20 e = .conflict ↔ conflictFacts check_1f2c3ed51a00_20 e :=
  conflict_iff check_1f2c3ed51a00_20 e
example : tests check_1f2c3ed51a00_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第二十三条（节选）　外国人在本省行政区域内未经主管机关批准不得参加中国公民举行的集会、游行、示威。
须事先取得批准
-/
def check_2076942d25df_23 : Rule := ⟨.prior .approval, "外国人在本省行政区域内未经主管机关批准", "未经主管机关批准", "参加中国公民举行的集会、游行、示威"⟩
theorem rule_2076942d25df_23 (e : Evidence) :
    review check_2076942d25df_23 e = .conflict ↔ conflictFacts check_2076942d25df_23 e :=
  conflict_iff check_2076942d25df_23 e
example : tests check_2076942d25df_23 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第二十六条（节选）　就业创业证是劳动者享受就业扶持政策和公共就业服务的有效证件，不得伪造、涂改、转让、买卖。
直接禁止行为
-/
def check_dfe0c77d9a1e_26 : Rule := ⟨.direct, "就业创业证是劳动者享受就业扶持政策和公共就业服务的有效证件，", "", "伪造、涂改、转让、买卖"⟩
theorem rule_dfe0c77d9a1e_26 (e : Evidence) :
    review check_dfe0c77d9a1e_26 e = .conflict ↔ conflictFacts check_dfe0c77d9a1e_26 e :=
  conflict_iff check_dfe0c77d9a1e_26 e
example : tests check_dfe0c77d9a1e_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第二十八条（节选）　采用一次性投票选举居民委员会成员的，同一张选票不得选同一候选人或者其他选民担任两种以上的职务。
直接禁止行为
-/
def check_844369fb9bf6_28 : Rule := ⟨.direct, "采用一次性投票选举居民委员会成员的，同一张选票", "", "选同一候选人或者其他选民担任两种以上的职务"⟩
theorem rule_844369fb9bf6_28 (e : Evidence) :
    review check_844369fb9bf6_28 e = .conflict ↔ conflictFacts check_844369fb9bf6_28 e :=
  conflict_iff check_844369fb9bf6_28 e
example : tests check_844369fb9bf6_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第七条（节选）　广告不得损害未成年人和残疾人的身心健康。
直接禁止行为
-/
def check_78669e779933_7 : Rule := ⟨.direct, "广告", "", "损害未成年人和残疾人的身心健康"⟩
theorem rule_78669e779933_7 (e : Evidence) :
    review check_78669e779933_7 e = .conflict ↔ conflictFacts check_78669e779933_7 e :=
  conflict_iff check_78669e779933_7 e
example : tests check_78669e779933_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第十二条（节选）　不得在同一媒介的同一时间段或者版面发布该医疗机构的广告。
直接禁止行为
-/
def check_78669e779933_12 : Rule := ⟨.direct, "", "", "在同一媒介的同一时间段或者版面发布该医疗机构的广告"⟩
theorem rule_78669e779933_12 (e : Evidence) :
    review check_78669e779933_12 e = .conflict ↔ conflictFacts check_78669e779933_12 e :=
  conflict_iff check_78669e779933_12 e
example : tests check_78669e779933_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第十七条（节选）　禁止在大众传播媒介或者公共场所发布声称全部或者部分替代母乳的婴儿乳制品、饮料和其他食品广告。
直接禁止行为
-/
def check_78669e779933_17 : Rule := ⟨.direct, "", "", "在大众传播媒介或者公共场所发布声称全部或者部分替代母乳的婴儿乳制品、饮料和其他食品广告"⟩
theorem rule_78669e779933_17 (e : Evidence) :
    review check_78669e779933_17 e = .conflict ↔ conflictFacts check_78669e779933_17 e :=
  conflict_iff check_78669e779933_17 e
example : tests check_78669e779933_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第十八条（节选）　禁止在大众传播媒介或者公共场所、公共交通工具、户外发布烟草广告。
直接禁止行为
-/
def check_78669e779933_18 : Rule := ⟨.direct, "", "", "在大众传播媒介或者公共场所、公共交通工具、户外发布烟草广告"⟩
theorem rule_78669e779933_18 (e : Evidence) :
    review check_78669e779933_18 e = .conflict ↔ conflictFacts check_78669e779933_18 e :=
  conflict_iff check_78669e779933_18 e
example : tests check_78669e779933_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第十九条（节选）　理财产品、投资咨询等金融服务广告，不得含有明示或者暗示保本、无风险或者保收益的内容；
直接禁止行为
-/
def check_78669e779933_19 : Rule := ⟨.direct, "理财产品、投资咨询等金融服务广告，", "", "含有明示或者暗示保本、无风险或者保收益的内容"⟩
theorem rule_78669e779933_19 (e : Evidence) :
    review check_78669e779933_19 e = .conflict ↔ conflictFacts check_78669e779933_19 e :=
  conflict_iff check_78669e779933_19 e
example : tests check_78669e779933_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第二十八条（节选）　以未成年人为对象的网络游戏广告不得含有诱发未成年人模仿违反社会公德和违法犯罪行为或者恐怖、残酷等妨害未成年人身心健康的内容。
直接禁止行为
-/
def check_78669e779933_28 : Rule := ⟨.direct, "以未成年人为对象的网络游戏广告", "", "含有诱发未成年人模仿违反社会公德和违法犯罪行为或者恐怖、残酷等妨害未成年人身心健康的内容"⟩
theorem rule_78669e779933_28 (e : Evidence) :
    review check_78669e779933_28 e = .conflict ↔ conflictFacts check_78669e779933_28 e :=
  conflict_iff check_78669e779933_28 e
example : tests check_78669e779933_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第七条（节选）　禁止涂改、倒卖、出租、出借或者转让许可证。
直接禁止行为
-/
def check_f2d1f22e0c42_7 : Rule := ⟨.direct, "", "", "涂改、倒卖、出租、出借或者转让许可证"⟩
theorem rule_f2d1f22e0c42_7 (e : Evidence) :
    review check_f2d1f22e0c42_7 e = .conflict ↔ conflictFacts check_f2d1f22e0c42_7 e :=
  conflict_iff check_f2d1f22e0c42_7 e
example : tests check_f2d1f22e0c42_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第十七条（节选）　广播电台、电视台的专业频率、频道播放的节目不得擅自向综合性节目转变。
擅自行为限制
-/
def check_f2d1f22e0c42_17 : Rule := ⟨.unilateral, "广播电台、电视台的专业频率、频道播放的节目", "擅自", "向综合性节目转变"⟩
theorem rule_f2d1f22e0c42_17 (e : Evidence) :
    review check_f2d1f22e0c42_17 e = .conflict ↔ conflictFacts check_f2d1f22e0c42_17 e :=
  conflict_iff check_f2d1f22e0c42_17 e
example : tests check_f2d1f22e0c42_17 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第二十一条（节选）　禁止播放有偿新闻和虚假新闻。
直接禁止行为
-/
def check_f2d1f22e0c42_21 : Rule := ⟨.direct, "", "", "播放有偿新闻和虚假新闻"⟩
theorem rule_f2d1f22e0c42_21 (e : Evidence) :
    review check_f2d1f22e0c42_21 e = .conflict ↔ conflictFacts check_f2d1f22e0c42_21 e :=
  conflict_iff check_f2d1f22e0c42_21 e
example : tests check_f2d1f22e0c42_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第九条（节选）　禁止生产、销售和使用厚度小于0.01毫米或者其他指标不符合强制性国家标准的农用地面覆盖薄膜。
直接禁止行为
-/
def check_ca489e241d4b_9 : Rule := ⟨.direct, "", "", "生产、销售和使用厚度小于0.01毫米或者其他指标不符合强制性国家标准的农用地面覆盖薄膜"⟩
theorem rule_ca489e241d4b_9 (e : Evidence) :
    review check_ca489e241d4b_9 e = .conflict ↔ conflictFacts check_ca489e241d4b_9 e :=
  conflict_iff check_ca489e241d4b_9 e
example : tests check_ca489e241d4b_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省废旧农膜回收利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0420ab3d05bf9
原文节选
第十一条（节选）　不得随意弃置、掩埋或者焚烧废旧农膜。
直接禁止行为
-/
def check_ca489e241d4b_11 : Rule := ⟨.direct, "", "", "随意弃置、掩埋或者焚烧废旧农膜"⟩
theorem rule_ca489e241d4b_11 (e : Evidence) :
    review check_ca489e241d4b_11 e = .conflict ↔ conflictFacts check_ca489e241d4b_11 e :=
  conflict_iff check_ca489e241d4b_11 e
example : tests check_ca489e241d4b_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第三条（节选）　禁止以任何形式垄断建筑市场或者扰乱市场秩序。
直接禁止行为
-/
def check_29f5b95a65f5_3 : Rule := ⟨.direct, "", "", "以任何形式垄断建筑市场或者扰乱市场秩序"⟩
theorem rule_29f5b95a65f5_3 (e : Evidence) :
    review check_29f5b95a65f5_3 e = .conflict ↔ conflictFacts check_29f5b95a65f5_3 e :=
  conflict_iff check_29f5b95a65f5_3 e
example : tests check_29f5b95a65f5_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第二十九条（节选）　监理单位不得转让监理业务。
直接禁止行为
-/
def check_29f5b95a65f5_29 : Rule := ⟨.direct, "监理单位", "", "转让监理业务"⟩
theorem rule_29f5b95a65f5_29 (e : Evidence) :
    review check_29f5b95a65f5_29 e = .conflict ↔ conflictFacts check_29f5b95a65f5_29 e :=
  conflict_iff check_29f5b95a65f5_29 e
example : tests check_29f5b95a65f5_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第十三条（节选）　未受聘于建设工程勘察、设计单位的人员，不得从事建设工程的勘察、设计活动。
直接禁止行为
-/
def check_87475d177329_13 : Rule := ⟨.direct, "未受聘于建设工程勘察、设计单位的人员，", "", "从事建设工程的勘察、设计活动"⟩
theorem rule_87475d177329_13 (e : Evidence) :
    review check_87475d177329_13 e = .conflict ↔ conflictFacts check_87475d177329_13 e :=
  conflict_iff check_87475d177329_13 e
example : tests check_87475d177329_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第二十七条（节选）　建设工程勘察、设计文件只能用于合同约定的建设工程，其他建设工程不得套用和复用。
直接禁止行为
-/
def check_87475d177329_27 : Rule := ⟨.direct, "建设工程勘察、设计文件只能用于合同约定的建设工程，其他建设工程", "", "套用和复用"⟩
theorem rule_87475d177329_27 (e : Evidence) :
    review check_87475d177329_27 e = .conflict ↔ conflictFacts check_87475d177329_27 e :=
  conflict_iff check_87475d177329_27 e
example : tests check_87475d177329_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第三十四条（节选）　工程质量检测机构不得转包检测业务；
直接禁止行为
-/
def check_40eb5e28222a_34 : Rule := ⟨.direct, "工程质量检测机构", "", "转包检测业务"⟩
theorem rule_40eb5e28222a_34 (e : Evidence) :
    review check_40eb5e28222a_34 e = .conflict ↔ conflictFacts check_40eb5e28222a_34 e :=
  conflict_iff check_40eb5e28222a_34 e
example : tests check_40eb5e28222a_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bf4568a3a52
原文节选
第二十条（节选）　发包人与承包人不得订立背离招标文件实质性内容的其他协议。
直接禁止行为
-/
def check_e2086a87a87f_20 : Rule := ⟨.direct, "发包人与承包人", "", "订立背离招标文件实质性内容的其他协议"⟩
theorem rule_e2086a87a87f_20 (e : Evidence) :
    review check_e2086a87a87f_20 e = .conflict ↔ conflictFacts check_e2086a87a87f_20 e :=
  conflict_iff check_e2086a87a87f_20 e
example : tests check_e2086a87a87f_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第二十八条（节选）　禁止损毁耕地烧砖。
直接禁止行为
-/
def check_4a43c0af6082_28 : Rule := ⟨.direct, "", "", "损毁耕地烧砖"⟩
theorem rule_4a43c0af6082_28 (e : Evidence) :
    review check_4a43c0af6082_28 e = .conflict ↔ conflictFacts check_4a43c0af6082_28 e :=
  conflict_iff check_4a43c0af6082_28 e
example : tests check_4a43c0af6082_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第四十一条（节选）　有条件使用再生水的地区，禁止将自来水作为城市道路清扫、城市绿化和城市景观用水。
直接禁止行为
-/
def check_4a43c0af6082_41 : Rule := ⟨.direct, "有条件使用再生水的地区，", "", "将自来水作为城市道路清扫、城市绿化和城市景观用水"⟩
theorem rule_4a43c0af6082_41 (e : Evidence) :
    review check_4a43c0af6082_41 e = .conflict ↔ conflictFacts check_4a43c0af6082_41 e :=
  conflict_iff check_4a43c0af6082_41 e
example : tests check_4a43c0af6082_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第四十八条（节选）　城镇居民的生活废弃物不得随意倾倒、抛洒和堆放。
直接禁止行为
-/
def check_4a43c0af6082_48 : Rule := ⟨.direct, "城镇居民的生活废弃物", "", "随意倾倒、抛洒和堆放"⟩
theorem rule_4a43c0af6082_48 (e : Evidence) :
    review check_4a43c0af6082_48 e = .conflict ↔ conflictFacts check_4a43c0af6082_48 e :=
  conflict_iff check_4a43c0af6082_48 e
example : tests check_4a43c0af6082_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50503d2c55e1
原文节选
第二十八条（节选）　采用一次性投票选举村民委员会成员的，同一张选票不得选同一候选人或者其他登记参加选举的村民担任两种以上的职务。
直接禁止行为
-/
def check_6171613955d9_28 : Rule := ⟨.direct, "采用一次性投票选举村民委员会成员的，同一张选票", "", "选同一候选人或者其他登记参加选举的村民担任两种以上的职务"⟩
theorem rule_6171613955d9_28 (e : Evidence) :
    review check_6171613955d9_28 e = .conflict ↔ conflictFacts check_6171613955d9_28 e :=
  conflict_iff check_6171613955d9_28 e
example : tests check_6171613955d9_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第三十三条（节选）　禁止生产经营假、劣种苗。
直接禁止行为
-/
def check_72699bfb0296_33 : Rule := ⟨.direct, "", "", "生产经营假、劣种苗"⟩
theorem rule_72699bfb0296_33 (e : Evidence) :
    review check_72699bfb0296_33 e = .conflict ↔ conflictFacts check_72699bfb0296_33 e :=
  conflict_iff check_72699bfb0296_33 e
example : tests check_72699bfb0296_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第七条（节选）　任何单位和个人不得支持、包庇生产、销售假冒伪劣商品的行为；
直接禁止行为
-/
def check_bcf33b333e4e_7 : Rule := ⟨.direct, "任何单位和个人", "", "支持、包庇生产、销售假冒伪劣商品的行为"⟩
theorem rule_bcf33b333e4e_7 (e : Evidence) :
    review check_bcf33b333e4e_7 e = .conflict ↔ conflictFacts check_bcf33b333e4e_7 e :=
  conflict_iff check_bcf33b333e4e_7 e
example : tests check_bcf33b333e4e_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第十一条（节选）　禁止利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为。
直接禁止行为
-/
def check_b3cc62ac21d0_11 : Rule := ⟨.direct, "", "", "利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为"⟩
theorem rule_b3cc62ac21d0_11 (e : Evidence) :
    review check_b3cc62ac21d0_11 e = .conflict ↔ conflictFacts check_b3cc62ac21d0_11 e :=
  conflict_iff check_b3cc62ac21d0_11 e
example : tests check_b3cc62ac21d0_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第二十四条（节选）　不符合强制性标准的产品、服务不得生产、销售、进口或者提供。
直接禁止行为
-/
def check_b3cc62ac21d0_24 : Rule := ⟨.direct, "不符合强制性标准的产品、服务", "", "生产、销售、进口或者提供"⟩
theorem rule_b3cc62ac21d0_24 (e : Evidence) :
    review check_b3cc62ac21d0_24 e = .conflict ↔ conflictFacts check_b3cc62ac21d0_24 e :=
  conflict_iff check_b3cc62ac21d0_24 e
example : tests check_b3cc62ac21d0_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第二十九条（节选）　禁止篡改、损毁、伪造档案。
直接禁止行为
-/
def check_bc9a48e43f00_29 : Rule := ⟨.direct, "", "", "篡改、损毁、伪造档案"⟩
theorem rule_bc9a48e43f00_29 (e : Evidence) :
    review check_bc9a48e43f00_29 e = .conflict ↔ conflictFacts check_bc9a48e43f00_29 e :=
  conflict_iff check_bc9a48e43f00_29 e
example : tests check_bc9a48e43f00_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第三条（节选）　禁止基于残疾的歧视。
直接禁止行为
-/
def check_f9605f80d088_3 : Rule := ⟨.direct, "", "", "基于残疾的歧视"⟩
theorem rule_f9605f80d088_3 (e : Evidence) :
    review check_f9605f80d088_3 e = .conflict ↔ conflictFacts check_f9605f80d088_3 e :=
  conflict_iff check_f9605f80d088_3 e
example : tests check_f9605f80d088_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第三十三条（节选）　国家机关、社会团体、企业事业单位、民办非企业单位在职工的招用、转正、晋级、职称评定、劳动报酬、生活福利、休息休假、社会保险等方面，不得歧视残疾人。
直接禁止行为
-/
def check_f9605f80d088_33 : Rule := ⟨.direct, "国家机关、社会团体、企业事业单位、民办非企业单位在职工的招用、转正、晋级、职称评定、劳动报酬、生活福利、休息休假、社会保险等方面，", "", "歧视残疾人"⟩
theorem rule_f9605f80d088_33 (e : Evidence) :
    review check_f9605f80d088_33 e = .conflict ↔ conflictFacts check_f9605f80d088_33 e :=
  conflict_iff check_f9605f80d088_33 e
example : tests check_f9605f80d088_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第十五条（节选）　其他任何组织或者个人不得以任何方式向社会发布公众气象预报和气象灾害预警信息。
直接禁止行为
-/
def check_5b1655f14cd9_15 : Rule := ⟨.direct, "其他任何组织或者个人", "", "以任何方式向社会发布公众气象预报和气象灾害预警信息"⟩
theorem rule_5b1655f14cd9_15 (e : Evidence) :
    review check_5b1655f14cd9_15 e = .conflict ↔ conflictFacts check_5b1655f14cd9_15 e :=
  conflict_iff check_5b1655f14cd9_15 e
example : tests check_5b1655f14cd9_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第十九条（节选）　禁止毁林、毁草开垦和采集发菜。
直接禁止行为
-/
def check_bf5fd5d5fa35_19 : Rule := ⟨.direct, "", "", "毁林、毁草开垦和采集发菜"⟩
theorem rule_bf5fd5d5fa35_19 (e : Evidence) :
    review check_bf5fd5d5fa35_19 e = .conflict ↔ conflictFacts check_bf5fd5d5fa35_19 e :=
  conflict_iff check_bf5fd5d5fa35_19 e
example : tests check_bf5fd5d5fa35_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a042089cae4f6d
原文节选
第二十二条（节选）　禁止在二十五度以上陡坡地开垦种植农作物。
直接禁止行为
-/
def check_bf5fd5d5fa35_22 : Rule := ⟨.direct, "", "", "在二十五度以上陡坡地开垦种植农作物"⟩
theorem rule_bf5fd5d5fa35_22 (e : Evidence) :
    review check_bf5fd5d5fa35_22 e = .conflict ↔ conflictFacts check_bf5fd5d5fa35_22 e :=
  conflict_iff check_bf5fd5d5fa35_22 e
example : tests check_bf5fd5d5fa35_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第十一条（节选）　禁止在河道内依法划定的砂石禁采区采砂、无证采砂、未按照批准的范围和作业方式采砂等非法采砂行为。
直接禁止行为
-/
def check_644bd831af48_11 : Rule := ⟨.direct, "", "", "在河道内依法划定的砂石禁采区采砂、无证采砂、未按照批准的范围和作业方式采砂等非法采砂行为"⟩
theorem rule_644bd831af48_11 (e : Evidence) :
    review check_644bd831af48_11 e = .conflict ↔ conflictFacts check_644bd831af48_11 e :=
  conflict_iff check_644bd831af48_11 e
example : tests check_644bd831af48_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第三十二条（节选）　船舶、浮动设施的所有人或者经营人，不得聘用无适任证书或者其他适任证件的人员担任船员；
直接禁止行为
-/
def check_644bd831af48_32 : Rule := ⟨.direct, "船舶、浮动设施的所有人或者经营人，", "", "聘用无适任证书或者其他适任证件的人员担任船员"⟩
theorem rule_644bd831af48_32 (e : Evidence) :
    review check_644bd831af48_32 e = .conflict ↔ conflictFacts check_644bd831af48_32 e :=
  conflict_iff check_644bd831af48_32 e
example : tests check_644bd831af48_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第十六条（节选）　禁止损毁堤防、护岸、闸坝等水工程建筑物和防汛设施、水文监测和测量设施、河岸地质监测设施以及通信照明等设施。
直接禁止行为
-/
def check_e2029201b2bb_16 : Rule := ⟨.direct, "", "", "损毁堤防、护岸、闸坝等水工程建筑物和防汛设施、水文监测和测量设施、河岸地质监测设施以及通信照明等设施"⟩
theorem rule_e2029201b2bb_16 (e : Evidence) :
    review check_e2029201b2bb_16 e = .conflict ↔ conflictFacts check_e2029201b2bb_16 e :=
  conflict_iff check_e2029201b2bb_16 e
example : tests check_e2029201b2bb_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第十八条（节选）　江河的故道、旧堤、原有工程设施等，不得擅自填堵、占用或者拆毁。
擅自行为限制
-/
def check_e2029201b2bb_18 : Rule := ⟨.unilateral, "江河的故道、旧堤、原有工程设施等，", "擅自", "填堵、占用或者拆毁"⟩
theorem rule_e2029201b2bb_18 (e : Evidence) :
    review check_e2029201b2bb_18 e = .conflict ↔ conflictFacts check_e2029201b2bb_18 e :=
  conflict_iff check_e2029201b2bb_18 e
example : tests check_e2029201b2bb_18 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第十九条（节选）　禁止非法侵占和违法利用、占用江河湖泊水域和岸线、围湖造地、围垦河道、填埋河湖。
直接禁止行为
-/
def check_e2029201b2bb_19 : Rule := ⟨.direct, "", "", "非法侵占和违法利用、占用江河湖泊水域和岸线、围湖造地、围垦河道、填埋河湖"⟩
theorem rule_e2029201b2bb_19 (e : Evidence) :
    review check_e2029201b2bb_19 e = .conflict ↔ conflictFacts check_e2029201b2bb_19 e :=
  conflict_iff check_e2029201b2bb_19 e
example : tests check_e2029201b2bb_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第三十一条（节选）　未达成协议，不得单方面发放河道采砂许可证。
直接禁止行为
-/
def check_e2029201b2bb_31 : Rule := ⟨.direct, "未达成协议，", "", "单方面发放河道采砂许可证"⟩
theorem rule_e2029201b2bb_31 (e : Evidence) :
    review check_e2029201b2bb_31 e = .conflict ↔ conflictFacts check_e2029201b2bb_31 e :=
  conflict_iff check_e2029201b2bb_31 e
example : tests check_e2029201b2bb_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第三十三条（节选）　不得擅自在河道管理范围内堆放砂石料。
擅自行为限制
-/
def check_e2029201b2bb_33 : Rule := ⟨.unilateral, "", "擅自", "在河道管理范围内堆放砂石料"⟩
theorem rule_e2029201b2bb_33 (e : Evidence) :
    review check_e2029201b2bb_33 e = .conflict ↔ conflictFacts check_e2029201b2bb_33 e :=
  conflict_iff check_e2029201b2bb_33 e
example : tests check_e2029201b2bb_33 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第四十条（节选）　禁止在建筑的公共门厅、疏散走道、楼梯间、安全出口停放电动车或者为电动车充电。
直接禁止行为
-/
def check_94c68ecf1065_40 : Rule := ⟨.direct, "", "", "在建筑的公共门厅、疏散走道、楼梯间、安全出口停放电动车或者为电动车充电"⟩
theorem rule_94c68ecf1065_40 (e : Evidence) :
    review check_94c68ecf1065_40 e = .conflict ↔ conflictFacts check_94c68ecf1065_40 e :=
  conflict_iff check_94c68ecf1065_40 e
example : tests check_94c68ecf1065_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第四十三条（节选）　禁止在居民居住集中区、铁路沿线和人群密集等区域放飞孔明灯。
直接禁止行为
-/
def check_94c68ecf1065_43 : Rule := ⟨.direct, "", "", "在居民居住集中区、铁路沿线和人群密集等区域放飞孔明灯"⟩
theorem rule_94c68ecf1065_43 (e : Evidence) :
    review check_94c68ecf1065_43 e = .conflict ↔ conflictFacts check_94c68ecf1065_43 e :=
  conflict_iff check_94c68ecf1065_43 e
example : tests check_94c68ecf1065_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第六十六条（节选）　国家综合性消防救援队、专职消防队扑救火灾、应急救援，不得收取任何费用。
直接禁止行为
-/
def check_94c68ecf1065_66 : Rule := ⟨.direct, "国家综合性消防救援队、专职消防队扑救火灾、应急救援，", "", "收取任何费用"⟩
theorem rule_94c68ecf1065_66 (e : Evidence) :
    review check_94c68ecf1065_66 e = .conflict ↔ conflictFacts check_94c68ecf1065_66 e :=
  conflict_iff check_94c68ecf1065_66 e
example : tests check_94c68ecf1065_66 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文节选
第十条（节选）　禁止伪造、买卖、转让或者租借清真食品标志牌。
直接禁止行为
-/
def check_feaacc421ac2_10 : Rule := ⟨.direct, "", "", "伪造、买卖、转让或者租借清真食品标志牌"⟩
theorem rule_feaacc421ac2_10 (e : Evidence) :
    review check_feaacc421ac2_10 e = .conflict ↔ conflictFacts check_feaacc421ac2_10 e :=
  conflict_iff check_feaacc421ac2_10 e
example : tests check_feaacc421ac2_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文节选
第十三条（节选）　从事清真食品生产、加工、经营的单位和个人，不得发布含有虚假内容的清真食品广告。
直接禁止行为
-/
def check_feaacc421ac2_13 : Rule := ⟨.direct, "从事清真食品生产、加工、经营的单位和个人，", "", "发布含有虚假内容的清真食品广告"⟩
theorem rule_feaacc421ac2_13 (e : Evidence) :
    review check_feaacc421ac2_13 e = .conflict ↔ conflictFacts check_feaacc421ac2_13 e :=
  conflict_iff check_feaacc421ac2_13 e
example : tests check_feaacc421ac2_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省烟草专卖若干规定》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018064dd6db15ce1
原文节选
第四条（节选）　烟草专卖生产企业和烟草专卖批发企业，不得向无烟草专卖零售许可证的单位或者个人提供烟草制品。
直接禁止行为
-/
def check_a0dd52356138_4 : Rule := ⟨.direct, "烟草专卖生产企业和烟草专卖批发企业，", "", "向无烟草专卖零售许可证的单位或者个人提供烟草制品"⟩
theorem rule_a0dd52356138_4 (e : Evidence) :
    review check_a0dd52356138_4 e = .conflict ↔ conflictFacts check_a0dd52356138_4 e :=
  conflict_iff check_a0dd52356138_4 e
example : tests check_a0dd52356138_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第二十条（节选）　燃气经营者不得收取国家和本省规定之外的其他费用。
直接禁止行为
-/
def check_35cd305b4b5f_20 : Rule := ⟨.direct, "燃气经营者", "", "收取国家和本省规定之外的其他费用"⟩
theorem rule_35cd305b4b5f_20 (e : Evidence) :
    review check_35cd305b4b5f_20 e = .conflict ↔ conflictFacts check_35cd305b4b5f_20 e :=
  conflict_iff check_35cd305b4b5f_20 e
example : tests check_35cd305b4b5f_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7e384119b7
原文节选
第三十一条（节选）　生活饮用水相关设施的建设单位和为公众提供生活饮用水的机场、车站、医院、学校、宾馆、餐饮等公共场所、机构以及居民小区，不得采购、使用无卫生许可和不符合国家卫生标准的涉水产品。
直接禁止行为
-/
def check_793aa82f8cb6_31 : Rule := ⟨.direct, "生活饮用水相关设施的建设单位和为公众提供生活饮用水的机场、车站、医院、学校、宾馆、餐饮等公共场所、机构以及居民小区，", "", "采购、使用无卫生许可和不符合国家卫生标准的涉水产品"⟩
theorem rule_793aa82f8cb6_31 (e : Evidence) :
    review check_793aa82f8cb6_31 e = .conflict ↔ conflictFacts check_793aa82f8cb6_31 e :=
  conflict_iff check_793aa82f8cb6_31 e
example : tests check_793aa82f8cb6_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第二十八条（节选）　任何组织或者个人不得擅自改动或者迁移他人的电信线路及其他电信设施；
擅自行为限制
-/
def check_2b94c47f8c63_28 : Rule := ⟨.unilateral, "任何组织或者个人", "擅自", "改动或者迁移他人的电信线路及其他电信设施"⟩
theorem rule_2b94c47f8c63_28 (e : Evidence) :
    review check_2b94c47f8c63_28 e = .conflict ↔ conflictFacts check_2b94c47f8c63_28 e :=
  conflict_iff check_2b94c47f8c63_28 e
example : tests check_2b94c47f8c63_28 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第十三条（节选）　电网建设项目不得使用国家明令淘汰的电力设备和技术。
直接禁止行为
-/
def check_24a561237054_13 : Rule := ⟨.direct, "电网建设项目", "", "使用国家明令淘汰的电力设备和技术"⟩
theorem rule_24a561237054_13 (e : Evidence) :
    review check_24a561237054_13 e = .conflict ↔ conflictFacts check_24a561237054_13 e :=
  conflict_iff check_24a561237054_13 e
example : tests check_24a561237054_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第三十三条（节选）　通信、广播电视等线路设施与电网线路设施之间一般不得交叉跨越、搭挂。
直接禁止行为
-/
def check_24a561237054_33 : Rule := ⟨.direct, "通信、广播电视等线路设施与电网线路设施之间一般", "", "交叉跨越、搭挂"⟩
theorem rule_24a561237054_33 (e : Evidence) :
    review check_24a561237054_33 e = .conflict ↔ conflictFacts check_24a561237054_33 e :=
  conflict_iff check_24a561237054_33 e
example : tests check_24a561237054_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第十六条（节选）　严禁任何单位和个人违法开垦荒地。
直接禁止行为
-/
def check_ae6cbba6408a_16 : Rule := ⟨.direct, "", "", "任何单位和个人违法开垦荒地"⟩
theorem rule_ae6cbba6408a_16 (e : Evidence) :
    review check_ae6cbba6408a_16 e = .conflict ↔ conflictFacts check_ae6cbba6408a_16 e :=
  conflict_iff check_ae6cbba6408a_16 e
example : tests check_ae6cbba6408a_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第三十一条（节选）　单位和个人有保护流域内水工程的义务，不得侵占、毁坏堤防、护岸、防汛、水文监测、水文地质监测、水资源信息系统等工程设施。
直接禁止行为
-/
def check_ae6cbba6408a_31 : Rule := ⟨.direct, "单位和个人有保护流域内水工程的义务，", "", "侵占、毁坏堤防、护岸、防汛、水文监测、水文地质监测、水资源信息系统等工程设施"⟩
theorem rule_ae6cbba6408a_31 (e : Evidence) :
    review check_ae6cbba6408a_31 e = .conflict ↔ conflictFacts check_ae6cbba6408a_31 e :=
  conflict_iff check_ae6cbba6408a_31 e
example : tests check_ae6cbba6408a_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280febd35052
原文节选
第十二条（节选）　禁止药品零售企业销售终止妊娠药品（不包括避孕药品）。
直接禁止行为
-/
def check_53e39423bf9b_12 : Rule := ⟨.direct, "", "", "药品零售企业销售终止妊娠药品（不包括避孕药品）"⟩
theorem rule_53e39423bf9b_12 (e : Evidence) :
    review check_53e39423bf9b_12 e = .conflict ↔ conflictFacts check_53e39423bf9b_12 e :=
  conflict_iff check_53e39423bf9b_12 e
example : tests check_53e39423bf9b_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第九条（节选）　社会力量设立科学技术奖的，在奖励活动中不得收取任何费用。
直接禁止行为
-/
def check_f2dfcc3c08bb_9 : Rule := ⟨.direct, "社会力量设立科学技术奖的，在奖励活动中", "", "收取任何费用"⟩
theorem rule_f2dfcc3c08bb_9 (e : Evidence) :
    review check_f2dfcc3c08bb_9 e = .conflict ↔ conflictFacts check_f2dfcc3c08bb_9 e :=
  conflict_iff check_f2dfcc3c08bb_9 e
example : tests check_f2dfcc3c08bb_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第二十六条（节选）　捐赠资金不得用于红十字会机构及其在编人员的经费支出。
直接禁止行为
-/
def check_1fd4b000f950_26 : Rule := ⟨.direct, "捐赠资金", "", "用于红十字会机构及其在编人员的经费支出"⟩
theorem rule_1fd4b000f950_26 (e : Evidence) :
    review check_1fd4b000f950_26 e = .conflict ↔ conflictFacts check_1fd4b000f950_26 e :=
  conflict_iff check_1fd4b000f950_26 e
example : tests check_1fd4b000f950_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第三条（节选）　禁止歧视、侮辱、虐待或者遗弃老年人。
直接禁止行为
-/
def check_7f384622ee36_3 : Rule := ⟨.direct, "", "", "歧视、侮辱、虐待或者遗弃老年人"⟩
theorem rule_7f384622ee36_3 (e : Evidence) :
    review check_7f384622ee36_3 e = .conflict ↔ conflictFacts check_7f384622ee36_3 e :=
  conflict_iff check_7f384622ee36_3 e
example : tests check_7f384622ee36_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第三十四条（节选）　禁止诱导、欺骗、强迫或者变相强迫老年人消费。
直接禁止行为
-/
def check_7f384622ee36_34 : Rule := ⟨.direct, "", "", "诱导、欺骗、强迫或者变相强迫老年人消费"⟩
theorem rule_7f384622ee36_34 (e : Evidence) :
    review check_7f384622ee36_34 e = .conflict ↔ conflictFacts check_7f384622ee36_34 e :=
  conflict_iff check_7f384622ee36_34 e
example : tests check_7f384622ee36_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第二十条（节选）　职工代表依法行使权利，任何组织或者个人不得阻挠、压制和打击报复。
直接禁止行为
-/
def check_90463e8bf2b2_20 : Rule := ⟨.direct, "职工代表依法行使权利，任何组织或者个人", "", "阻挠、压制和打击报复"⟩
theorem rule_90463e8bf2b2_20 (e : Evidence) :
    review check_90463e8bf2b2_20 e = .conflict ↔ conflictFacts check_90463e8bf2b2_20 e :=
  conflict_iff check_90463e8bf2b2_20 e
example : tests check_90463e8bf2b2_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184645801a17ae0
原文节选
第三十二条（节选）　公司制企业的职工代表大会、股东大会、董事会依法分别行使职权，不得以股东会、董事会替代职工代表大会。
直接禁止行为
-/
def check_90463e8bf2b2_32 : Rule := ⟨.direct, "公司制企业的职工代表大会、股东大会、董事会依法分别行使职权，", "", "以股东会、董事会替代职工代表大会"⟩
theorem rule_90463e8bf2b2_32 (e : Evidence) :
    review check_90463e8bf2b2_32 e = .conflict ↔ conflictFacts check_90463e8bf2b2_32 e :=
  conflict_iff check_90463e8bf2b2_32 e
example : tests check_90463e8bf2b2_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第十一条（节选）　自然保护区的性质、范围、界线和隶属关系一经确定，任何单位和个人不得随意改变。
直接禁止行为
-/
def check_a20a495ffee9_11 : Rule := ⟨.direct, "自然保护区的性质、范围、界线和隶属关系一经确定，任何单位和个人", "", "随意改变"⟩
theorem rule_a20a495ffee9_11 (e : Evidence) :
    review check_a20a495ffee9_11 e = .conflict ↔ conflictFacts check_a20a495ffee9_11 e :=
  conflict_iff check_a20a495ffee9_11 e
example : tests check_a20a495ffee9_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb68882273016898a5707d027a
原文节选
第十六条（节选）　严禁开设与自然保护区保护方向不一致的参观、旅游项目。
直接禁止行为
-/
def check_a20a495ffee9_16 : Rule := ⟨.direct, "", "", "开设与自然保护区保护方向不一致的参观、旅游项目"⟩
theorem rule_a20a495ffee9_16 (e : Evidence) :
    review check_a20a495ffee9_16 e = .conflict ↔ conflictFacts check_a20a495ffee9_16 e :=
  conflict_iff check_a20a495ffee9_16 e
example : tests check_a20a495ffee9_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281205c6528d
原文节选
第十一条（节选）　不具备行政执法主体资格的单位不得行使行政执法权。
直接禁止行为
-/
def check_36cd3de60d74_11 : Rule := ⟨.direct, "不具备行政执法主体资格的单位", "", "行使行政执法权"⟩
theorem rule_36cd3de60d74_11 (e : Evidence) :
    review check_36cd3de60d74_11 e = .conflict ↔ conflictFacts check_36cd3de60d74_11 e :=
  conflict_iff check_36cd3de60d74_11 e
example : tests check_36cd3de60d74_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文节选
第十五条（节选）　以净重计量收费的商品，不得将异物计入商品量值。
直接禁止行为
-/
def check_93924bd2c634_15 : Rule := ⟨.direct, "以净重计量收费的商品，", "", "将异物计入商品量值"⟩
theorem rule_93924bd2c634_15 (e : Evidence) :
    review check_93924bd2c634_15 e = .conflict ↔ conflictFacts check_93924bd2c634_15 e :=
  conflict_iff check_93924bd2c634_15 e
example : tests check_93924bd2c634_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第二十三条（节选）　其他机动车不得喷涂、安装、使用上述车辆专用的或者与其相类似的标志图案、警报器或者标志灯具。
直接禁止行为
-/
def check_00d78b626194_23 : Rule := ⟨.direct, "其他机动车", "", "喷涂、安装、使用上述车辆专用的或者与其相类似的标志图案、警报器或者标志灯具"⟩
theorem rule_00d78b626194_23 (e : Evidence) :
    review check_00d78b626194_23 e = .conflict ↔ conflictFacts check_00d78b626194_23 e :=
  conflict_iff check_00d78b626194_23 e
example : tests check_00d78b626194_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第二十六条（节选）　禁止机动车安装和使用妨碍行人或者其他车辆安全通行的照明、音响以及影响交通技术监控设备正常运行的装置和材料。
直接禁止行为
-/
def check_00d78b626194_26 : Rule := ⟨.direct, "", "", "机动车安装和使用妨碍行人或者其他车辆安全通行的照明、音响以及影响交通技术监控设备正常运行的装置和材料"⟩
theorem rule_00d78b626194_26 (e : Evidence) :
    review check_00d78b626194_26 e = .conflict ↔ conflictFacts check_00d78b626194_26 e :=
  conflict_iff check_00d78b626194_26 e
example : tests check_00d78b626194_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第四十二条（节选）　电动自行车、残疾人机动轮椅车号牌和行驶证不得转借、挪用、涂改。
直接禁止行为
-/
def check_00d78b626194_42 : Rule := ⟨.direct, "电动自行车、残疾人机动轮椅车号牌和行驶证", "", "转借、挪用、涂改"⟩
theorem rule_00d78b626194_42 (e : Evidence) :
    review check_00d78b626194_42 e = .conflict ↔ conflictFacts check_00d78b626194_42 e :=
  conflict_iff check_00d78b626194_42 e
example : tests check_00d78b626194_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第五十九条（节选）　在允许机动车进出非机动车道、人行道的路段，机动车进出时不得妨碍非机动车、行人正常通行。
直接禁止行为
-/
def check_00d78b626194_59 : Rule := ⟨.direct, "在允许机动车进出非机动车道、人行道的路段，机动车进出时", "", "妨碍非机动车、行人正常通行"⟩
theorem rule_00d78b626194_59 (e : Evidence) :
    review check_00d78b626194_59 e = .conflict ↔ conflictFacts check_00d78b626194_59 e :=
  conflict_iff check_00d78b626194_59 e
example : tests check_00d78b626194_59 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第七十四条（节选）　非机动车、拖拉机、轮式专用机械车、铰接式客车、全挂拖斗车以及其他设计最高时速低于七十公里的机动车，不得进入高速公路。
直接禁止行为
-/
def check_00d78b626194_74 : Rule := ⟨.direct, "非机动车、拖拉机、轮式专用机械车、铰接式客车、全挂拖斗车以及其他设计最高时速低于七十公里的机动车，", "", "进入高速公路"⟩
theorem rule_00d78b626194_74 (e : Evidence) :
    review check_00d78b626194_74 e = .conflict ↔ conflictFacts check_00d78b626194_74 e :=
  conflict_iff check_00d78b626194_74 e
example : tests check_00d78b626194_74 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第一百条（节选）　任何单位不得给公安机关交通管理部门下达或者变相下达罚款指标；
直接禁止行为
-/
def check_00d78b626194_100 : Rule := ⟨.direct, "任何单位", "", "给公安机关交通管理部门下达或者变相下达罚款指标"⟩
theorem rule_00d78b626194_100 (e : Evidence) :
    review check_00d78b626194_100 e = .conflict ↔ conflictFacts check_00d78b626194_100 e :=
  conflict_iff check_00d78b626194_100 e
example : tests check_00d78b626194_100 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第十七条（节选）　地震监测台网和地震预警系统不得擅自中止或者终止运行；
擅自行为限制
-/
def check_6f8d478bc6cb_17 : Rule := ⟨.unilateral, "地震监测台网和地震预警系统", "擅自", "中止或者终止运行"⟩
theorem rule_6f8d478bc6cb_17 (e : Evidence) :
    review check_6f8d478bc6cb_17 e = .conflict ↔ conflictFacts check_6f8d478bc6cb_17 e :=
  conflict_iff check_6f8d478bc6cb_17 e
example : tests check_6f8d478bc6cb_17 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第十一条（节选）　不得歪曲和滥用调查成果；
直接禁止行为
-/
def check_3ff8b573fae6_11 : Rule := ⟨.direct, "", "", "歪曲和滥用调查成果"⟩
theorem rule_3ff8b573fae6_11 (e : Evidence) :
    review check_3ff8b573fae6_11 e = .conflict ↔ conflictFacts check_3ff8b573fae6_11 e :=
  conflict_iff check_3ff8b573fae6_11 e
example : tests check_3ff8b573fae6_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第五十一条（节选）　禁止以歪曲、贬损等方式使用非物质文化遗产。
直接禁止行为
-/
def check_3ff8b573fae6_51 : Rule := ⟨.direct, "", "", "以歪曲、贬损等方式使用非物质文化遗产"⟩
theorem rule_3ff8b573fae6_51 (e : Evidence) :
    review check_3ff8b573fae6_51 e = .conflict ↔ conflictFacts check_3ff8b573fae6_51 e :=
  conflict_iff check_3ff8b573fae6_51 e
example : tests check_3ff8b573fae6_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第七条（节选）　新设立的风景名胜区与自然保护区不得重合或者交叉。
直接禁止行为
-/
def check_32153ea0e1b6_7 : Rule := ⟨.direct, "新设立的风景名胜区与自然保护区", "", "重合或者交叉"⟩
theorem rule_32153ea0e1b6_7 (e : Evidence) :
    review check_32153ea0e1b6_7 e = .conflict ↔ conflictFacts check_32153ea0e1b6_7 e :=
  conflict_iff check_32153ea0e1b6_7 e
example : tests check_32153ea0e1b6_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第四条（节选）　中小学校、幼儿园周边二百米范围内不得确定为食品小摊点经营活动区域。
直接禁止行为
-/
def check_7331dedaea1a_4 : Rule := ⟨.direct, "中小学校、幼儿园周边二百米范围内", "", "确定为食品小摊点经营活动区域"⟩
theorem rule_7331dedaea1a_4 (e : Evidence) :
    review check_7331dedaea1a_4 e = .conflict ↔ conflictFacts check_7331dedaea1a_4 e :=
  conflict_iff check_7331dedaea1a_4 e
example : tests check_7331dedaea1a_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第六条（节选）　核发登记证（卡）不得收取任何费用。
直接禁止行为
-/
def check_7331dedaea1a_6 : Rule := ⟨.direct, "核发登记证（卡）", "", "收取任何费用"⟩
theorem rule_7331dedaea1a_6 (e : Evidence) :
    review check_7331dedaea1a_6 e = .conflict ↔ conflictFacts check_7331dedaea1a_6 e :=
  conflict_iff check_7331dedaea1a_6 e
example : tests check_7331dedaea1a_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省食品小作坊小经营店小摊点监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705265efe06de
原文节选
第四十八条（节选）　被吊销登记证（卡）的食品小作坊、小经营店和小摊点，其负责人自处罚决定作出之日起五年内不得从事食品生产经营活动。
直接禁止行为
-/
def check_7331dedaea1a_48 : Rule := ⟨.direct, "被吊销登记证（卡）的食品小作坊、小经营店和小摊点，其负责人自处罚决定作出之日起五年内", "", "从事食品生产经营活动"⟩
theorem rule_7331dedaea1a_48 (e : Evidence) :
    review check_7331dedaea1a_48 e = .conflict ↔ conflictFacts check_7331dedaea1a_48 e :=
  conflict_iff check_7331dedaea1a_48 e
example : tests check_7331dedaea1a_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第二十六条（节选）　管委会工作人员不得在风景名胜区内的企业兼职。
直接禁止行为
-/
def check_d24f97614274_26 : Rule := ⟨.direct, "管委会工作人员", "", "在风景名胜区内的企业兼职"⟩
theorem rule_d24f97614274_26 (e : Evidence) :
    review check_d24f97614274_26 e = .conflict ↔ conflictFacts check_d24f97614274_26 e :=
  conflict_iff check_d24f97614274_26 e
example : tests check_d24f97614274_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第三十条（节选）　禁止在二十五度以上陡坡地开垦种植农作物。
直接禁止行为
-/
def check_480693c61ae8_30 : Rule := ⟨.direct, "", "", "在二十五度以上陡坡地开垦种植农作物"⟩
theorem rule_480693c61ae8_30 (e : Evidence) :
    review check_480693c61ae8_30 e = .conflict ↔ conflictFacts check_480693c61ae8_30 e :=
  conflict_iff check_480693c61ae8_30 e
example : tests check_480693c61ae8_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第四十九条（节选）　禁止在黄河流域禁采区和禁采期从事采砂活动。
直接禁止行为
-/
def check_480693c61ae8_49 : Rule := ⟨.direct, "", "", "在黄河流域禁采区和禁采期从事采砂活动"⟩
theorem rule_480693c61ae8_49 (e : Evidence) :
    review check_480693c61ae8_49 e = .conflict ↔ conflictFacts check_480693c61ae8_49 e :=
  conflict_iff check_480693c61ae8_49 e
example : tests check_480693c61ae8_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第十一条（节选）　任何单位和个人，不得擅自移动保护区的界标。
擅自行为限制
-/
def check_1e1f4e18ed9e_11 : Rule := ⟨.unilateral, "任何单位和个人，", "擅自", "移动保护区的界标"⟩
theorem rule_1e1f4e18ed9e_11 (e : Evidence) :
    review check_1e1f4e18ed9e_11 e = .conflict ↔ conflictFacts check_1e1f4e18ed9e_11 e :=
  conflict_iff check_1e1f4e18ed9e_11 e
example : tests check_1e1f4e18ed9e_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第十二条（节选）　禁止任何人进入保护区的核心区。
直接禁止行为
-/
def check_1e1f4e18ed9e_12 : Rule := ⟨.direct, "", "", "任何人进入保护区的核心区"⟩
theorem rule_1e1f4e18ed9e_12 (e : Evidence) :
    review check_1e1f4e18ed9e_12 e = .conflict ↔ conflictFacts check_1e1f4e18ed9e_12 e :=
  conflict_iff check_1e1f4e18ed9e_12 e
example : tests check_1e1f4e18ed9e_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第十三条（节选）　禁止在保护区的缓冲区开展旅游和生产经营活动。
直接禁止行为
-/
def check_1e1f4e18ed9e_13 : Rule := ⟨.direct, "", "", "在保护区的缓冲区开展旅游和生产经营活动"⟩
theorem rule_1e1f4e18ed9e_13 (e : Evidence) :
    review check_1e1f4e18ed9e_13 e = .conflict ↔ conflictFacts check_1e1f4e18ed9e_13 e :=
  conflict_iff check_1e1f4e18ed9e_13 e
example : tests check_1e1f4e18ed9e_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第十四条（节选）　严禁开设与保护区保护方向不一致的参观、旅游项目。
直接禁止行为
-/
def check_1e1f4e18ed9e_14 : Rule := ⟨.direct, "", "", "开设与保护区保护方向不一致的参观、旅游项目"⟩
theorem rule_1e1f4e18ed9e_14 (e : Evidence) :
    review check_1e1f4e18ed9e_14 e = .conflict ↔ conflictFacts check_1e1f4e18ed9e_14 e :=
  conflict_iff check_1e1f4e18ed9e_14 e
example : tests check_1e1f4e18ed9e_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第十七条（节选）　禁止在保护区引入外来野生植物；
直接禁止行为
-/
def check_1e1f4e18ed9e_17 : Rule := ⟨.direct, "", "", "在保护区引入外来野生植物"⟩
theorem rule_1e1f4e18ed9e_17 (e : Evidence) :
    review check_1e1f4e18ed9e_17 e = .conflict ↔ conflictFacts check_1e1f4e18ed9e_17 e :=
  conflict_iff check_1e1f4e18ed9e_17 e
example : tests check_1e1f4e18ed9e_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
