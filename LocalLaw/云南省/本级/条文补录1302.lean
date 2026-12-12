import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《云南省自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d46b83efc695d
原文节选
第十三条（节选）　任何单位和个人，不得擅自移动自然保护区的界标。
擅自行为限制
-/
def check_8c9a3280ebba_13 : Rule := ⟨.unilateral, "任何单位和个人，", "擅自", "移动自然保护区的界标"⟩
theorem rule_8c9a3280ebba_13 (e : Evidence) :
    review check_8c9a3280ebba_13 e = .conflict ↔ conflictFacts check_8c9a3280ebba_13 e :=
  conflict_iff check_8c9a3280ebba_13 e
example : tests check_8c9a3280ebba_13 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128441524038b
原文节选
第九条（节选）　禁止新建、改建、扩建国家和省人民政府规定的技术落后、能耗超标、严重浪费能源的项目。
直接禁止行为
-/
def check_cd5dce7ffe4d_9 : Rule := ⟨.direct, "", "", "新建、改建、扩建国家和省人民政府规定的技术落后、能耗超标、严重浪费能源的项目"⟩
theorem rule_cd5dce7ffe4d_9 (e : Evidence) :
    review check_cd5dce7ffe4d_9 e = .conflict ↔ conflictFacts check_cd5dce7ffe4d_9 e :=
  conflict_iff check_cd5dce7ffe4d_9 e
example : tests check_cd5dce7ffe4d_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第八条（节选）　药品生产企业的生产管理部门负责人、质量管理部门负责人不得相互兼职。
直接禁止行为
-/
def check_517a249f2352_8 : Rule := ⟨.direct, "药品生产企业的生产管理部门负责人、质量管理部门负责人", "", "相互兼职"⟩
theorem rule_517a249f2352_8 (e : Evidence) :
    review check_517a249f2352_8 e = .conflict ↔ conflictFacts check_517a249f2352_8 e :=
  conflict_iff check_517a249f2352_8 e
example : tests check_517a249f2352_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第十六条（节选）　药品生产、批发企业不得将药品销售给无资质的企业和医疗机构。
直接禁止行为
-/
def check_517a249f2352_16 : Rule := ⟨.direct, "药品生产、批发企业", "", "将药品销售给无资质的企业和医疗机构"⟩
theorem rule_517a249f2352_16 (e : Evidence) :
    review check_517a249f2352_16 e = .conflict ↔ conflictFacts check_517a249f2352_16 e :=
  conflict_iff check_517a249f2352_16 e
example : tests check_517a249f2352_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第二十八条（节选）　药品生产、经营企业不得进口不符合法定标准的药材或者出口不符合国家标准的药品。
直接禁止行为
-/
def check_517a249f2352_28 : Rule := ⟨.direct, "药品生产、经营企业", "", "进口不符合法定标准的药材或者出口不符合国家标准的药品"⟩
theorem rule_517a249f2352_28 (e : Evidence) :
    review check_517a249f2352_28 e = .conflict ↔ conflictFacts check_517a249f2352_28 e :=
  conflict_iff check_517a249f2352_28 e
example : tests check_517a249f2352_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929408b0a2310e
原文节选
第四十条（节选）　禁止药品生产企业、经营企业和医疗机构在药品购销中账外暗中给予、收受回扣或者其他利益。
直接禁止行为
-/
def check_517a249f2352_40 : Rule := ⟨.direct, "", "", "药品生产企业、经营企业和医疗机构在药品购销中账外暗中给予、收受回扣或者其他利益"⟩
theorem rule_517a249f2352_40 (e : Evidence) :
    review check_517a249f2352_40 e = .conflict ↔ conflictFacts check_517a249f2352_40 e :=
  conflict_iff check_517a249f2352_40 e
example : tests check_517a249f2352_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第四条（节选）　行业协会依照法律、法规及章程开展活动，任何组织或者个人不得非法干涉。
直接禁止行为
-/
def check_a92ef30ec1ab_4 : Rule := ⟨.direct, "行业协会依照法律、法规及章程开展活动，任何组织或者个人", "", "非法干涉"⟩
theorem rule_a92ef30ec1ab_4 (e : Evidence) :
    review check_a92ef30ec1ab_4 e = .conflict ↔ conflictFacts check_a92ef30ec1ab_4 e :=
  conflict_iff check_a92ef30ec1ab_4 e
example : tests check_a92ef30ec1ab_4 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第二十四条（节选）　会长是行业协会的法定代表人，不得兼任其他社会团体的法定代表人；
直接禁止行为
-/
def check_a92ef30ec1ab_24 : Rule := ⟨.direct, "会长是行业协会的法定代表人，", "", "兼任其他社会团体的法定代表人"⟩
theorem rule_a92ef30ec1ab_24 (e : Evidence) :
    review check_a92ef30ec1ab_24 e = .conflict ↔ conflictFacts check_a92ef30ec1ab_24 e :=
  conflict_iff check_a92ef30ec1ab_24 e
example : tests check_a92ef30ec1ab_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a06526cf
原文节选
第二十九条（节选）　现职公务员不得兼任行业协会中的会长、副会长和秘书长。
直接禁止行为
-/
def check_a92ef30ec1ab_29 : Rule := ⟨.direct, "现职公务员", "", "兼任行业协会中的会长、副会长和秘书长"⟩
theorem rule_a92ef30ec1ab_29 (e : Evidence) :
    review check_a92ef30ec1ab_29 e = .conflict ↔ conflictFacts check_a92ef30ec1ab_29 e :=
  conflict_iff check_a92ef30ec1ab_29 e
example : tests check_a92ef30ec1ab_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第二十七条（节选）　公共停车场（库）不得擅自停用或者改作他用。
擅自行为限制
-/
def check_3448b42a8954_27 : Rule := ⟨.unilateral, "公共停车场（库）", "擅自", "停用或者改作他用"⟩
theorem rule_3448b42a8954_27 (e : Evidence) :
    review check_3448b42a8954_27 e = .conflict ↔ conflictFacts check_3448b42a8954_27 e :=
  conflict_iff check_3448b42a8954_27 e
example : tests check_3448b42a8954_27 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第四十三条（节选）　大中城市中心城区内道路，禁止拖拉机、低速载货汽车、三轮汽车通行；
直接禁止行为
-/
def check_3448b42a8954_43 : Rule := ⟨.direct, "大中城市中心城区内道路，", "", "拖拉机、低速载货汽车、三轮汽车通行"⟩
theorem rule_3448b42a8954_43 (e : Evidence) :
    review check_3448b42a8954_43 e = .conflict ↔ conflictFacts check_3448b42a8954_43 e :=
  conflict_iff check_3448b42a8954_43 e
example : tests check_3448b42a8954_43 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第五十一条（节选）　禁止任何单位和个人在高速公路上从事经营性活动和影响道路交通安全的活动。
直接禁止行为
-/
def check_3448b42a8954_51 : Rule := ⟨.direct, "", "", "任何单位和个人在高速公路上从事经营性活动和影响道路交通安全的活动"⟩
theorem rule_3448b42a8954_51 (e : Evidence) :
    review check_3448b42a8954_51 e = .conflict ↔ conflictFacts check_3448b42a8954_51 e :=
  conflict_iff check_3448b42a8954_51 e
example : tests check_3448b42a8954_51 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第八条（节选）　禁止转让、出租、伪造、涂改道路运输证件或者标志、标识。
直接禁止行为
-/
def check_6110da471c08_8 : Rule := ⟨.direct, "", "", "转让、出租、伪造、涂改道路运输证件或者标志、标识"⟩
theorem rule_6110da471c08_8 (e : Evidence) :
    review check_6110da471c08_8 e = .conflict ↔ conflictFacts check_6110da471c08_8 e :=
  conflict_iff check_6110da471c08_8 e
example : tests check_6110da471c08_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第十二条（节选）　租赁车辆不得擅自用于从事经营性客货运输。
擅自行为限制
-/
def check_6110da471c08_12 : Rule := ⟨.unilateral, "租赁车辆", "擅自", "用于从事经营性客货运输"⟩
theorem rule_6110da471c08_12 (e : Evidence) :
    review check_6110da471c08_12 e = .conflict ↔ conflictFacts check_6110da471c08_12 e :=
  conflict_iff check_6110da471c08_12 e
example : tests check_6110da471c08_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第三十三条（节选）　达不到二级以上标准的教练车不得继续从事教学活动。
直接禁止行为
-/
def check_6110da471c08_33 : Rule := ⟨.direct, "达不到二级以上标准的教练车", "", "继续从事教学活动"⟩
theorem rule_6110da471c08_33 (e : Evidence) :
    review check_6110da471c08_33 e = .conflict ↔ conflictFacts check_6110da471c08_33 e :=
  conflict_iff check_6110da471c08_33 e
example : tests check_6110da471c08_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第三十四条（节选）　道路运输站（场）经营者未经批准不得改变站（场）用途和服务功能。
须事先取得批准
-/
def check_6110da471c08_34 : Rule := ⟨.prior .approval, "道路运输站（场）经营者未经批准", "未经批准", "改变站（场）用途和服务功能"⟩
theorem rule_6110da471c08_34 (e : Evidence) :
    review check_6110da471c08_34 e = .conflict ↔ conflictFacts check_6110da471c08_34 e :=
  conflict_iff check_6110da471c08_34 e
example : tests check_6110da471c08_34 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a2164c6df7
原文节选
第四十一条（节选）　未签发维修合格证的机动车不得交付使用。
直接禁止行为
-/
def check_6110da471c08_41 : Rule := ⟨.direct, "未签发维修合格证的机动车", "", "交付使用"⟩
theorem rule_6110da471c08_41 (e : Evidence) :
    review check_6110da471c08_41 e = .conflict ↔ conflictFacts check_6110da471c08_41 e :=
  conflict_iff check_6110da471c08_41 e
example : tests check_6110da471c08_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第十三条（节选）　城市、村镇、旅游度假区等建设不得占用河道、湖泊。
直接禁止行为
-/
def check_2ad8874db37a_13 : Rule := ⟨.direct, "城市、村镇、旅游度假区等建设", "", "占用河道、湖泊"⟩
theorem rule_2ad8874db37a_13 (e : Evidence) :
    review check_2ad8874db37a_13 e = .conflict ↔ conflictFacts check_2ad8874db37a_13 e :=
  conflict_iff check_2ad8874db37a_13 e
example : tests check_2ad8874db37a_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第十一条（节选）　受委托单位在委托范围内征收非税收入，不得再委托其他单位征收非税收入。
直接禁止行为
-/
def check_177328e32259_11 : Rule := ⟨.direct, "受委托单位在委托范围内征收非税收入，", "", "再委托其他单位征收非税收入"⟩
theorem rule_177328e32259_11 (e : Evidence) :
    review check_177328e32259_11 e = .conflict ↔ conflictFacts check_177328e32259_11 e :=
  conflict_iff check_177328e32259_11 e
example : tests check_177328e32259_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第十一条（节选）　新设立的风景名胜区与自然保护区不得重合或者交叉；
直接禁止行为
-/
def check_4527826d65d0_11 : Rule := ⟨.direct, "新设立的风景名胜区与自然保护区", "", "重合或者交叉"⟩
theorem rule_4527826d65d0_11 (e : Evidence) :
    review check_4527826d65d0_11 e = .conflict ↔ conflictFacts check_4527826d65d0_11 e :=
  conflict_iff check_4527826d65d0_11 e
example : tests check_4527826d65d0_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文节选
第十三条（节选）　禁止以破坏性方法开采龙陵黄龙玉资源。
直接禁止行为
-/
def check_abaa2ad4b8a0_13 : Rule := ⟨.direct, "", "", "以破坏性方法开采龙陵黄龙玉资源"⟩
theorem rule_abaa2ad4b8a0_13 (e : Evidence) :
    review check_abaa2ad4b8a0_13 e = .conflict ↔ conflictFacts check_abaa2ad4b8a0_13 e :=
  conflict_iff check_abaa2ad4b8a0_13 e
example : tests check_abaa2ad4b8a0_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
