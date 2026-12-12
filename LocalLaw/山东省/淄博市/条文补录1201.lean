import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《淄博市信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f995284a
原文节选
第十七条（节选）　各单位应当及时向信息交换平台提供信息。
及时办理
-/
def check_a29dac7b1305_17 : Rule := ⟨.time, "各单位", "及时", "向信息交换平台提供信息"⟩
theorem rule_a29dac7b1305_17 (e : Evidence) :
    review check_a29dac7b1305_17 e = .complete ↔ fulfilled check_a29dac7b1305_17 e :=
  complete_iff check_a29dac7b1305_17 e
example : tests check_a29dac7b1305_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第三十九条（节选）　占用期满后应当及时恢复原有地形地貌、水体等绿化景观，
及时办理
-/
def check_4e77e667146b_39 : Rule := ⟨.time, "占用期满后", "及时", "恢复原有地形地貌、水体等绿化景观"⟩
theorem rule_4e77e667146b_39 (e : Evidence) :
    review check_4e77e667146b_39 e = .complete ↔ fulfilled check_4e77e667146b_39 e :=
  complete_iff check_4e77e667146b_39 e
example : tests check_4e77e667146b_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第四十五条（节选）　财政、自然资源和规划、生态环境、农业农村等部门应当根据国家、省有关规定落实生态奖补、农田林网建设补贴等政策，
依指定依据办理
-/
def check_4e77e667146b_45 : Rule := ⟨.basis, "财政、自然资源和规划、生态环境、农业农村等部门", "根据国家、省有关规定", "落实生态奖补、农田林网建设补贴等政策"⟩
theorem rule_4e77e667146b_45 (e : Evidence) :
    review check_4e77e667146b_45 e = .complete ↔ fulfilled check_4e77e667146b_45 e :=
  complete_iff check_4e77e667146b_45 e
example : tests check_4e77e667146b_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市全域公园城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a12587d1750b
原文节选
第四十八条（节选）　市、区县人民政府应当定期向本级人民代表大会常务委员会报告全域公园城市建设管理工作。
周期办理
-/
def check_4e77e667146b_48 : Rule := ⟨.period, "市、区县人民政府", "定期", "向本级人民代表大会常务委员会报告全域公园城市建设管理工作"⟩
theorem rule_4e77e667146b_48 (e : Evidence) :
    review check_4e77e667146b_48 e = .complete ↔ fulfilled check_4e77e667146b_48 e :=
  complete_iff check_4e77e667146b_48 e
example : tests check_4e77e667146b_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第六条（节选）　土地治理项目建成并经验收合格后，区县农业综合开发机构与项目所在地乡镇人民政府应当及时办理项目的移交手续，
及时办理
-/
def check_214e34e24580_6 : Rule := ⟨.time, "土地治理项目建成并经验收合格后，区县农业综合开发机构与项目所在地乡镇人民政府", "及时", "办理项目的移交手续"⟩
theorem rule_214e34e24580_6 (e : Evidence) :
    review check_214e34e24580_6 e = .complete ↔ fulfilled check_214e34e24580_6 e :=
  complete_iff check_214e34e24580_6 e
example : tests check_214e34e24580_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第九条（节选）　市、区县林业行政主管部门应当会同有关部门编制本行政区域的国土绿化规划,报同级人民政府批准。
会同办理
-/
def check_4eb250060ce2_9 : Rule := ⟨.joint, "市、区县林业行政主管部门", "会同有关部门", "编制本行政区域的国土绿化规划,报同级人民政府批准"⟩
theorem rule_4eb250060ce2_9 (e : Evidence) :
    review check_4eb250060ce2_9 e = .complete ↔ fulfilled check_4eb250060ce2_9 e :=
  complete_iff check_4eb250060ce2_9 e
example : tests check_4eb250060ce2_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d612ec1511
原文节选
第二十六条（节选）　电力、通信、广播电视网络和其他专用通信网络的地下管线建设工程，建设单位应当依照国家、省有关规定向省有关部门申请办理相关手续。
依指定依据办理
-/
def check_c7fd25d443ef_26 : Rule := ⟨.basis, "电力、通信、广播电视网络和其他专用通信网络的地下管线建设工程，建设单位", "依照国家、省有关规定", "向省有关部门申请办理相关手续"⟩
theorem rule_c7fd25d443ef_26 (e : Evidence) :
    review check_c7fd25d443ef_26 e = .complete ↔ fulfilled check_c7fd25d443ef_26 e :=
  complete_iff check_c7fd25d443ef_26 e
example : tests check_c7fd25d443ef_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第二十一条（节选）　改建、扩建以及对重要部位修缮的工程，建设单位应当及时移交变更或者补充后的建设工程文件材料。
及时办理
-/
def check_acc2d22a4989_21 : Rule := ⟨.time, "改建、扩建以及对重要部位修缮的工程，建设单位", "及时", "移交变更或者补充后的建设工程文件材料"⟩
theorem rule_acc2d22a4989_21 (e : Evidence) :
    review check_acc2d22a4989_21 e = .complete ↔ fulfilled check_acc2d22a4989_21 e :=
  complete_iff check_acc2d22a4989_21 e
example : tests check_acc2d22a4989_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1603612daf
原文节选
第三十二条（节选）　城乡建设档案管理机构应当按照有关规定定期对城乡建设档案异地备份。
依指定依据办理
-/
def check_acc2d22a4989_32 : Rule := ⟨.basis, "城乡建设档案管理机构", "按照有关规定", "定期对城乡建设档案异地备份"⟩
theorem rule_acc2d22a4989_32 (e : Evidence) :
    review check_acc2d22a4989_32 e = .complete ↔ fulfilled check_acc2d22a4989_32 e :=
  complete_iff check_acc2d22a4989_32 e
example : tests check_acc2d22a4989_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第九条（节选）　单位和有劳动能力的公民，应当依照国家有关规定履行植树或者其他绿化义务。
依指定依据办理
-/
def check_367c357a3d58_9 : Rule := ⟨.basis, "单位和有劳动能力的公民，", "依照国家有关规定", "履行植树或者其他绿化义务"⟩
theorem rule_367c357a3d58_9 (e : Evidence) :
    review check_367c357a3d58_9 e = .complete ↔ fulfilled check_367c357a3d58_9 e :=
  complete_iff check_367c357a3d58_9 e
example : tests check_367c357a3d58_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市城市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f31d3f3304
原文节选
第三十一条（节选）　城市园林绿化管理机构应当及时组织修剪公共绿地内和道路的绿化树木，
及时办理
-/
def check_367c357a3d58_31 : Rule := ⟨.time, "城市园林绿化管理机构", "及时", "组织修剪公共绿地内和道路的绿化树木"⟩
theorem rule_367c357a3d58_31 (e : Evidence) :
    review check_367c357a3d58_31 e = .complete ↔ fulfilled check_367c357a3d58_31 e :=
  complete_iff check_367c357a3d58_31 e
example : tests check_367c357a3d58_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第二十三条（节选）　市、区县志愿服务工作机构应当会同有关部门建立志愿服务储蓄、回馈、激励与评价机制，
会同办理
-/
def check_027ede070cb1_23 : Rule := ⟨.joint, "市、区县志愿服务工作机构", "会同有关部门", "建立志愿服务储蓄、回馈、激励与评价机制"⟩
theorem rule_027ede070cb1_23 (e : Evidence) :
    review check_027ede070cb1_23 e = .complete ↔ fulfilled check_027ede070cb1_23 e :=
  complete_iff check_027ede070cb1_23 e
example : tests check_027ede070cb1_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951312c8f6109f
原文节选
第三十三条（节选）　民政部门和有关部门应当及时向社会公开对慈善活动的税收优惠等促进措施，
及时办理
-/
def check_027ede070cb1_33 : Rule := ⟨.time, "民政部门和有关部门", "及时", "向社会公开对慈善活动的税收优惠等促进措施"⟩
theorem rule_027ede070cb1_33 (e : Evidence) :
    review check_027ede070cb1_33 e = .complete ↔ fulfilled check_027ede070cb1_33 e :=
  complete_iff check_027ede070cb1_33 e
example : tests check_027ede070cb1_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第十九条（节选）　产生生活垃圾的居民和单位，应当按照区县有关规定缴纳垃圾处理费。
依指定依据办理
-/
def check_a8d377d02356_19 : Rule := ⟨.basis, "产生生活垃圾的居民和单位，", "按照区县有关规定", "缴纳垃圾处理费"⟩
theorem rule_a8d377d02356_19 (e : Evidence) :
    review check_a8d377d02356_19 e = .complete ↔ fulfilled check_a8d377d02356_19 e :=
  complete_iff check_a8d377d02356_19 e
example : tests check_a8d377d02356_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f052681d157b5
原文节选
第二十五条（节选）　施工中产生的垃圾，应当及时清运到指定地点。
及时办理
-/
def check_a8d377d02356_25 : Rule := ⟨.time, "施工中产生的垃圾，", "及时", "清运到指定地点"⟩
theorem rule_a8d377d02356_25 (e : Evidence) :
    review check_a8d377d02356_25 e = .complete ↔ fulfilled check_a8d377d02356_25 e :=
  complete_iff check_a8d377d02356_25 e
example : tests check_a8d377d02356_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第十一条（节选）　志愿服务组织招募志愿者，应当向社会公布与志愿者服务项目有关的信息，
社会公开
-/
def check_f9c9473f78d8_11 : Rule := ⟨.publicNotice, "志愿服务组织招募志愿者，", "向社会", "公布与志愿者服务项目有关的信息"⟩
theorem rule_f9c9473f78d8_11 (e : Evidence) :
    review check_f9c9473f78d8_11 e = .complete ↔ fulfilled check_f9c9473f78d8_11 e :=
  complete_iff check_f9c9473f78d8_11 e
example : tests check_f9c9473f78d8_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第二十条（节选）　志愿服务组织应当及时对是否提供服务给予答复。
及时办理
-/
def check_f9c9473f78d8_20 : Rule := ⟨.time, "志愿服务组织", "及时", "对是否提供服务给予答复"⟩
theorem rule_f9c9473f78d8_20 (e : Evidence) :
    review check_f9c9473f78d8_20 e = .complete ↔ fulfilled check_f9c9473f78d8_20 e :=
  complete_iff check_f9c9473f78d8_20 e
example : tests check_f9c9473f78d8_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市户外广告设置和建筑物外立面保持整洁管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758be0e1495454
原文节选
第十九条（节选）　对破损、褪色、字体残缺、灯光显示不完整的户外广告设施，应当及时维修、翻新。
及时办理
-/
def check_1c37f3c31ecf_19 : Rule := ⟨.time, "对破损、褪色、字体残缺、灯光显示不完整的户外广告设施，", "及时", "维修、翻新"⟩
theorem rule_1c37f3c31ecf_19 (e : Evidence) :
    review check_1c37f3c31ecf_19 e = .complete ↔ fulfilled check_1c37f3c31ecf_19 e :=
  complete_iff check_1c37f3c31ecf_19 e
example : tests check_1c37f3c31ecf_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cafbcefc731c2
原文节选
第十四条（节选）　房地产开发建设用地使用权出让或者划拨前，自然资源和规划部门应当书面征求住房城乡建设、教育、民政、文化和旅游、卫生健康、体育、国防动员、城市管理等部门关于开发项目建设条件意见，
书面方式
-/
def check_a18af50f8859_14 : Rule := ⟨.written, "房地产开发建设用地使用权出让或者划拨前，自然资源和规划部门", "书面", "征求住房城乡建设、教育、民政、文化和旅游、卫生健康、体育、国防动员、城市管理等部门关于开发项目建设条件意见"⟩
theorem rule_a18af50f8859_14 (e : Evidence) :
    review check_a18af50f8859_14 e = .complete ↔ fulfilled check_a18af50f8859_14 e :=
  complete_iff check_a18af50f8859_14 e
example : tests check_a18af50f8859_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第二十五条（节选）　任何单位和个人在建设、生产中发现文物的，应当立即停止施工、生产，
立即办理
-/
def check_da961abc1585_25 : Rule := ⟨.time, "任何单位和个人在建设、生产中发现文物的，", "立即", "停止施工、生产"⟩
theorem rule_da961abc1585_25 (e : Evidence) :
    review check_da961abc1585_25 e = .complete ↔ fulfilled check_da961abc1585_25 e :=
  complete_iff check_da961abc1585_25 e
example : tests check_da961abc1585_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第六条（节选）　市、区县人民政府应当每年在财政预算中安排民用建筑节能专项资金，
逐年办理
-/
def check_9dc7230bb69a_6 : Rule := ⟨.period, "市、区县人民政府", "每年", "在财政预算中安排民用建筑节能专项资金"⟩
theorem rule_9dc7230bb69a_6 (e : Evidence) :
    review check_9dc7230bb69a_6 e = .complete ↔ fulfilled check_9dc7230bb69a_6 e :=
  complete_iff check_9dc7230bb69a_6 e
example : tests check_9dc7230bb69a_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第八条（节选）　水行政主管部门接到投诉、举报后应当及时调查处理，
及时办理
-/
def check_24f50eb6686a_8 : Rule := ⟨.time, "水行政主管部门接到投诉、举报后", "及时", "调查处理"⟩
theorem rule_24f50eb6686a_8 (e : Evidence) :
    review check_24f50eb6686a_8 e = .complete ↔ fulfilled check_24f50eb6686a_8 e :=
  complete_iff check_24f50eb6686a_8 e
example : tests check_24f50eb6686a_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301915014dc4908ff
原文节选
第九条（节选）　水土保持重点区域的名称及地理坐标等内容应当定期向社会公告。
周期办理
-/
def check_24f50eb6686a_9 : Rule := ⟨.period, "水土保持重点区域的名称及地理坐标等内容", "定期", "向社会公告"⟩
theorem rule_24f50eb6686a_9 (e : Evidence) :
    review check_24f50eb6686a_9 e = .complete ↔ fulfilled check_24f50eb6686a_9 e :=
  complete_iff check_24f50eb6686a_9 e
example : tests check_24f50eb6686a_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第二十一条（节选）　市、区县环境保护部门应当会同同级水行政主管部门划定饮用水水源保护区，
会同办理
-/
def check_dc53312064fc_21 : Rule := ⟨.joint, "市、区县环境保护部门", "会同同级水行政主管部门", "划定饮用水水源保护区"⟩
theorem rule_dc53312064fc_21 (e : Evidence) :
    review check_dc53312064fc_21 e = .complete ↔ fulfilled check_dc53312064fc_21 e :=
  complete_iff check_dc53312064fc_21 e
example : tests check_dc53312064fc_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市水资源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec09994c2046f
原文节选
第二十三条（节选）　水质出现明显恶化的，应当及时查明原因，
及时办理
-/
def check_dc53312064fc_23 : Rule := ⟨.time, "水质出现明显恶化的，", "及时", "查明原因"⟩
theorem rule_dc53312064fc_23 (e : Evidence) :
    review check_dc53312064fc_23 e = .complete ↔ fulfilled check_dc53312064fc_23 e :=
  complete_iff check_dc53312064fc_23 e
example : tests check_dc53312064fc_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第五条（节选）　对于破坏油气资源及其生产设施的行为，应当及时向有关部门报告。
及时办理
-/
def check_cf3ea7570375_5 : Rule := ⟨.time, "对于破坏油气资源及其生产设施的行为，", "及时", "向有关部门报告"⟩
theorem rule_cf3ea7570375_5 (e : Evidence) :
    review check_cf3ea7570375_5 e = .complete ↔ fulfilled check_cf3ea7570375_5 e :=
  complete_iff check_cf3ea7570375_5 e
example : tests check_cf3ea7570375_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市油区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d1637095669
原文节选
第九条（节选）　油气企业在勘探、开采、生产过程中发生事故时，应当立即采取措施，
立即办理
-/
def check_cf3ea7570375_9 : Rule := ⟨.time, "油气企业在勘探、开采、生产过程中发生事故时，", "立即", "采取措施"⟩
theorem rule_cf3ea7570375_9 (e : Evidence) :
    review check_cf3ea7570375_9 e = .complete ↔ fulfilled check_cf3ea7570375_9 e :=
  complete_iff check_cf3ea7570375_9 e
example : tests check_cf3ea7570375_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第四十三条（节选）　志愿消防队应当定期组织开展消防技能训练，
周期办理
-/
def check_7e20130375a1_43 : Rule := ⟨.period, "志愿消防队", "定期", "组织开展消防技能训练"⟩
theorem rule_7e20130375a1_43 (e : Evidence) :
    review check_7e20130375a1_43 e = .complete ↔ fulfilled check_7e20130375a1_43 e :=
  complete_iff check_7e20130375a1_43 e
example : tests check_7e20130375a1_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第四十六条（节选）　市、区县人民政府应当定期对有关部门和下级人民政府落实消防安全责任、履行消防安全职责情况进行监督检查。
周期办理
-/
def check_7e20130375a1_46 : Rule := ⟨.period, "市、区县人民政府", "定期", "对有关部门和下级人民政府落实消防安全责任、履行消防安全职责情况进行监督检查"⟩
theorem rule_7e20130375a1_46 (e : Evidence) :
    review check_7e20130375a1_46 e = .complete ↔ fulfilled check_7e20130375a1_46 e :=
  complete_iff check_7e20130375a1_46 e
example : tests check_7e20130375a1_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第四十八条（节选）　对在检查中发现的消防违法行为或者火灾隐患，应当及时告知公安机关消防机构依法处理。
及时办理
-/
def check_7e20130375a1_48 : Rule := ⟨.time, "对在检查中发现的消防违法行为或者火灾隐患，", "及时", "告知公安机关消防机构依法处理"⟩
theorem rule_7e20130375a1_48 (e : Evidence) :
    review check_7e20130375a1_48 e = .complete ↔ fulfilled check_7e20130375a1_48 e :=
  complete_iff check_7e20130375a1_48 e
example : tests check_7e20130375a1_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a179d094810b9
原文节选
第四十四条（节选）　燃气安全事故发生后，燃气经营企业应当立即启动燃气安全事故应急预案，
立即办理
-/
def check_01e3bef050d1_44 : Rule := ⟨.time, "燃气安全事故发生后，燃气经营企业", "立即", "启动燃气安全事故应急预案"⟩
theorem rule_01e3bef050d1_44 (e : Evidence) :
    review check_01e3bef050d1_44 e = .complete ↔ fulfilled check_01e3bef050d1_44 e :=
  complete_iff check_01e3bef050d1_44 e
example : tests check_01e3bef050d1_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第十六条（节选）　生猪屠宰加工、经营人员应当定期进行健康检查，
周期办理
-/
def check_6c90f1998add_16 : Rule := ⟨.period, "生猪屠宰加工、经营人员", "定期", "进行健康检查"⟩
theorem rule_6c90f1998add_16 (e : Evidence) :
    review check_6c90f1998add_16 e = .complete ↔ fulfilled check_6c90f1998add_16 e :=
  complete_iff check_6c90f1998add_16 e
example : tests check_6c90f1998add_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市田庄水库保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0236e7fce59c7
原文节选
第六条（节选）　对在水库保护管理工作中做出突出成绩的单位和个人，市、县人民政府应当按照国家和省有关规定给予表彰和奖励。
依指定依据办理
-/
def check_4acb9d271eeb_6 : Rule := ⟨.basis, "对在水库保护管理工作中做出突出成绩的单位和个人，市、县人民政府", "按照国家和省有关规定", "给予表彰和奖励"⟩
theorem rule_4acb9d271eeb_6 (e : Evidence) :
    review check_4acb9d271eeb_6 e = .complete ↔ fulfilled check_4acb9d271eeb_6 e :=
  complete_iff check_4acb9d271eeb_6 e
example : tests check_4acb9d271eeb_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第十九条（节选）　承担平安建设日常工作的机构应当会同网信、公安等部门开展矛盾纠纷舆情研判，
会同办理
-/
def check_20d9fd2edc59_19 : Rule := ⟨.joint, "承担平安建设日常工作的机构", "会同网信、公安等部门", "开展矛盾纠纷舆情研判"⟩
theorem rule_20d9fd2edc59_19 (e : Evidence) :
    review check_20d9fd2edc59_19 e = .complete ↔ fulfilled check_20d9fd2edc59_19 e :=
  complete_iff check_20d9fd2edc59_19 e
example : tests check_20d9fd2edc59_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市矛盾纠纷预防化解条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16674cb6b220d
原文节选
第四十条（节选）　镇（街道）、村（社区）和企业事业单位人民调解委员会应当按照国家和省有关规定配备人民调解员。
依指定依据办理
-/
def check_20d9fd2edc59_40 : Rule := ⟨.basis, "镇（街道）、村（社区）和企业事业单位人民调解委员会", "按照国家和省有关规定", "配备人民调解员"⟩
theorem rule_20d9fd2edc59_40 (e : Evidence) :
    review check_20d9fd2edc59_40 e = .complete ↔ fulfilled check_20d9fd2edc59_40 e :=
  complete_iff check_20d9fd2edc59_40 e
example : tests check_20d9fd2edc59_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766
原文节选
第十七条（节选）　消防救援机构接到火警后，应当立即赶赴火灾现场，
立即办理
-/
def check_61b347cb2aa0_17 : Rule := ⟨.time, "消防救援机构接到火警后，", "立即", "赶赴火灾现场"⟩
theorem rule_61b347cb2aa0_17 (e : Evidence) :
    review check_61b347cb2aa0_17 e = .complete ↔ fulfilled check_61b347cb2aa0_17 e :=
  complete_iff check_61b347cb2aa0_17 e
example : tests check_61b347cb2aa0_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第十三条（节选）　市、区县人民政府工业和信息化部门应当会同有关部门编制陶瓷琉璃产业发展专项规划，
会同办理
-/
def check_d51f1da6bd51_13 : Rule := ⟨.joint, "市、区县人民政府工业和信息化部门", "会同有关部门", "编制陶瓷琉璃产业发展专项规划"⟩
theorem rule_d51f1da6bd51_13 (e : Evidence) :
    review check_d51f1da6bd51_13 e = .complete ↔ fulfilled check_d51f1da6bd51_13 e :=
  complete_iff check_d51f1da6bd51_13 e
example : tests check_d51f1da6bd51_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市陶瓷琉璃产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f57e61327e64
原文节选
第二十五条（节选）　市场监督管理、工业和信息化部门应当会同有关部门加强陶瓷琉璃领域标准化建设，
会同办理
-/
def check_d51f1da6bd51_25 : Rule := ⟨.joint, "市场监督管理、工业和信息化部门", "会同有关部门", "加强陶瓷琉璃领域标准化建设"⟩
theorem rule_d51f1da6bd51_25 (e : Evidence) :
    review check_d51f1da6bd51_25 e = .complete ↔ fulfilled check_d51f1da6bd51_25 e :=
  complete_iff check_d51f1da6bd51_25 e
example : tests check_d51f1da6bd51_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《淄博市黄河水资源节约集约利用办法》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a1263921759f
原文节选
第七条（节选）　市级黄河河务主管部门应当会同市水行政主管部门组织编制年度引水计划，
会同办理
-/
def check_1dbdd09f77f2_7 : Rule := ⟨.joint, "市级黄河河务主管部门", "会同市水行政主管部门", "组织编制年度引水计划"⟩
theorem rule_1dbdd09f77f2_7 (e : Evidence) :
    review check_1dbdd09f77f2_7 e = .complete ↔ fulfilled check_1dbdd09f77f2_7 e :=
  complete_iff check_1dbdd09f77f2_7 e
example : tests check_1dbdd09f77f2_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
