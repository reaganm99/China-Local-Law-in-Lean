import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第十四条（节选）　个人申请养犬登记的，应当符合下列条件：（一）有本市户籍或者本市居住证；（二）有固定住所并独户居住；（三）具有完全民事行为能力；（四）无因遗弃或者虐待犬只被处罚的记录；（五）三年内无犬只被没收或者被吊销养犬登记证的处罚记录；（六）法律、法规规定的其他条件。
清单义务适用
-/
def check_4fa7f10b09c5_14 : Rule := ⟨.duty, "个人申请养犬登记的，应当符合下列条件：", ["有本市户籍或者本市居住证", "有固定住所并独户居住", "具有完全民事行为能力", "无因遗弃或者虐待犬只被处罚的记录", "三年内无犬只被没收或者被吊销养犬登记证的处罚记录", "法律、法规规定的其他条件"]⟩
theorem rule_4fa7f10b09c5_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_4fa7f10b09c5_14.items[k]? = some s) (a : eligible e s) :
    review check_4fa7f10b09c5_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4fa7f10b09c5_14 e k s h a
example : tests check_4fa7f10b09c5_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第三十六条（节选）　在村庄规划范围内的农村集体土地上，进行乡镇企业、乡村公共设施和公益事业项目建设的，建设单位或者个人在申请办理乡村建设规划许可证时，应当向镇人民政府或者街道办事处提交下列材料：（一）建设项目批准、核准文件；（二）规划建设用地所在的村民委员会同意建设的书面意见，该意见应当经村民会议或者村民代表会议讨论通过；（三）建设工程设计方案；（四）确需占用农用地的，提供农用地转用证明文件；（五）法律、法规规定的其他材料。
清单义务适用
-/
def check_28c886dec12c_36 : Rule := ⟨.duty, "在村庄规划范围内的农村集体土地上，进行乡镇企业、乡村公共设施和公益事业项目建设的，建设单位或者个人在申请办理乡村建设规划许可证时，应当向镇人民政府或者街道办事处提交下列材料：", ["建设项目批准、核准文件", "规划建设用地所在的村民委员会同意建设的书面意见，该意见应当经村民会议或者村民代表会议讨论通过", "建设工程设计方案", "确需占用农用地的，提供农用地转用证明文件", "法律、法规规定的其他材料"]⟩
theorem rule_28c886dec12c_36 (e : Evidence) (k : Nat) (s : String)
    (h : check_28c886dec12c_36.items[k]? = some s) (a : eligible e s) :
    review check_28c886dec12c_36 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_28c886dec12c_36 e k s h a
example : tests check_28c886dec12c_36 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第十六条（节选）　市政公用设施、城市道路、地下管线等工程施工除符合本条例第十四条的规定外，还应当符合下列扬尘污染防治要求：（一）实施路面切割、破碎等作业时，采取洒水、喷淋等防尘措施；（二）采取分段开挖、分段回填的方式施工，回填后的沟槽采取覆盖、洒水等防尘措施；（三）使用风钻挖掘地面和清扫施工现场时，进行洒水防尘；（四）道路路面严重破损的，采取限制载重车辆通行或者限制机动车辆通行速度等防尘措施，并且及时修复破损路面。
清单义务适用
-/
def check_7cea6337b33b_16 : Rule := ⟨.duty, "市政公用设施、城市道路、地下管线等工程施工除符合本条例第十四条的规定外，还应当符合下列扬尘污染防治要求：", ["实施路面切割、破碎等作业时，采取洒水、喷淋等防尘措施", "采取分段开挖、分段回填的方式施工，回填后的沟槽采取覆盖、洒水等防尘措施", "使用风钻挖掘地面和清扫施工现场时，进行洒水防尘", "道路路面严重破损的，采取限制载重车辆通行或者限制机动车辆通行速度等防尘措施，并且及时修复破损路面"]⟩
theorem rule_7cea6337b33b_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_7cea6337b33b_16.items[k]? = some s) (a : eligible e s) :
    review check_7cea6337b33b_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7cea6337b33b_16 e k s h a
example : tests check_7cea6337b33b_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第十九条（节选）　绿化施工和养护作业应当符合下列扬尘污染防治要求：（一）种植土、弃土应当及时清运，不能及时清运的，应当覆盖、洒水防尘；（二）栽植行道树，所挖树穴在四十八小时内不能栽植的，种植土和树穴采取覆盖、洒水等防尘措施；（三）道路中心隔离带、分车带以及路边绿化时，回填土边缘应当低于道牙三至五厘米；（四）绿化带、行道树下的裸露土地应当覆盖或者绿化。
清单义务适用
-/
def check_7cea6337b33b_19 : Rule := ⟨.duty, "绿化施工和养护作业应当符合下列扬尘污染防治要求：", ["种植土、弃土应当及时清运，不能及时清运的，应当覆盖、洒水防尘", "栽植行道树，所挖树穴在四十八小时内不能栽植的，种植土和树穴采取覆盖、洒水等防尘措施", "道路中心隔离带、分车带以及路边绿化时，回填土边缘应当低于道牙三至五厘米", "绿化带、行道树下的裸露土地应当覆盖或者绿化"]⟩
theorem rule_7cea6337b33b_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_7cea6337b33b_19.items[k]? = some s) (a : eligible e s) :
    review check_7cea6337b33b_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7cea6337b33b_19 e k s h a
example : tests check_7cea6337b33b_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第二十条（节选）　城市道路保洁作业，应当符合下列扬尘污染防治要求：（一）气温高于二摄氏度的非雨雪天气，城市主要道路适当增加洒水、喷淋次数；（二）城市主干道路、高架道路实行机械化清扫，其他道路逐步推广；（三）采用人工方式清扫的，采取有效的防尘措施。
清单义务适用
-/
def check_7cea6337b33b_20 : Rule := ⟨.duty, "城市道路保洁作业，应当符合下列扬尘污染防治要求：", ["气温高于二摄氏度的非雨雪天气，城市主要道路适当增加洒水、喷淋次数", "城市主干道路、高架道路实行机械化清扫，其他道路逐步推广", "采用人工方式清扫的，采取有效的防尘措施"]⟩
theorem rule_7cea6337b33b_20 (e : Evidence) (k : Nat) (s : String)
    (h : check_7cea6337b33b_20.items[k]? = some s) (a : eligible e s) :
    review check_7cea6337b33b_20 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7cea6337b33b_20 e k s h a
example : tests check_7cea6337b33b_20 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《盐城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084d8bb260cf4
原文节选
第二十二条（节选）　工程渣土等建筑垃圾、建筑土方的运输应当符合下列扬尘污染防治要求：（一）工程渣土等建筑垃圾、建筑土方运输车辆取得城市管理部门核发的准运手续；（二）工程建设单位、施工单位、运输单位在出土现场和渣土堆放场所配备现场管理设施和人员，负责运输车辆的保洁、装载卸载的验收工作；（三）运输车辆密闭，不得超载，不得散落滴漏，并按照规定路线行驶。
清单义务适用
-/
def check_7cea6337b33b_22 : Rule := ⟨.duty, "工程渣土等建筑垃圾、建筑土方的运输应当符合下列扬尘污染防治要求：", ["工程渣土等建筑垃圾、建筑土方运输车辆取得城市管理部门核发的准运手续", "工程建设单位、施工单位、运输单位在出土现场和渣土堆放场所配备现场管理设施和人员，负责运输车辆的保洁、装载卸载的验收工作", "运输车辆密闭，不得超载，不得散落滴漏，并按照规定路线行驶"]⟩
theorem rule_7cea6337b33b_22 (e : Evidence) (k : Nat) (s : String)
    (h : check_7cea6337b33b_22.items[k]? = some s) (a : eligible e s) :
    review check_7cea6337b33b_22 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_7cea6337b33b_22 e k s h a
example : tests check_7cea6337b33b_22 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
