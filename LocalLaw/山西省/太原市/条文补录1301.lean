import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第九条（节选）　学校向公众开放体育设施不得影响教学。
直接禁止行为
-/
def check_4d6bf2d4a39f_9 : Rule := ⟨.direct, "学校向公众开放体育设施", "", "影响教学"⟩
theorem rule_4d6bf2d4a39f_9 (e : Evidence) :
    review check_4d6bf2d4a39f_9 e = .conflict ↔ conflictFacts check_4d6bf2d4a39f_9 e :=
  conflict_iff check_4d6bf2d4a39f_9 e
example : tests check_4d6bf2d4a39f_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128757c083363
原文节选
第十条（节选）　依照法定程序审批的公共体育设施建设预留地，任何单位和个人不得侵占或者改变其用途。
直接禁止行为
-/
def check_4d6bf2d4a39f_10 : Rule := ⟨.direct, "依照法定程序审批的公共体育设施建设预留地，任何单位和个人", "", "侵占或者改变其用途"⟩
theorem rule_4d6bf2d4a39f_10 (e : Evidence) :
    review check_4d6bf2d4a39f_10 e = .conflict ↔ conflictFacts check_4d6bf2d4a39f_10 e :=
  conflict_iff check_4d6bf2d4a39f_10 e
example : tests check_4d6bf2d4a39f_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第十一条（节选）　学校用于教学的校舍、场地和设备不得出租、出让作非教学使用。
直接禁止行为
-/
def check_4a7065597de8_11 : Rule := ⟨.direct, "学校用于教学的校舍、场地和设备", "", "出租、出让作非教学使用"⟩
theorem rule_4a7065597de8_11 (e : Evidence) :
    review check_4a7065597de8_11 e = .conflict ↔ conflictFacts check_4a7065597de8_11 e :=
  conflict_iff check_4a7065597de8_11 e
example : tests check_4a7065597de8_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第十三条（节选）　禁止中小学生吸烟。
直接禁止行为
-/
def check_4a7065597de8_13 : Rule := ⟨.direct, "", "", "中小学生吸烟"⟩
theorem rule_4a7065597de8_13 (e : Evidence) :
    review check_4a7065597de8_13 e = .conflict ↔ conflictFacts check_4a7065597de8_13 e :=
  conflict_iff check_4a7065597de8_13 e
example : tests check_4a7065597de8_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第二十二条（节选）　学校门前不得批设集贸市场。
直接禁止行为
-/
def check_4a7065597de8_22 : Rule := ⟨.direct, "学校门前", "", "批设集贸市场"⟩
theorem rule_4a7065597de8_22 (e : Evidence) :
    review check_4a7065597de8_22 e = .conflict ↔ conflictFacts check_4a7065597de8_22 e :=
  conflict_iff check_4a7065597de8_22 e
example : tests check_4a7065597de8_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第二十四条（节选）　对无法以人力再造和无法再生的自然景观或者具有特殊历史文化价值的人文景观，不得改变原有风貌和格局。
直接禁止行为
-/
def check_22daefde6d10_24 : Rule := ⟨.direct, "对无法以人力再造和无法再生的自然景观或者具有特殊历史文化价值的人文景观，", "", "改变原有风貌和格局"⟩
theorem rule_22daefde6d10_24 (e : Evidence) :
    review check_22daefde6d10_24 e = .conflict ↔ conflictFacts check_22daefde6d10_24 e :=
  conflict_iff check_22daefde6d10_24 e
example : tests check_22daefde6d10_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第十条（节选）　不得排放、倾倒工业废水、生活污水和工业废渣、城镇垃圾、其他废弃物；
直接禁止行为
-/
def check_d37420083469_10 : Rule := ⟨.direct, "", "", "排放、倾倒工业废水、生活污水和工业废渣、城镇垃圾、其他废弃物"⟩
theorem rule_d37420083469_10 (e : Evidence) :
    review check_d37420083469_10 e = .conflict ↔ conflictFacts check_d37420083469_10 e :=
  conflict_iff check_d37420083469_10 e
example : tests check_d37420083469_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第十七条（节选）　在二级保护区、三级保护区内，不得在奥陶系区域水位以下进行疏干采矿。
直接禁止行为
-/
def check_d37420083469_17 : Rule := ⟨.direct, "在二级保护区、三级保护区内，", "", "在奥陶系区域水位以下进行疏干采矿"⟩
theorem rule_d37420083469_17 (e : Evidence) :
    review check_d37420083469_17 e = .conflict ↔ conflictFacts check_d37420083469_17 e :=
  conflict_iff check_d37420083469_17 e
example : tests check_d37420083469_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市兰村泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a0a7c81555
原文节选
第二十条（节选）　任何单位或者个人不得私自转让取水权；
直接禁止行为
-/
def check_d37420083469_20 : Rule := ⟨.direct, "任何单位或者个人", "", "私自转让取水权"⟩
theorem rule_d37420083469_20 (e : Evidence) :
    review check_d37420083469_20 e = .conflict ↔ conflictFacts check_d37420083469_20 e :=
  conflict_iff check_d37420083469_20 e
example : tests check_d37420083469_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第二十六条（节选）　禁止在楼道、通道、公寓、集体宿舍等公共空间饲养犬只。
直接禁止行为
-/
def check_8d9d6755b5dc_26 : Rule := ⟨.direct, "", "", "在楼道、通道、公寓、集体宿舍等公共空间饲养犬只"⟩
theorem rule_8d9d6755b5dc_26 (e : Evidence) :
    review check_8d9d6755b5dc_26 e = .conflict ↔ conflictFacts check_8d9d6755b5dc_26 e :=
  conflict_iff check_8d9d6755b5dc_26 e
example : tests check_8d9d6755b5dc_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第十二条（节选）　养老机构建设用地，非经法定程序不得改变用途。
直接禁止行为
-/
def check_b05487710c02_12 : Rule := ⟨.direct, "养老机构建设用地，非经法定程序", "", "改变用途"⟩
theorem rule_b05487710c02_12 (e : Evidence) :
    review check_b05487710c02_12 e = .conflict ↔ conflictFacts check_b05487710c02_12 e :=
  conflict_iff check_b05487710c02_12 e
example : tests check_b05487710c02_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市农业资源综合管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812e0585369
原文节选
第十二条（节选）　禁止对农业资源进行过度或者掠夺式开发。
直接禁止行为
-/
def check_6b77e4da44fc_12 : Rule := ⟨.direct, "", "", "对农业资源进行过度或者掠夺式开发"⟩
theorem rule_6b77e4da44fc_12 (e : Evidence) :
    review check_6b77e4da44fc_12 e = .conflict ↔ conflictFacts check_6b77e4da44fc_12 e :=
  conflict_iff check_6b77e4da44fc_12 e
example : tests check_6b77e4da44fc_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第四十四条（节选）　禁止将非法建筑、不符合安全性能要求的房屋用于经营活动。
直接禁止行为
-/
def check_76cfd516c917_44 : Rule := ⟨.direct, "", "", "将非法建筑、不符合安全性能要求的房屋用于经营活动"⟩
theorem rule_76cfd516c917_44 (e : Evidence) :
    review check_76cfd516c917_44 e = .conflict ↔ conflictFacts check_76cfd516c917_44 e :=
  conflict_iff check_76cfd516c917_44 e
example : tests check_76cfd516c917_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第九条（节选）　未经登记，不得以农民专业合作社名义从事生产经营活动。
须事先办理手续
-/
def check_e843eefbe43f_9 : Rule := ⟨.prior .procedure, "未经登记，", "未经登记", "以农民专业合作社名义从事生产经营活动"⟩
theorem rule_e843eefbe43f_9 (e : Evidence) :
    review check_e843eefbe43f_9 e = .conflict ↔ conflictFacts check_e843eefbe43f_9 e :=
  conflict_iff check_e843eefbe43f_9 e
example : tests check_e843eefbe43f_9 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第三十五条（节选）　任何单位和个人不得强迫农民建立、加入或者退出农民专业合作社；
直接禁止行为
-/
def check_e843eefbe43f_35 : Rule := ⟨.direct, "任何单位和个人", "", "强迫农民建立、加入或者退出农民专业合作社"⟩
theorem rule_e843eefbe43f_35 (e : Evidence) :
    review check_e843eefbe43f_35 e = .conflict ↔ conflictFacts check_e843eefbe43f_35 e :=
  conflict_iff check_e843eefbe43f_35 e
example : tests check_e843eefbe43f_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第三条（节选）　在本市城市规划区域内禁止生产、销售、使用粘土砖。
直接禁止行为
-/
def check_fa05841297a5_3 : Rule := ⟨.direct, "在本市城市规划区域内", "", "生产、销售、使用粘土砖"⟩
theorem rule_fa05841297a5_3 (e : Evidence) :
    review check_fa05841297a5_3 e = .conflict ↔ conflictFacts check_fa05841297a5_3 e :=
  conflict_iff check_fa05841297a5_3 e
example : tests check_fa05841297a5_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第十一条（节选）　禁止生产没有产品标准或者达不到产品标准的新型墙体材料。
直接禁止行为
-/
def check_fa05841297a5_11 : Rule := ⟨.direct, "", "", "生产没有产品标准或者达不到产品标准的新型墙体材料"⟩
theorem rule_fa05841297a5_11 (e : Evidence) :
    review check_fa05841297a5_11 e = .conflict ↔ conflictFacts check_fa05841297a5_11 e :=
  conflict_iff check_fa05841297a5_11 e
example : tests check_fa05841297a5_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第十四条（节选）　禁止对现有粘土砖生产企业进行扩建。
直接禁止行为
-/
def check_fa05841297a5_14 : Rule := ⟨.direct, "", "", "对现有粘土砖生产企业进行扩建"⟩
theorem rule_fa05841297a5_14 (e : Evidence) :
    review check_fa05841297a5_14 e = .conflict ↔ conflictFacts check_fa05841297a5_14 e :=
  conflict_iff check_fa05841297a5_14 e
example : tests check_fa05841297a5_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177fb27b7901204
原文节选
第二十一条（节选）　建设单位不得要求设计单位、施工单位在设计、采购、施工中使用粘土砖。
直接禁止行为
-/
def check_fa05841297a5_21 : Rule := ⟨.direct, "建设单位", "", "要求设计单位、施工单位在设计、采购、施工中使用粘土砖"⟩
theorem rule_fa05841297a5_21 (e : Evidence) :
    review check_fa05841297a5_21 e = .conflict ↔ conflictFacts check_fa05841297a5_21 e :=
  conflict_iff check_fa05841297a5_21 e
example : tests check_fa05841297a5_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第二十条（节选）　古树名木保护范围内不得进行与古树名木保护无关的项目建设。
直接禁止行为
-/
def check_0b4e1c458090_20 : Rule := ⟨.direct, "古树名木保护范围内", "", "进行与古树名木保护无关的项目建设"⟩
theorem rule_0b4e1c458090_20 (e : Evidence) :
    review check_0b4e1c458090_20 e = .conflict ↔ conflictFacts check_0b4e1c458090_20 e :=
  conflict_iff check_0b4e1c458090_20 e
example : tests check_0b4e1c458090_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第十四条（节选）　按城市规划配套建设的商业网点不得擅自拆除和改变用途。
擅自行为限制
-/
def check_8a78364c442b_14 : Rule := ⟨.unilateral, "按城市规划配套建设的商业网点", "擅自", "拆除和改变用途"⟩
theorem rule_8a78364c442b_14 (e : Evidence) :
    review check_8a78364c442b_14 e = .conflict ↔ conflictFacts check_8a78364c442b_14 e :=
  conflict_iff check_8a78364c442b_14 e
example : tests check_8a78364c442b_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第十六条（节选）　在居民住宅楼底层或者与之相邻的商业网点内以及学校、机关等附近的商业网点内，不得从事影响居民生活、污染环境和影响学校教学、机关工作的经营活动。
直接禁止行为
-/
def check_8a78364c442b_16 : Rule := ⟨.direct, "在居民住宅楼底层或者与之相邻的商业网点内以及学校、机关等附近的商业网点内，", "", "从事影响居民生活、污染环境和影响学校教学、机关工作的经营活动"⟩
theorem rule_8a78364c442b_16 (e : Evidence) :
    review check_8a78364c442b_16 e = .conflict ↔ conflictFacts check_8a78364c442b_16 e :=
  conflict_iff check_8a78364c442b_16 e
example : tests check_8a78364c442b_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第八条（节选）　在饮用水水源保护区内，禁止一切污染水质的活动。
直接禁止行为
-/
def check_ab59f7882512_8 : Rule := ⟨.direct, "在饮用水水源保护区内，", "", "一切污染水质的活动"⟩
theorem rule_ab59f7882512_8 (e : Evidence) :
    review check_ab59f7882512_8 e = .conflict ↔ conflictFacts check_ab59f7882512_8 e :=
  conflict_iff check_ab59f7882512_8 e
example : tests check_ab59f7882512_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第十四条（节选）　禁止无证或者超越资质证书规定的经营范围承担城市供水工程的设计、施工和监理业务。
直接禁止行为
-/
def check_ab59f7882512_14 : Rule := ⟨.direct, "", "", "无证或者超越资质证书规定的经营范围承担城市供水工程的设计、施工和监理业务"⟩
theorem rule_ab59f7882512_14 (e : Evidence) :
    review check_ab59f7882512_14 e = .conflict ↔ conflictFacts check_ab59f7882512_14 e :=
  conflict_iff check_ab59f7882512_14 e
example : tests check_ab59f7882512_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第三十三条（节选）　禁止在城市公共供水管道上直接装泵抽水。
直接禁止行为
-/
def check_ab59f7882512_33 : Rule := ⟨.direct, "", "", "在城市公共供水管道上直接装泵抽水"⟩
theorem rule_ab59f7882512_33 (e : Evidence) :
    review check_ab59f7882512_33 e = .conflict ↔ conflictFacts check_ab59f7882512_33 e :=
  conflict_iff check_ab59f7882512_33 e
example : tests check_ab59f7882512_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第七条（节选）　配套建设的供热设施用地或者预留的供热设施建设用地，任何单位和个人不得擅自占用或者改变用途。
擅自行为限制
-/
def check_0d7fe684ef23_7 : Rule := ⟨.unilateral, "配套建设的供热设施用地或者预留的供热设施建设用地，任何单位和个人", "擅自", "占用或者改变用途"⟩
theorem rule_0d7fe684ef23_7 (e : Evidence) :
    review check_0d7fe684ef23_7 e = .conflict ↔ conflictFacts check_0d7fe684ef23_7 e :=
  conflict_iff check_0d7fe684ef23_7 e
example : tests check_0d7fe684ef23_7 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e3462fef
原文节选
第十八条（节选）　供热单位未经供热行政主管部门批准不得停业、歇业。
须事先取得批准
-/
def check_0d7fe684ef23_18 : Rule := ⟨.prior .approval, "供热单位未经供热行政主管部门批准", "未经供热行政主管部门批准", "停业、歇业"⟩
theorem rule_0d7fe684ef23_18 (e : Evidence) :
    review check_0d7fe684ef23_18 e = .conflict ↔ conflictFacts check_0d7fe684ef23_18 e :=
  conflict_iff check_0d7fe684ef23_18 e
example : tests check_0d7fe684ef23_18 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第十六条（节选）　禁止城市污水管道和大气降水管道混接。
直接禁止行为
-/
def check_67c417e9b154_16 : Rule := ⟨.direct, "", "", "城市污水管道和大气降水管道混接"⟩
theorem rule_67c417e9b154_16 (e : Evidence) :
    review check_67c417e9b154_16 e = .conflict ↔ conflictFacts check_67c417e9b154_16 e :=
  conflict_iff check_67c417e9b154_16 e
example : tests check_67c417e9b154_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第二十六条（节选）　再生水用户不得擅自改变合同约定的再生水用途。
擅自行为限制
-/
def check_67c417e9b154_26 : Rule := ⟨.unilateral, "再生水用户", "擅自", "改变合同约定的再生水用途"⟩
theorem rule_67c417e9b154_26 (e : Evidence) :
    review check_67c417e9b154_26 e = .conflict ↔ conflictFacts check_67c417e9b154_26 e :=
  conflict_iff check_67c417e9b154_26 e
example : tests check_67c417e9b154_26 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第四十二条（节选）　市城市排水主管部门依法实施监督检查，有关单位和个人不得拒绝或者阻挠。
直接禁止行为
-/
def check_67c417e9b154_42 : Rule := ⟨.direct, "市城市排水主管部门依法实施监督检查，有关单位和个人", "", "拒绝或者阻挠"⟩
theorem rule_67c417e9b154_42 (e : Evidence) :
    review check_67c417e9b154_42 e = .conflict ↔ conflictFacts check_67c417e9b154_42 e :=
  conflict_iff check_67c417e9b154_42 e
example : tests check_67c417e9b154_42 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第九条（节选）　不得销售和使用国家、省、市明令淘汰的用水设备和器具。
直接禁止行为
-/
def check_eb9b05a7743c_9 : Rule := ⟨.direct, "", "", "销售和使用国家、省、市明令淘汰的用水设备和器具"⟩
theorem rule_eb9b05a7743c_9 (e : Evidence) :
    review check_eb9b05a7743c_9 e = .conflict ↔ conflictFacts check_eb9b05a7743c_9 e :=
  conflict_iff check_eb9b05a7743c_9 e
example : tests check_eb9b05a7743c_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第二十八条（节选）　未编制建设规划的村庄不得申请建设用地。
直接禁止行为
-/
def check_177735afc76c_28 : Rule := ⟨.direct, "未编制建设规划的村庄", "", "申请建设用地"⟩
theorem rule_177735afc76c_28 (e : Evidence) :
    review check_177735afc76c_28 e = .conflict ↔ conflictFacts check_177735afc76c_28 e :=
  conflict_iff check_177735afc76c_28 e
example : tests check_177735afc76c_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第十四条（节选）　大气污染防治专项资金实行专款专用，禁止随意改变专项资金支出用途和截留、挤占、挪用专项资金。
直接禁止行为
-/
def check_a835eea91058_14 : Rule := ⟨.direct, "大气污染防治专项资金实行专款专用，", "", "随意改变专项资金支出用途和截留、挤占、挪用专项资金"⟩
theorem rule_a835eea91058_14 (e : Evidence) :
    review check_a835eea91058_14 e = .conflict ↔ conflictFacts check_a835eea91058_14 e :=
  conflict_iff check_a835eea91058_14 e
example : tests check_a835eea91058_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第二十四条（节选）　禁止在人口集中地区、机场周围、交通干线附近以及国家、省划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质。
直接禁止行为
-/
def check_a835eea91058_24 : Rule := ⟨.direct, "", "", "在人口集中地区、机场周围、交通干线附近以及国家、省划定的其他区域和规定的时段露天焚烧秸秆、落叶等产生烟尘污染的物质"⟩
theorem rule_a835eea91058_24 (e : Evidence) :
    review check_a835eea91058_24 e = .conflict ↔ conflictFacts check_a835eea91058_24 e :=
  conflict_iff check_a835eea91058_24 e
example : tests check_a835eea91058_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第九条（节选）　禁止盗伐、滥伐天然林。
直接禁止行为
-/
def check_66330a78c297_9 : Rule := ⟨.direct, "", "", "盗伐、滥伐天然林"⟩
theorem rule_66330a78c297_9 (e : Evidence) :
    review check_66330a78c297_9 e = .conflict ↔ conflictFacts check_66330a78c297_9 e :=
  conflict_iff check_66330a78c297_9 e
example : tests check_66330a78c297_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第十七条（节选）　禁止擅自移动或者毁坏天然林保护标志。
擅自行为限制
-/
def check_66330a78c297_17 : Rule := ⟨.unilateral, "", "擅自", "移动或者毁坏天然林保护标志"⟩
theorem rule_66330a78c297_17 (e : Evidence) :
    review check_66330a78c297_17 e = .conflict ↔ conflictFacts check_66330a78c297_17 e :=
  conflict_iff check_66330a78c297_17 e
example : tests check_66330a78c297_17 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第二十一条（节选）　在天然林林区内不得设置木材交易市场和木材加工场所。
直接禁止行为
-/
def check_66330a78c297_21 : Rule := ⟨.direct, "在天然林林区内", "", "设置木材交易市场和木材加工场所"⟩
theorem rule_66330a78c297_21 (e : Evidence) :
    review check_66330a78c297_21 e = .conflict ↔ conflictFacts check_66330a78c297_21 e :=
  conflict_iff check_66330a78c297_21 e
example : tests check_66330a78c297_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第十三条（节选）　任何单位和个人，不得改变其用途。
直接禁止行为
-/
def check_b700a3725558_13 : Rule := ⟨.direct, "任何单位和个人，", "", "改变其用途"⟩
theorem rule_b700a3725558_13 (e : Evidence) :
    review check_b700a3725558_13 e = .conflict ↔ conflictFacts check_b700a3725558_13 e :=
  conflict_iff check_b700a3725558_13 e
example : tests check_b700a3725558_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第三十四条（节选）　凡为学龄前儿童提供的广播、电影电视节目、图书报刊、音像制品、游戏软件以及教具和玩具等，不得危害学龄前儿童的身心健康。
直接禁止行为
-/
def check_b700a3725558_34 : Rule := ⟨.direct, "凡为学龄前儿童提供的广播、电影电视节目、图书报刊、音像制品、游戏软件以及教具和玩具等，", "", "危害学龄前儿童的身心健康"⟩
theorem rule_b700a3725558_34 (e : Evidence) :
    review check_b700a3725558_34 e = .conflict ↔ conflictFacts check_b700a3725558_34 e :=
  conflict_iff check_b700a3725558_34 e
example : tests check_b700a3725558_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第三十条（节选）　已建成投入使用的客运出租汽车停车场、站、专用候客区和临时停靠站点，不得擅自撤销或者改变用途。
擅自行为限制
-/
def check_3d90e3285a65_30 : Rule := ⟨.unilateral, "已建成投入使用的客运出租汽车停车场、站、专用候客区和临时停靠站点，", "擅自", "撤销或者改变用途"⟩
theorem rule_3d90e3285a65_30 (e : Evidence) :
    review check_3d90e3285a65_30 e = .conflict ↔ conflictFacts check_3d90e3285a65_30 e :=
  conflict_iff check_3d90e3285a65_30 e
example : tests check_3d90e3285a65_30 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第二十条（节选）　景区内不得建设工矿企业、大型仓储设施等与景区环境不协调的项目。
直接禁止行为
-/
def check_bf479d4cf2c6_20 : Rule := ⟨.direct, "景区内", "", "建设工矿企业、大型仓储设施等与景区环境不协调的项目"⟩
theorem rule_bf479d4cf2c6_20 (e : Evidence) :
    review check_bf479d4cf2c6_20 e = .conflict ↔ conflictFacts check_bf479d4cf2c6_20 e :=
  conflict_iff check_bf479d4cf2c6_20 e
example : tests check_bf479d4cf2c6_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第十六条（节选）　政府划定的主要街道两侧建筑物的屋顶、阳台、窗外和外走廊，不得堆放、吊挂有碍观瞻的物品。
直接禁止行为
-/
def check_978e1ca95937_16 : Rule := ⟨.direct, "政府划定的主要街道两侧建筑物的屋顶、阳台、窗外和外走廊，", "", "堆放、吊挂有碍观瞻的物品"⟩
theorem rule_978e1ca95937_16 (e : Evidence) :
    review check_978e1ca95937_16 e = .conflict ↔ conflictFacts check_978e1ca95937_16 e :=
  conflict_iff check_978e1ca95937_16 e
example : tests check_978e1ca95937_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第十八条（节选）　临街建筑以及单位、居民院落的垃圾和污水排放口不得朝向道路。
直接禁止行为
-/
def check_978e1ca95937_18 : Rule := ⟨.direct, "临街建筑以及单位、居民院落的垃圾和污水排放口", "", "朝向道路"⟩
theorem rule_978e1ca95937_18 (e : Evidence) :
    review check_978e1ca95937_18 e = .conflict ↔ conflictFacts check_978e1ca95937_18 e :=
  conflict_iff check_978e1ca95937_18 e
example : tests check_978e1ca95937_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第二十五条（节选）　施工车辆不得带泥土上路污染路面。
直接禁止行为
-/
def check_978e1ca95937_25 : Rule := ⟨.direct, "施工车辆", "", "带泥土上路污染路面"⟩
theorem rule_978e1ca95937_25 (e : Evidence) :
    review check_978e1ca95937_25 e = .conflict ↔ conflictFacts check_978e1ca95937_25 e :=
  conflict_iff check_978e1ca95937_25 e
example : tests check_978e1ca95937_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第二十八条（节选）　禁止占用道路或者公共场地经营机动车辆维修、装潢和清洗业务。
直接禁止行为
-/
def check_978e1ca95937_28 : Rule := ⟨.direct, "", "", "占用道路或者公共场地经营机动车辆维修、装潢和清洗业务"⟩
theorem rule_978e1ca95937_28 (e : Evidence) :
    review check_978e1ca95937_28 e = .conflict ↔ conflictFacts check_978e1ca95937_28 e :=
  conflict_iff check_978e1ca95937_28 e
example : tests check_978e1ca95937_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第三十二条（节选）　火车和汽（电）车上的垃圾和粪便不得抛撒或者清扫在道路和公共场所。
直接禁止行为
-/
def check_978e1ca95937_32 : Rule := ⟨.direct, "火车和汽（电）车上的垃圾和粪便", "", "抛撒或者清扫在道路和公共场所"⟩
theorem rule_978e1ca95937_32 (e : Evidence) :
    review check_978e1ca95937_32 e = .conflict ↔ conflictFacts check_978e1ca95937_32 e :=
  conflict_iff check_978e1ca95937_32 e
example : tests check_978e1ca95937_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第三十四条（节选）　禁止在垃圾桶、垃圾收集站和垃圾处置场内捡拾垃圾。
直接禁止行为
-/
def check_978e1ca95937_34 : Rule := ⟨.direct, "", "", "在垃圾桶、垃圾收集站和垃圾处置场内捡拾垃圾"⟩
theorem rule_978e1ca95937_34 (e : Evidence) :
    review check_978e1ca95937_34 e = .conflict ↔ conflictFacts check_978e1ca95937_34 e :=
  conflict_iff check_978e1ca95937_34 e
example : tests check_978e1ca95937_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第九条（节选）　各停车场在有空位的情况下不得拒绝军车停放。
直接禁止行为
-/
def check_7eeae4dcf4f9_9 : Rule := ⟨.direct, "各停车场在有空位的情况下", "", "拒绝军车停放"⟩
theorem rule_7eeae4dcf4f9_9 (e : Evidence) :
    review check_7eeae4dcf4f9_9 e = .conflict ↔ conflictFacts check_7eeae4dcf4f9_9 e :=
  conflict_iff check_7eeae4dcf4f9_9 e
example : tests check_7eeae4dcf4f9_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市文物保护和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
原文节选
第十四条（节选）　在文物保护单位的建设控制地带内进行建设工程，不得破坏文物保护单位的历史风貌；
直接禁止行为
-/
def check_b305528cc6c1_14 : Rule := ⟨.direct, "在文物保护单位的建设控制地带内进行建设工程，", "", "破坏文物保护单位的历史风貌"⟩
theorem rule_b305528cc6c1_14 (e : Evidence) :
    review check_b305528cc6c1_14 e = .conflict ↔ conflictFacts check_b305528cc6c1_14 e :=
  conflict_iff check_b305528cc6c1_14 e
example : tests check_b305528cc6c1_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
原文节选
第十四条（节选）　在晋祠重点保护区内，不得建造影响晋祠文物保护的建筑物、构筑物；
直接禁止行为
-/
def check_b1be7eda5f05_14 : Rule := ⟨.direct, "在晋祠重点保护区内，", "", "建造影响晋祠文物保护的建筑物、构筑物"⟩
theorem rule_b1be7eda5f05_14 (e : Evidence) :
    review check_b1be7eda5f05_14 e = .conflict ↔ conflictFacts check_b1be7eda5f05_14 e :=
  conflict_iff check_b1be7eda5f05_14 e
example : tests check_b1be7eda5f05_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
原文节选
第十八条（节选）　禁止在悬瓮山修建坟墓、祭奠烧纸。
直接禁止行为
-/
def check_b1be7eda5f05_18 : Rule := ⟨.direct, "", "", "在悬瓮山修建坟墓、祭奠烧纸"⟩
theorem rule_b1be7eda5f05_18 (e : Evidence) :
    review check_b1be7eda5f05_18 e = .conflict ↔ conflictFacts check_b1be7eda5f05_18 e :=
  conflict_iff check_b1be7eda5f05_18 e
example : tests check_b1be7eda5f05_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第九条（节选）　不得建设高耗水项目；
直接禁止行为
-/
def check_5289593fbb88_9 : Rule := ⟨.direct, "", "", "建设高耗水项目"⟩
theorem rule_5289593fbb88_9 (e : Evidence) :
    review check_5289593fbb88_9 e = .conflict ↔ conflictFacts check_5289593fbb88_9 e :=
  conflict_iff check_5289593fbb88_9 e
example : tests check_5289593fbb88_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第十条（节选）　不得新建、改建、扩建可能造成地下水污染的建设项目；
直接禁止行为
-/
def check_5289593fbb88_10 : Rule := ⟨.direct, "", "", "新建、改建、扩建可能造成地下水污染的建设项目"⟩
theorem rule_5289593fbb88_10 (e : Evidence) :
    review check_5289593fbb88_10 e = .conflict ↔ conflictFacts check_5289593fbb88_10 e :=
  conflict_iff check_5289593fbb88_10 e
example : tests check_5289593fbb88_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第十六条（节选）　不得在晋祠泉域水资源保护区各类矿井坑道内开凿水井；
直接禁止行为
-/
def check_5289593fbb88_16 : Rule := ⟨.direct, "", "", "在晋祠泉域水资源保护区各类矿井坑道内开凿水井"⟩
theorem rule_5289593fbb88_16 (e : Evidence) :
    review check_5289593fbb88_16 e = .conflict ↔ conflictFacts check_5289593fbb88_16 e :=
  conflict_iff check_5289593fbb88_16 e
example : tests check_5289593fbb88_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第二十一条（节选）　任何单位或者个人不得私自转让取水权；
直接禁止行为
-/
def check_5289593fbb88_21 : Rule := ⟨.direct, "任何单位或者个人", "", "私自转让取水权"⟩
theorem rule_5289593fbb88_21 (e : Evidence) :
    review check_5289593fbb88_21 e = .conflict ↔ conflictFacts check_5289593fbb88_21 e :=
  conflict_iff check_5289593fbb88_21 e
example : tests check_5289593fbb88_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第十二条（节选）　在晋阳古城遗址保护范围内，不得擅自修建道路；
擅自行为限制
-/
def check_ce1786100d58_12 : Rule := ⟨.unilateral, "在晋阳古城遗址保护范围内，", "擅自", "修建道路"⟩
theorem rule_ce1786100d58_12 (e : Evidence) :
    review check_ce1786100d58_12 e = .conflict ↔ conflictFacts check_ce1786100d58_12 e :=
  conflict_iff check_ce1786100d58_12 e
example : tests check_ce1786100d58_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第十四条（节选）　在晋阳古城遗址保护范围内，不得新建与晋阳古城遗址保护管理无关的建设工程。
直接禁止行为
-/
def check_ce1786100d58_14 : Rule := ⟨.direct, "在晋阳古城遗址保护范围内，", "", "新建与晋阳古城遗址保护管理无关的建设工程"⟩
theorem rule_ce1786100d58_14 (e : Evidence) :
    review check_ce1786100d58_14 e = .conflict ↔ conflictFacts check_ce1786100d58_14 e :=
  conflict_iff check_ce1786100d58_14 e
example : tests check_ce1786100d58_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市晋阳古城遗址保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f277d2b320f31
原文节选
第十五条（节选）　禁止在已探明的晋阳古城遗址重要建筑物基址上新建与晋阳古城遗址保护、展示无关的建筑物、构筑物。
直接禁止行为
-/
def check_ce1786100d58_15 : Rule := ⟨.direct, "", "", "在已探明的晋阳古城遗址重要建筑物基址上新建与晋阳古城遗址保护、展示无关的建筑物、构筑物"⟩
theorem rule_ce1786100d58_15 (e : Evidence) :
    review check_ce1786100d58_15 e = .conflict ↔ conflictFacts check_ce1786100d58_15 e :=
  conflict_iff check_ce1786100d58_15 e
example : tests check_ce1786100d58_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第十二条（节选）　正常状态下排放黑烟等明显可视大气污染物的机动车，不得上道路行驶。
直接禁止行为
-/
def check_6ba9e0822b7a_12 : Rule := ⟨.direct, "正常状态下排放黑烟等明显可视大气污染物的机动车，", "", "上道路行驶"⟩
theorem rule_6ba9e0822b7a_12 (e : Evidence) :
    review check_6ba9e0822b7a_12 e = .conflict ↔ conflictFacts check_6ba9e0822b7a_12 e :=
  conflict_iff check_6ba9e0822b7a_12 e
example : tests check_6ba9e0822b7a_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第十四条（节选）　禁止生产、进口、销售不符合标准的机动车、非道路移动机械用燃料。
直接禁止行为
-/
def check_6ba9e0822b7a_14 : Rule := ⟨.direct, "", "", "生产、进口、销售不符合标准的机动车、非道路移动机械用燃料"⟩
theorem rule_6ba9e0822b7a_14 (e : Evidence) :
    review check_6ba9e0822b7a_14 e = .conflict ↔ conflictFacts check_6ba9e0822b7a_14 e :=
  conflict_iff check_6ba9e0822b7a_14 e
example : tests check_6ba9e0822b7a_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第十五条（节选）　禁止破坏、拆除、篡改、屏蔽、伪造机动车和非道路移动机械排放控制系统。
直接禁止行为
-/
def check_6ba9e0822b7a_15 : Rule := ⟨.direct, "", "", "破坏、拆除、篡改、屏蔽、伪造机动车和非道路移动机械排放控制系统"⟩
theorem rule_6ba9e0822b7a_15 (e : Evidence) :
    review check_6ba9e0822b7a_15 e = .conflict ↔ conflictFacts check_6ba9e0822b7a_15 e :=
  conflict_iff check_6ba9e0822b7a_15 e
example : tests check_6ba9e0822b7a_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第二十七条（节选）　从事非道路移动机械租赁的经营者，不得租赁或者外借超过大气污染物排放标准的非道路移动机械。
直接禁止行为
-/
def check_6ba9e0822b7a_27 : Rule := ⟨.direct, "从事非道路移动机械租赁的经营者，", "", "租赁或者外借超过大气污染物排放标准的非道路移动机械"⟩
theorem rule_6ba9e0822b7a_27 (e : Evidence) :
    review check_6ba9e0822b7a_27 e = .conflict ↔ conflictFacts check_6ba9e0822b7a_27 e :=
  conflict_iff check_6ba9e0822b7a_27 e
example : tests check_6ba9e0822b7a_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第三十六条（节选）　不得制作、传播对残疾人歧视性的语言与作品。
直接禁止行为
-/
def check_5adcd3d18e69_36 : Rule := ⟨.direct, "", "", "制作、传播对残疾人歧视性的语言与作品"⟩
theorem rule_5adcd3d18e69_36 (e : Evidence) :
    review check_5adcd3d18e69_36 e = .conflict ↔ conflictFacts check_5adcd3d18e69_36 e :=
  conflict_iff check_5adcd3d18e69_36 e
example : tests check_5adcd3d18e69_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第十条（节选）　在实行火葬地区内的医院要严格管理尸体，禁止外运土葬。
直接禁止行为
-/
def check_da2ff37411b1_10 : Rule := ⟨.direct, "在实行火葬地区内的医院要严格管理尸体，", "", "外运土葬"⟩
theorem rule_da2ff37411b1_10 (e : Evidence) :
    review check_da2ff37411b1_10 e = .conflict ↔ conflictFacts check_da2ff37411b1_10 e :=
  conflict_iff check_da2ff37411b1_10 e
example : tests check_da2ff37411b1_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第十五条（节选）　禁止恢复和建立宗族墓地。
直接禁止行为
-/
def check_da2ff37411b1_15 : Rule := ⟨.direct, "", "", "恢复和建立宗族墓地"⟩
theorem rule_da2ff37411b1_15 (e : Evidence) :
    review check_da2ff37411b1_15 e = .conflict ↔ conflictFacts check_da2ff37411b1_15 e :=
  conflict_iff check_da2ff37411b1_15 e
example : tests check_da2ff37411b1_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第十七条（节选）　禁止在耕地、林地和城市公园、风景名胜区、文物保护区、水库及河流堤坝附近、水源保护区、铁路、公路主要干线两侧葬坟。
直接禁止行为
-/
def check_da2ff37411b1_17 : Rule := ⟨.direct, "", "", "在耕地、林地和城市公园、风景名胜区、文物保护区、水库及河流堤坝附近、水源保护区、铁路、公路主要干线两侧葬坟"⟩
theorem rule_da2ff37411b1_17 (e : Evidence) :
    review check_da2ff37411b1_17 e = .conflict ↔ conflictFacts check_da2ff37411b1_17 e :=
  conflict_iff check_da2ff37411b1_17 e
example : tests check_da2ff37411b1_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第二十一条（节选）　禁止在城镇街道和居民区搭灵棚发丧送葬和沿街抛撒纸钱及杂物。
直接禁止行为
-/
def check_da2ff37411b1_21 : Rule := ⟨.direct, "", "", "在城镇街道和居民区搭灵棚发丧送葬和沿街抛撒纸钱及杂物"⟩
theorem rule_da2ff37411b1_21 (e : Evidence) :
    review check_da2ff37411b1_21 e = .conflict ↔ conflictFacts check_da2ff37411b1_21 e :=
  conflict_iff check_da2ff37411b1_21 e
example : tests check_da2ff37411b1_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d664cbc7221
原文节选
第二十二条（节选）　办理居住登记、居住变更登记、首次申领居住证的,办理单位不得收取任何费用。
直接禁止行为
-/
def check_66864027d765_22 : Rule := ⟨.direct, "办理居住登记、居住变更登记、首次申领居住证的,办理单位", "", "收取任何费用"⟩
theorem rule_66864027d765_22 (e : Evidence) :
    review check_66864027d765_22 e = .conflict ↔ conflictFacts check_66864027d765_22 e :=
  conflict_iff check_66864027d765_22 e
example : tests check_66864027d765_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第十二条（节选）　物业服务企业不得以业主拖欠物业服务费用为由限制或者变相限制专业服务。
直接禁止行为
-/
def check_a9475638fdb3_12 : Rule := ⟨.direct, "物业服务企业", "", "以业主拖欠物业服务费用为由限制或者变相限制专业服务"⟩
theorem rule_a9475638fdb3_12 (e : Evidence) :
    review check_a9475638fdb3_12 e = .conflict ↔ conflictFacts check_a9475638fdb3_12 e :=
  conflict_iff check_a9475638fdb3_12 e
example : tests check_a9475638fdb3_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第二十一条（节选）　禁止伪造、涂改、出租、买卖、转借无偿献血证。
直接禁止行为
-/
def check_0d1e46b165a9_21 : Rule := ⟨.direct, "", "", "伪造、涂改、出租、买卖、转借无偿献血证"⟩
theorem rule_0d1e46b165a9_21 (e : Evidence) :
    review check_0d1e46b165a9_21 e = .conflict ↔ conflictFacts check_0d1e46b165a9_21 e :=
  conflict_iff check_0d1e46b165a9_21 e
example : tests check_0d1e46b165a9_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第二十二条（节选）　禁止非法采集血液。
直接禁止行为
-/
def check_0d1e46b165a9_22 : Rule := ⟨.direct, "", "", "非法采集血液"⟩
theorem rule_0d1e46b165a9_22 (e : Evidence) :
    review check_0d1e46b165a9_22 e = .conflict ↔ conflictFacts check_0d1e46b165a9_22 e :=
  conflict_iff check_0d1e46b165a9_22 e
example : tests check_0d1e46b165a9_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第十三条（节选）　禁止未依法取得危险废物处置资质的单位收集、贮存、利用、处置电动自行车废旧蓄电池。
直接禁止行为
-/
def check_034014c7c57e_13 : Rule := ⟨.direct, "", "", "未依法取得危险废物处置资质的单位收集、贮存、利用、处置电动自行车废旧蓄电池"⟩
theorem rule_034014c7c57e_13 (e : Evidence) :
    review check_034014c7c57e_13 e = .conflict ↔ conflictFacts check_034014c7c57e_13 e :=
  conflict_iff check_034014c7c57e_13 e
example : tests check_034014c7c57e_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第十六条（节选）　过渡期限为一年，过渡期满不得上道路行驶。
直接禁止行为
-/
def check_034014c7c57e_16 : Rule := ⟨.direct, "过渡期限为一年，过渡期满", "", "上道路行驶"⟩
theorem rule_034014c7c57e_16 (e : Evidence) :
    review check_034014c7c57e_16 e = .conflict ↔ conflictFacts check_034014c7c57e_16 e :=
  conflict_iff check_034014c7c57e_16 e
example : tests check_034014c7c57e_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第三十七条（节选）　禁止违反安全用电要求私拉电线和插座给电动自行车充电。
直接禁止行为
-/
def check_034014c7c57e_37 : Rule := ⟨.direct, "", "", "违反安全用电要求私拉电线和插座给电动自行车充电"⟩
theorem rule_034014c7c57e_37 (e : Evidence) :
    review check_034014c7c57e_37 e = .conflict ↔ conflictFacts check_034014c7c57e_37 e :=
  conflict_iff check_034014c7c57e_37 e
example : tests check_034014c7c57e_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第三十五条（节选）　禁止任何单位和个人挪用、克扣、截留、骗取科技经费。
直接禁止行为
-/
def check_7aa0757f96b2_35 : Rule := ⟨.direct, "", "", "任何单位和个人挪用、克扣、截留、骗取科技经费"⟩
theorem rule_7aa0757f96b2_35 (e : Evidence) :
    review check_7aa0757f96b2_35 e = .conflict ↔ conflictFacts check_7aa0757f96b2_35 e :=
  conflict_iff check_7aa0757f96b2_35 e
example : tests check_7aa0757f96b2_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aaeae5bb3
原文节选
第二十三条（节选）　禁止在可能导致生态环境破坏的区域内从事开采矿产资源等活动。
直接禁止行为
-/
def check_85861e3d6f3a_23 : Rule := ⟨.direct, "", "", "在可能导致生态环境破坏的区域内从事开采矿产资源等活动"⟩
theorem rule_85861e3d6f3a_23 (e : Evidence) :
    review check_85861e3d6f3a_23 e = .conflict ↔ conflictFacts check_85861e3d6f3a_23 e :=
  conflict_iff check_85861e3d6f3a_23 e
example : tests check_85861e3d6f3a_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第六条（节选）　禁止侮辱、诽谤、殴打、虐待和遗弃老年人。
直接禁止行为
-/
def check_8a3ff8ccc4bd_6 : Rule := ⟨.direct, "", "", "侮辱、诽谤、殴打、虐待和遗弃老年人"⟩
theorem rule_8a3ff8ccc4bd_6 (e : Evidence) :
    review check_8a3ff8ccc4bd_6 e = .conflict ↔ conflictFacts check_8a3ff8ccc4bd_6 e :=
  conflict_iff check_8a3ff8ccc4bd_6 e
example : tests check_8a3ff8ccc4bd_6 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第十条（节选）　赡养人及其他家庭成员不得要求老年人承担力不能及的劳动。
直接禁止行为
-/
def check_8a3ff8ccc4bd_10 : Rule := ⟨.direct, "赡养人及其他家庭成员", "", "要求老年人承担力不能及的劳动"⟩
theorem rule_8a3ff8ccc4bd_10 (e : Evidence) :
    review check_8a3ff8ccc4bd_10 e = .conflict ↔ conflictFacts check_8a3ff8ccc4bd_10 e :=
  conflict_iff check_8a3ff8ccc4bd_10 e
example : tests check_8a3ff8ccc4bd_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第十五条（节选）　子女或者其他亲属不得干涉老年人离婚、再婚及婚后生活；
直接禁止行为
-/
def check_8a3ff8ccc4bd_15 : Rule := ⟨.direct, "子女或者其他亲属", "", "干涉老年人离婚、再婚及婚后生活"⟩
theorem rule_8a3ff8ccc4bd_15 (e : Evidence) :
    review check_8a3ff8ccc4bd_15 e = .conflict ↔ conflictFacts check_8a3ff8ccc4bd_15 e :=
  conflict_iff check_8a3ff8ccc4bd_15 e
example : tests check_8a3ff8ccc4bd_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第二十五条（节选）　任何人不得克扣、挪用、侵占老年人的伙食费和物资。
直接禁止行为
-/
def check_8a3ff8ccc4bd_25 : Rule := ⟨.direct, "任何人", "", "克扣、挪用、侵占老年人的伙食费和物资"⟩
theorem rule_8a3ff8ccc4bd_25 (e : Evidence) :
    review check_8a3ff8ccc4bd_25 e = .conflict ↔ conflictFacts check_8a3ff8ccc4bd_25 e :=
  conflict_iff check_8a3ff8ccc4bd_25 e
example : tests check_8a3ff8ccc4bd_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第十六条（节选）　不得擅自在车辆上改装、使用不合格的排气管、高音喇叭、大功率音箱、遮阳蓬以及其他妨碍交通安全的装置。
擅自行为限制
-/
def check_58a46af76686_16 : Rule := ⟨.unilateral, "", "擅自", "在车辆上改装、使用不合格的排气管、高音喇叭、大功率音箱、遮阳蓬以及其他妨碍交通安全的装置"⟩
theorem rule_58a46af76686_16 (e : Evidence) :
    review check_58a46af76686_16 e = .conflict ↔ conflictFacts check_58a46af76686_16 e :=
  conflict_iff check_58a46af76686_16 e
example : tests check_58a46af76686_16 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730d8a7a702817
原文节选
第二十九条（节选）　十二周岁以下或者身高低于1.4米的儿童不得乘坐前排座椅。
直接禁止行为
-/
def check_58a46af76686_29 : Rule := ⟨.direct, "十二周岁以下或者身高低于1.4米的儿童", "", "乘坐前排座椅"⟩
theorem rule_58a46af76686_29 (e : Evidence) :
    review check_58a46af76686_29 e = .conflict ↔ conflictFacts check_58a46af76686_29 e :=
  conflict_iff check_58a46af76686_29 e
example : tests check_58a46af76686_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第十八条（节选）　禁止生产、销售、使用不合格的或者国家明令淘汰的防雷产品。
直接禁止行为
-/
def check_16545f4b3045_18 : Rule := ⟨.direct, "", "", "生产、销售、使用不合格的或者国家明令淘汰的防雷产品"⟩
theorem rule_16545f4b3045_18 (e : Evidence) :
    review check_16545f4b3045_18 e = .conflict ↔ conflictFacts check_16545f4b3045_18 e :=
  conflict_iff check_16545f4b3045_18 e
example : tests check_16545f4b3045_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
