import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第二十五条（节选）　禁止任何单位或者个人利用适龄儿童、少年特别是残疾的适龄儿童、少年卖艺、乞讨。
直接禁止行为
-/
def check_a3325c4dc336_25 : Rule := ⟨.direct, "", "", "任何单位或者个人利用适龄儿童、少年特别是残疾的适龄儿童、少年卖艺、乞讨"⟩
theorem rule_a3325c4dc336_25 (e : Evidence) :
    review check_a3325c4dc336_25 e = .conflict ↔ conflictFacts check_a3325c4dc336_25 e :=
  conflict_iff check_a3325c4dc336_25 e
example : tests check_a3325c4dc336_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第三十七条（节选）　学校周围两百米范围内禁止开设网吧、电子游戏室、歌舞厅等娱乐场所；
直接禁止行为
-/
def check_a3325c4dc336_37 : Rule := ⟨.direct, "学校周围两百米范围内", "", "开设网吧、电子游戏室、歌舞厅等娱乐场所"⟩
theorem rule_a3325c4dc336_37 (e : Evidence) :
    review check_a3325c4dc336_37 e = .conflict ↔ conflictFacts check_a3325c4dc336_37 e :=
  conflict_iff check_a3325c4dc336_37 e
example : tests check_a3325c4dc336_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第十二条（节选）　禁止在乌江流域重点生态功能区布局对生态系统有严重影响的产业。
直接禁止行为
-/
def check_560d0390d2af_12 : Rule := ⟨.direct, "", "", "在乌江流域重点生态功能区布局对生态系统有严重影响的产业"⟩
theorem rule_560d0390d2af_12 (e : Evidence) :
    review check_560d0390d2af_12 e = .conflict ↔ conflictFacts check_560d0390d2af_12 e :=
  conflict_iff check_560d0390d2af_12 e
example : tests check_560d0390d2af_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省乌江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aeb1f105135
原文节选
第二十一条（节选）　禁止在乌江流域以水生生物为主要保护对象的水产种质资源保护区核心区和水生生物重要栖息地垂钓。
直接禁止行为
-/
def check_560d0390d2af_21 : Rule := ⟨.direct, "", "", "在乌江流域以水生生物为主要保护对象的水产种质资源保护区核心区和水生生物重要栖息地垂钓"⟩
theorem rule_560d0390d2af_21 (e : Evidence) :
    review check_560d0390d2af_21 e = .conflict ↔ conflictFacts check_560d0390d2af_21 e :=
  conflict_iff check_560d0390d2af_21 e
example : tests check_560d0390d2af_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第十七条（节选）　主席团成员不得担任国家行政机关职务；
直接禁止行为
-/
def check_4e7888ee4e7a_17 : Rule := ⟨.direct, "主席团成员", "", "担任国家行政机关职务"⟩
theorem rule_4e7888ee4e7a_17 (e : Evidence) :
    review check_4e7888ee4e7a_17 e = .conflict ↔ conflictFacts check_4e7888ee4e7a_17 e :=
  conflict_iff check_4e7888ee4e7a_17 e
example : tests check_4e7888ee4e7a_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d1159845214fb
原文节选
第二十一条（节选）　乡、民族乡、镇人民代表大会主席不得分管政府具体行政工作。
直接禁止行为
-/
def check_4e7888ee4e7a_21 : Rule := ⟨.direct, "乡、民族乡、镇人民代表大会主席", "", "分管政府具体行政工作"⟩
theorem rule_4e7888ee4e7a_21 (e : Evidence) :
    review check_4e7888ee4e7a_21 e = .conflict ↔ conflictFacts check_4e7888ee4e7a_21 e :=
  conflict_iff check_4e7888ee4e7a_21 e
example : tests check_4e7888ee4e7a_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第十条（节选）　建设单位不得明示或者暗示勘察、设计、监理、施工、试验检测单位违反工程建设强制性标准或者降低工程质量及安全标准。
直接禁止行为
-/
def check_847767d81c15_10 : Rule := ⟨.direct, "建设单位", "", "明示或者暗示勘察、设计、监理、施工、试验检测单位违反工程建设强制性标准或者降低工程质量及安全标准"⟩
theorem rule_847767d81c15_10 (e : Evidence) :
    review check_847767d81c15_10 e = .conflict ↔ conflictFacts check_847767d81c15_10 e :=
  conflict_iff check_847767d81c15_10 e
example : tests check_847767d81c15_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第十一条（节选）　建设单位不得明示或者暗示施工单位购买、租赁、使用不合格的建筑材料、安全防护用具、机械设备、施工机具、消防设施等。
直接禁止行为
-/
def check_847767d81c15_11 : Rule := ⟨.direct, "建设单位", "", "明示或者暗示施工单位购买、租赁、使用不合格的建筑材料、安全防护用具、机械设备、施工机具、消防设施等"⟩
theorem rule_847767d81c15_11 (e : Evidence) :
    review check_847767d81c15_11 e = .conflict ↔ conflictFacts check_847767d81c15_11 e :=
  conflict_iff check_847767d81c15_11 e
example : tests check_847767d81c15_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省交通建设工程质量安全监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1166455e116b
原文节选
第二十九条（节选）　上道工序未经监理验收不得进行下一道工序施工。
须事先办理手续
-/
def check_847767d81c15_29 : Rule := ⟨.prior .procedure, "上道工序未经监理验收", "未经监理验收", "进行下一道工序施工"⟩
theorem rule_847767d81c15_29 (e : Evidence) :
    review check_847767d81c15_29 e = .conflict ↔ conflictFacts check_847767d81c15_29 e :=
  conflict_iff check_847767d81c15_29 e
example : tests check_847767d81c15_29 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第十二条（节选）　经省气象主管机构会同空中交通管理部门确定的人工影响天气固定作业站不得随意变动。
直接禁止行为
-/
def check_ee558237ce8d_12 : Rule := ⟨.direct, "经省气象主管机构会同空中交通管理部门确定的人工影响天气固定作业站", "", "随意变动"⟩
theorem rule_ee558237ce8d_12 (e : Evidence) :
    review check_ee558237ce8d_12 e = .conflict ↔ conflictFacts check_ee558237ce8d_12 e :=
  conflict_iff check_ee558237ce8d_12 e
example : tests check_ee558237ce8d_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省人工影响天气条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828a0f36b6f
原文节选
第十四条（节选）　新建、改建、扩建建（构）筑物不得影响人工影响天气固定作业站安全作业。
直接禁止行为
-/
def check_ee558237ce8d_14 : Rule := ⟨.direct, "新建、改建、扩建建（构）筑物", "", "影响人工影响天气固定作业站安全作业"⟩
theorem rule_ee558237ce8d_14 (e : Evidence) :
    review check_ee558237ce8d_14 e = .conflict ↔ conflictFacts check_ee558237ce8d_14 e :=
  conflict_iff check_ee558237ce8d_14 e
example : tests check_ee558237ce8d_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801783f10bada558c
原文节选
第四条（节选）　人民调解委员会以外的其他组织和个人，不得以人民调解的名义开展调解活动。
直接禁止行为
-/
def check_b073536c1d8f_4 : Rule := ⟨.direct, "人民调解委员会以外的其他组织和个人，", "", "以人民调解的名义开展调解活动"⟩
theorem rule_b073536c1d8f_4 (e : Evidence) :
    review check_b073536c1d8f_4 e = .conflict ↔ conflictFacts check_b073536c1d8f_4 e :=
  conflict_iff check_b073536c1d8f_4 e
example : tests check_b073536c1d8f_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第八条（节选）　协商代表不得相互兼任。
直接禁止行为
-/
def check_4b1ba96c0783_8 : Rule := ⟨.direct, "协商代表", "", "相互兼任"⟩
theorem rule_4b1ba96c0783_8 (e : Evidence) :
    review check_4b1ba96c0783_8 e = .conflict ↔ conflictFacts check_4b1ba96c0783_8 e :=
  conflict_iff check_4b1ba96c0783_8 e
example : tests check_4b1ba96c0783_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa1814be0
原文节选
第九条（节选）　工会工作人员不得担任企业方的代表；
直接禁止行为
-/
def check_4b1ba96c0783_9 : Rule := ⟨.direct, "工会工作人员", "", "担任企业方的代表"⟩
theorem rule_4b1ba96c0783_9 (e : Evidence) :
    review check_4b1ba96c0783_9 e = .conflict ↔ conflictFacts check_4b1ba96c0783_9 e :=
  conflict_iff check_4b1ba96c0783_9 e
example : tests check_4b1ba96c0783_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce9c300e8a
原文节选
第十九条（节选）　职工代表大会代表依法行使职权，任何组织和个人不得阻挠和打击报复。
直接禁止行为
-/
def check_4217b32fbe9f_19 : Rule := ⟨.direct, "职工代表大会代表依法行使职权，任何组织和个人", "", "阻挠和打击报复"⟩
theorem rule_4217b32fbe9f_19 (e : Evidence) :
    review check_4217b32fbe9f_19 e = .conflict ↔ conflictFacts check_4217b32fbe9f_19 e :=
  conflict_iff check_4217b32fbe9f_19 e
example : tests check_4217b32fbe9f_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c708ff07df
原文节选
第六条（节选）　企业相关的规章制度不得与集体合同的规定相抵触。
直接禁止行为
-/
def check_6b718a41a3f5_6 : Rule := ⟨.direct, "企业相关的规章制度", "", "与集体合同的规定相抵触"⟩
theorem rule_6b718a41a3f5_6 (e : Evidence) :
    review check_6b718a41a3f5_6 e = .conflict ↔ conflictFacts check_6b718a41a3f5_6 e :=
  conflict_iff check_6b718a41a3f5_6 e
example : tests check_6b718a41a3f5_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第二十六条（节选）　禁止在民营企业、中小微企业融资中违法违规附加费用、搭售产品。
直接禁止行为
-/
def check_dfdc5c01499e_26 : Rule := ⟨.direct, "", "", "在民营企业、中小微企业融资中违法违规附加费用、搭售产品"⟩
theorem rule_dfdc5c01499e_26 (e : Evidence) :
    review check_dfdc5c01499e_26 e = .conflict ↔ conflictFacts check_dfdc5c01499e_26 e :=
  conflict_iff check_dfdc5c01499e_26 e
example : tests check_dfdc5c01499e_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第四十四条（节选）　本省严格控制新设行政许可，禁止以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可。
直接禁止行为
-/
def check_dfdc5c01499e_44 : Rule := ⟨.direct, "本省严格控制新设行政许可，", "", "以备案、登记、注册、目录、规划、年检、年报、监制、认定、认证、审定以及其他任何形式变相设定或者实施行政许可"⟩
theorem rule_dfdc5c01499e_44 (e : Evidence) :
    review check_dfdc5c01499e_44 e = .conflict ↔ conflictFacts check_dfdc5c01499e_44 e :=
  conflict_iff check_dfdc5c01499e_44 e
example : tests check_dfdc5c01499e_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32bc3fc1a15
原文节选
第四十九条（节选）　清单之外，任何单位不得索要证明。
直接禁止行为
-/
def check_dfdc5c01499e_49 : Rule := ⟨.direct, "清单之外，任何单位", "", "索要证明"⟩
theorem rule_dfdc5c01499e_49 (e : Evidence) :
    review check_dfdc5c01499e_49 e = .conflict ↔ conflictFacts check_dfdc5c01499e_49 e :=
  conflict_iff check_dfdc5c01499e_49 e
example : tests check_dfdc5c01499e_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省体育条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bed27a02b2
原文节选
第二十八条（节选）　严禁任何组织和个人利用体育赛事从事赌博活动。
直接禁止行为
-/
def check_c455b91e5b79_28 : Rule := ⟨.direct, "", "", "任何组织和个人利用体育赛事从事赌博活动"⟩
theorem rule_c455b91e5b79_28 (e : Evidence) :
    review check_c455b91e5b79_28 e = .conflict ↔ conflictFacts check_c455b91e5b79_28 e :=
  conflict_iff check_c455b91e5b79_28 e
example : tests check_c455b91e5b79_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省促进供销合作社发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d13b6110e3
原文节选
第三十二条（节选）　任何单位或者个人不得侵占、平调、挪用供销合作社的资产；
直接禁止行为
-/
def check_8cb4a4378733_32 : Rule := ⟨.direct, "任何单位或者个人", "", "侵占、平调、挪用供销合作社的资产"⟩
theorem rule_8cb4a4378733_32 (e : Evidence) :
    review check_8cb4a4378733_32 e = .conflict ↔ conflictFacts check_8cb4a4378733_32 e :=
  conflict_iff check_8cb4a4378733_32 e
example : tests check_8cb4a4378733_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省保健用品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32183a81977
原文节选
第十二条（节选）　保健用品审批机关、评审专家组、检验机构不得泄露申报企业的商业秘密。
直接禁止行为
-/
def check_a61d605622df_12 : Rule := ⟨.direct, "保健用品审批机关、评审专家组、检验机构", "", "泄露申报企业的商业秘密"⟩
theorem rule_a61d605622df_12 (e : Evidence) :
    review check_a61d605622df_12 e = .conflict ↔ conflictFacts check_a61d605622df_12 e :=
  conflict_iff check_a61d605622df_12 e
example : tests check_a61d605622df_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省信息化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf23b98e3f2a
原文节选
第十九条（节选）　建设单位不得将信息化工程项目发包给不具备相应资质的单位。
直接禁止行为
-/
def check_ad01ba2e01b0_19 : Rule := ⟨.direct, "建设单位", "", "将信息化工程项目发包给不具备相应资质的单位"⟩
theorem rule_ad01ba2e01b0_19 (e : Evidence) :
    review check_ad01ba2e01b0_19 e = .conflict ↔ conflictFacts check_ad01ba2e01b0_19 e :=
  conflict_iff check_ad01ba2e01b0_19 e
example : tests check_ad01ba2e01b0_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第二十九条（节选）　公证书自出证之日起即具有法律证明效力，非经法定程序不得变更或者撤销。
直接禁止行为
-/
def check_a9b8c7ab3dbf_29 : Rule := ⟨.direct, "公证书自出证之日起即具有法律证明效力，非经法定程序", "", "变更或者撤销"⟩
theorem rule_a9b8c7ab3dbf_29 (e : Evidence) :
    review check_a9b8c7ab3dbf_29 e = .conflict ↔ conflictFacts check_a9b8c7ab3dbf_29 e :=
  conflict_iff check_a9b8c7ab3dbf_29 e
example : tests check_a9b8c7ab3dbf_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省公证条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c631ad976919
原文节选
第三十八条（节选）　公民、法人或者其他组织不得以公证机构名义进行公证证明活动。
直接禁止行为
-/
def check_a9b8c7ab3dbf_38 : Rule := ⟨.direct, "公民、法人或者其他组织", "", "以公证机构名义进行公证证明活动"⟩
theorem rule_a9b8c7ab3dbf_38 (e : Evidence) :
    review check_a9b8c7ab3dbf_38 e = .conflict ↔ conflictFacts check_a9b8c7ab3dbf_38 e :=
  conflict_iff check_a9b8c7ab3dbf_38 e
example : tests check_a9b8c7ab3dbf_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1168d41d1c8a
原文节选
第三十六条（节选）　超过公路、公路桥梁、公路隧道的限载、限高、限宽、限长标准的车辆，不得在公路、公路桥梁和公路隧道行驶。
直接禁止行为
-/
def check_fe13ece2359a_36 : Rule := ⟨.direct, "超过公路、公路桥梁、公路隧道的限载、限高、限宽、限长标准的车辆，", "", "在公路、公路桥梁和公路隧道行驶"⟩
theorem rule_fe13ece2359a_36 (e : Evidence) :
    review check_fe13ece2359a_36 e = .conflict ↔ conflictFacts check_fe13ece2359a_36 e :=
  conflict_iff check_fe13ece2359a_36 e
example : tests check_fe13ece2359a_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第二十二条（节选）　各级农业技术推广机构和各项资金、物资和固定资产，任何单位和个人不得平调或者占用。
直接禁止行为
-/
def check_84fb2e1917f4_22 : Rule := ⟨.direct, "各级农业技术推广机构和各项资金、物资和固定资产，任何单位和个人", "", "平调或者占用"⟩
theorem rule_84fb2e1917f4_22 (e : Evidence) :
    review check_84fb2e1917f4_22 e = .conflict ↔ conflictFacts check_84fb2e1917f4_22 e :=
  conflict_iff check_84fb2e1917f4_22 e
example : tests check_84fb2e1917f4_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第十九条（节选）　不得自行拼装农业机械。
直接禁止行为
-/
def check_ab3ae86e2ad9_19 : Rule := ⟨.direct, "", "", "自行拼装农业机械"⟩
theorem rule_ab3ae86e2ad9_19 (e : Evidence) :
    review check_ab3ae86e2ad9_19 e = .conflict ↔ conflictFacts check_ab3ae86e2ad9_19 e :=
  conflict_iff check_ab3ae86e2ad9_19 e
example : tests check_ab3ae86e2ad9_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第二十五条（节选）　禁止拖拉机从事客运。
直接禁止行为
-/
def check_ab3ae86e2ad9_25 : Rule := ⟨.direct, "", "", "拖拉机从事客运"⟩
theorem rule_ab3ae86e2ad9_25 (e : Evidence) :
    review check_ab3ae86e2ad9_25 e = .conflict ↔ conflictFacts check_ab3ae86e2ad9_25 e :=
  conflict_iff check_ab3ae86e2ad9_25 e
example : tests check_ab3ae86e2ad9_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第十二条（节选）　禁止违反法律、法规规定向农产品产地排放或者倾倒废水、废气、固体废物或者其他有毒有害物质。
直接禁止行为
-/
def check_3e277fbdb6ae_12 : Rule := ⟨.direct, "", "", "违反法律、法规规定向农产品产地排放或者倾倒废水、废气、固体废物或者其他有毒有害物质"⟩
theorem rule_3e277fbdb6ae_12 (e : Evidence) :
    review check_3e277fbdb6ae_12 e = .conflict ↔ conflictFacts check_3e277fbdb6ae_12 e :=
  conflict_iff check_3e277fbdb6ae_12 e
example : tests check_3e277fbdb6ae_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第二十五条（节选）　禁止将不再分装的包装种子拆包销售或者再委托其他单位和个人代销种子。
直接禁止行为
-/
def check_b2202d0dd9e2_25 : Rule := ⟨.direct, "", "", "将不再分装的包装种子拆包销售或者再委托其他单位和个人代销种子"⟩
theorem rule_b2202d0dd9e2_25 (e : Evidence) :
    review check_b2202d0dd9e2_25 e = .conflict ↔ conflictFacts check_b2202d0dd9e2_25 e :=
  conflict_iff check_b2202d0dd9e2_25 e
example : tests check_b2202d0dd9e2_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第三十七条（节选）　禁止生产经营假、劣种子。
直接禁止行为
-/
def check_b2202d0dd9e2_37 : Rule := ⟨.direct, "", "", "生产经营假、劣种子"⟩
theorem rule_b2202d0dd9e2_37 (e : Evidence) :
    review check_b2202d0dd9e2_37 e = .conflict ↔ conflictFacts check_b2202d0dd9e2_37 e :=
  conflict_iff check_b2202d0dd9e2_37 e
example : tests check_b2202d0dd9e2_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd675a3e69
原文节选
第二十一条（节选）　禁止任何单位和个人侵占、私分、哄抢、平调、截留、挪用集体资产。
直接禁止行为
-/
def check_32375b969118_21 : Rule := ⟨.direct, "", "", "任何单位和个人侵占、私分、哄抢、平调、截留、挪用集体资产"⟩
theorem rule_32375b969118_21 (e : Evidence) :
    review check_32375b969118_21 e = .conflict ↔ conflictFacts check_32375b969118_21 e :=
  conflict_iff check_32375b969118_21 e
example : tests check_32375b969118_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省华侨捐赠公益事业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c36226043e
原文节选
第五条（节选）　受赠财产受法律保护，任何单位和个人不得挪用、侵占、贪污、损毁。
直接禁止行为
-/
def check_003ff34e21d9_5 : Rule := ⟨.direct, "受赠财产受法律保护，任何单位和个人", "", "挪用、侵占、贪污、损毁"⟩
theorem rule_003ff34e21d9_5 (e : Evidence) :
    review check_003ff34e21d9_5 e = .conflict ↔ conflictFacts check_003ff34e21d9_5 e :=
  conflict_iff check_003ff34e21d9_5 e
example : tests check_003ff34e21d9_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第六条（节选）　任何部门和单位不得设置障碍或者实行歧视待遇。
直接禁止行为
-/
def check_4e438a91b81e_6 : Rule := ⟨.direct, "任何部门和单位", "", "设置障碍或者实行歧视待遇"⟩
theorem rule_4e438a91b81e_6 (e : Evidence) :
    review check_4e438a91b81e_6 e = .conflict ↔ conflictFacts check_4e438a91b81e_6 e :=
  conflict_iff check_4e438a91b81e_6 e
example : tests check_4e438a91b81e_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第十八条（节选）　鼓励和支持华侨个人、华侨投资企业和华侨社会团体依法自愿和无偿捐赠财产用于公益事业，任何组织和个人不得对华侨进行劝募或者变相劝募。
直接禁止行为
-/
def check_4e438a91b81e_18 : Rule := ⟨.direct, "鼓励和支持华侨个人、华侨投资企业和华侨社会团体依法自愿和无偿捐赠财产用于公益事业，任何组织和个人", "", "对华侨进行劝募或者变相劝募"⟩
theorem rule_4e438a91b81e_18 (e : Evidence) :
    review check_4e438a91b81e_18 e = .conflict ↔ conflictFacts check_4e438a91b81e_18 e :=
  conflict_iff check_4e438a91b81e_18 e
example : tests check_4e438a91b81e_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第二十一条（节选）　任何组织和个人不得擅自对华侨投资企业增设收费项目、提高收费标准或者重复收费；
擅自行为限制
-/
def check_4e438a91b81e_21 : Rule := ⟨.unilateral, "任何组织和个人", "擅自", "对华侨投资企业增设收费项目、提高收费标准或者重复收费"⟩
theorem rule_4e438a91b81e_21 (e : Evidence) :
    review check_4e438a91b81e_21 e = .conflict ↔ conflictFacts check_4e438a91b81e_21 e :=
  conflict_iff check_4e438a91b81e_21 e
example : tests check_4e438a91b81e_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eee8ebd292ee4
原文节选
第二十七条（节选）　华侨依法继承的遗产、接受的馈赠，任何组织和个人不得非法侵占和干预。
直接禁止行为
-/
def check_4e438a91b81e_27 : Rule := ⟨.direct, "华侨依法继承的遗产、接受的馈赠，任何组织和个人", "", "非法侵占和干预"⟩
theorem rule_4e438a91b81e_27 (e : Evidence) :
    review check_4e438a91b81e_27 e = .conflict ↔ conflictFacts check_4e438a91b81e_27 e :=
  conflict_iff check_4e438a91b81e_27 e
example : tests check_4e438a91b81e_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第十七条（节选）　承担古树名木大树资源普查、日常监测、调查等职责的有关部门及其工作人员不得瞒报、谎报古树名木大树。
直接禁止行为
-/
def check_e79eae5b1b8a_17 : Rule := ⟨.direct, "承担古树名木大树资源普查、日常监测、调查等职责的有关部门及其工作人员", "", "瞒报、谎报古树名木大树"⟩
theorem rule_e79eae5b1b8a_17 (e : Evidence) :
    review check_e79eae5b1b8a_17 e = .conflict ↔ conflictFacts check_e79eae5b1b8a_17 e :=
  conflict_iff check_e79eae5b1b8a_17 e
example : tests check_e79eae5b1b8a_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第四十条（节选）　境外机构或者个人不得擅自采集或者收购古树名木的树干、树枝以及死亡的古树名木及其树根、枯枝。
擅自行为限制
-/
def check_e79eae5b1b8a_40 : Rule := ⟨.unilateral, "境外机构或者个人", "擅自", "采集或者收购古树名木的树干、树枝以及死亡的古树名木及其树根、枯枝"⟩
theorem rule_e79eae5b1b8a_40 (e : Evidence) :
    review check_e79eae5b1b8a_40 e = .conflict ↔ conflictFacts check_e79eae5b1b8a_40 e :=
  conflict_iff check_e79eae5b1b8a_40 e
example : tests check_e79eae5b1b8a_40 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第三十五条（节选）　公民参加各级人民代表大会代表的选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_e5d95655f0a8_35 : Rule := ⟨.direct, "公民参加各级人民代表大会代表的选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_e5d95655f0a8_35 (e : Evidence) :
    review check_e5d95655f0a8_35 e = .conflict ↔ conflictFacts check_e5d95655f0a8_35 e :=
  conflict_iff check_e5d95655f0a8_35 e
example : tests check_e5d95655f0a8_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第三十六条（节选）　代表候选人不得担任本选区和选举大会的主持人、监票人和计票人。
直接禁止行为
-/
def check_e5d95655f0a8_36 : Rule := ⟨.direct, "代表候选人", "", "担任本选区和选举大会的主持人、监票人和计票人"⟩
theorem rule_e5d95655f0a8_36 (e : Evidence) :
    review check_e5d95655f0a8_36 e = .conflict ↔ conflictFacts check_e5d95655f0a8_36 e :=
  conflict_iff check_e5d95655f0a8_36 e
example : tests check_e5d95655f0a8_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad5d05b5d61
原文节选
第二十七条（节选）　在工作日的十二时至十四时三十分、二十二时至次日八时之间以及法定休息日，禁止在城市住宅楼、以居住为主的综合楼内进行产生噪声、振动的装饰装修作业。
直接禁止行为
-/
def check_b581e6e7ef0b_27 : Rule := ⟨.direct, "在工作日的十二时至十四时三十分、二十二时至次日八时之间以及法定休息日，", "", "在城市住宅楼、以居住为主的综合楼内进行产生噪声、振动的装饰装修作业"⟩
theorem rule_b581e6e7ef0b_27 (e : Evidence) :
    review check_b581e6e7ef0b_27 e = .conflict ↔ conflictFacts check_b581e6e7ef0b_27 e :=
  conflict_iff check_b581e6e7ef0b_27 e
example : tests check_b581e6e7ef0b_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第十八条（节选）　禁止向生活垃圾收集设施中投放工业固体废物。
直接禁止行为
-/
def check_8be41f09ca4b_18 : Rule := ⟨.direct, "", "", "向生活垃圾收集设施中投放工业固体废物"⟩
theorem rule_8be41f09ca4b_18 (e : Evidence) :
    review check_8be41f09ca4b_18 e = .conflict ↔ conflictFacts check_8be41f09ca4b_18 e :=
  conflict_iff check_8be41f09ca4b_18 e
example : tests check_8be41f09ca4b_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第二十七条（节选）　禁止擅自关闭、闲置或者拆除生活垃圾处置的设施、场所；
擅自行为限制
-/
def check_8be41f09ca4b_27 : Rule := ⟨.unilateral, "", "擅自", "关闭、闲置或者拆除生活垃圾处置的设施、场所"⟩
theorem rule_8be41f09ca4b_27 (e : Evidence) :
    review check_8be41f09ca4b_27 e = .conflict ↔ conflictFacts check_8be41f09ca4b_27 e :=
  conflict_iff check_8be41f09ca4b_27 e
example : tests check_8be41f09ca4b_27 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第三十四条（节选）　禁止将厨余垃圾随意倾倒、堆放和排入雨水管道、污水排水管道、河道、公共厕所。
直接禁止行为
-/
def check_8be41f09ca4b_34 : Rule := ⟨.direct, "", "", "将厨余垃圾随意倾倒、堆放和排入雨水管道、污水排水管道、河道、公共厕所"⟩
theorem rule_8be41f09ca4b_34 (e : Evidence) :
    review check_8be41f09ca4b_34 e = .conflict ↔ conflictFacts check_8be41f09ca4b_34 e :=
  conflict_iff check_8be41f09ca4b_34 e
example : tests check_8be41f09ca4b_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad3bfea4f38
原文节选
第五十一条（节选）　禁止将危险废物混入生活垃圾或者其他废物贮存、运输。
直接禁止行为
-/
def check_8be41f09ca4b_51 : Rule := ⟨.direct, "", "", "将危险废物混入生活垃圾或者其他废物贮存、运输"⟩
theorem rule_8be41f09ca4b_51 (e : Evidence) :
    review check_8be41f09ca4b_51 e = .conflict ↔ conflictFacts check_8be41f09ca4b_51 e :=
  conflict_iff check_8be41f09ca4b_51 e
example : tests check_8be41f09ca4b_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省土地整治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf6b9a984ffd
原文节选
第十条（节选）　土地整治项目中的土地开发，不得在大于20度的坡地进行。
直接禁止行为
-/
def check_02ae5f3ccc9d_10 : Rule := ⟨.direct, "土地整治项目中的土地开发，", "", "在大于20度的坡地进行"⟩
theorem rule_02ae5f3ccc9d_10 (e : Evidence) :
    review check_02ae5f3ccc9d_10 e = .conflict ↔ conflictFacts check_02ae5f3ccc9d_10 e :=
  conflict_iff check_02ae5f3ccc9d_10 e
example : tests check_02ae5f3ccc9d_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第四十条（节选）　禁止违反国家规定低价出让国有土地使用权。
直接禁止行为
-/
def check_8fb18be3bb51_40 : Rule := ⟨.direct, "", "", "违反国家规定低价出让国有土地使用权"⟩
theorem rule_8fb18be3bb51_40 (e : Evidence) :
    review check_8fb18be3bb51_40 e = .conflict ↔ conflictFacts check_8fb18be3bb51_40 e :=
  conflict_iff check_8fb18be3bb51_40 e
example : tests check_8fb18be3bb51_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b86ef9b6f58d1
原文节选
第十八条（节选）　公共汽车客运经营者不得转让客运经营权或者以承包、挂靠等方式变相转让客运经营权。
直接禁止行为
-/
def check_92abd2f60118_18 : Rule := ⟨.direct, "公共汽车客运经营者", "", "转让客运经营权或者以承包、挂靠等方式变相转让客运经营权"⟩
theorem rule_92abd2f60118_18 (e : Evidence) :
    review check_92abd2f60118_18 e = .conflict ↔ conflictFacts check_92abd2f60118_18 e :=
  conflict_iff check_92abd2f60118_18 e
example : tests check_92abd2f60118_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第七条（节选）　房地产开发企业资质证书不得出租、出借、转让或者变相出租、出借、转让。
直接禁止行为
-/
def check_ccc6e08697fc_7 : Rule := ⟨.direct, "房地产开发企业资质证书", "", "出租、出借、转让或者变相出租、出借、转让"⟩
theorem rule_ccc6e08697fc_7 (e : Evidence) :
    review check_ccc6e08697fc_7 e = .conflict ↔ conflictFacts check_ccc6e08697fc_7 e :=
  conflict_iff check_ccc6e08697fc_7 e
example : tests check_ccc6e08697fc_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第三十五条（节选）　房地产开发企业不得将已经预售的商品房进行抵押；
直接禁止行为
-/
def check_ccc6e08697fc_35 : Rule := ⟨.direct, "房地产开发企业", "", "将已经预售的商品房进行抵押"⟩
theorem rule_ccc6e08697fc_35 (e : Evidence) :
    review check_ccc6e08697fc_35 e = .conflict ↔ conflictFacts check_ccc6e08697fc_35 e :=
  conflict_iff check_ccc6e08697fc_35 e
example : tests check_ccc6e08697fc_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省城镇房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019300f1ccf968de
原文节选
第五十四条（节选）　房地产经纪机构、房地产经纪人员不得通过其他结算账户代收、代付交易资金。
直接禁止行为
-/
def check_ccc6e08697fc_54 : Rule := ⟨.direct, "房地产经纪机构、房地产经纪人员", "", "通过其他结算账户代收、代付交易资金"⟩
theorem rule_ccc6e08697fc_54 (e : Evidence) :
    review check_ccc6e08697fc_54 e = .conflict ↔ conflictFacts check_ccc6e08697fc_54 e :=
  conflict_iff check_ccc6e08697fc_54 e
example : tests check_ccc6e08697fc_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第二十条（节选）　燃气汽车加气站不得向无使用登记证或者与使用登记信息不一致的车用气瓶加气。
直接禁止行为
-/
def check_fd9490a6d090_20 : Rule := ⟨.direct, "燃气汽车加气站", "", "向无使用登记证或者与使用登记信息不一致的车用气瓶加气"⟩
theorem rule_fd9490a6d090_20 (e : Evidence) :
    review check_fd9490a6d090_20 e = .conflict ↔ conflictFacts check_fd9490a6d090_20 e :=
  conflict_iff check_fd9490a6d090_20 e
example : tests check_fd9490a6d090_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d3ae8905cf
原文节选
第二十一条（节选）　禁止销售不符合国家规定的燃气燃烧器具和燃气安全设施、设备。
直接禁止行为
-/
def check_fd9490a6d090_21 : Rule := ⟨.direct, "", "", "销售不符合国家规定的燃气燃烧器具和燃气安全设施、设备"⟩
theorem rule_fd9490a6d090_21 (e : Evidence) :
    review check_fd9490a6d090_21 e = .conflict ↔ conflictFacts check_fd9490a6d090_21 e :=
  conflict_iff check_fd9490a6d090_21 e
example : tests check_fd9490a6d090_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第二十二条（节选）　使用数据不得用于非法目的和用途。
直接禁止行为
-/
def check_a29264758ec6_22 : Rule := ⟨.direct, "使用数据", "", "用于非法目的和用途"⟩
theorem rule_a29264758ec6_22 (e : Evidence) :
    review check_a29264758ec6_22 e = .conflict ↔ conflictFacts check_a29264758ec6_22 e :=
  conflict_iff check_a29264758ec6_22 e
example : tests check_a29264758ec6_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第二十九条（节选）　禁止非法采集、窃取、存储、传输、使用、买卖个人信息。
直接禁止行为
-/
def check_a29264758ec6_29 : Rule := ⟨.direct, "", "", "非法采集、窃取、存储、传输、使用、买卖个人信息"⟩
theorem rule_a29264758ec6_29 (e : Evidence) :
    review check_a29264758ec6_29 e = .conflict ↔ conflictFacts check_a29264758ec6_29 e :=
  conflict_iff check_a29264758ec6_29 e
example : tests check_a29264758ec6_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第十六条（节选）　禁止在城市规划区内新建改建扩建水泥、煤化工、燃煤火电、焦化、金属冶炼、陶瓷等大气污染严重的产业项目。
直接禁止行为
-/
def check_af8aece8f9ad_16 : Rule := ⟨.direct, "", "", "在城市规划区内新建改建扩建水泥、煤化工、燃煤火电、焦化、金属冶炼、陶瓷等大气污染严重的产业项目"⟩
theorem rule_af8aece8f9ad_16 (e : Evidence) :
    review check_af8aece8f9ad_16 e = .conflict ↔ conflictFacts check_af8aece8f9ad_16 e :=
  conflict_iff check_af8aece8f9ad_16 e
example : tests check_af8aece8f9ad_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第二十四条（节选）　禁止通过偷排、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行大气污染防治设施等逃避监管的方式排放大气污染物。
直接禁止行为
-/
def check_af8aece8f9ad_24 : Rule := ⟨.direct, "", "", "通过偷排、篡改或者伪造监测数据、以逃避现场检查为目的的临时停产、非紧急情况下开启应急排放通道、不正常运行大气污染防治设施等逃避监管的方式排放大气污染物"⟩
theorem rule_af8aece8f9ad_24 (e : Evidence) :
    review check_af8aece8f9ad_24 e = .conflict ↔ conflictFacts check_af8aece8f9ad_24 e :=
  conflict_iff check_af8aece8f9ad_24 e
example : tests check_af8aece8f9ad_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第三十八条（节选）　禁止在限制燃煤区新建扩建燃用煤炭的锅炉、窑炉、发电机组等设施。
直接禁止行为
-/
def check_af8aece8f9ad_38 : Rule := ⟨.direct, "", "", "在限制燃煤区新建扩建燃用煤炭的锅炉、窑炉、发电机组等设施"⟩
theorem rule_af8aece8f9ad_38 (e : Evidence) :
    review check_af8aece8f9ad_38 e = .conflict ↔ conflictFacts check_af8aece8f9ad_38 e :=
  conflict_iff check_af8aece8f9ad_38 e
example : tests check_af8aece8f9ad_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第三十九条（节选）　在集中供热管网覆盖地区，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_af8aece8f9ad_39 : Rule := ⟨.direct, "在集中供热管网覆盖地区，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_af8aece8f9ad_39 (e : Evidence) :
    review check_af8aece8f9ad_39 e = .conflict ↔ conflictFacts check_af8aece8f9ad_39 e :=
  conflict_iff check_af8aece8f9ad_39 e
example : tests check_af8aece8f9ad_39 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第四十八条（节选）　禁止驾驶大气污染物排放检验不合格或者行驶时排放黑烟等明显可见污染物的机动车上路行驶。
直接禁止行为
-/
def check_af8aece8f9ad_48 : Rule := ⟨.direct, "", "", "驾驶大气污染物排放检验不合格或者行驶时排放黑烟等明显可见污染物的机动车上路行驶"⟩
theorem rule_af8aece8f9ad_48 (e : Evidence) :
    review check_af8aece8f9ad_48 e = .conflict ↔ conflictFacts check_af8aece8f9ad_48 e :=
  conflict_iff check_af8aece8f9ad_48 e
example : tests check_af8aece8f9ad_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第五十条（节选）　禁止生产、进口或者销售不符合大气污染物排放标准的机动车、非道路移动机械及其发动机。
直接禁止行为
-/
def check_af8aece8f9ad_50 : Rule := ⟨.direct, "", "", "生产、进口或者销售不符合大气污染物排放标准的机动车、非道路移动机械及其发动机"⟩
theorem rule_af8aece8f9ad_50 (e : Evidence) :
    review check_af8aece8f9ad_50 e = .conflict ↔ conflictFacts check_af8aece8f9ad_50 e :=
  conflict_iff check_af8aece8f9ad_50 e
example : tests check_af8aece8f9ad_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第六十三条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_af8aece8f9ad_63 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_af8aece8f9ad_63 (e : Evidence) :
    review check_af8aece8f9ad_63 e = .conflict ↔ conflictFacts check_af8aece8f9ad_63 e :=
  conflict_iff check_af8aece8f9ad_63 e
example : tests check_af8aece8f9ad_63 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省安全技术防范管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300c784a246f5
原文节选
第十八条（节选）　建设单位或者总承包单位不得将技防系统工程发包给不符合国家规定条件的单位或者个人设计、施工、维修。
直接禁止行为
-/
def check_5f40d56fd4fe_18 : Rule := ⟨.direct, "建设单位或者总承包单位", "", "将技防系统工程发包给不符合国家规定条件的单位或者个人设计、施工、维修"⟩
theorem rule_5f40d56fd4fe_18 (e : Evidence) :
    review check_5f40d56fd4fe_18 e = .conflict ↔ conflictFacts check_5f40d56fd4fe_18 e :=
  conflict_iff check_5f40d56fd4fe_18 e
example : tests check_5f40d56fd4fe_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第十八条（节选）　非宗教团体不得申请设立宗教活动场所。
直接禁止行为
-/
def check_5ca8e990f689_18 : Rule := ⟨.direct, "非宗教团体", "", "申请设立宗教活动场所"⟩
theorem rule_5ca8e990f689_18 (e : Evidence) :
    review check_5ca8e990f689_18 e = .conflict ↔ conflictFacts check_5ca8e990f689_18 e :=
  conflict_iff check_5ca8e990f689_18 e
example : tests check_5ca8e990f689_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第五十一条（节选）　其他组织或者个人在对外经济、文化等合作交流活动中，不得接受附加的宗教条件。
直接禁止行为
-/
def check_5ca8e990f689_51 : Rule := ⟨.direct, "其他组织或者个人在对外经济、文化等合作交流活动中，", "", "接受附加的宗教条件"⟩
theorem rule_5ca8e990f689_51 (e : Evidence) :
    review check_5ca8e990f689_51 e = .conflict ↔ conflictFacts check_5ca8e990f689_51 e :=
  conflict_iff check_5ca8e990f689_51 e
example : tests check_5ca8e990f689_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ef23b5ca914b6
原文节选
第二十一条（节选）　居民委员会成员及其近亲属不得担任居务监督委员会成员。
直接禁止行为
-/
def check_39e9a4982da2_21 : Rule := ⟨.direct, "居民委员会成员及其近亲属", "", "担任居务监督委员会成员"⟩
theorem rule_39e9a4982da2_21 (e : Evidence) :
    review check_39e9a4982da2_21 e = .conflict ↔ conflictFacts check_39e9a4982da2_21 e :=
  conflict_iff check_39e9a4982da2_21 e
example : tests check_39e9a4982da2_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第三十七条（节选）　倡导新时代婚育文化，不得以任何形式干涉、包办、买卖婚姻和借婚姻索取财物。
直接禁止行为
-/
def check_8c87335f528a_37 : Rule := ⟨.direct, "倡导新时代婚育文化，", "", "以任何形式干涉、包办、买卖婚姻和借婚姻索取财物"⟩
theorem rule_8c87335f528a_37 (e : Evidence) :
    review check_8c87335f528a_37 e = .conflict ↔ conflictFacts check_8c87335f528a_37 e :=
  conflict_iff check_8c87335f528a_37 e
example : tests check_8c87335f528a_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第四十一条（节选）　不得歧视、虐待、遗弃、残害老龄妇女和病残妇女。
直接禁止行为
-/
def check_8c87335f528a_41 : Rule := ⟨.direct, "", "", "歧视、虐待、遗弃、残害老龄妇女和病残妇女"⟩
theorem rule_8c87335f528a_41 (e : Evidence) :
    review check_8c87335f528a_41 e = .conflict ↔ conflictFacts check_8c87335f528a_41 e :=
  conflict_iff check_8c87335f528a_41 e
example : tests check_8c87335f528a_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第十条（节选）　普通中小学、特殊教育学校、中等职业学校、专门学校、幼儿园的校园内、出入口以及周边，不得设置烟草制品零售点。
直接禁止行为
-/
def check_ed63417f03ac_10 : Rule := ⟨.direct, "普通中小学、特殊教育学校、中等职业学校、专门学校、幼儿园的校园内、出入口以及周边，", "", "设置烟草制品零售点"⟩
theorem rule_ed63417f03ac_10 (e : Evidence) :
    review check_ed63417f03ac_10 e = .conflict ↔ conflictFacts check_ed63417f03ac_10 e :=
  conflict_iff check_ed63417f03ac_10 e
example : tests check_ed63417f03ac_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第十五条（节选）　禁止利用自动售货机或者其他自动售货形式销售或者变相销售烟草制品。
直接禁止行为
-/
def check_ed63417f03ac_15 : Rule := ⟨.direct, "", "", "利用自动售货机或者其他自动售货形式销售或者变相销售烟草制品"⟩
theorem rule_ed63417f03ac_15 (e : Evidence) :
    review check_ed63417f03ac_15 e = .conflict ↔ conflictFacts check_ed63417f03ac_15 e :=
  conflict_iff check_ed63417f03ac_15 e
example : tests check_ed63417f03ac_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d65a7b48c6e72
原文节选
第十六条（节选）　禁止销售专供出口的烟草制品、出口倒流的国产烟草制品、无国家规定标识的外国烟草制品和其他非法流入境内市场的烟草制品。
直接禁止行为
-/
def check_ed63417f03ac_16 : Rule := ⟨.direct, "", "", "销售专供出口的烟草制品、出口倒流的国产烟草制品、无国家规定标识的外国烟草制品和其他非法流入境内市场的烟草制品"⟩
theorem rule_ed63417f03ac_16 (e : Evidence) :
    review check_ed63417f03ac_16 e = .conflict ↔ conflictFacts check_ed63417f03ac_16 e :=
  conflict_iff check_ed63417f03ac_16 e
example : tests check_ed63417f03ac_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第三条（节选）　依法举行的集会、游行、示威，任何人不得以暴力、胁迫或者其他手段进行扰乱、冲击和破坏。
直接禁止行为
-/
def check_e270f298d61e_3 : Rule := ⟨.direct, "依法举行的集会、游行、示威，任何人", "", "以暴力、胁迫或者其他手段进行扰乱、冲击和破坏"⟩
theorem rule_e270f298d61e_3 (e : Evidence) :
    review check_e270f298d61e_3 e = .conflict ↔ conflictFacts check_e270f298d61e_3 e :=
  conflict_iff check_e270f298d61e_3 e
example : tests check_e270f298d61e_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128888c933fb3
原文节选
第二十八条（节选）　外国人在本省境内非经市、州、地以上公安机关批准不得参加集会、游行、示威。
直接禁止行为
-/
def check_e270f298d61e_28 : Rule := ⟨.direct, "外国人在本省境内非经市、州、地以上公安机关批准", "", "参加集会、游行、示威"⟩
theorem rule_e270f298d61e_28 (e : Evidence) :
    review check_e270f298d61e_28 e = .conflict ↔ conflictFacts check_e270f298d61e_28 e :=
  conflict_iff check_e270f298d61e_28 e
example : tests check_e270f298d61e_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省市政公用事业特许经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7da1208b5
原文节选
第三十五条（节选）　被撤销特许经营权的法人或者其他组织，3年内不得申请从事市政公用事业特许经营。
直接禁止行为
-/
def check_68dfe638cb55_35 : Rule := ⟨.direct, "被撤销特许经营权的法人或者其他组织，3年内", "", "申请从事市政公用事业特许经营"⟩
theorem rule_68dfe638cb55_35 (e : Evidence) :
    review check_68dfe638cb55_35 e = .conflict ↔ conflictFacts check_68dfe638cb55_35 e :=
  conflict_iff check_68dfe638cb55_35 e
example : tests check_68dfe638cb55_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第十九条（节选）　广播电视发射台和转播台不得自行制作、播放节目。
直接禁止行为
-/
def check_375899f30040_19 : Rule := ⟨.direct, "广播电视发射台和转播台", "", "自行制作、播放节目"⟩
theorem rule_375899f30040_19 (e : Evidence) :
    review check_375899f30040_19 e = .conflict ↔ conflictFacts check_375899f30040_19 e :=
  conflict_iff check_375899f30040_19 e
example : tests check_375899f30040_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第二十条（节选）　个人不得安装和使用卫星地面接收设施。
直接禁止行为
-/
def check_375899f30040_20 : Rule := ⟨.direct, "个人", "", "安装和使用卫星地面接收设施"⟩
theorem rule_375899f30040_20 (e : Evidence) :
    review check_375899f30040_20 e = .conflict ↔ conflictFacts check_375899f30040_20 e :=
  conflict_iff check_375899f30040_20 e
example : tests check_375899f30040_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第二十六条（节选）　广播电视台（站）不得搞有偿新闻；
直接禁止行为
-/
def check_375899f30040_26 : Rule := ⟨.direct, "广播电视台（站）", "", "搞有偿新闻"⟩
theorem rule_375899f30040_26 (e : Evidence) :
    review check_375899f30040_26 e = .conflict ↔ conflictFacts check_375899f30040_26 e :=
  conflict_iff check_375899f30040_26 e
example : tests check_375899f30040_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第二十九条（节选）　禁止电视台播放无制作许可证的电视剧。
直接禁止行为
-/
def check_375899f30040_29 : Rule := ⟨.direct, "", "", "电视台播放无制作许可证的电视剧"⟩
theorem rule_375899f30040_29 (e : Evidence) :
    review check_375899f30040_29 e = .conflict ↔ conflictFacts check_375899f30040_29 e :=
  conflict_iff check_375899f30040_29 e
example : tests check_375899f30040_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第三条（节选）　禁止以任何形式分割、封锁、垄断建筑市场。
直接禁止行为
-/
def check_314e16b7b217_3 : Rule := ⟨.direct, "", "", "以任何形式分割、封锁、垄断建筑市场"⟩
theorem rule_314e16b7b217_3 (e : Evidence) :
    review check_314e16b7b217_3 e = .conflict ↔ conflictFacts check_314e16b7b217_3 e :=
  conflict_iff check_314e16b7b217_3 e
example : tests check_314e16b7b217_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第二十五条（节选）　有形建筑市场不得与招标代理机构有隶属关系或者经济利益关系。
直接禁止行为
-/
def check_314e16b7b217_25 : Rule := ⟨.direct, "有形建筑市场", "", "与招标代理机构有隶属关系或者经济利益关系"⟩
theorem rule_314e16b7b217_25 (e : Evidence) :
    review check_314e16b7b217_25 e = .conflict ↔ conflictFacts check_314e16b7b217_25 e :=
  conflict_iff check_314e16b7b217_25 e
example : tests check_314e16b7b217_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第四十九条（节选）　施工单位不得克扣或者拖欠务工人员工资报酬。
直接禁止行为
-/
def check_314e16b7b217_49 : Rule := ⟨.direct, "施工单位", "", "克扣或者拖欠务工人员工资报酬"⟩
theorem rule_314e16b7b217_49 (e : Evidence) :
    review check_314e16b7b217_49 e = .conflict ↔ conflictFacts check_314e16b7b217_49 e :=
  conflict_iff check_314e16b7b217_49 e
example : tests check_314e16b7b217_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第九条（节选）　任何单位和部门不得自行制订工程建设项目的招标范围和标准。
直接禁止行为
-/
def check_f3c80488bb5b_9 : Rule := ⟨.direct, "任何单位和部门", "", "自行制订工程建设项目的招标范围和标准"⟩
theorem rule_f3c80488bb5b_9 (e : Evidence) :
    review check_f3c80488bb5b_9 e = .conflict ↔ conflictFacts check_f3c80488bb5b_9 e :=
  conflict_iff check_f3c80488bb5b_9 e
example : tests check_f3c80488bb5b_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第二十三条（节选）　招标人不得以业绩、奖项等条件限制、排斥潜在投标人或者投标人参与资格预审或者投标。
直接禁止行为
-/
def check_f3c80488bb5b_23 : Rule := ⟨.direct, "招标人", "", "以业绩、奖项等条件限制、排斥潜在投标人或者投标人参与资格预审或者投标"⟩
theorem rule_f3c80488bb5b_23 (e : Evidence) :
    review check_f3c80488bb5b_23 e = .conflict ↔ conflictFacts check_f3c80488bb5b_23 e :=
  conflict_iff check_f3c80488bb5b_23 e
example : tests check_f3c80488bb5b_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第二十六条（节选）　单位负责人为同一人或者存在控股、管理关系的不同投标人，不得参加同一合同项下的投标活动。
直接禁止行为
-/
def check_f3c80488bb5b_26 : Rule := ⟨.direct, "单位负责人为同一人或者存在控股、管理关系的不同投标人，", "", "参加同一合同项下的投标活动"⟩
theorem rule_f3c80488bb5b_26 (e : Evidence) :
    review check_f3c80488bb5b_26 e = .conflict ↔ conflictFacts check_f3c80488bb5b_26 e :=
  conflict_iff check_f3c80488bb5b_26 e
example : tests check_f3c80488bb5b_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第三十二条（节选）　行政监督部门的工作人员不得担任本部门负责监督项目的评标委员会成员。
直接禁止行为
-/
def check_f3c80488bb5b_32 : Rule := ⟨.direct, "行政监督部门的工作人员", "", "担任本部门负责监督项目的评标委员会成员"⟩
theorem rule_f3c80488bb5b_32 (e : Evidence) :
    review check_f3c80488bb5b_32 e = .conflict ↔ conflictFacts check_f3c80488bb5b_32 e :=
  conflict_iff check_f3c80488bb5b_32 e
example : tests check_f3c80488bb5b_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第二十七条（节选）　政务服务机构能够通过数据共享获取的信息,不得要求申请人另行提供。
直接禁止行为
-/
def check_8c04426c8c57_27 : Rule := ⟨.direct, "政务服务机构能够通过数据共享获取的信息,", "", "要求申请人另行提供"⟩
theorem rule_8c04426c8c57_27 (e : Evidence) :
    review check_8c04426c8c57_27 e = .conflict ↔ conflictFacts check_8c04426c8c57_27 e :=
  conflict_iff check_8c04426c8c57_27 e
example : tests check_8c04426c8c57_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第三十一条（节选）　上级政务服务机构不得要求申请人重复提交申请材料。
直接禁止行为
-/
def check_8c04426c8c57_31 : Rule := ⟨.direct, "上级政务服务机构", "", "要求申请人重复提交申请材料"⟩
theorem rule_8c04426c8c57_31 (e : Evidence) :
    review check_8c04426c8c57_31 e = .conflict ↔ conflictFacts check_8c04426c8c57_31 e :=
  conflict_iff check_8c04426c8c57_31 e
example : tests check_8c04426c8c57_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第三十二条（节选）　没有法律、法规依据,政务服务机构办理政务服务事项不得收取费用。
直接禁止行为
-/
def check_8c04426c8c57_32 : Rule := ⟨.direct, "没有法律、法规依据,政务服务机构办理政务服务事项", "", "收取费用"⟩
theorem rule_8c04426c8c57_32 (e : Evidence) :
    review check_8c04426c8c57_32 e = .conflict ↔ conflictFacts check_8c04426c8c57_32 e :=
  conflict_iff check_8c04426c8c57_32 e
example : tests check_8c04426c8c57_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第二十二条（节选）　数据处理者加工使用数据，不得侵害国家安全、公共利益、数据来源者合法权益。
直接禁止行为
-/
def check_10153274ecca_22 : Rule := ⟨.direct, "数据处理者加工使用数据，", "", "侵害国家安全、公共利益、数据来源者合法权益"⟩
theorem rule_10153274ecca_22 (e : Evidence) :
    review check_10153274ecca_22 e = .conflict ↔ conflictFacts check_10153274ecca_22 e :=
  conflict_iff check_10153274ecca_22 e
example : tests check_10153274ecca_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第十七条（节选）　通过合法途径处理医疗纠纷，不得在医疗场所聚众闹事。
直接禁止行为
-/
def check_0b7bbd2bd614_17 : Rule := ⟨.direct, "通过合法途径处理医疗纠纷，", "", "在医疗场所聚众闹事"⟩
theorem rule_0b7bbd2bd614_17 (e : Evidence) :
    review check_0b7bbd2bd614_17 e = .conflict ↔ conflictFacts check_0b7bbd2bd614_17 e :=
  conflict_iff check_0b7bbd2bd614_17 e
example : tests check_0b7bbd2bd614_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第三十八条（节选）　禁止家庭暴力。
直接禁止行为
-/
def check_0b7bbd2bd614_38 : Rule := ⟨.direct, "", "", "家庭暴力"⟩
theorem rule_0b7bbd2bd614_38 (e : Evidence) :
    review check_0b7bbd2bd614_38 e = .conflict ↔ conflictFacts check_0b7bbd2bd614_38 e :=
  conflict_iff check_0b7bbd2bd614_38 e
example : tests check_0b7bbd2bd614_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省新型墙体材料促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efe488fdd470d
原文节选
第十二条（节选）　禁止占用耕地、林地建窑烧砖或者在耕地、林地上取土制砖。
直接禁止行为
-/
def check_4a6f1fae5f98_12 : Rule := ⟨.direct, "", "", "占用耕地、林地建窑烧砖或者在耕地、林地上取土制砖"⟩
theorem rule_4a6f1fae5f98_12 (e : Evidence) :
    review check_4a6f1fae5f98_12 e = .conflict ↔ conflictFacts check_4a6f1fae5f98_12 e :=
  conflict_iff check_4a6f1fae5f98_12 e
example : tests check_4a6f1fae5f98_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第二十六条（节选）　禁止开发建设破坏旅游资源和生态环境的旅游项目。
直接禁止行为
-/
def check_c368abf7ef45_26 : Rule := ⟨.direct, "", "", "开发建设破坏旅游资源和生态环境的旅游项目"⟩
theorem rule_c368abf7ef45_26 (e : Evidence) :
    review check_c368abf7ef45_26 e = .conflict ↔ conflictFacts check_c368abf7ef45_26 e :=
  conflict_iff check_c368abf7ef45_26 e
example : tests check_c368abf7ef45_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第三十五条（节选）　旅游经营者和从业人员不得作虚假宣传；
直接禁止行为
-/
def check_c368abf7ef45_35 : Rule := ⟨.direct, "旅游经营者和从业人员", "", "作虚假宣传"⟩
theorem rule_c368abf7ef45_35 (e : Evidence) :
    review check_c368abf7ef45_35 e = .conflict ↔ conflictFacts check_c368abf7ef45_35 e :=
  conflict_iff check_c368abf7ef45_35 e
example : tests check_c368abf7ef45_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977791ebec5241
原文节选
第四十一条（节选）　旅行社、导游人员在旅游行程中不得串通运输企业及其工作人员欺骗、胁迫旅游者消费。
直接禁止行为
-/
def check_c368abf7ef45_41 : Rule := ⟨.direct, "旅行社、导游人员在旅游行程中", "", "串通运输企业及其工作人员欺骗、胁迫旅游者消费"⟩
theorem rule_c368abf7ef45_41 (e : Evidence) :
    review check_c368abf7ef45_41 e = .conflict ↔ conflictFacts check_c368abf7ef45_41 e :=
  conflict_iff check_c368abf7ef45_41 e
example : tests check_c368abf7ef45_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c502018ff0ad7c304470
原文节选
第十八条（节选）　不得在非指定地点倾倒、抛撒或者堆放建筑垃圾。
直接禁止行为
-/
def check_11dd5901e280_18 : Rule := ⟨.direct, "", "", "在非指定地点倾倒、抛撒或者堆放建筑垃圾"⟩
theorem rule_11dd5901e280_18 (e : Evidence) :
    review check_11dd5901e280_18 e = .conflict ↔ conflictFacts check_11dd5901e280_18 e :=
  conflict_iff check_11dd5901e280_18 e
example : tests check_11dd5901e280_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第十八条（节选）　禁止将林地开垦为耕地；
直接禁止行为
-/
def check_8c6fef6b2cdb_18 : Rule := ⟨.direct, "", "", "将林地开垦为耕地"⟩
theorem rule_8c6fef6b2cdb_18 (e : Evidence) :
    review check_8c6fef6b2cdb_18 e = .conflict ↔ conflictFacts check_8c6fef6b2cdb_18 e :=
  conflict_iff check_8c6fef6b2cdb_18 e
example : tests check_8c6fef6b2cdb_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省林木种苗条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c65721cab
原文节选
第三十八条（节选）　林业主管部门、林木种苗管理机构及其工作人员，不得参与和从事林木种苗生产经营活动。
直接禁止行为
-/
def check_bf9b91065aed_38 : Rule := ⟨.direct, "林业主管部门、林木种苗管理机构及其工作人员，", "", "参与和从事林木种苗生产经营活动"⟩
theorem rule_bf9b91065aed_38 (e : Evidence) :
    review check_bf9b91065aed_38 e = .conflict ↔ conflictFacts check_bf9b91065aed_38 e :=
  conflict_iff check_bf9b91065aed_38 e
example : tests check_bf9b91065aed_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第十九条（节选）　防护林和特种用途林不得改变为非防护林和非特种用途林。
直接禁止行为
-/
def check_b2061f3dfb25_19 : Rule := ⟨.direct, "防护林和特种用途林", "", "改变为非防护林和非特种用途林"⟩
theorem rule_b2061f3dfb25_19 (e : Evidence) :
    review check_b2061f3dfb25_19 e = .conflict ↔ conflictFacts check_b2061f3dfb25_19 e :=
  conflict_iff check_b2061f3dfb25_19 e
example : tests check_b2061f3dfb25_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第二十条（节选）　禁止任何组织和个人强令国有林场以森林、林木作抵押；
直接禁止行为
-/
def check_b2061f3dfb25_20 : Rule := ⟨.direct, "", "", "任何组织和个人强令国有林场以森林、林木作抵押"⟩
theorem rule_b2061f3dfb25_20 (e : Evidence) :
    review check_b2061f3dfb25_20 e = .conflict ↔ conflictFacts check_b2061f3dfb25_20 e :=
  conflict_iff check_b2061f3dfb25_20 e
example : tests check_b2061f3dfb25_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省森林林木林地流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad737734f79
原文节选
第十三条（节选）　自留地、自留山的林地使用权不得抵押、转让。
直接禁止行为
-/
def check_99079c04de67_13 : Rule := ⟨.direct, "自留地、自留山的林地使用权", "", "抵押、转让"⟩
theorem rule_99079c04de67_13 (e : Evidence) :
    review check_99079c04de67_13 e = .conflict ↔ conflictFacts check_99079c04de67_13 e :=
  conflict_iff check_99079c04de67_13 e
example : tests check_99079c04de67_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第三十六条（节选）　组织扑救森林火灾，不得动员残疾人、孕妇和未成年人以及其他不适宜参加森林火灾扑救的人员参加。
直接禁止行为
-/
def check_ac5a545a3520_36 : Rule := ⟨.direct, "组织扑救森林火灾，", "", "动员残疾人、孕妇和未成年人以及其他不适宜参加森林火灾扑救的人员参加"⟩
theorem rule_ac5a545a3520_36 (e : Evidence) :
    review check_ac5a545a3520_36 e = .conflict ↔ conflictFacts check_ac5a545a3520_36 e :=
  conflict_iff check_ac5a545a3520_36 e
example : tests check_ac5a545a3520_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300d636934736
原文节选
第三十八条（节选）　禁止任何单位或者个人散布虚假的森林火灾信息。
直接禁止行为
-/
def check_ac5a545a3520_38 : Rule := ⟨.direct, "", "", "任何单位或者个人散布虚假的森林火灾信息"⟩
theorem rule_ac5a545a3520_38 (e : Evidence) :
    review check_ac5a545a3520_38 e = .conflict ↔ conflictFacts check_ac5a545a3520_38 e :=
  conflict_iff check_ac5a545a3520_38 e
example : tests check_ac5a545a3520_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c349a90424
原文节选
第四十七条（节选）　禁止损坏、侵占无障碍设施或者改变其用途。
直接禁止行为
-/
def check_0cb752a9e8f6_47 : Rule := ⟨.direct, "", "", "损坏、侵占无障碍设施或者改变其用途"⟩
theorem rule_0cb752a9e8f6_47 (e : Evidence) :
    review check_0cb752a9e8f6_47 e = .conflict ↔ conflictFacts check_0cb752a9e8f6_47 e :=
  conflict_iff check_0cb752a9e8f6_47 e
example : tests check_0cb752a9e8f6_47 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第七条（节选）　禁止土葬遗体、骨灰入棺土葬。
直接禁止行为
-/
def check_d2ece5196b79_7 : Rule := ⟨.direct, "", "", "土葬遗体、骨灰入棺土葬"⟩
theorem rule_d2ece5196b79_7 (e : Evidence) :
    review check_d2ece5196b79_7 e = .conflict ↔ conflictFacts check_d2ece5196b79_7 e :=
  conflict_iff check_d2ece5196b79_7 e
example : tests check_d2ece5196b79_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第十五条（节选）　农村公益性墓地、骨灰堂不得从事经营性活动。
直接禁止行为
-/
def check_d2ece5196b79_15 : Rule := ⟨.direct, "农村公益性墓地、骨灰堂", "", "从事经营性活动"⟩
theorem rule_d2ece5196b79_15 (e : Evidence) :
    review check_d2ece5196b79_15 e = .conflict ↔ conflictFacts check_d2ece5196b79_15 e :=
  conflict_iff check_d2ece5196b79_15 e
example : tests check_d2ece5196b79_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181900f8e940190108d0da606b0
原文节选
第十八条（节选）　禁止生产、销售封建迷信殡葬用品和在火葬区生产、销售棺材等土葬用品。
直接禁止行为
-/
def check_d2ece5196b79_18 : Rule := ⟨.direct, "", "", "生产、销售封建迷信殡葬用品和在火葬区生产、销售棺材等土葬用品"⟩
theorem rule_d2ece5196b79_18 (e : Evidence) :
    review check_d2ece5196b79_18 e = .conflict ↔ conflictFacts check_d2ece5196b79_18 e :=
  conflict_iff check_d2ece5196b79_18 e
example : tests check_d2ece5196b79_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7cf349d0535
原文节选
第十七条（节选）　任何单位不得向民办学校滥收费用、附加招生的限制条件。
直接禁止行为
-/
def check_eaf112ff735c_17 : Rule := ⟨.direct, "任何单位", "", "向民办学校滥收费用、附加招生的限制条件"⟩
theorem rule_eaf112ff735c_17 (e : Evidence) :
    review check_eaf112ff735c_17 e = .conflict ↔ conflictFacts check_eaf112ff735c_17 e :=
  conflict_iff check_eaf112ff735c_17 e
example : tests check_eaf112ff735c_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第五十条（节选）　任何单位和个人不得占用国家划分的民用航空无线电专用频率；
直接禁止行为
-/
def check_c16980c9bd82_50 : Rule := ⟨.direct, "任何单位和个人", "", "占用国家划分的民用航空无线电专用频率"⟩
theorem rule_c16980c9bd82_50 (e : Evidence) :
    review check_c16980c9bd82_50 e = .conflict ↔ conflictFacts check_c16980c9bd82_50 e :=
  conflict_iff check_c16980c9bd82_50 e
example : tests check_c16980c9bd82_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第十三条（节选）　未征得省气象主管机构书面同意，有关部门不得批准期开工建设。
直接禁止行为
-/
def check_f284913e1242_13 : Rule := ⟨.direct, "未征得省气象主管机构书面同意，有关部门", "", "批准期开工建设"⟩
theorem rule_f284913e1242_13 (e : Evidence) :
    review check_f284913e1242_13 e = .conflict ↔ conflictFacts check_f284913e1242_13 e :=
  conflict_iff check_f284913e1242_13 e
example : tests check_f284913e1242_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第十四条（节选）　其他任何组织和个人不得向社会公开发布公众气象预报和灾害性天气警报。
直接禁止行为
-/
def check_f284913e1242_14 : Rule := ⟨.direct, "其他任何组织和个人", "", "向社会公开发布公众气象预报和灾害性天气警报"⟩
theorem rule_f284913e1242_14 (e : Evidence) :
    review check_f284913e1242_14 e = .conflict ↔ conflictFacts check_f284913e1242_14 e :=
  conflict_iff check_f284913e1242_14 e
example : tests check_f284913e1242_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4c0ee416c2
原文节选
第十五条（节选）　无线电管理部门指配给气象主管机构使用的频率、频道和经无线电管理部门审批的无线电台站受国家法律保护，任何单位和个人不得占用、干扰和破坏。
直接禁止行为
-/
def check_f284913e1242_15 : Rule := ⟨.direct, "无线电管理部门指配给气象主管机构使用的频率、频道和经无线电管理部门审批的无线电台站受国家法律保护，任何单位和个人", "", "占用、干扰和破坏"⟩
theorem rule_f284913e1242_15 (e : Evidence) :
    review check_f284913e1242_15 e = .conflict ↔ conflictFacts check_f284913e1242_15 e :=
  conflict_iff check_f284913e1242_15 e
example : tests check_f284913e1242_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ad8f5191465
原文节选
第二十五条（节选）　水利工程的所有者、管理者或者经营者开展供水、发电、旅游、种植、养殖等经营活动，不得改变水利工程功能、影响水利工程安全和生态环境；
直接禁止行为
-/
def check_7a1225cc6167_25 : Rule := ⟨.direct, "水利工程的所有者、管理者或者经营者开展供水、发电、旅游、种植、养殖等经营活动，", "", "改变水利工程功能、影响水利工程安全和生态环境"⟩
theorem rule_7a1225cc6167_25 (e : Evidence) :
    review check_7a1225cc6167_25 e = .conflict ↔ conflictFacts check_7a1225cc6167_25 e :=
  conflict_iff check_7a1225cc6167_25 e
example : tests check_7a1225cc6167_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第十三条（节选）　禁止开垦二十五度以上陡坡地种植农作物。
直接禁止行为
-/
def check_3fbbf88a4ed3_13 : Rule := ⟨.direct, "", "", "开垦二十五度以上陡坡地种植农作物"⟩
theorem rule_3fbbf88a4ed3_13 (e : Evidence) :
    review check_3fbbf88a4ed3_13 e = .conflict ↔ conflictFacts check_3fbbf88a4ed3_13 e :=
  conflict_iff check_3fbbf88a4ed3_13 e
example : tests check_3fbbf88a4ed3_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ae26c8414fb
原文节选
第十四条（节选）　禁止在林地、山坡地滥取地表土。
直接禁止行为
-/
def check_3fbbf88a4ed3_14 : Rule := ⟨.direct, "", "", "在林地、山坡地滥取地表土"⟩
theorem rule_3fbbf88a4ed3_14 (e : Evidence) :
    review check_3fbbf88a4ed3_14 e = .conflict ↔ conflictFacts check_3fbbf88a4ed3_14 e :=
  conflict_iff check_3fbbf88a4ed3_14 e
example : tests check_3fbbf88a4ed3_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第四十条（节选）　禁止直接或者利用渗井、渗坑、溶洞、裂隙等向水体排放、倾倒工业废渣及其他废弃物。
直接禁止行为
-/
def check_065fd24002b8_40 : Rule := ⟨.direct, "", "", "直接或者利用渗井、渗坑、溶洞、裂隙等向水体排放、倾倒工业废渣及其他废弃物"⟩
theorem rule_065fd24002b8_40 (e : Evidence) :
    review check_065fd24002b8_40 e = .conflict ↔ conflictFacts check_065fd24002b8_40 e :=
  conflict_iff check_065fd24002b8_40 e
example : tests check_065fd24002b8_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aee5d735fa1
原文节选
第六十六条（节选）　禁止在江河、湖泊、渠道、水库最高水位线以下的滩地和岸坡堆放、存贮固体废弃物和其他污染物。
直接禁止行为
-/
def check_065fd24002b8_66 : Rule := ⟨.direct, "", "", "在江河、湖泊、渠道、水库最高水位线以下的滩地和岸坡堆放、存贮固体废弃物和其他污染物"⟩
theorem rule_065fd24002b8_66 (e : Evidence) :
    review check_065fd24002b8_66 e = .conflict ↔ conflictFacts check_065fd24002b8_66 e :=
  conflict_iff check_065fd24002b8_66 e
example : tests check_065fd24002b8_66 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第十六条（节选）　禁止伪造、变造、涂改、出租、出借、倒卖或者以其他形式非法转让国内水路运输经营许可证、国内船舶管理业务经营许可证、船舶营业运输证等证件。
直接禁止行为
-/
def check_0b4121f8d584_16 : Rule := ⟨.direct, "", "", "伪造、变造、涂改、出租、出借、倒卖或者以其他形式非法转让国内水路运输经营许可证、国内船舶管理业务经营许可证、船舶营业运输证等证件"⟩
theorem rule_0b4121f8d584_16 (e : Evidence) :
    review check_0b4121f8d584_16 e = .conflict ↔ conflictFacts check_0b4121f8d584_16 e :=
  conflict_iff check_0b4121f8d584_16 e
example : tests check_0b4121f8d584_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ae027b65ee1
原文节选
第四十二条（节选）　任何船舶不得超载运输货物或者旅客。
直接禁止行为
-/
def check_0b4121f8d584_42 : Rule := ⟨.direct, "任何船舶", "", "超载运输货物或者旅客"⟩
theorem rule_0b4121f8d584_42 (e : Evidence) :
    review check_0b4121f8d584_42 e = .conflict ↔ conflictFacts check_0b4121f8d584_42 e :=
  conflict_iff check_0b4121f8d584_42 e
example : tests check_0b4121f8d584_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第十一条（节选）　城乡建设和发展不得占用河道滩地。
直接禁止行为
-/
def check_e26f067e61cc_11 : Rule := ⟨.direct, "城乡建设和发展", "", "占用河道滩地"⟩
theorem rule_e26f067e61cc_11 (e : Evidence) :
    review check_e26f067e61cc_11 e = .conflict ↔ conflictFacts check_e26f067e61cc_11 e :=
  conflict_iff check_e26f067e61cc_11 e
example : tests check_e26f067e61cc_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第三十一条（节选）　禁止在涵、闸、泵站、水库、水电站安全警戒区内捕（钓）鱼、停泊船舶、建设水上设施。
直接禁止行为
-/
def check_e26f067e61cc_31 : Rule := ⟨.direct, "", "", "在涵、闸、泵站、水库、水电站安全警戒区内捕（钓）鱼、停泊船舶、建设水上设施"⟩
theorem rule_e26f067e61cc_31 (e : Evidence) :
    review check_e26f067e61cc_31 e = .conflict ↔ conflictFacts check_e26f067e61cc_31 e :=
  conflict_iff check_e26f067e61cc_31 e
example : tests check_e26f067e61cc_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第三十六条（节选）　河道采砂作业不得影响水工程安全和航运安全。
直接禁止行为
-/
def check_e26f067e61cc_36 : Rule := ⟨.direct, "河道采砂作业", "", "影响水工程安全和航运安全"⟩
theorem rule_e26f067e61cc_36 (e : Evidence) :
    review check_e26f067e61cc_36 e = .conflict ↔ conflictFacts check_e26f067e61cc_36 e :=
  conflict_iff check_e26f067e61cc_36 e
example : tests check_e26f067e61cc_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第三十七条（节选）　河道管理范围内土地的使用不得损害河道功能或者影响河道安全。
直接禁止行为
-/
def check_e26f067e61cc_37 : Rule := ⟨.direct, "河道管理范围内土地的使用", "", "损害河道功能或者影响河道安全"⟩
theorem rule_e26f067e61cc_37 (e : Evidence) :
    review check_e26f067e61cc_37 e = .conflict ↔ conflictFacts check_e26f067e61cc_37 e :=
  conflict_iff check_e26f067e61cc_37 e
example : tests check_e26f067e61cc_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文节选
第十八条（节选）　禁止使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞。
直接禁止行为
-/
def check_b1f26de35566_18 : Rule := ⟨.direct, "", "", "使用炸鱼、毒鱼、电鱼等破坏渔业资源的方法进行捕捞"⟩
theorem rule_b1f26de35566_18 (e : Evidence) :
    review check_b1f26de35566_18 e = .conflict ↔ conflictFacts check_b1f26de35566_18 e :=
  conflict_iff check_b1f26de35566_18 e
example : tests check_b1f26de35566_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文节选
第二十条（节选）　禁止捕捞有重要经济价值的水生动物苗种。
直接禁止行为
-/
def check_b1f26de35566_20 : Rule := ⟨.direct, "", "", "捕捞有重要经济价值的水生动物苗种"⟩
theorem rule_b1f26de35566_20 (e : Evidence) :
    review check_b1f26de35566_20 e = .conflict ↔ conflictFacts check_b1f26de35566_20 e :=
  conflict_iff check_b1f26de35566_20 e
example : tests check_b1f26de35566_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第十六条（节选）　禁止任何单位和个人雇佣他人冒名顶替献血。
直接禁止行为
-/
def check_fc22918bcd9f_16 : Rule := ⟨.direct, "", "", "任何单位和个人雇佣他人冒名顶替献血"⟩
theorem rule_fc22918bcd9f_16 (e : Evidence) :
    review check_fc22918bcd9f_16 e = .conflict ↔ conflictFacts check_fc22918bcd9f_16 e :=
  conflict_iff check_fc22918bcd9f_16 e
example : tests check_fc22918bcd9f_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第十八条（节选）　禁止引进、新建、扩建和改建不符合产业政策和环境准入条件的产业、企业及项目。
直接禁止行为
-/
def check_7dcdcdea39ef_18 : Rule := ⟨.direct, "", "", "引进、新建、扩建和改建不符合产业政策和环境准入条件的产业、企业及项目"⟩
theorem rule_7dcdcdea39ef_18 (e : Evidence) :
    review check_7dcdcdea39ef_18 e = .conflict ↔ conflictFacts check_7dcdcdea39ef_18 e :=
  conflict_iff check_7dcdcdea39ef_18 e
example : tests check_7dcdcdea39ef_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05add768e14a1
原文节选
第六十一条（节选）　提起诉讼的社会组织不得通过诉讼牟取经济利益。
直接禁止行为
-/
def check_7dcdcdea39ef_61 : Rule := ⟨.direct, "提起诉讼的社会组织", "", "通过诉讼牟取经济利益"⟩
theorem rule_7dcdcdea39ef_61 (e : Evidence) :
    review check_7dcdcdea39ef_61 e = .conflict ↔ conflictFacts check_7dcdcdea39ef_61 e :=
  conflict_iff check_7dcdcdea39ef_61 e
example : tests check_7dcdcdea39ef_61 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第二十条（节选）　禁止干预生态环境监测的过程和结果。
直接禁止行为
-/
def check_99ecb89ee271_20 : Rule := ⟨.direct, "", "", "干预生态环境监测的过程和结果"⟩
theorem rule_99ecb89ee271_20 (e : Evidence) :
    review check_99ecb89ee271_20 e = .conflict ↔ conflictFacts check_99ecb89ee271_20 e :=
  conflict_iff check_99ecb89ee271_20 e
example : tests check_99ecb89ee271_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第三十一条（节选）　禁止在河流等水体中网箱养殖。
直接禁止行为
-/
def check_99ecb89ee271_31 : Rule := ⟨.direct, "", "", "在河流等水体中网箱养殖"⟩
theorem rule_99ecb89ee271_31 (e : Evidence) :
    review check_99ecb89ee271_31 e = .conflict ↔ conflictFacts check_99ecb89ee271_31 e :=
  conflict_iff check_99ecb89ee271_31 e
example : tests check_99ecb89ee271_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad2484c4f13
原文节选
第四十条（节选）　技术评估费用由生态环境主管部门承担，不得向建设单位、从事生态环境影响评价工作的单位收取任何费用。
直接禁止行为
-/
def check_99ecb89ee271_40 : Rule := ⟨.direct, "技术评估费用由生态环境主管部门承担，", "", "向建设单位、从事生态环境影响评价工作的单位收取任何费用"⟩
theorem rule_99ecb89ee271_40 (e : Evidence) :
    review check_99ecb89ee271_40 e = .conflict ↔ conflictFacts check_99ecb89ee271_40 e :=
  conflict_iff check_99ecb89ee271_40 e
example : tests check_99ecb89ee271_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d1d111cc6
原文节选
第三十三条（节选）　不得将承揽的业务分包、转包。
直接禁止行为
-/
def check_66b9ba44518c_33 : Rule := ⟨.direct, "", "", "将承揽的业务分包、转包"⟩
theorem rule_66b9ba44518c_33 (e : Evidence) :
    review check_66b9ba44518c_33 e = .conflict ↔ conflictFacts check_66b9ba44518c_33 e :=
  conflict_iff check_66b9ba44518c_33 e
example : tests check_66b9ba44518c_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第四十四条（节选）　因食品安全犯罪被判处有期徒刑以上刑罚的，终身不得从事畜禽屠宰管理活动。
直接禁止行为
-/
def check_a05095de9da9_44 : Rule := ⟨.direct, "因食品安全犯罪被判处有期徒刑以上刑罚的，终身", "", "从事畜禽屠宰管理活动"⟩
theorem rule_a05095de9da9_44 (e : Evidence) :
    review check_a05095de9da9_44 e = .conflict ↔ conflictFacts check_a05095de9da9_44 e :=
  conflict_iff check_a05095de9da9_44 e
example : tests check_a05095de9da9_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第十三条（节选）　纳入国土空间规划的管道建设用地，不得擅自改变用途。
擅自行为限制
-/
def check_6e85c9b5517a_13 : Rule := ⟨.unilateral, "纳入国土空间规划的管道建设用地，", "擅自", "改变用途"⟩
theorem rule_6e85c9b5517a_13 (e : Evidence) :
    review check_6e85c9b5517a_13 e = .conflict ↔ conflictFacts check_6e85c9b5517a_13 e :=
  conflict_iff check_6e85c9b5517a_13 e
example : tests check_6e85c9b5517a_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019776e50e5c2f9d
原文节选
第四十五条（节选）　在招商引资、政府采购、招标投标、资金支持等工作中使用信用报告的，相关费用不得要求申报主体承担。
直接禁止行为
-/
def check_12718b360098_45 : Rule := ⟨.direct, "在招商引资、政府采购、招标投标、资金支持等工作中使用信用报告的，相关费用", "", "要求申报主体承担"⟩
theorem rule_12718b360098_45 (e : Evidence) :
    review check_12718b360098_45 e = .conflict ↔ conflictFacts check_12718b360098_45 e :=
  conflict_iff check_12718b360098_45 e
example : tests check_12718b360098_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601838c393764621c
原文节选
第三十条（节选）　社会科学普及经费和捐赠用于社会科学普及事业的财物，任何组织和个人不得侵占、截留、挪用或者改变用途。
直接禁止行为
-/
def check_fe6b11dfd193_30 : Rule := ⟨.direct, "社会科学普及经费和捐赠用于社会科学普及事业的财物，任何组织和个人", "", "侵占、截留、挪用或者改变用途"⟩
theorem rule_fe6b11dfd193_30 (e : Evidence) :
    review check_fe6b11dfd193_30 e = .conflict ↔ conflictFacts check_fe6b11dfd193_30 e :=
  conflict_iff check_fe6b11dfd193_30 e
example : tests check_fe6b11dfd193_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第三十六条（节选）　禁止对戒毒治疗的药品、医疗器械和治疗方法做广告宣传。
直接禁止行为
-/
def check_e776f1680922_36 : Rule := ⟨.direct, "", "", "对戒毒治疗的药品、医疗器械和治疗方法做广告宣传"⟩
theorem rule_e776f1680922_36 (e : Evidence) :
    review check_e776f1680922_36 e = .conflict ↔ conflictFacts check_e776f1680922_36 e :=
  conflict_iff check_e776f1680922_36 e
example : tests check_e776f1680922_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第五条（节选）　科协的合法权益受法律保护，任何单位和个人不得阻挠、妨碍科协依法开展活动。
直接禁止行为
-/
def check_bd5939e331e1_5 : Rule := ⟨.direct, "科协的合法权益受法律保护，任何单位和个人", "", "阻挠、妨碍科协依法开展活动"⟩
theorem rule_bd5939e331e1_5 (e : Evidence) :
    review check_bd5939e331e1_5 e = .conflict ↔ conflictFacts check_bd5939e331e1_5 e :=
  conflict_iff check_bd5939e331e1_5 e
example : tests check_bd5939e331e1_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
