import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第十三条（节选）　投标人不得通过串标、围标、低于成本报价等违法违规方式参与竞标。
直接禁止行为
-/
def check_0a599f01b7f1_13 : Rule := ⟨.direct, "投标人", "", "通过串标、围标、低于成本报价等违法违规方式参与竞标"⟩
theorem rule_0a599f01b7f1_13 (e : Evidence) :
    review check_0a599f01b7f1_13 e = .conflict ↔ conflictFacts check_0a599f01b7f1_13 e :=
  conflict_iff check_0a599f01b7f1_13 e
example : tests check_0a599f01b7f1_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第八条（节选）　预留的供热设施配套建设用地，任何单位和个人不得擅自占用或者改变用途。
擅自行为限制
-/
def check_bc7809cddabc_8 : Rule := ⟨.unilateral, "预留的供热设施配套建设用地，任何单位和个人", "擅自", "占用或者改变用途"⟩
theorem rule_bc7809cddabc_8 (e : Evidence) :
    review check_bc7809cddabc_8 e = .conflict ↔ conflictFacts check_bc7809cddabc_8 e :=
  conflict_iff check_bc7809cddabc_8 e
example : tests check_bc7809cddabc_8 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市供热条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d336c7068
原文节选
第二十条（节选）　供热企业不得擅自推迟供热或者提前结束供热。
擅自行为限制
-/
def check_bc7809cddabc_20 : Rule := ⟨.unilateral, "供热企业", "擅自", "推迟供热或者提前结束供热"⟩
theorem rule_bc7809cddabc_20 (e : Evidence) :
    review check_bc7809cddabc_20 e = .conflict ↔ conflictFacts check_bc7809cddabc_20 e :=
  conflict_iff check_bc7809cddabc_20 e
example : tests check_bc7809cddabc_20 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文节选
第十五条（节选）　养犬人不得饲养已经列入烈性犬和大型犬目录的犬只。
直接禁止行为
-/
def check_617c9c77aa82_15 : Rule := ⟨.direct, "养犬人", "", "饲养已经列入烈性犬和大型犬目录的犬只"⟩
theorem rule_617c9c77aa82_15 (e : Evidence) :
    review check_617c9c77aa82_15 e = .conflict ↔ conflictFacts check_617c9c77aa82_15 e :=
  conflict_iff check_617c9c77aa82_15 e
example : tests check_617c9c77aa82_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1816904fa3
原文节选
第十六条（节选）　禁止在机关办公区、医院、幼儿园、学校教学区、学生宿舍区、单位集体宿舍区和住宅小区楼道、绿地等公共区域饲养犬只。
直接禁止行为
-/
def check_617c9c77aa82_16 : Rule := ⟨.direct, "", "", "在机关办公区、医院、幼儿园、学校教学区、学生宿舍区、单位集体宿舍区和住宅小区楼道、绿地等公共区域饲养犬只"⟩
theorem rule_617c9c77aa82_16 (e : Evidence) :
    review check_617c9c77aa82_16 e = .conflict ↔ conflictFacts check_617c9c77aa82_16 e :=
  conflict_iff check_617c9c77aa82_16 e
example : tests check_617c9c77aa82_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第十九条（节选）　新建、改建或者扩建的城市道路交付使用五年内、大修的城市道路竣工三年内，不得开挖建设地下管线。
直接禁止行为
-/
def check_8097b877f607_19 : Rule := ⟨.direct, "新建、改建或者扩建的城市道路交付使用五年内、大修的城市道路竣工三年内，", "", "开挖建设地下管线"⟩
theorem rule_8097b877f607_19 (e : Evidence) :
    review check_8097b877f607_19 e = .conflict ↔ conflictFacts check_8097b877f607_19 e :=
  conflict_iff check_8097b877f607_19 e
example : tests check_8097b877f607_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第四十六条（节选）　在镇（乡）、村庄规划区内进行乡镇企业、新型农村社区、乡村公共设施和公益事业建设以及农村村民住宅建设，不得占用农用地；
直接禁止行为
-/
def check_9565b474d907_46 : Rule := ⟨.direct, "在镇（乡）、村庄规划区内进行乡镇企业、新型农村社区、乡村公共设施和公益事业建设以及农村村民住宅建设，", "", "占用农用地"⟩
theorem rule_9565b474d907_46 (e : Evidence) :
    review check_9565b474d907_46 e = .conflict ↔ conflictFacts check_9565b474d907_46 e :=
  conflict_iff check_9565b474d907_46 e
example : tests check_9565b474d907_46 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第十四条（节选）　在道路交叉口、人行横道口安全视距内以及车辆调头处，行道树和绿化带不得遮挡视线。
直接禁止行为
-/
def check_599dd72c644a_14 : Rule := ⟨.direct, "在道路交叉口、人行横道口安全视距内以及车辆调头处，行道树和绿化带", "", "遮挡视线"⟩
theorem rule_599dd72c644a_14 (e : Evidence) :
    review check_599dd72c644a_14 e = .conflict ↔ conflictFacts check_599dd72c644a_14 e :=
  conflict_iff check_599dd72c644a_14 e
example : tests check_599dd72c644a_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第十六条（节选）　禁止在城镇道路上和公园广场内设置集贸市场、乱摆摊点、乱停车辆、装卸货物、吊挂杂物、晾晒衣物等。
直接禁止行为
-/
def check_8a8b041c14cb_16 : Rule := ⟨.direct, "", "", "在城镇道路上和公园广场内设置集贸市场、乱摆摊点、乱停车辆、装卸货物、吊挂杂物、晾晒衣物等"⟩
theorem rule_8a8b041c14cb_16 (e : Evidence) :
    review check_8a8b041c14cb_16 e = .conflict ↔ conflictFacts check_8a8b041c14cb_16 e :=
  conflict_iff check_8a8b041c14cb_16 e
example : tests check_8a8b041c14cb_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第二十七条（节选）　禁止履带车、铁轮车或者超重、超高、超长、超宽车辆在城市道路上行驶。
直接禁止行为
-/
def check_8a8b041c14cb_27 : Rule := ⟨.direct, "", "", "履带车、铁轮车或者超重、超高、超长、超宽车辆在城市道路上行驶"⟩
theorem rule_8a8b041c14cb_27 (e : Evidence) :
    review check_8a8b041c14cb_27 e = .conflict ↔ conflictFacts check_8a8b041c14cb_27 e :=
  conflict_iff check_8a8b041c14cb_27 e
example : tests check_8a8b041c14cb_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第三十二条（节选）　禁止在建筑物、构筑物外墙、楼道以及公共设施、路面、立杆、树木等物体表面张贴广告、涂写刻画广告性文字、图案。
直接禁止行为
-/
def check_8a8b041c14cb_32 : Rule := ⟨.direct, "", "", "在建筑物、构筑物外墙、楼道以及公共设施、路面、立杆、树木等物体表面张贴广告、涂写刻画广告性文字、图案"⟩
theorem rule_8a8b041c14cb_32 (e : Evidence) :
    review check_8a8b041c14cb_32 e = .conflict ↔ conflictFacts check_8a8b041c14cb_32 e :=
  conflict_iff check_8a8b041c14cb_32 e
example : tests check_8a8b041c14cb_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第三十三条（节选）　禁止在户外公共场所散发商业广告、传单等宣传品。
直接禁止行为
-/
def check_8a8b041c14cb_33 : Rule := ⟨.direct, "", "", "在户外公共场所散发商业广告、传单等宣传品"⟩
theorem rule_8a8b041c14cb_33 (e : Evidence) :
    review check_8a8b041c14cb_33 e = .conflict ↔ conflictFacts check_8a8b041c14cb_33 e :=
  conflict_iff check_8a8b041c14cb_33 e
example : tests check_8a8b041c14cb_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第三十五条（节选）　纳入城镇环境卫生专项规划的环境卫生设施建设项目，任何单位和个人不得阻挠建设项目施工。
直接禁止行为
-/
def check_8a8b041c14cb_35 : Rule := ⟨.direct, "纳入城镇环境卫生专项规划的环境卫生设施建设项目，任何单位和个人", "", "阻挠建设项目施工"⟩
theorem rule_8a8b041c14cb_35 (e : Evidence) :
    review check_8a8b041c14cb_35 e = .conflict ↔ conflictFacts check_8a8b041c14cb_35 e :=
  conflict_iff check_8a8b041c14cb_35 e
example : tests check_8a8b041c14cb_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第二十四条（节选）　在集中供热管网覆盖区域内，禁止新建、扩建分散燃煤供热锅炉；
直接禁止行为
-/
def check_27cc98f88101_24 : Rule := ⟨.direct, "在集中供热管网覆盖区域内，", "", "新建、扩建分散燃煤供热锅炉"⟩
theorem rule_27cc98f88101_24 (e : Evidence) :
    review check_27cc98f88101_24 e = .conflict ↔ conflictFacts check_27cc98f88101_24 e :=
  conflict_iff check_27cc98f88101_24 e
example : tests check_27cc98f88101_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第四十三条（节选）　装卸和运输现场进出口、运输道路上不得有泥土和建筑垃圾等物料撒落。
直接禁止行为
-/
def check_27cc98f88101_43 : Rule := ⟨.direct, "装卸和运输现场进出口、运输道路上", "", "有泥土和建筑垃圾等物料撒落"⟩
theorem rule_27cc98f88101_43 (e : Evidence) :
    review check_27cc98f88101_43 e = .conflict ↔ conflictFacts check_27cc98f88101_43 e :=
  conflict_iff check_27cc98f88101_43 e
example : tests check_27cc98f88101_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第四十九条（节选）　禁止在居民住宅楼、未配套专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层新建、改建、扩建产生油烟、异味、废气的经营项目。
直接禁止行为
-/
def check_27cc98f88101_49 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层新建、改建、扩建产生油烟、异味、废气的经营项目"⟩
theorem rule_27cc98f88101_49 (e : Evidence) :
    review check_27cc98f88101_49 e = .conflict ↔ conflictFacts check_27cc98f88101_49 e :=
  conflict_iff check_27cc98f88101_49 e
example : tests check_27cc98f88101_49 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第五十条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_27cc98f88101_50 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_27cc98f88101_50 (e : Evidence) :
    review check_27cc98f88101_50 e = .conflict ↔ conflictFacts check_27cc98f88101_50 e :=
  conflict_iff check_27cc98f88101_50 e
example : tests check_27cc98f88101_50 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第二十一条（节选）　禁止利用有毒有害的废弃物做肥料。
直接禁止行为
-/
def check_0556c9396557_21 : Rule := ⟨.direct, "", "", "利用有毒有害的废弃物做肥料"⟩
theorem rule_0556c9396557_21 (e : Evidence) :
    review check_0556c9396557_21 e = .conflict ↔ conflictFacts check_0556c9396557_21 e :=
  conflict_iff check_0556c9396557_21 e
example : tests check_0556c9396557_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
