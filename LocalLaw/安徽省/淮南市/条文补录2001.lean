import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第十六条（节选）　建（构）筑物的容貌应当达到下列要求：（一）造型、色调和风格与周围景观相协调，不得擅自改变原设计色调、风格；（二）外立面保持整洁、完好和安全，并按照有关规定粉刷、修饰和维护；（三）防盗网、遮阳篷、空调设备托架等附属设施，应当符合相关安全标准，不得影响建筑物容貌；（四）顶部、平台、外走廊、外墙等保持整洁，不得堆放（吊挂）杂物、违法搭建附属设施；（五）新建、改建、扩建建（构）筑物，按照设计标准统一设置阳台和窗户的护栏、空调设备托架等设施。
清单义务适用
-/
def check_46977e581c83_16 : Rule := ⟨.duty, "建（构）筑物的容貌应当达到下列要求：", ["造型、色调和风格与周围景观相协调，不得擅自改变原设计色调、风格", "外立面保持整洁、完好和安全，并按照有关规定粉刷、修饰和维护", "防盗网、遮阳篷、空调设备托架等附属设施，应当符合相关安全标准，不得影响建筑物容貌", "顶部、平台、外走廊、外墙等保持整洁，不得堆放（吊挂）杂物、违法搭建附属设施", "新建、改建、扩建建（构）筑物，按照设计标准统一设置阳台和窗户的护栏、空调设备托架等设施"]⟩
theorem rule_46977e581c83_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_46977e581c83_16.items[k]? = some s) (a : eligible e s) :
    review check_46977e581c83_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46977e581c83_16 e k s h a
example : tests check_46977e581c83_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第十七条（节选）　临街商业网点管理应当达到下列要求：（一）开办临街商业网点符合商业网点布局规划；（二）门面和橱窗陈设美观，门店招牌、照明灯光以及遮阳蓬等附属设施设置符合有关规定和技术规范，整洁、完好、有序。
清单义务适用
-/
def check_46977e581c83_17 : Rule := ⟨.duty, "临街商业网点管理应当达到下列要求：", ["开办临街商业网点符合商业网点布局规划", "门面和橱窗陈设美观，门店招牌、照明灯光以及遮阳蓬等附属设施设置符合有关规定和技术规范，整洁、完好、有序"]⟩
theorem rule_46977e581c83_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_46977e581c83_17.items[k]? = some s) (a : eligible e s) :
    review check_46977e581c83_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46977e581c83_17 e k s h a
example : tests check_46977e581c83_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第十九条（节选）　城市道路、桥涵管理应当达到下列要求：（一）路面、桥面保持平坦，附属设施完好、整洁，发生塌陷、损毁等情况及时修复；（二）交通信号灯、交通标志、交通标线、交通技术监控设备、交通护栏、隔离墩等设施的设置，符合国家标准和道路交通安全的相关规定；（三）经批准临时占用或者挖掘城市道路、桥涵的，应当按照批准的地点、面积、用途、期限占用或者挖掘，期满后及时恢复原状。
清单义务适用
-/
def check_46977e581c83_19 : Rule := ⟨.duty, "城市道路、桥涵管理应当达到下列要求：", ["路面、桥面保持平坦，附属设施完好、整洁，发生塌陷、损毁等情况及时修复", "交通信号灯、交通标志、交通标线、交通技术监控设备、交通护栏、隔离墩等设施的设置，符合国家标准和道路交通安全的相关规定", "经批准临时占用或者挖掘城市道路、桥涵的，应当按照批准的地点、面积、用途、期限占用或者挖掘，期满后及时恢复原状"]⟩
theorem rule_46977e581c83_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_46977e581c83_19.items[k]? = some s) (a : eligible e s) :
    review check_46977e581c83_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46977e581c83_19 e k s h a
example : tests check_46977e581c83_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第二十一条（节选）　城市公共排水管理应当达到下列要求：（一）管网设置符合规划，井（沟）盖齐全完好，并符合规范要求；（二）泵站设备完好，运行正常；（三）定期疏浚维护管道，保持畅通，并及时排放污水和雨后积水。
清单义务适用
-/
def check_46977e581c83_21 : Rule := ⟨.duty, "城市公共排水管理应当达到下列要求：", ["管网设置符合规划，井（沟）盖齐全完好，并符合规范要求", "泵站设备完好，运行正常", "定期疏浚维护管道，保持畅通，并及时排放污水和雨后积水"]⟩
theorem rule_46977e581c83_21 (e : Evidence) (k : Nat) (s : String)
    (h : check_46977e581c83_21.items[k]? = some s) (a : eligible e s) :
    review check_46977e581c83_21 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46977e581c83_21 e k s h a
example : tests check_46977e581c83_21 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第二十三条（节选）　路灯照明和景观灯光管理应当达到下列要求：（一）主次干道、街巷路灯照明设施以及功能完好；（二）景观灯光设置符合规划要求，节能环保，防止光污染，开闭时间、开启率、完好率符合相关规定。
清单义务适用
-/
def check_46977e581c83_23 : Rule := ⟨.duty, "路灯照明和景观灯光管理应当达到下列要求：", ["主次干道、街巷路灯照明设施以及功能完好", "景观灯光设置符合规划要求，节能环保，防止光污染，开闭时间、开启率、完好率符合相关规定"]⟩
theorem rule_46977e581c83_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_46977e581c83_23.items[k]? = some s) (a : eligible e s) :
    review check_46977e581c83_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46977e581c83_23 e k s h a
example : tests check_46977e581c83_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第二十四条（节选）　城市户外广告、招牌的设置应当达到下列要求：（一）保护城市传统风貌和格局，与城市建设相协调，符合城市容貌标准和相关技术规范；（二）不得损害建筑物、街景和城市轮廓线的重要特征，不得影响所依附载体的使用功能和安全。
清单义务适用
-/
def check_46977e581c83_24 : Rule := ⟨.duty, "城市户外广告、招牌的设置应当达到下列要求：", ["保护城市传统风貌和格局，与城市建设相协调，符合城市容貌标准和相关技术规范", "不得损害建筑物、街景和城市轮廓线的重要特征，不得影响所依附载体的使用功能和安全"]⟩
theorem rule_46977e581c83_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_46977e581c83_24.items[k]? = some s) (a : eligible e s) :
    review check_46977e581c83_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46977e581c83_24 e k s h a
example : tests check_46977e581c83_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第二十五条（节选）　公共信息标志管理应当达到下列要求：（一）设计、制作和设置符合国家标准和有关规定，中文表述符合国家通用语言文字规范，城市窗口区域、旅游景点、宾馆饭店等涉外场所有规范的外文提示；（二）出现污损、脱落等情况，及时清洗、修复或者更新。
清单义务适用
-/
def check_46977e581c83_25 : Rule := ⟨.duty, "公共信息标志管理应当达到下列要求：", ["设计、制作和设置符合国家标准和有关规定，中文表述符合国家通用语言文字规范，城市窗口区域、旅游景点、宾馆饭店等涉外场所有规范的外文提示", "出现污损、脱落等情况，及时清洗、修复或者更新"]⟩
theorem rule_46977e581c83_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_46977e581c83_25.items[k]? = some s) (a : eligible e s) :
    review check_46977e581c83_25 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46977e581c83_25 e k s h a
example : tests check_46977e581c83_25 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第二十六条（节选）　城市停车设施管理应当达到下列要求：（一）公共停车场的建设符合规划要求；（二）在城市道路范围内划定的临时停车泊位，对行人、车辆通行影响较小；（三）停车指引标志清晰、醒目，收费标准合理、公开；（四）车辆在泊位线内有序停放。
清单义务适用
-/
def check_46977e581c83_26 : Rule := ⟨.duty, "城市停车设施管理应当达到下列要求：", ["公共停车场的建设符合规划要求", "在城市道路范围内划定的临时停车泊位，对行人、车辆通行影响较小", "停车指引标志清晰、醒目，收费标准合理、公开", "车辆在泊位线内有序停放"]⟩
theorem rule_46977e581c83_26 (e : Evidence) (k : Nat) (s : String)
    (h : check_46977e581c83_26.items[k]? = some s) (a : eligible e s) :
    review check_46977e581c83_26 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46977e581c83_26 e k s h a
example : tests check_46977e581c83_26 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第二十七条（节选）　公共客运交通管理应当达到下列要求：（一）运营线路设计符合公共客运交通发展规划，方便出行；（二）站台、站牌、停车保养场按照规划设置，不得擅自改变用途、面积，加强日常管理、养护，做到设施齐全，标志规范，信息准确，养护及时，站区整洁；（三）车辆性能良好，设施齐全，车身内外保持清洁卫生，标识统一规范，尾气排放达标；（四）驾驶员、乘务员操作规范，服务文明。
清单义务适用
-/
def check_46977e581c83_27 : Rule := ⟨.duty, "公共客运交通管理应当达到下列要求：", ["运营线路设计符合公共客运交通发展规划，方便出行", "站台、站牌、停车保养场按照规划设置，不得擅自改变用途、面积，加强日常管理、养护，做到设施齐全，标志规范，信息准确，养护及时，站区整洁", "车辆性能良好，设施齐全，车身内外保持清洁卫生，标识统一规范，尾气排放达标", "驾驶员、乘务员操作规范，服务文明"]⟩
theorem rule_46977e581c83_27 (e : Evidence) (k : Nat) (s : String)
    (h : check_46977e581c83_27.items[k]? = some s) (a : eligible e s) :
    review check_46977e581c83_27 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46977e581c83_27 e k s h a
example : tests check_46977e581c83_27 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第二十八条（节选）　城市园林绿化管理应当达到下列要求：（一）绿化施工、养护、修剪作业产生的垃圾、渣土、枯枝、落叶及时清理，不得就地堆放、焚烧；（二）绿化带、绿地内出现缺株、枯树的，及时进行补植；（三）绿化带、花坛（池）内的泥土土面符合相关绿化施工规范，边缘石外侧面保持完好、整洁。
清单义务适用
-/
def check_46977e581c83_28 : Rule := ⟨.duty, "城市园林绿化管理应当达到下列要求：", ["绿化施工、养护、修剪作业产生的垃圾、渣土、枯枝、落叶及时清理，不得就地堆放、焚烧", "绿化带、绿地内出现缺株、枯树的，及时进行补植", "绿化带、花坛（池）内的泥土土面符合相关绿化施工规范，边缘石外侧面保持完好、整洁"]⟩
theorem rule_46977e581c83_28 (e : Evidence) (k : Nat) (s : String)
    (h : check_46977e581c83_28.items[k]? = some s) (a : eligible e s) :
    review check_46977e581c83_28 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46977e581c83_28 e k s h a
example : tests check_46977e581c83_28 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第三十条（节选）　市容环境卫生责任区管理应当达到下列要求：（一）责任区域、责任单位、责任人明确；（二）责任区内环境卫生保持整洁，环境卫生设施保持完好，无乱搭乱建、乱牵乱挂、乱摆乱卖、乱涂乱画等行为，无擅自占用、迁移环境卫生设施，无散放宠物和家禽、家畜，无暴露垃圾、粪便、污水、杂物；（三）责任区内栽植的花草树木和绿化设施的管理符合规定；（四）责任区内的车辆停放有序。
清单义务适用
-/
def check_46977e581c83_30 : Rule := ⟨.duty, "市容环境卫生责任区管理应当达到下列要求：", ["责任区域、责任单位、责任人明确", "责任区内环境卫生保持整洁，环境卫生设施保持完好，无乱搭乱建、乱牵乱挂、乱摆乱卖、乱涂乱画等行为，无擅自占用、迁移环境卫生设施，无散放宠物和家禽、家畜，无暴露垃圾、粪便、污水、杂物", "责任区内栽植的花草树木和绿化设施的管理符合规定", "责任区内的车辆停放有序"]⟩
theorem rule_46977e581c83_30 (e : Evidence) (k : Nat) (s : String)
    (h : check_46977e581c83_30.items[k]? = some s) (a : eligible e s) :
    review check_46977e581c83_30 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46977e581c83_30 e k s h a
example : tests check_46977e581c83_30 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第三十一条（节选）　窗口区域管理应当达到下列要求：（一）路面整洁，无乱丢垃圾，无占道经营；（二）公共设施齐全、完好、整洁、卫生，公共信息标志设置规范、醒目；（三）合理设置公共厕所，并保持清洁，方便使用；（四）经营秩序良好，服务规范。
清单义务适用
-/
def check_46977e581c83_31 : Rule := ⟨.duty, "窗口区域管理应当达到下列要求：", ["路面整洁，无乱丢垃圾，无占道经营", "公共设施齐全、完好、整洁、卫生，公共信息标志设置规范、醒目", "合理设置公共厕所，并保持清洁，方便使用", "经营秩序良好，服务规范"]⟩
theorem rule_46977e581c83_31 (e : Evidence) (k : Nat) (s : String)
    (h : check_46977e581c83_31.items[k]? = some s) (a : eligible e s) :
    review check_46977e581c83_31 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46977e581c83_31 e k s h a
example : tests check_46977e581c83_31 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第三十二条（节选）　集贸市场的管理应当达到下列要求：（一）集贸市场的设置符合市场布局规划；（二）保持场内环境卫生整洁、设施完好、通道畅通；（三）场内经营者按照核定的经营范围、经营方式，在指定区域经营。
清单义务适用
-/
def check_46977e581c83_32 : Rule := ⟨.duty, "集贸市场的管理应当达到下列要求：", ["集贸市场的设置符合市场布局规划", "保持场内环境卫生整洁、设施完好、通道畅通", "场内经营者按照核定的经营范围、经营方式，在指定区域经营"]⟩
theorem rule_46977e581c83_32 (e : Evidence) (k : Nat) (s : String)
    (h : check_46977e581c83_32.items[k]? = some s) (a : eligible e s) :
    review check_46977e581c83_32 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_46977e581c83_32 e k s h a
example : tests check_46977e581c83_32 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第十一条（节选）　建设单位应当遵守下列扬尘污染防治规定：（一）在施工前向有关部门提交施工工地扬尘污染防治方案；（二）将扬尘污染防治专项费用列入安全文明施工措施费，作为不可竞争费用纳入工程建设成本，并及时足额拨付施工单位；（三）在施工承包合同中明确施工单位的扬尘污染防治责任，督促施工单位落实扬尘污染防治措施。
清单义务适用
-/
def check_a2f3a4273e43_11 : Rule := ⟨.duty, "建设单位应当遵守下列扬尘污染防治规定：", ["在施工前向有关部门提交施工工地扬尘污染防治方案", "将扬尘污染防治专项费用列入安全文明施工措施费，作为不可竞争费用纳入工程建设成本，并及时足额拨付施工单位", "在施工承包合同中明确施工单位的扬尘污染防治责任，督促施工单位落实扬尘污染防治措施"]⟩
theorem rule_a2f3a4273e43_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_a2f3a4273e43_11.items[k]? = some s) (a : eligible e s) :
    review check_a2f3a4273e43_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a2f3a4273e43_11 e k s h a
example : tests check_a2f3a4273e43_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第十五条（节选）　房屋建筑及其附属设施建设工程施工现场除符合本条例第十四条的规定外，还应当符合下列扬尘污染防治要求：（一）建筑施工脚手架外侧设置符合标准的密目式防尘网；（二）从建筑上层清运易起尘物料或者废弃物的，应当采取密闭方式，禁止高空抛洒。
清单义务适用
-/
def check_a2f3a4273e43_15 : Rule := ⟨.duty, "房屋建筑及其附属设施建设工程施工现场除符合本条例第十四条的规定外，还应当符合下列扬尘污染防治要求：", ["建筑施工脚手架外侧设置符合标准的密目式防尘网", "从建筑上层清运易起尘物料或者废弃物的，应当采取密闭方式，禁止高空抛洒"]⟩
theorem rule_a2f3a4273e43_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_a2f3a4273e43_15.items[k]? = some s) (a : eligible e s) :
    review check_a2f3a4273e43_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a2f3a4273e43_15 e k s h a
example : tests check_a2f3a4273e43_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第十六条（节选）　城市道路、公路、桥梁、水工程、地下管线等施工，除符合本条例第十四条的规定外，还应当符合下列扬尘污染防治要求：（一）施工机械在实施路面切割、破碎等作业时，应当采取洒水、喷淋等措施；（二）采取分段开挖、分段回填方式施工的，已回填的沟槽，采取覆盖或者洒水等措施；（三）使用风钻挖掘地面或者清扫施工现场时，应当采取洒水等措施；（四）城市道路或者绿地内各类管线敷设工程完工后，应当及时修复破损路面或者进行绿化。
清单义务适用
-/
def check_a2f3a4273e43_16 : Rule := ⟨.duty, "城市道路、公路、桥梁、水工程、地下管线等施工，除符合本条例第十四条的规定外，还应当符合下列扬尘污染防治要求：", ["施工机械在实施路面切割、破碎等作业时，应当采取洒水、喷淋等措施", "采取分段开挖、分段回填方式施工的，已回填的沟槽，采取覆盖或者洒水等措施", "使用风钻挖掘地面或者清扫施工现场时，应当采取洒水等措施", "城市道路或者绿地内各类管线敷设工程完工后，应当及时修复破损路面或者进行绿化"]⟩
theorem rule_a2f3a4273e43_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_a2f3a4273e43_16.items[k]? = some s) (a : eligible e s) :
    review check_a2f3a4273e43_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a2f3a4273e43_16 e k s h a
example : tests check_a2f3a4273e43_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第十八条（节选）　园林绿化施工除符合本条例第十四条的规定外，还应当符合下列扬尘污染防治要求：（一）栽植行道树所挖树穴超过四十八小时未栽植的，应当对种植土和树穴采取覆盖、洒水等措施；（二）道路中心隔离带、分车带以及路边绿化时，回填土边缘应当低于路沿石；（三）绿化带、行道树下的裸露土地应当进行覆盖或者绿化；（四）绿化作业土壤不得倾倒路面，绿化作业产生的垃圾应当在二十四小时内清运完毕。
清单义务适用
-/
def check_a2f3a4273e43_18 : Rule := ⟨.duty, "园林绿化施工除符合本条例第十四条的规定外，还应当符合下列扬尘污染防治要求：", ["栽植行道树所挖树穴超过四十八小时未栽植的，应当对种植土和树穴采取覆盖、洒水等措施", "道路中心隔离带、分车带以及路边绿化时，回填土边缘应当低于路沿石", "绿化带、行道树下的裸露土地应当进行覆盖或者绿化", "绿化作业土壤不得倾倒路面，绿化作业产生的垃圾应当在二十四小时内清运完毕"]⟩
theorem rule_a2f3a4273e43_18 (e : Evidence) (k : Nat) (s : String)
    (h : check_a2f3a4273e43_18.items[k]? = some s) (a : eligible e s) :
    review check_a2f3a4273e43_18 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a2f3a4273e43_18 e k s h a
example : tests check_a2f3a4273e43_18 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第十九条（节选）　预拌混凝土和砂浆生产企业应当遵守下列扬尘污染防治规定：（一）作业时采取密闭、围挡、洒水、冲洗等措施；（二）运输预拌混凝土和砂浆的罐车上配备使用防滴漏、遗撒装置，保持车体整洁；（三）法律、法规规定的其他措施。
清单义务适用
-/
def check_a2f3a4273e43_19 : Rule := ⟨.duty, "预拌混凝土和砂浆生产企业应当遵守下列扬尘污染防治规定：", ["作业时采取密闭、围挡、洒水、冲洗等措施", "运输预拌混凝土和砂浆的罐车上配备使用防滴漏、遗撒装置，保持车体整洁", "法律、法规规定的其他措施"]⟩
theorem rule_a2f3a4273e43_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_a2f3a4273e43_19.items[k]? = some s) (a : eligible e s) :
    review check_a2f3a4273e43_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a2f3a4273e43_19 e k s h a
example : tests check_a2f3a4273e43_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第二十三条（节选）　矿产资源开采应当符合下列扬尘污染防治要求：（一）露天开采矿产资源，应当采取喷淋、集中开采、运输道路硬化等措施；（二）填埋场和消纳场实施分区作业，并采取有效的扬尘污染防治措施；（三）制定并落实矿山开采生态修复计划，对停用的采矿、取土用地，应当及时回填、绿化，恢复生态环境；（四）法律、法规规定的其他措施。
清单义务适用
-/
def check_a2f3a4273e43_23 : Rule := ⟨.duty, "矿产资源开采应当符合下列扬尘污染防治要求：", ["露天开采矿产资源，应当采取喷淋、集中开采、运输道路硬化等措施", "填埋场和消纳场实施分区作业，并采取有效的扬尘污染防治措施", "制定并落实矿山开采生态修复计划，对停用的采矿、取土用地，应当及时回填、绿化，恢复生态环境", "法律、法规规定的其他措施"]⟩
theorem rule_a2f3a4273e43_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_a2f3a4273e43_23.items[k]? = some s) (a : eligible e s) :
    review check_a2f3a4273e43_23 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a2f3a4273e43_23 e k s h a
example : tests check_a2f3a4273e43_23 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第十一条（节选）　电梯使用单位应当履行下列安全管理义务：（一）建立电梯安全管理制度和安全技术档案；（二）依法办理电梯使用登记、变更登记、注销手续和提出定期检验、检测申请；（三）按照规定设置电梯安全管理机构或者配备电梯安全管理人员；（四）保持电梯紧急报警装置有效应答；（五）在电梯显著位置规范张贴电梯使用标志、安全使用说明、安全注意事项、警示标志等，并保持完好；（六）保持电梯井道、底坑、机房等干燥、无渗漏水，确保电梯安全运行的温度、湿度、照度等环境要求；（七）委托具有相应资质的电梯维护保养单位，对维护保养记录进行签字确认，并将确认资料纳入电梯安全技术档案；（八）电梯出现故障、发生异常情况，或者接到维护保养单位和检验、检测机构安全隐患通知后，应当立即停用电梯，采取围蔽、警示等必要的安全防护措施，及时组织检查修复，并公告停用原因和时间；（九）对电梯使用情况进行日常巡查，引导和监督乘用人正确使用电梯，及时劝阻非正常使用电梯的行为；（十）法律、法规和安全技术规范规定的其他义务。
清单义务适用
-/
def check_36bb9d6bc32e_11 : Rule := ⟨.duty, "电梯使用单位应当履行下列安全管理义务：", ["建立电梯安全管理制度和安全技术档案", "依法办理电梯使用登记、变更登记、注销手续和提出定期检验、检测申请", "按照规定设置电梯安全管理机构或者配备电梯安全管理人员", "保持电梯紧急报警装置有效应答", "在电梯显著位置规范张贴电梯使用标志、安全使用说明、安全注意事项、警示标志等，并保持完好", "保持电梯井道、底坑、机房等干燥、无渗漏水，确保电梯安全运行的温度、湿度、照度等环境要求", "委托具有相应资质的电梯维护保养单位，对维护保养记录进行签字确认，并将确认资料纳入电梯安全技术档案", "电梯出现故障、发生异常情况，或者接到维护保养单位和检验、检测机构安全隐患通知后，应当立即停用电梯，采取围蔽、警示等必要的安全防护措施，及时组织检查修复，并公告停用原因和时间", "对电梯使用情况进行日常巡查，引导和监督乘用人正确使用电梯，及时劝阻非正常使用电梯的行为", "法律、法规和安全技术规范规定的其他义务"]⟩
theorem rule_36bb9d6bc32e_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_36bb9d6bc32e_11.items[k]? = some s) (a : eligible e s) :
    review check_36bb9d6bc32e_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_36bb9d6bc32e_11 e k s h a
example : tests check_36bb9d6bc32e_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
