import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文节选
第十四条（节选）　市场监督管理部门进行产品质量抽查，不得向被检验者收取检验费。
直接禁止行为
-/
def check_c412e2e5f2d1_14 : Rule := ⟨.direct, "市场监督管理部门进行产品质量抽查，", "", "向被检验者收取检验费"⟩
theorem rule_c412e2e5f2d1_14 (e : Evidence) :
    review check_c412e2e5f2d1_14 e = .conflict ↔ conflictFacts check_c412e2e5f2d1_14 e :=
  conflict_iff check_c412e2e5f2d1_14 e
example : tests check_c412e2e5f2d1_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第十二条（节选）　市人大常委会组成人员不得担任国家行政机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_989fe93b7488_12 : Rule := ⟨.direct, "市人大常委会组成人员", "", "担任国家行政机关、审判机关和检察机关的职务"⟩
theorem rule_989fe93b7488_12 (e : Evidence) :
    review check_989fe93b7488_12 e = .conflict ↔ conflictFacts check_989fe93b7488_12 e :=
  conflict_iff check_989fe93b7488_12 e
example : tests check_989fe93b7488_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第十四条（节选）　职工方协商代表在任期内，企业无正当理由不得解除其劳动合同或者降低其工资、福利等待遇。
直接禁止行为
-/
def check_47fa301e08d2_14 : Rule := ⟨.direct, "职工方协商代表在任期内，企业无正当理由", "", "解除其劳动合同或者降低其工资、福利等待遇"⟩
theorem rule_47fa301e08d2_14 (e : Evidence) :
    review check_47fa301e08d2_14 e = .conflict ↔ conflictFacts check_47fa301e08d2_14 e :=
  conflict_iff check_47fa301e08d2_14 e
example : tests check_47fa301e08d2_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第二十三条（节选）　不得违反法律规定开征、停征、多征、少征、提前征收、延缓征收或者摊派税款。
直接禁止行为
-/
def check_f1fa9058ea0b_23 : Rule := ⟨.direct, "", "", "违反法律规定开征、停征、多征、少征、提前征收、延缓征收或者摊派税款"⟩
theorem rule_f1fa9058ea0b_23 (e : Evidence) :
    review check_f1fa9058ea0b_23 e = .conflict ↔ conflictFacts check_f1fa9058ea0b_23 e :=
  conflict_iff check_f1fa9058ea0b_23 e
example : tests check_f1fa9058ea0b_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第二十七条（节选）　不得在市场准入、融资信贷、招标投标、政府采购等领域设置不合理的限制或者排斥条件。
直接禁止行为
-/
def check_f1fa9058ea0b_27 : Rule := ⟨.direct, "", "", "在市场准入、融资信贷、招标投标、政府采购等领域设置不合理的限制或者排斥条件"⟩
theorem rule_f1fa9058ea0b_27 (e : Evidence) :
    review check_f1fa9058ea0b_27 e = .conflict ↔ conflictFacts check_f1fa9058ea0b_27 e :=
  conflict_iff check_f1fa9058ea0b_27 e
example : tests check_f1fa9058ea0b_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第四十九条（节选）　各级人民政府、有关部门及其工作人员不得泄露或者非法向他人提供在履行职责过程中知悉的个人隐私和市场主体的商业秘密。
直接禁止行为
-/
def check_f1fa9058ea0b_49 : Rule := ⟨.direct, "各级人民政府、有关部门及其工作人员", "", "泄露或者非法向他人提供在履行职责过程中知悉的个人隐私和市场主体的商业秘密"⟩
theorem rule_f1fa9058ea0b_49 (e : Evidence) :
    review check_f1fa9058ea0b_49 e = .conflict ↔ conflictFacts check_f1fa9058ea0b_49 e :=
  conflict_iff check_f1fa9058ea0b_49 e
example : tests check_f1fa9058ea0b_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d6d4b43d2
原文节选
第三十四条（节选）　市住房公积金管理中心不得向他人提供担保。
直接禁止行为
-/
def check_545467a8a381_34 : Rule := ⟨.direct, "市住房公积金管理中心", "", "向他人提供担保"⟩
theorem rule_545467a8a381_34 (e : Evidence) :
    review check_545467a8a381_34 e = .conflict ↔ conflictFacts check_545467a8a381_34 e :=
  conflict_iff check_545467a8a381_34 e
example : tests check_545467a8a381_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第十八条（节选）　本市供热期为当年11月15日至次年3月15日，供热单位不得擅自推迟供热或者提前停热。
擅自行为限制
-/
def check_0ce0f903c0b2_18 : Rule := ⟨.unilateral, "本市供热期为当年11月15日至次年3月15日，供热单位", "擅自", "推迟供热或者提前停热"⟩
theorem rule_0ce0f903c0b2_18 (e : Evidence) :
    review check_0ce0f903c0b2_18 e = .conflict ↔ conflictFacts check_0ce0f903c0b2_18 e :=
  conflict_iff check_0ce0f903c0b2_18 e
example : tests check_0ce0f903c0b2_18 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第二十四条（节选）　新建房屋在供热设施保修期内不得办理暂停供热。
直接禁止行为
-/
def check_0ce0f903c0b2_24 : Rule := ⟨.direct, "新建房屋在供热设施保修期内", "", "办理暂停供热"⟩
theorem rule_0ce0f903c0b2_24 (e : Evidence) :
    review check_0ce0f903c0b2_24 e = .conflict ↔ conflictFacts check_0ce0f903c0b2_24 e :=
  conflict_iff check_0ce0f903c0b2_24 e
example : tests check_0ce0f903c0b2_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02b8e586f64
原文节选
第三十七条（节选）　用热户不得私自安装、拆卸、改装、毁坏供热计量设施或者干扰热计量装置正常计量。
直接禁止行为
-/
def check_0ce0f903c0b2_37 : Rule := ⟨.direct, "用热户", "", "私自安装、拆卸、改装、毁坏供热计量设施或者干扰热计量装置正常计量"⟩
theorem rule_0ce0f903c0b2_37 (e : Evidence) :
    review check_0ce0f903c0b2_37 e = .conflict ↔ conflictFacts check_0ce0f903c0b2_37 e :=
  conflict_iff check_0ce0f903c0b2_37 e
example : tests check_0ce0f903c0b2_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
原文节选
第十条（节选）　禁止在定员座位六人以下的客运出租汽车的车窗粘贴广告、太阳膜、反光纸和悬挂窗帘等遮挡物。
直接禁止行为
-/
def check_3e00f0a7cfa9_10 : Rule := ⟨.direct, "", "", "在定员座位六人以下的客运出租汽车的车窗粘贴广告、太阳膜、反光纸和悬挂窗帘等遮挡物"⟩
theorem rule_3e00f0a7cfa9_10 (e : Evidence) :
    review check_3e00f0a7cfa9_10 e = .conflict ↔ conflictFacts check_3e00f0a7cfa9_10 e :=
  conflict_iff check_3e00f0a7cfa9_10 e
example : tests check_3e00f0a7cfa9_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
原文节选
第十二条（节选）　各种经营活动和机动车、非机动车的行驶、停靠，不得影响车站站区秩序。
直接禁止行为
-/
def check_3e00f0a7cfa9_12 : Rule := ⟨.direct, "各种经营活动和机动车、非机动车的行驶、停靠，", "", "影响车站站区秩序"⟩
theorem rule_3e00f0a7cfa9_12 (e : Evidence) :
    review check_3e00f0a7cfa9_12 e = .conflict ↔ conflictFacts check_3e00f0a7cfa9_12 e :=
  conflict_iff check_3e00f0a7cfa9_12 e
example : tests check_3e00f0a7cfa9_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市公共交通治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ce3737c5a
原文节选
第十六条（节选）　禁止利用公共交通车辆、车站进行违法犯罪活动或者为违法犯罪活动提供便利条件。
直接禁止行为
-/
def check_3e00f0a7cfa9_16 : Rule := ⟨.direct, "", "", "利用公共交通车辆、车站进行违法犯罪活动或者为违法犯罪活动提供便利条件"⟩
theorem rule_3e00f0a7cfa9_16 (e : Evidence) :
    review check_3e00f0a7cfa9_16 e = .conflict ↔ conflictFacts check_3e00f0a7cfa9_16 e :=
  conflict_iff check_3e00f0a7cfa9_16 e
example : tests check_3e00f0a7cfa9_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第十三条（节选）　专职消防队的消防车辆按照特种车辆登记和管理，不得用于与消防和应急救援工作无关的活动。
直接禁止行为
-/
def check_dfe24e93943f_13 : Rule := ⟨.direct, "专职消防队的消防车辆按照特种车辆登记和管理，", "", "用于与消防和应急救援工作无关的活动"⟩
theorem rule_dfe24e93943f_13 (e : Evidence) :
    review check_dfe24e93943f_13 e = .conflict ↔ conflictFacts check_dfe24e93943f_13 e :=
  conflict_iff check_dfe24e93943f_13 e
example : tests check_dfe24e93943f_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第七条（节选）　禁止个人饲养烈性犬、大型犬。
直接禁止行为
-/
def check_47538edad17c_7 : Rule := ⟨.direct, "", "", "个人饲养烈性犬、大型犬"⟩
theorem rule_47538edad17c_7 (e : Evidence) :
    review check_47538edad17c_7 e = .conflict ↔ conflictFacts check_47538edad17c_7 e :=
  conflict_iff check_47538edad17c_7 e
example : tests check_47538edad17c_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d003f30fd1
原文节选
第二十五条（节选）　禁止将狂犬和被狂犬咬伤、咬死的畜禽剥皮、出售、食用。
直接禁止行为
-/
def check_47538edad17c_25 : Rule := ⟨.direct, "", "", "将狂犬和被狂犬咬伤、咬死的畜禽剥皮、出售、食用"⟩
theorem rule_47538edad17c_25 (e : Evidence) :
    review check_47538edad17c_25 e = .conflict ↔ conflictFacts check_47538edad17c_25 e :=
  conflict_iff check_47538edad17c_25 e
example : tests check_47538edad17c_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第十五条（节选）　不得擅自改变根据规划建设、配置的养老服务设施使用性质。
擅自行为限制
-/
def check_c1f051990a50_15 : Rule := ⟨.unilateral, "", "擅自", "改变根据规划建设、配置的养老服务设施使用性质"⟩
theorem rule_c1f051990a50_15 (e : Evidence) :
    review check_c1f051990a50_15 e = .conflict ↔ conflictFacts check_c1f051990a50_15 e :=
  conflict_iff check_c1f051990a50_15 e
example : tests check_c1f051990a50_15 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第十八条（节选）　承担农民教育培训的机构不得擅自增加收费项目、提高收费标准。
擅自行为限制
-/
def check_4cf63227d35b_18 : Rule := ⟨.unilateral, "承担农民教育培训的机构", "擅自", "增加收费项目、提高收费标准"⟩
theorem rule_4cf63227d35b_18 (e : Evidence) :
    review check_4cf63227d35b_18 e = .conflict ↔ conflictFacts check_4cf63227d35b_18 e :=
  conflict_iff check_4cf63227d35b_18 e
example : tests check_4cf63227d35b_18 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文节选
第十二条（节选）　承担药效、毒理学等试验的单位不得为本单位农药产品进行登记试验。
直接禁止行为
-/
def check_adb92337add6_12 : Rule := ⟨.direct, "承担药效、毒理学等试验的单位", "", "为本单位农药产品进行登记试验"⟩
theorem rule_adb92337add6_12 (e : Evidence) :
    review check_adb92337add6_12 e = .conflict ↔ conflictFacts check_adb92337add6_12 e :=
  conflict_iff check_adb92337add6_12 e
example : tests check_adb92337add6_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市农药管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc097369329b
原文节选
第十四条（节选）　禁止流动销售农药产品。
直接禁止行为
-/
def check_adb92337add6_14 : Rule := ⟨.direct, "", "", "流动销售农药产品"⟩
theorem rule_adb92337add6_14 (e : Evidence) :
    review check_adb92337add6_14 e = .conflict ↔ conflictFacts check_adb92337add6_14 e :=
  conflict_iff check_adb92337add6_14 e
example : tests check_adb92337add6_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第四十一条（节选）　公民参加选举，不得直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助。
直接禁止行为
-/
def check_6c08b68ed8d9_41 : Rule := ⟨.direct, "公民参加选举，", "", "直接或者间接接受境外机构、组织、个人提供的与选举有关的任何形式的资助"⟩
theorem rule_6c08b68ed8d9_41 (e : Evidence) :
    review check_6c08b68ed8d9_41 e = .conflict ↔ conflictFacts check_6c08b68ed8d9_41 e :=
  conflict_iff check_6c08b68ed8d9_41 e
example : tests check_6c08b68ed8d9_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第四十二条（节选）　正式代表候选人及其近亲属不得担任本选区投票选举的主持人、监票员、计票员和工作人员。
直接禁止行为
-/
def check_6c08b68ed8d9_42 : Rule := ⟨.direct, "正式代表候选人及其近亲属", "", "担任本选区投票选举的主持人、监票员、计票员和工作人员"⟩
theorem rule_6c08b68ed8d9_42 (e : Evidence) :
    review check_6c08b68ed8d9_42 e = .conflict ↔ conflictFacts check_6c08b68ed8d9_42 e :=
  conflict_iff check_6c08b68ed8d9_42 e
example : tests check_6c08b68ed8d9_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第四十八条（节选）　选举工作人员对投票的选民不得做任何诱导和暗示。
直接禁止行为
-/
def check_6c08b68ed8d9_48 : Rule := ⟨.direct, "选举工作人员对投票的选民", "", "做任何诱导和暗示"⟩
theorem rule_6c08b68ed8d9_48 (e : Evidence) :
    review check_6c08b68ed8d9_48 e = .conflict ↔ conflictFacts check_6c08b68ed8d9_48 e :=
  conflict_iff check_6c08b68ed8d9_48 e
example : tests check_6c08b68ed8d9_48 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市医疗纠纷处置条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c419a604fe
原文节选
第十二条（节选）　医疗机构不得因参加医疗责任保险而提高收费标准或者变相增加患者负担。
直接禁止行为
-/
def check_d66391822e46_12 : Rule := ⟨.direct, "医疗机构", "", "因参加医疗责任保险而提高收费标准或者变相增加患者负担"⟩
theorem rule_d66391822e46_12 (e : Evidence) :
    review check_d66391822e46_12 e = .conflict ↔ conflictFacts check_d66391822e46_12 e :=
  conflict_iff check_d66391822e46_12 e
example : tests check_d66391822e46_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第十九条（节选）　一般保护的历史风貌建筑，不得改变建筑的外部造型、色彩和重要饰面材料。
直接禁止行为
-/
def check_69180cb24895_19 : Rule := ⟨.direct, "一般保护的历史风貌建筑，", "", "改变建筑的外部造型、色彩和重要饰面材料"⟩
theorem rule_69180cb24895_19 (e : Evidence) :
    review check_69180cb24895_19 e = .conflict ↔ conflictFacts check_69180cb24895_19 e :=
  conflict_iff check_69180cb24895_19 e
example : tests check_69180cb24895_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第十条（节选）　禁止伪造、假冒、买卖、转让出版单位的名称、书号、刊号和准印证号。
直接禁止行为
-/
def check_b45572ad6059_10 : Rule := ⟨.direct, "", "", "伪造、假冒、买卖、转让出版单位的名称、书号、刊号和准印证号"⟩
theorem rule_b45572ad6059_10 (e : Evidence) :
    review check_b45572ad6059_10 e = .conflict ↔ conflictFacts check_b45572ad6059_10 e :=
  conflict_iff check_b45572ad6059_10 e
example : tests check_b45572ad6059_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第十一条（节选）　出版单位以外的任何单位和个人，不得出版在社会上公开发行的图书、报刊。
直接禁止行为
-/
def check_b45572ad6059_11 : Rule := ⟨.direct, "出版单位以外的任何单位和个人，", "", "出版在社会上公开发行的图书、报刊"⟩
theorem rule_b45572ad6059_11 (e : Evidence) :
    review check_b45572ad6059_11 e = .conflict ↔ conflictFacts check_b45572ad6059_11 e :=
  conflict_iff check_b45572ad6059_11 e
example : tests check_b45572ad6059_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第十四条（节选）　出版单位使用的书号、刊号，不得相互代替。
直接禁止行为
-/
def check_b45572ad6059_14 : Rule := ⟨.direct, "出版单位使用的书号、刊号，", "", "相互代替"⟩
theorem rule_b45572ad6059_14 (e : Evidence) :
    review check_b45572ad6059_14 e = .conflict ↔ conflictFacts check_b45572ad6059_14 e :=
  conflict_iff check_b45572ad6059_14 e
example : tests check_b45572ad6059_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第十六条（节选）　其他任何单位或者个人不得从事中小学教科书的出版、印刷、发行业务。
直接禁止行为
-/
def check_b45572ad6059_16 : Rule := ⟨.direct, "其他任何单位或者个人", "", "从事中小学教科书的出版、印刷、发行业务"⟩
theorem rule_b45572ad6059_16 (e : Evidence) :
    review check_b45572ad6059_16 e = .conflict ↔ conflictFacts check_b45572ad6059_16 e :=
  conflict_iff check_b45572ad6059_16 e
example : tests check_b45572ad6059_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第二十七条（节选）　实施风险管控、修复活动，不得对土壤和周边环境造成新的污染。
直接禁止行为
-/
def check_3edf90c2581f_27 : Rule := ⟨.direct, "实施风险管控、修复活动，", "", "对土壤和周边环境造成新的污染"⟩
theorem rule_3edf90c2581f_27 (e : Evidence) :
    review check_3edf90c2581f_27 e = .conflict ↔ conflictFacts check_3edf90c2581f_27 e :=
  conflict_iff check_3edf90c2581f_27 e
example : tests check_3edf90c2581f_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第二十五条（节选）　结建项目地下部分水平用地范围一般不得超出地表用地界线。
直接禁止行为
-/
def check_d03b7849f840_25 : Rule := ⟨.direct, "结建项目地下部分水平用地范围一般", "", "超出地表用地界线"⟩
theorem rule_d03b7849f840_25 (e : Evidence) :
    review check_d03b7849f840_25 e = .conflict ↔ conflictFacts check_d03b7849f840_25 e :=
  conflict_iff check_d03b7849f840_25 e
example : tests check_d03b7849f840_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第十四条（节选）　小额贷款公司不得从事任何形式的集资、吸收存款或者变相吸收存款等违反国家规定的活动。
直接禁止行为
-/
def check_c6df7d35eabf_14 : Rule := ⟨.direct, "小额贷款公司", "", "从事任何形式的集资、吸收存款或者变相吸收存款等违反国家规定的活动"⟩
theorem rule_c6df7d35eabf_14 (e : Evidence) :
    review check_c6df7d35eabf_14 e = .conflict ↔ conflictFacts check_c6df7d35eabf_14 e :=
  conflict_iff check_c6df7d35eabf_14 e
example : tests check_c6df7d35eabf_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7e829db52567
原文节选
第十五条（节选）　融资担保公司不得从事吸收存款或者变相吸收存款、自营贷款或者受托贷款、受托投资以及违反国家规定的其他活动。
直接禁止行为
-/
def check_c6df7d35eabf_15 : Rule := ⟨.direct, "融资担保公司", "", "从事吸收存款或者变相吸收存款、自营贷款或者受托贷款、受托投资以及违反国家规定的其他活动"⟩
theorem rule_c6df7d35eabf_15 (e : Evidence) :
    review check_c6df7d35eabf_15 e = .conflict ↔ conflictFacts check_c6df7d35eabf_15 e :=
  conflict_iff check_c6df7d35eabf_15 e
example : tests check_c6df7d35eabf_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第三十七条（节选）　禁止再生水管道、供热管道或者生产用水管网系统与城市供水管网系统直接连接。
直接禁止行为
-/
def check_bbd99c4fbf77_37 : Rule := ⟨.direct, "", "", "再生水管道、供热管道或者生产用水管网系统与城市供水管网系统直接连接"⟩
theorem rule_bbd99c4fbf77_37 (e : Evidence) :
    review check_bbd99c4fbf77_37 e = .conflict ↔ conflictFacts check_bbd99c4fbf77_37 e :=
  conflict_iff check_bbd99c4fbf77_37 e
example : tests check_bbd99c4fbf77_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第四十六条（节选）　城市供水干线、支线管道和庭院供水管道及其附属设施的地面、地下安全防护范围内，禁止建造建筑物和构筑物、埋设线杆、挖坑取土、种植树木、堆放物品等危害城市供水安全的活动。
直接禁止行为
-/
def check_bbd99c4fbf77_46 : Rule := ⟨.direct, "城市供水干线、支线管道和庭院供水管道及其附属设施的地面、地下安全防护范围内，", "", "建造建筑物和构筑物、埋设线杆、挖坑取土、种植树木、堆放物品等危害城市供水安全的活动"⟩
theorem rule_bbd99c4fbf77_46 (e : Evidence) :
    review check_bbd99c4fbf77_46 e = .conflict ↔ conflictFacts check_bbd99c4fbf77_46 e :=
  conflict_iff check_bbd99c4fbf77_46 e
example : tests check_bbd99c4fbf77_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第三十二条（节选）　禁止擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧城镇污水处理设施产生的污泥和处理处置后的污泥。
擅自行为限制
-/
def check_4973dc53ebc4_32 : Rule := ⟨.unilateral, "", "擅自", "倾倒、堆放、丢弃、抛撒、遗撒或者焚烧城镇污水处理设施产生的污泥和处理处置后的污泥"⟩
theorem rule_4973dc53ebc4_32 (e : Evidence) :
    review check_4973dc53ebc4_32 e = .conflict ↔ conflictFacts check_4973dc53ebc4_32 e :=
  conflict_iff check_4973dc53ebc4_32 e
example : tests check_4973dc53ebc4_32 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8a2acf62edd
原文节选
第十四条（节选）　划定基本农田保护区时不得擅自改变承包者的承包经营权。
擅自行为限制
-/
def check_b05ff8383ac8_14 : Rule := ⟨.unilateral, "划定基本农田保护区时", "擅自", "改变承包者的承包经营权"⟩
theorem rule_b05ff8383ac8_14 (e : Evidence) :
    review check_b05ff8383ac8_14 e = .conflict ↔ conflictFacts check_b05ff8383ac8_14 e :=
  conflict_iff check_b05ff8383ac8_14 e
example : tests check_b05ff8383ac8_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第三十三条（节选）　定点医药机构不得将被拒付的费用转由参保人员承担。
直接禁止行为
-/
def check_83ad3ddb4c04_33 : Rule := ⟨.direct, "定点医药机构", "", "将被拒付的费用转由参保人员承担"⟩
theorem rule_83ad3ddb4c04_33 (e : Evidence) :
    review check_83ad3ddb4c04_33 e = .conflict ↔ conflictFacts check_83ad3ddb4c04_33 e :=
  conflict_iff check_83ad3ddb4c04_33 e
example : tests check_83ad3ddb4c04_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcaeae7b917b8
原文节选
第三十五条（节选）　参保人员不得出借、出租本人医疗保障有效凭证。
直接禁止行为
-/
def check_83ad3ddb4c04_35 : Rule := ⟨.direct, "参保人员", "", "出借、出租本人医疗保障有效凭证"⟩
theorem rule_83ad3ddb4c04_35 (e : Evidence) :
    review check_83ad3ddb4c04_35 e = .conflict ↔ conflictFacts check_83ad3ddb4c04_35 e :=
  conflict_iff check_83ad3ddb4c04_35 e
example : tests check_83ad3ddb4c04_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第十七条（节选）　未依法进行环境影响评价的建设项目，不得开工建设。
直接禁止行为
-/
def check_9a0d228dba15_17 : Rule := ⟨.direct, "未依法进行环境影响评价的建设项目，", "", "开工建设"⟩
theorem rule_9a0d228dba15_17 (e : Evidence) :
    review check_9a0d228dba15_17 e = .conflict ↔ conflictFacts check_9a0d228dba15_17 e :=
  conflict_iff check_9a0d228dba15_17 e
example : tests check_9a0d228dba15_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第三十六条（节选）　禁止销售和使用不符合国家和本市规定标准的燃煤及其制品。
直接禁止行为
-/
def check_9a0d228dba15_36 : Rule := ⟨.direct, "", "", "销售和使用不符合国家和本市规定标准的燃煤及其制品"⟩
theorem rule_9a0d228dba15_36 (e : Evidence) :
    review check_9a0d228dba15_36 e = .conflict ↔ conflictFacts check_9a0d228dba15_36 e :=
  conflict_iff check_9a0d228dba15_36 e
example : tests check_9a0d228dba15_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第五十六条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的饮食服务项目。
直接禁止行为
-/
def check_9a0d228dba15_56 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的饮食服务项目"⟩
theorem rule_9a0d228dba15_56 (e : Evidence) :
    review check_9a0d228dba15_56 e = .conflict ↔ conflictFacts check_9a0d228dba15_56 e :=
  conflict_iff check_9a0d228dba15_56 e
example : tests check_9a0d228dba15_56 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第五十七条（节选）　禁止任何单位和个人在人口集中地区和居民住宅区内新建、改建和扩建产生有毒有害气体、恶臭气体的生产经营场所。
直接禁止行为
-/
def check_9a0d228dba15_57 : Rule := ⟨.direct, "", "", "任何单位和个人在人口集中地区和居民住宅区内新建、改建和扩建产生有毒有害气体、恶臭气体的生产经营场所"⟩
theorem rule_9a0d228dba15_57 (e : Evidence) :
    review check_9a0d228dba15_57 e = .conflict ↔ conflictFacts check_9a0d228dba15_57 e :=
  conflict_iff check_9a0d228dba15_57 e
example : tests check_9a0d228dba15_57 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第五十九条（节选）　禁止露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害气体、恶臭气体和烟尘的物质。
直接禁止行为
-/
def check_9a0d228dba15_59 : Rule := ⟨.direct, "", "", "露天焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害气体、恶臭气体和烟尘的物质"⟩
theorem rule_9a0d228dba15_59 (e : Evidence) :
    review check_9a0d228dba15_59 e = .conflict ↔ conflictFacts check_9a0d228dba15_59 e :=
  conflict_iff check_9a0d228dba15_59 e
example : tests check_9a0d228dba15_59 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第六十二条（节选）　禁止在施工工地现场搅拌混凝土和砂浆。
直接禁止行为
-/
def check_9a0d228dba15_62 : Rule := ⟨.direct, "", "", "在施工工地现场搅拌混凝土和砂浆"⟩
theorem rule_9a0d228dba15_62 (e : Evidence) :
    review check_9a0d228dba15_62 e = .conflict ↔ conflictFacts check_9a0d228dba15_62 e :=
  conflict_iff check_9a0d228dba15_62 e
example : tests check_9a0d228dba15_62 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第四十六条（节选）　在夫妻共同财产、家庭共有财产关系中，不得侵害妇女依法享有的权益。
直接禁止行为
-/
def check_a245b9d067f2_46 : Rule := ⟨.direct, "在夫妻共同财产、家庭共有财产关系中，", "", "侵害妇女依法享有的权益"⟩
theorem rule_a245b9d067f2_46 (e : Evidence) :
    review check_a245b9d067f2_46 e = .conflict ↔ conflictFacts check_a245b9d067f2_46 e :=
  conflict_iff check_a245b9d067f2_46 e
example : tests check_a245b9d067f2_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d21f9c946099
原文节选
第五十三条（节选）　禁止对妇女实施家庭暴力。
直接禁止行为
-/
def check_a245b9d067f2_53 : Rule := ⟨.direct, "", "", "对妇女实施家庭暴力"⟩
theorem rule_a245b9d067f2_53 (e : Evidence) :
    review check_a245b9d067f2_53 e = .conflict ↔ conflictFacts check_a245b9d067f2_53 e :=
  conflict_iff check_a245b9d067f2_53 e
example : tests check_a245b9d067f2_53 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第九条（节选）　严禁在污染区和危险区内设置幼儿园。
直接禁止行为
-/
def check_14e681cbdce0_9 : Rule := ⟨.direct, "", "", "在污染区和危险区内设置幼儿园"⟩
theorem rule_14e681cbdce0_9 (e : Evidence) :
    review check_14e681cbdce0_9 e = .conflict ↔ conflictFacts check_14e681cbdce0_9 e :=
  conflict_iff check_14e681cbdce0_9 e
example : tests check_14e681cbdce0_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第十八条（节选）　幼儿园不得向家长推销或者变相推销玩具教具、教材和教辅材料等。
直接禁止行为
-/
def check_14e681cbdce0_18 : Rule := ⟨.direct, "幼儿园", "", "向家长推销或者变相推销玩具教具、教材和教辅材料等"⟩
theorem rule_14e681cbdce0_18 (e : Evidence) :
    review check_14e681cbdce0_18 e = .conflict ↔ conflictFacts check_14e681cbdce0_18 e :=
  conflict_iff check_14e681cbdce0_18 e
example : tests check_14e681cbdce0_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第三十七条（节选）　不得放生对生态系统造成危害的物种。
直接禁止行为
-/
def check_8b3b780d39d7_37 : Rule := ⟨.direct, "", "", "放生对生态系统造成危害的物种"⟩
theorem rule_8b3b780d39d7_37 (e : Evidence) :
    review check_8b3b780d39d7_37 e = .conflict ↔ conflictFacts check_8b3b780d39d7_37 e :=
  conflict_iff check_8b3b780d39d7_37 e
example : tests check_8b3b780d39d7_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第三十八条（节选）　禁止在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所。
直接禁止行为
-/
def check_8b3b780d39d7_38 : Rule := ⟨.direct, "", "", "在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所"⟩
theorem rule_8b3b780d39d7_38 (e : Evidence) :
    review check_8b3b780d39d7_38 e = .conflict ↔ conflictFacts check_8b3b780d39d7_38 e :=
  conflict_iff check_8b3b780d39d7_38 e
example : tests check_8b3b780d39d7_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第四十三条（节选）　不得将宗教团体、宗教院校、宗教活动场所公共资金存入其他组织银行结算账户或者个人银行账户。
直接禁止行为
-/
def check_8b3b780d39d7_43 : Rule := ⟨.direct, "", "", "将宗教团体、宗教院校、宗教活动场所公共资金存入其他组织银行结算账户或者个人银行账户"⟩
theorem rule_8b3b780d39d7_43 (e : Evidence) :
    review check_8b3b780d39d7_43 e = .conflict ↔ conflictFacts check_8b3b780d39d7_43 e :=
  conflict_iff check_8b3b780d39d7_43 e
example : tests check_8b3b780d39d7_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第二十一条（节选）　市和区、县教育行政部门不得设置或者变相设置重点校和非重点校；
直接禁止行为
-/
def check_a5d0d9d206bc_21 : Rule := ⟨.direct, "市和区、县教育行政部门", "", "设置或者变相设置重点校和非重点校"⟩
theorem rule_a5d0d9d206bc_21 (e : Evidence) :
    review check_a5d0d9d206bc_21 e = .conflict ↔ conflictFacts check_a5d0d9d206bc_21 e :=
  conflict_iff check_a5d0d9d206bc_21 e
example : tests check_a5d0d9d206bc_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国反不正当竞争法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef91ed5913717
原文节选
第十八条（节选）　经营者销售商品不得违背购买者意愿搭售商品或者附加其他不合理的条件。
直接禁止行为
-/
def check_c0eb69eaf61a_18 : Rule := ⟨.direct, "经营者销售商品", "", "违背购买者意愿搭售商品或者附加其他不合理的条件"⟩
theorem rule_c0eb69eaf61a_18 (e : Evidence) :
    review check_c0eb69eaf61a_18 e = .conflict ↔ conflictFacts check_c0eb69eaf61a_18 e :=
  conflict_iff check_c0eb69eaf61a_18 e
example : tests check_c0eb69eaf61a_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第二十条（节选）　居民公约不得与宪法、法律、法规、规章和国家的政策相抵触。
直接禁止行为
-/
def check_20c636b1e497_20 : Rule := ⟨.direct, "居民公约", "", "与宪法、法律、法规、规章和国家的政策相抵触"⟩
theorem rule_20c636b1e497_20 (e : Evidence) :
    review check_20c636b1e497_20 e = .conflict ↔ conflictFacts check_20c636b1e497_20 e :=
  conflict_iff check_20c636b1e497_20 e
example : tests check_20c636b1e497_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第七条（节选）　归侨、侨眷依法成立的社会团体拥有的合法财产，任何组织和个人不得侵占、损害。
直接禁止行为
-/
def check_c74f1b2cd4e7_7 : Rule := ⟨.direct, "归侨、侨眷依法成立的社会团体拥有的合法财产，任何组织和个人", "", "侵占、损害"⟩
theorem rule_c74f1b2cd4e7_7 (e : Evidence) :
    review check_c74f1b2cd4e7_7 e = .conflict ↔ conflictFacts check_c74f1b2cd4e7_7 e :=
  conflict_iff check_c74f1b2cd4e7_7 e
example : tests check_c74f1b2cd4e7_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第二十条（节选）　有关人员不得将档案资料据为己有或者拒绝归档。
直接禁止行为
-/
def check_0cb8576f97a7_20 : Rule := ⟨.direct, "有关人员", "", "将档案资料据为己有或者拒绝归档"⟩
theorem rule_0cb8576f97a7_20 (e : Evidence) :
    review check_0cb8576f97a7_20 e = .conflict ↔ conflictFacts check_0cb8576f97a7_20 e :=
  conflict_iff check_0cb8576f97a7_20 e
example : tests check_0cb8576f97a7_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2eaa43417f
原文节选
第十四条（节选）　禁止在封山育林区和幼林地放牧。
直接禁止行为
-/
def check_7f837aac0764_14 : Rule := ⟨.direct, "", "", "在封山育林区和幼林地放牧"⟩
theorem rule_7f837aac0764_14 (e : Evidence) :
    review check_7f837aac0764_14 e = .conflict ↔ conflictFacts check_7f837aac0764_14 e :=
  conflict_iff check_7f837aac0764_14 e
example : tests check_7f837aac0764_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第十四条（节选）　禁止在城市供水河道、水库设置排污（水）口。
直接禁止行为
-/
def check_47bcc89184c6_14 : Rule := ⟨.direct, "", "", "在城市供水河道、水库设置排污（水）口"⟩
theorem rule_47bcc89184c6_14 (e : Evidence) :
    review check_47bcc89184c6_14 e = .conflict ↔ conflictFacts check_47bcc89184c6_14 e :=
  conflict_iff check_47bcc89184c6_14 e
example : tests check_47bcc89184c6_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第十七条（节选）　禁止跨含水组开采地下水。
直接禁止行为
-/
def check_47bcc89184c6_17 : Rule := ⟨.direct, "", "", "跨含水组开采地下水"⟩
theorem rule_47bcc89184c6_17 (e : Evidence) :
    review check_47bcc89184c6_17 e = .conflict ↔ conflictFacts check_47bcc89184c6_17 e :=
  conflict_iff check_47bcc89184c6_17 e
example : tests check_47bcc89184c6_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第三十条（节选）　禁止在河道、渠道、水库中毒鱼、炸鱼、电鱼。
直接禁止行为
-/
def check_47bcc89184c6_30 : Rule := ⟨.direct, "", "", "在河道、渠道、水库中毒鱼、炸鱼、电鱼"⟩
theorem rule_47bcc89184c6_30 (e : Evidence) :
    review check_47bcc89184c6_30 e = .conflict ↔ conflictFacts check_47bcc89184c6_30 e :=
  conflict_iff check_47bcc89184c6_30 e
example : tests check_47bcc89184c6_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第三十三条（节选）　禁止围垦、填垫水库、湖泊、河道（含故旧河道）、渠道和坑塘洼淀。
直接禁止行为
-/
def check_47bcc89184c6_33 : Rule := ⟨.direct, "", "", "围垦、填垫水库、湖泊、河道（含故旧河道）、渠道和坑塘洼淀"⟩
theorem rule_47bcc89184c6_33 (e : Evidence) :
    review check_47bcc89184c6_33 e = .conflict ↔ conflictFacts check_47bcc89184c6_33 e :=
  conflict_iff check_47bcc89184c6_33 e
example : tests check_47bcc89184c6_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第九条（节选）　本市依法保护种质资源，任何单位和个人不得侵占和破坏种质资源。
直接禁止行为
-/
def check_cde4d7109e23_9 : Rule := ⟨.direct, "本市依法保护种质资源，任何单位和个人", "", "侵占和破坏种质资源"⟩
theorem rule_cde4d7109e23_9 (e : Evidence) :
    review check_cde4d7109e23_9 e = .conflict ↔ conflictFacts check_cde4d7109e23_9 e :=
  conflict_iff check_cde4d7109e23_9 e
example : tests check_cde4d7109e23_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第三十七条（节选）　禁止生产经营假、劣种子。
直接禁止行为
-/
def check_cde4d7109e23_37 : Rule := ⟨.direct, "", "", "生产经营假、劣种子"⟩
theorem rule_cde4d7109e23_37 (e : Evidence) :
    review check_cde4d7109e23_37 e = .conflict ↔ conflictFacts check_cde4d7109e23_37 e :=
  conflict_iff check_cde4d7109e23_37 e
example : tests check_cde4d7109e23_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第五条（节选）　依法举行的集会、游行、示威，任何人不得以暴力、胁迫或者其他非法手段进行扰乱、冲击和破坏。
直接禁止行为
-/
def check_630fae7820ff_5 : Rule := ⟨.direct, "依法举行的集会、游行、示威，任何人", "", "以暴力、胁迫或者其他非法手段进行扰乱、冲击和破坏"⟩
theorem rule_630fae7820ff_5 (e : Evidence) :
    review check_630fae7820ff_5 e = .conflict ↔ conflictFacts check_630fae7820ff_5 e :=
  conflict_iff check_630fae7820ff_5 e
example : tests check_630fae7820ff_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第三十二条（节选）　外国人未经市公安局许可，不得参加本市公民举行的集会、游行、示威。
须事先办理手续
-/
def check_630fae7820ff_32 : Rule := ⟨.prior .procedure, "外国人未经市公安局许可，", "未经市公安局许可", "参加本市公民举行的集会、游行、示威"⟩
theorem rule_630fae7820ff_32 (e : Evidence) :
    review check_630fae7820ff_32 e = .conflict ↔ conflictFacts check_630fae7820ff_32 e :=
  conflict_iff check_630fae7820ff_32 e
example : tests check_630fae7820ff_32 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第十三条（节选）　禁止无客运出租汽车经营资格证、客运出租汽车车辆运营证或者无驾驶员客运资格证从事客运出租汽车业务。
直接禁止行为
-/
def check_1dfc1a041c05_13 : Rule := ⟨.direct, "", "", "无客运出租汽车经营资格证、客运出租汽车车辆运营证或者无驾驶员客运资格证从事客运出租汽车业务"⟩
theorem rule_1dfc1a041c05_13 (e : Evidence) :
    review check_1dfc1a041c05_13 e = .conflict ↔ conflictFacts check_1dfc1a041c05_13 e :=
  conflict_iff check_1dfc1a041c05_13 e
example : tests check_1dfc1a041c05_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第十七条（节选）　本市行政区域内的宾馆、酒店、商店、餐饮单位等服务场所不得拒绝少数民族公民住宿、购物、就餐。
直接禁止行为
-/
def check_ff8bfe264e50_17 : Rule := ⟨.direct, "本市行政区域内的宾馆、酒店、商店、餐饮单位等服务场所", "", "拒绝少数民族公民住宿、购物、就餐"⟩
theorem rule_ff8bfe264e50_17 (e : Evidence) :
    review check_ff8bfe264e50_17 e = .conflict ↔ conflictFacts check_ff8bfe264e50_17 e :=
  conflict_iff check_ff8bfe264e50_17 e
example : tests check_ff8bfe264e50_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d763f9dab684e
原文节选
第五十五条（节选）　禁止在主要街道两侧的建筑物、构筑物以及其他设施上乱贴乱画；
直接禁止行为
-/
def check_d33e5e249ba3_55 : Rule := ⟨.direct, "", "", "在主要街道两侧的建筑物、构筑物以及其他设施上乱贴乱画"⟩
theorem rule_d33e5e249ba3_55 (e : Evidence) :
    review check_d33e5e249ba3_55 e = .conflict ↔ conflictFacts check_d33e5e249ba3_55 e :=
  conflict_iff check_d33e5e249ba3_55 e
example : tests check_d33e5e249ba3_55 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第十九条（节选）　对未在建设单位或者工程监理人员见证下取样的试块、试件以及有关建筑材料，建设工程质量检测单位不得出具见证取样检测报告。
直接禁止行为
-/
def check_300eb0c46c61_19 : Rule := ⟨.direct, "对未在建设单位或者工程监理人员见证下取样的试块、试件以及有关建筑材料，建设工程质量检测单位", "", "出具见证取样检测报告"⟩
theorem rule_300eb0c46c61_19 (e : Evidence) :
    review check_300eb0c46c61_19 e = .conflict ↔ conflictFacts check_300eb0c46c61_19 e :=
  conflict_iff check_300eb0c46c61_19 e
example : tests check_300eb0c46c61_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第十三条（节选）　建筑设计为独立成套的房屋，不得分割转让。
直接禁止行为
-/
def check_fd2c5a07b0f7_13 : Rule := ⟨.direct, "建筑设计为独立成套的房屋，", "", "分割转让"⟩
theorem rule_fd2c5a07b0f7_13 (e : Evidence) :
    review check_fd2c5a07b0f7_13 e = .conflict ↔ conflictFacts check_fd2c5a07b0f7_13 e :=
  conflict_iff check_fd2c5a07b0f7_13 e
example : tests check_fd2c5a07b0f7_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第三十三条（节选）　房地产经纪人员、估价人员不得在两个以上房地产中介服务机构执业。
直接禁止行为
-/
def check_fd2c5a07b0f7_33 : Rule := ⟨.direct, "房地产经纪人员、估价人员", "", "在两个以上房地产中介服务机构执业"⟩
theorem rule_fd2c5a07b0f7_33 (e : Evidence) :
    review check_fd2c5a07b0f7_33 e = .conflict ↔ conflictFacts check_fd2c5a07b0f7_33 e :=
  conflict_iff check_fd2c5a07b0f7_33 e
example : tests check_fd2c5a07b0f7_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第九条（节选）　各部门及相关单位不得违法违规举借债务筹措政府投资所需资金。
直接禁止行为
-/
def check_b1a2fea0e82d_9 : Rule := ⟨.direct, "各部门及相关单位", "", "违法违规举借债务筹措政府投资所需资金"⟩
theorem rule_b1a2fea0e82d_9 (e : Evidence) :
    review check_b1a2fea0e82d_9 e = .conflict ↔ conflictFacts check_b1a2fea0e82d_9 e :=
  conflict_iff check_b1a2fea0e82d_9 e
example : tests check_b1a2fea0e82d_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第二十三条（节选）　未纳入市级政府投资三年滚动计划的项目，原则上不得安排政府投资。
直接禁止行为
-/
def check_b1a2fea0e82d_23 : Rule := ⟨.direct, "未纳入市级政府投资三年滚动计划的项目，原则上", "", "安排政府投资"⟩
theorem rule_b1a2fea0e82d_23 (e : Evidence) :
    review check_b1a2fea0e82d_23 e = .conflict ↔ conflictFacts check_b1a2fea0e82d_23 e :=
  conflict_iff check_b1a2fea0e82d_23 e
example : tests check_b1a2fea0e82d_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第四十一条（节选）　市发展改革部门或者其他有关部门开展市级政府投资项目评估审核、项目验收、项目后评价等相关工作，不得向项目单位收取费用。
直接禁止行为
-/
def check_b1a2fea0e82d_41 : Rule := ⟨.direct, "市发展改革部门或者其他有关部门开展市级政府投资项目评估审核、项目验收、项目后评价等相关工作，", "", "向项目单位收取费用"⟩
theorem rule_b1a2fea0e82d_41 (e : Evidence) :
    review check_b1a2fea0e82d_41 e = .conflict ↔ conflictFacts check_b1a2fea0e82d_41 e :=
  conflict_iff check_b1a2fea0e82d_41 e
example : tests check_b1a2fea0e82d_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第二十五条（节选）　国有文物收藏单位与非国有文物收藏单位之间不得交换文物。
直接禁止行为
-/
def check_1168d93fa383_25 : Rule := ⟨.direct, "国有文物收藏单位与非国有文物收藏单位之间", "", "交换文物"⟩
theorem rule_1168d93fa383_25 (e : Evidence) :
    review check_1168d93fa383_25 e = .conflict ↔ conflictFacts check_1168d93fa383_25 e :=
  conflict_iff check_1168d93fa383_25 e
example : tests check_1168d93fa383_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第二十三条（节选）　不得举行或者变相举行与入学挂钩的选拔考试或者测试；
直接禁止行为
-/
def check_e3984df81cb9_23 : Rule := ⟨.direct, "", "", "举行或者变相举行与入学挂钩的选拔考试或者测试"⟩
theorem rule_e3984df81cb9_23 (e : Evidence) :
    review check_e3984df81cb9_23 e = .conflict ↔ conflictFacts check_e3984df81cb9_23 e :=
  conflict_iff check_e3984df81cb9_23 e
example : tests check_e3984df81cb9_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第十八条（节选）　重型柴油车、重型燃气车的所有人或者使用人不得干扰远程排放管理车载终端的功能；
直接禁止行为
-/
def check_2f951d25b636_18 : Rule := ⟨.direct, "重型柴油车、重型燃气车的所有人或者使用人", "", "干扰远程排放管理车载终端的功能"⟩
theorem rule_2f951d25b636_18 (e : Evidence) :
    review check_2f951d25b636_18 e = .conflict ↔ conflictFacts check_2f951d25b636_18 e :=
  conflict_iff check_2f951d25b636_18 e
example : tests check_2f951d25b636_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第十四条（节选）　任何村民不得在其他的村重复登记。
直接禁止行为
-/
def check_86e101a0c174_14 : Rule := ⟨.direct, "任何村民", "", "在其他的村重复登记"⟩
theorem rule_86e101a0c174_14 (e : Evidence) :
    review check_86e101a0c174_14 e = .conflict ↔ conflictFacts check_86e101a0c174_14 e :=
  conflict_iff check_86e101a0c174_14 e
example : tests check_86e101a0c174_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第二十二条（节选）　对依法确定的正式候选人名单，任何组织或者个人不得取消、调整或者变更。
直接禁止行为
-/
def check_86e101a0c174_22 : Rule := ⟨.direct, "对依法确定的正式候选人名单，任何组织或者个人", "", "取消、调整或者变更"⟩
theorem rule_86e101a0c174_22 (e : Evidence) :
    review check_86e101a0c174_22 e = .conflict ↔ conflictFacts check_86e101a0c174_22 e :=
  conflict_iff check_86e101a0c174_22 e
example : tests check_86e101a0c174_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第十一条（节选）　禁止利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为。
直接禁止行为
-/
def check_59b6e4cc1dc8_11 : Rule := ⟨.direct, "", "", "利用标准实施妨碍商品、服务自由流通等排除、限制市场竞争的行为"⟩
theorem rule_59b6e4cc1dc8_11 (e : Evidence) :
    review check_59b6e4cc1dc8_11 e = .conflict ↔ conflictFacts check_59b6e4cc1dc8_11 e :=
  conflict_iff check_59b6e4cc1dc8_11 e
example : tests check_59b6e4cc1dc8_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第十二条（节选）　禁止其他单位和个人从事遗体的运送、存放业务。
直接禁止行为
-/
def check_64835e543afa_12 : Rule := ⟨.direct, "", "", "其他单位和个人从事遗体的运送、存放业务"⟩
theorem rule_64835e543afa_12 (e : Evidence) :
    review check_64835e543afa_12 e = .conflict ↔ conflictFacts check_64835e543afa_12 e :=
  conflict_iff check_64835e543afa_12 e
example : tests check_64835e543afa_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第十四条（节选）　禁止利用丧事活动勒索财物。
直接禁止行为
-/
def check_64835e543afa_14 : Rule := ⟨.direct, "", "", "利用丧事活动勒索财物"⟩
theorem rule_64835e543afa_14 (e : Evidence) :
    review check_64835e543afa_14 e = .conflict ↔ conflictFacts check_64835e543afa_14 e :=
  conflict_iff check_64835e543afa_14 e
example : tests check_64835e543afa_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第十五条（节选）　禁止在干线道路两侧摆放花圈、花篮。
直接禁止行为
-/
def check_64835e543afa_15 : Rule := ⟨.direct, "", "", "在干线道路两侧摆放花圈、花篮"⟩
theorem rule_64835e543afa_15 (e : Evidence) :
    review check_64835e543afa_15 e = .conflict ↔ conflictFacts check_64835e543afa_15 e :=
  conflict_iff check_64835e543afa_15 e
example : tests check_64835e543afa_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第十六条（节选）　禁止在可耕地（包括承包的责任田和自留地）、宜林山地、风景名胜区、文物保护区、水库和河流堤坝、铁路与公路两侧建造坟墓。
直接禁止行为
-/
def check_64835e543afa_16 : Rule := ⟨.direct, "", "", "在可耕地（包括承包的责任田和自留地）、宜林山地、风景名胜区、文物保护区、水库和河流堤坝、铁路与公路两侧建造坟墓"⟩
theorem rule_64835e543afa_16 (e : Evidence) :
    review check_64835e543afa_16 e = .conflict ↔ conflictFacts check_64835e543afa_16 e :=
  conflict_iff check_64835e543afa_16 e
example : tests check_64835e543afa_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第十七条（节选）　禁止在公墓以外修墓立碑。
直接禁止行为
-/
def check_64835e543afa_17 : Rule := ⟨.direct, "", "", "在公墓以外修墓立碑"⟩
theorem rule_64835e543afa_17 (e : Evidence) :
    review check_64835e543afa_17 e = .conflict ↔ conflictFacts check_64835e543afa_17 e :=
  conflict_iff check_64835e543afa_17 e
example : tests check_64835e543afa_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第二十条（节选）　禁止利用公益性骨灰堂或者公益性墓地从事经营活动。
直接禁止行为
-/
def check_64835e543afa_20 : Rule := ⟨.direct, "", "", "利用公益性骨灰堂或者公益性墓地从事经营活动"⟩
theorem rule_64835e543afa_20 (e : Evidence) :
    review check_64835e543afa_20 e = .conflict ↔ conflictFacts check_64835e543afa_20 e :=
  conflict_iff check_64835e543afa_20 e
example : tests check_64835e543afa_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第二十二条（节选）　禁止非法买卖、转让墓穴或者骨灰存放格位。
直接禁止行为
-/
def check_64835e543afa_22 : Rule := ⟨.direct, "", "", "非法买卖、转让墓穴或者骨灰存放格位"⟩
theorem rule_64835e543afa_22 (e : Evidence) :
    review check_64835e543afa_22 e = .conflict ↔ conflictFacts check_64835e543afa_22 e :=
  conflict_iff check_64835e543afa_22 e
example : tests check_64835e543afa_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第二十四条（节选）　禁止生产、销售用于土葬的棺木、棺罩。
直接禁止行为
-/
def check_64835e543afa_24 : Rule := ⟨.direct, "", "", "生产、销售用于土葬的棺木、棺罩"⟩
theorem rule_64835e543afa_24 (e : Evidence) :
    review check_64835e543afa_24 e = .conflict ↔ conflictFacts check_64835e543afa_24 e :=
  conflict_iff check_64835e543afa_24 e
example : tests check_64835e543afa_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第二十五条（节选）　禁止任何单位和个人制造、销售纸人、纸牛、纸马、冥币以及其他用于丧葬活动的迷信用品。
直接禁止行为
-/
def check_64835e543afa_25 : Rule := ⟨.direct, "", "", "任何单位和个人制造、销售纸人、纸牛、纸马、冥币以及其他用于丧葬活动的迷信用品"⟩
theorem rule_64835e543afa_25 (e : Evidence) :
    review check_64835e543afa_25 e = .conflict ↔ conflictFacts check_64835e543afa_25 e :=
  conflict_iff check_64835e543afa_25 e
example : tests check_64835e543afa_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第二十九条（节选）　民办学校不得委托中介机构或者个人进行招生活动。
直接禁止行为
-/
def check_34d0618c519f_29 : Rule := ⟨.direct, "民办学校", "", "委托中介机构或者个人进行招生活动"⟩
theorem rule_34d0618c519f_29 (e : Evidence) :
    review check_34d0618c519f_29 e = .conflict ↔ conflictFacts check_34d0618c519f_29 e :=
  conflict_iff check_34d0618c519f_29 e
example : tests check_34d0618c519f_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第五十八条（节选）　任何单位不得违反法律、法规向民营经济组织收取费用。
直接禁止行为
-/
def check_faf73ea8e947_58 : Rule := ⟨.direct, "任何单位", "", "违反法律、法规向民营经济组织收取费用"⟩
theorem rule_faf73ea8e947_58 (e : Evidence) :
    review check_faf73ea8e947_58 e = .conflict ↔ conflictFacts check_faf73ea8e947_58 e :=
  conflict_iff check_faf73ea8e947_58 e
example : tests check_faf73ea8e947_58 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第二十条（节选）　雷电灾害防护装置的设计未经审核同意不得投入施工；
须事先取得同意
-/
def check_791c271d9640_20 : Rule := ⟨.prior .consent, "雷电灾害防护装置的设计未经审核同意", "未经审核同意", "投入施工"⟩
theorem rule_791c271d9640_20 (e : Evidence) :
    review check_791c271d9640_20 e = .conflict ↔ conflictFacts check_791c271d9640_20 e :=
  conflict_iff check_791c271d9640_20 e
example : tests check_791c271d9640_20 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d10a7210b4
原文节选
第二十条（节选）　其他组织和个人不得向社会发布灾害性天气警报和气象灾害预警信号。
直接禁止行为
-/
def check_33053375771f_20 : Rule := ⟨.direct, "其他组织和个人", "", "向社会发布灾害性天气警报和气象灾害预警信号"⟩
theorem rule_33053375771f_20 (e : Evidence) :
    review check_33053375771f_20 e = .conflict ↔ conflictFacts check_33053375771f_20 e :=
  conflict_iff check_33053375771f_20 e
example : tests check_33053375771f_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第三十一条（节选）　禁止向水体倾倒船舶垃圾。
直接禁止行为
-/
def check_6796228f520e_31 : Rule := ⟨.direct, "", "", "向水体倾倒船舶垃圾"⟩
theorem rule_6796228f520e_31 (e : Evidence) :
    review check_6796228f520e_31 e = .conflict ↔ conflictFacts check_6796228f520e_31 e :=
  conflict_iff check_6796228f520e_31 e
example : tests check_6796228f520e_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第二十五条（节选）　启用蓄滞洪区，任何单位和个人不得阻拦、拖延。
直接禁止行为
-/
def check_1565e1b7abde_25 : Rule := ⟨.direct, "启用蓄滞洪区，任何单位和个人", "", "阻拦、拖延"⟩
theorem rule_1565e1b7abde_25 (e : Evidence) :
    review check_1565e1b7abde_25 e = .conflict ↔ conflictFacts check_1565e1b7abde_25 e :=
  conflict_iff check_1565e1b7abde_25 e
example : tests check_1565e1b7abde_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第四十三条（节选）　禁止违反禁渔区、禁渔期的规定从事捕捞活动。
直接禁止行为
-/
def check_1565e1b7abde_43 : Rule := ⟨.direct, "", "", "违反禁渔区、禁渔期的规定从事捕捞活动"⟩
theorem rule_1565e1b7abde_43 (e : Evidence) :
    review check_1565e1b7abde_43 e = .conflict ↔ conflictFacts check_1565e1b7abde_43 e :=
  conflict_iff check_1565e1b7abde_43 e
example : tests check_1565e1b7abde_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第四条（节选）　经营者与消费者的约定或者向消费者作出的承诺，不得违反法律、法规的规定。
直接禁止行为
-/
def check_25aa9dd86caf_4 : Rule := ⟨.direct, "经营者与消费者的约定或者向消费者作出的承诺，", "", "违反法律、法规的规定"⟩
theorem rule_25aa9dd86caf_4 (e : Evidence) :
    review check_25aa9dd86caf_4 e = .conflict ↔ conflictFacts check_25aa9dd86caf_4 e :=
  conflict_iff check_25aa9dd86caf_4 e
example : tests check_25aa9dd86caf_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第十二条（节选）　不得搜集与其提供商品和服务无关的消费者信息。
直接禁止行为
-/
def check_25aa9dd86caf_12 : Rule := ⟨.direct, "", "", "搜集与其提供商品和服务无关的消费者信息"⟩
theorem rule_25aa9dd86caf_12 (e : Evidence) :
    review check_25aa9dd86caf_12 e = .conflict ↔ conflictFacts check_25aa9dd86caf_12 e :=
  conflict_iff check_25aa9dd86caf_12 e
example : tests check_25aa9dd86caf_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第七条（节选）　禁止在港口水域内从事养殖生产。
直接禁止行为
-/
def check_d30e0f7c973c_7 : Rule := ⟨.direct, "", "", "在港口水域内从事养殖生产"⟩
theorem rule_d30e0f7c973c_7 (e : Evidence) :
    review check_d30e0f7c973c_7 e = .conflict ↔ conflictFacts check_d30e0f7c973c_7 e :=
  conflict_iff check_d30e0f7c973c_7 e
example : tests check_d30e0f7c973c_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第二十七条（节选）　禁止非法捕捞鲈鱼等重点保护对象和有重要经济价值的水生动物苗种。
直接禁止行为
-/
def check_d30e0f7c973c_27 : Rule := ⟨.direct, "", "", "非法捕捞鲈鱼等重点保护对象和有重要经济价值的水生动物苗种"⟩
theorem rule_d30e0f7c973c_27 (e : Evidence) :
    review check_d30e0f7c973c_27 e = .conflict ↔ conflictFacts check_d30e0f7c973c_27 e :=
  conflict_iff check_d30e0f7c973c_27 e
example : tests check_d30e0f7c973c_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第三十四条（节选）　禁止非法捕捉、杀害、伤害、出售、收购、加工、运输、携带、藏匿国家和本市地方重点保护水生野生动植物及其产品和《濒危野生动植物种国际贸易公约》附录所列水生野生动植物及其产品。
直接禁止行为
-/
def check_d30e0f7c973c_34 : Rule := ⟨.direct, "", "", "非法捕捉、杀害、伤害、出售、收购、加工、运输、携带、藏匿国家和本市地方重点保护水生野生动植物及其产品和《濒危野生动植物种国际贸易公约》附录所列水生野生动植物及其产品"⟩
theorem rule_d30e0f7c973c_34 (e : Evidence) :
    review check_d30e0f7c973c_34 e = .conflict ↔ conflictFacts check_d30e0f7c973c_34 e :=
  conflict_iff check_d30e0f7c973c_34 e
example : tests check_d30e0f7c973c_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第十三条（节选）　同一个物业管理区域内的地上、地下建筑物和设施设备、相关场地，不得分割进行物业管理。
直接禁止行为
-/
def check_d020bc3e5b24_13 : Rule := ⟨.direct, "同一个物业管理区域内的地上、地下建筑物和设施设备、相关场地，", "", "分割进行物业管理"⟩
theorem rule_d020bc3e5b24_13 (e : Evidence) :
    review check_d020bc3e5b24_13 e = .conflict ↔ conflictFacts check_d020bc3e5b24_13 e :=
  conflict_iff check_d020bc3e5b24_13 e
example : tests check_d020bc3e5b24_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第三十一条（节选）　业主与物业使用人约定的内容，不得违反法律、法规和管理规约的规定。
直接禁止行为
-/
def check_d020bc3e5b24_31 : Rule := ⟨.direct, "业主与物业使用人约定的内容，", "", "违反法律、法规和管理规约的规定"⟩
theorem rule_d020bc3e5b24_31 (e : Evidence) :
    review check_d020bc3e5b24_31 e = .conflict ↔ conflictFacts check_d020bc3e5b24_31 e :=
  conflict_iff check_d020bc3e5b24_31 e
example : tests check_d020bc3e5b24_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第六十五条（节选）　物业服务企业不得向业主收取手续费等额外费用。
直接禁止行为
-/
def check_d020bc3e5b24_65 : Rule := ⟨.direct, "物业服务企业", "", "向业主收取手续费等额外费用"⟩
theorem rule_d020bc3e5b24_65 (e : Evidence) :
    review check_d020bc3e5b24_65 e = .conflict ↔ conflictFacts check_d020bc3e5b24_65 e :=
  conflict_iff check_d020bc3e5b24_65 e
example : tests check_d020bc3e5b24_65 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第十七条（节选）　未依法进行环境影响评价或者审查后未予批准的开发利用规划，不得组织实施；
直接禁止行为
-/
def check_bff3b40f8659_17 : Rule := ⟨.direct, "未依法进行环境影响评价或者审查后未予批准的开发利用规划，", "", "组织实施"⟩
theorem rule_bff3b40f8659_17 (e : Evidence) :
    review check_bff3b40f8659_17 e = .conflict ↔ conflictFacts check_bff3b40f8659_17 e :=
  conflict_iff check_bff3b40f8659_17 e
example : tests check_bff3b40f8659_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第十九条（节选）　不得主动向消费者提供一次性餐具。
直接禁止行为
-/
def check_97e8557f0368_19 : Rule := ⟨.direct, "", "", "主动向消费者提供一次性餐具"⟩
theorem rule_97e8557f0368_19 (e : Evidence) :
    review check_97e8557f0368_19 e = .conflict ↔ conflictFacts check_97e8557f0368_19 e :=
  conflict_iff check_97e8557f0368_19 e
example : tests check_97e8557f0368_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第二十四条（节选）　架空电力线路一般不得跨越房屋。
直接禁止行为
-/
def check_42d4e63e4bc2_24 : Rule := ⟨.direct, "架空电力线路一般", "", "跨越房屋"⟩
theorem rule_42d4e63e4bc2_24 (e : Evidence) :
    review check_42d4e63e4bc2_24 e = .conflict ↔ conflictFacts check_42d4e63e4bc2_24 e :=
  conflict_iff check_42d4e63e4bc2_24 e
example : tests check_42d4e63e4bc2_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第二十一条（节选）　禁止生产、销售不符合质量安全标准的畜禽和畜禽产品。
直接禁止行为
-/
def check_51f6bbf57ecc_21 : Rule := ⟨.direct, "", "", "生产、销售不符合质量安全标准的畜禽和畜禽产品"⟩
theorem rule_51f6bbf57ecc_21 (e : Evidence) :
    review check_51f6bbf57ecc_21 e = .conflict ↔ conflictFacts check_51f6bbf57ecc_21 e :=
  conflict_iff check_51f6bbf57ecc_21 e
example : tests check_51f6bbf57ecc_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第二十六条（节选）　禁止在生鲜乳生产、收购、贮存、运输、销售过程中添加任何物质。
直接禁止行为
-/
def check_51f6bbf57ecc_26 : Rule := ⟨.direct, "", "", "在生鲜乳生产、收购、贮存、运输、销售过程中添加任何物质"⟩
theorem rule_51f6bbf57ecc_26 (e : Evidence) :
    review check_51f6bbf57ecc_26 e = .conflict ↔ conflictFacts check_51f6bbf57ecc_26 e :=
  conflict_iff check_51f6bbf57ecc_26 e
example : tests check_51f6bbf57ecc_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第二十六条（节选）　禁止采取破坏性的开采方法开采矿产资源和任意丢弃矿产资源。
直接禁止行为
-/
def check_f9fb3963a707_26 : Rule := ⟨.direct, "", "", "采取破坏性的开采方法开采矿产资源和任意丢弃矿产资源"⟩
theorem rule_f9fb3963a707_26 (e : Evidence) :
    review check_f9fb3963a707_26 e = .conflict ↔ conflictFacts check_f9fb3963a707_26 e :=
  conflict_iff check_f9fb3963a707_26 e
example : tests check_f9fb3963a707_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第四十五条（节选）　禁止生产、进口、销售国家和本市明令淘汰或者不符合强制性能源效率标准的用能产品、设备；
直接禁止行为
-/
def check_c4127df071bb_45 : Rule := ⟨.direct, "", "", "生产、进口、销售国家和本市明令淘汰或者不符合强制性能源效率标准的用能产品、设备"⟩
theorem rule_c4127df071bb_45 (e : Evidence) :
    review check_c4127df071bb_45 e = .conflict ↔ conflictFacts check_c4127df071bb_45 e :=
  conflict_iff check_c4127df071bb_45 e
example : tests check_c4127df071bb_45 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第三十七条（节选）　禁止以任何方式和手段不公平对待科学技术人员及其科技成果。
直接禁止行为
-/
def check_31d3ab42cd18_37 : Rule := ⟨.direct, "", "", "以任何方式和手段不公平对待科学技术人员及其科技成果"⟩
theorem rule_31d3ab42cd18_37 (e : Evidence) :
    review check_31d3ab42cd18_37 e = .conflict ↔ conflictFacts check_31d3ab42cd18_37 e :=
  conflict_iff check_31d3ab42cd18_37 e
example : tests check_31d3ab42cd18_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第五十九条（节选）　禁止故意毁坏在耕地上种植的粮食作物青苗。
直接禁止行为
-/
def check_23a30bbbffe6_59 : Rule := ⟨.direct, "", "", "故意毁坏在耕地上种植的粮食作物青苗"⟩
theorem rule_23a30bbbffe6_59 (e : Evidence) :
    review check_23a30bbbffe6_59 e = .conflict ↔ conflictFacts check_23a30bbbffe6_59 e :=
  conflict_iff check_23a30bbbffe6_59 e
example : tests check_23a30bbbffe6_59 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市绿色生态屏障管控地区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda2051835cd1
原文节选
第十四条（节选）　本市对绿色生态屏障管控地区内的永久基本农田实行严格保护，任何单位和个人不得擅自占用或者改变其用途。
擅自行为限制
-/
def check_61ba3e15cbbf_14 : Rule := ⟨.unilateral, "本市对绿色生态屏障管控地区内的永久基本农田实行严格保护，任何单位和个人", "擅自", "占用或者改变其用途"⟩
theorem rule_61ba3e15cbbf_14 (e : Evidence) :
    review check_61ba3e15cbbf_14 e = .conflict ↔ conflictFacts check_61ba3e15cbbf_14 e :=
  conflict_iff check_61ba3e15cbbf_14 e
example : tests check_61ba3e15cbbf_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第十八条（节选）　分装肥料，不得改变原肥料产品的成分、含量。
直接禁止行为
-/
def check_f226822ee1b4_18 : Rule := ⟨.direct, "分装肥料，", "", "改变原肥料产品的成分、含量"⟩
theorem rule_f226822ee1b4_18 (e : Evidence) :
    review check_f226822ee1b4_18 e = .conflict ↔ conflictFacts check_f226822ee1b4_18 e :=
  conflict_iff check_f226822ee1b4_18 e
example : tests check_f226822ee1b4_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第二十八条（节选）　禁止将有毒有害废弃物施入农田。
直接禁止行为
-/
def check_f226822ee1b4_28 : Rule := ⟨.direct, "", "", "将有毒有害废弃物施入农田"⟩
theorem rule_f226822ee1b4_28 (e : Evidence) :
    review check_f226822ee1b4_28 e = .conflict ↔ conflictFacts check_f226822ee1b4_28 e :=
  conflict_iff check_f226822ee1b4_28 e
example : tests check_f226822ee1b4_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第二十四条（节选）　禁止生产、销售或者使用国家明令淘汰的用水产品。
直接禁止行为
-/
def check_4d01c3ceb63c_24 : Rule := ⟨.direct, "", "", "生产、销售或者使用国家明令淘汰的用水产品"⟩
theorem rule_4d01c3ceb63c_24 (e : Evidence) :
    review check_4d01c3ceb63c_24 e = .conflict ↔ conflictFacts check_4d01c3ceb63c_24 e :=
  conflict_iff check_4d01c3ceb63c_24 e
example : tests check_4d01c3ceb63c_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第二十条（节选）　禁止生产、进口、销售国家和本市明令淘汰或者不符合强制性能源效率标准的用能产品、设备；
直接禁止行为
-/
def check_bd5974a5473a_20 : Rule := ⟨.direct, "", "", "生产、进口、销售国家和本市明令淘汰或者不符合强制性能源效率标准的用能产品、设备"⟩
theorem rule_bd5974a5473a_20 (e : Evidence) :
    review check_bd5974a5473a_20 e = .conflict ↔ conflictFacts check_bd5974a5473a_20 e :=
  conflict_iff check_bd5974a5473a_20 e
example : tests check_bd5974a5473a_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第五十四条（节选）　对采用列入国家和本市淘汰目录的用能产品、设备或者生产工艺的项目，担保机构、金融机构不得提供担保或者授信支持。
直接禁止行为
-/
def check_bd5974a5473a_54 : Rule := ⟨.direct, "对采用列入国家和本市淘汰目录的用能产品、设备或者生产工艺的项目，担保机构、金融机构", "", "提供担保或者授信支持"⟩
theorem rule_bd5974a5473a_54 (e : Evidence) :
    review check_bd5974a5473a_54 e = .conflict ↔ conflictFacts check_bd5974a5473a_54 e :=
  conflict_iff check_bd5974a5473a_54 e
example : tests check_bd5974a5473a_54 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第十五条（节选）　禁止损毁、拆除蓄滞洪区内的套堤、导流堤和用于救生的高地、旧堤。
直接禁止行为
-/
def check_0445e0254d69_15 : Rule := ⟨.direct, "", "", "损毁、拆除蓄滞洪区内的套堤、导流堤和用于救生的高地、旧堤"⟩
theorem rule_0445e0254d69_15 (e : Evidence) :
    review check_0445e0254d69_15 e = .conflict ↔ conflictFacts check_0445e0254d69_15 e :=
  conflict_iff check_0445e0254d69_15 e
example : tests check_0445e0254d69_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第十七条（节选）　禁止损毁蓄滞洪区安全设施。
直接禁止行为
-/
def check_0445e0254d69_17 : Rule := ⟨.direct, "", "", "损毁蓄滞洪区安全设施"⟩
theorem rule_0445e0254d69_17 (e : Evidence) :
    review check_0445e0254d69_17 e = .conflict ↔ conflictFacts check_0445e0254d69_17 e :=
  conflict_iff check_0445e0254d69_17 e
example : tests check_0445e0254d69_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第十五条（节选）　轨道交通车站站台、站厅层不得设置妨碍安全疏散的非运营设施。
直接禁止行为
-/
def check_c1d7edb43805_15 : Rule := ⟨.direct, "轨道交通车站站台、站厅层", "", "设置妨碍安全疏散的非运营设施"⟩
theorem rule_c1d7edb43805_15 (e : Evidence) :
    review check_c1d7edb43805_15 e = .conflict ↔ conflictFacts check_c1d7edb43805_15 e :=
  conflict_iff check_c1d7edb43805_15 e
example : tests check_c1d7edb43805_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第三十条（节选）　货运源头单位不得放行超限超载货运车辆。
直接禁止行为
-/
def check_b31ded5f9ff3_30 : Rule := ⟨.direct, "货运源头单位", "", "放行超限超载货运车辆"⟩
theorem rule_b31ded5f9ff3_30 (e : Evidence) :
    review check_b31ded5f9ff3_30 e = .conflict ↔ conflictFacts check_b31ded5f9ff3_30 e :=
  conflict_iff check_b31ded5f9ff3_30 e
example : tests check_b31ded5f9ff3_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第三十四条（节选）　院前医疗急救机构及其急救人员依法开展院前医疗急救服务受法律保护，任何组织和个人不得干扰、阻碍。
直接禁止行为
-/
def check_846e66bfed8a_34 : Rule := ⟨.direct, "院前医疗急救机构及其急救人员依法开展院前医疗急救服务受法律保护，任何组织和个人", "", "干扰、阻碍"⟩
theorem rule_846e66bfed8a_34 (e : Evidence) :
    review check_846e66bfed8a_34 e = .conflict ↔ conflictFacts check_846e66bfed8a_34 e :=
  conflict_iff check_846e66bfed8a_34 e
example : tests check_846e66bfed8a_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第三十八条（节选）　不得因指挥调度、费用等因素拒绝、拖延提供院前医疗急救服务。
直接禁止行为
-/
def check_846e66bfed8a_38 : Rule := ⟨.direct, "", "", "因指挥调度、费用等因素拒绝、拖延提供院前医疗急救服务"⟩
theorem rule_846e66bfed8a_38 (e : Evidence) :
    review check_846e66bfed8a_38 e = .conflict ↔ conflictFacts check_846e66bfed8a_38 e :=
  conflict_iff check_846e66bfed8a_38 e
example : tests check_846e66bfed8a_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第八十四条（节选）　任何单位和个人未经授权不得发布上述信息。
须事先办理手续
-/
def check_19272fb95564_84 : Rule := ⟨.prior .procedure, "任何单位和个人未经授权", "未经授权", "发布上述信息"⟩
theorem rule_19272fb95564_84 (e : Evidence) :
    review check_19272fb95564_84 e = .conflict ↔ conflictFacts check_19272fb95564_84 e :=
  conflict_iff check_19272fb95564_84 e
example : tests check_19272fb95564_84 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第七条（节选）　不得违反港口总体规划建设任何港口设施。
直接禁止行为
-/
def check_82fe368a224f_7 : Rule := ⟨.direct, "", "", "违反港口总体规划建设任何港口设施"⟩
theorem rule_82fe368a224f_7 (e : Evidence) :
    review check_82fe368a224f_7 e = .conflict ↔ conflictFacts check_82fe368a224f_7 e :=
  conflict_iff check_82fe368a224f_7 e
example : tests check_82fe368a224f_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第十八条（节选）　不得对具有同等条件的服务对象实行差别待遇；
直接禁止行为
-/
def check_82fe368a224f_18 : Rule := ⟨.direct, "", "", "对具有同等条件的服务对象实行差别待遇"⟩
theorem rule_82fe368a224f_18 (e : Evidence) :
    review check_82fe368a224f_18 e = .conflict ↔ conflictFacts check_82fe368a224f_18 e :=
  conflict_iff check_82fe368a224f_18 e
example : tests check_82fe368a224f_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
