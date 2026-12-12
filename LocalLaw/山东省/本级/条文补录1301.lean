import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《山东省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c465610541
原文节选
第二十条（节选）　继续教育经费实行专款专用，不得截留、侵占、挪用。
直接禁止行为
-/
def check_b2caf5d37421_20 : Rule := ⟨.direct, "继续教育经费实行专款专用，", "", "截留、侵占、挪用"⟩
theorem rule_b2caf5d37421_20 (e : Evidence) :
    review check_b2caf5d37421_20 e = .conflict ↔ conflictFacts check_b2caf5d37421_20 e :=
  conflict_iff check_b2caf5d37421_20 e
example : tests check_b2caf5d37421_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省东平湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb05764b4eb1
原文节选
第十八条（节选）　未配备污染物集中收集、存储设施的机动船舶，不得进入东平湖和大清河。
直接禁止行为
-/
def check_600ca6f4045e_18 : Rule := ⟨.direct, "未配备污染物集中收集、存储设施的机动船舶，", "", "进入东平湖和大清河"⟩
theorem rule_600ca6f4045e_18 (e : Evidence) :
    review check_600ca6f4045e_18 e = .conflict ↔ conflictFacts check_600ca6f4045e_18 e :=
  conflict_iff check_600ca6f4045e_18 e
example : tests check_600ca6f4045e_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第三十六条（节选）　学校、教师不得违反国家规定收取费用；
直接禁止行为
-/
def check_98ff8c4e68c3_36 : Rule := ⟨.direct, "学校、教师", "", "违反国家规定收取费用"⟩
theorem rule_98ff8c4e68c3_36 (e : Evidence) :
    review check_98ff8c4e68c3_36 e = .conflict ↔ conflictFacts check_98ff8c4e68c3_36 e :=
  conflict_iff check_98ff8c4e68c3_36 e
example : tests check_98ff8c4e68c3_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第三十九条（节选）　教师在教育教学工作中不得歧视学生；
直接禁止行为
-/
def check_98ff8c4e68c3_39 : Rule := ⟨.direct, "教师在教育教学工作中", "", "歧视学生"⟩
theorem rule_98ff8c4e68c3_39 (e : Evidence) :
    review check_98ff8c4e68c3_39 e = .conflict ↔ conflictFacts check_98ff8c4e68c3_39 e :=
  conflict_iff check_98ff8c4e68c3_39 e
example : tests check_98ff8c4e68c3_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce41c30e39
原文节选
第五十五条（节选）　任何组织和个人不得以任何形式强迫学校、教师、学生订购或者统一组织征订教学辅导材料及报刊；
直接禁止行为
-/
def check_98ff8c4e68c3_55 : Rule := ⟨.direct, "任何组织和个人", "", "以任何形式强迫学校、教师、学生订购或者统一组织征订教学辅导材料及报刊"⟩
theorem rule_98ff8c4e68c3_55 (e : Evidence) :
    review check_98ff8c4e68c3_55 e = .conflict ↔ conflictFacts check_98ff8c4e68c3_55 e :=
  conflict_iff check_98ff8c4e68c3_55 e
example : tests check_98ff8c4e68c3_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省乡镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818181809294018193a3d0e50dc7
原文节选
第五条（节选）　乡镇人民代表大会主席、副主席不得担任国家行政机关的职务；
直接禁止行为
-/
def check_f76d631a3164_5 : Rule := ⟨.direct, "乡镇人民代表大会主席、副主席", "", "担任国家行政机关的职务"⟩
theorem rule_f76d631a3164_5 (e : Evidence) :
    review check_f76d631a3164_5 e = .conflict ↔ conflictFacts check_f76d631a3164_5 e :=
  conflict_iff check_f76d631a3164_5 e
example : tests check_f76d631a3164_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省人民代表大会常务委员会制定地方性法规听证规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed932b7ec5cbf
原文节选
第八条（节选）　省人民代表大会各专门委员会、省人民代表大会常务委员会工作机构一般不得就相同事项重复举行立法听证会。
直接禁止行为
-/
def check_a853768c455c_8 : Rule := ⟨.direct, "省人民代表大会各专门委员会、省人民代表大会常务委员会工作机构一般", "", "就相同事项重复举行立法听证会"⟩
theorem rule_a853768c455c_8 (e : Evidence) :
    review check_a853768c455c_8 e = .conflict ↔ conflictFacts check_a853768c455c_8 e :=
  conflict_iff check_a853768c455c_8 e
example : tests check_a853768c455c_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第十三条（节选）　职工代表依法行使民主权利，任何组织和个人不得压制、阻挠和打击报复。
直接禁止行为
-/
def check_fcd91a0acfee_13 : Rule := ⟨.direct, "职工代表依法行使民主权利，任何组织和个人", "", "压制、阻挠和打击报复"⟩
theorem rule_fcd91a0acfee_13 (e : Evidence) :
    review check_fcd91a0acfee_13 e = .conflict ↔ conflictFacts check_fcd91a0acfee_13 e :=
  conflict_iff check_fcd91a0acfee_13 e
example : tests check_fcd91a0acfee_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第十条（节选）　禁止在市场准入、融资借贷、招标投标、政府采购等领域设置不合理条件限制或者排斥非公有制市场主体。
直接禁止行为
-/
def check_6c39065599ce_10 : Rule := ⟨.direct, "", "", "在市场准入、融资借贷、招标投标、政府采购等领域设置不合理条件限制或者排斥非公有制市场主体"⟩
theorem rule_6c39065599ce_10 (e : Evidence) :
    review check_6c39065599ce_10 e = .conflict ↔ conflictFacts check_6c39065599ce_10 e :=
  conflict_iff check_6c39065599ce_10 e
example : tests check_6c39065599ce_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第十二条（节选）　严禁违反法定权限、条件、程序对市场主体的财产和企业经营者个人财产实施查封、扣押、冻结等行政强制措施；
直接禁止行为
-/
def check_6c39065599ce_12 : Rule := ⟨.direct, "", "", "违反法定权限、条件、程序对市场主体的财产和企业经营者个人财产实施查封、扣押、冻结等行政强制措施"⟩
theorem rule_6c39065599ce_12 (e : Evidence) :
    review check_6c39065599ce_12 e = .conflict ↔ conflictFacts check_6c39065599ce_12 e :=
  conflict_iff check_6c39065599ce_12 e
example : tests check_6c39065599ce_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019647f036431ef1
原文节选
第三十条（节选）　没有法律、法规、规章依据，不得增设政务服务事项的办理条件和环节。
直接禁止行为
-/
def check_6c39065599ce_30 : Rule := ⟨.direct, "没有法律、法规、规章依据，", "", "增设政务服务事项的办理条件和环节"⟩
theorem rule_6c39065599ce_30 (e : Evidence) :
    review check_6c39065599ce_30 e = .conflict ↔ conflictFacts check_6c39065599ce_30 e :=
  conflict_iff check_6c39065599ce_30 e
example : tests check_6c39065599ce_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第八条（节选）　预留的供热设施配套建设用地，任何单位和个人不得擅自占用或者改变用途。
擅自行为限制
-/
def check_a01acc47c94e_8 : Rule := ⟨.unilateral, "预留的供热设施配套建设用地，任何单位和个人", "擅自", "占用或者改变用途"⟩
theorem rule_a01acc47c94e_8 (e : Evidence) :
    review check_a01acc47c94e_8 e = .conflict ↔ conflictFacts check_a01acc47c94e_8 e :=
  conflict_iff check_a01acc47c94e_8 e
example : tests check_a01acc47c94e_8 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第十一条（节选）　在供热管网覆盖区域内，不得新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_a01acc47c94e_11 : Rule := ⟨.direct, "在供热管网覆盖区域内，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_a01acc47c94e_11 (e : Evidence) :
    review check_a01acc47c94e_11 e = .conflict ↔ conflictFacts check_a01acc47c94e_11 e :=
  conflict_iff check_a01acc47c94e_11 e
example : tests check_a01acc47c94e_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第十七条（节选）　供热企业不得转让、出借供热经营许可证。
直接禁止行为
-/
def check_a01acc47c94e_17 : Rule := ⟨.direct, "供热企业", "", "转让、出借供热经营许可证"⟩
theorem rule_a01acc47c94e_17 (e : Evidence) :
    review check_a01acc47c94e_17 e = .conflict ↔ conflictFacts check_a01acc47c94e_17 e :=
  conflict_iff check_a01acc47c94e_17 e
example : tests check_a01acc47c94e_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964807485316b1
原文节选
第二十条（节选）　供热企业不得延迟或者提前结束供热。
直接禁止行为
-/
def check_a01acc47c94e_20 : Rule := ⟨.direct, "供热企业", "", "延迟或者提前结束供热"⟩
theorem rule_a01acc47c94e_20 (e : Evidence) :
    review check_a01acc47c94e_20 e = .conflict ↔ conflictFacts check_a01acc47c94e_20 e :=
  conflict_iff check_a01acc47c94e_20 e
example : tests check_a01acc47c94e_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828e4d86bb4
原文节选
第三十五条（节选）　担任事业单位领导职务的科技人员不得利用职权侵占他人科技成果转化收益。
直接禁止行为
-/
def check_e048484a5eee_35 : Rule := ⟨.direct, "担任事业单位领导职务的科技人员", "", "利用职权侵占他人科技成果转化收益"⟩
theorem rule_e048484a5eee_35 (e : Evidence) :
    review check_e048484a5eee_35 e = .conflict ↔ conflictFacts check_e048484a5eee_35 e :=
  conflict_iff check_e048484a5eee_35 e
example : tests check_e048484a5eee_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742481ddd97382
原文节选
第二十条（节选）　超过公路、公路桥梁、公路隧道的限载、限高、限宽、限长标准的车辆，不得在公路、公路桥梁上或者公路隧道内行驶。
直接禁止行为
-/
def check_2dc39b38b2df_20 : Rule := ⟨.direct, "超过公路、公路桥梁、公路隧道的限载、限高、限宽、限长标准的车辆，", "", "在公路、公路桥梁上或者公路隧道内行驶"⟩
theorem rule_2dc39b38b2df_20 (e : Evidence) :
    review check_2dc39b38b2df_20 e = .conflict ↔ conflictFacts check_2dc39b38b2df_20 e :=
  conflict_iff check_2dc39b38b2df_20 e
example : tests check_2dc39b38b2df_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423e232ce6fac
原文节选
第十五条（节选）　禁止销售国家明令淘汰的或者假冒伪劣的农业机械产品。
直接禁止行为
-/
def check_cac238dd912a_15 : Rule := ⟨.direct, "", "", "销售国家明令淘汰的或者假冒伪劣的农业机械产品"⟩
theorem rule_cac238dd912a_15 (e : Evidence) :
    review check_cac238dd912a_15 e = .conflict ↔ conflictFacts check_cac238dd912a_15 e :=
  conflict_iff check_cac238dd912a_15 e
example : tests check_cac238dd912a_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc4e0f6b49b6
原文节选
第二十八条（节选）　禁止利用网络销售限制类农药。
直接禁止行为
-/
def check_f1aa2e44d4e4_28 : Rule := ⟨.direct, "", "", "利用网络销售限制类农药"⟩
theorem rule_f1aa2e44d4e4_28 (e : Evidence) :
    review check_f1aa2e44d4e4_28 e = .conflict ↔ conflictFacts check_f1aa2e44d4e4_28 e :=
  conflict_iff check_f1aa2e44d4e4_28 e
example : tests check_f1aa2e44d4e4_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省农村可再生能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017423def9b76f91
原文节选
第十五条（节选）　禁止生产、销售国家明令淘汰或者质量不合格的农村可再生能源产品。
直接禁止行为
-/
def check_32692cda7987_15 : Rule := ⟨.direct, "", "", "生产、销售国家明令淘汰或者质量不合格的农村可再生能源产品"⟩
theorem rule_32692cda7987_15 (e : Evidence) :
    review check_32692cda7987_15 e = .conflict ↔ conflictFacts check_32692cda7987_15 e :=
  conflict_iff check_32692cda7987_15 e
example : tests check_32692cda7987_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第九条（节选）　未经依法登记，不得以农民专业合作社的名义从事生产经营活动。
须事先办理手续
-/
def check_902dd3cdc014_9 : Rule := ⟨.prior .procedure, "未经依法登记，", "未经依法登记", "以农民专业合作社的名义从事生产经营活动"⟩
theorem rule_902dd3cdc014_9 (e : Evidence) :
    review check_902dd3cdc014_9 e = .conflict ↔ conflictFacts check_902dd3cdc014_9 e :=
  conflict_iff check_902dd3cdc014_9 e
example : tests check_902dd3cdc014_9 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017423de7d0772e2
原文节选
第十一条（节选）　成员不得以劳务、信用、自然人姓名、商誉、特许经营权或者设定担保的财产等作价出资。
直接禁止行为
-/
def check_902dd3cdc014_11 : Rule := ⟨.direct, "成员", "", "以劳务、信用、自然人姓名、商誉、特许经营权或者设定担保的财产等作价出资"⟩
theorem rule_902dd3cdc014_11 (e : Evidence) :
    review check_902dd3cdc014_11 e = .conflict ↔ conflictFacts check_902dd3cdc014_11 e :=
  conflict_iff check_902dd3cdc014_11 e
example : tests check_902dd3cdc014_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文节选
第八条（节选）　在建设控制地带内，不得建设危及文物安全的设施；
直接禁止行为
-/
def check_7effc0f8ff6e_8 : Rule := ⟨.direct, "在建设控制地带内，", "", "建设危及文物安全的设施"⟩
theorem rule_7effc0f8ff6e_8 (e : Evidence) :
    review check_7effc0f8ff6e_8 e = .conflict ↔ conflictFacts check_7effc0f8ff6e_8 e :=
  conflict_iff check_7effc0f8ff6e_8 e
example : tests check_7effc0f8ff6e_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文节选
第九条（节选）　禁止破坏性使用纪念地的纪念建筑物、遗址。
直接禁止行为
-/
def check_7effc0f8ff6e_9 : Rule := ⟨.direct, "", "", "破坏性使用纪念地的纪念建筑物、遗址"⟩
theorem rule_7effc0f8ff6e_9 (e : Evidence) :
    review check_7effc0f8ff6e_9 e = .conflict ↔ conflictFacts check_7effc0f8ff6e_9 e :=
  conflict_iff check_7effc0f8ff6e_9 e
example : tests check_7effc0f8ff6e_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省刘公岛甲午战争纪念地保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f65f6868
原文节选
第十一条（节选）　在纪念地保护范围内，禁止设置经营摊位和建设商业网点。
直接禁止行为
-/
def check_7effc0f8ff6e_11 : Rule := ⟨.direct, "在纪念地保护范围内，", "", "设置经营摊位和建设商业网点"⟩
theorem rule_7effc0f8ff6e_11 (e : Evidence) :
    review check_7effc0f8ff6e_11 e = .conflict ↔ conflictFacts check_7effc0f8ff6e_11 e :=
  conflict_iff check_7effc0f8ff6e_11 e
example : tests check_7effc0f8ff6e_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第十八条（节选）　劳动合同文本由用人单位和劳动者各执一份，用人单位不得替劳动者保管。
直接禁止行为
-/
def check_7912c8cb29ce_18 : Rule := ⟨.direct, "劳动合同文本由用人单位和劳动者各执一份，用人单位", "", "替劳动者保管"⟩
theorem rule_7912c8cb29ce_18 (e : Evidence) :
    review check_7912c8cb29ce_18 e = .conflict ↔ conflictFacts check_7912c8cb29ce_18 e :=
  conflict_iff check_7912c8cb29ce_18 e
example : tests check_7912c8cb29ce_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a039940ca
原文节选
第三十三条（节选）　企业制定的劳动规章制度不得与集体合同相抵触。
直接禁止行为
-/
def check_7912c8cb29ce_33 : Rule := ⟨.direct, "企业制定的劳动规章制度", "", "与集体合同相抵触"⟩
theorem rule_7912c8cb29ce_33 (e : Evidence) :
    review check_7912c8cb29ce_33 e = .conflict ↔ conflictFacts check_7912c8cb29ce_33 e :=
  conflict_iff check_7912c8cb29ce_33 e
example : tests check_7912c8cb29ce_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省南水北调条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93685181b
原文节选
第四十三条（节选）　禁止在南四湖、东平湖湖区进行人工投饵性的网箱养殖、围网养殖。
直接禁止行为
-/
def check_fc34e37477a7_43 : Rule := ⟨.direct, "", "", "在南四湖、东平湖湖区进行人工投饵性的网箱养殖、围网养殖"⟩
theorem rule_fc34e37477a7_43 (e : Evidence) :
    review check_fc34e37477a7_43 e = .conflict ↔ conflictFacts check_fc34e37477a7_43 e :=
  conflict_iff check_fc34e37477a7_43 e
example : tests check_fc34e37477a7_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b60828c3f45
原文节选
第三十四条（节选）　选举委员会不得调换或者增减。
直接禁止行为
-/
def check_1e09e07284c3_34 : Rule := ⟨.direct, "选举委员会", "", "调换或者增减"⟩
theorem rule_1e09e07284c3_34 (e : Evidence) :
    review check_1e09e07284c3_34 e = .conflict ↔ conflictFacts check_1e09e07284c3_34 e :=
  conflict_iff check_1e09e07284c3_34 e
example : tests check_1e09e07284c3_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9f13c0ab3
原文节选
第十三条（节选）　《司法鉴定许可证》不得涂改、出借、出租、转让。
直接禁止行为
-/
def check_980f8451f170_13 : Rule := ⟨.direct, "《司法鉴定许可证》", "", "涂改、出借、出租、转让"⟩
theorem rule_980f8451f170_13 (e : Evidence) :
    review check_980f8451f170_13 e = .conflict ↔ conflictFacts check_980f8451f170_13 e :=
  conflict_iff check_980f8451f170_13 e
example : tests check_980f8451f170_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第十五条（节选）　房地产开发企业和商品房承销机构不得销售不符合销售条件的商品房。
直接禁止行为
-/
def check_7ee3cbba4920_15 : Rule := ⟨.direct, "房地产开发企业和商品房承销机构", "", "销售不符合销售条件的商品房"⟩
theorem rule_7ee3cbba4920_15 (e : Evidence) :
    review check_7ee3cbba4920_15 e = .conflict ↔ conflictFacts check_7ee3cbba4920_15 e :=
  conflict_iff check_7ee3cbba4920_15 e
example : tests check_7ee3cbba4920_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第二十九条（节选）　禁止将危险废物混入建筑垃圾。
直接禁止行为
-/
def check_0655d78b77ae_29 : Rule := ⟨.direct, "", "", "将危险废物混入建筑垃圾"⟩
theorem rule_0655d78b77ae_29 (e : Evidence) :
    review check_0655d78b77ae_29 e = .conflict ↔ conflictFacts check_0655d78b77ae_29 e :=
  conflict_iff check_0655d78b77ae_29 e
example : tests check_0655d78b77ae_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb9ebc757a3
原文节选
第三十五条（节选）　禁止伪造、变造、转让许可证。
直接禁止行为
-/
def check_0655d78b77ae_35 : Rule := ⟨.direct, "", "", "伪造、变造、转让许可证"⟩
theorem rule_0655d78b77ae_35 (e : Evidence) :
    review check_0655d78b77ae_35 e = .conflict ↔ conflictFacts check_0655d78b77ae_35 e :=
  conflict_iff check_0655d78b77ae_35 e
example : tests check_0655d78b77ae_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d98b501873
原文节选
第十四条（节选）　禁止以土地整治项目的名义开采矿产资源、毁坏森林、围湖造田、围垦河道。
直接禁止行为
-/
def check_e93f5c3223c4_14 : Rule := ⟨.direct, "", "", "以土地整治项目的名义开采矿产资源、毁坏森林、围湖造田、围垦河道"⟩
theorem rule_e93f5c3223c4_14 (e : Evidence) :
    review check_e93f5c3223c4_14 e = .conflict ↔ conflictFacts check_e93f5c3223c4_14 e :=
  conflict_iff check_e93f5c3223c4_14 e
example : tests check_e93f5c3223c4_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第二十六条（节选）　禁止委托无城乡规划编制资质的单位和个人承担城乡规划编制业务。
直接禁止行为
-/
def check_7633544400d9_26 : Rule := ⟨.direct, "", "", "委托无城乡规划编制资质的单位和个人承担城乡规划编制业务"⟩
theorem rule_7633544400d9_26 (e : Evidence) :
    review check_7633544400d9_26 e = .conflict ↔ conflictFacts check_7633544400d9_26 e :=
  conflict_iff check_7633544400d9_26 e
example : tests check_7633544400d9_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第四十六条（节选）　国有土地使用权转让合同不得擅自改变原出让合同的规划条件。
擅自行为限制
-/
def check_7633544400d9_46 : Rule := ⟨.unilateral, "国有土地使用权转让合同", "擅自", "改变原出让合同的规划条件"⟩
theorem rule_7633544400d9_46 (e : Evidence) :
    review check_7633544400d9_46 e = .conflict ↔ conflictFacts check_7633544400d9_46 e :=
  conflict_iff check_7633544400d9_46 e
example : tests check_7633544400d9_46 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第五十八条（节选）　使用农村集体土地进行乡镇企业、新型农村社区、乡村公共设施和公益事业建设以及农村村民住宅建设，不得占用农用地；
直接禁止行为
-/
def check_7633544400d9_58 : Rule := ⟨.direct, "使用农村集体土地进行乡镇企业、新型农村社区、乡村公共设施和公益事业建设以及农村村民住宅建设，", "", "占用农用地"⟩
theorem rule_7633544400d9_58 (e : Evidence) :
    review check_7633544400d9_58 e = .conflict ↔ conflictFacts check_7633544400d9_58 e :=
  conflict_iff check_7633544400d9_58 e
example : tests check_7633544400d9_58 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第二十条（节选）　严禁占用城市主要道路作为集贸市场和停车场及摆摊设点。
直接禁止行为
-/
def check_64e2ab4459f9_20 : Rule := ⟨.direct, "", "", "占用城市主要道路作为集贸市场和停车场及摆摊设点"⟩
theorem rule_64e2ab4459f9_20 (e : Evidence) :
    review check_64e2ab4459f9_20 e = .conflict ↔ conflictFacts check_64e2ab4459f9_20 e :=
  conflict_iff check_64e2ab4459f9_20 e
example : tests check_64e2ab4459f9_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第二十六条（节选）　严禁任何单位和个人在城市供水、排水、供气、供热管道及设施安全保护范围内实施危害城市供水、供气、供热管道及设施安全的活动。
直接禁止行为
-/
def check_64e2ab4459f9_26 : Rule := ⟨.direct, "", "", "任何单位和个人在城市供水、排水、供气、供热管道及设施安全保护范围内实施危害城市供水、供气、供热管道及设施安全的活动"⟩
theorem rule_64e2ab4459f9_26 (e : Evidence) :
    review check_64e2ab4459f9_26 e = .conflict ↔ conflictFacts check_64e2ab4459f9_26 e :=
  conflict_iff check_64e2ab4459f9_26 e
example : tests check_64e2ab4459f9_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb717715792
原文节选
第三十三条（节选）　禁止擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾。
擅自行为限制
-/
def check_64e2ab4459f9_33 : Rule := ⟨.unilateral, "", "擅自", "倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾"⟩
theorem rule_64e2ab4459f9_33 (e : Evidence) :
    review check_64e2ab4459f9_33 e = .conflict ↔ conflictFacts check_64e2ab4459f9_33 e :=
  conflict_iff check_64e2ab4459f9_33 e
example : tests check_64e2ab4459f9_33 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第十六条（节选）　新建商品房、保障性住房建筑区划红线内供水、供电、供气、供暖管线以及配套设施设备的建设安装费用统一纳入房屋开发建设成本，不得另行向买受人收取；
直接禁止行为
-/
def check_3bf4cc48da8f_16 : Rule := ⟨.direct, "新建商品房、保障性住房建筑区划红线内供水、供电、供气、供暖管线以及配套设施设备的建设安装费用统一纳入房屋开发建设成本，", "", "另行向买受人收取"⟩
theorem rule_3bf4cc48da8f_16 (e : Evidence) :
    review check_3bf4cc48da8f_16 e = .conflict ↔ conflictFacts check_3bf4cc48da8f_16 e :=
  conflict_iff check_3bf4cc48da8f_16 e
example : tests check_3bf4cc48da8f_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb02060e4e72
原文节选
第十八条（节选）　自然人、法人和其他组织收集数据不得损害被收集人的合法权益。
直接禁止行为
-/
def check_039a7bf182e0_18 : Rule := ⟨.direct, "自然人、法人和其他组织收集数据", "", "损害被收集人的合法权益"⟩
theorem rule_039a7bf182e0_18 (e : Evidence) :
    review check_039a7bf182e0_18 e = .conflict ↔ conflictFacts check_039a7bf182e0_18 e :=
  conflict_iff check_039a7bf182e0_18 e
example : tests check_039a7bf182e0_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01eb8cf32579c
原文节选
第四十三条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_3a96df763123_43 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_3a96df763123_43 (e : Evidence) :
    review check_3a96df763123_43 e = .conflict ↔ conflictFacts check_3a96df763123_43 e :=
  conflict_iff check_3a96df763123_43 e
example : tests check_3a96df763123_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第四十三条（节选）　在夫妻共同财产、家庭共有财产关系中，不得侵害妇女依法享有的权益。
直接禁止行为
-/
def check_4a21d4f72ac0_43 : Rule := ⟨.direct, "在夫妻共同财产、家庭共有财产关系中，", "", "侵害妇女依法享有的权益"⟩
theorem rule_4a21d4f72ac0_43 (e : Evidence) :
    review check_4a21d4f72ac0_43 e = .conflict ↔ conflictFacts check_4a21d4f72ac0_43 e :=
  conflict_iff check_4a21d4f72ac0_43 e
example : tests check_4a21d4f72ac0_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第五十二条（节选）　禁止对妇女实施家庭暴力。
直接禁止行为
-/
def check_4a21d4f72ac0_52 : Rule := ⟨.direct, "", "", "对妇女实施家庭暴力"⟩
theorem rule_4a21d4f72ac0_52 (e : Evidence) :
    review check_4a21d4f72ac0_52 e = .conflict ↔ conflictFacts check_4a21d4f72ac0_52 e :=
  conflict_iff check_4a21d4f72ac0_52 e
example : tests check_4a21d4f72ac0_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第三十六条（节选）　幼儿园不得歧视或者拒绝接收具有接受普通教育能力的残疾儿童入园。
直接禁止行为
-/
def check_1aa457435d95_36 : Rule := ⟨.direct, "幼儿园", "", "歧视或者拒绝接收具有接受普通教育能力的残疾儿童入园"⟩
theorem rule_1aa457435d95_36 (e : Evidence) :
    review check_1aa457435d95_36 e = .conflict ↔ conflictFacts check_1aa457435d95_36 e :=
  conflict_iff check_1aa457435d95_36 e
example : tests check_1aa457435d95_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第四十一条（节选）　幼儿园不得使用小学化教育方式、教授小学教育内容、布置小学教育内容的作业或者组织与小学教育内容有关的考试、测验。
直接禁止行为
-/
def check_1aa457435d95_41 : Rule := ⟨.direct, "幼儿园", "", "使用小学化教育方式、教授小学教育内容、布置小学教育内容的作业或者组织与小学教育内容有关的考试、测验"⟩
theorem rule_1aa457435d95_41 (e : Evidence) :
    review check_1aa457435d95_41 e = .conflict ↔ conflictFacts check_1aa457435d95_41 e :=
  conflict_iff check_1aa457435d95_41 e
example : tests check_1aa457435d95_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第四十三条（节选）　禁止商业广告、商业活动进入幼儿园。
直接禁止行为
-/
def check_1aa457435d95_43 : Rule := ⟨.direct, "", "", "商业广告、商业活动进入幼儿园"⟩
theorem rule_1aa457435d95_43 (e : Evidence) :
    review check_1aa457435d95_43 e = .conflict ↔ conflictFacts check_1aa457435d95_43 e :=
  conflict_iff check_1aa457435d95_43 e
example : tests check_1aa457435d95_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e41086a3056
原文节选
第四十七条（节选）　严禁猥亵、性侵害儿童。
直接禁止行为
-/
def check_1aa457435d95_47 : Rule := ⟨.direct, "", "", "猥亵、性侵害儿童"⟩
theorem rule_1aa457435d95_47 (e : Evidence) :
    review check_1aa457435d95_47 e = .conflict ↔ conflictFacts check_1aa457435d95_47 e :=
  conflict_iff check_1aa457435d95_47 e
example : tests check_1aa457435d95_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第二十一条（节选）　宗教团体、寺观教堂以外的组织和个人不得修建大型露天宗教造像。
直接禁止行为
-/
def check_7c497a7af6eb_21 : Rule := ⟨.direct, "宗教团体、寺观教堂以外的组织和个人", "", "修建大型露天宗教造像"⟩
theorem rule_7c497a7af6eb_21 (e : Evidence) :
    review check_7c497a7af6eb_21 e = .conflict ↔ conflictFacts check_7c497a7af6eb_21 e :=
  conflict_iff check_7c497a7af6eb_21 e
example : tests check_7c497a7af6eb_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第三十四条（节选）　禁止在宗教院校以外的学校以及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所。
直接禁止行为
-/
def check_7c497a7af6eb_34 : Rule := ⟨.direct, "", "", "在宗教院校以外的学校以及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所"⟩
theorem rule_7c497a7af6eb_34 (e : Evidence) :
    review check_7c497a7af6eb_34 e = .conflict ↔ conflictFacts check_7c497a7af6eb_34 e :=
  conflict_iff check_7c497a7af6eb_34 e
example : tests check_7c497a7af6eb_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd73e8050187b
原文节选
第三十五条（节选）　非宗教团体、非宗教活动场所不得设置功德箱、奉献箱、乜贴箱等设施。
直接禁止行为
-/
def check_7c497a7af6eb_35 : Rule := ⟨.direct, "非宗教团体、非宗教活动场所", "", "设置功德箱、奉献箱、乜贴箱等设施"⟩
theorem rule_7c497a7af6eb_35 (e : Evidence) :
    review check_7c497a7af6eb_35 e = .conflict ↔ conflictFacts check_7c497a7af6eb_35 e :=
  conflict_iff check_7c497a7af6eb_35 e
example : tests check_7c497a7af6eb_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第二十五条（节选）　生产者、销售者不得伪造、篡改或者冒用产品质量检验机构的检验结论以及其他质量证明用以推销产品。
直接禁止行为
-/
def check_cc2341f87d88_25 : Rule := ⟨.direct, "生产者、销售者", "", "伪造、篡改或者冒用产品质量检验机构的检验结论以及其他质量证明用以推销产品"⟩
theorem rule_cc2341f87d88_25 (e : Evidence) :
    review check_cc2341f87d88_25 e = .conflict ↔ conflictFacts check_cc2341f87d88_25 e :=
  conflict_iff check_cc2341f87d88_25 e
example : tests check_cc2341f87d88_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第三十六条（节选）　对同一违法行为，不得重复处罚。
直接禁止行为
-/
def check_cc2341f87d88_36 : Rule := ⟨.direct, "对同一违法行为，", "", "重复处罚"⟩
theorem rule_cc2341f87d88_36 (e : Evidence) :
    review check_cc2341f87d88_36 e = .conflict ↔ conflictFacts check_cc2341f87d88_36 e :=
  conflict_iff check_cc2341f87d88_36 e
example : tests check_cc2341f87d88_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第十二条（节选）　发包方不得以村规民约为由侵害妇女的土地承包权益。
直接禁止行为
-/
def check_8d42223c7d3d_12 : Rule := ⟨.direct, "发包方", "", "以村规民约为由侵害妇女的土地承包权益"⟩
theorem rule_8d42223c7d3d_12 (e : Evidence) :
    review check_8d42223c7d3d_12 e = .conflict ↔ conflictFacts check_8d42223c7d3d_12 e :=
  conflict_iff check_8d42223c7d3d_12 e
example : tests check_8d42223c7d3d_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b617d960d04d8
原文节选
第十三条（节选）　承包期内，发包方不得调整承包地。
直接禁止行为
-/
def check_8d42223c7d3d_13 : Rule := ⟨.direct, "承包期内，发包方", "", "调整承包地"⟩
theorem rule_8d42223c7d3d_13 (e : Evidence) :
    review check_8d42223c7d3d_13 e = .conflict ↔ conflictFacts check_8d42223c7d3d_13 e :=
  conflict_iff check_8d42223c7d3d_13 e
example : tests check_8d42223c7d3d_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第十八条（节选）　禁止占用基本农田发展林果业和挖塘养鱼。
直接禁止行为
-/
def check_feb9c044a4c4_18 : Rule := ⟨.direct, "", "", "占用基本农田发展林果业和挖塘养鱼"⟩
theorem rule_feb9c044a4c4_18 (e : Evidence) :
    review check_feb9c044a4c4_18 e = .conflict ↔ conflictFacts check_feb9c044a4c4_18 e :=
  conflict_iff check_feb9c044a4c4_18 e
example : tests check_feb9c044a4c4_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第十九条（节选）　禁止任何单位和个人闲置、荒芜耕地。
直接禁止行为
-/
def check_feb9c044a4c4_19 : Rule := ⟨.direct, "", "", "任何单位和个人闲置、荒芜耕地"⟩
theorem rule_feb9c044a4c4_19 (e : Evidence) :
    review check_feb9c044a4c4_19 e = .conflict ↔ conflictFacts check_feb9c044a4c4_19 e :=
  conflict_iff check_feb9c044a4c4_19 e
example : tests check_feb9c044a4c4_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第二十九条（节选）　被征用土地的单位不得在法律、法规规定的补偿、补助费以外提出其他附加条件。
直接禁止行为
-/
def check_feb9c044a4c4_29 : Rule := ⟨.direct, "被征用土地的单位", "", "在法律、法规规定的补偿、补助费以外提出其他附加条件"⟩
theorem rule_feb9c044a4c4_29 (e : Evidence) :
    review check_feb9c044a4c4_29 e = .conflict ↔ conflictFacts check_feb9c044a4c4_29 e :=
  conflict_iff check_feb9c044a4c4_29 e
example : tests check_feb9c044a4c4_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第二十条（节选）　候选人及其近亲属不得担任监票人、计票人等选举大会工作人员。
直接禁止行为
-/
def check_6b19ac689f38_20 : Rule := ⟨.direct, "候选人及其近亲属", "", "担任监票人、计票人等选举大会工作人员"⟩
theorem rule_6b19ac689f38_20 (e : Evidence) :
    review check_6b19ac689f38_20 e = .conflict ↔ conflictFacts check_6b19ac689f38_20 e :=
  conflict_iff check_6b19ac689f38_20 e
example : tests check_6b19ac689f38_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第十条（节选）　禁止强迫残疾人劳动或者组织、胁迫、诱骗残疾人进行恐怖、残忍表演和乞讨。
直接禁止行为
-/
def check_e6aa27b1e2a6_10 : Rule := ⟨.direct, "", "", "强迫残疾人劳动或者组织、胁迫、诱骗残疾人进行恐怖、残忍表演和乞讨"⟩
theorem rule_e6aa27b1e2a6_10 (e : Evidence) :
    review check_e6aa27b1e2a6_10 e = .conflict ↔ conflictFacts check_e6aa27b1e2a6_10 e :=
  conflict_iff check_e6aa27b1e2a6_10 e
example : tests check_e6aa27b1e2a6_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第十一条（节选）　对严重危害水域环境的养殖品种和生产方式不得核发养殖证。
直接禁止行为
-/
def check_18009cbf8e22_11 : Rule := ⟨.direct, "对严重危害水域环境的养殖品种和生产方式", "", "核发养殖证"⟩
theorem rule_18009cbf8e22_11 (e : Evidence) :
    review check_18009cbf8e22_11 e = .conflict ↔ conflictFacts check_18009cbf8e22_11 e :=
  conflict_iff check_18009cbf8e22_11 e
example : tests check_18009cbf8e22_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第二十四条（节选）　报废的渔船不得从事捕捞生产。
直接禁止行为
-/
def check_18009cbf8e22_24 : Rule := ⟨.direct, "报废的渔船", "", "从事捕捞生产"⟩
theorem rule_18009cbf8e22_24 (e : Evidence) :
    review check_18009cbf8e22_24 e = .conflict ↔ conflictFacts check_18009cbf8e22_24 e :=
  conflict_iff check_18009cbf8e22_24 e
example : tests check_18009cbf8e22_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第三十二条（节选）　禁止违法出售、收购、运输、携带、经营国家和省重点保护的水生野生动物及其产品。
直接禁止行为
-/
def check_18009cbf8e22_32 : Rule := ⟨.direct, "", "", "违法出售、收购、运输、携带、经营国家和省重点保护的水生野生动物及其产品"⟩
theorem rule_18009cbf8e22_32 (e : Evidence) :
    review check_18009cbf8e22_32 e = .conflict ↔ conflictFacts check_18009cbf8e22_32 e :=
  conflict_iff check_18009cbf8e22_32 e
example : tests check_18009cbf8e22_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国煤炭法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf51c04849d6
原文节选
第十三条（节选）　在依法批准建设的煤矿井田范围内，不得新建各类煤矿。
直接禁止行为
-/
def check_f44f060c38a5_13 : Rule := ⟨.direct, "在依法批准建设的煤矿井田范围内，", "", "新建各类煤矿"⟩
theorem rule_f44f060c38a5_13 (e : Evidence) :
    review check_f44f060c38a5_13 e = .conflict ↔ conflictFacts check_f44f060c38a5_13 e :=
  conflict_iff check_f44f060c38a5_13 e
example : tests check_f44f060c38a5_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889f9ea40c1
原文节选
第十六条（节选）　任何单位和个人不得雇佣他人冒名献血；
直接禁止行为
-/
def check_0a7041358959_16 : Rule := ⟨.direct, "任何单位和个人", "", "雇佣他人冒名献血"⟩
theorem rule_0a7041358959_16 (e : Evidence) :
    review check_0a7041358959_16 e = .conflict ↔ conflictFacts check_0a7041358959_16 e :=
  conflict_iff check_0a7041358959_16 e
example : tests check_0a7041358959_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第十四条（节选）　禁止机动车安装和使用影响交通技术监控设备正常监测的装置、材料以及妨碍行人或者其他车辆安全通行的照明、音响等装置。
直接禁止行为
-/
def check_f8d99323e4e3_14 : Rule := ⟨.direct, "", "", "机动车安装和使用影响交通技术监控设备正常监测的装置、材料以及妨碍行人或者其他车辆安全通行的照明、音响等装置"⟩
theorem rule_f8d99323e4e3_14 (e : Evidence) :
    review check_f8d99323e4e3_14 e = .conflict ↔ conflictFacts check_f8d99323e4e3_14 e :=
  conflict_iff check_f8d99323e4e3_14 e
example : tests check_f8d99323e4e3_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第十八条（节选）　公安机关交通管理部门不得违反法律规定的条件和程序核发机动车驾驶证。
直接禁止行为
-/
def check_f8d99323e4e3_18 : Rule := ⟨.direct, "公安机关交通管理部门", "", "违反法律规定的条件和程序核发机动车驾驶证"⟩
theorem rule_f8d99323e4e3_18 (e : Evidence) :
    review check_f8d99323e4e3_18 e = .conflict ↔ conflictFacts check_f8d99323e4e3_18 e :=
  conflict_iff check_f8d99323e4e3_18 e
example : tests check_f8d99323e4e3_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第二十六条（节选）　禁止生产、销售不符合国家安全技术标准的非机动车。
直接禁止行为
-/
def check_f8d99323e4e3_26 : Rule := ⟨.direct, "", "", "生产、销售不符合国家安全技术标准的非机动车"⟩
theorem rule_f8d99323e4e3_26 (e : Evidence) :
    review check_f8d99323e4e3_26 e = .conflict ↔ conflictFacts check_f8d99323e4e3_26 e :=
  conflict_iff check_f8d99323e4e3_26 e
example : tests check_f8d99323e4e3_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第四十二条（节选）　禁止机动车驾驶人疲劳驾驶。
直接禁止行为
-/
def check_f8d99323e4e3_42 : Rule := ⟨.direct, "", "", "机动车驾驶人疲劳驾驶"⟩
theorem rule_f8d99323e4e3_42 (e : Evidence) :
    review check_f8d99323e4e3_42 e = .conflict ↔ conflictFacts check_f8d99323e4e3_42 e :=
  conflict_iff check_f8d99323e4e3_42 e
example : tests check_f8d99323e4e3_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f4cc7d57798b
原文节选
第四十三条（节选）　专门用于场地竞赛的车辆不得上道路行驶。
直接禁止行为
-/
def check_f8d99323e4e3_43 : Rule := ⟨.direct, "专门用于场地竞赛的车辆", "", "上道路行驶"⟩
theorem rule_f8d99323e4e3_43 (e : Evidence) :
    review check_f8d99323e4e3_43 e = .conflict ↔ conflictFacts check_f8d99323e4e3_43 e :=
  conflict_iff check_f8d99323e4e3_43 e
example : tests check_f8d99323e4e3_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df9056eb72e6b
原文节选
第十九条（节选）　禁止出售、购买、利用省重点保护野生动物及其制品。
直接禁止行为
-/
def check_4f44749c8740_19 : Rule := ⟨.direct, "", "", "出售、购买、利用省重点保护野生动物及其制品"⟩
theorem rule_4f44749c8740_19 (e : Evidence) :
    review check_4f44749c8740_19 e = .conflict ↔ conflictFacts check_4f44749c8740_19 e :=
  conflict_iff check_4f44749c8740_19 e
example : tests check_4f44749c8740_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第十七条（节选）　禁止非法侵占和违法利用、占用江河湖泊水域和岸线、围湖造地、围垦河道、填埋河湖；
直接禁止行为
-/
def check_765f52c60101_17 : Rule := ⟨.direct, "", "", "非法侵占和违法利用、占用江河湖泊水域和岸线、围湖造地、围垦河道、填埋河湖"⟩
theorem rule_765f52c60101_17 (e : Evidence) :
    review check_765f52c60101_17 e = .conflict ↔ conflictFacts check_765f52c60101_17 e :=
  conflict_iff check_765f52c60101_17 e
example : tests check_765f52c60101_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第二十条（节选）　不得损害防洪工程设施或者降低原有防洪功能。
直接禁止行为
-/
def check_765f52c60101_20 : Rule := ⟨.direct, "", "", "损害防洪工程设施或者降低原有防洪功能"⟩
theorem rule_765f52c60101_20 (e : Evidence) :
    review check_765f52c60101_20 e = .conflict ↔ conflictFacts check_765f52c60101_20 e :=
  conflict_iff check_765f52c60101_20 e
example : tests check_765f52c60101_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed55b133c9e
原文节选
第二十九条（节选）　依法启用蓄滞洪区，任何单位和个人不得阻拦、拖延；
直接禁止行为
-/
def check_765f52c60101_29 : Rule := ⟨.direct, "依法启用蓄滞洪区，任何单位和个人", "", "阻拦、拖延"⟩
theorem rule_765f52c60101_29 (e : Evidence) :
    review check_765f52c60101_29 e = .conflict ↔ conflictFacts check_765f52c60101_29 e :=
  conflict_iff check_765f52c60101_29 e
example : tests check_765f52c60101_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第二十三条（节选）　外国人在本省行政区域内未经主管机关批准不得参加中国公民举行的集会、游行、示威。
须事先取得批准
-/
def check_97c81e100efc_23 : Rule := ⟨.prior .approval, "外国人在本省行政区域内未经主管机关批准", "未经主管机关批准", "参加中国公民举行的集会、游行、示威"⟩
theorem rule_97c81e100efc_23 (e : Evidence) :
    review check_97c81e100efc_23 e = .conflict ↔ conflictFacts check_97c81e100efc_23 e :=
  conflict_iff check_97c81e100efc_23 e
example : tests check_97c81e100efc_23 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第四条（节选）　任何地区和部门不得封锁、垄断勘察设计市场。
直接禁止行为
-/
def check_a1f0a083c243_4 : Rule := ⟨.direct, "任何地区和部门", "", "封锁、垄断勘察设计市场"⟩
theorem rule_a1f0a083c243_4 (e : Evidence) :
    review check_a1f0a083c243_4 e = .conflict ↔ conflictFacts check_a1f0a083c243_4 e :=
  conflict_iff check_a1f0a083c243_4 e
example : tests check_a1f0a083c243_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第十八条（节选）　未受聘于建设工程勘察、设计企业或者施工图审查机构的人员，不得从事建设工程的勘察、设计和施工图审查活动。
直接禁止行为
-/
def check_a1f0a083c243_18 : Rule := ⟨.direct, "未受聘于建设工程勘察、设计企业或者施工图审查机构的人员，", "", "从事建设工程的勘察、设计和施工图审查活动"⟩
theorem rule_a1f0a083c243_18 (e : Evidence) :
    review check_a1f0a083c243_18 e = .conflict ↔ conflictFacts check_a1f0a083c243_18 e :=
  conflict_iff check_a1f0a083c243_18 e
example : tests check_a1f0a083c243_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第二十一条（节选）　禁止将建设工程勘察、设计项目发包给无资质证书或者不具备相应资质等级的单位或者个人。
直接禁止行为
-/
def check_a1f0a083c243_21 : Rule := ⟨.direct, "", "", "将建设工程勘察、设计项目发包给无资质证书或者不具备相应资质等级的单位或者个人"⟩
theorem rule_a1f0a083c243_21 (e : Evidence) :
    review check_a1f0a083c243_21 e = .conflict ↔ conflictFacts check_a1f0a083c243_21 e :=
  conflict_iff check_a1f0a083c243_21 e
example : tests check_a1f0a083c243_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第二十六条（节选）　分包企业不得将业务再分包。
直接禁止行为
-/
def check_a1f0a083c243_26 : Rule := ⟨.direct, "分包企业", "", "将业务再分包"⟩
theorem rule_a1f0a083c243_26 (e : Evidence) :
    review check_a1f0a083c243_26 e = .conflict ↔ conflictFacts check_a1f0a083c243_26 e :=
  conflict_iff check_a1f0a083c243_26 e
example : tests check_a1f0a083c243_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249947007093
原文节选
第二十九条（节选）　禁止任何单位和个人干预和阻挠依法进行的建设工程勘察、设计发包、承包活动。
直接禁止行为
-/
def check_a1f0a083c243_29 : Rule := ⟨.direct, "", "", "任何单位和个人干预和阻挠依法进行的建设工程勘察、设计发包、承包活动"⟩
theorem rule_a1f0a083c243_29 (e : Evidence) :
    review check_a1f0a083c243_29 e = .conflict ↔ conflictFacts check_a1f0a083c243_29 e :=
  conflict_iff check_a1f0a083c243_29 e
example : tests check_a1f0a083c243_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省归侨侨眷权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9e0d40aa7
原文节选
第二十一条（节选）　归侨、侨眷申请出境，所在单位和有关部门不得因其正常出境损害其合法权益。
直接禁止行为
-/
def check_91da483a32ec_21 : Rule := ⟨.direct, "归侨、侨眷申请出境，所在单位和有关部门", "", "因其正常出境损害其合法权益"⟩
theorem rule_91da483a32ec_21 (e : Evidence) :
    review check_91da483a32ec_21 e = .conflict ↔ conflictFacts check_91da483a32ec_21 e :=
  conflict_iff check_91da483a32ec_21 e
example : tests check_91da483a32ec_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第十二条（节选）　禁止违反国家强制性标准对产品进行过度包装。
直接禁止行为
-/
def check_9a5819594652_12 : Rule := ⟨.direct, "", "", "违反国家强制性标准对产品进行过度包装"⟩
theorem rule_9a5819594652_12 (e : Evidence) :
    review check_9a5819594652_12 e = .conflict ↔ conflictFacts check_9a5819594652_12 e :=
  conflict_iff check_9a5819594652_12 e
example : tests check_9a5819594652_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第二十一条（节选）　禁止生产不符合国家有关标准的塑料袋。
直接禁止行为
-/
def check_9a5819594652_21 : Rule := ⟨.direct, "", "", "生产不符合国家有关标准的塑料袋"⟩
theorem rule_9a5819594652_21 (e : Evidence) :
    review check_9a5819594652_21 e = .conflict ↔ conflictFacts check_9a5819594652_21 e :=
  conflict_iff check_9a5819594652_21 e
example : tests check_9a5819594652_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a7757b4272e
原文节选
第十条（节选）　禁止组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动。
直接禁止行为
-/
def check_bc1e5508ad48_10 : Rule := ⟨.direct, "", "", "组织未成年人参加抢险救灾等可能发生人身危险的志愿服务活动"⟩
theorem rule_bc1e5508ad48_10 (e : Evidence) :
    review check_bc1e5508ad48_10 e = .conflict ↔ conflictFacts check_bc1e5508ad48_10 e :=
  conflict_iff check_bc1e5508ad48_10 e
example : tests check_bc1e5508ad48_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第十二条（节选）　慈善组织的发起人、主要捐赠人以及管理人员，不得利用其关联关系损害慈善组织、受益人的利益和社会公共利益。
直接禁止行为
-/
def check_5f75e283cdf8_12 : Rule := ⟨.direct, "慈善组织的发起人、主要捐赠人以及管理人员，", "", "利用其关联关系损害慈善组织、受益人的利益和社会公共利益"⟩
theorem rule_5f75e283cdf8_12 (e : Evidence) :
    review check_5f75e283cdf8_12 e = .conflict ↔ conflictFacts check_5f75e283cdf8_12 e :=
  conflict_iff check_5f75e283cdf8_12 e
example : tests check_5f75e283cdf8_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第十三条（节选）　慈善组织的负责人和其他工作人员不得在慈善组织投资的企业兼职或者领取报酬。
直接禁止行为
-/
def check_5f75e283cdf8_13 : Rule := ⟨.direct, "慈善组织的负责人和其他工作人员", "", "在慈善组织投资的企业兼职或者领取报酬"⟩
theorem rule_5f75e283cdf8_13 (e : Evidence) :
    review check_5f75e283cdf8_13 e = .conflict ↔ conflictFacts check_5f75e283cdf8_13 e :=
  conflict_iff check_5f75e283cdf8_13 e
example : tests check_5f75e283cdf8_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第十六条（节选）　不得指定慈善组织管理人员的利害关系人作为慈善受益人。
直接禁止行为
-/
def check_5f75e283cdf8_16 : Rule := ⟨.direct, "", "", "指定慈善组织管理人员的利害关系人作为慈善受益人"⟩
theorem rule_5f75e283cdf8_16 (e : Evidence) :
    review check_5f75e283cdf8_16 e = .conflict ↔ conflictFacts check_5f75e283cdf8_16 e :=
  conflict_iff check_5f75e283cdf8_16 e
example : tests check_5f75e283cdf8_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第三十四条（节选）　慈善组织不得利用专项基金再设立专项基金。
直接禁止行为
-/
def check_5f75e283cdf8_34 : Rule := ⟨.direct, "慈善组织", "", "利用专项基金再设立专项基金"⟩
theorem rule_5f75e283cdf8_34 (e : Evidence) :
    review check_5f75e283cdf8_34 e = .conflict ↔ conflictFacts check_5f75e283cdf8_34 e :=
  conflict_iff check_5f75e283cdf8_34 e
example : tests check_5f75e283cdf8_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第四十一条（节选）　慈善信托的委托人不得指定或者变相指定与委托人、受托人具有利害关系的人作为受益人。
直接禁止行为
-/
def check_5f75e283cdf8_41 : Rule := ⟨.direct, "慈善信托的委托人", "", "指定或者变相指定与委托人、受托人具有利害关系的人作为受益人"⟩
theorem rule_5f75e283cdf8_41 (e : Evidence) :
    review check_5f75e283cdf8_41 e = .conflict ↔ conflictFacts check_5f75e283cdf8_41 e :=
  conflict_iff check_5f75e283cdf8_41 e
example : tests check_5f75e283cdf8_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b348e669b2497
原文节选
第五十四条（节选）　不得从事危害国家安全、公共利益的个人信息处理活动。
直接禁止行为
-/
def check_81e5af9cff7a_54 : Rule := ⟨.direct, "", "", "从事危害国家安全、公共利益的个人信息处理活动"⟩
theorem rule_81e5af9cff7a_54 (e : Evidence) :
    review check_81e5af9cff7a_54 e = .conflict ↔ conflictFacts check_81e5af9cff7a_54 e :=
  conflict_iff check_81e5af9cff7a_54 e
example : tests check_81e5af9cff7a_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174246910047318
原文节选
第十九条（节选）　禁止擅自发送和接收其专用频率范围外的信号或者利用业余无线电台从事营利性活动。
擅自行为限制
-/
def check_64bbfdf49564_19 : Rule := ⟨.unilateral, "", "擅自", "发送和接收其专用频率范围外的信号或者利用业余无线电台从事营利性活动"⟩
theorem rule_64bbfdf49564_19 (e : Evidence) :
    review check_64bbfdf49564_19 e = .conflict ↔ conflictFacts check_64bbfdf49564_19 e :=
  conflict_iff check_64bbfdf49564_19 e
example : tests check_64bbfdf49564_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第二十一条（节选）　学校在奖励、资助、开展贫困救助等工作中，不得泄露未成年学生个人及其家庭隐私。
直接禁止行为
-/
def check_bb709dcc5de3_21 : Rule := ⟨.direct, "学校在奖励、资助、开展贫困救助等工作中，", "", "泄露未成年学生个人及其家庭隐私"⟩
theorem rule_bb709dcc5de3_21 (e : Evidence) :
    review check_bb709dcc5de3_21 e = .conflict ↔ conflictFacts check_bb709dcc5de3_21 e :=
  conflict_iff check_bb709dcc5de3_21 e
example : tests check_bb709dcc5de3_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189f7424faa1790
原文节选
第四十一条（节选）　网络产品和服务提供者不得向未成年人提供诱导其沉迷的产品和服务；
直接禁止行为
-/
def check_bb709dcc5de3_41 : Rule := ⟨.direct, "网络产品和服务提供者", "", "向未成年人提供诱导其沉迷的产品和服务"⟩
theorem rule_bb709dcc5de3_41 (e : Evidence) :
    review check_bb709dcc5de3_41 e = .conflict ↔ conflictFacts check_bb709dcc5de3_41 e :=
  conflict_iff check_bb709dcc5de3_41 e
example : tests check_bb709dcc5de3_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第七条（节选）　对未达到国家机动车排气污染物排放标准的省外登记的在用机动车，公安机关交通管理部门不得办理机动车转入登记。
直接禁止行为
-/
def check_8020718a9deb_7 : Rule := ⟨.direct, "对未达到国家机动车排气污染物排放标准的省外登记的在用机动车，公安机关交通管理部门", "", "办理机动车转入登记"⟩
theorem rule_8020718a9deb_7 (e : Evidence) :
    review check_8020718a9deb_7 e = .conflict ↔ conflictFacts check_8020718a9deb_7 e :=
  conflict_iff check_8020718a9deb_7 e
example : tests check_8020718a9deb_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第八条（节选）　禁止生产、进口或者销售不符合大气污染物排放标准的机动车及其发动机。
直接禁止行为
-/
def check_8020718a9deb_8 : Rule := ⟨.direct, "", "", "生产、进口或者销售不符合大气污染物排放标准的机动车及其发动机"⟩
theorem rule_8020718a9deb_8 (e : Evidence) :
    review check_8020718a9deb_8 e = .conflict ↔ conflictFacts check_8020718a9deb_8 e :=
  conflict_iff check_8020718a9deb_8 e
example : tests check_8020718a9deb_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第十一条（节选）　禁止生产、进口或者销售不符合规定标准的车用燃料和氮氧化物还原剂。
直接禁止行为
-/
def check_8020718a9deb_11 : Rule := ⟨.direct, "", "", "生产、进口或者销售不符合规定标准的车用燃料和氮氧化物还原剂"⟩
theorem rule_8020718a9deb_11 (e : Evidence) :
    review check_8020718a9deb_11 e = .conflict ↔ conflictFacts check_8020718a9deb_11 e :=
  conflict_iff check_8020718a9deb_11 e
example : tests check_8020718a9deb_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第十四条（节选）　机动车所有人和使用人不得以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车排放检验；
直接禁止行为
-/
def check_8020718a9deb_14 : Rule := ⟨.direct, "机动车所有人和使用人", "", "以临时更换、篡改、屏蔽、伪造排放控制系统等弄虚作假的方式通过机动车排放检验"⟩
theorem rule_8020718a9deb_14 (e : Evidence) :
    review check_8020718a9deb_14 e = .conflict ↔ conflictFacts check_8020718a9deb_14 e :=
  conflict_iff check_8020718a9deb_14 e
example : tests check_8020718a9deb_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ecdc91640cb
原文节选
第二十一条（节选）　禁止伪造、变造机动车排放检验报告。
直接禁止行为
-/
def check_8020718a9deb_21 : Rule := ⟨.direct, "", "", "伪造、变造机动车排放检验报告"⟩
theorem rule_8020718a9deb_21 (e : Evidence) :
    review check_8020718a9deb_21 e = .conflict ↔ conflictFacts check_8020718a9deb_21 e :=
  conflict_iff check_8020718a9deb_21 e
example : tests check_8020718a9deb_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第十四条（节选）　村民委员会成员及其近亲属、村财会人员、村文书、村集体经济组织负责人不得担任村务监督委员会成员。
直接禁止行为
-/
def check_73c4da83116c_14 : Rule := ⟨.direct, "村民委员会成员及其近亲属、村财会人员、村文书、村集体经济组织负责人", "", "担任村务监督委员会成员"⟩
theorem rule_73c4da83116c_14 (e : Evidence) :
    review check_73c4da83116c_14 e = .conflict ↔ conflictFacts check_73c4da83116c_14 e :=
  conflict_iff check_73c4da83116c_14 e
example : tests check_73c4da83116c_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省村务公开条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe526532e29
原文节选
第二十一条（节选）　村务监督委员会依法履行监督职责，任何组织和个人不得干扰、阻碍或者打击报复。
直接禁止行为
-/
def check_73c4da83116c_21 : Rule := ⟨.direct, "村务监督委员会依法履行监督职责，任何组织和个人", "", "干扰、阻碍或者打击报复"⟩
theorem rule_73c4da83116c_21 (e : Evidence) :
    review check_73c4da83116c_21 e = .conflict ↔ conflictFacts check_73c4da83116c_21 e :=
  conflict_iff check_73c4da83116c_21 e
example : tests check_73c4da83116c_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第九条（节选）　禁止利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为。
直接禁止行为
-/
def check_9a2c971c9263_9 : Rule := ⟨.direct, "", "", "利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为"⟩
theorem rule_9a2c971c9263_9 (e : Evidence) :
    review check_9a2c971c9263_9 e = .conflict ↔ conflictFacts check_9a2c971c9263_9 e :=
  conflict_iff check_9a2c971c9263_9 e
example : tests check_9a2c971c9263_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第二十四条（节选）　国家所有的档案不得赠送、交换、出卖原件；
直接禁止行为
-/
def check_053f8eff7652_24 : Rule := ⟨.direct, "国家所有的档案", "", "赠送、交换、出卖原件"⟩
theorem rule_053f8eff7652_24 (e : Evidence) :
    review check_053f8eff7652_24 e = .conflict ↔ conflictFacts check_053f8eff7652_24 e :=
  conflict_iff check_053f8eff7652_24 e
example : tests check_053f8eff7652_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第二十条（节选）　用人单位招用人员，不得以生活习俗等方面理由拒绝录用、聘用少数民族劳动者。
直接禁止行为
-/
def check_a9a5c0a9a0a5_20 : Rule := ⟨.direct, "用人单位招用人员，", "", "以生活习俗等方面理由拒绝录用、聘用少数民族劳动者"⟩
theorem rule_a9a5c0a9a0a5_20 (e : Evidence) :
    review check_a9a5c0a9a0a5_20 e = .conflict ↔ conflictFacts check_a9a5c0a9a0a5_20 e :=
  conflict_iff check_a9a5c0a9a0a5_20 e
example : tests check_a9a5c0a9a0a5_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第二十一条（节选）　禁止使用对少数民族带有歧视或者侮辱性质的称谓、地名。
直接禁止行为
-/
def check_a9a5c0a9a0a5_21 : Rule := ⟨.direct, "", "", "使用对少数民族带有歧视或者侮辱性质的称谓、地名"⟩
theorem rule_a9a5c0a9a0a5_21 (e : Evidence) :
    review check_a9a5c0a9a0a5_21 e = .conflict ↔ conflictFacts check_a9a5c0a9a0a5_21 e :=
  conflict_iff check_a9a5c0a9a0a5_21 e
example : tests check_a9a5c0a9a0a5_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174248bdb067048
原文节选
第二十一条（节选）　建设单位不得明示或者暗示设计企业、施工企业、监理企业违反建筑节能强制性标准和相关规定进行设计、施工、监理。
直接禁止行为
-/
def check_0962f592862f_21 : Rule := ⟨.direct, "建设单位", "", "明示或者暗示设计企业、施工企业、监理企业违反建筑节能强制性标准和相关规定进行设计、施工、监理"⟩
theorem rule_0962f592862f_21 (e : Evidence) :
    review check_0962f592862f_21 e = .conflict ↔ conflictFacts check_0962f592862f_21 e :=
  conflict_iff check_0962f592862f_21 e
example : tests check_0962f592862f_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354909d707ce
原文节选
第五十四条（节选）　能够通过一体化政务服务平台提取、生成或者信息共享的材料，不得要求重复提供。
直接禁止行为
-/
def check_84990a8038d7_54 : Rule := ⟨.direct, "能够通过一体化政务服务平台提取、生成或者信息共享的材料，", "", "要求重复提供"⟩
theorem rule_84990a8038d7_54 (e : Evidence) :
    review check_84990a8038d7_54 e = .conflict ↔ conflictFacts check_84990a8038d7_54 e :=
  conflict_iff check_84990a8038d7_54 e
example : tests check_84990a8038d7_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6dec507b2
原文节选
第十三条（节选）　在气象探测环境保护范围内，不得有对气象要素探测产生影响的障碍物和干扰源。
直接禁止行为
-/
def check_ccd185ade6df_13 : Rule := ⟨.direct, "在气象探测环境保护范围内，", "", "有对气象要素探测产生影响的障碍物和干扰源"⟩
theorem rule_ccd185ade6df_13 (e : Evidence) :
    review check_ccd185ade6df_13 e = .conflict ↔ conflictFacts check_ccd185ade6df_13 e :=
  conflict_iff check_ccd185ade6df_13 e
example : tests check_ccd185ade6df_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第二十七条（节选）　禁止建设不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电和其他严重污染水环境的生产项目。
直接禁止行为
-/
def check_8979e7549857_27 : Rule := ⟨.direct, "", "", "建设不符合国家产业政策的小型造纸、制革、印染、染料、炼焦、炼硫、炼砷、炼汞、炼油、电镀、农药、石棉、水泥、玻璃、钢铁、火电和其他严重污染水环境的生产项目"⟩
theorem rule_8979e7549857_27 (e : Evidence) :
    review check_8979e7549857_27 e = .conflict ↔ conflictFacts check_8979e7549857_27 e :=
  conflict_iff check_8979e7549857_27 e
example : tests check_8979e7549857_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第五十二条（节选）　禁止使用报废、淘汰或者不符合标准的船舶航行作业。
直接禁止行为
-/
def check_8979e7549857_52 : Rule := ⟨.direct, "", "", "使用报废、淘汰或者不符合标准的船舶航行作业"⟩
theorem rule_8979e7549857_52 (e : Evidence) :
    review check_8979e7549857_52 e = .conflict ↔ conflictFacts check_8979e7549857_52 e :=
  conflict_iff check_8979e7549857_52 e
example : tests check_8979e7549857_52 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01ed6faa75815
原文节选
第五十四条（节选）　禁止餐饮、洗浴、洗涤、洗车经营者直接向雨水排放系统、河道等外环境排放污水。
直接禁止行为
-/
def check_8979e7549857_54 : Rule := ⟨.direct, "", "", "餐饮、洗浴、洗涤、洗车经营者直接向雨水排放系统、河道等外环境排放污水"⟩
theorem rule_8979e7549857_54 (e : Evidence) :
    review check_8979e7549857_54 e = .conflict ↔ conflictFacts check_8979e7549857_54 e :=
  conflict_iff check_8979e7549857_54 e
example : tests check_8979e7549857_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed7aa3e410d
原文节选
第三十条（节选）　禁止通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物。
直接禁止行为
-/
def check_c2914e3a6f34_30 : Rule := ⟨.direct, "", "", "通过暗管、渗井、渗坑、灌注、裂隙、溶洞、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行污染防治设施等逃避监管的方式排放污染物"⟩
theorem rule_c2914e3a6f34_30 (e : Evidence) :
    review check_c2914e3a6f34_30 e = .conflict ↔ conflictFacts check_c2914e3a6f34_30 e :=
  conflict_iff check_c2914e3a6f34_30 e
example : tests check_c2914e3a6f34_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01ed64f703ca7
原文节选
第十七条（节选）　船舶不得违反禁航、限航规定强行通过。
直接禁止行为
-/
def check_be691cf34257_17 : Rule := ⟨.direct, "船舶", "", "违反禁航、限航规定强行通过"⟩
theorem rule_be691cf34257_17 (e : Evidence) :
    review check_be691cf34257_17 e = .conflict ↔ conflictFacts check_be691cf34257_17 e :=
  conflict_iff check_be691cf34257_17 e
example : tests check_be691cf34257_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第十条（节选）　禁止拼装或者非法改装货物运输车辆。
直接禁止行为
-/
def check_766ff4c17d8e_10 : Rule := ⟨.direct, "", "", "拼装或者非法改装货物运输车辆"⟩
theorem rule_766ff4c17d8e_10 (e : Evidence) :
    review check_766ff4c17d8e_10 e = .conflict ↔ conflictFacts check_766ff4c17d8e_10 e :=
  conflict_iff check_766ff4c17d8e_10 e
example : tests check_766ff4c17d8e_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea102ab90f99
原文节选
第三十五条（节选）　对货物运输车辆进行超限检测，不得收取检测费用；
直接禁止行为
-/
def check_766ff4c17d8e_35 : Rule := ⟨.direct, "对货物运输车辆进行超限检测，", "", "收取检测费用"⟩
theorem rule_766ff4c17d8e_35 (e : Evidence) :
    review check_766ff4c17d8e_35 e = .conflict ↔ conflictFacts check_766ff4c17d8e_35 e :=
  conflict_iff check_766ff4c17d8e_35 e
example : tests check_766ff4c17d8e_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128350d227513
原文节选
第十九条（节选）　法律援助人员无正当理由不得拒绝、拖延或者终止办理法律援助案件。
直接禁止行为
-/
def check_5df19917c446_19 : Rule := ⟨.direct, "法律援助人员无正当理由", "", "拒绝、拖延或者终止办理法律援助案件"⟩
theorem rule_5df19917c446_19 (e : Evidence) :
    review check_5df19917c446_19 e = .conflict ↔ conflictFacts check_5df19917c446_19 e :=
  conflict_iff check_5df19917c446_19 e
example : tests check_5df19917c446_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888c2c43fd8
原文节选
第二十三条（节选）　采用网络、广播、电视、电话、邮购等方式提供商品或者服务的经营者，不得采用虚构交易、虚构成交价格、虚标成交量、虚标库存量、虚假评论等方式进行欺骗性销售诱导。
直接禁止行为
-/
def check_4ff885f9e29d_23 : Rule := ⟨.direct, "采用网络、广播、电视、电话、邮购等方式提供商品或者服务的经营者，", "", "采用虚构交易、虚构成交价格、虚标成交量、虚标库存量、虚假评论等方式进行欺骗性销售诱导"⟩
theorem rule_4ff885f9e29d_23 (e : Evidence) :
    review check_4ff885f9e29d_23 e = .conflict ↔ conflictFacts check_4ff885f9e29d_23 e :=
  conflict_iff check_4ff885f9e29d_23 e
example : tests check_4ff885f9e29d_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第十六条（节选）　农村道路的限高限宽设施不得阻碍消防车通行。
直接禁止行为
-/
def check_ca9dd422bfcd_16 : Rule := ⟨.direct, "农村道路的限高限宽设施", "", "阻碍消防车通行"⟩
theorem rule_ca9dd422bfcd_16 (e : Evidence) :
    review check_ca9dd422bfcd_16 e = .conflict ↔ conflictFacts check_ca9dd422bfcd_16 e :=
  conflict_iff check_ca9dd422bfcd_16 e
example : tests check_ca9dd422bfcd_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b354cc2ce0838
原文节选
第六十二条（节选）　不得利用职务为用户、建设单位指定或者变相指定消防产品的品牌、销售单位或者消防技术服务机构、消防设施施工单位。
直接禁止行为
-/
def check_ca9dd422bfcd_62 : Rule := ⟨.direct, "", "", "利用职务为用户、建设单位指定或者变相指定消防产品的品牌、销售单位或者消防技术服务机构、消防设施施工单位"⟩
theorem rule_ca9dd422bfcd_62 (e : Evidence) :
    review check_ca9dd422bfcd_62 e = .conflict ↔ conflictFacts check_ca9dd422bfcd_62 e :=
  conflict_iff check_ca9dd422bfcd_62 e
example : tests check_ca9dd422bfcd_62 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第十四条（节选）　在城乡燃气管网规划范围内不得建设瓶组气化站；
直接禁止行为
-/
def check_ed4cfe40233d_14 : Rule := ⟨.direct, "在城乡燃气管网规划范围内", "", "建设瓶组气化站"⟩
theorem rule_ed4cfe40233d_14 (e : Evidence) :
    review check_ed4cfe40233d_14 e = .conflict ↔ conflictFacts check_ed4cfe40233d_14 e :=
  conflict_iff check_ed4cfe40233d_14 e
example : tests check_ed4cfe40233d_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcdb90180d10f4e2564c0
原文节选
第十五条（节选）　禁止个人非法从事燃气经营活动。
直接禁止行为
-/
def check_ed4cfe40233d_15 : Rule := ⟨.direct, "", "", "个人非法从事燃气经营活动"⟩
theorem rule_ed4cfe40233d_15 (e : Evidence) :
    review check_ed4cfe40233d_15 e = .conflict ↔ conflictFacts check_ed4cfe40233d_15 e :=
  conflict_iff check_ed4cfe40233d_15 e
example : tests check_ed4cfe40233d_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854747813f1
原文节选
第二十五条（节选）　对当事人的同一个违法行为，不得给予两次以上罚款的行政处罚。
直接禁止行为
-/
def check_ed99be269c28_25 : Rule := ⟨.direct, "对当事人的同一个违法行为，", "", "给予两次以上罚款的行政处罚"⟩
theorem rule_ed99be269c28_25 (e : Evidence) :
    review check_ed99be269c28_25 e = .conflict ↔ conflictFacts check_ed99be269c28_25 e :=
  conflict_iff check_ed99be269c28_25 e
example : tests check_ed99be269c28_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省特殊教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fe66a0a2979
原文节选
第七条（节选）　不得歧视、侮辱、体罚特殊需要儿童、青少年。
直接禁止行为
-/
def check_8055cd1bac91_7 : Rule := ⟨.direct, "", "", "歧视、侮辱、体罚特殊需要儿童、青少年"⟩
theorem rule_8055cd1bac91_7 (e : Evidence) :
    review check_8055cd1bac91_7 e = .conflict ↔ conflictFacts check_8055cd1bac91_7 e :=
  conflict_iff check_8055cd1bac91_7 e
example : tests check_8055cd1bac91_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第十八条（节选）　禁止随意倾倒、抛撒、遗撒、堆放、丢弃或者焚烧生活垃圾。
直接禁止行为
-/
def check_199caf521fb5_18 : Rule := ⟨.direct, "", "", "随意倾倒、抛撒、遗撒、堆放、丢弃或者焚烧生活垃圾"⟩
theorem rule_199caf521fb5_18 (e : Evidence) :
    review check_199caf521fb5_18 e = .conflict ↔ conflictFacts check_199caf521fb5_18 e :=
  conflict_iff check_199caf521fb5_18 e
example : tests check_199caf521fb5_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed2f0d540ea
原文节选
第三十条（节选）　禁止单位或者个人将厨余垃圾及其加工物用于食品生产加工。
直接禁止行为
-/
def check_199caf521fb5_30 : Rule := ⟨.direct, "", "", "单位或者个人将厨余垃圾及其加工物用于食品生产加工"⟩
theorem rule_199caf521fb5_30 (e : Evidence) :
    review check_199caf521fb5_30 e = .conflict ↔ conflictFacts check_199caf521fb5_30 e :=
  conflict_iff check_199caf521fb5_30 e
example : tests check_199caf521fb5_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第三十三条（节选）　禁止利用会员信用记录违法违规开展评比、达标、表彰等活动。
直接禁止行为
-/
def check_f9a29fdd18d4_33 : Rule := ⟨.direct, "", "", "利用会员信用记录违法违规开展评比、达标、表彰等活动"⟩
theorem rule_f9a29fdd18d4_33 (e : Evidence) :
    review check_f9a29fdd18d4_33 e = .conflict ↔ conflictFacts check_f9a29fdd18d4_33 e :=
  conflict_iff check_f9a29fdd18d4_33 e
example : tests check_f9a29fdd18d4_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742ec42ef47629
原文节选
第四十二条（节选）　禁止非法采集自然人的宗教信仰、基因、指纹、血型、疾病和病史信息等个人信息作为社会信用信息。
直接禁止行为
-/
def check_f9a29fdd18d4_42 : Rule := ⟨.direct, "", "", "非法采集自然人的宗教信仰、基因、指纹、血型、疾病和病史信息等个人信息作为社会信用信息"⟩
theorem rule_f9a29fdd18d4_42 (e : Evidence) :
    review check_f9a29fdd18d4_42 e = .conflict ↔ conflictFacts check_f9a29fdd18d4_42 e :=
  conflict_iff check_f9a29fdd18d4_42 e
example : tests check_f9a29fdd18d4_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173fa2b97d8497d
原文节选
第三十七条（节选）　社会科学普及经费和捐赠用于社会科学普及事业的财物，任何组织和个人不得侵占、截留、挪用或者改变用途。
直接禁止行为
-/
def check_43925676c8d7_37 : Rule := ⟨.direct, "社会科学普及经费和捐赠用于社会科学普及事业的财物，任何组织和个人", "", "侵占、截留、挪用或者改变用途"⟩
theorem rule_43925676c8d7_37 (e : Evidence) :
    review check_43925676c8d7_37 e = .conflict ↔ conflictFacts check_43925676c8d7_37 e :=
  conflict_iff check_43925676c8d7_37 e
example : tests check_43925676c8d7_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省禁止非医学需要鉴定胎儿性别和选择性别终止妊娠规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612889cc25409b
原文节选
第十三条（节选）　药品生产、批发企业不得将终止妊娠药品销售给未获准施行终止妊娠手术的机构和个人。
直接禁止行为
-/
def check_5dbd15b1fc65_13 : Rule := ⟨.direct, "药品生产、批发企业", "", "将终止妊娠药品销售给未获准施行终止妊娠手术的机构和个人"⟩
theorem rule_5dbd15b1fc65_13 (e : Evidence) :
    review check_5dbd15b1fc65_13 e = .conflict ↔ conflictFacts check_5dbd15b1fc65_13 e :=
  conflict_iff check_5dbd15b1fc65_13 e
example : tests check_5dbd15b1fc65_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第七条（节选）　种质资源受法律保护，任何单位和个人不得侵占和破坏。
直接禁止行为
-/
def check_d9e5e12fe0d8_7 : Rule := ⟨.direct, "种质资源受法律保护，任何单位和个人", "", "侵占和破坏"⟩
theorem rule_d9e5e12fe0d8_7 (e : Evidence) :
    review check_d9e5e12fe0d8_7 e = .conflict ↔ conflictFacts check_d9e5e12fe0d8_7 e :=
  conflict_iff check_d9e5e12fe0d8_7 e
example : tests check_d9e5e12fe0d8_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第三十五条（节选）　禁止销售超过质量保证期的农作物种子。
直接禁止行为
-/
def check_d9e5e12fe0d8_35 : Rule := ⟨.direct, "", "", "销售超过质量保证期的农作物种子"⟩
theorem rule_d9e5e12fe0d8_35 (e : Evidence) :
    review check_d9e5e12fe0d8_35 e = .conflict ↔ conflictFacts check_d9e5e12fe0d8_35 e :=
  conflict_iff check_d9e5e12fe0d8_35 e
example : tests check_d9e5e12fe0d8_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a2250181938c320608b1
原文节选
第二十一条（节选）　科学技术协会及其所属学会、协会、研究会和其他有关单位的经费和财产受法律保护，任何单位和个人不得贪污、侵占、挪用和非法调拨。
直接禁止行为
-/
def check_cdb8732df41e_21 : Rule := ⟨.direct, "科学技术协会及其所属学会、协会、研究会和其他有关单位的经费和财产受法律保护，任何单位和个人", "", "贪污、侵占、挪用和非法调拨"⟩
theorem rule_cdb8732df41e_21 (e : Evidence) :
    review check_cdb8732df41e_21 e = .conflict ↔ conflictFacts check_cdb8732df41e_21 e :=
  conflict_iff check_cdb8732df41e_21 e
example : tests check_cdb8732df41e_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c9db5460
原文节选
第十二条（节选）　政府财政投资建设的科普场馆、设施，任何单位和个人不得擅自拆除或者改变用途；
擅自行为限制
-/
def check_26cb8dfb4534_12 : Rule := ⟨.unilateral, "政府财政投资建设的科普场馆、设施，任何单位和个人", "擅自", "拆除或者改变用途"⟩
theorem rule_26cb8dfb4534_12 (e : Evidence) :
    review check_26cb8dfb4534_12 e = .conflict ↔ conflictFacts check_26cb8dfb4534_12 e :=
  conflict_iff check_26cb8dfb4534_12 e
example : tests check_26cb8dfb4534_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f4d5b22323c5
原文节选
第五十一条（节选）　禁止故意毁坏在耕地上种植的粮食作物青苗。
直接禁止行为
-/
def check_3d89f5a2f877_51 : Rule := ⟨.direct, "", "", "故意毁坏在耕地上种植的粮食作物青苗"⟩
theorem rule_3d89f5a2f877_51 (e : Evidence) :
    review check_3d89f5a2f877_51 e = .conflict ↔ conflictFacts check_3d89f5a2f877_51 e :=
  conflict_iff check_3d89f5a2f877_51 e
example : tests check_3d89f5a2f877_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省红色文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b66d88c5435a
原文节选
第十七条（节选）　禁止刻划、涂抹、损坏红色文化遗存。
直接禁止行为
-/
def check_da4d6a09815e_17 : Rule := ⟨.direct, "", "", "刻划、涂抹、损坏红色文化遗存"⟩
theorem rule_da4d6a09815e_17 (e : Evidence) :
    review check_da4d6a09815e_17 e = .conflict ↔ conflictFacts check_da4d6a09815e_17 e :=
  conflict_iff check_da4d6a09815e_17 e
example : tests check_da4d6a09815e_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf592ff24d07
原文节选
第十条（节选）　不得强令或者授意统计机构、统计人员篡改统计资料或者编造虚假数据；
直接禁止行为
-/
def check_4a8782d81a4a_10 : Rule := ⟨.direct, "", "", "强令或者授意统计机构、统计人员篡改统计资料或者编造虚假数据"⟩
theorem rule_4a8782d81a4a_10 (e : Evidence) :
    review check_4a8782d81a4a_10 e = .conflict ↔ conflictFacts check_4a8782d81a4a_10 e :=
  conflict_iff check_4a8782d81a4a_10 e
example : tests check_4a8782d81a4a_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第四条（节选）　禁止歧视、侮辱、虐待、遗弃老年人。
直接禁止行为
-/
def check_e3e16226b9ab_4 : Rule := ⟨.direct, "", "", "歧视、侮辱、虐待、遗弃老年人"⟩
theorem rule_e3e16226b9ab_4 (e : Evidence) :
    review check_e3e16226b9ab_4 e = .conflict ↔ conflictFacts check_e3e16226b9ab_4 e :=
  conflict_iff check_e3e16226b9ab_4 e
example : tests check_e3e16226b9ab_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289340b949d9
原文节选
第五十五条（节选）　用工单位、赡养人以及其他家庭成员不得要求老年人从事危害其身心健康的劳动或者危险作业。
直接禁止行为
-/
def check_e3e16226b9ab_55 : Rule := ⟨.direct, "用工单位、赡养人以及其他家庭成员", "", "要求老年人从事危害其身心健康的劳动或者危险作业"⟩
theorem rule_e3e16226b9ab_55 (e : Evidence) :
    review check_e3e16226b9ab_55 e = .conflict ↔ conflictFacts check_e3e16226b9ab_55 e :=
  conflict_iff check_e3e16226b9ab_55 e
example : tests check_e3e16226b9ab_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第十五条（节选）　禁止伪造或者冒用节水产品认证标志。
直接禁止行为
-/
def check_227739402b9a_15 : Rule := ⟨.direct, "", "", "伪造或者冒用节水产品认证标志"⟩
theorem rule_227739402b9a_15 (e : Evidence) :
    review check_227739402b9a_15 e = .conflict ↔ conflictFacts check_227739402b9a_15 e :=
  conflict_iff check_227739402b9a_15 e
example : tests check_227739402b9a_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《山东省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01ed0614040df
原文节选
第十七条（节选）　禁止生产、销售列入国家淘汰名录的高耗水技术、工艺、设备和产品。
直接禁止行为
-/
def check_227739402b9a_17 : Rule := ⟨.direct, "", "", "生产、销售列入国家淘汰名录的高耗水技术、工艺、设备和产品"⟩
theorem rule_227739402b9a_17 (e : Evidence) :
    review check_227739402b9a_17 e = .conflict ↔ conflictFacts check_227739402b9a_17 e :=
  conflict_iff check_227739402b9a_17 e
example : tests check_227739402b9a_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
